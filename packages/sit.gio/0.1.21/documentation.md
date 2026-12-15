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

#### `AppInfo`

Holds one reference to a native AppInfo.

```foundation
struct AppInfo
```

Implements: `IsAppInfo`.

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

#### `AppLaunchContext`

Holds one reference to a native AppLaunchContext.

```foundation
struct AppLaunchContext
```

Implements: `IsAppLaunchContext`.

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

###### `IsCancelled`

Reports cancellation from the calling thread or a worker.

```foundation
fn IsCancelled(self) bool
```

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

#### `FileEnumerator`

Owns a directory stream until iteration stops.

```foundation
struct FileEnumerator
```

##### Methods

###### `Next`

Reads the next entry until cancellation, error or end of directory.

```foundation
fn Next(self, cancel IsCancellable) Option<FileInfo>
```

#### `FileInfo`

Holds the attributes returned by a file query or directory enumeration.

```foundation
struct FileInfo
```

##### Methods

###### `AttributeUint32`

Reads a 32-bit unsigned attribute.

```foundation
fn AttributeUint32(self, key String) u32
```

###### `AttributeUint64`

Reads a 64-bit unsigned attribute.

```foundation
fn AttributeUint64(self, key String) u64
```

###### `ContentType`

Returns the content type, or empty text if unavailable.

```foundation
fn ContentType(self) String
```

###### `DisplayName`

Returns the name for display to the user.

```foundation
fn DisplayName(self) String
```

###### `Hidden`

Tells whether the file is hidden.

```foundation
fn Hidden(self) bool
```

###### `Icon`

Returns a reference to the file icon when requested.

```foundation
fn Icon(self) Option<Icon>
```

###### `Kind`

Returns the GFileType value.

```foundation
fn Kind(self) i32
```

###### `Name`

Returns the file name used by the filesystem.

```foundation
fn Name(self) String
```

###### `Pointer`

Borrows the native file info for object storage.

SAFETY: callers retaining the pointer must take their own reference.

```foundation
fn Pointer(self) *void
```

###### `Size`

Returns the size in bytes.

```foundation
fn Size(self) i64
```

#### `FileStamp`

When a file was last changed and how large it is.

```foundation
struct FileStamp
```

Fields:

- `Seconds u64`

  Seconds since the Unix epoch.
- `Micros u32`

  Microseconds past Seconds.
- `Size i64`

  Size in bytes.

#### `FileText`

A text prefix and whether more bytes were available.

```foundation
struct FileText
```

Fields:

- `Text String`

  Decoded text up to the byte limit.
- `Binary bool`

  True when the prefix contains a zero byte.
- `Truncated bool`

  True when a lookahead read found another byte.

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
- `Free u64`

  Holds the bytes free for ordinary users.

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

#### `ListModel`

Holds one reference to a native ListModel.

```foundation
struct ListModel
```

Implements: `IsListModel`.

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

#### `ListStore`

Holds one reference to a native ListStore.

```foundation
struct ListStore
```

Implements: `IsListStore`.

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

#### `Mount`

Holds a mounted file system.

```foundation
struct Mount
```

##### Methods

###### `CanEject`

Tells whether the mount can be ejected.

```foundation
fn CanEject(self) bool
```

###### `Eject`

Ejects the mount without asking anything, and hands done an empty
text, or what went wrong.

```foundation
fn Eject(self, $done fn(String) void) void
```

###### `Identifier`

Reads a volume identifier such as uuid, or empty when unavailable.

```foundation
fn Identifier(self, name String) String
```

###### `Pointer`

Returns the native GMount.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

###### `Release`

Drops the reference FindMount gave this mount.

```foundation
fn Release(self) void
```

###### `RootUri`

Returns the URI of the root folder of the mount.

```foundation
fn RootUri(self) String
```

###### `UnixDevice`

Returns the Unix device of the volume behind the mount, such as
/dev/sdb1, or an empty text when it has none.

