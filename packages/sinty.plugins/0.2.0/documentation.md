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

#### `FilesPluginContext`

FilesPluginContext passed to SingularityFilesPlugin extensions.

```foundation
struct FilesPluginContext
```

##### Methods

###### `AddFileAction`

Registers a SingularityFileAction with Files.
SAFETY: fileAction must be a live SingularityFileAction pointer.

```foundation
fn AddFileAction(self, fileAction *void) void
```

###### `AddFileIconProvider`

Registers a SingularityFileIconProvider with Files.
SAFETY: provider must implement SingularityFileIconProvider.

```foundation
fn AddFileIconProvider(self, provider *void) void
```

###### `Pointer`

Returns the raw SingularityFilesPluginContext GObject pointer.
SAFETY: borrowed for the lifetime of this FilesPluginContext handle.

```foundation
fn Pointer(self) *void
```

###### `RemoveFileAction`

Removes a SingularityFileAction from Files.
SAFETY: fileAction must be a live SingularityFileAction pointer.

```foundation
fn RemoveFileAction(self, fileAction *void) void
```

###### `RemoveFileIconProvider`

Removes a SingularityFileIconProvider from Files.
SAFETY: provider must implement SingularityFileIconProvider.

```foundation
fn RemoveFileIconProvider(self, provider *void) void
```

#### `PluginContext`

Handle to a SingularityPluginContext GObject passed to shell plugins.

```foundation
struct PluginContext
```

##### Methods

###### `AddClockSuffixWidget`

Adds a widget next to the panel clock button.
SAFETY: widget must be a live GtkWidget pointer.

```foundation
fn AddClockSuffixWidget(self, widget *void) void
```

###### `AddDockContextMenuProvider`

Registers a dock context menu provider.
SAFETY: provider must implement SingularityDockContextMenuProvider.

```foundation
fn AddDockContextMenuProvider(self, provider *void) void
```

###### `AddDockItemExtension`

Registers a dock item extension.
SAFETY: extension must implement SingularityDockItemExtension.

```foundation
fn AddDockItemExtension(self, extension *void) void
```

###### `AddOverviewWidget`

Registers an overview widget provider.
SAFETY: provider must implement SingularityOverviewWidgetProvider.

```foundation
fn AddOverviewWidget(self, provider *void) void
```

###### `AddPanelWidget`

Adds a widget to the top panel with a GtkAlign integer value.
SAFETY: widget must be a live GtkWidget pointer.

```foundation
fn AddPanelWidget(self, widget *void, alignment i32) void
```

###### `AddQuickTile`

Registers a quick settings tile.
SAFETY: tile must be a live GtkWidget pointer.

```foundation
fn AddQuickTile(self, tile *void) void
```

###### `AddSearchProvider`

Registers a search provider.
SAFETY: provider must implement SingularitySearchProvider.

```foundation
fn AddSearchProvider(self, provider *void) void
```

###### `AddSettingsPageAction`

Registers a settings page action.
SAFETY: button must be a live GtkWidget pointer.

```foundation
fn AddSettingsPageAction(self, button *void) void
```

###### `AddShellSurfaceProvider`

Registers a shell surface provider.
SAFETY: provider must implement SingularityShellSurfaceProvider.

```foundation
fn AddShellSurfaceProvider(self, provider *void) void
```

###### `AddSidebarWidget`

Adds a widget to the sidebar.
SAFETY: widget must be a live GtkWidget pointer.

```foundation
fn AddSidebarWidget(self, widget *void) void
```

###### `AddVpnProvider`

Registers a VPN provider.
SAFETY: provider must implement SingularityVpnProvider.

```foundation
fn AddVpnProvider(self, provider *void) void
```

###### `AddWallpaperProvider`

Registers a wallpaper provider.
SAFETY: provider must implement SingularityWallpaperProvider.

```foundation
fn AddWallpaperProvider(self, provider *void) void
```

###### `DismissNotification`

Requests the shell to dismiss a notification by id.

