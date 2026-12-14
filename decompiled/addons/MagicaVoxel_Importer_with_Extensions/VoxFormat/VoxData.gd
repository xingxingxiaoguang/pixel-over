const Model = preload ('./Model.gd');

 models = {0: Model.new ()};
 current_index = -1;
 colors: Array;
 nodes = {};
 materials = {};
 layers = {};

 get_model ():
 (! models.has (current_index)):
  [current_index] = Model.new ();
 models [current_index];