```foundation
fn UnixDevice(self) String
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

#### `SettingsSchema`

Holds one reference to a native SettingsSchema.

```foundation
struct SettingsSchema
```

Implements: `IsSettingsSchema`.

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

#### `SettingsSchemaSource`

Holds one reference to a native SettingsSchemaSource.

```foundation
struct SettingsSchemaSource
```

Implements: `IsSettingsSchemaSource`.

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

#### `UnixPacketSocket`

A connected Unix socket that preserves packet boundaries.

```foundation
struct UnixPacketSocket
```

##### Methods

###### `Clone`

Retains a reference to the same connection.

```foundation
fn Clone(self) UnixPacketSocket
```

###### `Close`

Closes the connection.

```foundation
fn Close(self) void
```

###### `IsClosed`

Tells whether the socket was closed.

```foundation
fn IsClosed(self) bool
```

###### `Pointer`

Returns the GSocket.

```foundation
fn Pointer(self) *void
```

###### `Receive`

Reads one packet, truncated to the supplied limit.

```foundation
fn Receive(self, limit u32) Option<own Bytes>
```

###### `Send`

Sends a single packet.

```foundation
fn Send(self, data Bytes) bool
```

###### `SendPacket`

Sends a single packet and tells whether it went out, the buffer was
full on a socket that does not wait, or the connection failed.

```foundation
fn SendPacket(self, data Bytes) PacketSend
```

###### `SetBlocking`

Controls whether the socket waits for a packet or free buffer space.

```foundation
fn SetBlocking(self, enabled bool) void
```

###### `SetTimeout`

Sets how many seconds blocking calls wait; 0 waits without limit.

```foundation
fn SetTimeout(self, seconds u32) void
```

#### `VolumeMonitor`

Holds the process-wide volume monitor.

```foundation
struct VolumeMonitor
```

##### Methods

###### `ConnectMountAdded`

Calls a handler whenever a file system is mounted; returns the
handler id for Disconnect.

```foundation
fn ConnectMountAdded(self, $handler fn() void) u64
```

###### `ConnectMountRemoved`

Calls a handler whenever a file system is unmounted; returns the
handler id for Disconnect.

```foundation
fn ConnectMountRemoved(self, $handler fn() void) u64
```

###### `Disconnect`

Stops calling a handler connected on this monitor.

```foundation
fn Disconnect(self, handler u64) void
```

###### `FindMount`

Returns the first mount accept takes, with its own reference, or
nothing.

```foundation
fn FindMount(self, $accept fn(Mount) bool) Option<Mount>
```

###### `Pointer`

Returns the native GVolumeMonitor.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

###### `Release`

Releases the monitor reference returned by VolumeMonitorGet.

```foundation
fn Release(self) void
```

### Enums

#### `PacketSend`

How a packet send ended.

```foundation
enum PacketSend
```

Variants:

- `Sent`
- `WouldBlock`
- `Failed`

#### `SettingsBindFlags`

How a setting and a property follow each other.

```foundation
enum SettingsBindFlags
```

Variants:

- `Default`

  Both ways: the property follows the setting and the setting follows
  the property.
- `Get`

  The property follows the setting only.
- `Set`

  The setting follows the property only.
- `GetNoChanges`

  Read once, then never again.
- `InvertBoolean`

  Both ways, with a boolean property inverted.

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

#### `IsAppInfo`

Information about an installed application and methods to launch it (with
file arguments).

```foundation
contract IsAppInfo
```

Extends: `IsObject`.

Methods:

##### `GetCommandline`

Gets the commandline with which the application will be started.

```foundation
fn GetCommandline(self) String
```

##### `GetDisplayName`

Gets the display name of the application.

```foundation
fn GetDisplayName(self) String
```

##### `GetExecutable`

Gets the executable’s name for the installed application.

```foundation
fn GetExecutable(self) String
```

##### `GetIcon`

Gets the icon for the application.

```foundation
fn GetIcon(self) Option<Icon>
```

##### `GetId`

Gets the ID of an application.

```foundation
fn GetId(self) String
```

##### `GetName`

Gets the installed name of the application.

```foundation
fn GetName(self) String
```

##### `ShouldShow`

Checks if the application info should be shown in menus that list
available applications.

```foundation
fn ShouldShow(self) bool
```

#### `IsAppLaunchContext`

Integrating the launch with the launching application.

```foundation
contract IsAppLaunchContext
```

Extends: `IsObject`.

Methods:

##### `Setenv`

Arranges for @variable to be set to @value in the child’s environment
when @context is used to launch an application.

```foundation
fn Setenv(self, variable String, valueValue String) void
```

##### `Unsetenv`

Arranges for @variable to be unset in the child’s environment when
@context is used to launch an application.

```foundation
fn Unsetenv(self, variable String) void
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