```foundation
fn DismissNotification(self, id u32) void
```

###### `EmitNotification`

Broadcasts a received desktop notification to listening plugins.

```foundation
fn EmitNotification(self, id u32, appName String, summary String, body String, icon String) void
```

###### `EmitNotificationClosed`

Broadcasts that a notification was closed.

```foundation
fn EmitNotificationClosed(self, id u32, reason u32) void
```

###### `Notify`

Sends a desktop notification via the default GApplication, if present.

```foundation
fn Notify(self, summary String, body String) void
```

###### `NotifyWorkspacesChanged`

Signals that the workspace list changed.

```foundation
fn NotifyWorkspacesChanged(self) void
```

###### `Pointer`

Returns the underlying GObject pointer.
SAFETY: borrowed for the lifetime of this PluginContext handle.

```foundation
fn Pointer(self) *void
```

###### `RemoveClockSuffixWidget`

Removes a widget added next to the panel clock button.
SAFETY: widget must be a live GtkWidget pointer.

```foundation
fn RemoveClockSuffixWidget(self, widget *void) void
```

###### `RemoveDockContextMenuProvider`

Unregisters a dock context menu provider.
SAFETY: provider must implement SingularityDockContextMenuProvider.

```foundation
fn RemoveDockContextMenuProvider(self, provider *void) void
```

###### `RemoveDockItemExtension`

Unregisters a dock item extension.
SAFETY: extension must implement SingularityDockItemExtension.

```foundation
fn RemoveDockItemExtension(self, extension *void) void
```

###### `RemoveOverviewWidget`

Unregisters an overview widget provider.
SAFETY: provider must implement SingularityOverviewWidgetProvider.

```foundation
fn RemoveOverviewWidget(self, provider *void) void
```

###### `RemovePanelWidget`

Removes a widget from the top panel.
SAFETY: widget must be a live GtkWidget pointer.

```foundation
fn RemovePanelWidget(self, widget *void) void
```

###### `RemoveQuickTile`

Unregisters a quick settings tile.
SAFETY: tile must be a live GtkWidget pointer.

```foundation
fn RemoveQuickTile(self, tile *void) void
```

###### `RemoveSearchProvider`

Unregisters a search provider.
SAFETY: provider must implement SingularitySearchProvider.

```foundation
fn RemoveSearchProvider(self, provider *void) void
```

###### `RemoveSettingsPageAction`

Unregisters a settings page action.
SAFETY: button must be a live GtkWidget pointer.

```foundation
fn RemoveSettingsPageAction(self, button *void) void
```

###### `RemoveShellSurfaceProvider`

Unregisters a shell surface provider.
SAFETY: provider must implement SingularityShellSurfaceProvider.

```foundation
fn RemoveShellSurfaceProvider(self, provider *void) void
```

###### `RemoveSidebarWidget`

Removes a widget from the sidebar.
SAFETY: widget must be a live GtkWidget pointer.

```foundation
fn RemoveSidebarWidget(self, widget *void) void
```

###### `RemoveVpnProvider`

Unregisters a VPN provider.
SAFETY: provider must implement SingularityVpnProvider.

```foundation
fn RemoveVpnProvider(self, provider *void) void
```

###### `RemoveWallpaperProvider`

Unregisters a wallpaper provider.
SAFETY: provider must implement SingularityWallpaperProvider.

```foundation
fn RemoveWallpaperProvider(self, provider *void) void
```

###### `SwitchWorkspace`

Requests switching to the workspace at zero-based index.

```foundation
fn SwitchWorkspace(self, index i32) void
```

###### `UpdateWorkspaces`

Stores a fresh workspace snapshot on the context and notifies listeners.

```foundation
fn UpdateWorkspaces(self, list Vec<WorkspaceDescriptor>) void
```

###### `Workspaces`

Returns a copy of the current workspace snapshot stored on the context.

```foundation
fn Workspaces(self) Vec<WorkspaceDescriptor>
```

#### `PluginHost`

