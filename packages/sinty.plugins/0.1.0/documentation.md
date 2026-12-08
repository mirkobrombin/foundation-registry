# Foundation API Reference

## Package `sinty.plugins`

### Types

#### `CatalogEntry`

One plugin offered by the signed app plugin catalog. Url and Sha256 name
the bundle for this computer and are empty when the plugin has none.

```foundation
struct CatalogEntry
```

Implements: `Cloner<CatalogEntry>`.

Fields:

- `Id String`

  The plugin identifier, also its install directory name.
- `Module String`

  The module name of the plugin, the identifier when the catalog has none.
- `Name String`

  The name shown to people.
- `Summary String`

  A short description, possibly empty.
- `Author String`

  Who made the plugin, possibly empty.
- `App String`

  The application identifier of the app that loads the plugin.
- `HostDirectory String`

  The directory, under the app plugin root, of the app that loads it.
- `Version String`

  The plugin version, possibly empty.
- `Icon Option<String>`

  The icon name, when the catalog gives one.
- `Url Option<String>`

  Where the bundle for this computer is downloaded from.
- `Sha256 Option<String>`

  The lowercase hexadecimal SHA-256 of that bundle.

##### Methods

###### `Clone`

Returns an independent copy of the entry.

```foundation
fn Clone(self) CatalogEntry
```

### Enums

#### `CatalogError`

Why a catalog could not be read.

```foundation
enum CatalogError
```

Variants:

- `BadSignature`

  The signature does not match the catalog.
- `Malformed`

  The catalog is not a JSON object with a plugins array.

### Functions

#### `AppPluginDirectory`

Returns the directory a catalog plugin is installed in.

```foundation
fn AppPluginDirectory(entry CatalogEntry) String
```

#### `AppPluginInstalled`

Reports whether a catalog plugin is installed.

```foundation
fn AppPluginInstalled(entry CatalogEntry) bool
```

#### `AppPluginRoot`

Returns the directory app plugins are installed in, one directory per
host app and plugin below it.

```foundation
fn AppPluginRoot() String
```

#### `BundleMatches`

Reports whether bundle has the lowercase hexadecimal SHA-256 the catalog
lists for it.

```foundation
fn BundleMatches(bundle Bytes, sha256 String) bool
```

#### `CatalogArchitecture`

Returns the bundle architecture this computer installs, aarch64 on 64-bit
ARM and x86_64 elsewhere.

```foundation
fn CatalogArchitecture() String
```

#### `CatalogIndex`

Returns the address of the catalog, or the one SINGULARITY_PLUGIN_INDEX
names. Its signature is at the same address followed by .sig.

```foundation
fn CatalogIndex() String
```

#### `CatalogPublicKey`

Returns the Ed25519 public key the catalog is signed with, in base64.

```foundation
fn CatalogPublicKey() String
```

#### `ParseCatalog`

Reads a verified catalog for this computer. Plugins whose identifier or
host directory could escape the app plugin root are left out.

```foundation
fn ParseCatalog(source String) Result<Vec<CatalogEntry>, CatalogError>
```

#### `ParseCatalogFor`

Reads a verified catalog, taking the bundle of architecture.

```foundation
fn ParseCatalogFor(source String, architecture String) Result<Vec<CatalogEntry>, CatalogError>
```

#### `VerifyCatalog`

Reports whether signature, the base64 text of the .sig file, is a valid
signature of the catalog bytes under the catalog key.

```foundation
fn VerifyCatalog(index Bytes, signature String) bool
```

#### `VerifyCatalogWith`

Reports whether signature, the base64 text of the .sig file, is a valid
signature of the catalog bytes under key, a base64 Ed25519 public key.

```foundation
fn VerifyCatalogWith(key String, index Bytes, signature String) bool
```
