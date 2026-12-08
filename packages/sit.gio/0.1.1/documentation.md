# Foundation API Reference

## Package `sit.gio`

### Types

#### `Action`

Holds one reference to a native Action.

```foundation
struct Action
```

Implements: `IsAction`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `ActionGroup`

Holds one reference to a native ActionGroup.

```foundation
struct ActionGroup
```

Implements: `IsActionGroup`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `ActionMap`

Holds one reference to a native ActionMap.

```foundation
struct ActionMap
```

Implements: `IsActionMap`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Application`

Holds one reference to a native Application.

```foundation
struct Application
```

Implements: `IsApplication`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `ApplicationCommandLine`

Holds one reference to a native ApplicationCommandLine.

```foundation
struct ApplicationCommandLine
```

Implements: `IsApplicationCommandLine`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `AsyncResult`

Holds one reference to a native AsyncResult.

```foundation
struct AsyncResult
```

Implements: `IsAsyncResult`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Cancellable`

Holds one reference to a native Cancellable.

```foundation
struct Cancellable
```

Implements: `IsCancellable`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `DBusConnection`

Holds one reference to a native DBusConnection.

```foundation
struct DBusConnection
```

Implements: `IsDBusConnection`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `File`

Holds one reference to a native File.

```foundation
struct File
```

Implements: `IsFile`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `FilesystemUsage`

Holds the size and used bytes of a file system.

```foundation
struct FilesystemUsage
```

Fields:

- `Size u64`

  Holds the size in bytes.
- `Used u64`

  Holds the used bytes.

#### `Icon`

Holds one reference to a native Icon.

```foundation
struct Icon
```

Implements: `IsIcon`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Menu`

Holds one reference to a native Menu.

```foundation
struct Menu
```

Implements: `IsMenu`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `MenuModel`

Holds one reference to a native MenuModel.

```foundation
struct MenuModel
```

Implements: `IsMenuModel`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Settings`

Holds one reference to a native Settings.

```foundation
struct Settings
```

Implements: `IsSettings`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `SimpleAction`

Holds one reference to a native SimpleAction.

```foundation
struct SimpleAction
```

Implements: `IsSimpleAction`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `SimpleActionGroup`

Holds one reference to a native SimpleActionGroup.

```foundation
struct SimpleActionGroup
```

Implements: `IsSimpleActionGroup`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `ThemedIcon`

Holds one reference to a native ThemedIcon.

```foundation
struct ThemedIcon
```

Implements: `IsThemedIcon`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

### Contracts

#### `IsAction`

`GAction` represents a single named action.

```foundation
contract IsAction
```

Extends: `IsObject`.

#### `IsActionGroup`

`GActionGroup` represents a group of actions.

```foundation
contract IsActionGroup
```

Extends: `IsObject`.

#### `IsActionMap`

`GActionMap` is an interface for action containers.

```foundation
contract IsActionMap
```

Extends: `IsObject`.

Methods:

##### `AddAction`

Adds an action to the @action_map.

```foundation
fn AddAction(self, actionValue IsAction) void
```

#### `IsApplication`

`GApplication` is the core class for application support.

```foundation
contract IsApplication
```

Extends: `IsObject`, `IsActionGroup`, `IsActionMap`.

Methods:

##### `Activate`

Activates the application.

```foundation
fn Activate(self) void
```

##### `ConnectActivate`

The ::activate signal is emitted on the primary instance when an
activation occurs.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `ConnectCommandLine`

The ::command-line signal is emitted on the primary instance when a
commandline is not handled locally.

```foundation
fn ConnectCommandLine(self, $handler fn(ApplicationCommandLine) i32) u64
```

##### `ConnectStartup`

The ::startup signal is emitted on the primary instance immediately after
registration.

```foundation
fn ConnectStartup(self, $handler fn() void) u64
```

##### `GetApplicationId`

Gets the unique identifier for @application.

```foundation
fn GetApplicationId(self) String
```

##### `GetDbusConnection`

Gets the #GDBusConnection being used by the application, or null.

```foundation
fn GetDbusConnection(self) Option<DBusConnection>
```

##### `GetDbusObjectPath`