Loads and drives SingularityPlugin extensions from a libpeas-2 engine.

```foundation
struct PluginHost
```

##### Methods

###### `Activate`

Creates and activates the SingularityPlugin extension of moduleName.
Returns an owned GObject wrapper on success.

```foundation
fn Activate(self, moduleName String) Option<Object>
```

###### `AddSearchPath`

Adds a plugin search directory to the underlying libpeas engine.

```foundation
fn AddSearchPath(self, moduleDir String, dataDir String) void
```

###### `ContextPointer`

Returns the underlying PluginContext passed to activated plugins.
SAFETY: borrowed for the lifetime of this PluginHost handle.

```foundation
fn ContextPointer(self) *void
```

###### `Load`

Loads a plugin module by name, returning false if missing or invalid.

```foundation
fn Load(self, moduleName String) bool
```

###### `Rescan`

Rescans every configured plugin directory.

```foundation
fn Rescan(self) void
```

###### `Unload`

Unloads a previously loaded plugin module.

```foundation
fn Unload(self, moduleName String) bool
```

#### `WidgetSize`

Grid footprint of an overview widget, in app-icon cells.

```foundation
struct WidgetSize
```

Fields:

- `W i32`

  Number of horizontal grid cells.
- `H i32`

  Number of vertical grid cells.

#### `WorkspaceDescriptor`

Snapshot of one workspace exposed to plugins via PluginContext.

```foundation
struct WorkspaceDescriptor
```

Implements: `Cloner<WorkspaceDescriptor>`.

Fields:

- `Name String`

  The workspace display name.
- `Active bool`

  Tells whether this workspace is currently active.
- `Index i32`

  Zero-based index of the workspace.

##### Methods

###### `Clone`

Returns a copy.

```foundation
fn Clone(self) WorkspaceDescriptor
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

#### `VpnState`

Link state of a VPN connection exposed by a plugin.

```foundation
enum VpnState
```

Variants:

- `Disconnected`

  The connection is down.
- `Connecting`

  The connection is being established.
- `Connected`

  The connection is up.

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

#### `BindPluginTranslations`

Binds the gettext domain of a plugin so its strings translate in the host.

```foundation
fn BindPluginTranslations(info PluginInfo) String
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

#### `DockContextMenuPopulate`

Calls SingularityDockContextMenuProvider.populate_context_menu.

SAFETY: instance must implement SingularityDockContextMenuProvider.

```foundation
fn DockContextMenuPopulate(instance *void, menu *void, request *void) bool
```

#### `DockContextMenuProviderType`

Returns the GType of SingularityDockContextMenuProvider.
Slot 0: populate_context_menu(self, menu, request).

```foundation
fn DockContextMenuProviderType() usize
```

#### `DockItemEmitChanged`

Emits the changed(app_id) signal on a SingularityDockItemExtension.

SAFETY: instance must implement SingularityDockItemExtension.

```foundation
fn DockItemEmitChanged(instance *void, appId String) void
```

#### `DockItemExtensionType`

Returns the GType of SingularityDockItemExtension.
Slots: 0 matches, 1 get_icon_override, 2 create_suffix_widget,
3 create_icon_overlay.

```foundation
fn DockItemExtensionType() usize
```

#### `DockItemIconOverlay`

Calls SingularityDockItemExtension.create_icon_overlay.

SAFETY: instance must implement SingularityDockItemExtension.

```foundation
fn DockItemIconOverlay(instance *void, appId String) *void
```

#### `DockItemIconOverride`

Calls SingularityDockItemExtension.get_icon_override.

SAFETY: instance must implement SingularityDockItemExtension.

```foundation
fn DockItemIconOverride(instance *void, appId String) *void
```

#### `DockItemMatches`

Calls SingularityDockItemExtension.matches.

SAFETY: instance must implement SingularityDockItemExtension.

```foundation
fn DockItemMatches(instance *void, appId String) bool
```

#### `DockItemSuffixWidget`

