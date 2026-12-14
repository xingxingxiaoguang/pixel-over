class_name DbItems

 base_transitions: Array = [{'text': 'Linear', 'value': Tween.TRANS_LINEAR, 'icon': preload ('res://asset/icons/animation/linear_in.png')},
 'text': 'Sine', 'value': Tween.TRANS_SINE, 'icon': preload ('res://asset/icons/animation/sin_in.png')},
 'text': 'Quad', 'value': Tween.TRANS_QUAD, 'icon': preload ('res://asset/icons/animation/sin_in.png')},
 'text': 'Cubic', 'value': Tween.TRANS_CUBIC, 'icon': preload ('res://asset/icons/animation/quad_in.png')},
 'text': 'Quart', 'value': Tween.TRANS_QUART, 'icon': preload ('res://asset/icons/animation/quad_in.png')},
 'text': 'Quint', 'value': Tween.TRANS_QUINT, 'icon': preload ('res://asset/icons/animation/quad_in.png')},
 'text': 'Expo', 'value': Tween.TRANS_EXPO, 'icon': preload ('res://asset/icons/animation/exp_in.png')},
 'text': 'Circ', 'value': Tween.TRANS_CIRC, 'icon': preload ('res://asset/icons/animation/circ.png')},
 'text': 'transition_back', 'value': Tween.TRANS_BACK, 'icon': preload ('res://asset/icons/animation/back_in.png')},
 'text': 'Bounce', 'value': Tween.TRANS_BOUNCE, 'icon': preload ('res://asset/icons/animation/bounce.png')},
 'text': 'Elastic', 'value': Tween.TRANS_ELASTIC, 'icon': preload ('res://asset/icons/animation/elastic.png')},
 'text': 'Spring', 'value': Tween.TRANS_SPRING, 'icon': preload ('res://asset/icons/animation/spring.png')},

 'text': 'Constant', 'value': -2, 'icon': preload ('res://asset/icons/animation/constant_in.png')}]

 items: Dictionary = {
 : [{'text': 'Linear', 'value': Vector2.ZERO, 'icon': preload ('res://asset/icons/animation/linear_in.png')},
 'text': 'Sine', 'value': Vector2 (0.37, 0), 'icon': preload ('res://asset/icons/animation/sin_in.png')},
 'text': 'Quad', 'value': Vector2 (0.45, 0), 'icon': preload ('res://asset/icons/animation/sin_in.png')},
 'text': 'Cubic', 'value': Vector2 (0.65, 0), 'icon': preload ('res://asset/icons/animation/quad_in.png')},
 'text': 'Quart', 'value': Vector2 (0.76, 0), 'icon': preload ('res://asset/icons/animation/quad_in.png')},
 'text': 'Quint', 'value': Vector2 (0.83, 0), 'icon': preload ('res://asset/icons/animation/quad_in.png')},
 'text': 'Expo', 'value': Vector2 (0.87, 0), 'icon': preload ('res://asset/icons/animation/exp_in.png')},
 'text': 'transition_back', 'value': Vector2 (0.68, -0.6), 'icon': preload ('res://asset/icons/animation/back_in.png')},
 'text': 'Constant', 'value': Vector2 (100.0, 0), 'icon': preload ('res://asset/icons/animation/constant_in.png')}]

: base_transitions,
: base_transitions + [
 'text': 'separator'},
 'text': 'Bezier', 'value': -1, 'icon': preload ('res://asset/icons/animation/bezier.png')}]

: [{'text': 'easing_in', 'value': Tween.EASE_IN},
 'text': 'Out', 'value': Tween.EASE_OUT},
 'text': 'In Out', 'value': Tween.EASE_IN_OUT},
 'text': 'Out In', 'value': Tween.EASE_OUT_IN}]
 'views': [{'text': 'No effects', 'value': Global.View.NO_EFFECTS, 'icon': Global.no_effect_icon}, {'text': 'Preview', 'value': Global.View.PREVIEW, 'icon': Global.preview_icon},

   'text': 'Normal buffer', 'value': Global.View.NORMAL_BUFFER, 'icon': Global.normal_buffer_icon},
   'text': 'Depth buffer', 'value': Global.View.DEPTH_BUFFER, 'icon': Global.depth_buffer_icon}]
 'msaa': [{'text': 'Disabled', 'value': Viewport.MSAA.MSAA_DISABLED}, {'text': '2x', 'value': Viewport.MSAA.MSAA_2X},

 'text': '4x', 'value': Viewport.MSAA.MSAA_4X},
 'text': '8x', 'value': Viewport.MSAA.MSAA_8X}]

: [{'text': 'Top Left', 'value': Vector2 (0, 0), 'icon': Global.pivot_top_left_icon}, {'text': 'Top Center', 'value': Vector2 (0.5, 0), 'icon': Global.pivot_top_center_icon}, {'text': 'Top Right', 'value': Vector2 (1, 0), 'icon': Global.pivot_top_right_icon}, {'text': 'separator', 'value': None}, {'text': 'Center Left', 'value': Vector2 (0, 0.5), 'icon': Global.pivot_center_left_icon}, {'text': 'Center', 'value': Vector2 (0.5, 0.5), 'icon': Global.pivot_center_center_icon}, {'text': 'Center Right', 'value': Vector2 (1, 0.5), 'icon': Global.pivot_center_right_icon}, {'text': 'separator', 'value': None}, {'text': 'Bottom Left', 'value': Vector2 (0, 1), 'icon': Global.pivot_bottom_left_icon}, {'text': 'Bottom Center', 'value': Vector2 (0.5, 1), 'icon': Global.pivot_bottom_center_icon}, {'text': 'Bottom Right', 'value': Vector2 (1, 1), 'icon': Global.pivot_bottom_right_icon}, {'text': 'separator', 'value': None}, {'text': 'Custom', 'value': 0, 'icon': Global.pivot_none_icon}












   ,
   : [{'text': 'None', 'value': 0}, {'text': 'OmniScale', 'value': 1}, {'text': 'Fast RotSprite', 'value': 2}, {'text': 'cleanEdge', 'value': 3}]
