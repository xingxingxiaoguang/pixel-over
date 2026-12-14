extends POWindowDialog

 var translators_button = get_node ('%translators_button')
 var third_party_button = get_node ('%third_party_button')
 var deakcor_button = get_node ('%deakcor_button')
 var com_list: DragTree = $'%com_list'

 _ready ():
 ._ready ()
 '%pixelover_button'.text = tr ('Version') + ' ' + POVersionComparator.pretty_print (Global.pixelover_version)
 '%pixelover_button'.tooltip_text = Website.get_roadmap_url ()
 .tooltip_text = 'https://deakcor.itch.io/'
 '%godot_button'.tooltip_text = 'https://godotengine.org/'
 Global.is_for_steam or OS.has_feature ('steam'):
  .tooltip_text = 'https://twitter.com/deakcor'
 button in [$'%pixelover_button', deakcor_button, $'%godot_button', $'%button_new_version']:
  .connect ('pressed', Callable (self, '_on_button_open_url_pressed').bind (button))
 ($'%about_close_button')
 ()
 ()
 ()

 _update_current_po_version ():
 Website.current_po_version != '' and $'%button_new_version':
  link: = 'https://itch.io/my-purchases'
  Global.is_for_steam or OS.has_feature ('steam'):
   = 'https://store.steampowered.com/app/1762550/PixelOver/'
  Global.is_free_version:
   = 'https://deakcor.itch.io/pixelover#purchase'
  '%button_new_version'.tooltip_text = link
  '%new_version_container'.visible = POVersionComparator.is_version_inf (Global.pixelover_version, Website.current_po_version)
  '%button_new_version'.text = 'new_prerelease_version_available' if POVersionComparator.is_version_prerelease (Website.current_po_version) else 'new_version_available'

 set_com_list ():
 ! com_list:
  
 .smart_clear ()
 root: = com_list.create_item ()
 item: = com_list.create_item (root)
 .set_text (0, tr ('Community'))
 .set_icon (0, Global.community_icon)
 .set_metadata (0, 'https://steamcommunity.com/app/1762550' if Global.is_for_steam or OS.has_feature ('steam') else 'https://deakcor.itch.io/pixelover/community')
 .set_tooltip_text (0, 'https://steamcommunity.com/app/1762550' if Global.is_for_steam or OS.has_feature ('steam') else 'https://deakcor.itch.io/pixelover/community')

 .set_text (1, tr ('Docs and tutorials'))
 .set_icon (1, Global.doc_icon)
 .set_metadata (1, Website.get_docs_url ())
 .set_tooltip_text (1, Website.get_docs_url ())

 = com_list.create_item (root)

 .set_text (0, '(Twitter)')
 .set_icon (0, Global.x_icon)
 .set_metadata (0, 'https://twitter.com/search?q=%23PixelOver')
 .set_tooltip_text (0, '#PixelOver')


 .set_text (1, 'Discord')
 .set_icon (1, Global.discord_icon)
 .set_metadata (1, 'https://discord.gg/NGTp5ThFxX')


 = com_list.create_item (root)

 .set_text (0, 'Instagram')
 .set_icon (0, Global.instagram_icon)
 .set_metadata (0, 'https://www.instagram.com/pixeloverapp/')
 .set_tooltip_text (0, '@pixeloverapp')

 .set_text (1, 'Youtube')
 .set_icon (1, Global.youtube_icon)
 .set_metadata (1, 'https://youtube.com/playlist?list=PL9VZHumopY-nrA-59yZ_7GamTG4D0Kuc0')
 .set_tooltip_text (1, 'Devlogs playlist')

 .finish_init ()


 _on_com_list_items_clicked ():
 ! com_list:
  
 k in com_list.get_selected_items_metadata ():
  k is String and k != '':
   .shell_open (k)

 _on_button_open_url_pressed (button: Button):
 button.tooltip_text != '':
  .shell_open (button.tooltip_text)

 _on_about_close_button_pressed ():
 ()

 third_parties: = {
 : 'https://github.com/BrutPitt/glslSmartDeNoise',
 : 'https://github.com/MeanLight-Studio/piximp',
 : 'https://github.com/Ezcha/gd-obj',
 : 'https://github.com/nobuyukinyuu/godot-omniscale',
 : 'https://torcado.com/cleanEdge/',
 : 'https://github.com/exoticorn/exoquant',
 : 'https://giflib.sourceforge.net',
 : 'https://github.com/artem-ogre/CDT',
 : 'https://fonts.google.com/noto/specimen/Noto+Sans',
 : 'http://www.styleseven.com/php/get_product.php?product=Mini%20Pixel-7'


 translators: = {
 : 'separator',
 : 'https://crowdin.com/profile/akuaping',
 : 'https://crowdin.com/profile/being09',
 : 'https://crowdin.com/profile/chzxxuanzheng',
 : 'https://github.com/piexlEcho',
 : 'https://github.com/helihydrogen',
 : 'https://crowdin.com/profile/qcc616549923',
 : 'https://crowdin.com/profile/nadamujojo',
 : 'https://itch.io/profile/pipeyume',
 : 'https://crowdin.com/profile/wwzdeathwwz',
 : 'separator',
 : '',
 : 'https://crowdin.com/profile/neac',
 : 'https://crowdin.com/profile/203f',
 : 'separator',
 : 'https://crowdin.com/profile/h427ur',
 : 'https://itch.io/profile/ssangq',
 : 'https://www.youtube.com/channel/UC5xucFiNQplgQy6GH-V_J2w',
 : 'https://crowdin.com/profile/dandymen00',
 : 'separator',
 : 'https://github.com/wu0lss4j',
 : 'separator',
 : 'https://crowdin.com/profile/uabart',
 : 'https://crowdin.com/profile/mark.besperstov',
 : '',
 : 'separator',
 : 'https://twitter.com/JJHaggar',
 : 'https://twitter.com/NotLess7',
 : 'https://www.deviantart.com/ocelot33',
 : 'https://ca3studio.itch.io/'



 _init_items ():
 popup: PopupMenu = third_party_button.get_popup ()
 .clear ()
 k in third_parties.keys ():

  .add_item (k)
  .set_item_metadata (popup.get_item_count () - 1, third_parties [k])
  .set_item_tooltip (popup.get_item_count () - 1, popup.get_item_metadata (popup.get_item_count () - 1))

 .connect ('index_pressed', Callable (self, 'on_idx_pressed').bind (third_party_button))


 = translators_button.get_popup ()
 .clear ()
 k in translators.keys ():
  translators [k] == 'separator':
   .add_separator (k)
  :
   .add_item (k)
   .set_item_metadata (popup.get_item_count () - 1, translators [k])
   .set_item_tooltip (popup.get_item_count () - 1, popup.get_item_metadata (popup.get_item_count () - 1))

 .connect ('index_pressed', Callable (self, 'on_idx_pressed').bind (translators_button))

 on_idx_pressed (idx, button):
 popup: PopupMenu = button.get_popup ()
 url = popup.get_item_metadata (idx)
 url != '':
  .shell_open (url)