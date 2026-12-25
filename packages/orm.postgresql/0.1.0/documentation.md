# Foundation API Reference

## Package `orm.postgresql`

### Types

#### `Connection`

```foundation
struct Connection
```

##### Methods

###### `Execute`

Runs one extended-protocol statement with separate nullable text parameters.

```foundation
fn Execute(&self, sql String, $parameters own List<Option<String>>) Result<own ResultSet, Error>
```

###### `ExecuteFragment`

Sends a compiled PostgreSQL statement and its values separately.

```foundation
fn ExecuteFragment(&self, $fragment SqlFragment) Result<own ResultSet, StoreError>
```

#### `LiveColumn`

```foundation
struct LiveColumn
```

Fields:

- `Name String`
- `SqlType String`
- `Nullable bool`
- `PrimaryKeyPosition i64`
- `Default Option<String>`

#### `LiveTable`

```foundation
struct LiveTable
```

Fields:

- `Name String`
- `Columns own List<LiveColumn>`

#### `Provider`

```foundation
struct Provider
```

Implements: `Provider`, `SelectReader`, `BulkWriter`, `UpsertWriter`, `MigrationStore`, `ReversibleMigrationStore`, `SeedStore`, `SyncReader`.

##### Methods

###### `ApplySeed`

```foundation
fn ApplySeed(&self, $command SqlFragment) Result<void, StoreError>
```

###### `ApplyTable`

```foundation
fn ApplyTable(&self, $migration TableMigration) Result<void, MigrationError>
```

###### `Begin`

```foundation
fn Begin(&self) Result<void, StoreError>
```

###### `BeginMigration`

```foundation
fn BeginMigration(&self) Result<void, MigrationError>
```

###### `BeginSeed`

```foundation
fn BeginSeed(&self) Result<void, StoreError>
```

###### `Commit`

```foundation
fn Commit(&self) Result<void, StoreError>
```

###### `CommitMigration`

```foundation
fn CommitMigration(&self) Result<void, MigrationError>
```

###### `Delete`

```foundation
fn Delete(&self, table String, $key Value) Result<void, StoreError>
```

###### `DeleteVersioned`

```foundation
fn DeleteVersioned(&self, table String, $key Value, column String, expected i64) Result<void, StoreError>
```

###### `DeleteWhere`

```foundation
fn DeleteWhere(&self, table String, $filter own Filter) Result<i64, StoreError>
```

###### `DescribeSchema`

```foundation
fn DescribeSchema(&self) Result<own List<SchemaTable>, StoreError>
```

###### `Execute`

```foundation
fn Execute(&self, table String, &filter Filter, page Page) Result<own List<Row>, StoreError>
```

###### `Find`

```foundation
fn Find(&self, table String, $key Value) Result<Option<Row>, StoreError>
```

###### `FindComposite`

```foundation
fn FindComposite(&self, table String, &key CompositeKey) Result<Option<Row>, StoreError>
```

###### `HasMigration`

```foundation
fn HasMigration(&self, id String) Result<bool, MigrationError>
```

###### `Insert`

```foundation
fn Insert(&self, $table String, $key Value, $row Row) Result<void, StoreError>
```

###### `InsertBatch`

```foundation
fn InsertBatch(&self, table String, $rows own List<Row>) Result<void, StoreError>
```

###### `InsertGenerated`

```foundation
fn InsertGenerated(&self, $table String, $column String, $row Row) Result<Value, StoreError>
```

###### `IntrospectSchema`

Reads base tables from the active schema in one statement.

```foundation
fn IntrospectSchema(&self) Result<own List<LiveTable>, StoreError>
```

###### `LogQueries`

```foundation
fn LogQueries(&self, $log QueryLog) void
```

###### `PrimaryKey`

```foundation
fn PrimaryKey(&self, $table String, $column String) void
```

###### `ReadSyncSchema`

```foundation
fn ReadSyncSchema(&self) Result<own List<ScaffoldTable>, StoreError>
```

###### `RecordMigration`

```foundation
fn RecordMigration(&self, id String) Result<void, MigrationError>
```

###### `RemoveMigration`

```foundation
fn RemoveMigration(&self, id String) Result<void, MigrationError>
```

###### `Rollback`

```foundation
fn Rollback(&self) Result<void, StoreError>
```

###### `RollbackMigration`

```foundation
fn RollbackMigration(&self) void
```

###### `Scaffold`

```foundation
fn Scaffold(&self) Result<String, StoreError>
```

###### `Schema`

```foundation
fn Schema(&self, statement String) Result<void, StoreError>
```

###### `SeedDialect`

```foundation
fn SeedDialect(self) SqlDialect
```

###### `Select`

```foundation
fn Select(&self, $query SelectQuery) Result<own List<Row>, StoreError>
```

###### `Stream`

Visits each row as it arrives. Returning false ends the visit and drains the connection.

```foundation
fn Stream(&self, $query SelectQuery, visit fn($Row) Result<bool, StoreError>) Result<void, StoreError>
```

###### `StreamSyncRows`

```foundation
fn StreamSyncRows(&self, $query SelectQuery, visit fn($Row) Result<bool, StoreError>) Result<void, StoreError>
```

###### `Update`

```foundation
fn Update(&self, table String, $key Value, $changes Row) Result<void, StoreError>
```

###### `UpdateVersioned`

```foundation
fn UpdateVersioned(&self, table String, $key Value, column String, expected i64, $changes Row) Result<i64, StoreError>
```

###### `UpdateWhere`

```foundation
fn UpdateWhere(&self, table String, $changes Row, $filter own Filter) Result<i64, StoreError>
```

###### `Upsert`

```foundation
fn Upsert(&self, table String, $row Row, targets [String], updates [String]) Result<i64, StoreError>
```

###### `WriteComposite`

```foundation
fn WriteComposite(&self, table String, &key CompositeKey, $write CompositeWrite) Result<Option<i64>, StoreError>
```

#### `ResultSet`

```foundation
struct ResultSet
```

##### Methods

###### `Affected`

```foundation
fn Affected(self) Result<i64, Error>
```

###### `Columns`

```foundation
fn Columns(self) i32
```

###### `Name`

```foundation
fn Name(self, column i32) Result<String, Error>
```

###### `ReadRow`

```foundation
fn ReadRow(self, row i32) Result<Row, StoreError>
```

###### `ReadRows`

```foundation
fn ReadRows(self) Result<own List<Row>, StoreError>
```

###### `Rows`

```foundation
fn Rows(self) i32
```

###### `Text`

```foundation
fn Text(self, row i32, column i32) Result<Option<String>, Error>
```

###### `Type`

```foundation
fn Type(self, column i32) Result<u32, Error>
```

### Enums

#### `Error`

```foundation
enum Error
```

Variants:

- `Allocation`
- `InvalidText`
- `ConnectionFailed`
- `InvalidColumn`
- `InvalidRow`
- `Native(i32)`
- `Statement(String)`

### Functions

#### `Open`

```foundation
fn Open(options String) Result<own Connection, Error>
```

#### `OpenProvider`

```foundation
fn OpenProvider(options String) Result<own Provider, StoreError>
```
