# Foundation API Reference

## Package `gvdb`

### Types

#### `File`

A GVDB file read into memory, such as `gschemas.compiled` or a dconf
database.

```foundation
struct File
```

##### Methods

###### `Children`

Lists the names a directory entry of a table holds, as dconf keeps
the keys under a path.

```foundation
fn Children(self, table Table, key String) List
```

###### `Has`

Reports whether a table holds a key.

```foundation
fn Has(self, table Table, key String) bool
```

###### `Names`

Lists the full names of every key of a table, in the order the file
keeps them.

```foundation
fn Names(self, table Table) List
```

###### `Root`

Returns the root hash table.

```foundation
fn Root(self) Table
```

###### `Table`

Returns the hash table kept under a key.

```foundation
fn Table(self, table Table, key String) Result<Table, String>
```

###### `Value`

Returns the value a table keeps under a key, unboxed from the
variant GVDB stores.

```foundation
fn Value(self, table Table, key String) Result<Variant, String>
```

#### `Table`

A hash table inside a GVDB file: the byte range it takes.

```foundation
struct Table
```

### Functions

#### `FromBytes`

Reads a GVDB file kept in memory. Files written in big-endian order are
refused.

```foundation
fn FromBytes($data own Bytes) Result<own File, String>
```

#### `Open`

Reads a GVDB file from disk.

```foundation
fn Open(path String) Result<own File, String>
```
