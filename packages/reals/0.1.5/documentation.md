# Foundation API Reference

## Package `reals`

### Types

#### `Scanned`

What Scan read.

```foundation
struct Scanned
```

Fields:

- `Value f64`

  Holds the number read, 0 when none was.
- `Used u64`

  Counts the bytes the number took, 0 when there was none.
- `Overflow bool`

  Tells that the number was too large for binary64.

### Functions

#### `Abs`

Returns a number without its sign.

```foundation
fn Abs(value f64) f64
```

#### `Bits`

Returns the IEEE 754 binary64 bits of a number.

```foundation
fn Bits(value f64) u64
```

#### `Ceil`

Returns the smallest whole number that is not below the value.

```foundation
fn Ceil(value f64) f64
```

#### `Clamped`

Returns a number kept between two bounds.

```foundation
fn Clamped(value f64, low f64, high f64) f64
```

#### `Exp`

Returns e raised to a power.

```foundation
fn Exp(power f64) f64
```

#### `Fixed`

Writes a number with a fixed count of digits after the point, at most
17. A number that is infinite or not a number gives an empty text.

```foundation
fn Fixed(value f64, decimals u32) String
```

#### `Floor`

Returns the largest whole number that is not above the value.

```foundation
fn Floor(value f64) f64
```

#### `FromBits`

Returns the number IEEE 754 binary64 bits stand for.

```foundation
fn FromBits(bits u64) f64
```

#### `General`

Writes a number as C's `%.*g` writes it with `digits` significant digits,
at most 17: trailing zeros dropped, an exponent for very large or small
numbers, `inf` and `nan` as they are. The point is always `.`.

```foundation
fn General(value f64, digits u32) String
```

#### `Larger`

Returns the larger of two numbers.

```foundation
fn Larger(left f64, right f64) f64
```

#### `Log`

Returns the natural logarithm: negative infinity for 0, and not a number
below 0.

```foundation
fn Log(value f64) f64
```

#### `Of`

Returns a whole number as a real one. Past 2 to the 53rd it is the
nearest real number, not the same one.

```foundation
fn Of(value i64) f64
```

#### `OfUnsigned`

Returns an unsigned whole number as a real one, with the same limit as
`Of`.

```foundation
fn OfUnsigned(value u64) f64
```

#### `Rounded`

Returns the nearest whole number, a half going away from zero.

```foundation
fn Rounded(value f64) f64
```

#### `Scan`

Reads the number at the start of a text as C's `strtod` does in the C
locale: leading spaces, a sign, decimal or hexadecimal digits with a
point and an exponent, `inf`, `infinity` and `nan`.

```foundation
fn Scan(value String) Scanned
```

#### `Shortest`

Writes a number with the fewest digits that read back as the same
number, the way JSON carries it: `0.1`, `97.5`, `1e+21`. A number that
is infinite or not a number gives an empty text.

```foundation
fn Shortest(value f64) String
```

#### `Smaller`

Returns the smaller of two numbers.

```foundation
fn Smaller(left f64, right f64) f64
```

#### `Sqrt`

Returns the square root; not a number below 0.

```foundation
fn Sqrt(value f64) f64
```

#### `Truncated`

Returns the whole part as a real number, rounded toward zero.

```foundation
fn Truncated(value f64) f64
```

#### `Whole`

Returns the whole part of a number, what follows the point dropped. A
number too large for 64 bits gives the nearest one that fits, and one
that is not a number gives 0.

```foundation
fn Whole(value f64) i64
```
