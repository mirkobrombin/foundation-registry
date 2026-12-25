# Foundation API Reference

## Package `matrix`

### Types

#### `Eigen`

The directions that a symmetric matrix only stretches.

```foundation
struct Eigen
```

Fields:

- `Values Floats`

  Holds how much each direction is stretched, the smallest first.
- `Vectors Matrix`

  Holds the directions as columns, in the same order.

#### `Matrix`

Numbers in rows and columns.

```foundation
struct Matrix
```

Fields:

- `Rows usize`

  Counts the rows.
- `Columns usize`

  Counts the columns.

##### Methods

###### `At`

Returns the number in a row and a column, both counted from 0. A place
outside panics, as an array index does.

```foundation
fn At(self, row usize, column usize) f64
```

###### `Cholesky`

Returns the lower triangle whose product with its transposed self is
this matrix. Only the lower half of the matrix is read. Returns nothing
when the matrix is not positive definite.

```foundation
fn Cholesky(self) Option<Matrix>
```

###### `Copy`

Returns the same matrix again.

```foundation
fn Copy(self) Matrix
```

###### `Determinant`

Returns the determinant of a square matrix.

```foundation
fn Determinant(self) f64
```

###### `Eigen`

Finds the directions that the matrix only stretches. It must be
symmetric, and only the lower half is read.

```foundation
fn Eigen(self) Eigen
```

###### `Inverse`

Returns the matrix whose product with this one is the identity. To solve
equations, `Solve` is faster and more exact.

```foundation
fn Inverse(self) Option<Matrix>
```

###### `IsNear`

Tells whether no number differs by more than some amount.

```foundation
fn IsNear(self, other Matrix, most f64) bool
```

###### `Largest`

Returns the largest number without regard to its sign.

```foundation
fn Largest(self) f64
```

###### `LeastSquares`

Returns the matrix whose product with this one is the nearest to
another, by the sum of the squares of what is missing. This fits a line
or a curve to measurements. Returns nothing when the columns depend on
each other, and there is no single answer.

```foundation
fn LeastSquares(self, right Matrix) Option<Matrix>
```

###### `Norm`

Returns the root of the sum of all squares, which is the length of a
matrix of one column.

```foundation
fn Norm(self) f64
```

###### `Part`

Returns the rows and columns from one place up to, but without, another.

```foundation
fn Part(self, row usize, column usize, endRow usize, endColumn usize) Matrix
```

###### `Plus`

Adds a matrix of the same shape, each number times a factor.

```foundation
fn Plus(self, other Matrix, factor f64) Matrix
```

###### `QR`

Takes the matrix apart into columns at right angles and a triangle. It
needs at least as many rows as columns.

```foundation
fn QR(self) QR
```

###### `SVD`

Takes the matrix apart into its singular values and their directions.

```foundation
fn SVD(self) SVD
```

###### `Scaled`

Returns the matrix with every number times a factor.

```foundation
fn Scaled(self, factor f64) Matrix
```

###### `Set`

Writes the number in a row and a column.

```foundation
fn Set(&self, row usize, column usize, value f64) void
```

###### `Solve`

Returns the matrix that gives another one as the product, for a square
matrix. Returns nothing when there is no single answer.

```foundation
fn Solve(self, right Matrix) Option<Matrix>
```

###### `Times`

Returns the product with a matrix that has as many rows as this one has
columns.

```foundation
fn Times(self, other Matrix) Matrix
```

###### `Transposed`

Returns the matrix with its rows as columns.

```foundation
fn Transposed(self) Matrix
```

#### `QR`

A matrix as the product of one with columns at right angles and length 1,
and an upper triangle.

```foundation
struct QR
```

Fields:

- `Q Matrix`

  Has columns at right angles and length 1.
- `R Matrix`

  Has zeros below the middle.

#### `SVD`

A matrix as the product of `U`, a diagonal of `Values`, and `V` transposed.

```foundation
struct SVD
```

Fields:

- `U Matrix`

  Has columns at right angles and length 1. A column whose value is 0 is
  empty.
- `Values Floats`

  Holds the singular values, the largest first.
- `V Matrix`

  Has columns at right angles and length 1.

##### Methods

###### `PseudoInverse`

Returns the best substitute for the inverse, for a matrix of any shape.

```foundation
fn PseudoInverse(self) Matrix
```

###### `Rank`

Returns how many values are more than rounding.

```foundation
fn Rank(self) usize
```

### Functions

#### `Identity`

Makes a square matrix with ones from corner to corner, which changes nothing
in a product.

```foundation
fn Identity(size usize) Matrix
```

#### `New`

Makes a matrix of zeros.

```foundation
fn New(rows usize, columns usize) Matrix
```

#### `Of`

Makes a matrix of some columns from its numbers, row after row. Numbers that
do not fill the last row panic.

```foundation
fn Of(columns usize, values [f64]) Matrix
```
