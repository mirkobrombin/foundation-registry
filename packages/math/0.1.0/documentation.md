# Foundation API Reference

## Package `math`

### Functions

#### `Acos`

Returns the angle with this cosine, from 0 to half a turn. Not a number
outside -1 to 1.

```foundation
fn Acos(value f64) f64
```

#### `Acosh`

Returns the number with this hyperbolic cosine. Not a number below 1.

```foundation
fn Acosh(value f64) f64
```

#### `Asin`

Returns the angle with this sine, from minus to plus a quarter turn. Not a
number outside -1 to 1.

```foundation
fn Asin(value f64) f64
```

#### `Asinh`

Returns the number with this hyperbolic sine.

```foundation
fn Asinh(value f64) f64
```

#### `Atan`

Returns the angle with this tangent, from minus to plus a quarter turn.

```foundation
fn Atan(value f64) f64
```

#### `Atan2`

Returns the angle of the point with these coordinates, from minus to plus
half a turn. The height comes first.

```foundation
fn Atan2(y f64, x f64) f64
```

#### `Atanh`

Returns the number with this hyperbolic tangent. Infinite for -1 and 1, and
not a number beyond them.

```foundation
fn Atanh(value f64) f64
```

#### `Cbrt`

Returns the cube root, which numbers below 0 have too.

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

#### `Degrees`

Turns radians into degrees.

```foundation
fn Degrees(radians f64) f64
```

#### `E`

Returns the base of the natural logarithm.

```foundation
fn E() f64
```

#### `Erf`

Returns the error function, the share of a normal distribution within a
distance.

```foundation
fn Erf(value f64) f64
```

#### `Erfc`

Returns 1 less the error function. It stays exact for large numbers, where
the subtraction would give 0.

```foundation
fn Erfc(value f64) f64
```

#### `Exp2`

Returns 2 raised to a power.

```foundation
fn Exp2(value f64) f64
```

#### `ExpLess1`

Returns e raised to a power, less 1. It stays exact for powers near 0, where
the subtraction would lose the digits.

```foundation
fn ExpLess1(value f64) f64
```

#### `Gamma`

Returns the gamma function, which gives the factorial of the number below a
whole one.

```foundation
fn Gamma(value f64) f64
```

#### `Hypot`

Returns the length of the diagonal, without an overflow on the way.

```foundation
fn Hypot(left f64, right f64) f64
```

#### `Log10`

Returns the logarithm to base 10: negative infinity for 0, and not a number
below 0.

```foundation
fn Log10(value f64) f64
```

#### `Log1Plus`

Returns the natural logarithm of 1 plus a number. It stays exact for numbers
near 0, where the sum would lose the digits.

```foundation
fn Log1Plus(value f64) f64
```

#### `Log2`

Returns the logarithm to base 2: negative infinity for 0, and not a number
below 0.

```foundation
fn Log2(value f64) f64
```

#### `LogGamma`

Returns the natural logarithm of the gamma function without its sign, which
stays finite where the function itself is too large.

```foundation
fn LogGamma(value f64) f64
```

#### `MulAdd`

Multiplies and adds, and rounds only once.

```foundation
fn MulAdd(left f64, right f64, add f64) f64
```

#### `Next`

Returns the next number that binary64 has towards another one.

```foundation
fn Next(value f64, towards f64) f64
```

#### `Pi`

Returns the ratio of a circle's circumference to its diameter.

```foundation
fn Pi() f64
```

#### `Pow`

Returns a number raised to a power. Not a number when the base is below 0 and
the power is not whole.

```foundation
fn Pow(base f64, power f64) f64
```

#### `Radians`

Turns degrees into radians.

```foundation
fn Radians(degrees f64) f64
```

#### `Rest`

Returns the rest of a division whose quotient is rounded towards zero. The
rest is exact and has the sign of the first number.

```foundation
fn Rest(value f64, by f64) f64
```

#### `Sin`

Returns the sine of an angle in radians.

```foundation
fn Sin(value f64) f64
```

#### `Sinh`

Returns the hyperbolic sine.

```foundation
fn Sinh(value f64) f64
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

#### `Tau`

Returns a whole turn in radians, twice `Pi`.

```foundation
fn Tau() f64
```