##### `Equal`

Checks if the two given #GFiles refer to the same file.

```foundation
fn Equal(self, file2 IsFile) bool
```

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

#### `IsListModel`

`GListModel` is an interface that represents a mutable list of
[class@GObject.Object].

```foundation
contract IsListModel
```

Extends: `IsObject`.

Methods:

##### `ConnectItemsChanged`

This signal is emitted whenever items were added to or removed from
@list.

```foundation
fn ConnectItemsChanged(self, $handler fn(u32, u32, u32) void) u64
```

##### `GetItemType`

Gets the type of the items in @list.

```foundation
fn GetItemType(self) usize
```

##### `GetNItems`

Gets the number of items in @list.

```foundation
fn GetNItems(self) u32
```

##### `GetObject`

Get the item at @position.

```foundation
fn GetObject(self, position u32) Option<Object>
```

##### `ItemsChanged`

Emits the #GListModel::items-changed signal on @list.

```foundation
fn ItemsChanged(self, position u32, removed u32, added u32) void
```

#### `IsListStore`

`GListStore` is a simple implementation of [iface@Gio.ListModel] that stores
all items in memory.

```foundation
contract IsListStore
```

Extends: `IsObject`, `IsListModel`.

Methods:

##### `Append`

Appends @item to @store.

```foundation
fn Append(self, item IsObject) void
```

##### `Find`

Looks up the given @item in the list store by looping over the items
until the first occurrence of @item.

```foundation
fn Find(self, item IsObject) Option<u32>
```

##### `Insert`

Inserts @item into @store at @position.

```foundation
fn Insert(self, position u32, item IsObject) void
```

##### `Remove`

Removes the item from @store that is at @position.

```foundation
fn Remove(self, position u32) void
```

##### `RemoveAll`

Removes all items from @store.

```foundation
fn RemoveAll(self) void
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

##### `GetStrv`

A convenience variant of [method@Gio.Settings.get] for string arrays.

```foundation
fn GetStrv(self, key String) own List<String>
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

##### `SetStrv`

Sets @key in @settings to @value.

```foundation
fn SetStrv(self, key String, valueValue [String]) bool
```

#### `IsSettingsSchema`

The [struct@Gio.SettingsSchemaSource] and `GSettingsSchema` APIs provide a
mechanism for advanced control over the loading of schemas and a mechanism
for introspecting their content.

```foundation
contract IsSettingsSchema
```

Methods:

##### `GetId`

Get the ID of @schema.

```foundation
fn GetId(self) String
```

##### `HasKey`

Checks if @schema has a key named @name.

```foundation
fn HasKey(self, name String) bool
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsSettingsSchemaSource`

This is an opaque structure type.

```foundation
contract IsSettingsSchemaSource
```

Methods:

##### `Lookup`

Looks up a schema with the identifier @schema_id in @source.

```foundation
fn Lookup(self, schemaId String, recursive bool) Option<SettingsSchema>
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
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

#### `ActionBaseName`

Returns the action name of a detailed action, without its target.

```foundation
fn ActionBaseName(detailed String) Option<String>
```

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

#### `ActionGroupType`

Returns the registered type of ActionGroup.

```foundation
fn ActionGroupType() usize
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

#### `ActionMapType`

Returns the registered type of ActionMap.

```foundation
fn ActionMapType() usize
```

#### `ActionType`

Returns the registered type of Action.

```foundation
fn ActionType() usize
```

#### `AppInfoCreateFromCommandline`

Creates an application that runs a command line, with the name shown
for it while it starts. Flags are GAppInfoCreateFlags bits.

```foundation
fn AppInfoCreateFromCommandline(commandline String, name String, flags u32) Result<AppInfo, Error>
```

