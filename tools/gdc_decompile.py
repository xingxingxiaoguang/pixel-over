import struct,subprocess,sys,os
FLAG64=1<<16
TNAMES=['Empty','Annotation','Identifier','Literal','<','<=','>','>=','==','!=','and','or','not','&&','||','!','&','|','~','^','<<','>>','+','-','*','**','/','%','=','+=','-=','*=','**=','/=','%=','<<=','>>=','&=','|=','^=','if','elif','else','for','while','break','continue','pass','return','match','when','as','assert','await','breakpoint','class','class_name','const','enum','extends','func','in','is','namespace','preload','self','signal','static','super','trait','var','void','yield','[',']','{','}','(',')',',',';','.','..','...',':','$','->','_','Newline','Indent','Dedent','PI','TAU','INF','NaN','VCS','`','?','Error','EOF']
def dec_variant(b,pos):
    hdr,=struct.unpack_from('<I',b,pos); pos+=4
    t=hdr&0xff
    if t==0: return None,pos
    if t==1: v,=struct.unpack_from('<I',b,pos); return bool(v),pos+4
    if t==2:
        if hdr&FLAG64: v,=struct.unpack_from('<q',b,pos); return v,pos+8
        v,=struct.unpack_from('<i',b,pos); return v,pos+4
    if t==3:
        if hdr&FLAG64: v,=struct.unpack_from('<d',b,pos); return v,pos+8
        v,=struct.unpack_from('<f',b,pos); return v,pos+4
    if t in (4,21):
        ln,=struct.unpack_from('<I',b,pos); pos+=4
        s=b[pos:pos+ln].decode('utf-8','replace'); pos+=ln; pos=(pos+3)&~3
        return s,pos
    if t==5: return struct.unpack_from('<ff',b,pos),pos+8
    if t==6: return struct.unpack_from('<ii',b,pos),pos+8
    if t==9: return struct.unpack_from('<fff',b,pos),pos+12
    if t==10: return struct.unpack_from('<iii',b,pos),pos+12
    if t==12: return struct.unpack_from('<ffff',b,pos),pos+16
    if t==20: return struct.unpack_from('<ffff',b,pos),pos+16
    if t==28:
        n,=struct.unpack_from('<I',b,pos); pos+=4
        arr=[]
        for _ in range(n):
            v,pos=dec_variant(b,pos); arr.append(v)
        return arr,pos
    if t==27:
        n,=struct.unpack_from('<I',b,pos); pos+=4
        d={}
        for _ in range(n):
            k,pos=dec_variant(b,pos); v,pos=dec_variant(b,pos); d[str(k)]=v
        return d,pos
    raise ValueError(f'variant type {t} hdr {hdr:x} at {pos-4}')
def parse(fn):
    raw=open(fn,'rb').read()
    if raw[:4]!=b'GDSC': raise ValueError('not gdc')
    out=subprocess.run(['zstd','-d','-c'],input=raw[12:],capture_output=True).stdout
    idc,constc,linec,tokc=struct.unpack_from('<IIII',out,0)
    pos=16; ids=[]
    for i in range(idc):
        ln,=struct.unpack_from('<I',out,pos); pos+=4
        chars=[]
        for j in range(ln):
            bb=bytes(x^0xb6 for x in out[pos:pos+4]); pos+=4
            chars.append(struct.unpack('<I',bb)[0])
        ids.append(''.join(chr(c) for c in chars))
    consts=[]
    for i in range(constc):
        v,pos=dec_variant(out,pos); consts.append(v)
    tlines={}
    for i in range(linec):
        idx,ln=struct.unpack_from('<II',out,pos); pos+=8; tlines[idx]=ln
    tcols={}
    for i in range(linec):
        idx,col=struct.unpack_from('<II',out,pos); pos+=8; tcols[idx]=col
    toks=[]
    for i in range(tokc):
        raw32,ln=struct.unpack_from('<II',out,pos); pos+=8
        typ=raw32&0x7f; idx=raw32>>8
        toks.append((typ,idx,ln))
    if pos!=len(out): print('WARN trailing',len(out)-pos,file=sys.stderr)
    return ids,consts,toks,tlines,tcols
def fmt_lit(v):
    if isinstance(v,float): return repr(v)
    if isinstance(v,str): return repr(v)
    return repr(v)
def decompile(fn):
    ids,consts,toks,tlines,tcols=parse(fn)
    out=[]; line=1; col=0
    prev=None
    for i,(typ,idx,ln) in enumerate(toks):
        if typ in (88,89,90):  # whitespace tokens
            continue
        text = TNAMES[typ] if typ<len(TNAMES) else f'<T{typ}>'
        if typ==2: text=ids[idx]
        elif typ==3: text=fmt_lit(consts[idx])
        elif typ==1: text='@'+ids[idx]
        if i in tlines:
            out.append('\n'*(tlines[i]-line) if tlines[i]>=line else '\n')
            line=tlines[i]
            col=tcols.get(i,1)
            out.append(' '*(col-1))
            prev=text
            continue
        # spacing
        nospace_before={',',')',']','}',':','.',';'}
        nospace_after={'(' ,'[','{','$','.'}
        if out and not out[-1].endswith(' ') and not (text in nospace_before or (out[-1] and out[-1][-1] in nospace_after)):
            out.append(' ')
        out.append(text)
        prev=text
    return ''.join(out)
if __name__=='__main__':
    for fn in sys.argv[1:]:
        try:
            src=decompile(fn)
        except Exception as e:
            print('FAIL',fn,e,file=sys.stderr); continue
        rel=os.path.relpath(fn,os.getcwd())
        dst=os.path.join(os.environ.get('GDC_OUT','/tmp/gdc_src'),rel.replace('.gdc','.gd'))
        os.makedirs(os.path.dirname(dst),exist_ok=True)
        open(dst,'w').write(src)
        print('OK',fn,len(src),dst)