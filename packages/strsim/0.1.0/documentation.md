# Foundation API Reference

## Package `strsim`

### Functions

#### `Closest`

Finds the text that is most like another one, for a hint such as "did you
mean". Returns its place, or nothing when all are less similar than half.

```foundation
fn Closest(value String, all [String]) Option<usize>
```

#### `Damerau`

Counts changes as `Levenshtein`, and two neighbours that changed places as a
single one. This is the distance of Damerau: between the two there may be
other changes.

```foundation
fn Damerau(left String, right String) usize
```

#### `Dice`

Returns how similar two texts are, from 0 to 1, by the pairs of neighbours
that both have. The order of whole words matters little then.

```foundation
fn Dice(left String, right String) f64
```

#### `Hamming`

Counts the places in which two texts of the same length differ. Returns
nothing when one is longer.

```foundation
fn Hamming(left String, right String) Option<usize>
```

#### `Jaro`

Returns how similar two texts are, from 0 to 1, by the characters that both
have at nearly the same places. It suits short texts, such as names.

```foundation
fn Jaro(left String, right String) f64
```

#### `JaroWinkler`

Returns `Jaro`, and more for texts whose first four characters agree.

```foundation
fn JaroWinkler(left String, right String) f64
```

#### `Levenshtein`

Counts how many characters must be put in, taken out or changed to turn one
text into the other.

```foundation
fn Levenshtein(left String, right String) usize
```

#### `Similarity`

Returns how similar two texts are, from 0 to 1, by the changes between them
and the length of the longer one.

```foundation
fn Similarity(left String, right String) f64
```
