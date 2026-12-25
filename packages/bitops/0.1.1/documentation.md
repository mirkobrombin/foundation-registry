# Foundation API Reference

## Package `bitops`

### Types

#### `Division`

What a division gives.

```foundation
struct Division
```

Fields:

- `Quotient u64`

  Holds how often the divisor fits.
- `Rest u64`

  Holds what is left.

#### `Wide`

A number of 128 bits.

```foundation
struct Wide
```

Fields:

- `High u64`

  Holds the highest 64 bits.
- `Low u64`

  Holds the lowest 64 bits.

### Functions

#### `Add`

Adds two numbers and keeps the lowest 64 bits.

```foundation
fn Add(left u64, right u64) u64
```

#### `Add32`

Adds two numbers and keeps the lowest 32 bits. Both must fit in 32 bits.

```foundation
fn Add32(left u64, right u64) u64
```

#### `DivWide`

Divides a number of 128 bits by one of 64. Panics when the quotient would
not fit in 64 bits, that is when `high` is not below `by`.

```foundation
fn DivWide(high u64, low u64, by u64) Division
```

#### `LeadingZeros`

Counts the zeros above the highest bit that is one, 64 when there is none.

```foundation
fn LeadingZeros(value u64) u64
```

#### `Left`

Turns the bits to the left: those that leave at the top come back at the
bottom. `by` is taken modulo 64.

```foundation
fn Left(value u64, by u64) u64
```

#### `Left32`

Turns the lowest 32 bits to the left. The others must be zero.

```foundation
fn Left32(value u64, by u64) u64
```

#### `Log2`

Returns the logarithm to the base of two times 256, wrong by less than 5.
This is enough to guess how many bits something takes. Zero gives zero.

```foundation
fn Log2(value u64) u64
```

#### `Mul`

Multiplies two numbers and keeps the lowest 64 bits.

```foundation
fn Mul(left u64, right u64) u64
```

#### `Mul32`

Multiplies two numbers and keeps the lowest 32 bits. Both must fit in 32
bits.

```foundation
fn Mul32(left u64, right u64) u64
```

#### `MulWide`

Multiplies two numbers and keeps all 128 bits.

```foundation
fn MulWide(left u64, right u64) Wide
```

#### `Ones`

Counts the bits that are one.

```foundation
fn Ones(value u64) u64
```

#### `Reverse`

Turns the order of the 64 bits around.

```foundation
fn Reverse(value u64) u64
```

#### `Right`

Turns the bits to the right. `by` is taken modulo 64.

```foundation
fn Right(value u64, by u64) u64
```

#### `Right32`

Turns the lowest 32 bits to the right. The others must be zero.

```foundation
fn Right32(value u64, by u64) u64
```

#### `Sub`

Takes a number from another and keeps the lowest 64 bits.

```foundation
fn Sub(left u64, right u64) u64
```

#### `Swap`

Turns the order of the eight bytes around.

```foundation
fn Swap(value u64) u64
```

#### `TrailingZeros`

Counts the zeros below the lowest bit that is one, 64 when there is none.

```foundation
fn TrailingZeros(value u64) u64
```