Gets the D-Bus object path being used by the application, or null.

```foundation
fn GetDbusObjectPath(self) String
```

##### `GetIsRemote`

Checks if @application is remote.

```foundation
fn GetIsRemote(self) bool
```

##### `Hold`

Increases the use count of @application.

```foundation
fn Hold(self) void
```

##### `Quit`

Immediately quits the application.

```foundation
fn Quit(self) void
```

##### `Register`

Attempts registration of the application.

```foundation
fn Register(self, cancellable IsCancellable) Result<bool, Error>
```

##### `Release`

Decrease the use count of @application.

```foundation
fn Release(self) void
```

#### `IsApplicationCommandLine`

`GApplicationCommandLine` represents a command-line invocation of an
application.

```foundation
contract IsApplicationCommandLine
```

Extends: `IsObject`.

Methods:

##### `GetCwd`

Gets the working directory of the command line invocation.

```foundation
fn GetCwd(self) String
```

##### `SetExitStatus`

Sets the exit status that will be used when the invoking process exits.

```foundation
fn SetExitStatus(self, exitStatus i32) void
```

#### `IsAsyncResult`

`GAsyncResult` provides a base class for implementing asynchronous function
results.

```foundation
contract IsAsyncResult
```

Extends: `IsObject`.

#### `IsCancellable`

`GCancellable` allows operations to be cancelled.

```foundation
contract IsCancellable
```

Extends: `IsObject`.

Methods:

##### `Cancel`

Will set @cancellable to cancelled, and will emit the
#GCancellable::cancelled signal.

```foundation
fn Cancel(self) void
```

#### `IsDBusConnection`

The `GDBusConnection` type is used for D-Bus connections to remote peers such
as a message buses.

```foundation
contract IsDBusConnection
```

Extends: `IsObject`.

#### `IsFile`

`GFile` is a high level abstraction for manipulating files on a virtual file
system.

```foundation
contract IsFile
```

Extends: `IsObject`.

Methods:

##### `GetBasename`

Gets the base name (the last component of the path) for a given #GFile.

```foundation
fn GetBasename(self) String
```

##### `GetPath`

Gets the local pathname for #GFile, if one exists.

```foundation
fn GetPath(self) String
```

#### `IsIcon`

`GIcon` is a very minimal interface for icons.

```foundation
contract IsIcon
```

Extends: `IsObject`.

Methods:

##### `ToString`

Generates a textual representation of @icon that can be used for
serialization such as when passing @icon to a different process or saving
it to persistent storage.

```foundation
fn ToString(self) String
```

#### `IsMenu`

`GMenu` is a simple implementation of [class@Gio.MenuModel].

```foundation
contract IsMenu
```

Extends: `IsMenuModel`.

Methods:

##### `Append`

Convenience function for appending a normal menu item to the end of
@menu.

```foundation
fn Append(self, label String, detailedAction String) void
```

##### `AppendSection`

Convenience function for appending a section menu item to the end of
@menu.

```foundation
fn AppendSection(self, label String, section IsMenuModel) void
```

##### `AppendSubmenu`

Convenience function for appending a submenu menu item to the end of
@menu.

```foundation
fn AppendSubmenu(self, label String, submenu IsMenuModel) void
```

#### `IsMenuModel`

`GMenuModel` represents the contents of a menu — an ordered list of menu
items.

```foundation
contract IsMenuModel
```

Extends: `IsObject`.

#### `IsSettings`

The `GSettings` class provides a convenient API for storing and retrieving
application settings.

```foundation
contract IsSettings
```

Extends: `IsObject`.

Methods:

##### `GetBoolean`

Gets the value that is stored at @key in @settings.

```foundation
fn GetBoolean(self, key String) bool
```

##### `GetDouble`

Gets the value that is stored at @key in @settings.

```foundation
fn GetDouble(self, key String) f64
```

##### `GetInt`

Gets the value that is stored at @key in @settings.

```foundation
fn GetInt(self, key String) i32
```

##### `GetString`

Gets the value that is stored at @key in @settings.

```foundation
fn GetString(self, key String) String
```

##### `Reset`

Resets @key to its default value.

