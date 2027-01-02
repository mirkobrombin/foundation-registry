# Foundation API Reference

## Package `bigint`

### Types

#### `Division`

The outcome of a division.

```foundation
struct Division
```

Fields:

- `Quotient Int`

  Tells how often the divisor fits.
- `Rest Int`

  Holds what is left over.

#### `Int`

A whole number of any size. Every method returns a new number and leaves its
own as it is.

```foundation
struct Int
```

##### Methods

###### `Abs`

Returns the number without its sign.

```foundation
fn Abs(self) Int
```

###### `Add`

Returns the sum.

```foundation
fn Add(self, other Int) Int
```

###### `And`

Returns the bits that are one in both numbers, in two's complement.

```foundation
fn And(self, other Int) Int
```

###### `AsI64`

Returns the number when it fits in 64 bits with a sign.

```foundation
fn AsI64(self) Option<i64>
```

###### `AsU64`

Returns the number when it fits in 64 bits without a sign.

```foundation
fn AsU64(self) Option<u64>
```

###### `Bit`

Tells whether a bit is one, counted from the lowest. Numbers below zero
are in two's complement with ones without end.

```foundation
fn Bit(self, place usize) bool
```

###### `Bits`

Counts the bits of the number without its sign, up to the highest one.

```foundation
fn Bits(self) usize
```

###### `Bytes`

Returns the bytes of the number without its sign, the highest first and
without zeros before them.

```foundation
fn Bytes(self) Octets
```

###### `Compare`

Returns -1 when this number is smaller, 1 when it is larger and 0 when
both are the same.

```foundation
fn Compare(self, other Int) i32
```

###### `Copy`

Returns the same number again.

```foundation
fn Copy(self) Int
```

###### `Divide`

Divides as `/` and `%` do: the quotient is rounded towards zero, and the
rest has the sign of this number. A divisor of zero panics.

```foundation
fn Divide(self, by Int) Division
```

###### `Equal`

Tells whether both numbers are the same.

```foundation
fn Equal(self, other Int) bool
```

###### `Gcd`

Returns the greatest number that divides both, which is never below
zero.

```foundation
fn Gcd(self, other Int) Int
```

###### `InverseMod`

Returns the number whose product with this one leaves a rest of 1, or
nothing when there is none.

```foundation
fn InverseMod(self, modulus Int) Option<Int>
```

###### `IsNegative`

Tells whether the number is below zero.

```foundation
fn IsNegative(self) bool
```

###### `IsOdd`

Tells whether the number is odd.

```foundation
fn IsOdd(self) bool
```

###### `IsPrime`

Tells whether the number is a prime. This is the test of Baillie,
Pomerance, Selfridge and Wagstaff: it is proven right below 2^64, and no
number beyond is known that deceives it.

```foundation
fn IsPrime(self) bool
```

###### `IsZero`

Tells whether the number is zero.

```foundation
fn IsZero(self) bool
```

###### `Mod`

Returns the rest of a division that is never below zero, as arithmetic
with a modulus needs it. A divisor of zero panics.

```foundation
fn Mod(self, by Int) Int
```

###### `Mul`

Returns the product.

```foundation
fn Mul(self, other Int) Int
```

###### `Negate`

Returns the number with the other sign.

```foundation
fn Negate(self) Int
```

###### `NextPrime`

Returns the first prime that is larger than this number.

```foundation
fn NextPrime(self) Int
```

###### `Not`

Returns the number with every bit turned, which is one below its
negative.

```foundation
fn Not(self) Int
```

###### `Or`

Returns the bits that are one in any of both numbers, in two's
complement.

```foundation
fn Or(self, other Int) Int
```

###### `Power`

Returns the number times itself as often as told.

```foundation
fn Power(self, times u64) Int
```

###### `PowerMod`

Returns the rest of this number times itself as often as told, without
ever computing the large number. Below zero the inverse is meant. Returns
nothing for a modulus of zero, or when there is no inverse. The time that
this takes depends on the numbers, so do not use it with secrets.

```foundation
fn PowerMod(self, times Int, modulus Int) Option<Int>
```

###### `ShiftLeft`

Returns the number times two as often as told.

```foundation
fn ShiftLeft(self, count usize) Int
```

###### `ShiftRight`

Returns the number divided by two as often as told, rounded down.

```foundation
fn ShiftRight(self, count usize) Int
```

###### `Sqrt`

Returns the largest number whose square is not larger than this one, or
nothing below zero.

```foundation
fn Sqrt(self) Option<Int>
```

###### `Sub`

Returns the difference.

```foundation
fn Sub(self, other Int) Int
```

###### `Text`

Writes the number in decimal digits.

```foundation
fn Text(self) String
```

###### `TextIn`

Writes the number in a base from 2 to 36, with small letters for the
digits after 9.

```foundation
fn TextIn(self, base u64) String
```

###### `Xor`

Returns the bits that differ in both numbers, in two's complement.

```foundation
fn Xor(self, other Int) Int
```

### Functions

#### `FromBytes`

Makes a number that is not below zero from its bytes, the highest first.

```foundation
fn FromBytes(data Octets) Int
```

#### `FromI64`

Makes a number.

```foundation
fn FromI64(value i64) Int
```

#### `FromU64`

Makes a number.

```foundation
fn FromU64(value u64) Int
```

#### `Parse`

Reads a number in decimal digits, with a sign before it or without.

```foundation
fn Parse(value String) Option<Int>
```

#### `ParseIn`

Reads a number in a base from 2 to 36. Large and small letters are the same.

```foundation
fn ParseIn(value String, base u64) Option<Int>
```
