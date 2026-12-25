# Foundation API Reference

## Package `orm.odbc`

### Types

#### `Connection`

```foundation
struct Connection
```

##### Methods

###### `Begin`

```foundation
fn Begin(&self) Result<void, Error>
```

###### `Command`

Runs trusted SQL without exposing its statement handle outside the connection.

```foundation
fn Command(&self, sql String) Result<i64, Error>
```

###### `CommandWith`

```foundation
fn CommandWith(&self, sql String, $parameters own List<Parameter>) Result<i64, Error>
```

###### `Commit`

```foundation
fn Commit(&self) Result<void, Error>
```

###### `Query`

```foundation
fn Query(&self, sql String, $parameters own List<Parameter>) Result<own List<ResultRow>, Error>
```

###### `Rollback`

```foundation
fn Rollback(&self) Result<void, Error>
```

#### `Diagnostic`

```foundation
struct Diagnostic
```

Fields:

- `State String`
- `Code i32`

#### `Provider`

```foundation
struct Provider
```

Implements: `Provider`, `SelectReader`, `BulkWriter`, `UpsertWriter`, `MigrationStore`, `ReversibleMigrationStore`, `SyncReader`, `SeedStore`.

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

###### `Schema`

```foundation
fn Schema(&self, sql String) Result<void, StoreError>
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

Visits rows within the lifetime of the prepared ODBC statement.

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

#### `ResultColumn`

```foundation
struct ResultColumn
```

Fields:

- `Name String`
- `Value Parameter`

#### `ResultRow`

```foundation
struct ResultRow
```

Fields:

- `Columns own List<ResultColumn>`

### Enums

#### `Error`

```foundation
enum Error
```

Variants:

- `UnsupportedAbi`
- `Allocation`
- `InvalidText`
- `UnexpectedRows`
- `NoResultSet`
- `TransactionActive`
- `NoTransaction`
- `ConnectionUnavailable`
- `Native(i16)`
- `Driver(Diagnostic)`

#### `Parameter`

```foundation
enum Parameter
```

Variants:

- `Null`
- `Text(String)`
- `Integer(i64)`
- `Float(f64)`
- `Boolean(bool)`
- `Binary(own Bytes)`

### Functions

#### `Open`

```foundation
fn Open(options String) Result<own Connection, Error>
```

#### `OpenMySQL`

```foundation
fn OpenMySQL(options String) Result<own Provider, StoreError>
```

#### `OpenSQLServer`

```foundation
fn OpenSQLServer(options String) Result<own Provider, StoreError>
```