Calls SingularityDockItemExtension.create_suffix_widget.

SAFETY: instance must implement SingularityDockItemExtension.

```foundation
fn DockItemSuffixWidget(instance *void, appId String) *void
```

#### `DomainForApp`

Returns the gettext domain an app uses from its app ID and Exec program.

```foundation
fn DomainForApp(appId String, executable String) String
```

#### `DupCText`

Allocates a GLib-owned NUL-terminated copy of value (freed with g_free).
SAFETY: caller owns the returned buffer and must release it with FreeMemory.

```foundation
fn DupCText(value String) *u8
```

#### `EmitActionResult`

Emits a (bool, string) signal (such as VpnProvider.action-result).
SAFETY: instance must be null or a live GObject pointer.

```foundation
fn EmitActionResult(instance *void, success bool, message String) void
```

#### `EmitSignal`

Emits a zero-argument signal (such as "changed") on a GObject instance.
SAFETY: instance must be null or a live GObject pointer.

```foundation
fn EmitSignal(instance *void, name String) void
```

#### `EmitStringSignal`

Emits a single-string signal (such as DockItemExtension.changed(app_id)).
SAFETY: instance must be null or a live GObject pointer.

```foundation
fn EmitStringSignal(instance *void, name String, value String) void
```

#### `FileIconProviderType`

Returns the GType of SingularityFileIconProvider (3 slots).

```foundation
fn FileIconProviderType() usize
```

#### `FilesPluginActivate`

Calls SingularityFilesPlugin.activate on a live plugin instance.

SAFETY: instance must implement SingularityFilesPlugin and context must
be a live SingularityFilesPluginContext.

```foundation
fn FilesPluginActivate(instance *void, context *void) void
```

#### `FilesPluginContextFrom`

Wraps an existing SingularityFilesPluginContext GObject pointer.

SAFETY: pointer must be a live SingularityFilesPluginContext instance.

```foundation
fn FilesPluginContextFrom(pointer *void, full bool) FilesPluginContext
```

#### `FilesPluginContextType`

Returns the GType of SingularityFilesPluginContext.

```foundation
fn FilesPluginContextType() usize
```

#### `FilesPluginDeactivate`

Calls SingularityFilesPlugin.deactivate on a live plugin instance.

SAFETY: instance must implement SingularityFilesPlugin.

```foundation
fn FilesPluginDeactivate(instance *void) void
```

#### `FilesPluginType`

Returns the GType of SingularityFilesPlugin.
Slots: 0 activate(self, context), 1 deactivate(self).

```foundation
fn FilesPluginType() usize
```

#### `FindLocaleDir`

Returns the first directory holding a .mo catalog for domain and languages.

```foundation
fn FindLocaleDir(domain String, dirs List, languages List) String
```

#### `FreeMemory`

Frees a GLib-allocated buffer (g_free).
SAFETY: memory must be null or allocated by GLib.

```foundation
fn FreeMemory(memory *void) void
```

#### `GListAppend`

Appends item to a GLib GList and returns the new list head.
SAFETY: list must be null or a valid GList head pointer.

```foundation
fn GListAppend(list *void, item *void) *void
```

#### `IsAppPlugin`

Tells whether info describes an app-hosted plugin rather than a shell one.

```foundation
fn IsAppPlugin(info PluginInfo) bool
```

#### `IsAppShipped`

Tells whether info was shipped by an app and is enabled by default.

```foundation
fn IsAppShipped(info PluginInfo) bool
```

#### `IsHostedBy`

Tells whether info targets appId as one of its hosts.

```foundation
fn IsHostedBy(info PluginInfo, appId String) bool
```

#### `IsPluginEnabled`

Tells whether a plugin should be loaded under settings.

```foundation
fn IsPluginEnabled(settings Settings, info PluginInfo) bool
```

#### `NewFilesPluginContext`

Creates a new SingularityFilesPluginContext GObject instance.

```foundation
fn NewFilesPluginContext() FilesPluginContext
```