#### `AppInfoFrom`

Wraps a native AppInfo, taking its reference when full.

SAFETY: the pointer must be a live AppInfo instance.

```foundation
fn AppInfoFrom(pointer *void, full bool) AppInfo
```

#### `AppInfoFromNullable`

Wraps a borrowed native AppInfo that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AppInfo.

```foundation
fn AppInfoFromNullable(pointer *void) AppInfo
```

#### `AppInfoFromOptional`

Wraps a native AppInfo that may be null.

SAFETY: the pointer must be null or a live AppInfo.

```foundation
fn AppInfoFromOptional(pointer *void, full bool) Option<AppInfo>
```

#### `AppInfoLaunch`

Starts an application without files to open, in a launch context.

```foundation
fn AppInfoLaunch(info IsAppInfo, context IsAppLaunchContext) Result<bool, Error>
```

#### `AppInfoLaunchFile`

Opens a single file with the selected application.

```foundation
fn AppInfoLaunchFile(app IsAppInfo, file IsFile, context IsAppLaunchContext) Result<bool, Error>
```

#### `AppInfoLaunchUris`

Starts an application to open the given URIs, in a launch context.

```foundation
fn AppInfoLaunchUris(info IsAppInfo, uris [String], context IsAppLaunchContext) Result<bool, Error>
```

#### `AppInfoMonitor`

Returns the application info monitor for the current thread's main context.

```foundation
fn AppInfoMonitor() Object
```

#### `AppInfoSupportsUris`

Reports whether the application accepts URI arguments.

```foundation
fn AppInfoSupportsUris(app IsAppInfo) bool
```

#### `AppInfoType`

Returns the registered type of AppInfo.

```foundation
fn AppInfoType() usize
```

#### `AppLaunchContextFrom`

Wraps a native AppLaunchContext, taking its reference when full.

SAFETY: the pointer must be a live AppLaunchContext instance.

```foundation
fn AppLaunchContextFrom(pointer *void, full bool) AppLaunchContext
```

#### `AppLaunchContextFromNullable`

Wraps a borrowed native AppLaunchContext that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AppLaunchContext.

```foundation
fn AppLaunchContextFromNullable(pointer *void) AppLaunchContext
```

#### `AppLaunchContextFromOptional`

Wraps a native AppLaunchContext that may be null.

SAFETY: the pointer must be null or a live AppLaunchContext.

```foundation
fn AppLaunchContextFromOptional(pointer *void, full bool) Option<AppLaunchContext>
```

#### `AppLaunchContextType`

Returns the registered type of AppLaunchContext.

```foundation
fn AppLaunchContextType() usize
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

#### `ApplicationCommandLineType`

Returns the registered type of ApplicationCommandLine.

```foundation
fn ApplicationCommandLineType() usize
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

#### `ApplicationGetDefault`

Returns the application of the process, if one is registered.

```foundation
fn ApplicationGetDefault() Option<Application>
```

#### `ApplicationIdIsValid`

Checks an application identifier against the GApplication rules.

```foundation
fn ApplicationIdIsValid(id String) bool
```

#### `ApplicationType`

Returns the registered type of Application.

```foundation
fn ApplicationType() usize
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

#### `AsyncResultType`

Returns the registered type of AsyncResult.

```foundation
fn AsyncResultType() usize
```

#### `BindSetting`

Binds a setting to a property of an object, for as long as the object
lives.

SAFETY: object must be a live GObject instance.

```foundation
fn BindSetting(settings IsSettings, key String, object *void, property String, flags SettingsBindFlags) void
```

#### `CallWithFileSync`

Calls a D-Bus method and sends a file, opened read only, as handle 0.

SAFETY: the connection must be a live GDBusConnection and parameters a
GVariant tuple whose handle refers to index 0; a floating value is
consumed. The reply is owned by the caller.

```foundation
fn CallWithFileSync(connection *void, name String, path String, iface String, method String, parameters *void, file String, limit i32) Result<*void, String>
```

#### `CallWithFilesSync`

Calls a D-Bus method and sends files, opened read only, as handles 0,
1 and on, in order; flags are GDBusCallFlags.

SAFETY: the connection must be a live GDBusConnection and parameters a
GVariant tuple whose handles refer to those indexes; a floating value is
consumed. The reply is owned by the caller.

```foundation
fn CallWithFilesSync(connection *void, name String, path String, iface String, method String, parameters *void, files [String], flags i32, limit i32) Result<*void, String>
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

