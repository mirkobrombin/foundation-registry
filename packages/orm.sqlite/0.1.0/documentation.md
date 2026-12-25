# Foundation API Reference

## Package `orm.sqlite`

### Types

#### `Connection`

```foundation
struct Connection
```

##### Methods

###### `Changes`

```foundation
fn Changes(self) i64
```

###### `LastInsertId`

```foundation
fn LastInsertId(self) i64
```

###### `Prepare`

```foundation
fn Prepare(&self, sql String) Result<own Statement, Error>
```

#### `Cursor`

Owns a prepared query. Dropping the cursor finalizes any remaining statement.

```foundation
struct Cursor
```

##### Methods

###### `Next`

Returns one row and releases the statement on exhaustion or failure.

```foundation
fn Next(&self) Result<Option<Row>, StoreError>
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

Implements: `Provider`, `MigrationStore`, `ReversibleMigrationStore`, `BulkWriter`, `UpsertWriter`, `SelectReader`, `SeedStore`, `SyncReader`.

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

###### `BooleanColumn`

```foundation
fn BooleanColumn(&self, table String, column String) void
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

Inserts a batch in order, preserving omitted column defaults and rolling back as a unit.

```foundation
fn InsertBatch(&self, table String, $rows own List<Row>) Result<void, StoreError>
```

###### `InsertGenerated`

```foundation
fn InsertGenerated(&self, $table String, $column String, $row Row) Result<Value, StoreError>
```

###### `IntrospectForeignKeys`

```foundation
fn IntrospectForeignKeys(&self, table String) Result<own List<Row>, StoreError>
```

###### `IntrospectIndexes`

```foundation
fn IntrospectIndexes(&self, table String) Result<own List<Row>, StoreError>
```

###### `IntrospectSchema`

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

Executes one trusted schema statement. ORM values are bound by the CRUD methods.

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

Opens a prepared SELECT and binds its arguments before the first read.

```foundation
fn Stream(&self, $query SelectQuery) Result<own Cursor, StoreError>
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

#### `Statement`

```foundation
struct Statement
```

##### Methods

###### `BindBlob`

```foundation
fn BindBlob(&self, index i32, value Bytes) Result<void, Error>
```

###### `BindInteger`

```foundation
fn BindInteger(&self, index i32, value i64) Result<void, Error>
```

###### `BindNull`

```foundation
fn BindNull(&self, index i32) Result<void, Error>
```

###### `BindReal`

```foundation
fn BindReal(&self, index i32, value f64) Result<void, Error>
```

###### `BindText`

```foundation
fn BindText(&self, index i32, value String) Result<void, Error>
```

###### `Blob`

```foundation
fn Blob(self, column i32) Result<Option<own Bytes>, Error>
```

###### `ColumnCount`

```foundation
fn ColumnCount(self) i32
```

###### `ColumnName`

```foundation
fn ColumnName(self, column i32) Result<String, Error>
```

###### `ColumnType`

```foundation
fn ColumnType(self, column i32) Result<i32, Error>
```

###### `Integer`

```foundation
fn Integer(self, column i32) Result<Option<i64>, Error>
```

###### `Real`

```foundation
fn Real(self, column i32) Result<Option<f64>, Error>
```

###### `Reset`

```foundation
fn Reset(&self) Result<void, Error>
```

###### `Step`

```foundation
fn Step(&self) Result<Step, Error>
```

###### `Text`

```foundation
fn Text(self, column i32) Result<Option<String>, Error>
```

### Enums

#### `Error`

```foundation
enum Error
```

Variants:

- `Native(i32)`
- `Allocation`
- `InvalidText`
- `EmptyStatement`
- `MultipleStatements`
- `InvalidColumn`
- `NoRow`

#### `Step`

```foundation
enum Step
```

Variants:

- `Row`
- `Done`

### Functions

#### `Open`

```foundation
fn Open(path String) Result<own Connection, Error>
```

#### `OpenProvider`

```foundation
fn OpenProvider(path String) Result<own Provider, StoreError>
```

#### `OpenReadOnlyProvider`

Opens an existing SQLite database in read-only mode.

```foundation
fn OpenReadOnlyProvider(path String) Result<own Provider, StoreError>
```
