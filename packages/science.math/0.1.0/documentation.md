# Foundation API Reference

## Package `science.math`

### Types

#### `Close`

A value and how far it can be from the true one.

```foundation
struct Close
```

Fields:

- `Value Pair`

  The value.
- `Error f64`

  The distance is below this.

#### `Grown`

value * 2 ^ Power.

```foundation
struct Grown
```

Fields:

- `Value Pair`

  The first factor.
- `Power i64`

  The power of two.

#### `Pair`

Two numbers whose exact sum is the value. Together they keep about 106 bits.

```foundation
struct Pair
```

Fields:

- `High f64`

  The f64 closest to the value.
- `Low f64`

  What is missing to it.

#### `Plain`

What a logarithm gives for zero, NaN, infinity and numbers below zero.

```foundation
struct Plain
```

Fields:

- `Known bool`

  Whether no calculation is needed.
- `Value f64`

  The result, or the argument when a calculation is needed.

#### `SineAndCosine`

A sine and a cosine of the same angle.

```foundation
struct SineAndCosine
```

Fields:

- `Sine f64`

  The sine.
- `Cosine f64`

  The cosine.

#### `Split`

A value of Part * 2 ^ Power, with Part from 1 to 2.

```foundation
struct Split
```

Fields:

- `Part f64`

  From 1 to 2.
- `Power i64`

  The power of two.

#### `Turned`

Turns of 1 / 64 of half a circle, and the rest.

```foundation
struct Turned
```

Fields:

- `Steps i64`

  From 0 to 127.
- `Rest Pair`

  In radians.

### Functions

#### `Acos`

Returns the angle in radians that has this cosine, from 0 to pi.

```foundation
fn Acos(value f64) f64
```

#### `Asin`

Returns the angle in radians that has this sine, from -pi / 2 to pi / 2.

```foundation
fn Asin(value f64) f64
```

#### `Atan`

Returns the angle in radians that has this tangent, from -pi / 2 to pi / 2.

```foundation
fn Atan(value f64) f64
```

#### `Atan2`

Returns the angle in radians from the x axis to the point (x, y), from -pi
to pi.

```foundation
fn Atan2(y f64, x f64) f64
```

#### `Bits`

Returns the 64 bits of a number.

```foundation
fn Bits(value f64) u64
```

#### `Cbrt`

Returns the cube root.

```foundation
fn Cbrt(value f64) f64
```

#### `Cos`

Returns the cosine of an angle in radians.

```foundation
fn Cos(value f64) f64
```

#### `Cosh`

Returns the hyperbolic cosine.

```foundation
fn Cosh(value f64) f64
```

#### `Exp`

Returns e raised to a power.

```foundation
fn Exp(value f64) f64
```

#### `ExpM1`

Returns e raised to a power, minus 1. It keeps its precision when the value
is close to zero.

```foundation
fn ExpM1(value f64) f64
```

#### `FromBits`

Returns the number that has these 64 bits.

```foundation
fn FromBits(value u64) f64
```

#### `Hypot`

Returns the length of the hypotenuse, the square root of left * left + right
* right, without overflow on the way.

```foundation
fn Hypot(left f64, right f64) f64
```

#### `Log`

Returns the natural logarithm.

```foundation
fn Log(value f64) f64
```

#### `Log10`

Returns the logarithm to base 10.

```foundation
fn Log10(value f64) f64
```

#### `Log1P`

Returns the natural logarithm of 1 + value. It keeps its precision when the
value is close to zero.

```foundation
fn Log1P(value f64) f64
```

#### `Log2`

Returns the logarithm to base 2.

```foundation
fn Log2(value f64) f64
```

#### `Pow`

Returns a base raised to a power.

```foundation
fn Pow(base f64, exponent f64) f64
```

#### `Sin`

Returns the sine of an angle in radians.

```foundation
fn Sin(value f64) f64
```

#### `SinCos`

Returns what Sin and Cos return for an angle, in less time than the two take
one after the other.

```foundation
fn SinCos(value f64) SineAndCosine
```

#### `Sinh`

Returns the hyperbolic sine.

```foundation
fn Sinh(value f64) f64
```

#### `SoftSqrt`

Returns the same as Sqrt, always from additions, multiplications and
divisions. It exists for the tests.

```foundation
fn SoftSqrt(value f64) f64
```

#### `Sqrt`

Returns the square root. IEEE 754 fixes every bit of it, so the C library
can compute it.

```foundation
fn Sqrt(value f64) f64
```

#### `Tan`

Returns the tangent of an angle in radians.

```foundation
fn Tan(value f64) f64
```

#### `Tanh`

Returns the hyperbolic tangent.

```foundation
fn Tanh(value f64) f64
```