#### `CancellableType`

Returns the registered type of Cancellable.

```foundation
fn CancellableType() usize
```

#### `ConnectUnixPacket`

Opens a Unix sequenced-packet connection with a timeout in seconds.

```foundation
fn ConnectUnixPacket(path String, seconds u32) Option<UnixPacketSocket>
```

#### `ContentTypeDescription`

Returns a localized description, falling back to the type itself.

```foundation
fn ContentTypeDescription(kind String) String
```

#### `ContentTypeIsA`

Tells whether a GIO content type matches or inherits from supertype.

```foundation
fn ContentTypeIsA(kind String, supertype String) bool
```

#### `ContentTypeMime`

Resolves a platform content type to its MIME type.

```foundation
fn ContentTypeMime(kind String) String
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

#### `DBusConnectionType`

Returns the registered type of DBusConnection.

```foundation
fn DBusConnectionType() usize
```

#### `DefaultHandler`

Finds the configured handler for a file type.

```foundation
fn DefaultHandler(kind String) Option<AppInfo>
```

#### `DefaultNetworkMonitor`

Retains the default network monitor for property and signal access.

```foundation
fn DefaultNetworkMonitor() Option<Object>
```

#### `DesktopAppActionName`

Returns the localized title of a desktop entry action.

```foundation
fn DesktopAppActionName(info IsAppInfo, actionName String) String
```

#### `DesktopAppActions`

Visits the action identifiers in desktop entry order.

```foundation
fn DesktopAppActions(info IsAppInfo, visit fn(String) void) void
```

#### `DesktopAppInfoGetBoolean`

Reads a boolean key of the desktop file of an application.

The application must come from DesktopAppInfoNew or
DesktopAppInfoNewFromFilename.

```foundation
fn DesktopAppInfoGetBoolean(info IsAppInfo, key String) bool
```

#### `DesktopAppInfoGetFilename`

Returns the path of the desktop file of an application.

```foundation
fn DesktopAppInfoGetFilename(info IsAppInfo) String
```

#### `DesktopAppInfoGetString`

Reads a text key of the desktop file of an application, or an empty
text when the key is missing.

```foundation
fn DesktopAppInfoGetString(info IsAppInfo, key String) String
```

#### `DesktopAppInfoHasAction`

Tells whether the desktop file of an application declares an action,
such as the updates action of a store.

The application must come from DesktopAppInfoNew or
DesktopAppInfoNewFromFilename.

```foundation
fn DesktopAppInfoHasAction(info IsAppInfo, actionName String) bool
```

#### `DesktopAppInfoHasKey`

Tells whether the desktop file of an application has a key.

```foundation
fn DesktopAppInfoHasKey(info IsAppInfo, key String) bool
```

#### `DesktopAppInfoLaunchAction`

Starts an action the desktop file of an application declares, in a
launch context.

The application must come from DesktopAppInfoNew or
DesktopAppInfoNewFromFilename.

```foundation
fn DesktopAppInfoLaunchAction(info IsAppInfo, actionName String, context IsAppLaunchContext) void
```

#### `DesktopAppInfoNew`

Finds an installed application by its desktop file id, such as
org.example.App.desktop.

```foundation
fn DesktopAppInfoNew(id String) Option<AppInfo>
```

#### `DesktopAppInfoNewFromFilename`

Reads an application from a desktop file path.

```foundation
fn DesktopAppInfoNewFromFilename(path String) Option<AppInfo>
```

#### `EnumerateFiles`

Opens a directory for synchronous iteration.

```foundation
fn EnumerateFiles(file IsFile, attributes String, nofollow bool, cancel IsCancellable) Option<FileEnumerator>
```

#### `ExchangeOverSocket`

Connects to a host, over TLS when asked, sends a request and returns
what the peer sends back until it closes the connection, at most limit
bytes. It blocks, so call it from a worker thread.

With trustAny, any certificate is accepted: devices on a local network,
such as printers, use self-signed ones.

```foundation
fn ExchangeOverSocket(host String, port u16, tls bool, trustAny bool, request Bytes, limit u64, timeoutSeconds u32) Result<own Bytes, String>
```

#### `ExchangeOverUnixSocket`

Connects to a local socket at path, sends a request and returns what
the peer sends back until it closes the connection, at most limit
bytes. Every step waits at most timeoutSeconds. It blocks, so call it
from a worker thread.

```foundation
fn ExchangeOverUnixSocket(path String, request Bytes, limit u64, timeoutSeconds u32) Result<own Bytes, String>
```

#### `ExchangeOverUnixSocketCancellable`

Interrupts connection, send and receive when cancel is triggered.

```foundation
fn ExchangeOverUnixSocketCancellable(path String, request Bytes, limit u64, timeoutSeconds u32, cancel Cancellable) Result<own Bytes, String>
```

#### `FileChild`

Returns a child identified by its basename.

```foundation
fn FileChild(file IsFile, name String) File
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

