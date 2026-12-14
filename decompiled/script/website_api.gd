extends Node

 current_po_version_updated ()
 current_news_updated ()

 current_po_version: = ''
 current_news: = []

 _cache_path: = 'user://news_cache.cfg'

 http: HTTPRequest = HTTPRequest.new ()
 requesting: = False

 get_base_url () -> String:
 'https://pixelover.io'

 get_roadmap_url () -> String:
 get_base_url ().path_join ('roadmap')

 get_docs_url () -> String:
 'https://docs.pixelover.io'

 get_roadmap_data_url ():
 get_base_url ().path_join ('api').path_join ('roadmap').path_join ('data.md')

 request_roadmap_data ():
 (get_roadmap_data_url ())

 _request_url (url: String):
 requesting:
  
 err = http.request (url)
 err == OK:
  = True

 _ready ():
 ()
 .connect ('request_completed', Callable (self, '_on_http_request_completed'))
 (http)


 _on_http_request_completed (_result: int, _response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
 text: String = body.get_string_from_ascii ()
 (text)
 = False

 _parse_roadmap (text: String):
 test_json_conv: JSON = JSON.new ()
 error: Error = test_json_conv.parse (text)
 res: Variant = test_json_conv.get_data ()
 ! res is Dictionary:
  
 error != OK:
  
 devlogs = res.get ('devlogs')
 ! devlogs is Array:
  
 = []
 devlog in devlogs:
  devlog_data = devlog.get ('devlog')
  ! devlog_data is Dictionary:
   
  devlog_data.get ('hide', False):
   
  devlog_data.get ('version', '') != '':
   .push_back (devlog_data)
 .sort_custom (_sort_news)
 news in current_news:
  version = news.get ('version')
  POVersionComparator.is_version_valid (version):
   = version
   .emit ()
   
 .emit ()
 ()

 _sort_news (a: Dictionary, b: Dictionary):
 a.get ('version') == 'soon':
  True
 b.get ('version') == 'soon':
  False
 POVersionComparator.is_version_sup_or_equal (a.get ('version'), b.get ('version'))

 load_cache ():
 config: = ConfigFile.new ()
 err: = config.load (_cache_path)
 err == OK:
  = config.get_value ('pixelover', 'version', '')
  = config.get_value ('pixelover', 'news', [])

 save_cache ():
 config: = ConfigFile.new ()
 current_po_version != '':
  .set_value ('pixelover', 'version', current_po_version)
  .set_value ('pixelover', 'news', current_news)
  .save (_cache_path)