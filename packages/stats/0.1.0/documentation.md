# Foundation API Reference

## Package `stats`

### Types

#### `Line`

The line that fits pairs of numbers best.

```foundation
struct Line
```

Fields:

- `Slope f64`

  Tells how much the second number grows with the first one.
- `Intercept f64`

  Holds the second number where the first one is zero.
- `Fit f64`

  Tells which share of the variance the line explains, from 0 to 1.

##### Methods

###### `At`

Returns the point of the line at a number.

```foundation
fn At(self, value f64) f64
```

#### `Outcome`

The outcome of a test.

```foundation
struct Outcome
```

Fields:

- `Statistic f64`

  Holds the number that the test compares with a distribution.
- `Degrees f64`

  Holds the degrees of freedom of the distribution.
- `Chance f64`

  Tells the chance of an outcome at least as far off by luck alone. Below
  0.05 it is often called significant.

#### `Range`

A range of numbers.

```foundation
struct Range
```

Fields:

- `Low f64`

  Holds where the range starts.
- `High f64`

  Holds where the range ends.

#### `Running`

A summary of numbers that are not kept, for streams without an end.

```foundation
struct Running
```

##### Methods

###### `Add`

Adds a number.

```foundation
fn Add(&self, value f64) void
```

###### `Deviation`

Returns the standard deviation, the root of `Variance`.

```foundation
fn Deviation(self) f64
```

###### `Len`

Counts the numbers.

```foundation
fn Len(self) u64
```

###### `Max`

Returns the highest number.

```foundation
fn Max(self) f64
```

###### `Mean`

Returns the mean.

```foundation
fn Mean(self) f64
```

###### `Merge`

Adds what another summary has seen.

```foundation
fn Merge(&self, other Running) void
```

###### `Min`

Returns the lowest number.

```foundation
fn Min(self) f64
```

###### `Variance`

Returns the variance that the numbers tell about a larger whole. It
needs two numbers.

```foundation
fn Variance(self) f64
```

#### `Sample`

Numbers that were measured. What a method cannot tell from them, such as
the mean of none, is not a number.

```foundation
struct Sample
```

##### Methods

###### `Add`

Adds a number.

```foundation
fn Add(&self, value f64) void
```

###### `At`

Returns the number at a position. A position past the end panics.

```foundation
fn At(self, index usize) f64
```

###### `Correlation`

Tells how well a line fits pairs of numbers, from -1 for one that falls
over 0 to 1 for one that rises, after Pearson.

```foundation
fn Correlation(self, other Sample) f64
```

###### `Covariance`

Returns the covariance of pairs, the first number of each from this
sample. It is not a number when the samples differ in size.

```foundation
fn Covariance(self, other Sample) f64
```

###### `Deviation`

Returns the standard deviation, the root of `Variance`.

```foundation
fn Deviation(self) f64
```

###### `GeometricMean`

Returns the mean that suits growth and ratios. All numbers must be above
zero.

```foundation
fn GeometricMean(self) f64
```

###### `HarmonicMean`

Returns the mean that suits speeds over the same way. All numbers must
be above zero.

```foundation
fn HarmonicMean(self) f64
```

###### `Histogram`

Counts the numbers in parts of the same width from the lowest number to
the highest one, which is in the last part.

```foundation
fn Histogram(self, parts usize) Words
```

###### `Kurtosis`

Tells how heavy the tails are beside those of a normal distribution,
which gives 0.

```foundation
fn Kurtosis(self) f64
```

###### `Len`

Counts the numbers.

```foundation
fn Len(self) usize
```

###### `Line`

Returns the line that tells the other numbers from these with the least
squares.

```foundation
fn Line(self, other Sample) Line
```

###### `Max`

Returns the highest number.

```foundation
fn Max(self) f64
```

###### `Mean`

Returns the mean.

```foundation
fn Mean(self) f64
```

###### `MeanRange`

Returns the range that holds the true mean with this confidence, such as
0.95.