```foundation
fn Reset(self, key String) void
```

##### `SetBoolean`

Sets @key in @settings to @value.

```foundation
fn SetBoolean(self, key String, valueValue bool) bool
```

##### `SetInt`

Sets @key in @settings to @value.

```foundation
fn SetInt(self, key String, valueValue i32) bool
```

##### `SetString`

Sets @key in @settings to @value.

```foundation
fn SetString(self, key String, valueValue String) bool
```

#### `IsSimpleAction`

A `GSimpleAction` is the obvious simple implementation of the
[iface@Gio.Action] interface.

```foundation
contract IsSimpleAction
```

Extends: `IsObject`, `IsAction`.

Methods:

##### `SetEnabled`

Sets the action as enabled or not.

```foundation
fn SetEnabled(self, enabled bool) void
```

#### `IsSimpleActionGroup`

`GSimpleActionGroup` is a hash table filled with [iface@Gio.Action] objects,
implementing the [iface@Gio.ActionGroup] and [iface@Gio.ActionMap]
interfaces.

```foundation
contract IsSimpleActionGroup
```

Extends: `IsObject`, `IsActionGroup`, `IsActionMap`.

#### `IsThemedIcon`

`GThemedIcon` is an implementation of [iface@Gio.Icon] that supports icon
themes.

```foundation
contract IsThemedIcon
```

Extends: `IsObject`, `IsIcon`.

### Functions

#### `ActionFrom`

Wraps a native Action, taking its reference when full.

SAFETY: the pointer must be a live Action instance.

```foundation
fn ActionFrom(pointer *void, full bool) Action
```

#### `ActionFromNullable`

Wraps a borrowed native Action that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Action.

```foundation
fn ActionFromNullable(pointer *void) Action
```

#### `ActionFromOptional`

Wraps a native Action that may be null.

SAFETY: the pointer must be null or a live Action.

```foundation
fn ActionFromOptional(pointer *void, full bool) Option<Action>
```

#### `ActionGroupFrom`

Wraps a native ActionGroup, taking its reference when full.

SAFETY: the pointer must be a live ActionGroup instance.

```foundation
fn ActionGroupFrom(pointer *void, full bool) ActionGroup
```

#### `ActionGroupFromNullable`

Wraps a borrowed native ActionGroup that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ActionGroup.

```foundation
fn ActionGroupFromNullable(pointer *void) ActionGroup
```

#### `ActionGroupFromOptional`

Wraps a native ActionGroup that may be null.

SAFETY: the pointer must be null or a live ActionGroup.

```foundation
fn ActionGroupFromOptional(pointer *void, full bool) Option<ActionGroup>
```

#### `ActionMapFrom`

Wraps a native ActionMap, taking its reference when full.

SAFETY: the pointer must be a live ActionMap instance.

```foundation
fn ActionMapFrom(pointer *void, full bool) ActionMap
```

#### `ActionMapFromNullable`

Wraps a borrowed native ActionMap that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ActionMap.

```foundation
fn ActionMapFromNullable(pointer *void) ActionMap
```

#### `ActionMapFromOptional`

Wraps a native ActionMap that may be null.

SAFETY: the pointer must be null or a live ActionMap.

```foundation
fn ActionMapFromOptional(pointer *void, full bool) Option<ActionMap>
```

#### `ApplicationCommandLineFrom`

Wraps a native ApplicationCommandLine, taking its reference when full.

SAFETY: the pointer must be a live ApplicationCommandLine instance.

```foundation
fn ApplicationCommandLineFrom(pointer *void, full bool) ApplicationCommandLine
```

#### `ApplicationCommandLineFromNullable`

Wraps a borrowed native ApplicationCommandLine that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ApplicationCommandLine.

```foundation
fn ApplicationCommandLineFromNullable(pointer *void) ApplicationCommandLine
```

#### `ApplicationCommandLineFromOptional`

Wraps a native ApplicationCommandLine that may be null.

SAFETY: the pointer must be null or a live ApplicationCommandLine.

```foundation
fn ApplicationCommandLineFromOptional(pointer *void, full bool) Option<ApplicationCommandLine>
```

#### `ApplicationFlagsAllowReplacement`

