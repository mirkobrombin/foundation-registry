# Foundation API Reference

## Package `sinty.remote`

### Types

#### `GuestApp`

The fields shared by the install prompt and the list of guest apps.

```foundation
struct GuestApp
```

Fields:

- `Package String`

  The package used to start the app.
- `Label String`

  The app name, or its package when the name is blank.
- `Icon own Bytes`

  The raw icon, which may be empty.

#### `GuestAppList`

The launchers of a guest, replaced as a whole when they change.

```foundation
struct GuestAppList
```

Fields:

- `Apps Vec<GuestApp>`

#### `GuestLink`

/ A guest connection shared by all of its heads. It lasts until the guest disconnects.

```foundation
struct GuestLink
```

##### Methods

###### `AllowMicrophone`

/ Changes the microphone grant for an active recording.

```foundation
fn AllowMicrophone(self, allowed bool) void
```

###### `Install`

/ Passes an open APK to the guest. The caller retains its descriptor.

```foundation
fn Install(self, fd i32) Result<void, String>
```

###### `Launch`

/ Starts an app by package name, drawn for the scale of the monitor.

```foundation
fn Launch(self, name String) void
```

###### `OnApps`

/ Receives a replacement launcher list.

```foundation
fn OnApps(self, $changed fn(GuestAppList) void) void
```

###### `OnClosed`

/ Reports disconnection. An empty reason denotes an orderly stop.

```foundation
fn OnClosed(self, $closed fn(String) void) void
```

###### `OnHead`

/ Receives newly opened heads on the main context.

```foundation
fn OnHead(self, $opened fn(GuestSession) void) void
```

###### `OnInstalled`

/ Receives an installation result.

```foundation
fn OnInstalled(self, $done fn(InstallResult) void) void
```

###### `OnMicrophone`

/ Reports whether the guest wants the microphone.

```foundation
fn OnMicrophone(self, $changed fn(bool) void) void
```

###### `OnReady`

/ Reports the first app list.

```foundation
fn OnReady(self, $ready fn() void) void
```

###### `Path`

/ Returns the local socket name.

```foundation
fn Path(self) String
```

###### `PowerOff`

/ Requests an orderly shutdown.

```foundation
fn PowerOff(self) void
```

###### `Ready`

/ Reports whether the guest has advertised its apps.

```foundation
fn Ready(self) bool
```

###### `Rest`

/ Puts the guest to rest, when it gives its memory back and takes no time of the processors, or wakes it.

```foundation
fn Rest(self, resting bool) void
```

###### `Start`

/ Connects and receives guest messages until Stop or disconnection.

```foundation
fn Start(self) Result<void, String>
```

###### `Stop`

/ Ends sessions and closes all received descriptors.

```foundation
fn Stop(self) void
```

###### `Theme`

/ Sends the RGB accent and current appearance.

```foundation
fn Theme(self, rgb u32, dark bool) void
```

#### `GuestMachine`

/ A running Android machine, including its private disk and serial log.

```foundation
struct GuestMachine
```

##### Methods

###### `OnStopped`

/ Receives the exit code of the process, negative when a signal ended it.

```foundation
fn OnStopped(self, $stopped fn(i32) void) void
```

###### `Running`

/ Returns whether the machine process is still alive.

```foundation
fn Running(self) bool
```

###### `ShutDown`

/ Asks Android to stop before terminating this same process.

```foundation
fn ShutDown(self, link GuestLink, grace u32) void
```

###### `Stop`

/ Stops the process immediately.

```foundation
fn Stop(self) void
```

###### `WaitForHeads`

/ Waits for the socket and reports an error if it never appears.

```foundation
fn WaitForHeads(self, $done fn(String) void) void
```

#### `GuestSession`

/ The state of one screen of the guest. It lasts until the guest closes the screen.

```foundation
struct GuestSession
```

##### Methods

###### `AppId`

/ Returns the desktop identity for the Wayland toplevel.

