extends PanelContainer

 set_news (n: Dictionary):
 ! n.has ('title'):
  ()
  
 '%news_title'.text = n.get ('title', '')
 '%news_icon'.visible = POVersionComparator.is_version_inf (Global.pixelover_version, n.get ('version', ''))
 '%news_date'.text = n.get ('date', '')
 '%news_description'.text = ''
 '%news_description'.hide ()
 Global.is_for_steam or OS.has_feature ('steam') or n.get ('url', '') == '':
  n.has ('version'):
   button.tooltip_text = Website.get_roadmap_url () + '#' + n.version
 n.has ('url'):
  button.tooltip_text = n.url
 n.get ('features', []) is Array:
  f in n.get ('features', []):
   f is Dictionary and f.get ('feature', '') != '':
    '%news_description'.visible = True
    $'%news_description'.text != '':
     '%news_description'.text += '\n'
    '%news_description'.text += '• ' + f.get ('feature', '')


 _on_button_pressed ():
 $button.tooltip_text != '':
  .shell_open ($button.tooltip_text)