# Foundation API Reference

## Package `sinty.keyframes`

### Types

#### `AnimatedValue`

```foundation
struct AnimatedValue
```

Implements: `Handle<AnimatedValue>`.

##### Methods

###### `Animated`

```foundation
fn Animated(self) bool
```

###### `At`

```foundation
fn At(self, time i64) f64
```

###### `ClearKeys`

```foundation
fn ClearKeys(self) void
```

###### `Clone`

```foundation
fn Clone(self) AnimatedValue
```

###### `Copy`

```foundation
fn Copy(self) AnimatedValue
```

###### `Equals`

```foundation
fn Equals(self, other AnimatedValue) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IndexAt`

```foundation
fn IndexAt(self, time i64) i32
```

###### `Integral`

```foundation
fn Integral(self, from i64, to i64, steps i32) f64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Keys`

```foundation
fn Keys(self) List<Keyframe>
```

###### `MoveKey`

```foundation
fn MoveKey(self, from i64, to i64) void
```

###### `NextKey`

```foundation
fn NextKey(self, time i64) i64
```

###### `PreviousKey`

```foundation
fn PreviousKey(self, time i64) i64
```

###### `RemoveKey`

```foundation
fn RemoveKey(self, time i64) bool
```

###### `Same`

```foundation
fn Same(self, other AnimatedValue) bool
```

###### `SetAt`

```foundation
fn SetAt(self, time i64, v f64) void
```

###### `SetKey`

```foundation
fn SetKey(self, time i64, v f64, interpolation Interpolation) void
```

###### `SetKeys`

```foundation
fn SetKeys(self, value List<Keyframe>) void
```

###### `SetValue`

```foundation
fn SetValue(self, value f64) void
```

###### `Shift`

```foundation
fn Shift(self, delta i64) void
```

###### `ToJson`

```foundation
fn ToJson(self) Node
```

###### `Value`

```foundation
fn Value(self) f64
```

#### `Keyframe`

```foundation
struct Keyframe
```

Implements: `Handle<Keyframe>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Keyframe
```

###### `Copy`

```foundation
fn Copy(self) Keyframe
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `InX`

```foundation
fn InX(self) f64
```

###### `InY`

```foundation
fn InY(self) f64
```

###### `Interpolation`

```foundation
fn Interpolation(self) Interpolation
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `OutX`

```foundation
fn OutX(self) f64
```

###### `OutY`

```foundation
fn OutY(self) f64
```

###### `Same`

```foundation
fn Same(self, other Keyframe) bool
```

###### `SetInX`

```foundation
fn SetInX(self, value f64) void
```

###### `SetInY`

```foundation
fn SetInY(self, value f64) void
```

###### `SetInterpolation`

```foundation
fn SetInterpolation(self, value Interpolation) void
```

###### `SetOutX`

```foundation
fn SetOutX(self, value f64) void
```

###### `SetOutY`

```foundation
fn SetOutY(self, value f64) void
```

###### `SetTime`

```foundation
fn SetTime(self, value i64) void
```

###### `SetValue`

```foundation
fn SetValue(self, value f64) void
```

###### `Time`

```foundation
fn Time(self) i64
```

###### `Value`

```foundation
fn Value(self) f64
```

### Enums

#### `Interpolation`

```foundation
enum Interpolation
```

Variants:

- `Hold`
- `Linear`
- `Bezier`
- `EaseIn`
- `EaseOut`
- `EaseInOut`

### Functions

#### `AnimatedValueBezier`

```foundation
fn AnimatedValueBezier(p1 f64, p2 f64, u f64) f64
```

#### `AnimatedValueCubic`

```foundation
fn AnimatedValueCubic(x1 f64, y1 f64, x2 f64, y2 f64, s f64) f64
```

#### `AnimatedValueFromJson`

```foundation
fn AnimatedValueFromJson(node Node, fallback f64) AnimatedValue
```

#### `AnimatedValueShape`

```foundation
fn AnimatedValueShape(a Keyframe, b Keyframe, s f64) f64
```

#### `InterpolationAll`

```foundation
fn InterpolationAll() List<Interpolation>
```

#### `InterpolationFromKey`

```foundation
fn InterpolationFromKey(key String) Interpolation
```

#### `InterpolationOf`

/ Returns the value with a number, or the first one.

```foundation
fn InterpolationOf(value i32) Interpolation
```

#### `NewAnimatedValue`

```foundation
fn NewAnimatedValue(value f64) AnimatedValue
```

#### `NewKeyframe`

```foundation
fn NewKeyframe(time i64, value f64, interpolation Interpolation) Keyframe
```

#### `NoAnimatedValue`

```foundation
fn NoAnimatedValue() AnimatedValue
```

#### `NoKeyframe`

```foundation
fn NoKeyframe() Keyframe
```