```foundation
fn AppId(self) String
```

###### `Height`

/ Returns the guest height in pixels.

```foundation
fn Height(self) i32
```

###### `OnClosed`

/ Receives the end of the session.

```foundation
fn OnClosed(self, $closed fn() void) void
```

###### `OnColor`

/ Receives the RGB colour of the top edge, or an empty string.

```foundation
fn OnColor(self, $changed fn(String) void) void
```

###### `OnTitle`

/ Receives changes to the title and desktop identity.

```foundation
fn OnTitle(self, $changed fn() void) void
```

###### `RequestClose`

/ Requests closure, leaving the window open until the guest agrees.

```foundation
fn RequestClose(self) void
```

###### `RequestSize`

/ Changes the guest screen to a size in device pixels, `scale` of them to a logical pixel. Returns whether the
/ guest was asked for it.

```foundation
fn RequestSize(self, width i32, height i32, scale f64) bool
```

###### `TapKey`

/ Presses and releases a hardware key, given by its code in the kernel.

```foundation
fn TapKey(self, code u64) void
```

###### `Title`

/ Returns the title sent by the guest.

```foundation
fn Title(self) String
```

###### `Width`

/ Returns the guest width in pixels.

```foundation
fn Width(self) i32
```

###### `WindowHeight`

/ Returns the height a window opens at, in logical pixels.

```foundation
fn WindowHeight(self) i32
```

###### `WindowWidth`

/ Returns the width a window opens at, in logical pixels.

```foundation
fn WindowWidth(self) i32
```

#### `InstallResult`

/ How an installation ended, with the reason of a refusal.

```foundation
struct InstallResult
```

Fields:

- `Done bool`
- `Reason String`

#### `PackageDetails`

What sinty-apk reports before installing an app.

```foundation
struct PackageDetails
```

Fields:

- `App GuestApp`

  Identifies the app and carries its icon.
- `Version String`

  The version name from the manifest.
- `Permissions List`

  The requested permissions in manifest order.

### Enums

#### `PackageAnswer`

/ What the description tool says of a file.

```foundation
enum PackageAnswer
```

Variants:

- `Details(PackageDetails)`
- `Refused(String)`

### Functions

#### `AndroidArguments`

/ Resolves image paths relative to the description, even when it is a symlink.

```foundation
fn AndroidArguments(descriptionPath String) Result<List, String>
```

#### `AndroidMachine`

/ Looks for android.machine in user data before system locations.

```foundation
fn AndroidMachine() Option<String>
```

#### `GuestApps`

Skips invalid guest apps and stops at the first truncated record.

```foundation
fn GuestApps(data Bytes, count u64) Vec<GuestApp>
```

#### `HeadsPath`

/ Returns the socket serving Android heads for the current user.

```foundation
fn HeadsPath() String
```

#### `NewGuestLink`

/ Creates a connection without starting it.

```foundation
fn NewGuestLink(path String) GuestLink
```

#### `NewRemoteDisplay`

/ Displays a guest screen over the whole widget and forwards local input. The pictures are surfaces of their own on
/ top of the window, so nothing else in the window can be shown over the widget.

```foundation
fn NewRemoteDisplay(session GuestSession) WidgetRef
```

#### `ParsePackage`

Reads four NUL-terminated fields and the icon from sinty-apk describe.

```foundation
fn ParsePackage(output Bytes) Result<PackageDetails, String>
```

#### `ReadPackage`

/ Reads an install prompt and icon from the APK description tool.

```foundation
fn ReadPackage(path String, $done fn(PackageAnswer) void) void
```

#### `StartAndroid`

/ Launches the machine and starts draining the combined serial output. The machine ends with the program.

```foundation
fn StartAndroid(path String) Result<GuestMachine, String>
```

#### `ValidPackage`

Checks a guest package before using it as a launcher name or argument.

```foundation
fn ValidPackage(name String) bool
```
