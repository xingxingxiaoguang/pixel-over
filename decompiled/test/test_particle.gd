@@tool
 Node2D


 var curve: Curve

 Seed:
 s: = 0

 get_value ():
  s

 set_value (new_seed):
  = new_seed

 _init (new_seed):
  = new_seed


 _ready ():
 particles_rid = RenderingServer.particles_create ()
 s: Seed = Seed.new (0)
 sprite2.texture.curve = Curve2D.new ()
 ()





 _draw ():
 (preload ('res://icon.png'), Rect2 (0, 0, 129, 128), False, Color.RED)

 _rand_from_seed (s: Seed):
 tmp = rand_from_seed (s.get_value ())
 .set_value (tmp [1])
 abs (tmp [0] % 65536) / 65535.0

 _rand_from_seed_m1_p1 (s: Seed):
 _rand_from_seed (s) * 2.0 - 1.0

 _on_button_pressed ():
 particles_2d.static_mode = True
 particles_2d.set_use_custom_transform (True)
 animation_player.play ('test')


 _on_button2_pressed ():
 particles_2d.set_use_custom_transform (False)
 animation_player.play ('New Anim')