The AllowReplacement flag of ApplicationFlags.

```foundation
fn ApplicationFlagsAllowReplacement() u32
```

#### `ApplicationFlagsCanOverrideAppId`

The CanOverrideAppId flag of ApplicationFlags.

```foundation
fn ApplicationFlagsCanOverrideAppId() u32
```

#### `ApplicationFlagsDefaultFlags`

The DefaultFlags flag of ApplicationFlags.

```foundation
fn ApplicationFlagsDefaultFlags() u32
```

#### `ApplicationFlagsFlagsNone`

The FlagsNone flag of ApplicationFlags.

```foundation
fn ApplicationFlagsFlagsNone() u32
```

#### `ApplicationFlagsHandlesCommandLine`

The HandlesCommandLine flag of ApplicationFlags.

```foundation
fn ApplicationFlagsHandlesCommandLine() u32
```

#### `ApplicationFlagsHandlesOpen`

The HandlesOpen flag of ApplicationFlags.

```foundation
fn ApplicationFlagsHandlesOpen() u32
```

#### `ApplicationFlagsIsLauncher`

The IsLauncher flag of ApplicationFlags.

```foundation
fn ApplicationFlagsIsLauncher() u32
```

#### `ApplicationFlagsIsService`

The IsService flag of ApplicationFlags.

```foundation
fn ApplicationFlagsIsService() u32
```

#### `ApplicationFlagsNonUnique`

The NonUnique flag of ApplicationFlags.

```foundation
fn ApplicationFlagsNonUnique() u32
```

#### `ApplicationFlagsReplace`

The Replace flag of ApplicationFlags.

```foundation
fn ApplicationFlagsReplace() u32
```

#### `ApplicationFlagsSendEnvironment`

The SendEnvironment flag of ApplicationFlags.

```foundation
fn ApplicationFlagsSendEnvironment() u32
```

#### `ApplicationFrom`

Wraps a native Application, taking its reference when full.

SAFETY: the pointer must be a live Application instance.

```foundation
fn ApplicationFrom(pointer *void, full bool) Application
```

#### `ApplicationFromNullable`

Wraps a borrowed native Application that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Application.

```foundation
fn ApplicationFromNullable(pointer *void) Application
```

#### `ApplicationFromOptional`

Wraps a native Application that may be null.

SAFETY: the pointer must be null or a live Application.

```foundation
fn ApplicationFromOptional(pointer *void, full bool) Option<Application>
```

#### `AsyncResultFrom`

Wraps a native AsyncResult, taking its reference when full.

SAFETY: the pointer must be a live AsyncResult instance.

```foundation
fn AsyncResultFrom(pointer *void, full bool) AsyncResult
```

#### `AsyncResultFromNullable`

Wraps a borrowed native AsyncResult that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AsyncResult.

```foundation
fn AsyncResultFromNullable(pointer *void) AsyncResult
```

#### `AsyncResultFromOptional`

Wraps a native AsyncResult that may be null.

SAFETY: the pointer must be null or a live AsyncResult.

```foundation
fn AsyncResultFromOptional(pointer *void, full bool) Option<AsyncResult>
```

#### `CallWithFileSync`

Calls a D-Bus method and sends a file, opened read only, as handle 0.

SAFETY: the connection must be a live GDBusConnection and parameters a
GVariant tuple whose handle refers to index 0; a floating value is
consumed. The reply is owned by the caller.

```foundation
fn CallWithFileSync(connection *void, name String, path String, iface String, method String, parameters *void, file String, limit i32) Result<*void, String>
```

#### `CancellableFrom`

Wraps a native Cancellable, taking its reference when full.

SAFETY: the pointer must be a live Cancellable instance.

```foundation
fn CancellableFrom(pointer *void, full bool) Cancellable
```

#### `CancellableFromNullable`

Wraps a borrowed native Cancellable that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Cancellable.

```foundation
fn CancellableFromNullable(pointer *void) Cancellable
```

#### `CancellableFromOptional`

Wraps a native Cancellable that may be null.

SAFETY: the pointer must be null or a live Cancellable.

```foundation
fn CancellableFromOptional(pointer *void, full bool) Option<Cancellable>
```