#### `FileInfoFrom`

Wraps file metadata, taking ownership of the reference when full.

SAFETY: pointer must be a live GFileInfo.

```foundation
fn FileInfoFrom(pointer *void, full bool) FileInfo
```

#### `FileNewForPath`

Constructs a #GFile for a given path.

```foundation
fn FileNewForPath(path String) File
```

#### `FileNewForUri`

Returns the file at a URI, such as file:///home/user/a.png.

```foundation
fn FileNewForUri(uri String) File
```

#### `FileParent`

Returns the containing directory, if any.

```foundation
fn FileParent(file IsFile) Option<File>
```

#### `FileParseName`

Returns a printable location even for non-local files.

```foundation
fn FileParseName(file IsFile) String
```

#### `FileTrash`

Moves a file to trash and reports failures without deleting it.

```foundation
fn FileTrash(file IsFile) Result<bool, Error>
```

#### `FileType`

Returns the registered type of File.

```foundation
fn FileType() usize
```

#### `FileUri`

Returns the URI even for a file without a local path.

```foundation
fn FileUri(file IsFile) String
```

#### `GuessContentType`

Returns the content type GIO guesses from a file name and leading bytes,
or empty when it cannot determine one.

```foundation
fn GuessContentType(filename String, data Bytes) String
```

#### `GuessMimeType`

Returns the MIME type GIO guesses from a file name, or empty when it
has none.

```foundation
fn GuessMimeType(filename String) String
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

#### `IconType`

Returns the registered type of Icon.

```foundation
fn IconType() usize
```

#### `InstalledApps`

Returns all registered applications, including hidden entries.

```foundation
fn InstalledApps() own Queue<AppInfo>
```

#### `IsDesktopApp`

Reports whether desktop entry keys are available on an application.

```foundation
fn IsDesktopApp(info IsAppInfo) bool
```

#### `IsSystemMount`

Tells whether a mount is part of the system rather than a place for
files, by its file system type, device and mount point.

```foundation
fn IsSystemMount(kind String, device String, mountPoint String) bool
```

#### `LaunchAsManager`

Launches a desktop entry. The caller must reap each child PID.

```foundation
fn LaunchAsManager(app IsAppInfo, context IsAppLaunchContext, $spawned fn(i32) void) Result<bool, Error>
```

#### `LaunchDefaultForUri`

Opens a URI with the default application for it.

```foundation
fn LaunchDefaultForUri(uri String, context IsAppLaunchContext) Result<bool, Error>
```

#### `ListModelFrom`

Wraps a native ListModel, taking its reference when full.

SAFETY: the pointer must be a live ListModel instance.

```foundation
fn ListModelFrom(pointer *void, full bool) ListModel
```

#### `ListModelFromNullable`

Wraps a borrowed native ListModel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ListModel.

```foundation
fn ListModelFromNullable(pointer *void) ListModel
```

#### `ListModelFromOptional`

Wraps a native ListModel that may be null.

SAFETY: the pointer must be null or a live ListModel.

```foundation
fn ListModelFromOptional(pointer *void, full bool) Option<ListModel>
```

#### `ListModelType`

Returns the registered type of ListModel.

```foundation
fn ListModelType() usize
```

#### `ListStoreFrom`

Wraps a native ListStore, taking its reference when full.

SAFETY: the pointer must be a live ListStore instance.

```foundation
fn ListStoreFrom(pointer *void, full bool) ListStore
```

#### `ListStoreFromNullable`

Wraps a borrowed native ListStore that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ListStore.

```foundation
fn ListStoreFromNullable(pointer *void) ListStore
```

#### `ListStoreFromOptional`

Wraps a native ListStore that may be null.

SAFETY: the pointer must be null or a live ListStore.

```foundation
fn ListStoreFromOptional(pointer *void, full bool) Option<ListStore>
```

#### `ListStoreType`

Returns the registered type of ListStore.

```foundation
fn ListStoreType() usize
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

