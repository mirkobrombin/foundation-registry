# Foundation API Reference

## Package `orm.tooling`

### Types

#### `SeedDirectoryPlan`

```foundation
struct SeedDirectoryPlan
```

Fields:

- `HistoryPath String`
- `Tables own List<SeedTable>`
- `Active Row`

### Functions

#### `ApplyMigrationFile`

```foundation
fn ApplyMigrationFile(&store MigrationStore, $migration MigrationFile) i32
```

#### `ApplyMigrationFiles`

```foundation
fn ApplyMigrationFiles(&store MigrationStore, $files own List<MigrationFile>) i32
```

#### `ApplySeedDirectory`

```foundation
fn ApplySeedDirectory(&store SeedStore, $plan SeedDirectoryPlan) Result<void, String>
```

#### `LoadMigrationFiles`

```foundation
fn LoadMigrationFiles(args [String], start usize) Result<own List<MigrationFile>, String>
```

#### `LoadSchemaSet`

```foundation
fn LoadSchemaSet(directory String) Result<own List<IndexedSnapshot>, String>
```

#### `PlanSchemaSet`

```foundation
fn PlanSchemaSet($current own List<IndexedSnapshot>, $target own List<IndexedSnapshot>) own List<TableMigration>
```

#### `PrepareSeedDirectory`

```foundation
fn PrepareSeedDirectory(modelsDirectory String, seedsDirectory String) Result<Option<SeedDirectoryPlan>, String>
```

#### `SeedDatabase`

```foundation
fn SeedDatabase(&store SeedStore, modelsDirectory String, seedsDirectory String) i32
```

#### `UpdateDatabase`

```foundation
fn UpdateDatabase(&store MigrationStore, files [String]) i32
```
