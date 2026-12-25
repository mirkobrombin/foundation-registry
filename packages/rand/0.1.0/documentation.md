# Foundation API Reference

## Package `rand`

### Types

#### `Rand`

A source of random numbers. The same seed always gives the same ones, on
every machine. They are good for games, tests and simulations, but whoever
sees some can work out the rest: take keys and passwords from
`bytes.Random` instead.

```foundation
struct Rand
```

##### Methods

###### `Below`

Returns a number below a limit, each as likely as the others. The limit
must not be zero.

```foundation
fn Below(&self, limit u64) u64
```

###### `Between`

Returns a number from the first to the last, both included. The last
must not come before the first.

```foundation
fn Between(&self, first i64, last i64) i64
```

###### `Chance`

Returns true with a chance from 0 to 1.

```foundation
fn Chance(&self, chance f64) bool
```

###### `Exponential`

Returns the time until the next event when so many come in a unit of
time on average.

```foundation
fn Exponential(&self, rate f64) f64
```

###### `Float`

Returns a real number from 0 up to 1, without 1.

```foundation
fn Float(&self) f64
```

###### `Fork`

Makes another source whose numbers do not meet those of this one, for
work done side by side. This one goes on from another place.

```foundation
fn Fork(&self) Rand
```

###### `Next`

Returns the next number, any of 64 bits.

```foundation
fn Next(&self) u64
```

###### `Normal`

Returns a number of the normal distribution around a mean.

```foundation
fn Normal(&self, mean f64, deviation f64) f64
```

###### `Poisson`

Returns how many events come in a time in which so many come on
average. The work grows with the mean.

```foundation
fn Poisson(&self, mean f64) u64
```

###### `Sample`

Draws different numbers below a limit, in a random order. It draws all
of them when it cannot draw so many.

```foundation
fn Sample(&self, count usize, limit u64) Words
```

###### `Weighted`

Returns a position with the chance its weight has among all. Weights
must not be below zero, nor all be zero.

```foundation
fn Weighted(&self, weights [f64]) usize
```

### Functions

#### `FromSystem`

Makes a source from a seed that the system draws.

```foundation
fn FromSystem() Result<Rand, String>
```

#### `New`

Makes a source from a seed.

```foundation
fn New(seed u64) Rand
```

#### `Shuffle`

Puts the values of a vector in a random order.

```foundation
fn Shuffle<T>(&source Rand, &values Vec<T>) void
```