```foundation
fn MeanRange(self, confidence f64) Range
```

###### `Median`

Returns the number in the middle.

```foundation
fn Median(self) f64
```

###### `MedianDistance`

Returns the median of the distances from the median, which a few wrong
numbers do not move.

```foundation
fn MedianDistance(self) f64
```

###### `Min`

Returns the lowest number.

```foundation
fn Min(self) f64
```

###### `PopulationVariance`

Returns the variance of all numbers there are.

```foundation
fn PopulationVariance(self) f64
```

###### `Quantile`

Returns the number that a part of the others is below, such as 0.95 for
all but the highest twentieth. Between two numbers it takes a point on
the line, as spreadsheets do. For several parts of the same numbers, sort
them once and use `QuantileOfSorted`.

```foundation
fn Quantile(self, part f64) f64
```

###### `QuantileOfSorted`

Returns what `Quantile` does, for numbers that are in order.

```foundation
fn QuantileOfSorted(self, part f64) f64
```

###### `RankCorrelation`

Tells how well both numbers of the pairs rise together, by a line or
not, after Spearman.

```foundation
fn RankCorrelation(self, other Sample) f64
```

###### `Skewness`

Tells how much longer the tail is on the right than on the left.

```foundation
fn Skewness(self) f64
```

###### `Sorted`

Returns the numbers in order, the lowest first.

```foundation
fn Sorted(self) Sample
```

###### `Sum`

Returns the sum. Small numbers count even beside large ones.

```foundation
fn Sum(self) f64
```

###### `TestCounts`

Tests whether counts are those expected, after Pearson. Every expected
count should be 5 at least.

```foundation
fn TestCounts(self, expected Sample) Outcome
```

###### `TestMean`

Tests whether the numbers come from a whole with this mean.

```foundation
fn TestMean(self, mean f64) Outcome
```

###### `TestPairs`

Tests whether pairs of numbers, such as before and after, have the same
mean.

```foundation
fn TestPairs(self, other Sample) Outcome
```

###### `TestSame`

Tests whether two groups come from wholes with the same mean, after
Welch: they may differ in variance and size.

```foundation
fn TestSame(self, other Sample) Outcome
```

###### `Variance`

Returns the variance that the numbers tell about a larger whole they
were taken from. It needs two numbers.

```foundation
fn Variance(self) f64
```

### Functions

#### `BinomialUpTo`

Returns the chance of this many successes at most, in this many tries that
succeed with the same chance.

```foundation
fn BinomialUpTo(count u64, tries u64, chance f64) f64
```

#### `ChiBelow`

Returns the share of the chi-squared distribution below a value.

```foundation
fn ChiBelow(value f64, degrees f64) f64
```

#### `FisherBelow`

Returns the share of the distribution of Fisher below a value.

```foundation
fn FisherBelow(value f64, upper f64, lower f64) f64
```

#### `New`

Makes a sample without numbers.

```foundation
fn New() Sample
```

#### `NewRunning`

Starts a summary.

```foundation
fn NewRunning() Running
```

#### `NormalAt`

Returns the value in deviations from the mean that a share of a normal
distribution is below: about 1.645 for 0.95.

```foundation
fn NormalAt(share f64) f64
```

#### `NormalBelow`

Returns the share of a normal distribution below a value, which is given in
deviations from the mean.

```foundation
fn NormalBelow(value f64) f64
```

#### `Of`

Makes a sample from numbers.

```foundation
fn Of(values [f64]) Sample
```

#### `PoissonUpTo`

Returns the chance of this many events at most, where so many are usual.

```foundation
fn PoissonUpTo(count u64, mean f64) f64
```

#### `StudentAt`

Returns the value that a share of the distribution of Student is below.

```foundation
fn StudentAt(share f64, degrees f64) f64
```

#### `StudentBelow`

Returns the share of the distribution of Student below a value.

```foundation
fn StudentBelow(value f64, degrees f64) f64
```