#### `NewInterfaceObject`

Creates a GObject implementing a single interface via a static GType.
SAFETY: ifaceInit must be a valid extern c interface_init function address.

```foundation
fn NewInterfaceObject(typeName String, ifaceType usize, ifaceInit usize) *void
```

#### `NewObject`

Instantiates a GObject subtype with no construct properties.
SAFETY: kind must be a registered instantiable GObject GType.

```foundation
fn NewObject(kind usize) *void
```

#### `NewPluginContext`

Allocates a fresh SingularityPluginContext GObject.

```foundation
fn NewPluginContext() PluginContext
```

#### `NewPluginHost`

Creates a libpeas-2 plugin host with a fresh SingularityPluginContext.

```foundation
fn NewPluginHost() PluginHost
```

#### `NewSearchResult`

Allocates a SingularitySearchResult GObject with title, description,
icon name and score stored on the GObject instance.
SAFETY: caller owns the returned GObject reference.

```foundation
fn NewSearchResult(title String, description String, iconName String, scorePermille i32) *void
```

#### `ObjectType`

Returns the GType of GObject.

```foundation
fn ObjectType() usize
```

#### `OverviewWidgetProviderType`

Returns the GType of SingularityOverviewWidgetProvider (8 slots).

```foundation
fn OverviewWidgetProviderType() usize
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

#### `PluginActivate`

Calls SingularityPlugin.activate on a live plugin instance.

SAFETY: instance must implement SingularityPlugin and context must be a
live SingularityPluginContext.

```foundation
fn PluginActivate(instance *void, context *void) void
```

#### `PluginAppKey`

Key of a .plugin file naming the app that ships the plugin.

```foundation
fn PluginAppKey() String
```

#### `PluginContextFrom`

Wraps an existing SingularityPluginContext GObject pointer.

SAFETY: pointer must be a live SingularityPluginContext instance.

```foundation
fn PluginContextFrom(pointer *void, full bool) PluginContext
```

#### `PluginContextType`

Returns the GType of SingularityPluginContext, registering it if needed.

```foundation
fn PluginContextType() usize
```

#### `PluginDeactivate`

Calls SingularityPlugin.deactivate on a live plugin instance.

SAFETY: instance must implement SingularityPlugin.

```foundation
fn PluginDeactivate(instance *void) void
```

#### `PluginGettextDomain`

Returns the gettext domain of a plugin, or empty when it declares none.

```foundation
fn PluginGettextDomain(info PluginInfo) String
```

#### `PluginGettextDomainKey`

Key of a .plugin file naming the gettext domain of its strings.

```foundation
fn PluginGettextDomainKey() String
```

#### `PluginHostKey`

Key of a .plugin file listing app IDs that host the plugin.

```foundation
fn PluginHostKey() String
```

#### `PluginHostsOf`

Returns the app host IDs declared in a .plugin file.

```foundation
fn PluginHostsOf(info PluginInfo) List
```

#### `PluginSettingsWidget`

Calls SingularityPlugin.get_settings_widget on a live plugin instance.

SAFETY: instance must implement SingularityPlugin.

```foundation
fn PluginSettingsWidget(instance *void) *void
```

#### `PluginType`

Returns the GType of SingularityPlugin, registering it if needed.
Slot 0: activate(self, context), 1: deactivate(self),
2: get_settings_widget(self).

```foundation
fn PluginType() usize
```

#### `RegisterDynamicType`

Registers a dynamic GObject subtype inside a GTypeModule.
SAFETY: module must be a live GTypeModule pointer.

```foundation
fn RegisterDynamicType(module *void, typeName String) usize
```

#### `RegisterInterfaceExtension`

Registers a dynamic GObject implementing ifaceType on a PeasObjectModule.
SAFETY: module must be a live PeasObjectModule; ifaceInit a valid callback.

```foundation
fn RegisterInterfaceExtension(module *void, typeName String, ifaceType usize, ifaceInit usize) usize
```

#### `RegisterPluginExtension`

Registers a dynamic SingularityPlugin extension on a PeasObjectModule.
SAFETY: module must be a live PeasObjectModule; ifaceInit a valid callback.

```foundation
fn RegisterPluginExtension(module *void, typeName String, ifaceInit usize) usize
```

#### `RegisterPluginExtensionFull`

Registers a dynamic GObject plugin class inside a libpeas GTypeModule and
binds it to the SingularityPlugin extension interface.

SAFETY: module must be a live PeasObjectModule; classInit, instanceInit and
ifaceInit must be 0 or addresses of extern c functions valid while loaded.

```foundation
fn RegisterPluginExtensionFull(module *void, typeName String, extraInstanceBytes u16, classInit usize, instanceInit usize, ifaceInit usize) usize
```

#### `RegisterStaticType`

Registers a static GObject subtype or returns an already-registered one.

```foundation
fn RegisterStaticType(typeName String) usize
```

#### `SearchProviderType`

Returns the GType of SingularitySearchProvider (4 slots).

```foundation
fn SearchProviderType() usize
```

#### `SearchResultActivate`

Emits the activated signal on a SingularitySearchResult.
SAFETY: instance must be null or a live SingularitySearchResult GObject.

```foundation
fn SearchResultActivate(instance *void) void
```

#### `SearchResultDescription`

Reads the description of a SingularitySearchResult.
SAFETY: instance must be null or a live SingularitySearchResult GObject.

```foundation
fn SearchResultDescription(instance *void) String
```

#### `SearchResultScorePermille`

Reads the score (in thousandths, e.g. 700 = 0.7) of a SearchResult.
SAFETY: instance must be null or a live SingularitySearchResult GObject.

```foundation
fn SearchResultScorePermille(instance *void) i32
```

#### `SearchResultTitle`

Reads the title of a SingularitySearchResult.
SAFETY: instance must be null or a live SingularitySearchResult GObject.

```foundation
fn SearchResultTitle(instance *void) String
```

#### `SearchResultType`

Returns the GType of SingularitySearchResult.

```foundation
fn SearchResultType() usize
```

#### `SetPluginEnabled`

Records whether a plugin is enabled under settings.

```foundation
fn SetPluginEnabled(settings Settings, info PluginInfo, enabled bool) void
```

#### `ShellSurfaceProviderType`

Returns the GType of SingularityShellSurfaceProvider (8 slots).

```foundation
fn ShellSurfaceProviderType() usize
```

#### `TaskCompleteBool`

Completes a GIO GAsyncReadyCallback immediately with a boolean result.
SAFETY: source, cancellable, callback and userData must follow GIO ABI.

```foundation
fn TaskCompleteBool(source *void, cancellable *void, callback *void, userData *void, result bool) void
```

#### `TaskCompletePointer`

Completes a GIO GAsyncReadyCallback immediately with a pointer result.
SAFETY: source, cancellable, callback and userData must follow GIO ABI.

```foundation
fn TaskCompletePointer(source *void, cancellable *void, callback *void, userData *void, result *void) void
```

#### `TaskPropagateBool`

Propagates a boolean result from a GTask in a *_finish method.
SAFETY: res must be a completed GTask; error may be null or a GError**.

```foundation
fn TaskPropagateBool(res *void, error **void) bool
```

#### `TaskPropagatePointer`

Propagates a pointer result from a GTask in a *_finish method.
SAFETY: res must be a completed GTask; error may be null or a GError**.

```foundation
fn TaskPropagatePointer(res *void, error **void) *void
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

#### `VpnConnectionType`

Returns the GType of SingularityVpnConnection (11 slots).

```foundation
fn VpnConnectionType() usize
```

#### `VpnProviderType`

Returns the GType of SingularityVpnProvider (3 slots).

```foundation
fn VpnProviderType() usize
```

#### `WallpaperProviderType`

Returns the GType of SingularityWallpaperProvider (10 slots).

```foundation
fn WallpaperProviderType() usize
```