#### `MenuModelType`

Returns the registered type of MenuModel.

```foundation
fn MenuModelType() usize
```

#### `MenuType`

Returns the registered type of Menu.

```foundation
fn MenuType() usize
```

#### `NetworkMetered`

Reports whether the current connection is metered.

```foundation
fn NetworkMetered(monitor Object) bool
```

#### `NewAppLaunchContext`

Creates a new application launch context.

```foundation
fn NewAppLaunchContext() AppLaunchContext
```

#### `NewCancellable`

Creates a new #GCancellable object.

```foundation
fn NewCancellable() Cancellable
```

#### `NewListStore`

Creates a new #GListStore with items of type @item_type.

```foundation
fn NewListStore(itemType usize) ListStore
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

#### `OtherHandlers`

Returns the visible handlers in GIO order, omitting the selected application.

```foundation
fn OtherHandlers(kind String, selected Option<AppInfo>) own Queue<AppInfo>
```

#### `QueryFileInfo`

Reads standard file attributes and the modification time, following links.

```foundation
fn QueryFileInfo(file IsFile) Option<FileInfo>
```

#### `QueryFileInfoAsync`

Requests metadata with cancellation on the caller's main context.

```foundation
fn QueryFileInfoAsync(file IsFile, attributes String, cancel IsCancellable, $done fn(Option<FileInfo>, String) void) void
```

#### `ReadFilePrefix`

Distinguishes binary data from unreadable files.

```foundation
fn ReadFilePrefix(file IsFile, limit i32, cancel IsCancellable) Option<FileText>
```

#### `ReadFileStamp`

Reads the change time and size of a file, following links.

```foundation
fn ReadFileStamp(file IsFile) Result<FileStamp, Error>
```

#### `ReadFilesystemUsage`

Reads the size and use of the file system holding a path; nothing when
it cannot be read. It blocks while the file system answers.

```foundation
fn ReadFilesystemUsage(path String) Option<FilesystemUsage>
```

#### `ReadTextPrefix`

Reads a bounded prefix, rejecting binary data and failed reads.

```foundation
fn ReadTextPrefix(file IsFile, limit i32, cancel IsCancellable) Option<FileText>
```

#### `ResetCancellable`

Resets the cancellation state when no operation is using the token.

```foundation
fn ResetCancellable(cancel Cancellable) void
```

#### `RetainSettingsSchema`

Takes one reference to a native SettingsSchema.

SAFETY: the pointer must be a live SettingsSchema instance.

```foundation
fn RetainSettingsSchema(pointer *void) *void
```

#### `RetainSettingsSchemaSource`

Takes one reference to a native SettingsSchemaSource.

SAFETY: the pointer must be a live SettingsSchemaSource instance.

```foundation
fn RetainSettingsSchemaSource(pointer *void) *void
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

#### `SettingsApply`

Writes every change held back since SettingsDelay at once.

```foundation
fn SettingsApply(settings IsSettings) void
```

#### `SettingsDelay`

Holds back writes to the settings until SettingsApply, so several keys
change together.

