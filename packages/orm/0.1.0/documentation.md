# Foundation API Reference

## Package `orm`

### Types

#### `AggregateComparison`

```foundation
struct AggregateComparison
```

Fields:

- `Function Aggregate`
- `Field ColumnRef`
- `Operator Comparison`
- `Value Value`

#### `CaseBranch`

```foundation
struct CaseBranch
```

Fields:

- `When own Filter`
- `Then Value`

#### `CaseExpression`

```foundation
struct CaseExpression
```

##### Methods

###### `Else`

```foundation
fn Else(&self, $value Value) void
```

###### `When`

```foundation
fn When(&self, $condition own Filter, $value Value) void
```

#### `Cell`

```foundation
struct Cell
```

Fields:

- `Column String`
- `Value Value`

##### Methods

###### `Copy`

```foundation
fn Copy(self) Cell
```

#### `CoalesceExpression`

```foundation
struct CoalesceExpression
```

##### Methods

###### `Add`

```foundation
fn Add(&self, $argument Operand) void
```

#### `ColumnComparison`

```foundation
struct ColumnComparison
```

Fields:

- `Left ColumnRef`
- `Right ColumnRef`
- `Operator Comparison`

#### `ColumnDef`

```foundation
struct ColumnDef
```

Fields:

- `Name String`
- `Type ColumnType`
- `PrimaryKey bool = false`
- `AutoIncrement bool = false`
- `Nullable bool = false`
- `Computed bool = false`
- `Default String = ""`
- `SqlType String = ""`
- `Reference ColumnReference = ColumnReference {}`

##### Methods

###### `Copy`

```foundation
fn Copy(self) ColumnDef
```

###### `SameDefinition`

```foundation
fn SameDefinition(self, other ColumnDef) bool
```

#### `ColumnMapping`

```foundation
struct ColumnMapping
```

Fields:

- `Column ModelColumn`
- `Storage StorageMode = .Scalar`
- `TableOverride String = ""`
- `Discriminator String = ""`
- `Version bool = false`
- `OwnedPrefix String = ""`
- `Indexes own List<IndexMember>`

#### `ColumnRef`

```foundation
struct ColumnRef
```

Fields:

- `Table String = ""`
- `Column String`

#### `ColumnReference`

Points a column at a declared key on another table.

```foundation
struct ColumnReference
```

Fields:

- `Table String = ""`
- `Column String = ""`
- `OnDelete DeleteAction = .Default`

##### Methods

###### `Copy`

```foundation
fn Copy(self) ColumnReference
```

#### `CompositeKey`

Stores all primary-key components in model order.

```foundation
struct CompositeKey
```

##### Methods

###### `Filter`

Matches every component of the key.

```foundation
fn Filter(&self) own Filter
```

###### `Values`

Returns a row containing only the primary-key columns and values.

```foundation
fn Values(&self) Row
```

#### `CompositeUpdate`

```foundation
struct CompositeUpdate
```

Fields:

- `Changes Row`
- `Guard Option<RowVersion>`

#### `Condition`

```foundation
struct Condition
```

Fields:

- `Column String`
- `Table String = ""`
- `Operator Comparison`
- `Value Value`

#### `DataSyncFailure`

```foundation
struct DataSyncFailure
```

Fields:

- `Table String`
- `Cause StoreError`

#### `Discriminator`

Identifies a model variant stored in a shared table.

```foundation
struct Discriminator
```

Fields:

- `Column String`
- `Tag String`

##### Methods

###### `Restrict`

Adds the discriminator test to an existing query filter.

```foundation
fn Restrict(self, $filter own Filter) own Filter
```

#### `DocumentFileHistory`

```foundation
struct DocumentFileHistory
```

Implements: `DocumentMigrationHistory`.

Fields:

- `Path String`
- `Limit u64`

##### Methods

###### `AppliedDocumentMigration`

```foundation
fn AppliedDocumentMigration(&self, id String) Result<bool, StoreError>
```

###### `RecordDocumentMigration`

```foundation
fn RecordDocumentMigration(&self, id String) Result<void, StoreError>
```

#### `DocumentIndexKey`

```foundation
struct DocumentIndexKey
```

Fields:

- `Field String`
- `Direction i64`

#### `DocumentMigration`

```foundation
struct DocumentMigration
```

Fields:

- `Id String`
- `Name String`
- `CreatedAt String`
- `Steps own List<DocumentStep>`

#### `DocumentMigrationFailure`

```foundation
struct DocumentMigrationFailure
```

Fields:

- `Completed i32`
- `Id String`
- `Stage DocumentMigrationStage`
- `Cause StoreError`

#### `DocumentSelect`

```foundation
struct DocumentSelect
```

Fields:

- `Table String`
- `Page Page`
- `Filter own Filter`
- `Sorts own List<Sort>`

#### `DocumentStep`

```foundation
struct DocumentStep
```

Fields:

- `Kind DocumentStepKind`
- `Collection String`
- `Field String = ""`
- `From String = ""`
- `To String = ""`
- `Fields own List<String>`
- `Delimiter String = ""`
- `Value Value = .Null`
- `IndexName String = ""`
- `IndexKeys own List<DocumentIndexKey>`
- `Unique bool = false`

#### `Drift`

```foundation
struct Drift
```

Fields:

- `Kind DriftKind`
- `Table String`
- `Column String = ""`
- `Want String = ""`
- `Got String = ""`

##### Methods

###### `Message`

```foundation
fn Message(self) String
```

#### `Entry`

```foundation
struct Entry
```

Fields:

- `Key Value`
- `Entity Row`

##### Methods

###### `Detach`

```foundation
fn Detach(&self) void
```

###### `GuardVersion`

Compares future updates and deletes with the loaded integer version.

```foundation
fn GuardVersion(&self, $column String) void
```

###### `Remove`

```foundation
fn Remove(&self) void
```

###### `State`

```foundation
fn State(self) EntityState
```

#### `ExecutionPolicy`

```foundation
struct ExecutionPolicy
```

Fields:

- `ReadAttempts u32 = 1`
- `WriteAttempts u32 = 1`
- `Pause fn(u32) bool = continueRetry`
- `FailureThreshold u32 = 0`
- `CooldownNanoseconds u64 = 0`
- `Clock fn() u64 = monotonicNanoseconds`

#### `ExpressionComparison`

```foundation
struct ExpressionComparison
```

Fields:

- `Expression SqlExpression`
- `Operator Comparison`
- `Value Value`

#### `Field`

A typed column belongs to one entity and accepts values of one type.

```foundation
struct Field<T, V>
```

Fields:

- `Column String`
- `Table String = ""`

#### `Filter`

```foundation
struct Filter
```

Fields:

- `Node FilterNode`

##### Methods

###### `Copy`

```foundation
fn Copy(&self) own Filter
```

###### `HasSqlOnlyPredicate`

```foundation
fn HasSqlOnlyPredicate(&self) bool
```

###### `HasSubquery`

```foundation
fn HasSubquery(&self) bool
```

###### `Matches`

```foundation
fn Matches(&self, &row Row) bool
```

#### `FilterPair`

```foundation
struct FilterPair
```

Fields:

- `Left own Filter`
- `Right own Filter`
- `Logic Logical`

#### `IndexDef`

```foundation
struct IndexDef
```

Fields:

