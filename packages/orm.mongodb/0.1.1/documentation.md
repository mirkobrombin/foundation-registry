# Foundation API Reference

## Package `orm.mongodb`

### Types

#### `Client`

```foundation
struct Client
```

##### Methods

###### `Find`

```foundation
fn Find(&self, database String, table String, filter String, options String, visit fn($Value) Result<bool, Error>) Result<void, Error>
```

###### `Insert`

```foundation
fn Insert(&self, database String, table String, source String) Result<void, Error>
```

#### `Provider`

```foundation
struct Provider
```

Implements: `Provider`, `SelectReader`, `DocumentMigrationExecutor`.

##### Methods

###### `ApplyDocumentStep`

```foundation
fn ApplyDocumentStep(&self, $step DocumentStep) Result<void, StoreError>
```

###### `Begin`

```foundation
fn Begin(&self) Result<void, StoreError>
```

###### `Commit`

```foundation
fn Commit(&self) Result<void, StoreError>
```

###### `Delete`

```foundation
fn Delete(&self, table String, $id Value) Result<void, StoreError>
```

###### `Execute`

```foundation
fn Execute(&self, table String, &filter Filter, page Page) Result<own List<Row>, StoreError>
```

###### `Find`

```foundation
fn Find(&self, table String, $id Value) Result<Option<Row>, StoreError>
```

###### `Insert`

```foundation
fn Insert(&self, $table String, $id Value, $row Row) Result<void, StoreError>
```

###### `InsertGenerated`

```foundation
fn InsertGenerated(&self, $table String, $column String, $row Row) Result<Value, StoreError>
```

###### `PrimaryKey`

```foundation
fn PrimaryKey(&self, $table String, $column String, objectID bool) void
```

###### `Rollback`

```foundation
fn Rollback(&self) Result<void, StoreError>
```

###### `Select`

```foundation
fn Select(&self, $query SelectQuery) Result<own List<Row>, StoreError>
```

###### `Update`

```foundation
fn Update(&self, table String, $id Value, $changes Row) Result<void, StoreError>
```

### Enums

#### `Error`

```foundation
enum Error
```

Variants:

- `Allocation`
- `UnsupportedAbi`
- `InvalidText`
- `InvalidDocument`
- `InvalidConnection`
- `DuplicateKey`
- `WriteFailed`
- `ReadFailed`

### Functions

#### `Open`

```foundation
fn Open(uri String) Result<own Client, Error>
```

#### `OpenProvider`

```foundation
fn OpenProvider(uri String, $database String) Result<own Provider, StoreError>
```
