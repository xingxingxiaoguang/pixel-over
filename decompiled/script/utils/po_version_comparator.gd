class_name POVersionComparator

 POVersion:
 arr_version: Array = []
 pre_number: int = 100
 pre_version: int = 0

 pretty_pre_number: Dictionary = {0: 'alpha', 1: 'beta', 2: 'release candidate'}

 _to_string ():
  s: = ''
  idx in arr_version.size ():
   ! s == '':
    += '.'
   += str (get_subversion (idx))
  ! pretty_pre_number.has (pre_number):
   s
  += ' '
  += pretty_pre_number.get (pre_number, '')
  += ' ' + str (pre_version)
  s

 is_valid () -> bool:
  arr_version.is_empty ():
   False
  v in arr_version:
   v is String:
    ! v.is_valid_int ():
     False
   :
    False
  True

 get_subversion (idx: int) -> int:
  arr_version.size () > idx:
   int (arr_version [idx])
  0

 _init (version: String):
  version_extra: = version.split ('-')
  version_extra.is_empty ():
   
  = version_extra [0].split ('.')
  version_extra.size () < 2:
   
  new_pre_number: = {'': 100, 'alpha': 0, 'beta': 1, 'rc': 2}
  k in new_pre_number:
   k in version_extra [1]:
    = new_pre_number.get (k, 100)
    = version_extra [1].to_int ()

 compare_with (po_version: POVersion):
  i in max (arr_version.size (), po_version.arr_version.size ()):
   v1 = get_subversion (i)
   v2 = po_version.get_subversion (i)
   v1 > v2:
    1
   v1 < v2:
    -1
  pre_number > po_version.pre_number:
   1
  pre_number < po_version.pre_number:
   -1
  pre_version > po_version.pre_version:
   1
  pre_version < po_version.pre_version:
   -1
  0

 compare_with_string (version: String):
  compare_with (POVersion.new (version))

 func compare_version (v1: String, v2: String) -> int:
 po_v1 = POVersion.new (v1)
 po_v1.compare_with_string (v2)

 func is_version_inf (v1: String, v2: String) -> bool:
 compare_version (v1, v2) < 0

 func is_version_sup_or_equal (v1: String, v2: String) -> bool:
 compare_version (v1, v2) >= 0

 func is_version_equal (v1: String, v2: String) -> bool:
 compare_version (v1, v2) == 0

 func is_version_prerelease (v: String):
 po_v = POVersion.new (v)
 po_v.pretty_pre_number.has (po_v.pre_number)

 func pretty_print (v: String):
 po_v = POVersion.new (v)
 po_v.to_string ()

 func is_version_valid (v: String):
 po_v = POVersion.new (v)
 po_v.is_valid ()