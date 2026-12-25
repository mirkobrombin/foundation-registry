# Foundation API Reference

## Package `pem`

### Types

#### `Block`

Bytes in a text, between a line that begins them and one that ends them.

```foundation
struct Block
```

Fields:

- `Label String`

  Holds what the bytes are, such as `CERTIFICATE` or `PRIVATE KEY`.
- `Data Octets`

  Holds the bytes.

##### Methods

###### `Copy`

Returns the same block again.

```foundation
fn Copy(self) Block
```

###### `Header`

Returns the value of a header, which only old files have: `DEK-Info`
tells how a private key is encrypted.

```foundation
fn Header(self, name String) Option<String>
```

###### `Text`

Writes the block, with 64 signs in each line. Headers are left out.

```foundation
fn Text(self) String
```

### Functions

#### `Encode`

Writes bytes under a label, with 64 signs in each line.

```foundation
fn Encode(label String, data Octets) String
```

#### `Find`

Returns the bytes of the first block with a label.

```foundation
fn Find(source String, label String) Result<Octets, String>
```

#### `Parse`

Reads every block of a text in its order. What stands between them is left
out.

```foundation
fn Parse(source String) Result<Vec<Block>, String>
```