- `Name String`
- `Unique bool`
- `Members own List<IndexMember>`

#### `IndexMember`

```foundation
struct IndexMember
```

Fields:

- `Name String`
- `Column String`
- `Position i64 = 0`
- `Unique bool = false`

##### Methods

###### `Copy`

```foundation
fn Copy(self) IndexMember
```

#### `IndexSpec`

```foundation
struct IndexSpec
```

Fields:

- `Name String`
- `Position i64`

#### `IndexedSnapshot`

```foundation
struct IndexedSnapshot
```

Fields:

- `Model Snapshot`
- `Indexes Option<own List<IndexDef>> = .None`

#### `InsertCells`

```foundation
struct InsertCells
```

#### `Join`

```foundation
struct Join
```

Fields:

- `Table String`
- `Kind JoinKind`
- `On own Filter`

#### `JsonComparison`

```foundation
struct JsonComparison
```

Fields:

- `Field ColumnRef`
- `Path String`
- `Operator Comparison`
- `Value Value`

#### `Membership`

```foundation
struct Membership
```

Fields:

- `Column String`
- `Table String = ""`
- `Values own List<Value>`
- `Negated bool = false`

#### `Memory`

```foundation
struct Memory
```

Implements: `Provider`.

##### Methods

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
fn Delete(&self, table String, $key Value) Result<void, StoreError>
```

###### `Execute`

```foundation
fn Execute(&self, table String, &filter Filter, page Page) Result<own List<Row>, StoreError>
```

###### `Find`

```foundation
fn Find(&self, table String, $key Value) Result<Option<Row>, StoreError>
```

###### `Insert`

```foundation
fn Insert(&self, $table String, $key Value, $row Row) Result<void, StoreError>
```

###### `InsertGenerated`

```foundation
fn InsertGenerated(&self, $table String, $column String, $row Row) Result<Value, StoreError>
```

###### `Rollback`

```foundation
fn Rollback(&self) Result<void, StoreError>
```

###### `Update`

```foundation
fn Update(&self, table String, $key Value, $changes Row) Result<void, StoreError>
```

#### `MigrationFile`

Stores generated operations in the order they will be applied.

```foundation
struct MigrationFile
```

Fields:

- `Id String`
- `Tables own List<TableMigration>`

#### `ModelColumn`

```foundation
struct ModelColumn
```

Fields:

- `Member String`
- `Definition ColumnDef`

#### `Navigation`

```foundation
struct Navigation
```

Fields:

- `Member String`
- `TargetType String`
- `TargetTable String`
- `Many bool = false`
- `JoinTable String = ""`
- `Ref String = ""`
- `ForeignKey String = ""`
- `OnDelete DeleteAction = .Default`

#### `Page`

```foundation
struct Page
```

Fields:

- `Offset u64 = 0`
- `Limit u64 = 0`

#### `PendingStatement`

```foundation
struct PendingStatement
```

Fields:

- `Table String`
- `Operation PendingOperation`
- `Command SqlFragment`

#### `Predicate`

```foundation
struct Predicate<T, V>
```

Fields:

- `Field Field<T, V>`
- `Operator Comparison`
- `Value V`

#### `QueryLog`

```foundation
struct QueryLog
```

Fields:

- `Sink Option<fn(String, $own List<Value>) void> = .None`
- `IncludeParameterValues bool = false`

##### Methods

###### `Record`

```foundation
fn Record(&self, sql String, &parameters List<Value>) void
```

###### `RecordFragment`

```foundation
fn RecordFragment(&self, $command SqlFragment) SqlFragment
```

#### `QueryScope`

```foundation
struct QueryScope
```

Fields:

- `Global Option<own Filter> = .None`
- `Variant Option<Discriminator> = .None`
- `IgnoreGlobal bool = false`

##### Methods

###### `Apply`

Applies model filters to a predicate shared by queries, related reads and writes.

```foundation
fn Apply(&self, $filter own Filter) own Filter
```

#### `RelatedMatch`

Pairs a decoded related record with the value that links it to its owner.

```foundation
struct RelatedMatch<T>
```

Fields:

- `OwnerKey Value`
- `Entity T`

#### `Relation`

```foundation
struct Relation
```

Fields:

- `Member String`
- `Kind RelationKind`
- `TargetTable String`
- `LocalKey String`
- `ForeignKey String`
- `JoinTable String`
- `JoinLocalKey String`
- `JoinForeignKey String`
- `OnDelete DeleteAction`

#### `RelationReference`

Identifies the table and column where a relationship's foreign key is stored.

```foundation
struct RelationReference
```

Fields:

- `Table String`
- `Column String`
- `Reference ColumnReference`

#### `ReversibleMigrationFile`

```foundation
struct ReversibleMigrationFile
```

Fields:

- `Up MigrationFile`
- `Down Option<own List<TableMigration>> = .None`

#### `Row`

```foundation
struct Row
```

##### Methods

###### `Apply`

```foundation
fn Apply(&self, $changes Row) void
```

###### `Copy`

```foundation
fn Copy(&self) Row
```

###### `Get`

```foundation
fn Get(&self, column String) Option<Value>
```

###### `IsEmpty`

```foundation
fn IsEmpty(self) bool
```

###### `Len`

```foundation
fn Len(self) i32
```

###### `Set`

```foundation
fn Set(&self, $column String, $value Value) void
```

#### `RowVersion`

```foundation
struct RowVersion
```

Fields:

- `Column String`
- `Expected i64`

#### `SaveHookFailure`

```foundation
struct SaveHookFailure<E>
```

Fields:

- `Phase SaveHookPhase`
- `Entry Option<usize>`
- `Error E`

#### `SaveHooks`

```foundation
struct SaveHooks<S, E>
```

Fields:

- `BeforeEntry Option<fn(&S, &WorkItem) Result<void, E>> = .None`
- `BeforeSave Option<fn(&S) Result<void, E>> = .None`
- `AfterSave Option<fn(&S) Result<void, E>> = .None`
- `AfterEntry Option<fn(&S, &WorkItem) Result<void, E>> = .None`

#### `ScaffoldColumn`

```foundation
struct ScaffoldColumn
```

Fields:

- `Name String`
- `SqlType String`
- `Nullable bool`
- `PrimaryKeyPosition i64`
- `Default Option<String>`

#### `ScaffoldTable`

```foundation
struct ScaffoldTable
```

Fields:

- `Name String`
- `Columns own List<ScaffoldColumn>`

#### `SchemaColumn`

```foundation
struct SchemaColumn
```

Fields:

- `Name String`
- `SqlType String`

#### `SchemaTable`

```foundation
struct SchemaTable
```

Fields:

- `Name String`
- `Columns own List<SchemaColumn>`

#### `SeedSnapshot`

```foundation
struct SeedSnapshot
```

Fields:

- `Tables own Object`

##### Methods

###### `TakeKeys`

Consumes the previous key list for one table without affecting other entries.

```foundation
fn TakeKeys(&self, &schema Snapshot) Result<own List<Row>, SeedFileError>
```

#### `SeedState`

```foundation
struct SeedState
```

Fields:

- `Table String`
- `Keys own List<Row>`

#### `SeedTable`

```foundation
struct SeedTable
```

Fields:

- `Model Snapshot`
- `Rows own List<Row>`
- `PreviousKeys own List<Row>`

#### `SelectQuery`

```foundation
struct SelectQuery
```

Fields:

- `Table String`
- `Distinct bool = false`
- `Page Page = Page {}`

##### Methods

###### `GroupBy`

```foundation
fn GroupBy(&self, $column ColumnRef) void
```

###### `Having`

```foundation
fn Having(&self, $filter own Filter) void
```

###### `Join`

```foundation
fn Join(&self, $join Join) void
```

###### `OrderBy`

```foundation
fn OrderBy(&self, $column Sort) void
```

###### `OrderByDistance`

```foundation
fn OrderByDistance(&self, $distance VectorDistance, descending bool) void
```

###### `Scope`

Constrains the current WHERE clause using this model's query rules.

```foundation
fn Scope(&self, &scope QueryScope) void
```

###### `Select`

```foundation
fn Select(&self, $column Selection) void
```

###### `SetOperation`

```foundation
fn SetOperation(&self, kind SetKind, $operand SelectQuery) void
```

###### `Where`

```foundation
fn Where(&self, $filter own Filter) void
```

#### `Selection`

```foundation
struct Selection
```

Fields:

- `Field ColumnRef`
- `Function Aggregate = .Column`
- `Alias String = ""`
- `Expression Option<SqlExpression> = .None`

#### `SetOperand`

```foundation
struct SetOperand
```

Fields:

- `Kind SetKind`
- `Query own SelectQuery`

#### `Snapshot`

```foundation
struct Snapshot
```

Fields:

- `Table String`
- `Columns own List<ColumnDef>`

#### `Sort`

```foundation
struct Sort
```

Fields:

- `Field ColumnRef`
- `Descending bool = false`
- `Expression Option<SqlExpression> = .None`
- `Distance Option<VectorDistance> = .None`

#### `SqlFragment`

```foundation
struct SqlFragment
```

Fields:

- `Text String`
- `Parameters own List<Value>`

#### `Subquery`

```foundation
struct Subquery
```

Fields:

- `Table String`
- `Projection ColumnRef`
- `Where own Filter`

##### Methods

###### `Copy`

```foundation
fn Copy(&self) Subquery
```

#### `SubqueryPredicate`

```foundation
struct SubqueryPredicate
```

Fields:

- `Kind SubqueryKind`
- `Field ColumnRef`
- `Inner Subquery`

#### `TableInverse`

```foundation
struct TableInverse
```

Fields:

- `Up TableChange`
- `Down TableChange`

#### `TableMigration`

```foundation
struct TableMigration
```

Fields:

- `Table String`
- `Change TableChange`
- `Indexes own List<IndexOp>`

#### `Value`

```foundation
struct Value
```

Fields:

- `Kind ValueKind`
- `Integer i64 = 0`
- `Text String = ""`
- `Boolean bool = false`
- `Float f64 = 0.0`

##### Methods

###### `Binary`

```foundation
fn Binary(self) Result<own Bytes, Error>
```

###### `Copy`

```foundation
fn Copy(self) Value
```

###### `Equals`

```foundation
fn Equals(self, other Value) bool
```

#### `VectorDistance`

```foundation
struct VectorDistance
```

Fields:

- `Field ColumnRef`
- `Metric VectorMetric`
- `Probe String`

#### `VectorField`

```foundation
struct VectorField<T>
```

Fields:

- `Column String`

#### `WorkItem`

```foundation
struct WorkItem
```

Fields:

- `Table String`
- `Entry Entry`

#### `WorkLink`

Links a newly added row to another work item's primary key.

```foundation
struct WorkLink
```

Fields:

- `Parent usize`
- `Child usize`
- `ForeignKey String`

### Enums

#### `Aggregate`

```foundation
enum Aggregate
```

Variants:

- `Column`
- `Count`
- `Sum`
- `Avg`
- `Min`
- `Max`

#### `ColumnType`

```foundation
enum ColumnType
```

Variants:

- `Integer`
- `Text`
- `Boolean`
- `Float`
- `Bytes`

#### `Comparison`

```foundation
enum Comparison
```

Variants:

- `Equal`
- `NotEqual`
- `Greater`
- `GreaterOrEqual`
- `Less`
- `LessOrEqual`
- `IsNull`
- `IsNotNull`
- `Like`

#### `CompositeWrite`

Describes a change to an entity with a complete composite key.

```foundation
enum CompositeWrite
```

Variants:

- `Insert(Row)`
- `Update(CompositeUpdate)`
- `Delete(Option<RowVersion>)`

#### `DataSyncError`

```foundation
enum DataSyncError
```

Variants:

- `NoSharedTables`
- `MissingKey(String)`
- `WriteFailed(DataSyncFailure)`

#### `DdlError`

```foundation
enum DdlError
```

Variants:

- `EmptyTable`
- `EmptyIndex`
- `InvalidIdentity`
- `RebuildRequired`
- `InvalidReference`
- `UnsupportedDeleteAction`
- `EmptyStatement`

#### `DeleteAction`

```foundation
enum DeleteAction
```

Variants:

- `Default`
- `Cascade`
- `SetNull`
- `Restrict`
- `NoAction`
- `SetDefault`

#### `DocumentMigrationStage`

```foundation
enum DocumentMigrationStage
```

Variants:

- `ReadHistory`
- `ApplyStep`
- `WriteHistory`

#### `DocumentScriptError`

```foundation
enum DocumentScriptError
```

Variants:

- `Read(HostError)`
- `Directory(Error)`
- `Write(HostError)`
- `Parse(Error)`
- `Encode(WriteError)`
- `InvalidScript`

#### `DocumentStepKind`

```foundation
enum DocumentStepKind
```

Variants:

- `BackfillField`
- `RenameField`
- `SplitField`
- `MergeFields`
- `CreateIndex`
- `DropIndex`
- `Unknown(String)`

#### `DriftKind`

```foundation
enum DriftKind
```

Variants:

- `MissingTable`
- `ExtraTable`
- `MissingColumn`
- `ExtraColumn`
- `ColumnType`

#### `EntityState`

```foundation
enum EntityState
```

Variants:

- `Unchanged`
- `Added`
- `Deleted`
- `Detached`

#### `ExecutionError`

```foundation
enum ExecutionError<E>
```

Variants:

- `CircuitOpen`
- `Cancelled`
- `Operation(E)`

#### `FilterNode`

```foundation
enum FilterNode
```

Variants:

- `All`
- `Predicate(Condition)`
- `Member(Membership)`
- `Columns(ColumnComparison)`
- `Aggregate(AggregateComparison)`
- `Expression(ExpressionComparison)`
- `Json(JsonComparison)`
- `Subquery(SubqueryPredicate)`
- `Pair(FilterPair)`

#### `HookedSaveError`

```foundation
enum HookedSaveError<E>
```

Variants:

- `Hooks(own List<SaveHookFailure<E>>)`
- `Store(StoreError)`

#### `IdempotentScriptError`

```foundation
enum IdempotentScriptError
```

Variants:

- `UnsupportedDialect`
- `InvalidMigrationID`
- `BuildFailed`

#### `IndexError`

```foundation
enum IndexError
```

Variants:

- `DuplicateColumn`
- `DuplicatePosition`
- `MixedPositions`
- `NegativePosition`

#### `IndexOp`

```foundation
enum IndexOp
```

Variants:

- `CreateIndex(IndexDef)`
- `DropIndex(String)`

#### `JoinKind`

```foundation
enum JoinKind
```

Variants:

- `Inner`
- `Left`
- `Right`
- `Full`

#### `KeyError`

```foundation
enum KeyError
```

Variants:

- `CompositeKeyRequired`
- `MissingColumn(String)`
- `NullColumn(String)`
- `DuplicateColumn(String)`

#### `Logical`

```foundation
enum Logical
```

Variants:

- `And`
- `Or`

#### `MappingError`

```foundation
enum MappingError
```

Variants:

- `MissingColumn(String)`
- `InvalidColumn(String)`

#### `MigrationError`

```foundation
enum MigrationError
```

Variants:

- `BeginFailed`
- `HistoryFailed`
- `ApplyFailed`
- `CommitFailed`

#### `MigrationOp`

```foundation
enum MigrationOp
```

Variants:

- `AddColumn(ColumnDef)`
- `AlterColumn(ColumnDef)`
- `DropColumn(String)`

#### `Operand`

```foundation
enum Operand
```

Variants:

- `Column(ColumnRef)`
- `Literal(Value)`

#### `PendingOperation`

```foundation
enum PendingOperation
```

Variants:

- `Insert`
- `Update`
- `Delete`

#### `QueryError`

```foundation
enum QueryError
```

Variants:

- `VectorUnsupported`
- `DistinctSetOperation`
- `MixedSetOperations`
- `AggregateRequired`
- `AggregateFieldRequired`
- `DuplicateAggregateAlias`
- `MixedAggregateProjection`
- `InvalidHavingReference`
- `InvalidAggregateSort`
- `SubqueryProjectionRequired`

#### `ReadError`

```foundation
enum ReadError
```

Variants:

- `Store(StoreError)`
- `Mapping(MappingError)`

#### `RelationKind`

```foundation
enum RelationKind
```

Variants:

- `OneToOne`
- `BelongsTo`
- `OneToMany`
- `ManyToMany`

#### `SaveHookPhase`

```foundation
enum SaveHookPhase
```

Variants:

- `BeforeEntry`
- `BeforeSave`
- `AfterSave`
- `AfterEntry`

#### `SeedError`

```foundation
enum SeedError
```

Variants:

- `Store(StoreError)`
- `InvalidKey(String)`
- `InvalidRow(String)`
- `Compile(UpsertError)`

#### `SeedFileError`

```foundation
enum SeedFileError
```

Variants:

- `Read(HostError)`
- `Write(HostError)`
- `Parse(Error)`
- `Encode(WriteError)`
- `InvalidRows`
- `UnknownColumn(String)`
- `InvalidValue(String)`

#### `SetKind`

```foundation
enum SetKind
```

Variants:

- `Union`
- `UnionAll`
- `Intersect`
- `Except`

#### `SnapshotDiffError`

```foundation
enum SnapshotDiffError
```

Variants:

- `DifferentTables`

#### `SnapshotError`

```foundation
enum SnapshotError
```

Variants:

- `Read(HostError)`
- `Write(HostError)`
- `Parse(Error)`
- `Encode(WriteError)`
- `InvalidSchema`

#### `SqlDialect`

```foundation
enum SqlDialect
```

Variants:

- `SQLite`
- `PostgreSQL`
- `MySQL`
- `SQLServer`

#### `SqlExpression`

```foundation
enum SqlExpression
```

Variants:

- `Case(CaseExpression)`
- `Coalesce(CoalesceExpression)`

#### `StorageMode`

```foundation
enum StorageMode
```

Variants:

- `Scalar`
- `Json`
- `Vector`
- `Owned`

#### `StoreError`

```foundation
enum StoreError
```

Variants:

- `DuplicateKey`
- `MissingKey`
- `TransactionActive`
- `NoTransaction`
- `KeySpaceExhausted`
- `GeneratedKeysUnsupported`
- `Native(i32)`
- `UnsupportedValue`
- `UnsupportedQuery`
- `InvalidStatement`
- `ConcurrencyConflict`
- `InvalidVersion`
- `VersionedWritesUnsupported`
- `CompositeKeysUnsupported`
- `KeyChanged`
- `InvalidWorkLink`
- `CyclicWorkLinks`

#### `SubqueryKind`

```foundation
enum SubqueryKind
```

Variants:

- `In`
- `NotIn`
- `Exists`
- `NotExists`

#### `TableChange`

```foundation
enum TableChange
```

Variants:

- `Create(own List<ColumnDef>)`
- `Alter(own List<MigrationOp>)`
- `Drop`
- `Unchanged`
- `RawSQL(String)`

#### `TransactionError`

```foundation
enum TransactionError<E>
```

Variants:

- `Begin(StoreError)`
- `Callback(E)`
- `Commit(StoreError)`

#### `UpsertError`

```foundation
enum UpsertError
```

Variants:

- `EmptyConflictTarget`
- `EmptyRow`
- `MatchColumnOmitted(String)`
- `UpdateColumnOmitted(String)`

#### `ValueKind`

```foundation
enum ValueKind
```

Variants:

- `Null`
- `Integer`
- `Text`
- `Boolean`
- `Float`
- `Binary`

#### `VectorMetric`

```foundation
enum VectorMetric
```

Variants:

- `L2`
- `Cosine`
- `NegativeInnerProduct`

#### `WriteError`

```foundation
enum WriteError
```

Variants:

- `EmptyUpdate`
- `EmptyBatch`
- `ColumnMismatch`
- `BindLimit`
- `InvalidQuery(QueryError)`

### Contracts

#### `BulkWriter`

Executes set-based writes and returns the number of affected rows.

```foundation
contract BulkWriter
```

Methods:

##### `DeleteWhere`

Deletes rows matching the filter in one statement.

```foundation
fn DeleteWhere(&self, table String, $filter own Filter) Result<i64, StoreError>
```

##### `UpdateWhere`

Updates rows matching the filter in one statement.

```foundation
fn UpdateWhere(&self, table String, $changes Row, $filter own Filter) Result<i64, StoreError>
```

#### `DocumentMigrationExecutor`

```foundation
contract DocumentMigrationExecutor
```

Methods:

##### `ApplyDocumentStep`

```foundation
fn ApplyDocumentStep(&self, $step DocumentStep) Result<void, StoreError>
```

#### `DocumentMigrationHistory`

```foundation
contract DocumentMigrationHistory
```

Methods:

##### `AppliedDocumentMigration`

```foundation
fn AppliedDocumentMigration(&self, id String) Result<bool, StoreError>
```

##### `RecordDocumentMigration`

```foundation
fn RecordDocumentMigration(&self, id String) Result<void, StoreError>
```

#### `Mapper`

```foundation
contract Mapper<T>
```

Methods:

##### `Decode`

```foundation
fn Decode(self, $row Row) Result<T, MappingError>
```

##### `Encode`

```foundation
fn Encode(self, $entity T) Row
```

##### `Table`

```foundation
fn Table(self) String
```

#### `MigrationStore`

A migration adapter owns its database-specific schema operations and history.

```foundation
contract MigrationStore
```

Methods:

##### `ApplyTable`

```foundation
fn ApplyTable(&self, $migration TableMigration) Result<void, MigrationError>
```

##### `BeginMigration`

```foundation
fn BeginMigration(&self) Result<void, MigrationError>
```

##### `CommitMigration`

```foundation
fn CommitMigration(&self) Result<void, MigrationError>
```

##### `HasMigration`

```foundation
fn HasMigration(&self, id String) Result<bool, MigrationError>
```

##### `RecordMigration`

```foundation
fn RecordMigration(&self, id String) Result<void, MigrationError>
```

##### `RollbackMigration`

```foundation
fn RollbackMigration(&self) void
```

#### `Provider`

```foundation
contract Provider
```

Methods:

##### `Begin`

```foundation
fn Begin(&self) Result<void, StoreError>
```

##### `Commit`

```foundation
fn Commit(&self) Result<void, StoreError>
```

##### `Delete`

```foundation
fn Delete(&self, table String, $key Value) Result<void, StoreError>
```

##### `DeleteVersioned`

```foundation
fn DeleteVersioned(&self, table String, $key Value, column String, expected i64) Result<void, StoreError>
```

##### `Execute`

```foundation
fn Execute(&self, table String, &filter Filter, page Page) Result<own List<Row>, StoreError>
```

##### `Find`

```foundation
fn Find(&self, table String, $key Value) Result<Option<Row>, StoreError>
```

##### `FindComposite`

Reads a single row matching the complete composite key.

```foundation
fn FindComposite(&self, table String, &key CompositeKey) Result<Option<Row>, StoreError>
```

##### `Insert`

```foundation
fn Insert(&self, $table String, $key Value, $row Row) Result<void, StoreError>
```

##### `InsertGenerated`

```foundation
fn InsertGenerated(&self, $table String, $column String, $row Row) Result<Value, StoreError>
```

##### `Rollback`

```foundation
fn Rollback(&self) Result<void, StoreError>
```

##### `Update`

```foundation
fn Update(&self, table String, $key Value, $changes Row) Result<void, StoreError>
```

##### `UpdateVersioned`

```foundation
fn UpdateVersioned(&self, table String, $key Value, column String, expected i64, $changes Row) Result<i64, StoreError>
```

##### `WriteComposite`

Writes a composite-key row and returns a new version after a guarded update.

```foundation
fn WriteComposite(&self, table String, &key CompositeKey, $write CompositeWrite) Result<Option<i64>, StoreError>
```

#### `ReversibleMigrationStore`

```foundation
contract ReversibleMigrationStore
```

Extends: `MigrationStore`.

Methods:

##### `RemoveMigration`

```foundation
fn RemoveMigration(&self, id String) Result<void, MigrationError>
```

#### `SeedStore`

Runs seed changes under the provider's migration lock or write transaction.

```foundation
contract SeedStore
```

Methods:

##### `ApplySeed`

```foundation
fn ApplySeed(&self, $command SqlFragment) Result<void, StoreError>
```

##### `BeginSeed`

```foundation
fn BeginSeed(&self) Result<void, StoreError>
```

##### `Commit`

```foundation
fn Commit(&self) Result<void, StoreError>
```

##### `Rollback`

```foundation
fn Rollback(&self) Result<void, StoreError>
```

##### `SeedDialect`

```foundation
fn SeedDialect(self) SqlDialect
```

#### `SelectReader`

Reads projections and other structured SELECT queries.

```foundation
contract SelectReader
```

Methods:

##### `Select`

Returns rows in the order produced by the query.

```foundation
fn Select(&self, $query SelectQuery) Result<own List<Row>, StoreError>
```

#### `SyncReader`

```foundation
contract SyncReader
```

Methods:

##### `StreamSyncRows`

```foundation
fn StreamSyncRows(&self, $query SelectQuery, visit fn($Row) Result<bool, StoreError>) Result<void, StoreError>
```

#### `TransactionAction`

```foundation
contract TransactionAction<T, E>
```

Methods:

##### `Run`

```foundation
fn Run(&self, &provider Provider) Result<T, E>
```

#### `UpsertWriter`

Inserts or resolves a conflict in one statement and returns the affected row count.

```foundation
contract UpsertWriter
```

Methods:

##### `Upsert`

Targets a unique key and copies the selected values from the proposed row.

```foundation
fn Upsert(&self, table String, $row Row, targets [String], updates [String]) Result<i64, StoreError>
```

### Functions

#### `Add`

```foundation
fn Add($key Value, $entity Row) Entry
```

#### `AddComposite`

Tracks a new row under a client-assigned composite key.

```foundation
fn AddComposite($key CompositeKey, $entity Row) Entry
```

#### `AddEntity`

```foundation
fn AddEntity<T>(mapper Mapper<T>, $key Value, $entity T) Entry
```

#### `AddGenerated`

```foundation
fn AddGenerated($column String, $entity Row) Entry
```

#### `AddGeneratedVariant`

Adds a variant whose primary key is assigned by the provider.

```foundation
fn AddGeneratedVariant($keyColumn String, variant Discriminator, $entity Row) Result<Entry, StoreError>
```

#### `AddVariant`

Adds a variant under a client-assigned key and forces its discriminating value.

```foundation
fn AddVariant($key Value, keyColumn String, variant Discriminator, $entity Row) Result<Entry, StoreError>
```

#### `All`

```foundation
fn All() own Filter
```

#### `And`

```foundation
fn And($left own Filter, $right own Filter) own Filter
```

#### `ApplyDocumentMigrations`

Applies scripts in order and records them only after their steps succeed.

```foundation
fn ApplyDocumentMigrations(&executor DocumentMigrationExecutor, &history DocumentMigrationHistory, $scripts own List<DocumentMigration>) Result<i32, DocumentMigrationFailure>
```

#### `ApplyMigration`

Applies one code-first migration and records it in the same transaction.

```foundation
fn ApplyMigration(&store MigrationStore, id String, $changes own List<TableMigration>) Result<bool, MigrationError>
```

#### `Attach`

```foundation
fn Attach($key Value, $entity Row) Entry
```

#### `AttachComposite`

Starts tracking an existing row under a composite key.

```foundation
fn AttachComposite($key CompositeKey, $entity Row) Entry
```

#### `Binaries`

Builds a membership predicate whose arguments are bound as binary values.

```foundation
fn Binaries<T>($field Field<T, own Bytes>, values [own Bytes]) Result<Membership, Error>
```

#### `BinaryCondition`

Converts a predicate on a binary field to a bound binary comparison.

```foundation
fn BinaryCondition<T>($predicate Predicate<T, own Bytes>) Result<Condition, Error>
```

#### `BinaryValue`

Owns binary contents in the portable row value representation.

```foundation
fn BinaryValue(data Bytes) Result<Value, Error>
```

#### `BooleanCondition`

```foundation
fn BooleanCondition<T>($predicate Predicate<T, bool>) Condition
```

#### `Booleans`

```foundation
fn Booleans<T>($field Field<T, bool>, values [bool]) Membership
```

#### `BuildReversibleMigration`

```foundation
fn BuildReversibleMigration($file MigrationFile) ReversibleMigrationFile
```

#### `Case`

```foundation
fn Case() CaseExpression
```

#### `ChangedFields`

Builds the partial update by comparing an entity with its loaded snapshot.

```foundation
fn ChangedFields(&snapshot Row, &entity Row, columns [ColumnDef]) Row
```

#### `Coalesce`

```foundation
fn Coalesce() CoalesceExpression
```

#### `CompareAggregate`

```foundation
fn CompareAggregate(function Aggregate, $field ColumnRef, operator Comparison, $value Value) own Filter
```

#### `CompareColumns`

```foundation
fn CompareColumns($left ColumnRef, operator Comparison, $right ColumnRef) own Filter
```

#### `CompareExpression`

```foundation
fn CompareExpression($expression SqlExpression, operator Comparison, $value Value) own Filter
```

#### `CompareJson`

```foundation
fn CompareJson($field ColumnRef, $path String, operator Comparison, $value Value) own Filter
```

#### `CompileDelete`

```foundation
fn CompileDelete(dialect SqlDialect, table String, $filter own Filter) SqlFragment
```

#### `CompileDeleteChecked`

Compiles a bulk DELETE after checking the predicate's query shape.

```foundation
fn CompileDeleteChecked(dialect SqlDialect, table String, $filter own Filter) Result<SqlFragment, QueryError>
```

#### `CompileFilter`

Compiles the portable filter into SQL and its ordered bound arguments.

```foundation
fn CompileFilter(dialect SqlDialect, $filter own Filter) SqlFragment
```

#### `CompileFilterChecked`

Compiles a filter after checking the shape of its nested queries.

```foundation
fn CompileFilterChecked(dialect SqlDialect, $filter own Filter) Result<SqlFragment, QueryError>
```

#### `CompileGeneratedInsert`

Omits the generated key and selects it when the SQL dialect supports an inline result.

```foundation
fn CompileGeneratedInsert(dialect SqlDialect, table String, keyColumn String, $row Row) SqlFragment
```

#### `CompileInsert`

Inserts exactly the supplied columns. Generated or defaulted fields can be omitted by the caller.

```foundation
fn CompileInsert(dialect SqlDialect, table String, $row Row) SqlFragment
```

#### `CompileInsertBatch`

All batch rows must contain the same columns. Order in their row maps need not match.

```foundation
fn CompileInsertBatch(dialect SqlDialect, table String, $rows own List<Row>) Result<SqlFragment, WriteError>
```

#### `CompileInsertRuns`

Groups consecutive rows by column shape and splits statements at the bind budget.

```foundation
fn CompileInsertRuns(dialect SqlDialect, table String, $rows own List<Row>, bindLimit i32) Result<own List<SqlFragment>, WriteError>
```

#### `CompileMigration`

Renders the statements for an ORM-generated migration plan.

```foundation
fn CompileMigration(dialect SqlDialect, $plan TableMigration) Result<own List<String>, DdlError>
```

#### `CompileSelect`

```foundation
fn CompileSelect(dialect SqlDialect, $query SelectQuery) SqlFragment
```

#### `CompileSelectChecked`

```foundation
fn CompileSelectChecked(dialect SqlDialect, $query SelectQuery) Result<SqlFragment, QueryError>
```

#### `CompileUpdate`

```foundation
fn CompileUpdate(dialect SqlDialect, table String, $changes Row, $filter own Filter) Result<SqlFragment, WriteError>
```

#### `CompileUpsert`

Compiles an INSERT that either ignores conflicts or updates the specified columns.

```foundation
fn CompileUpsert(dialect SqlDialect, table String, $row Row, targets [String], updates [String]) Result<SqlFragment, UpsertError>
```

#### `CompileUpsertColumns`

```foundation
fn CompileUpsertColumns(dialect SqlDialect, table String, $row Row, $targets own List<String>, $updates own List<String>) Result<SqlFragment, UpsertError>
```

#### `Contains`

```foundation
fn Contains<T>($field Field<T, String>, part String) Predicate<T, String>
```

#### `DecodeDocumentMigration`

```foundation
fn DecodeDocumentMigration(source String) Result<DocumentMigration, DocumentScriptError>
```

#### `DecodeMigrationFile`

```foundation
fn DecodeMigrationFile(source String) Result<MigrationFile, SnapshotError>
```

#### `DecodeReversibleMigrationFile`

```foundation
fn DecodeReversibleMigrationFile(source String) Result<ReversibleMigrationFile, SnapshotError>
```

#### `DecodeSeedRows`

Decodes an array of column-keyed seed rows while preserving omitted fields.

```foundation
fn DecodeSeedRows(source String, &schema Snapshot) Result<own List<Row>, SeedFileError>
```

#### `DecodeSeedSnapshot`

```foundation
fn DecodeSeedSnapshot(source String) Result<SeedSnapshot, SeedFileError>
```

#### `DecodeSnapshot`

```foundation
fn DecodeSnapshot(source String) Result<Snapshot, SnapshotError>
```

#### `DefaultColumnName`

Applies Wormhole's word, acronym and separator convention to Foundation identifiers.

```foundation
fn DefaultColumnName(member String) String
```

#### `DescribeSnapshot`

```foundation
fn DescribeSnapshot(dialect SqlDialect, $snapshot Snapshot) SchemaTable
```

#### `DetectDrift`

```foundation
fn DetectDrift($snapshot own List<SchemaTable>, $live own List<SchemaTable>) own List<Drift>
```

#### `DiffColumns`

Computes changes for an existing table from its current and desired column definitions.

```foundation
fn DiffColumns(current [ColumnDef], target [ColumnDef]) own List<MigrationOp>
```

#### `DiffIndexes`

```foundation
fn DiffIndexes(current [IndexMember], target [IndexMember]) Result<own List<IndexOp>, IndexError>
```

#### `Distance`

```foundation
fn Distance<T>($field VectorField<T>, metric VectorMetric, probe [f32]) VectorDistance
```

#### `EditEntity`

```foundation
fn EditEntity<T>(&entry Entry, mapper Mapper<T>, editor fn(&T) void) Result<void, MappingError>
```

#### `EmbeddedColumn`

Maps an embedded leaf to its storage column, with the leaf's type and nullability.

```foundation
fn EmbeddedColumn(prefix String, leaf ColumnDef) ColumnDef
```

#### `EncodeDocumentMigration`

```foundation
fn EncodeDocumentMigration($migration DocumentMigration) Result<String, DocumentScriptError>
```

#### `EncodeMigrationFile`

```foundation
fn EncodeMigrationFile($file MigrationFile) Result<String, SnapshotError>
```

#### `EncodeReversibleMigrationFile`

```foundation
fn EncodeReversibleMigrationFile($file ReversibleMigrationFile) Result<String, SnapshotError>
```

#### `EncodeSeedSnapshot`

```foundation
fn EncodeSeedSnapshot($states own List<SeedState>) Result<String, SeedFileError>
```

#### `EncodeSnapshot`

```foundation
fn EncodeSnapshot(table String, columns [ColumnDef]) Result<String, SnapshotError>
```

#### `Eq`

```foundation
fn Eq<T, V>($field Field<T, V>, $value V) Predicate<T, V>
```

#### `Exists`

```foundation
fn Exists($query Subquery) own Filter
```

#### `FindCompositeEntry`

Loads and tracks a row by all components of its primary key.

```foundation
fn FindCompositeEntry(&provider Provider, table String, $key CompositeKey) Result<Option<Entry>, StoreError>
```

#### `FindEntity`

```foundation
fn FindEntity<T>(&provider Provider, mapper Mapper<T>, $key Value) Result<Option<T>, ReadError>
```

#### `FindEntry`

```foundation
fn FindEntry(&provider Provider, table String, $key Value) Result<Option<Entry>, StoreError>
```

#### `FindVariantEntry`

Tracks a row only when both the key and discriminator match.

```foundation
fn FindVariantEntry(&provider Provider, table String, $key Value, keyColumn String, variant Discriminator) Result<Option<Entry>, StoreError>
```

#### `FindWithPolicy`

```foundation
fn FindWithPolicy<T>(&policy ExecutionPolicy, &provider Provider, &mapper Mapper<T>, $key Value, retryWhen fn(ReadError) bool) Result<Option<T>, ExecutionError<ReadError>>
```

#### `FloatCondition`

```foundation
fn FloatCondition<T>($predicate Predicate<T, f64>) Condition
```

#### `Floats`

Builds a membership predicate for a floating-point column.

```foundation
fn Floats<T>($field Field<T, f64>, values [f64]) Membership
```

#### `GenerateDocumentMigration`

```foundation
fn GenerateDocumentMigration($name String) Result<DocumentMigration, DocumentScriptError>
```

#### `Gt`

```foundation
fn Gt<T, V>($field Field<T, V>, $value V) Predicate<T, V>
```

#### `Gte`

```foundation
fn Gte<T, V>($field Field<T, V>, $value V) Predicate<T, V>
```

#### `GuardMigrationSQL`

Guards one migration by its history ID. The input statements come from the DDL compiler.

```foundation
fn GuardMigrationSQL(dialect SqlDialect, id String, $statements own List<String>) Result<String, IdempotentScriptError>
```

#### `IdempotentHistorySQL`

Creates the history table used by guarded SQL export.

```foundation
fn IdempotentHistorySQL(dialect SqlDialect) Result<String, IdempotentScriptError>
```

#### `In`

```foundation
fn In($set Membership) own Filter
```

#### `InSub`

```foundation
fn InSub($field ColumnRef, $query Subquery) own Filter
```

#### `IndexName`

```foundation
fn IndexName(table String, column String, explicit String, unique bool) String
```

#### `IntegerCondition`

```foundation
fn IntegerCondition<T>($predicate Predicate<T, i64>) Condition
```

#### `Integers`

```foundation
fn Integers<T>($field Field<T, i64>, values [i64]) Membership
```

#### `IsNotNull`

```foundation
fn IsNotNull<T, V>($field Field<T, V>) Condition
```

#### `IsNull`

```foundation
fn IsNull<T, V>($field Field<T, V>) Condition
```

#### `JsonEq`

```foundation
fn JsonEq<T, V>($field Field<T, V>, $path String, $value Value) own Filter
```

#### `JsonGt`

```foundation
fn JsonGt<T, V>($field Field<T, V>, $path String, $value Value) own Filter
```

#### `JsonLt`

```foundation
fn JsonLt<T, V>($field Field<T, V>, $path String, $value Value) own Filter
```

#### `JsonNeq`

```foundation
fn JsonNeq<T, V>($field Field<T, V>, $path String, $value Value) own Filter
```

#### `Like`

```foundation
fn Like<T>($field Field<T, String>, $pattern String) Predicate<T, String>
```

#### `Lt`

```foundation
fn Lt<T, V>($field Field<T, V>, $value V) Predicate<T, V>
```

#### `Lte`

```foundation
fn Lte<T, V>($field Field<T, V>, $value V) Predicate<T, V>
```

#### `MapColumn`

Interprets an explicit model's db tag using the Wormhole column conventions.

```foundation
fn MapColumn(table String, member String, kind ColumnType, tag String) Option<ColumnMapping>
```

#### `Ne`

```foundation
fn Ne<T, V>($field Field<T, V>, $value V) Predicate<T, V>
```

#### `NewMemory`

```foundation
fn NewMemory() own Memory
```

#### `NewRow`

```foundation
fn NewRow() Row
```

#### `NotExists`

```foundation
fn NotExists($query Subquery) own Filter
```

#### `NotIn`

```foundation
fn NotIn($set Membership) own Filter
```

#### `NotInSub`

```foundation
fn NotInSub($field ColumnRef, $query Subquery) own Filter
```

#### `Or`

```foundation
fn Or($left own Filter, $right own Filter) own Filter
```

#### `ParseIndexSpec`

```foundation
fn ParseIndexSpec(value String) IndexSpec
```

#### `PendingSQL`

Compiles pending work and bindings without sending a command or accepting changes.

```foundation
fn PendingSQL(dialect SqlDialect, &work [WorkItem]) Result<own List<PendingStatement>, StoreError>
```

#### `PlanIndexedSnapshotDiff`

```foundation
fn PlanIndexedSnapshotDiff($current IndexedSnapshot, $target IndexedSnapshot) Result<TableMigration, SnapshotDiffError>
```

#### `PlanIndexedTable`

```foundation
fn PlanIndexedTable($table String, current [ColumnDef], target [ColumnDef], currentIndexes [IndexMember], targetIndexes [IndexMember]) Result<TableMigration, IndexError>
```

#### `PlanRawSQL`

Explicit migration SQL is supplied by the project and rendered without dialect translation.

```foundation
fn PlanRawSQL($statement String) TableMigration
```

#### `PlanRelatedTable`

Plans table changes with references derived from the declared model relationships.

```foundation
fn PlanRelatedTable($table String, current [ColumnDef], target [ColumnDef], references [RelationReference]) TableMigration
```

#### `PlanSnapshot`

```foundation
fn PlanSnapshot($current Snapshot, target [ColumnDef]) TableMigration
```

#### `PlanSnapshotDiff`

Plans the change between two previously saved versions of one table.

```foundation
fn PlanSnapshotDiff($current Snapshot, $target Snapshot) Result<TableMigration, SnapshotDiffError>
```

#### `PlanTable`

Plans the code-first change for one table. An empty column set denotes an absent table.

```foundation
fn PlanTable($table String, current [ColumnDef], target [ColumnDef]) TableMigration
```

#### `QueryEntities`

Reads matching entities through a provider's basic filter and page support.

```foundation
fn QueryEntities<T>(&provider Provider, mapper Mapper<T>, &filter Filter, page Page) Result<own List<T>, ReadError>
```

#### `QueryTracked`

Attaches each matching row using the declared primary key.

```foundation
fn QueryTracked(&provider Provider, table String, &filter Filter, page Page, columns [ColumnDef], version String) Result<own List<Entry>, StoreError>
```

#### `QueryWithPolicy`

```foundation
fn QueryWithPolicy<T>(&policy ExecutionPolicy, &provider Provider, &mapper Mapper<T>, &filter Filter, page Page, retryWhen fn(ReadError) bool) Result<own List<T>, ExecutionError<ReadError>>
```

#### `ReadCompositeKey`

Reads each primary-key column from a row and rejects incomplete keys.

```foundation
fn ReadCompositeKey(columns [ColumnDef], &row Row) Result<CompositeKey, KeyError>
```

#### `ReadDocumentMigration`

```foundation
fn ReadDocumentMigration(path String, limit u64) Result<DocumentMigration, DocumentScriptError>
```

#### `ReadDocumentMigrations`

```foundation
fn ReadDocumentMigrations(directory String, limit u64) Result<own List<DocumentMigration>, DocumentScriptError>
```

#### `ReadEmbedded`

Reads columns for an embedded mapper, using that mapper's original column names.

```foundation
fn ReadEmbedded(&row Row, prefix String, fields [ColumnDef]) Row
```

#### `ReadIndexedSnapshot`

```foundation
fn ReadIndexedSnapshot(path String, limit u64) Result<IndexedSnapshot, SnapshotError>
```

#### `ReadMigrationFile`

```foundation
fn ReadMigrationFile(path String, limit u64) Result<MigrationFile, SnapshotError>
```

#### `ReadRelated`

Reads models related to one row, with the supplied filter applied to the target.

```foundation
fn ReadRelated<T>(&provider SelectReader, mapper Mapper<T>, &owner Row, relation Relation, $filter own Filter) Result<own List<T>, ReadError>
```

#### `ReadRelatedBatch`

Loads direct relations for a batch of owner keys with filtered split queries.

```foundation
fn ReadRelatedBatch<T>(&provider Provider, mapper Mapper<T>, owners [Value], relation Relation, $filter own Filter) Result<own List<RelatedMatch<T>>, ReadError>
```

#### `ReadReversibleMigrationFile`

```foundation
fn ReadReversibleMigrationFile(path String, limit u64) Result<ReversibleMigrationFile, SnapshotError>
```

#### `ReadSeedRows`

```foundation
fn ReadSeedRows(path String, &schema Snapshot, limit u64) Result<own List<Row>, SeedFileError>
```

#### `ReadSeedSnapshot`

```foundation
fn ReadSeedSnapshot(path String, limit u64) Result<SeedSnapshot, SeedFileError>
```

#### `ReadSnapshot`

```foundation
fn ReadSnapshot(path String, limit u64) Result<Snapshot, SnapshotError>
```

#### `ReconcileSeeds`

Applies all tables in one transaction. Only keys in PreviousKeys can be removed.

```foundation
fn ReconcileSeeds(&store SeedStore, $tables own List<SeedTable>) Result<own List<SeedState>, SeedError>
```

#### `ReferenceForRelation`

Resolves the reference using the owning table and the related model's columns.

```foundation
fn ReferenceForRelation(ownerTable String, relation Relation, targetFields [ModelColumn]) Option<RelationReference>
```

#### `ResolveRelation`

Resolves navigation against model member names and the owner's stored columns.
ownerName is the convention-based name of the owner, before a table override.

```foundation
fn ResolveRelation(ownerName String, fields [ModelColumn], $navigation Navigation) Relation
```

#### `RevertLatestMigration`

Each file supplies explicit down operations for its migration ID.

```foundation
fn RevertLatestMigration(&store ReversibleMigrationStore, $downPlans own List<MigrationFile>) Result<Option<String>, MigrationError>
```

#### `Save`

Flushes tracked entries for one model and accepts their snapshots after commit.

```foundation
fn Save(&provider Provider, table String, columns [ColumnDef], &entries [Entry]) Result<void, StoreError>
```

#### `SaveAll`

Saves work for all models together. The caller chooses the order for related writes.

```foundation
fn SaveAll(&provider Provider, &items [WorkItem]) Result<void, StoreError>
```

#### `SaveAllWithHooks`

Runs hooks for changed entries. After hooks see committed keys and versions.

```foundation
fn SaveAllWithHooks<S, E>(&provider Provider, &items [WorkItem], &state S, $hooks SaveHooks<S, E>) Result<void, HookedSaveError<E>>
```

#### `SaveAllWithPolicy`

```foundation
fn SaveAllWithPolicy(&policy ExecutionPolicy, &provider Provider, &items [WorkItem], retryWhen fn(StoreError) bool) Result<void, ExecutionError<StoreError>>
```

#### `SaveRelated`

Orders new related records and publishes propagated keys only after commit.

```foundation
fn SaveRelated(&provider Provider, &items [WorkItem], links [WorkLink]) Result<void, StoreError>
```

#### `ScaffoldModels`

Generates a Foundation model package with explicit column mappings.

```foundation
fn ScaffoldModels($tables own List<ScaffoldTable>) Result<String, StoreError>
```

#### `SelectEntities`

Decodes the rows of a structured query using a mapper for the selected columns.

```foundation
fn SelectEntities<T>(&provider SelectReader, mapper Mapper<T>, $query SelectQuery) Result<own List<T>, ReadError>
```

#### `SelectFrom`

```foundation
fn SelectFrom($table String) SelectQuery
```

#### `SqlIdentifier`

```foundation
fn SqlIdentifier(dialect SqlDialect, name String) String
```

#### `SqlPlaceholder`

```foundation
fn SqlPlaceholder(dialect SqlDialect, position u64) String
```

#### `SyncDatabase`

Copies shared columns into existing destination tables. Each table commits separately.

```foundation
fn SyncDatabase(&source SyncReader, &destination Provider, $sources own List<ScaffoldTable>, $targets own List<ScaffoldTable>) Result<void, DataSyncError>
```

#### `TakeCells`

```foundation
fn TakeCells($row Row) own List<Cell>
```

#### `TakeDocumentSelect`

Exposes the parts of a query common to document stores.

```foundation
fn TakeDocumentSelect($query SelectQuery) Result<DocumentSelect, StoreError>
```

#### `TextCondition`

```foundation
fn TextCondition<T>($predicate Predicate<T, String>) Condition
```

#### `Texts`

```foundation
fn Texts<T>($field Field<T, String>, values [String]) Membership
```

#### `Track`

```foundation
fn Track($table String, columns [ColumnDef], $entry Entry) WorkItem
```

#### `TrackRows`

Attaches selected rows when the projection contains the entire key and version.

```foundation
fn TrackRows($rows own List<Row>, columns [ColumnDef], version String) Result<own List<Entry>, StoreError>
```

#### `Transaction`

Runs a callback in a provider transaction without flushing other tracked work.

```foundation
fn Transaction<T, E>(&provider Provider, &operation TransactionAction<T, E>) Result<T, TransactionError<E>>
```

#### `ValidateIndexes`

```foundation
fn ValidateIndexes(members [IndexMember]) Result<void, IndexError>
```

#### `Where`

```foundation
fn Where($condition Condition) own Filter
```

#### `WriteDocumentMigration`

```foundation
fn WriteDocumentMigration(path String, $migration DocumentMigration, limit u64) Result<void, DocumentScriptError>
```

#### `WriteEmbedded`

Writes an embedded mapper's row into the containing row.

```foundation
fn WriteEmbedded(&row Row, prefix String, $embedded Row) void
```

#### `WriteIndexedSnapshot`

```foundation
fn WriteIndexedSnapshot(path String, table String, columns [ColumnDef], indexes [IndexMember], limit u64) Result<void, SnapshotError>
```

#### `WriteMigrationFile`

```foundation
fn WriteMigrationFile(path String, $file MigrationFile, limit u64) Result<void, SnapshotError>
```

#### `WriteReversibleMigrationFile`

```foundation
fn WriteReversibleMigrationFile(path String, $file ReversibleMigrationFile, limit u64) Result<void, SnapshotError>
```

#### `WriteSeedSnapshot`

```foundation
fn WriteSeedSnapshot(path String, $states own List<SeedState>, limit u64) Result<void, SeedFileError>
```

#### `WriteSnapshot`

```foundation
fn WriteSnapshot(path String, table String, columns [ColumnDef], limit u64) Result<void, SnapshotError>
```