```foundation
fn SettingsDelay(settings IsSettings) void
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

#### `SettingsHasKey`

Tells whether the schema a settings object reads has a key.

```foundation
fn SettingsHasKey(settings IsSettings, key String) bool
```

#### `SettingsHasUserValue`

Tells whether the user has set a key, rather than it holding its
default.

```foundation
fn SettingsHasUserValue(settings IsSettings, key String) bool
```

#### `SettingsSchemaFrom`

Wraps a native SettingsSchema, taking its reference when full.

SAFETY: the pointer must be a live SettingsSchema instance.

```foundation
fn SettingsSchemaFrom(pointer *void, full bool) SettingsSchema
```

#### `SettingsSchemaFromNullable`

Wraps a borrowed native SettingsSchema that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SettingsSchema.

```foundation
fn SettingsSchemaFromNullable(pointer *void) SettingsSchema
```

#### `SettingsSchemaFromOptional`

Wraps a native SettingsSchema that may be null.

SAFETY: the pointer must be null or a live SettingsSchema.

```foundation
fn SettingsSchemaFromOptional(pointer *void, full bool) Option<SettingsSchema>
```

#### `SettingsSchemaId`

Returns the id of the schema a settings object reads.

```foundation
fn SettingsSchemaId(settings IsSettings) String
```

#### `SettingsSchemaOf`

Returns the schema a settings object reads, or None when it has none.

```foundation
fn SettingsSchemaOf(settings IsSettings) Option<SettingsSchema>
```

#### `SettingsSchemaSourceFrom`

Wraps a native SettingsSchemaSource, taking its reference when full.

SAFETY: the pointer must be a live SettingsSchemaSource instance.

```foundation
fn SettingsSchemaSourceFrom(pointer *void, full bool) SettingsSchemaSource
```

#### `SettingsSchemaSourceFromNullable`

Wraps a borrowed native SettingsSchemaSource that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SettingsSchemaSource.

```foundation
fn SettingsSchemaSourceFromNullable(pointer *void) SettingsSchemaSource
```

#### `SettingsSchemaSourceFromOptional`

Wraps a native SettingsSchemaSource that may be null.

SAFETY: the pointer must be null or a live SettingsSchemaSource.

```foundation
fn SettingsSchemaSourceFromOptional(pointer *void, full bool) Option<SettingsSchemaSource>
```

#### `SettingsSchemaSourceGetDefault`

Gets the default system schema source.

```foundation
fn SettingsSchemaSourceGetDefault() Option<SettingsSchemaSource>
```

#### `SettingsSchemaSourceType`

Returns the registered type of SettingsSchemaSource.

```foundation
fn SettingsSchemaSourceType() usize
```

#### `SettingsSchemaType`

Returns the registered type of SettingsSchema.

```foundation
fn SettingsSchemaType() usize
```

#### `SettingsSetDouble`

Writes a double key of a settings object and tells whether it was
writable.

```foundation
fn SettingsSetDouble(settings IsSettings, key String, value f64) bool
```

#### `SettingsSetStrvList`

Writes a string list key of a settings object from an owned list.

```foundation
fn SettingsSetStrvList(settings IsSettings, key String, $values own List<String>) bool
```

#### `SettingsSync`

Ensures that all pending operations are complete for the default backend.

```foundation
fn SettingsSync() void
```

#### `SettingsType`

Returns the registered type of Settings.

```foundation
fn SettingsType() usize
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

#### `SimpleActionGroupType`

Returns the registered type of SimpleActionGroup.

```foundation
fn SimpleActionGroupType() usize
```

#### `SimpleActionType`

Returns the registered type of SimpleAction.

```foundation
fn SimpleActionType() usize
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

#### `ThemedIconType`

Returns the registered type of ThemedIcon.

```foundation
fn ThemedIconType() usize
```

#### `UnixPacketSocketFrom`

Wraps a socket, taking ownership of the reference when full.

SAFETY: pointer must be a live GSocket.

```foundation
fn UnixPacketSocketFrom(pointer *void, full bool) UnixPacketSocket
```

#### `VolumeMonitorGet`

Returns the volume monitor of the process.

```foundation
fn VolumeMonitorGet() VolumeMonitor
```
