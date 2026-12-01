# Foundation API Reference

## Package `pixels`

### Types

#### `Surface`

An image of 32-bit pixels, four bytes each, whose rows follow one
another with no gap; it starts out all zero.

```foundation
struct Surface
```

##### Methods

###### `AllTiles`

Lists every tile, `size` pixels square, row by row.

```foundation
fn AllTiles(self, size u32) Result<own Tiles, Error>
```

###### `ChangedTiles`

Lists the tiles, `size` pixels square and counted from the top
left, in which this surface differs from another of the same size,
row by row.

```foundation
fn ChangedTiles(self, previous Surface, size u32) Result<own Tiles, Error>
```

###### `CopyFrom`

Copies the pixels of a surface of the same size.

```foundation
fn CopyFrom(&self, other Surface) Result<void, Error>
```

###### `Height`

Returns the height in pixels.

```foundation
fn Height(self) u32
```

###### `Load`

Copies an image of the same size in, whose rows lie `stride` bytes
apart.

```foundation
fn Load(&self, data Bytes, stride u64) Result<void, Error>
```

###### `Pixels`

Returns all the pixels, row after row.

```foundation
fn Pixels(self) Result<own Bytes, Error>
```

###### `PutTileRows`

Writes the rows of tiles `from` up to `to` in, laid out as TileRows
returns them; `data` must hold exactly that many bytes.

```foundation
fn PutTileRows(&self, tiles Tiles, from u64, to u64, data Bytes) Result<void, Error>
```

###### `TileBytes`

Counts the bytes the rows of tiles `from` up to `to` hold.

```foundation
fn TileBytes(self, tiles Tiles, from u64, to u64) Result<u64, Error>
```

###### `TileRows`

Returns the rows of tiles `from` up to `to`, tile after tile and
row after row within a tile.

```foundation
fn TileRows(self, tiles Tiles, from u64, to u64) Result<own Bytes, Error>
```

###### `Width`

Returns the width in pixels.

```foundation
fn Width(self) u32
```

#### `Tiles`

Tiles of a surface, each named by its column and row, as big-endian
16-bit numbers, x then y, four bytes a tile.

```foundation
struct Tiles
```

Fields:

- `Size u32`

  Holds the side of a tile in pixels.

##### Methods

###### `Encoded`

Returns the coordinates, four bytes a tile.

```foundation
fn Encoded(self) Result<own Bytes, Error>
```

###### `Len`

Counts the tiles.

```foundation
fn Len(self) u64
```

###### `X`

Returns the column of a tile.

```foundation
fn X(self, index u64) u64
```

###### `Y`

Returns the row of a tile.

```foundation
fn Y(self, index u64) u64
```

### Enums

#### `Error`

Tells why a surface could not do what was asked.

```foundation
enum Error
```

Variants:

- `Invalid`

  A size, a position or an amount of data does not fit the surface.
- `OutOfMemory`

  Memory ran out.

### Functions

#### `Describe`

Says in words what went wrong.

```foundation
fn Describe(error Error) String
```

#### `NewSurface`

Makes a surface of a width and a height from 1 to 65535, all zero.

```foundation
fn NewSurface(width u32, height u32) Result<own Surface, Error>
```

#### `TilesOf`

Reads tiles from their coordinates, four bytes a tile; a length that
is not a multiple of four is Invalid.

```foundation
fn TilesOf(encoded Bytes, size u32) Result<own Tiles, Error>
```
