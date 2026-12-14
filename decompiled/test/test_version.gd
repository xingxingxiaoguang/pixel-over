extends Control

 _ready ():
 ()
 test_versions: = []
 .push_back ('0.15.2')
 .push_back ('0.15.2.0.1')
 .push_back ('0.15')
 .push_back ('0.15.2.0.1-rc1')
 .push_back ('0.15.2.0.1-beta1')
 .push_back ('0.15.2.0.1-beta2')
 .shuffle ()
 test_versions2: = test_versions.duplicate ()
 .shuffle ()
 v1 in test_versions:
  v2 in test_versions2:
   (v1, v2)


 _compare (v1: String, v2: String):
 ('')
 ('compare %s with %s' % [v1, v2])
 ('comparison : ', POVersionComparator.compare_version (v1, v2))
 ('is equal : ', POVersionComparator.is_version_equal (v1, v2))
 ('is inferior : ', POVersionComparator.is_version_inf (v1, v2))
 ('is sup or equal : ', POVersionComparator.is_version_sup_or_equal (v1, v2))
 ('is pre-release : ', POVersionComparator.is_version_prerelease (v1))