class_name Easing







































 Back:

 func EaseIn (t: float, b: float, c: float, d: float, s: float = 1.70158) -> float:
  = t / d
  c * t * t * ((s + 1) * t - s) + b

 func EaseOut (t: float, b: float, c: float, d: float, s: float = 1.70158) -> float:
  = t / d - 1
  c * (t * t * ((s + 1) * t + s) + 1) + b

 func EaseInOut (t: float, b: float, c: float, d: float, s: float = 1.70158) -> float:
  = t / d * 2
  = s * 1.525
  t < 1:
   c / 2 * (t * t * ((s + 1) * t - s)) + b
  = t - 2
  c / 2 * (t * t * ((s + 1) * t + s) + 2) + b

 func EaseOutIn (t: float, b: float, c: float, d: float, s: float = 1.70158) -> float:
  EaseOut (t * 2, b, c / 2, d, s) if t < d / 2 else EaseIn ((t * 2) - d, b + c / 2, c / 2, d, s)

 Bounce:

 func EaseOut (t: float, b: float, c: float, d: float) -> float:
  = t / d
  t < 1 / 2.75:
   c * (7.5625 * t * t) + b
  t < 2 / 2.75:
   = t - (1.5 / 2.75)
   c * (7.5625 * t * t + 0.75) + b
  t < 2.5 / 2.75:
   = t - (2.25 / 2.75)
   c * (7.5625 * t * t + 0.9375) + b
  :
   = t - (2.625 / 2.75)
   c * (7.5625 * t * t + 0.984375) + b

 func EaseIn (t: float, b: float, c: float, d: float) -> float:
  c - EaseOut (d - t, 0, c, d) + b

 func EaseInOut (t: float, b: float, c: float, d: float) -> float:
  (t < d / 2):
   EaseIn (t * 2, 0, c, d) * 0.5 + b
  :
   EaseOut (t * 2 - d, 0, c, d) * 0.5 + c * 0.5 + b

 func EaseOutIn (t: float, b: float, c: float, d: float) -> float:
  EaseOut (t * 2, b, c / 2, d) if t < d / 2 else EaseIn ((t * 2) - d, b + c / 2, c / 2, d)

 Circ:

 func EaseIn (t: float, b: float, c: float, d: float) -> float:
  = t / d
  - c * (sqrt (1 - t * t) - 1) + b

 func EaseOut (t: float, b: float, c: float, d: float) -> float:
  = t / d - 1
  c * sqrt (1 - t * t) + b

 func EaseInOut (t: float, b: float, c: float, d: float) -> float:
  = t / d * 2
  t < 1:
   - c / 2 * (sqrt (1 - t * t) - 1) + b
  = t - 2
  c / 2 * (sqrt (1 - t * t) + 1) + b

 func EaseOutIn (t: float, b: float, c: float, d: float) -> float:
  EaseOut (t * 2, b, c / 2, d) if t < d / 2 else EaseIn ((t * 2) - d, b + c / 2, c / 2, d)

 Cubic:

 func EaseIn (t: float, b: float, c: float, d: float) -> float:
  = t / d
  c * t * t * t + b

 func EaseOut (t: float, b: float, c: float, d: float) -> float:
  = t / d - 1
  c * (t * t * t + 1) + b

 func EaseInOut (t: float, b: float, c: float, d: float) -> float:
  = t / d * 2
  t < 1:
   c / 2 * t * t * t + b
  = t - 2
  c / 2 * (t * t * t + 2) + b

 func EaseOutIn (t: float, b: float, c: float, d: float) -> float:
  EaseOut (t * 2, b, c / 2, d) if t < d / 2 else EaseIn ((t * 2) - d, b + c / 2, c / 2, d)

 Elastic:

 func EaseIn (t: float, b: float, c: float, d: float, a: float = 0, p: float = 0) -> float:
  t == 0:
   b
  = t / d
  t == 1:
   b + c

  p == 0:
   = d * 0.3

  s: float
  a == 0 or a < abs (c):
   = c
   = p / 4
  :
   = p / (2 * PI) * asin (c / a)

  = t - 1
  - (a * pow (2, 10 * t) * sin ((t * d - s) * (2 * PI) / p)) + b

 func EaseOut (t: float, b: float, c: float, d: float, a: float = 0, p: float = 0) -> float:
  t == 0:
   b
  = t / d
  t == 1:
   b + c

  p == 0:
   = d * 0.3

  s: float
  a == 0:
   = c
   = p / 4
  :
   = p / (2 * PI) * asin (c / a)

  a * pow (2, -10 * t) * sin ((t * d - s) * (2 * PI) / p) + c + b

 func EaseInOut (t: float, b: float, c: float, d: float, a: float = 0, p: float = 0) -> float:
  t == 0:
   b
  = t / d * 2
  t == 2:
   b + c

  p == 0:
   = d * 0.3 * 1.5

  s: float
  a == 0 or a < abs (c):
   = c
   = p / 4
  :
   = p / (2 * PI) * asin (c / a)

  t < 1:
   = t - 1
   -0.5 * (a * pow (2, 10 * t) * sin ((t * d - s) * (2 * PI) / p)) + b
  :
   = t - 1
   a * pow (2, -10 * t) * sin ((t * d - s) * (2 * PI) / p) * 0.5 + c + b

 func EaseOutIn (t: float, b: float, c: float, d: float, a: float = 0, p: float = 0) -> float:
  EaseOut (t * 2, b, c / 2, d, a, p) if t < d / 2 else EaseIn ((t * 2) - d, b + c / 2, c / 2, d, a, p)


 Expo:

 func EaseIn (t: float, b: float, c: float, d: float) -> float:
  b if t == d else c * pow (2, 10 * (t / d - 1)) + b - c * 0.001

 func EaseOut (t: float, b: float, c: float, d: float) -> float:
  b + c if t == d else c * 1.001 * (- pow (2, -10 * t / d) + 1) + b

 func EaseInOut (t: float, b: float, c: float, d: float) -> float:
  (t == 0):
   b
  (t == d):
   b + c
  = t / d * 2
  t < 1:
   c / 2 * pow (2, 10 * (t - 1)) + b - c * 0.0005
  = t - 1
  c / 2 * 1.0005 * (- pow (2, -10 * t) + 2) + b

 func EaseOutIn (t: float, b: float, c: float, d: float) -> float:
  EaseOut (t * 2, b, c / 2, d) if t < d / 2 else EaseIn ((t * 2) - d, b + c / 2, c / 2, d)

 Linear:

 func EaseNone (t: float, b: float, c: float, d: float) -> float:
  c * t / d + b

 func EaseIn (t: float, b: float, c: float, d: float) -> float:
  c * t / d + b

 func EaseOut (t: float, b: float, c: float, d: float) -> float:
  c * t / d + b

 func EaseInOut (t: float, b: float, c: float, d: float) -> float:
  c * t / d + b

 func EaseOutIn (t: float, b: float, c: float, d: float) -> float:
  c * t / d + b

 Quad:

 func EaseIn (t: float, b: float, c: float, d: float) -> float:
  = t / d
  c * t * t + b

 func EaseOut (t: float, b: float, c: float, d: float) -> float:
  = t / d
  - c * t * (t - 2) + b

 func EaseInOut (t: float, b: float, c: float, d: float) -> float:
  = t / d * 2
  c / 2 * t * t + b if t < 1 else - c / 2 * ((t - 1) * (t - 3) - 1) + b

 func EaseOutIn (t: float, b: float, c: float, d: float) -> float:
  EaseOut (t * 2, b, c / 2, d) if t < d / 2 else EaseIn ((t * 2) - d, b + c / 2, c / 2, d)

 Quart:

 func EaseIn (t: float, b: float, c: float, d: float) -> float:
  = t / d
  c * t * t * t * t + b

 func EaseOut (t: float, b: float, c: float, d: float) -> float:
  = t / d - 1
  - c * (t * t * t * t - 1) + b

 func EaseInOut (t: float, b: float, c: float, d: float) -> float:
  = t / d * 2
  t < 1:
   c / 2 * t * t * t * t + b
  :
   = t - 2
   - c / 2 * (t * t * t * t - 2) + b

 func EaseOutIn (t: float, b: float, c: float, d: float) -> float:
  EaseOut (t * 2, b, c / 2, d) if t < d / 2 else EaseIn ((t * 2) - d, b + c / 2, c / 2, d)

 Quint:

 func EaseIn (t: float, b: float, c: float, d: float) -> float:
  = t / d
  c * t * t * t * t * t + b

 func EaseOut (t: float, b: float, c: float, d: float) -> float:
  = t / d - 1
  c * (t * t * t * t * t + 1) + b

 func EaseInOut (t: float, b: float, c: float, d: float) -> float:
  = t / d * 2
  t < 1:
   c / 2 * t * t * t * t * t + b
  :
   = t - 2
   c / 2 * (t * t * t * t * t + 2) + b

 func EaseOutIn (t: float, b: float, c: float, d: float) -> float:
  EaseOut (t * 2, b, c / 2, d) if t < d / 2 else EaseIn ((t * 2) - d, b + c / 2, c / 2, d)

 Sine:

 func EaseIn (t: float, b: float, c: float, d: float) -> float:
  - c * cos (t / d * (PI / 2)) + c + b

 func EaseOut (t: float, b: float, c: float, d: float) -> float:
  c * sin (t / d * (PI / 2)) + b

 func EaseInOut (t: float, b: float, c: float, d: float) -> float:
  - c / 2 * (cos (PI * t / d) - 1) + b

 func EaseOutIn (t: float, b: float, c: float, d: float) -> float:
  EaseOut (t * 2, b, c / 2, d) if t < d / 2 else EaseIn ((t * 2) - d, b + c / 2, c / 2, d)