#### `DBusConnectionFrom`

Wraps a native DBusConnection, taking its reference when full.

SAFETY: the pointer must be a live DBusConnection instance.

```foundation
fn DBusConnectionFrom(pointer *void, full bool) DBusConnection
```

#### `DBusConnectionFromNullable`

Wraps a borrowed native DBusConnection that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DBusConnection.

```foundation
fn DBusConnectionFromNullable(pointer *void) DBusConnection
```

#### `DBusConnectionFromOptional`

Wraps a native DBusConnection that may be null.

SAFETY: the pointer must be null or a live DBusConnection.

```foundation
fn DBusConnectionFromOptional(pointer *void, full bool) Option<DBusConnection>
```

#### `FileFrom`

Wraps a native File, taking its reference when full.

SAFETY: the pointer must be a live File instance.

```foundation
fn FileFrom(pointer *void, full bool) File
```

#### `FileFromNullable`

Wraps a borrowed native File that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live File.

```foundation
fn FileFromNullable(pointer *void) File
```

#### `FileFromOptional`

Wraps a native File that may be null.

SAFETY: the pointer must be null or a live File.

```foundation
fn FileFromOptional(pointer *void, full bool) Option<File>
```

#### `FileNewForPath`

Constructs a #GFile for a given path.

```foundation
fn FileNewForPath(path String) File
```

#### `IconFrom`

Wraps a native Icon, taking its reference when full.

SAFETY: the pointer must be a live Icon instance.

```foundation
fn IconFrom(pointer *void, full bool) Icon
```

#### `IconFromNullable`

Wraps a borrowed native Icon that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Icon.

```foundation
fn IconFromNullable(pointer *void) Icon
```

#### `IconFromOptional`

Wraps a native Icon that may be null.

SAFETY: the pointer must be null or a live Icon.

```foundation
fn IconFromOptional(pointer *void, full bool) Option<Icon>
```

#### `IsSystemMount`

Tells whether a mount is part of the system rather than a place for
files, by its file system type, device and mount point.

```foundation
fn IsSystemMount(kind String, device String, mountPoint String) bool
```

#### `MenuFrom`

Wraps a native Menu, taking its reference when full.

SAFETY: the pointer must be a live Menu instance.

```foundation
fn MenuFrom(pointer *void, full bool) Menu
```

#### `MenuFromNullable`

Wraps a borrowed native Menu that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Menu.

```foundation
fn MenuFromNullable(pointer *void) Menu
```

#### `MenuFromOptional`

Wraps a native Menu that may be null.

SAFETY: the pointer must be null or a live Menu.

```foundation
fn MenuFromOptional(pointer *void, full bool) Option<Menu>
```

#### `MenuModelFrom`

Wraps a native MenuModel, taking its reference when full.

SAFETY: the pointer must be a live MenuModel instance.

```foundation
fn MenuModelFrom(pointer *void, full bool) MenuModel
```

#### `MenuModelFromNullable`

Wraps a borrowed native MenuModel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MenuModel.

```foundation
fn MenuModelFromNullable(pointer *void) MenuModel
```

#### `MenuModelFromOptional`

Wraps a native MenuModel that may be null.

SAFETY: the pointer must be null or a live MenuModel.

```foundation
fn MenuModelFromOptional(pointer *void, full bool) Option<MenuModel>
```

#### `NewCancellable`

Creates a new #GCancellable object.

```foundation
fn NewCancellable() Cancellable
```

#### `NewMenu`

Creates a new #GMenu.

```foundation
fn NewMenu() Menu
```

#### `NewSettings`

Creates a new [class@Gio.Settings] object with the schema specified by
@schema_id.

```foundation
fn NewSettings(schemaId String) Settings
```

#### `NewSimpleActionGroup`

Creates a new, empty, #GSimpleActionGroup.

```foundation
fn NewSimpleActionGroup() SimpleActionGroup
```

#### `NewThemedIcon`

Creates a new themed icon for @iconname.

```foundation
fn NewThemedIcon(iconname String) ThemedIcon
```

#### `ReadFilesystemUsage`

