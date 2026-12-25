# Foundation API Reference

## Package `decimal`

### Types

#### `Decimal`

A decimal number that is exact, whatever its size. It keeps its places, so
that `1.50` stays `1.50`. Every method returns a new number.

```foundation
struct Decimal
```

##### Methods

###### `Abs`

Returns the number without its sign.

```foundation
fn Abs(self) Decimal
```

###### `Add`

Returns the exact sum, with the places of the number that has more.

```foundation
fn Add(self, other Decimal) Decimal
```

###### `AsFloat`

Returns the number of binary64 that is nearest.

```foundation
fn AsFloat(self) f64
```

###### `AsInt`

Returns the whole number before the point.

```foundation
fn AsInt(self) Int
```

###### `Compare`

Returns -1 when this number is smaller, 1 when it is larger and 0 when
both are as large. `1.5` and `1.50` are.

```foundation
fn Compare(self, other Decimal) i32
```

###### `Copy`

Returns the same number again.

```foundation
fn Copy(self) Decimal
```

###### `Digits`

Returns the number without its point, so that `1.50` gives 150.

```foundation
fn Digits(self) Int
```

###### `Divide`

Returns the quotient with this many places. A divisor of zero panics.

```foundation
fn Divide(self, by Decimal, places usize, rounding Rounding) Decimal
```

###### `Equal`

Tells whether both numbers are as large.

```foundation
fn Equal(self, other Decimal) bool
```

###### `IsNegative`

Tells whether the number is below zero.

```foundation
fn IsNegative(self) bool
```

###### `IsZero`

Tells whether the number is zero.

```foundation
fn IsZero(self) bool
```

###### `Mul`

Returns the exact product, with the places of both numbers together.

```foundation
fn Mul(self, other Decimal) Decimal
```

###### `Negate`

Returns the number with the other sign.

```foundation
fn Negate(self) Decimal
```

###### `Places`

Counts the digits after the point.

```foundation
fn Places(self) usize
```

###### `Power`

Returns the number times itself as often as told, exactly.

```foundation
fn Power(self, times u32) Decimal
```

###### `Rest`

Returns the rest of a division whose quotient is rounded towards zero.
It has the sign of this number. A divisor of zero panics.

```foundation
fn Rest(self, by Decimal) Decimal
```

###### `Round`

Returns the number with this many places. More places are zeros.

```foundation
fn Round(self, places usize, rounding Rounding) Decimal
```

###### `Share`

Splits a number into parts that are as large as they can be while they
add up to it again, as a bill is shared. The first parts get what is left
over in the last place. A count of zero panics.

```foundation
fn Share(self, count u64, visit fn(Decimal) void) void
```

###### `Sqrt`

Returns the square root with this many places, rounded towards zero, or
nothing below zero.

```foundation
fn Sqrt(self, places usize) Option<Decimal>
```

###### `Sub`

Returns the exact difference, with the places of the number that has
more.

```foundation
fn Sub(self, other Decimal) Decimal
```

###### `Text`

Writes the number with all its places, such as `-1234.50`.

```foundation
fn Text(self) String
```

###### `Trim`

Returns the number without the zeros at the end of its places.

```foundation
fn Trim(self) Decimal
```

### Enums

#### `Rounding`

Tells which way a number goes when it has too many places.

```foundation
enum Rounding
```

Variants:

- `HalfEven`

  To the nearest number, and to the one with an even last digit when both
  are as near. Sums of many such numbers stay fair.
- `HalfUp`

  To the nearest number, and away from zero when both are as near, as
  people learn it in school.
- `HalfDown`

  To the nearest number, and towards zero when both are as near.
- `Up`

  Away from zero.
- `Down`

  Towards zero.
- `Ceiling`

  Towards the larger number.
- `Floor`

  Towards the smaller number.

### Functions

#### `FromFloat`

Makes the shortest number that is read as this one of binary64, so that 0.1
gives `0.1`. Returns nothing for infinities and what is no number.

```foundation
fn FromFloat(value f64) Option<Decimal>
```

#### `FromI64`

Makes a number from its digits, so that 150 with two places is `1.50`.

```foundation
fn FromI64(digits i64, places usize) Decimal
```

#### `New`

Makes a number from its digits, so that 150 with two places is `1.50`.

```foundation
fn New(digits Int, places usize) Decimal
```

#### `Parse`

Reads a number such as `12`, `-0.50`, `.5` or `1.5e-7`. Powers of ten beyond
a hundred thousand are refused, so that a short text cannot ask for a huge
number.

```foundation
fn Parse(value String) Option<Decimal>
```