Reads the size and use of the file system holding a path; nothing when
it cannot be read. It blocks while the file system answers.

```foundation
fn ReadFilesystemUsage(path String) Option<FilesystemUsage>
```

#### `SchemaHasKey`

Tells whether a settings schema is installed and has a key.

An empty key only asks whether the schema is installed.

```foundation
fn SchemaHasKey(id String, key String) bool
```

#### `SchemaKeyType`

Returns the GVariant type of a settings key, such as b, or an empty text
when the schema or the key is not installed.

```foundation
fn SchemaKeyType(id String, key String) String
```

#### `SetSettingsValue`

Sets a settings key to a GVariant; tells whether it was written.

SAFETY: the value must be a live GVariant of the key type; a floating
value is consumed, a held one gains a reference.

```foundation
fn SetSettingsValue(settings Settings, key String, value *void) bool
```

#### `SettingsFrom`

Wraps a native Settings, taking its reference when full.

SAFETY: the pointer must be a live Settings instance.

```foundation
fn SettingsFrom(pointer *void, full bool) Settings
```

#### `SettingsFromNullable`

Wraps a borrowed native Settings that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Settings.

```foundation
fn SettingsFromNullable(pointer *void) Settings
```

#### `SettingsFromOptional`

Wraps a native Settings that may be null.

SAFETY: the pointer must be null or a live Settings.

```foundation
fn SettingsFromOptional(pointer *void, full bool) Option<Settings>
```

#### `SettingsSetDouble`

Writes a double key of a settings object and tells whether it was
writable.

```foundation
fn SettingsSetDouble(settings IsSettings, key String, value f64) bool
```

#### `SettingsSync`

Ensures that all pending operations are complete for the default backend.

```foundation
fn SettingsSync() void
```

#### `SettingsValue`

Returns the GVariant of a settings key, owned by the caller.

SAFETY: the caller releases the returned value with g_variant_unref.

```foundation
fn SettingsValue(settings Settings, key String) *void
```

#### `SimpleActionFrom`

Wraps a native SimpleAction, taking its reference when full.

SAFETY: the pointer must be a live SimpleAction instance.

```foundation
fn SimpleActionFrom(pointer *void, full bool) SimpleAction
```

#### `SimpleActionFromNullable`

Wraps a borrowed native SimpleAction that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SimpleAction.

```foundation
fn SimpleActionFromNullable(pointer *void) SimpleAction
```

#### `SimpleActionFromOptional`

Wraps a native SimpleAction that may be null.

SAFETY: the pointer must be null or a live SimpleAction.

```foundation
fn SimpleActionFromOptional(pointer *void, full bool) Option<SimpleAction>
```

#### `SimpleActionGroupFrom`

Wraps a native SimpleActionGroup, taking its reference when full.

SAFETY: the pointer must be a live SimpleActionGroup instance.

```foundation
fn SimpleActionGroupFrom(pointer *void, full bool) SimpleActionGroup
```

#### `SimpleActionGroupFromNullable`

Wraps a borrowed native SimpleActionGroup that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SimpleActionGroup.

```foundation
fn SimpleActionGroupFromNullable(pointer *void) SimpleActionGroup
```

#### `SimpleActionGroupFromOptional`

Wraps a native SimpleActionGroup that may be null.

SAFETY: the pointer must be null or a live SimpleActionGroup.

```foundation
fn SimpleActionGroupFromOptional(pointer *void, full bool) Option<SimpleActionGroup>
```

#### `ThemedIconFrom`

Wraps a native ThemedIcon, taking its reference when full.

SAFETY: the pointer must be a live ThemedIcon instance.

```foundation
fn ThemedIconFrom(pointer *void, full bool) ThemedIcon
```

#### `ThemedIconFromNullable`

Wraps a borrowed native ThemedIcon that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ThemedIcon.

```foundation
fn ThemedIconFromNullable(pointer *void) ThemedIcon
```

#### `ThemedIconFromOptional`

Wraps a native ThemedIcon that may be null.

SAFETY: the pointer must be null or a live ThemedIcon.

```foundation
fn ThemedIconFromOptional(pointer *void, full bool) Option<ThemedIcon>
```
