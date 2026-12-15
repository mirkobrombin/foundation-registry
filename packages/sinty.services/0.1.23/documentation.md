# Foundation API Reference

## Package `sinty.services`

### Types

#### `AccountUser`

Describes a user of the accounts service.

```foundation
struct AccountUser
```

Fields:

- `Path String`

  Holds the object path of the user.
- `UserName String`

  Holds the login name.
- `RealName String`

  Holds the full name.
- `AccountType i32`

  Holds 0 for a standard user and 1 for an administrator.
- `AutomaticLogin bool`

  Tells whether the user logs in without a password.
- `HomeDirectory String`

  Holds the home directory.
- `Shell String`

  Holds the login shell.
- `IconFile String`

  Holds the picture file.
- `Locked bool`

  Tells whether the account is locked.
- `Uid u64`

  Holds the user id.

#### `Ago`

Tells how long ago something was used, as a unit and an amount.

```foundation
struct Ago
```

Fields:

- `Unit AgoUnit`

  Holds the unit.
- `Amount i64`

  Holds the amount of units.

#### `AppAudio`

Remembers per-app volume, limit and output, lowers other sounds while
someone talks, and keeps a history of the sounds played.

```foundation
struct AppAudio
```

##### Methods

###### `ClearHistory`

Forgets the sounds played.

```foundation
fn ClearHistory(self) void
```

###### `DuckForVoice`

Tells whether other sounds are lowered during calls and voice.

```foundation
fn DuckForVoice(self) bool
```

###### `Ducking`

Tells whether other sounds are lowered right now.

```foundation
fn Ducking(self) bool
```

###### `Export`

Writes what is remembered for an app as JSON, or nothing.

```foundation
fn Export(self, appId String) Option<String>
```

###### `FollowCalls`

Lowers other sounds while a call is active.

```foundation
fn FollowCalls(self, voiceActive bool) void
```

###### `History`

Returns the sounds played, newest first.

```foundation
fn History(self) Vec<AppAudioEvent>
```

###### `Import`

Reads what is remembered for an app from JSON.

```foundation
fn Import(self, appId String, source String) bool
```

###### `MaxOf`

Returns the highest volume a stream may play at.

```foundation
fn MaxOf(self, index u32) f64
```

###### `OnChanged`

Adds a handler run when a policy or the ducking changes.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `OnHistoryChanged`

Adds a handler run when the history changes.

```foundation
fn OnHistoryChanged(self, $handler fn() void) void
```

###### `OutputOf`

Returns the output a stream plays on.

```foundation
fn OutputOf(self, index u32) String
```

###### `Policy`

Returns what is remembered for an app.

```foundation
fn Policy(self, key String) AppAudioPolicy
```

###### `SetDuckForVoice`

Lowers other sounds during calls and voice, or stops doing so.

```foundation
fn SetDuckForVoice(self, value bool) void
```

###### `SetMax`

Sets the highest volume an app may play at.

```foundation
fn SetMax(self, key String, max f64) void
```

###### `SetOutput`

Moves a stream to an output and remembers it for its app.

```foundation
fn SetOutput(self, index u32, sinkName String) void
```

###### `SetVolume`

Sets the volume of a stream and remembers it for its app.

```foundation
fn SetVolume(self, index u32, value f64) void
```

#### `AppAudioEvent`

A sound an app played: who and when, and for how long.

```foundation
struct AppAudioEvent
```

Implements: `Cloner<AppAudioEvent>`.

Fields:

- `Key String`

  The stream key of the app.
- `Name String`

  The name of the app.
- `IconName String`

  The icon of the app.
- `Started i64`

  When it started, in seconds since 1970.
- `Seconds i64`

  How long it played, in seconds.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AppAudioEvent
```

#### `AppAudioPolicy`

What the mixer remembers for one app.

```foundation
struct AppAudioPolicy
```

Implements: `Cloner<AppAudioPolicy>`.

Fields:

- `Key String`

  The stream key of the app.
- `Volume f64`

  The volume chosen, or -1 when none was.
- `Max f64`

  The highest volume the app may play at.
- `Output String`

  The output the app plays on, or empty for the default one.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AppAudioPolicy
```

###### `Empty`

Tells whether nothing was chosen for the app.

```foundation
fn Empty(self) bool
```

#### `AudioDevice`

Describes an output or input device.

```foundation
struct AudioDevice
```

Implements: `Cloner<AudioDevice>`.

Fields:

- `Index u32`

  Holds the PulseAudio index.
- `Name String`

  Holds the PulseAudio name.
- `Description String`

  Holds the description the driver gives.
- `FriendlyName String`

  Holds a short name for people.
- `IsDefault bool`

  Tells whether it is the default device.
- `IconName String`

  Names the icon of the device.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AudioDevice
```

#### `AudioManager`

Follows the volume, mute and devices of the PulseAudio or PipeWire
server, the streams apps play, and mono output.

```foundation
struct AudioManager
```

##### Methods

###### `ConnectDevicesChanged`

Calls handler whenever devices come or go; returns an id for DisconnectDevicesChanged.

```foundation
fn ConnectDevicesChanged(self, $handler fn() void) i32
```

###### `ConnectMaxVolumeChanged`

Calls handler whenever the highest volume changes; returns an id for
DisconnectMaxVolumeChanged.

```foundation
fn ConnectMaxVolumeChanged(self, $handler fn() void) i32
```

###### `ConnectStateChanged`

Calls handler whenever the volume, mute or device state changes; returns an id for DisconnectStateChanged.

```foundation
fn ConnectStateChanged(self, $handler fn() void) i32
```

###### `DefaultSinkDescription`

Returns the description of the default output.

```foundation
fn DefaultSinkDescription(self) String
```

###### `DefaultSinkFriendly`

Returns a short name of the default output.

```foundation
fn DefaultSinkFriendly(self) String
```

###### `DefaultSinkIcon`

Names the icon of the default output.

```foundation
fn DefaultSinkIcon(self) String
```

###### `DefaultSinkIndex`

Returns the index of the default output.

```foundation
fn DefaultSinkIndex(self) u32
```

###### `DefaultSourceIndex`

Returns the index of the default input.

```foundation
fn DefaultSourceIndex(self) u32
```

###### `DisconnectDevicesChanged`

Removes a handler added with ConnectDevicesChanged.

```foundation
fn DisconnectDevicesChanged(self, id i32) void
```

###### `DisconnectMaxVolumeChanged`

Removes a handler added with ConnectMaxVolumeChanged.

```foundation
fn DisconnectMaxVolumeChanged(self, id i32) void
```

###### `DisconnectStateChanged`

Removes a handler added with ConnectStateChanged.

```foundation
fn DisconnectStateChanged(self, id i32) void
```

###### `FindStreams`

Finds the streams of a process and its children, or of apps whose
name contains a hint.

```foundation
fn FindStreams(self, pid i32, hints List) StreamsFound
```

###### `Headphones`

Tells whether the default output plays into headphones.

```foundation
fn Headphones(self) bool
```

###### `HearingRisk`

Tells whether headphones play louder than SafeHeadphoneVolume.

```foundation
fn HearingRisk(self) bool
```

###### `IconName`

Names the icon for the output volume.

```foundation
fn IconName(self) String
```

###### `InputMuted`

Tells whether the input is muted.

```foundation
fn InputMuted(self) bool
```

###### `InputVolume`

Returns the input volume in percent.

```foundation
fn InputVolume(self) f64
```

###### `IsMuted`

Tells whether the output is muted.

```foundation
fn IsMuted(self) bool
```

###### `MaxVolume`

Returns the highest output volume: 100, or 150 when
overamplification is allowed.

```foundation
fn MaxVolume(self) f64
```

###### `Mono`

Tells whether all audio plays as mono.

```foundation
fn Mono(self) bool
```

###### `MoveApp`

Moves an app stream to another output.

```foundation
fn MoveApp(self, index u32, sinkName String) void
```

###### `OnDevicesChanged`

Calls a handler whenever devices come or go.

```foundation
fn OnDevicesChanged(self, $handler fn() void) void
```

###### `OnExternalVolumeChanged`

Calls a handler when another program changes the output volume.

```foundation
fn OnExternalVolumeChanged(self, $handler fn() void) void
```

###### `OnMixerChanged`

Calls a handler whenever the streams of apps change.

```foundation
fn OnMixerChanged(self, $handler fn() void) void
```

###### `OnStateChanged`

Calls a handler whenever volume, mute or the default devices change.

```foundation
fn OnStateChanged(self, $handler fn() void) void
```

###### `Pointer`

Returns the event source for disconnectable device subscriptions.

SAFETY: the source is borrowed for the lifetime of the manager.

```foundation
fn Pointer(self) *void
```

###### `Refresh`

Reads every device and stream again.

```foundation
fn Refresh(self) void
```

###### `SetAppMute`

Mutes or unmutes an app stream.

```foundation
fn SetAppMute(self, index u32, muted bool) void
```

###### `SetDefaultSink`

Makes an output the default.

```foundation
fn SetDefaultSink(self, name String) void
```

###### `SetDefaultSource`

Makes an input the default.

```foundation
fn SetDefaultSource(self, name String) void
```

###### `SetMono`

Plays all audio as mono on every output: a one channel remap sink
in front of the chosen output becomes the default, and switching
output moves it along.

```foundation
fn SetMono(self, enabled bool) void
```

###### `SetSinkRedirect`

Sets which output really plays when the server names another, such
as a virtual one; the redirect gets the name and returns the real
one or an empty text.

```foundation
fn SetSinkRedirect(self, $redirect fn(String) String) void
```

###### `SetStreamsMuted`

Mutes or unmutes the streams FindStreams would find.

```foundation
fn SetStreamsMuted(self, pid i32, hints List, muted bool) void
```

###### `SinkInputs`

Lists the streams apps play.

```foundation
fn SinkInputs(self) Vec<SinkInput>
```

###### `SinkName`

Returns the name of an output, or an empty text.

```foundation
fn SinkName(self, index u32) String
```

###### `Sinks`

Lists the outputs.

```foundation
fn Sinks(self) Vec<AudioDevice>
```

###### `Sources`

Lists the inputs that are not monitors of outputs.

```foundation
fn Sources(self) Vec<AudioDevice>
```

###### `StreamKey`

Returns the app key of a stream.

```foundation
fn StreamKey(self, index u32) String
```

###### `StreamRole`

Returns the media role of a stream.

```foundation
fn StreamRole(self, index u32) String
```

###### `StreamSink`

Returns the output a stream plays on.

```foundation
fn StreamSink(self, index u32) u32
```

###### `ToggleInputMute`

Mutes or unmutes the input.

```foundation
fn ToggleInputMute(self) void
```

###### `ToggleMute`

Mutes or unmutes the output.

```foundation
fn ToggleMute(self) void
```

###### `UpdateAppVolume`

Sets the volume of one app stream in percent.

```foundation
fn UpdateAppVolume(self, index u32, value f64) void
```

###### `UpdateInputVolume`

Sets the input volume in percent.

```foundation
fn UpdateInputVolume(self, value f64) void
```

###### `UpdateVolume`

Sets the output volume in percent; raising it unmutes.

```foundation
fn UpdateVolume(self, value f64) void
```

###### `Volume`

Returns the output volume in percent.

```foundation
fn Volume(self) f64
```

#### `BackgroundApp`

Describes an app running in the background.

```foundation
struct BackgroundApp
```

Fields:

- `AppId String`

  Holds the app id.
- `Instance String`

  Holds the sandbox instance id.
- `Message String`

  Holds what the app says it does.

#### `BatteryManager`

Keeps the system batteries and their charge limit, shared by the process.

```foundation
struct BatteryManager
```

Fields:

- `State *void`

  Holds the state object.

##### Methods

###### `Battery`

Returns the battery at index, in name order.

```foundation
fn Battery(self, index i32) BatteryHealth
```

###### `BatteryCount`

Returns how many batteries were found.

```foundation
fn BatteryCount(self) i32
```

###### `ChargeLimitActive`

Tells whether a battery stops charging at the limit.

```foundation
fn ChargeLimitActive(self) bool
```

###### `ChargeLimitAvailable`

Tells whether a battery takes a charge limit the backend can set.

```foundation
fn ChargeLimitAvailable(self) bool
```

###### `ChargeLimitBackend`

Names the charge limit backend, or "" when charge limits are turned off.

```foundation
fn ChargeLimitBackend(self) String
```

###### `ConnectChanged`

Calls handler after the batteries are read again.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `DisconnectChanged`

Disconnects a handler ConnectChanged returned.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `History`

Reads the charge history of a battery, oldest first.

```foundation
fn History(self, batteryName String, seconds u32, points u32, $done fn(Vec<HistoryPoint>) void) void
```

###### `Primary`

Returns the first battery, or nothing when the machine has none.

```foundation
fn Primary(self) Option<BatteryHealth>
```

###### `Refresh`

Reads the batteries again and reports the change.

```foundation
fn Refresh(self) void
```

###### `SetChargeLimited`

Limits every battery that takes it to the charge limit, or lifts the
limit, then reads the batteries again; done gets "" or the last error.

```foundation
fn SetChargeLimited(self, limited bool, $done fn(String) void) void
```

###### `SysfsRoot`

Returns the power_supply directory the batteries are read from.

```foundation
fn SysfsRoot(self) String
```

#### `BluetoothDeviceInfo`

Describes one Bluetooth device BlueZ knows about.

```foundation
struct BluetoothDeviceInfo
```

Implements: `Cloner<BluetoothDeviceInfo>`.

Fields:

- `Path String`

  Holds the BlueZ object path.
- `Name String`

  Holds the name, the alias or the address.
- `Address String`

  Holds the hardware address.
- `Icon String`

  Holds the BlueZ icon name, such as audio-headset.
- `Paired bool`

  Tells whether the device is paired.
- `Connected bool`

  Tells whether the device is connected.
- `Rssi i32`

  Holds the signal strength.
- `Battery i32`

  Holds the battery percentage, or -1 when unknown.

##### Methods

###### `Clone`

Returns a separate copy of the device.

```foundation
fn Clone(self) BluetoothDeviceInfo
```

#### `BluetoothManager`

Follows the Bluetooth adapter and devices of BlueZ for the whole process
and turns the radio, discovery and device connections on and off.

```foundation
struct BluetoothManager
```

##### Methods

###### `ConnectDevice`

Pairs when needed, trusts and connects a device.

```foundation
fn ConnectDevice(self, path String) void
```

###### `ConnectDeviceAdded`

Calls handler with the path of each device that appears.

```foundation
fn ConnectDeviceAdded(self, $handler fn(String) void) i32
```

###### `ConnectDeviceChanged`

Calls handler with the path of each device whose state changes.

```foundation
fn ConnectDeviceChanged(self, $handler fn(String) void) i32
```

###### `ConnectDeviceRemoved`

Calls handler with the path of each device that goes.

```foundation
fn ConnectDeviceRemoved(self, $handler fn(String) void) i32
```

###### `ConnectStateChanged`

Calls handler when the adapter appears, goes, or changes power or
discovery.

```foundation
fn ConnectStateChanged(self, $handler fn() void) i32
```

###### `ConnectingPath`

Returns the path of the device being connected, or "".

```foundation
fn ConnectingPath(self) String
```

###### `Devices`

Returns the known devices in the order BlueZ reported them.

```foundation
fn Devices(self) Vec<BluetoothDeviceInfo>
```

###### `DisconnectDevice`

Disconnects a device.

```foundation
fn DisconnectDevice(self, path String) void
```

###### `DisconnectDeviceAdded`

Removes a handler added with ConnectDeviceAdded.

```foundation
fn DisconnectDeviceAdded(self, id i32) void
```

###### `DisconnectDeviceChanged`

Removes a handler added with ConnectDeviceChanged.

```foundation
fn DisconnectDeviceChanged(self, id i32) void
```

###### `DisconnectDeviceRemoved`

Removes a handler added with ConnectDeviceRemoved.

```foundation
fn DisconnectDeviceRemoved(self, id i32) void
```

###### `DisconnectStateChanged`

Removes a handler added with ConnectStateChanged.

```foundation
fn DisconnectStateChanged(self, id i32) void
```

###### `GetConnectedDevice`

Returns the first connected device.

```foundation
fn GetConnectedDevice(self) Option<BluetoothDeviceInfo>
```

###### `IsAvailable`

Tells whether an adapter is present.

```foundation
fn IsAvailable(self) bool
```

###### `IsDiscovering`

Tells whether the adapter is searching for devices.

```foundation
fn IsDiscovering(self) bool
```

###### `IsPowered`

Tells whether the adapter radio is on.

```foundation
fn IsPowered(self) bool
```

###### `Refresh`

Reconciles the device list with BlueZ and searches again when the
radio is on.

```foundation
fn Refresh(self) void
```

###### `RemoveDevice`

Forgets a device on the adapter.

```foundation
fn RemoveDevice(self, path String) void
```

###### `SetPower`

Turns the adapter radio on or off, ending discovery first.

```foundation
fn SetPower(self, power bool) void
```

###### `StartDiscovery`

Starts searching for devices.

```foundation
fn StartDiscovery(self) void
```

###### `StopDiscovery`

Stops searching for devices.

```foundation
fn StopDiscovery(self) void
```

#### `BrightnessManager`

Follows the brightness of every display whose brightness can be set.

```foundation
struct BrightnessManager
```

##### Methods

###### `Brightness`

Returns the 0-100 level of the primary display.

```foundation
fn Brightness(self) f64
```

###### `ConnectChanged`

Calls handler whenever the primary level changes; returns an id for DisconnectChanged.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Displays`

Returns every display whose brightness can be set, internal panel
first.

```foundation
fn Displays(self) Vec<DisplayBrightness>
```

###### `ForConnector`

Returns the display on a connector, if it is known.

```foundation
fn ForConnector(self, connector String) Option<DisplayBrightness>
```

###### `OnChanged`

Calls a handler whenever the primary level changes.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `OnDisplaysChanged`

Calls a handler whenever displays come or go.

```foundation
fn OnDisplaysChanged(self, $handler fn() void) void
```

###### `Primary`

Returns the internal panel, or the first display.

```foundation
fn Primary(self) Option<DisplayBrightness>
```

###### `ResetSoftware`

Puts every software-dimmed display back to full brightness.

```foundation
fn ResetSoftware(self) void
```

###### `SetLevel`

Sets the 0-100 level of the primary display, within its limits.

```foundation
fn SetLevel(self, percent f64) void
```

###### `StepDown`

Lowers the primary level by ten.

```foundation
fn StepDown(self) void
```

###### `StepUp`

Raises the primary level by ten.

```foundation
fn StepUp(self) void
```

#### `CalendarItem`

A local iCalendar item with its remote revision.

```foundation
struct CalendarItem
```

Implements: `Cloner<CalendarItem>`.

Fields:

- `Uid String`

  Unique identifier of the event in the mirror.
- `Href String`

  Server address or item id, empty until creation completes.
- `Etag String`

  Revision used to detect conflicting edits.
- `Data String`

  iCalendar text of the event.
- `State String`

  Local state, either clean, new, modified or deleted.

##### Methods

###### `Clone`

Returns a separate copy of the calendar item.

```foundation
fn Clone(self) CalendarItem
```

#### `CalendarRemote`

A server calendar and the account that owns it.

```foundation
struct CalendarRemote
```

Implements: `Cloner<CalendarRemote>`.

Fields:

- `AccountId String`

  Online account that owns this collection.
- `Kind String`

  Server protocol stored in the account index.
- `Url String`

  Collection URL or Graph API base.
- `RemoteId String`

  Graph calendar identifier, empty for DAV and Exchange.
- `Name String`

  Calendar name reported by the provider.
- `Color String`

  Server color, empty to derive one from the identifier.
- `ReadOnly bool`

  Whether the server forbids calendar edits.

##### Methods

###### `Clone`

Returns a separate copy of the calendar descriptor.

```foundation
fn Clone(self) CalendarRemote
```

###### `DisplayColor`

Uses the server color or derives one from the collection id.

```foundation
fn DisplayColor(self) String
```

###### `Id`

Returns the stable remote collection identifier.

```foundation
fn Id(self) String
```

###### `MirrorPath`

Returns the local file shared by calendar clients.

```foundation
fn MirrorPath(self) String
```

###### `ProviderId`

Returns the identifier used in calendar preferences.

```foundation
fn ProviderId(self) String
```

###### `WriteDescriptor`

Writes the descriptor used by the account index and mirror.

```foundation
fn WriteDescriptor(self, &writer Writer) void
```

#### `CalendarSyncError`

Only transport failures mark a collection offline.

```foundation
struct CalendarSyncError
```

Implements: `Cloner<CalendarSyncError>`.

Fields:

- `Offline bool`

  Whether the latest request failed to reach the server.
- `Conflict bool`

  Whether the server revision changed since the last read.
- `Message String`

  Description of the failed operation.

##### Methods

###### `Clone`

Returns a separate copy of the sync error.

```foundation
fn Clone(self) CalendarSyncError
```

#### `CalendarSyncStatus`

Sync results are local to the tracker, never part of the mirror.

```foundation
struct CalendarSyncStatus
```

Fields:

- `Offline bool`

  Whether the latest request failed to reach the server.
- `LastError String`

  Latest sync error, empty after a successful sync.
- `Syncing bool`

  Whether a request for this collection is in progress.
- `Conflicts i32`

  Number of conflicts resolved in favor of the server.

#### `CallMonitor`

Tells whether a voice call is up: oFono calls on phones, otherwise a
Bluetooth hands-free input.

```foundation
struct CallMonitor
```

Fields:

- `State *void`

  Holds the state object.

##### Methods

###### `AudioManager`

Returns the audio manager the fallback reads.

```foundation
fn AudioManager(self) AudioManager
```

###### `ConnectChanged`

Calls handler when VoiceActive changes.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `DisconnectChanged`

Disconnects a handler ConnectChanged returned.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `VoiceActive`

Tells whether a call is active.

```foundation
fn VoiceActive(self) bool
```

#### `CarAccess`

Describes what a car may read.

```foundation
struct CarAccess
```

Fields:

- `Address String`

  Holds the Bluetooth address of the car.
- `Name String`

  Holds the car name.
- `Contacts String`

  Holds the contacts state.
- `Messages String`

  Holds the messages state.

#### `CarLinkState`

Describes the link with a car head unit.

```foundation
struct CarLinkState
```

Fields:

- `Connected bool`

  Tells whether a head unit is connected.
- `HeadUnit String`

  Holds the name of the head unit.
- `Identity String`

  Holds the certificate fingerprint of this phone.
- `IdentityName String`

  Holds the name in the certificate.
- `IdentityEnds String`

  Holds when the certificate ends.
- `TrustMode String`

  Holds open, known or certificate.
- `LastRefusal String`

  Holds why the last radio was refused.
- `PairingCode String`

  Holds the code a radio asks to confirm, or an empty text.
- `PairingName String`

  Holds the name of the radio asking to pair.

#### `CarRadio`

Describes a paired radio.

```foundation
struct CarRadio
```

Fields:

- `Fingerprint String`

  Holds the certificate fingerprint.
- `Name String`

  Holds the radio name.
- `Added String`

  Holds when it was paired.

#### `CollabClient`

The process wide collaboration client.

```foundation
struct CollabClient
```

##### Methods

###### `Accept`

Accepts an offer.

```foundation
fn Accept(self, offer String, $done fn(String) void) void
```

###### `Available`

Tells whether a provider is installed and someone can be reached.

```foundation
fn Available(self) bool
```

###### `ConnectEnded`

Adds a handler called with the session that ended.

```foundation
fn ConnectEnded(self, $handler fn(String) void) i32
```

###### `ConnectJoined`

Adds a handler called with the session and the name of who joined.

```foundation
fn ConnectJoined(self, $handler fn(String, String) void) i32
```

###### `ConnectLeft`

Adds a handler called with the session and the name of who left.

```foundation
fn ConnectLeft(self, $handler fn(String, String) void) i32
```

###### `ConnectLinksChanged`

Adds a handler for invitation link changes and returns its id.

```foundation
fn ConnectLinksChanged(self, $handler fn() void) i32
```

###### `ConnectOfferClosed`

Adds a handler called with the offer that closed.

```foundation
fn ConnectOfferClosed(self, $handler fn(String) void) i32
```

###### `ConnectOffered`

Adds a handler called with an offer, who made it, its kind, its
title and whether it invites to a live session.

```foundation
fn ConnectOffered(self, $handler fn(String, String, String, String, bool) void) i32
```

###### `ConnectPeopleChanged`

Adds a handler for people changes and returns its id.

```foundation
fn ConnectPeopleChanged(self, $handler fn() void) i32
```

###### `ConnectRaw`

Adds a handler called with the session, the author and the data of
every message received.

```foundation
fn ConnectRaw(self, $handler fn(String, String, String) void) i32
```

###### `ConnectSessionsChanged`

Adds a handler for session list changes and returns its id.

```foundation
fn ConnectSessionsChanged(self, $handler fn() void) i32
```

###### `CreateLink`

Creates an invitation link for a session.

```foundation
fn CreateLink(self, session String, $done fn(String, String) void) void
```

###### `Decline`

Declines an offer.

```foundation
fn Decline(self, offer String, $done fn(String) void) void
```

###### `DisconnectEnded`

Removes a handler added with ConnectEnded.

```foundation
fn DisconnectEnded(self, id i32) void
```

###### `DisconnectJoined`

Removes a handler added with ConnectJoined.

```foundation
fn DisconnectJoined(self, id i32) void
```

###### `DisconnectLeft`

Removes a handler added with ConnectLeft.

```foundation
fn DisconnectLeft(self, id i32) void
```

###### `DisconnectLinksChanged`

Removes a handler added with ConnectLinksChanged.

```foundation
fn DisconnectLinksChanged(self, id i32) void
```

###### `DisconnectOfferClosed`

Removes a handler added with ConnectOfferClosed.

```foundation
fn DisconnectOfferClosed(self, id i32) void
```

###### `DisconnectOffered`

Removes a handler added with ConnectOffered.

```foundation
fn DisconnectOffered(self, id i32) void
```

###### `DisconnectPeopleChanged`

Removes a handler added with ConnectPeopleChanged.

```foundation
fn DisconnectPeopleChanged(self, id i32) void
```

###### `DisconnectRaw`

Removes a handler added with ConnectRaw.

```foundation
fn DisconnectRaw(self, id i32) void
```

###### `DisconnectSessionsChanged`

Removes a handler added with ConnectSessionsChanged.

```foundation
fn DisconnectSessionsChanged(self, id i32) void
```

###### `GetEnabled`

Reads whether collaboration is turned on.

```foundation
fn GetEnabled(self, $done fn(bool) void) void
```

###### `Invite`

Invites a person to a session.

```foundation
fn Invite(self, session String, person String, $done fn(String) void) void
```

###### `JoinLink`

Joins a session from an invitation link.

```foundation
fn JoinLink(self, link String, $done fn(String) void) void
```

###### `Leave`

Leaves a session.

```foundation
fn Leave(self, session String, $done fn(String) void) void
```

###### `People`

Returns the people last listed by the provider.

```foundation
fn People(self) Vec<CollabPerson>
```

###### `Records`

Calls a listing method and returns its dictionaries.

```foundation
fn Records(self, method String, $done fn(Option<Variant>) void) void
```

###### `RefreshPeople`

Lists the people again and announces the change.

```foundation
fn RefreshPeople(self, $done fn() void) void
```

###### `Relay`

Reads the relay setting and the default relay.

```foundation
fn Relay(self, $done fn(String, String) void) void
```

###### `RemoveLink`

Removes an invitation link.

```foundation
fn RemoveLink(self, id String, $done fn(String) void) void
```

###### `RemovePerson`

Removes a person from a session.

```foundation
fn RemovePerson(self, session String, person String, $done fn(String) void) void
```

###### `Replay`

Returns the snapshot and the edits of a session, or no edits when it
cannot be read.

```foundation
fn Replay(self, session String, $done fn(String, Option<List>) void) void
```

###### `Send`

Sends an item to a person.

```foundation
fn Send(self, person String, kind String, title String, payload String, body String, $done fn(String) void) void
```

###### `SendRaw`

Sends raw data to a session.

```foundation
fn SendRaw(self, session String, data String) void
```

###### `Sessions`

Lists the live sessions.

```foundation
fn Sessions(self, $done fn(Vec<CollabSessionInfo>) void) void
```

###### `SetEnabled`

Turns collaboration on or off, then lists the people again.

```foundation
fn SetEnabled(self, on bool, $done fn() void) void
```

###### `SetRelay`

Changes the relay setting.

```foundation
fn SetRelay(self, value String, $done fn(String) void) void
```

###### `Share`

Shares an item live with a person and returns the session id.

```foundation
fn Share(self, person String, kind String, title String, snapshot String, readOnly bool, $done fn(String, String) void) void
```

###### `UpdateSnapshot`

Stores a new snapshot of a session.

```foundation
fn UpdateSnapshot(self, session String, snapshot String) void
```

###### `Whisper`

Sends data that is not kept in the session history.

```foundation
fn Whisper(self, session String, data String) void
```

#### `CollabPerson`

Someone who can receive shared items or join a live session.

```foundation
struct CollabPerson
```

Implements: `Cloner<CollabPerson>`.

Fields:

- `Id String`
- `Name String`
- `IconName String`
- `ProviderName String`
- `CanJoin bool`

##### Methods

###### `Clone`

```foundation
fn Clone(self) CollabPerson
```

#### `CollabSessionInfo`

A live session this computer hosts or takes part in.

```foundation
struct CollabSessionInfo
```

Implements: `Cloner<CollabSessionInfo>`.

Fields:

- `Id String`
- `Kind String`
- `Title String`
- `Hosting bool`
- `HostName String`
- `People List`
- `PeopleIds List`

##### Methods

###### `Clone`

```foundation
fn Clone(self) CollabSessionInfo
```

#### `ColorProfileImport`

The result of an import: the stored profile, or the reason it was refused.

```foundation
struct ColorProfileImport
```

Fields:

- `Path String`

  Holds the path of the stored profile; "" when the import failed.
- `Title String`

  Holds the title of the stored profile.
- `Problem String`

  Holds why the file was refused; "" on success.

#### `ColorProfiles`

The color profiles of the displays and where they are kept, shared by
the process.

```foundation
struct ColorProfiles
```

##### Methods

###### `Assign`

Assigns a profile to a display, an empty path removing it, and
reports an empty text or the error.

```foundation
fn Assign(self, displayKey String, vendor String, model String, serial String, path String, $done fn(String) void) void
```

###### `BackendName`

Names the backend in use: files or colord.

```foundation
fn BackendName(self) String
```

###### `CalibrateCommand`

Returns the calibration command, or an empty text when none is installed.

```foundation
fn CalibrateCommand(self) String
```

###### `ConnectChanged`

Calls handler after a profile was imported or assigned; returns an id for DisconnectChanged.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `GetAssigned`

Reports the profile assigned to a display, or an empty text.

```foundation
fn GetAssigned(self, displayKey String, $done fn(String) void) void
```

###### `ImportProfile`

Copies a profile into the user directory and registers it.

```foundation
fn ImportProfile(self, source String, $done fn(ColorProfileImport) void) void
```

###### `ListProfiles`

Lists the display profiles off the main thread, sorted by title.

```foundation
fn ListProfiles(self, $done fn(Vec<ColorProfile>) void) void
```

#### `Component`

An iCalendar or vCard component (VCALENDAR, VEVENT, VTODO, VCARD...) with
its lines and nested components, keeping unknown properties.

```foundation
struct Component
```

Implements: `Cloner<Component>`.

Fields:

- `Name String`

  Upper case component name.
- `Lines Vec<ContentLine>`

  Lines in document order.
- `Children Vec<Component>`

  Nested components.

##### Methods

###### `AddValue`

Adds a line without removing others.

```foundation
fn AddValue(&self, lineName String, rawValue String) void
```

###### `Clone`

```foundation
fn Clone(self) Component
```

###### `GetChild`

Returns the first nested component with a name.

```foundation
fn GetChild(self, childName String) Option<Component>
```

###### `GetLine`

Returns the first line with a name.

```foundation
fn GetLine(self, lineName String) Option<ContentLine>
```

###### `GetLines`

Returns every line with a name.

```foundation
fn GetLines(self, lineName String) Vec<ContentLine>
```

###### `GetText`

Returns the unescaped text of the first line with a name, or an
empty text.

```foundation
fn GetText(self, lineName String) String
```

###### `GetValue`

Returns the raw value of the first line with a name, or an empty text.

```foundation
fn GetValue(self, lineName String) String
```

###### `Remove`

Removes every line with a name.

```foundation
fn Remove(&self, lineName String) void
```

###### `SetText`

Replaces every line with a name by one escaped text value.

```foundation
fn SetText(&self, lineName String, value String) void
```

###### `SetValue`

Replaces every line with a name by one raw value.

```foundation
fn SetValue(&self, lineName String, rawValue String) void
```

###### `ToText`

Serialises the component with CRLF line endings.

```foundation
fn ToText(self) String
```

#### `ContentLine`

One content line of an iCalendar (RFC 5545) or vCard (RFC 6350) object:
NAME;PARAM=VALUE:value.

```foundation
struct ContentLine
```

Implements: `Cloner<ContentLine>`.

Fields:

- `Name String`

  Upper case property name, without any group prefix.
- `Value String`

  Raw value, still escaped.
- `Group String`

  Group prefix of vCard lines (item1.EMAIL), or an empty text.
- `Keys Vec<String>`

  Parameter names, upper case, in the order they were set.
- `Values Vec<String>`

  Parameter values, matching Keys.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ContentLine
```

###### `Param`

Returns a parameter, or none.

```foundation
fn Param(self, key String) Option<String>
```

###### `SetParam`

Sets a parameter, replacing one with the same name.

```foundation
fn SetParam(&self, key String, value String) void
```

###### `Text`

The value with TEXT escaping removed.

```foundation
fn Text(self) String
```

###### `ToText`

Serialises the line, folded at 75 octets.

```foundation
fn ToText(self) String
```

#### `DateTimeManager`

Follows the clock settings of timedated: the time zone and whether the
clock follows network time.

```foundation
struct DateTimeManager
```

##### Methods

###### `NtpActive`

Tells whether the clock follows network time.

```foundation
fn NtpActive(self) bool
```

###### `OnStateChanged`

Adds a handler run whenever the clock settings change.

```foundation
fn OnStateChanged(self, $handler fn() void) void
```

###### `SetNtp`

Turns network time on or off.

```foundation
fn SetNtp(self, active bool) void
```

###### `SetTime`

Sets the clock to microseconds since 1970 UTC.

```foundation
fn SetTime(self, microseconds i64) void
```

###### `Timezone`

Returns the time zone id, such as Europe/Rome.

```foundation
fn Timezone(self) String
```

###### `UpdateTimezone`

Sets the system time zone.

```foundation
fn UpdateTimezone(self, zone String) void
```

#### `DisplayBrightness`

Holds the brightness of one connected display: the internal panel
through its backlight, or an external monitor through DDC/CI.

The level runs 0-100 and is mapped into the display's minimum and
maximum brightness limits before it reaches the hardware.

```foundation
struct DisplayBrightness
```

##### Methods

###### `Clone`

Returns a copy of the handle.

```foundation
fn Clone(self) DisplayBrightness
```

###### `ConnectChanged`

Calls handler whenever the level changes; returns an id for DisconnectChanged.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `Connector`

Returns the connector name, such as eDP-1.

```foundation
fn Connector(self) String
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `EdidId`

Returns the stable id of the panel, or an empty text.

```foundation
fn EdidId(self) String
```

###### `Emissive`

Tells whether the panel makes its own light.

```foundation
fn Emissive(self) bool
```

###### `InternalPanel`

Tells whether this is the internal panel.

```foundation
fn InternalPanel(self) bool
```

###### `MaxPercent`

Returns the highest hardware percentage the level maps to.

```foundation
fn MaxPercent(self) f64
```

###### `Method`

Returns how the brightness is set.

```foundation
fn Method(self) BrightnessMethod
```

###### `MinPercent`

Returns the lowest hardware percentage the level maps to.

```foundation
fn MinPercent(self) f64
```

###### `OnChanged`

Calls a handler whenever the level changes.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `Percent`

Returns the 0-100 level.

```foundation
fn Percent(self) f64
```

###### `SavesEnergy`

Tells whether lowering the level saves energy.

```foundation
fn SavesEnergy(self) bool
```

###### `SetLevel`

Sets the 0-100 level, mapped into the display's brightness limits.

```foundation
fn SetLevel(self, percent f64) void
```

###### `SetLimits`

Stores new minimum and maximum brightness percentages.

```foundation
fn SetLimits(self, min f64, max f64) void
```

#### `DownloadProgress`

Shares one atomic progress value between the worker and the UI.

```foundation
struct DownloadProgress
```

##### Methods

###### `Clone`

Returns a handle to the same counter.

```foundation
fn Clone(self) DownloadProgress
```

###### `Get`

Returns the last percentage reported by the worker.

```foundation
fn Get(self) i32
```

###### `Set`

Records the percentage, or -1 for an unknown total.

```foundation
fn Set(self, percent i32) void
```

#### `DownloadSpec`

Describes a streaming transfer to a caller-owned temporary file.
A zero limit permits any size. An empty checksum skips verification.

```foundation
struct DownloadSpec
```

Fields:

- `Url String`

  Source address.
- `Destination String`

  Temporary file written by the transfer.
- `Agent String`

  User agent sent with the request.
- `Sha256 String`

  Expected SHA-256 digest, if supplied.
- `Size i64`

  Expected bytes for progress reporting.
- `Limit u64`

  Maximum accepted bytes, or zero for no limit.

#### `DriveHealth`

Holds what the disk health service knows about one removable drive.

```foundation
struct DriveHealth
```

Implements: `Cloner<DriveHealth>`.

Fields:

- `Key String`

  The stable key the service keeps the drive under.
- `Device String`

  The block device while it is plugged in, otherwise empty.
- `Name String`

  The name of the drive.
- `Serial String`

  The serial number, or empty.
- `Size u64`

  The size it reports, in bytes.
- `Condition DriveCondition`

  How worn it is.
- `Reasons List`

  Why it is judged so, such as "fake-capacity".
- `LastSeen i64`

  When it was last seen, in Unix seconds.
- `RealSize u64`

  The space it really has when it lies about its size, or 0.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) DriveHealth
```

###### `Explain`

Explains every reason, one per line.

```foundation
fn Explain(self) String
```

###### `IconName`

Returns the icon for the condition.

```foundation
fn IconName(self) String
```

###### `Summary`

Describes the condition in a short sentence.

```foundation
fn Summary(self) String
```

###### `Troubled`

Tells whether the drive is worn or failing.

```foundation
fn Troubled(self) bool
```

#### `DriveHealthChange`

Holds one change the service announces.

```foundation
struct DriveHealthChange
```

Fields:

- `Key String`

  The key of the drive.
- `Condition DriveCondition`

  Its new condition.
- `Reasons List`

  Why.
- `Alert bool`

  Whether the change deserves an alert.

#### `EqualizerManager`

Runs an equalizer per output, by starting PipeWire filter chains and
routing the default output through them.

```foundation
struct EqualizerManager
```

##### Methods

###### `Available`

Tells whether an equalizer backend works on this system.

```foundation
fn Available(self) bool
```

###### `BackendName`

Returns the backend name, "pipewire" or "none".

```foundation
fn BackendName(self) String
```

###### `ConnectChanged`

Calls handler whenever routing or equalizer state changes; returns an id for DisconnectChanged.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `IsActive`

Tells whether an equalizer runs now.

```foundation
fn IsActive(self) bool
```

###### `IsEqualizing`

Tells whether an output plays through the equalizer.

```foundation
fn IsEqualizing(self, sinkName String) bool
```

###### `IsVirtual`

Tells whether an output name is one of the equalizer's own sinks.

```foundation
fn IsVirtual(self, sinkName String) bool
```

###### `OnChanged`

Adds a handler run when the state or a profile changes.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `OutputDescription`

Returns the description of that output.

```foundation
fn OutputDescription(self) String
```

###### `OutputDevice`

Returns the real output the equalizer follows.

```foundation
fn OutputDevice(self) String
```

###### `ProfileFor`

Returns the profile kept for an output.

```foundation
fn ProfileFor(self, device String) EqualizerProfile
```

###### `Ready`

Tells whether the backend probe finished.

```foundation
fn Ready(self) bool
```

###### `RoutedDefault`

Returns the real output behind the default one.

```foundation
fn RoutedDefault(self) String
```

###### `SaveProfile`

Stores a profile and applies it.

```foundation
fn SaveProfile(self, profile EqualizerProfile) void
```

###### `Shutdown`

Stops every equalizer and routes back to the real output.

```foundation
fn Shutdown(self) void
```

#### `EqualizerPreset`

A named set of band gains.

```foundation
struct EqualizerPreset
```

Fields:

- `Id String`

  The stable identifier.
- `Name String`

  The name shown to people.
- `Gains [10]f64`

  The gain of each band in dB.

#### `EqualizerProfile`

What the equalizer remembers for one output.

```foundation
struct EqualizerProfile
```

Fields:

- `Device String`

  The output it applies to.
- `Enabled bool`

  Whether the equalizer runs on that output.
- `Preset String`

  The preset chosen, or "custom".
- `Gains [10]f64`

  The gain of each band in dB.

##### Methods

###### `Copy`

Returns an independent copy with normalized gains.

```foundation
fn Copy(self) EqualizerProfile
```

#### `FanControlChannel`

Describes one fan the fan control service can drive.

```foundation
struct FanControlChannel
```

Fields:

- `Id String`

  Holds the channel id.
- `Hwmon String`

  Holds the hwmon chip path.
- `PwmChannel i32`

  Holds the PWM channel number.
- `Label String`

  Holds the label.
- `Method String`

  Names the control method, empty when the fan is not tunable.
- `Active String`

  Names who drives the fan now, such as firmware.
- `Reason String`

  Explains why the fan is not tunable.
- `CritMillidegrees i32`

  Holds the critical temperature in millidegrees.
- `MinPercent i32`

  Holds the lowest duty in percent.
- `MaxPoints i32`

  Holds the most curve points.
- `Temps Ints`

  Holds the curve temperatures in degrees.
- `Percents Ints`

  Holds the curve duties in percent.

##### Methods

###### `Tunable`

Tells whether the curve of the fan can change.

```foundation
fn Tunable(self) bool
```

#### `FirewallStatus`

Holds what the firewall reports.

```foundation
struct FirewallStatus
```

Fields:

- `Enabled bool`

  Tells whether the firewall filters traffic.
- `CanToggle bool`

  Tells whether the desktop may switch it.
- `Profile FirewallProfile`

  Holds the profile.
- `Zone String`

  Holds the zone name.
- `Rules own Queue<FirewallRule>`

  Holds the rules.

#### `FirmwareDaemon`

Holds what the fwupd daemon reports about itself.

```foundation
struct FirmwareDaemon
```

Fields:

- `DaemonVersion String`

  Holds the daemon version.
- `HostSecurityId String`

  Holds the host security id, such as HSI:2.
- `PendingReboot bool`

  Tells whether an update waits for a restart.

#### `FirmwareDevice`

Describes a device whose firmware fwupd knows.

```foundation
struct FirmwareDevice
```

Implements: `Cloner<FirmwareDevice>`.

Fields:

- `Id String`

  Holds the fwupd device id.
- `Name String`

  Holds the name.
- `Vendor String`

  Holds the vendor.
- `Version String`

  Holds the running firmware version.
- `Summary String`

  Holds a one-line summary.
- `Plugin String`

  Names the fwupd plugin.
- `UpdateError String`

  Holds the error of the last update.
- `Flags u64`

  Holds the fwupd device flags.
- `UpdateState u32`

  Holds the state of the last update.
- `Icons List`

  Holds the icon names.
- `Upgrades Vec<FirmwareRelease>`

  Holds the releases on offer, newest first.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) FirmwareDevice
```

###### `Latest`

Returns the newest release on offer, if any.

```foundation
fn Latest(self) Option<FirmwareRelease>
```

###### `NeedsRestart`

Tells whether an update waits for a restart.

```foundation
fn NeedsRestart(self) bool
```

###### `RequiresAc`

Tells whether the computer must be plugged in to update.

```foundation
fn RequiresAc(self) bool
```

###### `Updatable`

Tells whether the firmware can be updated.

```foundation
fn Updatable(self) bool
```

#### `FirmwareRelease`

Describes one firmware release offered for a device.

```foundation
struct FirmwareRelease
```

Implements: `Cloner<FirmwareRelease>`.

Fields:

- `Version String`

  Holds the version.
- `Name String`

  Holds the name.
- `Summary String`

  Holds a one-line summary.
- `Notes String`

  Holds the release notes as plain text.
- `Uri String`

  Holds where the release can be downloaded.
- `Checksum String`

  Holds the expected checksum, hexadecimal.
- `RemoteId String`

  Names the remote that offers it.
- `Size u64`

  Holds the size in bytes.
- `Urgency u32`

  Holds how urgent the release is, 0 when unknown.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) FirmwareRelease
```

#### `FirmwareRemote`

Describes a source of firmware metadata.

```foundation
struct FirmwareRemote
```

Implements: `Cloner<FirmwareRemote>`.

Fields:

- `Id String`

  Holds the id.
- `Title String`

  Holds the title.
- `Uri String`

  Holds the metadata address.
- `Enabled bool`

  Tells whether it is enabled.
- `Kind u32`

  Holds the fwupd remote kind; 1 downloads metadata.
- `Modified u64`

  Holds when the metadata changed, in seconds since 1970.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) FirmwareRemote
```

###### `Downloads`

Tells whether its metadata is downloaded from an address.

```foundation
fn Downloads(self) bool
```

#### `GameMode`

Drives game mode: Feral GameMode on the session bus when it runs, else a
held performance profile of the power profiles daemon.

```foundation
struct GameMode
```

Fields:

- `Available bool`

  Tells whether game mode can be turned on.
- `Active bool`

  Tells whether game mode is on, by this desktop or another client.
- `Requested bool`

  Tells whether this desktop asked for game mode.
- `HeldElsewhere bool`

  Tells whether another client holds game mode.

##### Methods

###### `Activate`

Turns game mode on; tells whether the state changed.

```foundation
fn Activate(&self, reason String) bool
```

###### `Deactivate`

Turns game mode off; tells whether the state changed.

```foundation
fn Deactivate(&self) bool
```

###### `OnFullscreenApp`

Follows a full screen app when automatic game mode is on.

```foundation
fn OnFullscreenApp(&self, appId String, fullscreen bool) bool
```

###### `Probe`

Finds a GameMode daemon or a power profiles daemon; tells whether
the state changed.

```foundation
fn Probe(&self) bool
```

###### `ReadClients`

Reads how many clients hold Feral GameMode; tells whether the state
changed.

```foundation
fn ReadClients(&self) bool
```

#### `GameModeManager`

Keeps game mode for the whole process: whether it is available, on,
asked for here or held by another client, and turns it on and off.

```foundation
struct GameModeManager
```

##### Methods

###### `Activate`

Turns game mode on; the reason names who asked.

```foundation
fn Activate(self, reason String) void
```

###### `Active`

Tells whether game mode is on.

```foundation
fn Active(self) bool
```

###### `AutoMode`

Tells whether game mode turns on by itself for full screen apps.

```foundation
fn AutoMode(self) bool
```

###### `Available`

Tells whether game mode can be turned on.

```foundation
fn Available(self) bool
```

###### `ConnectStateChanged`

Calls handler whenever Game Mode turns on or off; returns an id for DisconnectStateChanged.

```foundation
fn ConnectStateChanged(self, $handler fn() void) i32
```

###### `Deactivate`

Turns game mode off.

```foundation
fn Deactivate(self) void
```

###### `DisconnectStateChanged`

Removes a handler added with ConnectStateChanged.

```foundation
fn DisconnectStateChanged(self, id i32) void
```

###### `HeldElsewhere`

Tells whether another client holds game mode.

```foundation
fn HeldElsewhere(self) bool
```

###### `OnFullscreenApp`

Follows a full screen app when automatic game mode is on.

```foundation
fn OnFullscreenApp(self, appId String, fullscreen bool) void
```

###### `OnStateChanged`

Calls a handler whenever the state changes.

```foundation
fn OnStateChanged(self, $handler fn() void) void
```

###### `Requested`

Tells whether this process asked for game mode.

```foundation
fn Requested(self) bool
```

#### `Grant`

Describes what one app was granted.

```foundation
struct Grant
```

Fields:

- `Category String`

  Holds the category name.
- `AppId String`

  Holds the app id.
- `Key String`

  Holds what identifies the grant: store tokens joined by new lines,
  an autostart file or a shortcut id.
- `Description String`

  Holds the shortcut description, or an empty text.
- `Accelerator String`

  Holds the shortcut accelerator, or an empty text.
- `HasSwitch bool`

  Tells whether the grant can be switched on and off.
- `Active bool`

  Tells whether the grant is on.
- `Count i32`

  Holds how many saved sessions a screen cast grant restores.
- `LastUsed i64`

  Holds the wall clock time of the last use in microseconds, or 0.
- `UsedMonotonic i64`

  Holds the monotonic time of the last use the store keeps, or 0.

#### `Haptics`

Drives the vibration motor: key taps follow the keyboard-haptic-feedback
setting, pulses always play.

```foundation
struct Haptics
```

Fields:

- `State *void`

  Holds the state object.

##### Methods

###### `Available`

Tells whether the device has a vibration motor.

```foundation
fn Available(self) bool
```

###### `Key`

Gives the short tap of a key press.

```foundation
fn Key(self) void
```

###### `KeysEnabled`

Tells whether key taps vibrate.

```foundation
fn KeysEnabled(self) bool
```

###### `Pulse`

Vibrates for a time in milliseconds with a strength from 0 to 65535.

```foundation
fn Pulse(self, ms u32, strength u16) void
```

#### `HistoryPoint`

Holds one point of the charge history of a battery.

```foundation
struct HistoryPoint
```

Implements: `Cloner<HistoryPoint>`.

Fields:

- `Time u32`

  Holds the time in seconds since 1970.
- `Value f64`

  Holds the charge in percent.

##### Methods

###### `Clone`

Returns a copy for collections.

```foundation
fn Clone(self) HistoryPoint
```

#### `HomeBridge`

Describes a bridge to another home system.

```foundation
struct HomeBridge
```

Fields:

- `Id String`

  Holds the bridge id.
- `Kind String`

  Holds the bridge kind.
- `Address String`

  Holds the bridge address.
- `Status String`

  Holds connected, connecting, rejected or offline with a reason.

##### Methods

###### `Connected`

Tells whether the bridge is connected.

```foundation
fn Connected(self) bool
```

#### `HomeDevice`

Describes a device and its last known state.

```foundation
struct HomeDevice
```

Fields:

- `Id String`

  Holds the device id.
- `Name String`

  Holds the device name.
- `Room String`

  Holds the room id.
- `Kind HomeDeviceKind`

  Holds the kind.
- `On bool`

  Tells whether it is on, locked or open.
- `Level f64`

  Holds the level from 0 to 1, or -1 without one.
- `HasTemperature bool`

  Tells whether a temperature is known.
- `Temperature f64`

  Holds the temperature.
- `HasTarget bool`

  Tells whether a target temperature is known.
- `Target f64`

  Holds the target temperature.
- `HasHumidity bool`

  Tells whether a humidity is known.
- `Humidity f64`

  Holds the humidity in percent.
- `Snapshot String`

  Holds the path of the latest camera snapshot.
- `Reachable bool`

  Tells whether the hub reaches the device.

##### Methods

###### `LevelPercent`

Returns the level in percent, rounded.

```foundation
fn LevelPercent(self) i64
```

#### `HomeRoom`

Describes a room.

```foundation
struct HomeRoom
```

Fields:

- `Id String`

  Holds the room id.
- `Name String`

  Holds the room name.

#### `HomeScene`

Describes a scene.

```foundation
struct HomeScene
```

Fields:

- `Id String`

  Holds the scene id.
- `Name String`

  Holds the scene name.
- `Icon String`

  Holds the scene icon.

#### `HomeState`

Holds what the home hub reported.

```foundation
struct HomeState
```

Fields:

- `Rooms own Queue<HomeRoom>`

  Holds the rooms.
- `Devices own Queue<HomeDevice>`

  Holds the devices.
- `Scenes own Queue<HomeScene>`

  Holds the scenes.

#### `HostnameState`

Holds the computer names and how they can change.

```foundation
struct HostnameState
```

Fields:

- `Hostname String`

  Holds the static host name.
- `PrettyName String`

  Holds the pretty name, possibly empty.
- `Backend String`

  Names the backend: hostnamed or none.
- `CanChange bool`

  Tells whether the names can change.

#### `HttpReply`

The answer of a server to a plain request.

```foundation
struct HttpReply
```

Fields:

- `Status u32`

  HTTP status code.
- `Data String`

  Body as text, empty when there is none.

#### `HubAccount`

Describes an account that feeds the hub.

```foundation
struct HubAccount
```

Fields:

- `Id String`

  Holds the account id.
- `Name String`

  Holds the name shown.
- `Detail String`

  Holds a second line, such as the address.
- `IconName String`

  Holds the icon.
- `Kind HubAccountKind`

  Tells what the account feeds.
- `AppId String`

  Holds the app behind the account.

##### Methods

###### `ToVariant`

Returns the account as an a{sv} dictionary.

```foundation
fn ToVariant(self) Variant
```

#### `HubAction`

Describes an action offered on an item.

```foundation
struct HubAction
```

Fields:

- `Id String`

  Holds the action id passed back to the app.
- `Label String`

  Holds the label; empty for the default actions, which the interface
  names from the id.
- `IconName String`

  Holds the icon.

##### Methods

###### `Encode`

Returns the action as id, label and icon separated by tabs.

```foundation
fn Encode(self) String
```

#### `HubItem`

Describes one item in the hub.

```foundation
struct HubItem
```

Fields:

- `Id String`

  Holds the item id within its account.
- `Account String`

  Holds the account id.
- `Kind HubItemKind`

  Tells what the item is.
- `Sender String`

  Holds the sender.
- `Subject String`

  Holds the subject.
- `Preview String`

  Holds a short preview.
- `Timestamp i64`

  Holds the time in seconds since 1970.
- `Unread bool`

  Tells whether it was not read yet.
- `Priority bool`

  Tells whether it is important.
- `Flagged bool`

  Tells whether it is flagged.
- `Attachment bool`

  Tells whether it carries files.
- `Count i32`

  Counts the grouped items, at least 1.
- `AppId String`

  Holds the app that opens it.
- `Target String`

  Holds what the app opens.
- `Icon String`

  Holds an icon.
- `Body String`

  Holds the plain body.
- `Markup String`

  Holds the body as markup.
- `Files List`

  Holds attached file addresses.
- `Actions List`

  Holds encoded actions, see HubAction.

##### Methods

###### `Key`

Returns the key that tells items apart across accounts.

```foundation
fn Key(self) String
```

###### `ToVariant`

Returns the item as an a{sv} dictionary.

```foundation
fn ToVariant(self) Variant
```

#### `Ints`

Holds a list of i32 values.

```foundation
struct Ints
```

##### Methods

###### `Append`

Appends a value.

```foundation
fn Append(&self, value i32) void
```

###### `At`

Returns the value at a position, or 0.

```foundation
fn At(self, index i32) i32
```

###### `Len`

Counts the values.

```foundation
fn Len(self) i32
```

#### `KbdBrightnessManager`

Follows the keyboard backlight for the whole process and sets its level
through logind.

```foundation
struct KbdBrightnessManager
```

##### Methods

###### `Available`

Tells whether the machine has a keyboard backlight.

```foundation
fn Available(self) bool
```

###### `Brightness`

Returns the brightness in percent.

```foundation
fn Brightness(self) f64
```

###### `ConnectChanged`

Calls handler whenever the level changes.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `ConnectHardwareChanged`

Calls handler when the firmware changes the level by itself.

```foundation
fn ConnectHardwareChanged(self, $handler fn() void) i32
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `DisconnectHardwareChanged`

Removes a handler added with ConnectHardwareChanged.

```foundation
fn DisconnectHardwareChanged(self, id i32) void
```

###### `Levels`

Counts the steps, off included.

```foundation
fn Levels(self) i32
```

###### `LightKey`

Handles the keyboard light key: when the firmware already moved the
level, reports it; otherwise steps to the next level.

```foundation
fn LightKey(self) void
```

###### `SetLevel`

Sets the level in percent, rounded down to a hardware step.

```foundation
fn SetLevel(self, percent f64) void
```

###### `StepDown`

Lowers the level by one step.

```foundation
fn StepDown(self) void
```

###### `StepUp`

Raises the level by one step.

```foundation
fn StepUp(self) void
```

###### `Toggle`

Turns the light fully on when off, off otherwise.

```foundation
fn Toggle(self) void
```

#### `KeyboardLayouts`

Lists the keyboard layouts the user set up and switches between them.

```foundation
struct KeyboardLayouts
```

Fields:

- `State *void`

  Holds the state object.

##### Methods

###### `Configured`

Lists the configured layout ids, the active one first when missing.

```foundation
fn Configured(self) List
```

###### `ConnectChanged`

Calls handler when the layouts or the active one change.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `Current`

Returns the active layout id, such as us or de+nodeadkeys.

```foundation
fn Current(self) String
```

###### `DisconnectChanged`

Disconnects a handler ConnectChanged returned.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Next`

Returns the layout after the active one.

```foundation
fn Next(self) String
```

###### `Select`

Makes a layout id active and first among the input sources.

```foundation
fn Select(self, id String) void
```

#### `LeaseTable`

The permission store table and id behind a privacy category.

```foundation
struct LeaseTable
```

Fields:

- `Table String`
- `Id String`

#### `LocaleManager`

Follows systemd-localed: the system locale settings, such as
LANG=it_IT.UTF-8, and changes to them.

```foundation
struct LocaleManager
```

Fields:

- `State *void`

  Holds the state object.

##### Methods

###### `ConnectStateChanged`

Calls handler after every change of the locale settings.

```foundation
fn ConnectStateChanged(self, $handler fn() void) i32
```

###### `CurrentLocale`

Returns the locale settings in effect.

```foundation
fn CurrentLocale(self) List
```

###### `DisconnectStateChanged`

Disconnects a handler ConnectStateChanged returned.

```foundation
fn DisconnectStateChanged(self, id i32) void
```

###### `GetAvailableLocales`

Lists the locales the system can generate or has installed.

```foundation
fn GetAvailableLocales(self) List
```

###### `GetFormatsValue`

Returns the LC_TIME value, falling back to LANG.

```foundation
fn GetFormatsValue(self) String
```

###### `GetLangValue`

Returns the LANG value, or an empty text.

```foundation
fn GetLangValue(self) String
```

###### `UpdateLocale`

Sets locale settings, keeping the current ones they do not replace.

```foundation
fn UpdateLocale(self, localeSettings List) void
```

#### `LocationRequest`

Holds a running GeoClue request of the position.

Keep it until done ran; dropping it earlier cancels the request.

```foundation
struct LocationRequest
```

#### `ManagedPolicy`

Reads the policy an organization sets on a managed device: a JSON
object of text values, followed as the file changes.

```foundation
struct ManagedPolicy
```

##### Methods

###### `Has`

Tells whether a key is set.

```foundation
fn Has(self, key String) bool
```

###### `Int`

Returns a key as a 32-bit number, or the fallback when it is not set
or not a number in range.

```foundation
fn Int(self, key String, fallback i32) i32
```

###### `Managed`

Tells whether any policy is set.

```foundation
fn Managed(self) bool
```

###### `OnChanged`

Calls a handler whenever the policy changes.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `Text`

Returns the text of a key, or nothing when it is not set.

```foundation
fn Text(self, key String) Option<String>
```

#### `MicrophoneClients`

Tracks the microphone users inside this process, such as dictation,
next to the apps PipeWire reports.

```foundation
struct MicrophoneClients
```

##### Methods

###### `Acquire`

Records a user of the microphone with the label people see.

```foundation
fn Acquire(self, id String, label String) void
```

###### `ConnectChanged`

Adds a handler for changes and returns its id.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `InUse`

Tells whether something in this process uses the microphone.

```foundation
fn InUse(self) bool
```

###### `Labels`

Returns the labels of the local users, oldest first.

```foundation
fn Labels(self) List
```

###### `LocalClients`

Returns the local users as clients.

```foundation
fn LocalClients(self) Vec<CameraClient>
```

###### `LocalIds`

Returns the ids of the local users, oldest first.

```foundation
fn LocalIds(self) List
```

###### `Release`

Forgets a user of the microphone.

```foundation
fn Release(self, id String) void
```

#### `MinuteClock`

Holds a timer that fires at the start of every minute.

Keep it while the clock is shown; dropping it stops the timer.

```foundation
struct MinuteClock
```

#### `NavigationState`

Holds the turn-by-turn state an app shares.

```foundation
struct NavigationState
```

Fields:

- `Active bool`

  Tells whether a route is running.
- `Maneuver String`

  Names the next maneuver, such as turn-left.
- `ManeuverDistance f64`

  Holds the distance to the maneuver in metres.
- `Instruction String`

  Holds the spoken instruction.
- `Street String`

  Holds the current street.
- `Destination String`

  Holds the destination.
- `RemainingDistance f64`

  Holds the distance left in metres.
- `Arrival i64`

  Holds the arrival time in seconds since 1970, 0 when unknown.
- `AppId String`

  Holds the id of the navigating app.

##### Methods

###### `Apply`

Applies changed properties of the service.

```foundation
fn Apply(&self, values Variant) void
```

###### `ArrivalLabel`

Returns the local arrival time as HH:MM, or an empty text.

```foundation
fn ArrivalLabel(self) String
```

###### `ManeuverIcon`

Returns the symbolic icon of the next maneuver.

```foundation
fn ManeuverIcon(self) String
```

#### `NearbyAppDrag`

Holds an app dragged towards a device.

```foundation
struct NearbyAppDrag
```

Fields:

- `DeviceId String`

  Holds the id of the device.
- `AppId String`

  Holds the id of the app.
- `State String`

  Holds the state of the drag.
- `Mode String`

  Holds whether the app moves or is shown.
- `Output String`

  Holds the output the drag is on.
- `Side String`

  Holds the side of the output.
- `Position f64`

  Holds the position along the side.

#### `NearbyClient`

Follows the nearby devices service of the session: its devices, its
settings and its events.

```foundation
struct NearbyClient
```

##### Methods

###### `AccountClipboard`

Tells whether the clipboard follows the account.

```foundation
fn AccountClipboard(self) bool
```

###### `AppTargets`

Returns the devices apps can go to.

```foundation
fn AppTargets(self) Vec<NearbyDevice>
```

###### `Available`

Tells whether the service runs or can be started.

```foundation
fn Available(self) bool
```

###### `BluetoothAvailable`

Tells whether Bluetooth can be used.

```foundation
fn BluetoothAvailable(self) bool
```

###### `BluetoothSendFiles`

Sends files to a Bluetooth address; done gets the transfer id, or an
empty text and the error.

```foundation
fn BluetoothSendFiles(self, address String, uris List, $done fn(String, String) void) void
```

###### `Call`

Calls a method of the service; reply names the reply type, or is
empty to accept any reply. Done gets the reply, or nothing and the
error.

```foundation
fn Call(self, method String, parameters Variant, reply String, $done fn(Option<Variant>, String) void) void
```

###### `ChooseVisibility`

Chooses a visibility mode, then reads the state again.

```foundation
fn ChooseVisibility(self, mode String) void
```

###### `ClipboardMinutes`

Returns how long a shared clipboard stays, in minutes.

```foundation
fn ClipboardMinutes(self) i32
```

###### `ClipboardSynced`

Tells whether the clipboard is synced now.

```foundation
fn ClipboardSynced(self) bool
```

###### `ConnectChanged`

Adds a handler for changes and returns an id for DisconnectChanged.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `DeviceName`

Returns the name others see for this device.

```foundation
fn DeviceName(self) String
```

###### `Devices`

Returns the devices the service knows, in its order.

```foundation
fn Devices(self) Vec<NearbyDevice>
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Discoverable`

Tells whether this device can be found by others.

```foundation
fn Discoverable(self) bool
```

###### `FeaturesForSettings`

Returns the features shown in the settings of a device, or of the
service when no device is given.

```foundation
fn FeaturesForSettings(self, device Option<NearbyDevice>) List
```

###### `Find`

Returns the device with an id, if the service knows it.

```foundation
fn Find(self, id String) Option<NearbyDevice>
```

###### `InUseElsewhere`

Returns the paired device used most recently somewhere else.

```foundation
fn InUseElsewhere(self) Option<NearbyDevice>
```

###### `InputDevices`

Returns the devices that share or can share keyboard and pointer.

```foundation
fn InputDevices(self) Vec<NearbyDevice>
```

###### `List`

Calls a method that returns a list of dictionaries; done gets the
dictionaries, none on failure.

```foundation
fn List(self, method String, parameters Variant, $done fn(Vec<Variant>) void) void
```

###### `MoveApp`

Moves an app to a device; done gets the reply text, or an empty
text and the error.

```foundation
fn MoveApp(self, deviceId String, appId String, $done fn(String, String) void) void
```

###### `MoveApps`

Moves apps to a device one after the other.

```foundation
fn MoveApps(self, deviceId String, appIds List) void
```

###### `OnAppDragged`

Calls a handler with the device id, app id, state, mode, output, side
and position of an app dragged towards a device.

```foundation
fn OnAppDragged(self, $handler fn(NearbyAppDrag) void) void
```

###### `OnChanged`

Calls a handler whenever the devices or the settings change.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `OnClipboardReceived`

Calls a handler with text a device put on the shared clipboard and
the id of the device.

```foundation
fn OnClipboardReceived(self, $handler fn(String, String) void) void
```

###### `OnConversationsChanged`

Calls a handler with the id of a device whose conversations changed.

```foundation
fn OnConversationsChanged(self, $handler fn(String) void) void
```

###### `OnDeviceChanged`

Calls a handler with the id of a device that changed.

```foundation
fn OnDeviceChanged(self, $handler fn(String) void) void
```

###### `OnEdgePressing`

Calls a handler while the pointer presses on the edge to a device.

```foundation
fn OnEdgePressing(self, $handler fn(NearbyEdgePress) void) void
```

###### `OnEdgePushed`

Calls a handler with the output, side, position and length of an
edge the pointer pushed through.

```foundation
fn OnEdgePushed(self, $handler fn(String, String, f64, f64) void) void
```

###### `OnMediaChanged`

Calls a handler with the id of a device whose media changed.

```foundation
fn OnMediaChanged(self, $handler fn(String) void) void
```

###### `OnNotificationsChanged`

Calls a handler with the id of a device whose notifications changed.

```foundation
fn OnNotificationsChanged(self, $handler fn(String) void) void
```

###### `OnPairRequested`

Calls a handler with the id, name and code of a device that asks to
pair.

```foundation
fn OnPairRequested(self, $handler fn(String, String, String) void) void
```

###### `OnReceivedFilesChanged`

Calls a handler when the received files change.

```foundation
fn OnReceivedFilesChanged(self, $handler fn() void) void
```

###### `OnTransferFinished`

Calls a handler with the id, outcome and detail of a finished
transfer.

```foundation
fn OnTransferFinished(self, $handler fn(String, bool, String) void) void
```

###### `OnTransferProgress`

Calls a handler with the id, bytes done and bytes in all of a
transfer.

```foundation
fn OnTransferProgress(self, $handler fn(String, i64, i64) void) void
```

###### `OnTransferRequested`

Calls a handler with the batch id, device id, summary and size of
files a device wants to send.

```foundation
fn OnTransferRequested(self, $handler fn(String, String, String, i64) void) void
```

###### `OnTransferStarted`

Calls a handler with the transfer id, device id, name, size and
direction of a transfer that started.

```foundation
fn OnTransferStarted(self, $handler fn(String, String, String, i64, bool) void) void
```

###### `PlaceInput`

Places the edge to a device on an output; done gets an empty text or
the error.

```foundation
fn PlaceInput(self, id String, output String, side String, start i32, end i32, $done fn(String) void) void
```

###### `ReceiveFolder`

Returns the folder received files go to.

```foundation
fn ReceiveFolder(self) String
```

###### `Receivers`

Returns the devices files can be sent to.

```foundation
fn Receivers(self) Vec<NearbyDevice>
```

###### `Refresh`

Reads the devices and the settings of the service again.

```foundation
fn Refresh(self) void
```

###### `RemoveInput`

Removes the edge to a device; done gets an empty text or the error.

```foundation
fn RemoveInput(self, id String, $done fn(String) void) void
```

###### `RunCommandsAllowed`

Tells whether paired devices may run commands here.

```foundation
fn RunCommandsAllowed(self) bool
```

###### `Running`

Tells whether the service runs.

```foundation
fn Running(self) bool
```

###### `Scan`

Looks for devices nearby.

```foundation
fn Scan(self) void
```

###### `SendClipboard`

Puts text on the clipboard of the paired devices.

```foundation
fn SendClipboard(self, value String) void
```

###### `SetActive`

Tells the service whether someone uses this device.

```foundation
fn SetActive(self, active bool) void
```

###### `SetServiceProperty`

Sets a property of the service, then reads the state again; done
gets an empty text or the error.

```foundation
fn SetServiceProperty(self, property String, value Variant, $done fn(String) void) void
```

###### `ShareFiles`

Shares files with a device; done gets the transfer id, or an empty
text and the error.

```foundation
fn ShareFiles(self, id String, uris List, $done fn(String, String) void) void
```

###### `SignedIn`

Tells whether an account is signed in.

```foundation
fn SignedIn(self) bool
```

###### `Simple`

Calls a method without a reply, logs a failure and reads the state
again soon; done runs when the call is over.

```foundation
fn Simple(self, method String, parameters Variant, $done fn() void) void
```

###### `Start`

Starts the service when it can be started and reads its state.

```foundation
fn Start(self) void
```

###### `UsableDevices`

Returns the paired devices that can be reached.

```foundation
fn UsableDevices(self) Vec<NearbyDevice>
```

###### `Visibility`

Returns the visibility mode.

```foundation
fn Visibility(self) String
```

###### `VisibilityStatus`

Returns the visibility mode in a few words, with the minutes left
while everyone sees this device.

```foundation
fn VisibilityStatus(self) String
```

###### `VisibleUntil`

Returns when everyone stops seeing this device, in seconds since
1970, or 0.

```foundation
fn VisibleUntil(self) i64
```

#### `NearbyDevice`

Holds what the nearby service reports about one device.

```foundation
struct NearbyDevice
```

Implements: `Cloner<NearbyDevice>`.

Fields:

- `Id String`

  Holds the id the service gives the device.
- `Name String`

  Holds the name shown for the device.
- `DeviceType String`

  Holds phone, tablet, laptop or desktop.
- `IconName String`

  Holds the symbolic icon of the device.
- `Reachable bool`

  Tells whether the device can be reached now.
- `Paired bool`

  Tells whether the device is paired.
- `PairState String`

  Holds none, incoming or requested.
- `Verification String`

  Holds the code both sides show while pairing.
- `Battery i32`

  Holds the battery level in percent, or -1 when unknown.
- `Charging bool`

  Tells whether the device charges.
- `InUse bool`

  Tells whether someone uses the device now.
- `ActiveAt i64`

  Holds when the device was last used, in seconds since 1970.
- `AlwaysAllowFiles bool`

  Tells whether files from the device are taken without asking.
- `Address String`

  Holds the network or Bluetooth address of the device.
- `Plugins List`

  Holds the features the device offers.
- `SupportsSms bool`

  Tells whether the device sends and receives text messages.
- `SupportsFind bool`

  Tells whether the device can be made to ring.
- `SupportsMedia bool`

  Tells whether the device shares media controls.
- `SupportsSintyAi bool`

  Tells whether the device can ask Sinty AI.
- `CanShowDesktopOn bool`

  Tells whether this desktop can be shown on the device.
- `CanShowDesktopOf bool`

  Tells whether the desktop of the device can be shown here.
- `ShowingDesktopOf bool`

  Tells whether the desktop of the device is shown here now.
- `HasConversations bool`

  Tells whether the device has message conversations.
- `CanShareInput bool`

  Tells whether keyboard and pointer can be shared with the device.
- `CanMoveApps bool`

  Tells whether apps can be moved to the device.
- `CanShowApps bool`

  Tells whether apps can be shown on the device.
- `InputOutput String`

  Holds the output whose edge leads to the device.
- `InputSide String`

  Holds the side of that output.
- `InputStart i32`

  Holds where the shared edge starts.
- `InputEnd i32`

  Holds where the shared edge ends.
- `InputState String`

  Holds the state of the shared input.
- `NotificationCount i32`

  Holds how many notifications the device shows.
- `Relayed bool`

  Tells whether the device is reached over the internet.
- `CanReceive bool`

  Tells whether the device takes files without pairing.
- `Protocol String`

  Holds the protocol the device speaks.

##### Methods

###### `BatteryIcon`

Returns the battery icon of the device.

```foundation
fn BatteryIcon(self) String
```

###### `CanSendTo`

Tells whether files can be sent to the device.

```foundation
fn CanSendTo(self) bool
```

###### `Clone`

Returns a separate copy of the device.

```foundation
fn Clone(self) NearbyDevice
```

###### `FullIconName`

Returns the full color icon of the device.

```foundation
fn FullIconName(self) String
```

###### `HasPlugin`

Tells whether the device offers a feature.

```foundation
fn HasPlugin(self, plugin String) bool
```

###### `IsComputer`

Tells whether the device is a computer rather than a phone or tablet.

```foundation
fn IsComputer(self) bool
```

###### `Pairable`

Tells whether the device can be paired.

```foundation
fn Pairable(self) bool
```

###### `Placed`

Tells whether the device has a shared edge on an output.

```foundation
fn Placed(self) bool
```

###### `ProtocolName`

Returns the name of the protocol the device speaks.

```foundation
fn ProtocolName(self) String
```

###### `StatusText`

Returns the state of the device in a few words.

```foundation
fn StatusText(self) String
```

###### `TakesApps`

Tells whether apps can go to the device.

```foundation
fn TakesApps(self) bool
```

###### `Usable`

Tells whether the device is paired and reachable.

```foundation
fn Usable(self) bool
```

#### `NearbyEdgePress`

Holds a press of the pointer on the edge to a device.

```foundation
struct NearbyEdgePress
```

Fields:

- `DeviceId String`

  Holds the id of the device.
- `Name String`

  Holds the name of the device.
- `Output String`

  Holds the output the edge is on.
- `Side String`

  Holds the side of the output.
- `Position f64`

  Holds the position along the side.
- `Progress f64`

  Holds how far the press went, from 0 to 1.

#### `NightLightManager`

Keeps night light for the whole process: reads the settings and the
schedule, follows the sun when asked, and pushes the colour temperature
to a backend, easing between on and off.

```foundation
struct NightLightManager
```

##### Methods

###### `ConnectChanged`

Calls handler whenever night light turns on or off or changes
temperature.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Enabled`

Tells whether night light shows now.

```foundation
fn Enabled(self) bool
```

###### `FromKey`

Names the setting that holds the start of the night.

```foundation
fn FromKey(self) String
```

###### `HasLocation`

Tells whether a position for the sun schedule is known.

```foundation
fn HasLocation(self) bool
```

###### `Latitude`

Returns the latitude of the sun schedule.

```foundation
fn Latitude(self) f64
```

###### `Longitude`

Returns the longitude of the sun schedule.

```foundation
fn Longitude(self) f64
```

###### `Refresh`

Reads the settings and the schedule again and applies them.

```foundation
fn Refresh(self) void
```

###### `SetAdaptive`

Turns the schedule on or off.

```foundation
fn SetAdaptive(self, adaptive bool) void
```

###### `SetBackend`

Hands the temperatures to a backend; it gets the maximum to reset.
Setting one applies the current state to it.

```foundation
fn SetBackend(self, $push fn(i32) void) void
```

###### `SetEase`

Eases transitions along a motion curve instead of linearly.

```foundation
fn SetEase(self, curve Curve) void
```

###### `SetLocation`

Uses a position for the sun schedule.

```foundation
fn SetLocation(self, latitude f64, longitude f64, source String) void
```

###### `SetScheduleFrom`

Sets the start of the night, as HH:MM.

```foundation
fn SetScheduleFrom(self, clock String) void
```

###### `SetScheduleTo`

Sets the end of the night, as HH:MM.

```foundation
fn SetScheduleTo(self, clock String) void
```

###### `SetTemperature`

Sets the night colour temperature, kept inside the range.

```foundation
fn SetTemperature(self, kelvin i32) void
```

###### `SetTransitionMs`

Sets how long switching on or off eases, in milliseconds.

```foundation
fn SetTransitionMs(self, milliseconds u32) void
```

###### `ShownTemperature`

Returns the temperature the backend shows now.

```foundation
fn ShownTemperature(self) i32
```

###### `SunSource`

Names where the sun schedule takes the position from: location,
timezone or an empty text.

```foundation
fn SunSource(self) String
```

###### `ToKey`

Names the setting that holds the end of the night.

```foundation
fn ToKey(self) String
```

###### `Toggle`

Flips the saved switch, as the quick setting does.

```foundation
fn Toggle(self) void
```

###### `TransitionMs`

Returns how long switching on or off eases, in milliseconds.

```foundation
fn TransitionMs(self) u32
```

#### `NightLightPlan`

Holds what night light should show now, as the settings say.

```foundation
struct NightLightPlan
```

Fields:

- `Active bool`

  Tells whether night light is on now.
- `Temperature i32`

  Holds the temperature to show, neutral when off.
- `NightTemperature i32`

  Holds the temperature chosen for the night.
- `Adaptive bool`

  Tells whether night light follows a schedule.
- `RecheckSeconds i32`

  Holds the seconds until the plan must be read again, 0 when it
  does not change by itself.

#### `NowPlaying`

Describes what a media player plays.

```foundation
struct NowPlaying
```

Fields:

- `Player String`

  Holds the bus name of the player, or an empty text when none plays.
- `AppId String`

  Holds the desktop entry of the player.
- `Title String`

  Holds the title of the track.
- `Artist String`

  Holds the artists, joined by commas.
- `Playing bool`

  Tells whether the player is playing.
- `LengthMicroseconds i64`

  Holds the length of the track in microseconds, or 0.
- `PositionMicroseconds i64`

  Holds the position read from the player in microseconds.
- `SampledMicroseconds i64`

  Holds the monotonic time the position was read at.
- `ArtUrl String`

  Holds the address of the cover art, or an empty text.

##### Methods

###### `Active`

Tells whether a player is followed.

```foundation
fn Active(self) bool
```

###### `Differs`

Tells whether another reading shows a different track or state.

```foundation
fn Differs(self, other NowPlaying) bool
```

###### `Position`

Returns the position now, moving on while the track plays.

```foundation
fn Position(self) i64
```

#### `NowPlayingCache`

Follows the media player the shell shows: what it plays, its cover and
where the track is.

```foundation
struct NowPlayingCache
```

Fields:

- `State *void`

##### Methods

###### `Active`

Tells whether a player is followed.

```foundation
fn Active(self) bool
```

###### `AppId`

Returns the desktop entry of the player.

```foundation
fn AppId(self) String
```

###### `Artist`

Returns the artists of the track, joined by commas.

```foundation
fn Artist(self) String
```

###### `ConnectChanged`

Calls handler whenever what plays changes.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `CoverPath`

Returns the cached cover file, or "" without a cover.

```foundation
fn CoverPath(self) String
```

###### `CoverSerial`

Counts the covers loaded so far, so views can tell a new cover from
the same path.

```foundation
fn CoverSerial(self) u32
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `LengthUs`

Returns the length of the track in microseconds, or 0.

```foundation
fn LengthUs(self) i64
```

###### `Next`

Skips to the next track.

```foundation
fn Next(self) void
```

###### `PlayPause`

Toggles playback.

```foundation
fn PlayPause(self) void
```

###### `Playing`

Tells whether the player is playing.

```foundation
fn Playing(self) bool
```

###### `PositionUs`

Returns where the track is now in microseconds.

```foundation
fn PositionUs(self) i64
```

###### `Previous`

Goes back to the previous track.

```foundation
fn Previous(self) void
```

###### `Title`

Returns the title of the track.

```foundation
fn Title(self) String
```

#### `OrganizationState`

Describes the organization that manages this device.

```foundation
struct OrganizationState
```

Fields:

- `Available bool`

  Tells whether the agent is installed.
- `Enrolled bool`

  Tells whether the device is enrolled.
- `Server String`

  Holds the address of the management server.
- `Device String`

  Holds the device name the server knows.
- `Group String`

  Holds the group the device belongs to.

#### `PermissionEntry`

Holds the values one app has for a permission entry.

```foundation
struct PermissionEntry
```

Fields:

- `AppId String`

  Holds the app id.
- `Values List`

  Holds the values, such as yes or no.

##### Methods

###### `Allowed`

Tells whether the entry grants the permission.

```foundation
fn Allowed(self) bool
```

###### `First`

Returns the first value, or an empty text.

```foundation
fn First(self) String
```

#### `PolicyValues`

Holds the text values of a policy, key by key.

```foundation
struct PolicyValues
```

Fields:

- `Keys List`

  Holds the keys, in file order.
- `Values List`

  Holds the value of each key.

#### `PowerActions`

Suspends the machine and locks the screen, through the suspend backend
power.conf chooses.

```foundation
struct PowerActions
```

Fields:

- `State *void`

  Holds the state object.

##### Methods

###### `CanSuspend`

Tells whether the machine can suspend.

```foundation
fn CanSuspend(self) bool
```

###### `ConnectAboutToSuspend`

Calls handler just before the machine suspends.

```foundation
fn ConnectAboutToSuspend(self, $handler fn() void) i32
```

###### `ConnectCanSuspendChanged`

Calls handler when CanSuspend changes.

```foundation
fn ConnectCanSuspendChanged(self, $handler fn() void) i32
```

###### `DisconnectAboutToSuspend`

Disconnects a handler ConnectAboutToSuspend returned.

```foundation
fn DisconnectAboutToSuspend(self, id i32) void
```

###### `DisconnectCanSuspendChanged`

Disconnects a handler ConnectCanSuspendChanged returned.

```foundation
fn DisconnectCanSuspendChanged(self, id i32) void
```

###### `LockScreen`

Locks the screen.

```foundation
fn LockScreen(self) void
```

###### `Resolve`

Finds the suspend backend, then calls done.

```foundation
fn Resolve(self, $done fn() void) void
```

###### `Suspend`

Locks the screen when power.conf asks, then suspends; done gets an
empty text or the error.

```foundation
fn Suspend(self, $done fn(String) void) void
```

###### `SuspendBackendName`

Names the suspend backend in use, or an empty text when none is.

```foundation
fn SuspendBackendName(self) String
```

#### `PowerManager`

Follows the UPower display device: the charge, the charging state and the
icon the shell shows for the batteries.

```foundation
struct PowerManager
```

Fields:

- `State *void`

  Holds the state object.

##### Methods

###### `ConnectStateChanged`

Calls handler after every change of the state.

```foundation
fn ConnectStateChanged(self, $handler fn() void) i32
```

###### `DisconnectStateChanged`

Disconnects a handler ConnectStateChanged returned.

```foundation
fn DisconnectStateChanged(self, id i32) void
```

###### `IconName`

Returns the symbolic icon of the batteries.

```foundation
fn IconName(self) String
```

###### `IsCharging`

Tells whether the batteries charge.

```foundation
fn IsCharging(self) bool
```

###### `IsPresent`

Tells whether a battery or UPS is present.

```foundation
fn IsPresent(self) bool
```

###### `Percentage`

Returns the charge in percent.

```foundation
fn Percentage(self) f64
```

###### `TimeToEmpty`

Returns the seconds left on battery, 0 when unknown.

```foundation
fn TimeToEmpty(self) i64
```

###### `TimeToFull`

Returns the seconds to a full charge, 0 when unknown.

```foundation
fn TimeToFull(self) i64
```

#### `PowerProfileState`

Holds the power profile and the daemon that serves it.

```foundation
struct PowerProfileState
```

Fields:

- `Available bool`

  Tells whether a power profiles daemon answered.
- `ActiveProfile String`

  Holds the active profile: power-saver, balanced or performance.
- `ServiceName String`

  Holds the bus name of the daemon that answered, or an empty text.

#### `PowerProfilesManager`

Follows the active power profile of whichever power profiles daemon
runs, and sets it.

```foundation
struct PowerProfilesManager
```

##### Methods

###### `ActiveProfile`

Returns the active profile: power-saver, balanced or performance.

```foundation
fn ActiveProfile(self) String
```

###### `Available`

Tells whether a power profiles daemon answers.

```foundation
fn Available(self) bool
```

###### `ConnectProfileChanged`

Calls handler whenever the active profile changes; returns an id for DisconnectProfileChanged.

```foundation
fn ConnectProfileChanged(self, $handler fn() void) i32
```

###### `DisconnectProfileChanged`

Removes a handler added with ConnectProfileChanged.

```foundation
fn DisconnectProfileChanged(self, id i32) void
```

###### `OnProfileChanged`

Calls a handler whenever the profile or the availability changes.

```foundation
fn OnProfileChanged(self, $handler fn() void) void
```

###### `ServiceName`

Returns the bus name of the daemon in use, or an empty text.

```foundation
fn ServiceName(self) String
```

###### `SetProfile`

Sets the active profile; on failure the real profile is read back.

```foundation
fn SetProfile(self, profile String) void
```

#### `PowerState`

Holds the battery state the panel shows.

```foundation
struct PowerState
```

Fields:

- `Percentage f64`

  Holds the charge in percent.
- `IsCharging bool`

  Tells whether the batteries charge.
- `IsPresent bool`

  Tells whether a battery or UPS is present.
- `IconName String`

  Holds the symbolic icon.
- `TimeToEmpty i64`

  Holds the seconds left on battery, 0 when unknown.
- `TimeToFull i64`

  Holds the seconds to a full charge, 0 when unknown.

#### `PrivacyLease`

A permission granted for a limited time.

```foundation
struct PrivacyLease
```

Implements: `Cloner<PrivacyLease>`.

Fields:

- `AppId String`
- `Category String`
- `Kind LeaseKind`
- `Granted i64`
- `Until i64`
- `Used bool`

##### Methods

###### `Clone`

```foundation
fn Clone(self) PrivacyLease
```

###### `Detail`

Describes how long the permission lasts.

```foundation
fn Detail(self) String
```

#### `Remote`

Addresses one interface of one object on a bus.

```foundation
struct Remote
```

Fields:

- `Name String`

  Holds the bus name of the service.
- `Path String`

  Holds the object path.
- `Interface String`

  Holds the interface name.

#### `RemovableMedium`

A removable drive that holds a volume the user may open or eject.

```foundation
struct RemovableMedium
```

Implements: `Cloner<RemovableMedium>`.

Fields:

- `Drive String`

  Holds the UDisks2 path of the drive.
- `Title String`

  Holds the volume label, or the vendor and model; "" when unknown.
- `IconName String`

  Holds the full color icon name.
- `SymbolicIcon String`

  Holds the symbolic icon name.
- `MountPoint String`

  Holds where the first volume is mounted, or "".
- `Size u64`

  Holds the size in bytes.
- `Free u64`

  Holds the free bytes, when HasUsage.
- `HasUsage bool`

  Tells whether Size and Free come from the mounted filesystem.
- `Busy bool`

  Tells whether it is being ejected.
- `Problem EjectProblem`

  Holds why the last eject failed.

##### Methods

###### `Clone`

Returns a separate copy.

```foundation
fn Clone(self) RemovableMedium
```

###### `Mounted`

Tells whether a volume of it is mounted.

```foundation
fn Mounted(self) bool
```

###### `UsedFraction`

Returns the used share of the filesystem, from 0 to 1.

```foundation
fn UsedFraction(self) f64
```

#### `RemovableMonitor`

Follows the removable media of the system through UDisks2.

```foundation
struct RemovableMonitor
```

##### Methods

###### `AnyMounted`

Tells whether a volume of any medium is mounted.

```foundation
fn AnyMounted(self) bool
```

###### `Disconnect`

Stops a handler added with OnChanged.

```foundation
fn Disconnect(self, id i32) void
```

###### `Eject`

Ejects a medium, unless it is being ejected already.

```foundation
fn Eject(self, drive String) void
```

###### `Media`

Lists the media, with the usage of mounted ones.

```foundation
fn Media(self) Vec<RemovableMedium>
```

###### `OnChanged`

Runs handler after the media change, and returns an id for
Disconnect.

```foundation
fn OnChanged(self, $handler fn() void) i32
```

#### `ResourceMonitor`

Watches memory and processor use and raises an alert when either stays
high.

```foundation
struct ResourceMonitor
```

Fields:

- `State *void`

##### Methods

###### `ConnectAlert`

Calls a handler with the summary, body and icon of each alert.

```foundation
fn ConnectAlert(self, $handler fn(String, String, String) void) i32
```

###### `DisconnectAlert`

Removes a handler added with ConnectAlert.

```foundation
fn DisconnectAlert(self, id i32) void
```

###### `Start`

Starts checking every few seconds.

```foundation
fn Start(self) void
```

###### `Stop`

Stops checking.

```foundation
fn Stop(self) void
```

#### `SecurityAttr`

Describes one host security attribute fwupd checks, such as Secure
Boot or the IOMMU.

```foundation
struct SecurityAttr
```

Implements: `Cloner<SecurityAttr>`.

Fields:

- `AppstreamId String`

  Holds the AppStream id, such as org.fwupd.hsi.Iommu.
- `Name String`

  Holds the name fwupd gives.
- `Summary String`

  Holds the summary fwupd gives.
- `Description String`

  Holds the description fwupd gives, as markup.
- `Level u32`

  Holds the HSI level it belongs to.
- `Result u32`

  Holds the fwupd result code.
- `Flags u64`

  Holds the fwupd attribute flags.

##### Methods

###### `Advice`

Returns who can fix a failing attribute, or an empty text.

```foundation
fn Advice(self) String
```

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) SecurityAttr
```

###### `Explanation`

Returns why the attribute matters.

```foundation
fn Explanation(self) String
```

###### `Failing`

Tells whether the check failed and matters.

```foundation
fn Failing(self) bool
```

###### `Obsoleted`

Tells whether a better attribute replaces this one.

```foundation
fn Obsoleted(self) bool
```

###### `ResultText`

Returns what is wrong, in a few words.

```foundation
fn ResultText(self) String
```

###### `Success`

Tells whether the check passed.

```foundation
fn Success(self) bool
```

###### `Title`

Returns the title to show.

```foundation
fn Title(self) String
```

#### `SessionManager`

Locks, ends and powers off the session of the user.

```foundation
struct SessionManager
```

##### Methods

###### `ConnectLockedChanged`

Calls handler whenever the lock screen starts or ends.

```foundation
fn ConnectLockedChanged(self, $handler fn() void) i32
```

###### `ConnectSessionEnding`

Calls handler right before the session ends, so listeners can save
what they need; handlers run synchronously.

```foundation
fn ConnectSessionEnding(self, $handler fn() void) i32
```

###### `DisconnectLockedChanged`

Removes a handler added with ConnectLockedChanged.

```foundation
fn DisconnectLockedChanged(self, id i32) void
```

###### `DisconnectSessionEnding`

Removes a handler added with ConnectSessionEnding.

```foundation
fn DisconnectSessionEnding(self, id i32) void
```

###### `LockScreen`

Locks the screen with the Singularity lock screen, else the login
manager, the screen saver or a known external locker.

```foundation
fn LockScreen(self) void
```

###### `Lockdown`

Drops the quick unlock and locks the screen, so only the password
opens it again.

```foundation
fn Lockdown(self) void
```

###### `Locked`

Tells whether the Singularity lock screen this process started runs.

```foundation
fn Locked(self) bool
```

###### `LockscreenPid`

Returns the process id of the running lock screen, or 0.

```foundation
fn LockscreenPid(self) i32
```

###### `Logout`

Ends the session through the login manager.

```foundation
fn Logout(self) void
```

###### `Reboot`

Restarts the machine, as Shutdown does.

```foundation
fn Reboot(self) void
```

###### `Shutdown`

Powers the machine off: through the session broker on Sinty OS,
else the login manager.

```foundation
fn Shutdown(self) void
```

###### `Suspend`

Suspends the machine through the login manager.

```foundation
fn Suspend(self) void
```

#### `SinkInput`

Describes a stream an app plays.

```foundation
struct SinkInput
```

Implements: `Cloner<SinkInput>`.

Fields:

- `Index u32`

  Holds the PulseAudio index.
- `Name String`

  Holds the stream name.
- `AppName String`

  Holds the name of the app.
- `IconName String`

  Names the icon of the app.
- `Volume f64`

  Holds the volume in percent.
- `IsMuted bool`

  Tells whether the stream is muted.
- `Pid i32`

  Holds the process id of the app, or 0.
- `Binary String`

  Holds the program of the app, or an empty text.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) SinkInput
```

#### `StreamingOffer`

One supported way to watch a title.

```foundation
struct StreamingOffer
```

Implements: `Cloner<StreamingOffer>`.

Fields:

- `Platform String`

  Catalog identifier of the provider.
- `Url String`

  Unverified link returned by the backend.
- `Logo String`

  Provider artwork.

##### Methods

###### `Clone`

Copies the offer.

```foundation
fn Clone(self) StreamingOffer
```

###### `Link`

Returns a validated link or the landing page.

```foundation
fn Link(self) String
```

#### `StreamingPlatform`

Identifies a streaming service and its installed web app.

```foundation
struct StreamingPlatform
```

Fields:

- `Id String`

  Stable identifier used in the viewing history.
- `Name String`

  Service display name.
- `Home String`

  Landing page for titles without a supported deep link.

##### Methods

###### `AppId`

Returns the desktop app identifier registered by the browser.

```foundation
fn AppId(self) String
```

###### `Installed`

Reports whether the user installed this service as an app.

```foundation
fn Installed(self) bool
```

###### `Serves`

Checks the scheme and exact DNS suffix before following a provider link.

```foundation
fn Serves(self, url String) bool
```

#### `StreamingRegion`

Locale sent to the streaming catalog.

```foundation
struct StreamingRegion
```

Fields:

- `Country String`

  ISO country code.
- `Language String`

  ISO language code.

#### `StreamingTitle`

Movie or series from the featured catalog or watch history.

```foundation
struct StreamingTitle
```

Implements: `Cloner<StreamingTitle>`.

Fields:

- `Id String`

  Backend-qualified title identifier.
- `Series bool`

  True for a series.
- `Name String`

  Localized title and synopsis.
- `Overview String`

  Plain-text synopsis.
- `Backdrop String`

  Hero image URL.
- `Poster String`

  Portrait poster URL.
- `Year i64`

  Original release year.
- `Offers Vec<StreamingOffer>`

  Streaming offers, excluding rentals and purchases.
- `LastPlatform String`

  Most recently used platform, empty outside history.
- `Opened i64`

  Last time opened in Unix seconds.

##### Methods

###### `Clone`

Copies the title and its offers.

```foundation
fn Clone(self) StreamingTitle
```

###### `Offer`

Returns the offer for a service, or an installed service by preference.

```foundation
fn Offer(self, id String) Option<StreamingOffer>
```

#### `StreamsFound`

Tells whether streams of a process were found and whether all of them
are muted.

```foundation
struct StreamsFound
```

Fields:

- `Found bool`

  Tells whether any stream matched.
- `Muted bool`

  Tells whether every matching stream is muted.

#### `SunPlace`

Holds where the sun schedule takes the position from.

```foundation
struct SunPlace
```

Fields:

- `Known bool`

  Tells whether a position is known.
- `Latitude f64`

  Holds the latitude.
- `Longitude f64`

  Holds the longitude.
- `Source String`

  Names the source: location, timezone or an empty text.

#### `TimedateState`

Holds the clock settings of timedated.

```foundation
struct TimedateState
```

Fields:

- `Timezone String`

  Holds the time zone id, such as Europe/Rome.
- `NtpActive bool`

  Tells whether the clock follows network time.
- `LocalRtc bool`

  Tells whether the hardware clock keeps local time.

#### `UDisksObjects`

The objects UDisks2 exported when they were read, with their interfaces
and properties.

```foundation
struct UDisksObjects
```

##### Methods

###### `BlockForDrive`

Returns the whole-disk block device of a drive, or "".

```foundation
fn BlockForDrive(self, drive String) String
```

###### `Cleartext`

Returns the unlocked device of an encrypted one, or "".

```foundation
fn Cleartext(self, encrypted String) String
```

###### `Device`

Returns the device file of a block device, preferring its stable name.

```foundation
fn Device(self, path String) String
```

###### `Drives`

Lists the drives in their sort order.

```foundation
fn Drives(self) List
```

###### `Flag`

Returns a boolean property, or false.

```foundation
fn Flag(self, path String, iface String, name String) bool
```

###### `Has`

Tells whether the object at path has an interface.

```foundation
fn Has(self, path String, iface String) bool
```

###### `MountPoints`

Lists where a filesystem is mounted.

```foundation
fn MountPoints(self, path String) List
```

###### `Partitions`

Lists the partitions of a partition table.

```foundation
fn Partitions(self, table String) List
```

###### `Paths`

Lists the paths of every object.

```foundation
fn Paths(self) List
```

###### `Property`

Returns a property of an interface, if it is there.

```foundation
fn Property(self, path String, iface String, name String) Option<Variant>
```

###### `Text`

Returns a string, object path or byte string property, or "".

```foundation
fn Text(self, path String, iface String, name String) String
```

###### `Unsigned`

Returns an integer property as an unsigned number, or 0.

```foundation
fn Unsigned(self, path String, iface String, name String) u64
```

#### `UDisksWatch`

Follows UDisks2 objects coming, going and changing.

```foundation
struct UDisksWatch
```

Fields:

- `State Object`

  Holds the state of the watch.

##### Methods

###### `Stop`

Stops the watch.

```foundation
fn Stop(self) void
```

#### `UpdateHistoryEntry`

Describes one entry of an update history: a system update, a package
transaction or a firmware update.

```foundation
struct UpdateHistoryEntry
```

Implements: `Cloner<UpdateHistoryEntry>`.

Fields:

- `Title String`

  Holds what happened, ready to show.
- `Detail String`

  Holds the details, such as the version or the packages.
- `Time i64`

  Holds the time in seconds since 1970, 0 when unknown.
- `Success bool`

  Tells whether the update went in.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) UpdateHistoryEntry
```

#### `UpdatePackage`

Describes one package an update brings.

```foundation
struct UpdatePackage
```

Implements: `Cloner<UpdatePackage>`.

Fields:

- `Name String`

  Holds the package name.
- `Version String`

  Holds the version.
- `Summary String`

  Holds a one-line summary.
- `Security bool`

  Tells whether it fixes a security problem.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) UpdatePackage
```

#### `UpdateProvider`

Follows the update service of the system: an atomic image provider on
D-Bus, the updated daemon, PackageKit or none. Get it with
UpdateProviderDefault.

```foundation
struct UpdateProvider
```

##### Methods

###### `ApplyLive`

Applies a ready image update without a restart, when LiveClass
allows it.

```foundation
fn ApplyLive(self, $done fn(String) void) void
```

###### `AutomaticDownload`

Reads whether the system downloads updates on its own; done gets the
setting, or none and the error.

```foundation
fn AutomaticDownload(self, $done fn(Option<bool>, String) void) void
```

###### `AvailableVersion`

Returns the version on offer.

```foundation
fn AvailableVersion(self) String
```

###### `CanCancel`

Tells whether a running download can be stopped.

```foundation
fn CanCancel(self) bool
```

###### `CanDownload`

Tells whether downloading is a step of its own.

```foundation
fn CanDownload(self) bool
```

###### `CanSchedule`

Tells whether an update can be set to apply at the next restart.

```foundation
fn CanSchedule(self) bool
```

###### `CanUnschedule`

Tells whether a scheduled update can be put off.

```foundation
fn CanUnschedule(self) bool
```

###### `CancelDownload`

Stops a running download.

```foundation
fn CancelDownload(self, $done fn(String) void) void
```

###### `Check`

Looks for updates; done gets an empty text or the error.

```foundation
fn Check(self, $done fn(String) void) void
```

###### `ConnectChanged`

Calls a handler whenever anything the provider reports changes,
until DisconnectChanged runs with the returned id.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `CurrentVersion`

Returns the running version.

```foundation
fn CurrentVersion(self) String
```

###### `Description`

Says how the system is updated.

```foundation
fn Description(self) String
```

###### `DisconnectChanged`

Stops a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Download`

Fetches the update on offer; done gets an empty text or the error.

```foundation
fn Download(self, $done fn(String) void) void
```

###### `DownloadSize`

Returns the download size in bytes.

```foundation
fn DownloadSize(self) u64
```

###### `HasHistory`

Tells whether the provider keeps a history.

```foundation
fn HasHistory(self) bool
```

###### `HeldUntil`

Returns until when the update is held, in seconds since 1970.

```foundation
fn HeldUntil(self) i64
```

###### `History`

Lists the updates done, newest first; done gets the list and an
empty text, or the error.

```foundation
fn History(self, $done fn(Vec<UpdateHistoryEntry>, String) void) void
```

###### `Kind`

Names the backend: atomic, image, packagekit or none.

```foundation
fn Kind(self) String
```

###### `LastCheck`

Returns the last check in seconds since 1970, 0 when never.

```foundation
fn LastCheck(self) i64
```

###### `LastError`

Returns the last error.

```foundation
fn LastError(self) String
```

###### `LiveClass`

Returns how a ready image update applies without a restart: silent,
reload or relogin; empty when it needs a restart.

```foundation
fn LiveClass(self) String
```

###### `Name`

Returns the name shown for what is updated.

```foundation
fn Name(self) String
```

###### `OnChanged`

Calls a handler whenever anything the provider reports changes.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `Packages`

Returns the packages the update brings.

```foundation
fn Packages(self) Vec<UpdatePackage>
```

###### `Progress`

Returns the progress from 0 to 1, or -1 when unknown.

```foundation
fn Progress(self) f64
```

###### `ReleaseNotes`

Returns the release notes.

```foundation
fn ReleaseNotes(self) String
```

###### `Schedule`

Sets the update to apply at the next restart.

```foundation
fn Schedule(self, $done fn(String) void) void
```

###### `SetAutomaticDownload`

Turns automatic downloads by the system on or off.

```foundation
fn SetAutomaticDownload(self, enabled bool, $done fn(String) void) void
```

###### `State`

Returns where the update stands.

```foundation
fn State(self) UpdateState
```

###### `SystemDownloads`

Tells whether the system itself downloads updates on its own.

```foundation
fn SystemDownloads(self) bool
```

###### `Unschedule`

Puts off a scheduled update.

```foundation
fn Unschedule(self, $done fn(String) void) void
```

#### `UsageEntry`

Describes the last time an app used a kind of access.

```foundation
struct UsageEntry
```

Fields:

- `AppId String`

  Holds the app id.
- `Category String`

  Holds the category name.
- `When i64`

  Holds the wall clock time in microseconds.

#### `UtilizationMonitor`

Measures processor, memory, swap, disk and file system use every few
seconds and reports each pass.

```foundation
struct UtilizationMonitor
```

Fields:

- `State *void`

##### Methods

###### `ConnectUpdated`

Calls handler after every pass.

```foundation
fn ConnectUpdated(self, $handler fn() void) i32
```

###### `CpuFraction`

Returns the busy share of all cores, or -1 until two samples exist.

```foundation
fn CpuFraction(self) f64
```

###### `DisconnectUpdated`

Removes a handler added with ConnectUpdated.

```foundation
fn DisconnectUpdated(self, id i32) void
```

###### `Disks`

Returns the disks of the last pass.

```foundation
fn Disks(self) own Queue<UtilizationReading>
```

###### `Filesystems`

Returns the file systems known so far.

```foundation
fn Filesystems(self) own Queue<CapacityReading>
```

###### `FsIntervalSeconds`

Returns the file system capacity poll period in seconds.

```foundation
fn FsIntervalSeconds(self) u32
```

###### `IntervalSeconds`

Returns the poll period in seconds.

```foundation
fn IntervalSeconds(self) u32
```

###### `MemoryFraction`

Returns the share of memory in use, or -1 before it was read.

```foundation
fn MemoryFraction(self) f64
```

###### `MemoryTotalBytes`

Returns the memory size in bytes.

```foundation
fn MemoryTotalBytes(self) u64
```

###### `MemoryUsedBytes`

Returns the memory in use in bytes.

```foundation
fn MemoryUsedBytes(self) u64
```

###### `PerCpu`

Returns the cores of the last pass.

```foundation
fn PerCpu(self) own Queue<UtilizationReading>
```

###### `Poll`

Runs one pass now.

```foundation
fn Poll(self) void
```

###### `ProcRoot`

Returns the root /proc is read from; empty means the real one.

```foundation
fn ProcRoot(self) String
```

###### `RefreshFilesystems`

Measures the file systems now instead of waiting for the next round.

```foundation
fn RefreshFilesystems(self) void
```

###### `Running`

Tells whether the monitor polls.

```foundation
fn Running(self) bool
```

###### `SetFsIntervalSeconds`

Sets the file system capacity poll period in seconds.

```foundation
fn SetFsIntervalSeconds(self, seconds u32) void
```

###### `SetIntervalSeconds`

Sets the poll period in seconds.

```foundation
fn SetIntervalSeconds(self, seconds u32) void
```

###### `SetProcRoot`

Reads /proc from another root, for tests.

```foundation
fn SetProcRoot(self, root String) void
```

###### `Start`

Starts polling; the first pass runs at once.

```foundation
fn Start(self) void
```

###### `Stop`

Stops polling and drops the file system probes in flight.

```foundation
fn Stop(self) void
```

###### `SwapFraction`

Returns the share of swap in use, or -1 without swap.

```foundation
fn SwapFraction(self) f64
```

#### `VoiceState`

Holds the selected voice modem and the call shown on the phone screen.

```foundation
struct VoiceState
```

Fields:

- `Modem String`

  Voice modem object path or an empty string when unavailable.
- `Path String`

  Current call object path or an empty string when idle.
- `Number String`

  Remote telephone number.
- `Incoming bool`

  Incoming direction reported by the modem.
- `State i32`

  ModemManager call state, zero when idle.
- `CanMute bool`

  Indicates whether the modem supports microphone mute.
- `Muted bool`

  Current microphone mute state.

### Enums

#### `AgoUnit`

Names the unit of a time since a use.

```foundation
enum AgoUnit
```

Variants:

- `Never`

  Not used, or the time is in the future.
- `JustNow`

  Less than a minute ago.
- `Minutes`

  Minutes ago.
- `Hours`

  Hours ago.
- `Days`

  Days ago.

#### `BrightnessMethod`

Tells how the brightness of a display is set.

```foundation
enum BrightnessMethod
```

Variants:

- `Backlight`

  The backlight of an internal panel.
- `Ddc`

  DDC/CI on an external monitor.
- `Software`

  A dimming layer drawn over the display.

#### `ColorBackend`

Names where color profiles are kept.

```foundation
enum ColorBackend
```

Variants:

- `Files`

  Profiles are plain files and assignments live in the settings.
- `Colord`

  colord keeps profiles and devices.

#### `CoverSource`

Names where the cover of a track comes from.

```foundation
enum CoverSource
```

Variants:

- `Missing`

  There is no cover.
- `Local`

  The cover is a local file, copied to the cache.
- `Remote`

  The cover must be fetched over the network with FetchCover.

#### `DeviceAnswer`

Names what an app was allowed for a device such as camera, microphone
or speakers.

```foundation
enum DeviceAnswer
```

Variants:

- `Allowed`

  Was allowed.
- `Refused`

  Was refused.
- `Unknown`

  Was never asked, or the store does not answer.

#### `DriveCondition`

How worn a drive is, as the disk health service judges it.

```foundation
enum DriveCondition
```

Variants:

- `Unknown`

  Not checked yet.
- `Good`

  No problems found.
- `Watch`

  A few errors, nothing to worry about yet.
- `Worn`

  Worn: the files should move to another drive.
- `Failing`

  Failing: the files should be copied now.

#### `EjectProblem`

Why ejecting a medium failed.

```foundation
enum EjectProblem
```

Variants:

- `None`
- `Busy`
- `NotAuthorized`
- `Failed`

#### `FirewallBackend`

Names the firewall serviceName the desktop drives.

```foundation
enum FirewallBackend
```

Variants:

- `Missing`

  No firewall serviceName.
- `Sinty`

  The Sinty firewall, dev.sinty.Firewall1.
- `Firewalld`

  firewalld.

#### `HomeDeviceKind`

Names what a home device is.

```foundation
enum HomeDeviceKind
```

Variants:

- `Light`

  Is a light.
- `Plug`

  Is a smart plug.
- `Thermostat`

  Is a thermostat.
- `Lock`

  Is a door lock.
- `Camera`

  Is a camera.
- `Cover`

  Is a blind or shutter.
- `Sensor`

  Is a sensor.
- `Speaker`

  Is a speaker.
- `Other`

  Is anything else.

#### `HubAccountKind`

Names what an account feeds into the hub.

```foundation
enum HubAccountKind
```

Variants:

- `Notifications`

  Notifications.
- `Messaging`

  Messaging.
- `TextMessages`

  Text messages.
- `Email`

  Mail.
- `Social`

  Social updates.
- `Calls`

  Calls.
- `Voicemail`

  Voicemail.

#### `HubItemKind`

Names what a hub item is.

```foundation
enum HubItemKind
```

Variants:

- `Email`

  A mail.
- `TextMessage`

  A text message.
- `Chat`

  A chat message.
- `Call`

  A call.
- `MissedCall`

  A missed call.
- `Voicemail`

  A voicemail.
- `Invite`

  A calendar invitation.
- `Social`

  A social update.
- `Notification`

  Any other notification.

#### `LeaseKind`

How long an app keeps a permission it was granted.

```foundation
enum LeaseKind
```

Variants:

- `Once`
- `Hour`
- `WhileOpen`
- `Always`

#### `ModemProblem`

Names why a modem call failed, so the interface can explain it.

```foundation
enum ModemProblem
```

Variants:

- `Unauthorized`

  The user did not give permission.
- `NotRegistered`

  No mobile network is registered.
- `IncorrectPassword`

  A code was wrong.
- `NoEsimChip`

  The eSIM chip did not answer.
- `NoEsimProfile`

  The eSIM profile is gone.
- `EsimActive`

  The eSIM profile is active and cannot be deleted.
- `InvalidActivationCode`

  The text is not an activation code.
- `ConfirmationNeeded`

  The carrier asks for a confirmation code.
- `InvalidName`

  The profile name is too long.
- `InvalidAccessPoint`

  The access point name is not valid.
- `ServiceMissing`

  The modem service does not run.
- `TimedOut`

  The modem took too long.
- `Other`

  Another error; its text is in the message.

#### `OrganizationProblem`

Names why the agent refused a request.

```foundation
enum OrganizationProblem
```

Variants:

- `NotAvailable`

  The agent is not installed.
- `Invalid`

  The request was malformed.
- `Refused`

  The organization did not accept the enrollment code.
- `Denied`

  The user may not change management.
- `Failed`

  Anything else.

#### `PermissionTable`

Names the permission store tables the desktop uses.

```foundation
enum PermissionTable
```

Variants:

- `Devices`

  Holds camera, microphone and speaker grants.
- `Location`

  Holds location grants.
- `Background`

  Holds background running grants.
- `Notifications`

  Holds notification grants.
- `Screencast`

  Holds screen cast grants.
- `RemoteDesktop`

  Holds remote desktop grants.
- `GlobalShortcuts`

  Holds global shortcut grants.
- `Screenshot`

  Holds screenshot grants.

#### `PrivacyCategory`

Names a kind of access the privacy page lists.

```foundation
enum PrivacyCategory
```

Variants:

- `Camera`

  Uses the camera.
- `Microphone`

  Uses the microphone.
- `Location`

  Reads the location.
- `Screenshot`

  Takes screenshots.
- `Screencast`

  Records or shares the screen.
- `Background`

  Runs in the background.
- `Autostart`

  Starts at login.
- `Shortcuts`

  Holds global shortcuts.
- `Notifications`

  Sends notifications.

#### `UpdateState`

Names where an update stands.

```foundation
enum UpdateState
```

Variants:

- `Unknown`

  Not known yet.
- `Idle`

  Nothing happening.
- `Checking`

  Looking for updates.
- `UpToDate`

  Nothing new.
- `Available`

  An update can be fetched.
- `Downloading`

  Fetching an update.
- `Ready`

  Fetched and ready to apply.
- `Scheduled`

  Set to apply at the next restart.
- `Failed`

  The last step failed.
- `Held`

  Held back by policy.

### Functions

#### `AcceptVoice`

Answers an incoming call.

```foundation
fn AcceptVoice(bus Bus, path String, $done fn(String) void) void
```

#### `AccountCalendarById`

Looks up an online calendar by its provider id.

```foundation
fn AccountCalendarById(provider String) Option<CalendarRemote>
```

#### `AccountCalendarDirectory`

Returns the event mirror directory for a valid account id.

```foundation
fn AccountCalendarDirectory(id String) String
```

#### `AccountCalendarItems`

Returns the events visible in the local mirror, including pending edits.

```foundation
fn AccountCalendarItems(remote CalendarRemote) Vec<CalendarItem>
```

#### `AccountCalendars`

Restores the collection list without contacting the account service.

```foundation
fn AccountCalendars(account String) Vec<CalendarRemote>
```

#### `AccountUserRemote`

Returns the address of one user object of the accounts service.

```foundation
fn AccountUserRemote(path String) Remote
```

#### `AccountsRemote`

Returns the address of the accounts service manager.

```foundation
fn AccountsRemote() Remote
```

#### `ActivateHomeScene`

Activates a scene.

```foundation
fn ActivateHomeScene(bus Bus, id String) String
```

#### `AddHomeBridge`

Adds a bridge; returns its id, or the error.

```foundation
fn AddHomeBridge(bus Bus, kind String, address String, token String) Result<String, String>
```

#### `AgoOf`

Returns how long ago a use was, both times in microseconds.

```foundation
fn AgoOf(then i64, now i64) Ago
```

#### `AllowFirewallApp`

Opens ports for an app; returns an empty text or the error. The id must
pass ValidFirewallId and the ports ValidFirewallPorts.

```foundation
fn AllowFirewallApp(bus Bus, backend FirewallBackend, id String, label String, ports List, publicToo bool) String
```

#### `AppAudioDefault`

Returns the mixer of the process, loaded on first use.

```foundation
fn AppAudioDefault() AppAudio
```

#### `AppAudioDuckLevel`

How much other sounds are lowered while someone talks.

```foundation
fn AppAudioDuckLevel() f64
```

#### `AppAudioPath`

Returns the file the mixer keeps its memory in.

```foundation
fn AppAudioPath() String
```

#### `AppendContinueMenu`

Adds a "Send To" submenu that moves the apps to a nearby device that takes
apps, and tells whether it was added.

```foundation
fn AppendContinueMenu(menu ContextMenu, appIds List) bool
```

#### `ApplyCarLink`

Applies changed car link properties to a state.

```foundation
fn ApplyCarLink(state CarLinkState, values Variant) CarLinkState
```

#### `ApplyHomeAttributes`

Applies an a{sv} of device attributes to a device.

```foundation
fn ApplyHomeAttributes($device HomeDevice, values Variant) HomeDevice
```

#### `ApplyTimezone`

Makes the process follow a time zone, as the clock settings change.

```foundation
fn ApplyTimezone(zone String) void
```

#### `AppsDisplayName`

Names an app for people, from its sandbox entry or its desktop entry.

```foundation
fn AppsDisplayName(appId String) String
```

#### `AssignColorProfile`

Assigns a profile to a display, an empty path removing it, and
remembers it in the settings; returns an empty text or the error.

```foundation
fn AssignColorProfile(bus Bus, backend ColorBackend, displayKey String, vendor String, model String, serial String, path String) String
```

#### `AssignedColorProfile`

Returns the profile assigned to a display, or an empty text.

```foundation
fn AssignedColorProfile(bus Bus, backend ColorBackend, displayKey String) String
```

#### `AudioAppKey`

Returns the key that names the app of a stream: its id, else its
program, else its name.

```foundation
fn AudioAppKey(appId String, binary String, appName String) String
```

#### `AudioFriendlyDescription`

Returns a short name for a device from its description and form
factor.

```foundation
fn AudioFriendlyDescription(raw String, formFactor String) String
```

#### `AudioInvalidIndex`

Returns the index PulseAudio uses for no device.

```foundation
fn AudioInvalidIndex() u32
```

#### `AudioIsHeadphones`

Tells whether an output is headphones or a headset: by its form factor
when it reports one, else by the jack of its active port, else by its
name.

```foundation
fn AudioIsHeadphones(formFactor String, port String, description String) bool
```

#### `AudioManagerDefault`

Returns the audio manager of the process, connected on first use.

```foundation
fn AudioManagerDefault() AudioManager
```

#### `BackgroundMonitorRemote`

Returns the address of the background apps monitor of the portal.

```foundation
fn BackgroundMonitorRemote() Remote
```

#### `BackgroundStopArguments`

Returns the stop command of an app as program and arguments.

```foundation
fn BackgroundStopArguments(template String, app BackgroundApp) List
```

#### `BackgroundStopTemplate`

Returns the command that stops a background app, from the [Stop] group
of singularity/background-apps.conf, with {instance} and {app_id}.

```foundation
fn BackgroundStopTemplate() String
```

#### `BatteryHistory`

Reads the charge history of a battery, oldest first; done gets nothing
when UPower does not know the battery.

```foundation
fn BatteryHistory(bus Bus, batteryName String, seconds u32, points u32, $done fn($Option<own Queue<HistoryPoint>>) void) void
```

#### `BatteryManagerDefault`

Returns the shared battery manager, reading the batteries on first use.

```foundation
fn BatteryManagerDefault() BatteryManager
```

#### `BatteryManagerLimitPercent`

Holds the charge end threshold the desktop sets when limiting charge.

```foundation
fn BatteryManagerLimitPercent() i32
```

#### `BatterySysfsPath`

Returns the power_supply directory power.conf points batteries at.

```foundation
fn BatterySysfsPath() String
```

#### `BluetoothIconFor`

Returns the symbolic icon for a BlueZ device icon name.

```foundation
fn BluetoothIconFor(icon String) String
```

#### `BluetoothManagerDefault`

Returns the Bluetooth manager of the process, connected to BlueZ on
first use.

```foundation
fn BluetoothManagerDefault() BluetoothManager
```

#### `BoolOf`

Returns a boolean property of an a{sv} dictionary, or a fallback.

```foundation
fn BoolOf(properties Variant, key String, fallback bool) bool
```

#### `BrightnessHardwareToLevel`

Maps a hardware percentage into the 0-100 level within limits.

```foundation
fn BrightnessHardwareToLevel(hardware f64, min f64, max f64) f64
```

#### `BrightnessLevelToHardware`

Maps a 0-100 level into a hardware percentage within limits.

```foundation
fn BrightnessLevelToHardware(level f64, min f64, max f64) f64
```

#### `BrightnessManagerDefault`

Returns the brightness manager of the process, created on first use.

```foundation
fn BrightnessManagerDefault() BrightnessManager
```

#### `BrightnessMethodLabel`

Returns the name of a brightness method.

```foundation
fn BrightnessMethodLabel(method BrightnessMethod) String
```

#### `BrightnessSoftwareFloor`

Returns the lowest fraction software dimming goes down to.

```foundation
fn BrightnessSoftwareFloor() f64
```

#### `BrightnessSoftwareFraction`

Returns the dimming fraction for a hardware percentage.

```foundation
fn BrightnessSoftwareFraction(hardware f64) f64
```

#### `CacheLocalCover`

Copies a local cover, a file:// address, into the cache; tells whether
the cache now holds it.

```foundation
fn CacheLocalCover(url String) bool
```

#### `CalendarDiscoveryError`

Returns the most recent error listing calendars for this account.

```foundation
fn CalendarDiscoveryError(account String) String
```

#### `CalendarRemoteTag`

A missing collection tag means the caller must fetch the snapshot.

```foundation
fn CalendarRemoteTag(account Variant, remote CalendarRemote) Result<String, CalendarSyncError>
```

#### `CalendarStatus`

Reads the last sync result for one collection.

```foundation
fn CalendarStatus(remote CalendarRemote) CalendarSyncStatus
```

#### `CalibrateCommand`

Returns the calibration command from singularity/color.conf, Command in
[Calibrate], when its program is installed; else an empty text.

```foundation
fn CalibrateCommand() String
```

#### `CallMethod`

Calls a method; done gets the reply, or nothing and the error.

```foundation
fn CallMethod(bus Bus, remote Remote, method String, parameters Variant, $done fn(Option<Variant>, String) void) void
```

#### `CallUDisks`

Calls a UDisks2 method that takes only an options dictionary, with no
options. Done gets "" on success, or the D-Bus error.

```foundation
fn CallUDisks(bus Bus, path String, iface String, method String, $done fn(String) void) void
```

#### `CallUDisksSync`

Calls a UDisks2 method that takes only an options dictionary, with no
options, and waits for the reply. Gives "" on success, or the D-Bus error.

```foundation
fn CallUDisksSync(bus Bus, path String, iface String, method String) String
```

#### `CanSuspend`

Tells whether power.conf and the login manager allow suspending.

```foundation
fn CanSuspend(bus Bus, $done fn(bool) void) void
```

#### `CarAccesses`

Lists the cars the car kit knows.

```foundation
fn CarAccesses(bus Bus) own Queue<CarAccess>
```

#### `CarKitRemote`

Returns the address of the car kit, which shares contacts and messages.

```foundation
fn CarKitRemote() Remote
```

#### `CarLinkRemote`

Returns the address of the car link service on the session bus.

```foundation
fn CarLinkRemote() Remote
```

#### `CarRadios`

Lists the paired radios.

```foundation
fn CarRadios(bus Bus) own Queue<CarRadio>
```

#### `ChangeCalendarItem`

Transforms the current iCalendar data under the shared lock. None removes
the item, an empty payload rejects the change.

```foundation
fn ChangeCalendarItem(remote CalendarRemote, uid String, create bool, $change fn(String) Option<String>) bool
```

#### `ChargeLimitAllowed`

Tells whether power.conf lets the desktop set charge limits.

```foundation
fn ChargeLimitAllowed() bool
```

#### `ChooseColorBackend`

Picks the backend from singularity/color.conf, Backend in [Profiles]:
files, colord or auto.

```foundation
fn ChooseColorBackend(bus Bus) ColorBackend
```

#### `ClearCover`

Removes the cached cover.

```foundation
fn ClearCover() void
```

#### `CollabBusName`

```foundation
fn CollabBusName() String
```

#### `CollabClientDefault`

Returns the process wide collaboration client.

```foundation
fn CollabClientDefault() CollabClient
```

#### `CollabInstalled`

Tells whether a collaboration provider is installed.

```foundation
fn CollabInstalled() bool
```

#### `CollabInterface`

```foundation
fn CollabInterface() String
```

#### `CollabKindLabel`

Names a shared item kind for people.

```foundation
fn CollabKindLabel(kind String) String
```

#### `CollabLooksLikeLink`

Tells whether text is an invitation link.

```foundation
fn CollabLooksLikeLink(value String) bool
```

#### `CollabNearbyInterface`

```foundation
fn CollabNearbyInterface() String
```

#### `CollabNearbyPath`

```foundation
fn CollabNearbyPath() String
```

#### `CollabObjectPath`

```foundation
fn CollabObjectPath() String
```

#### `CollabRelayOff`

```foundation
fn CollabRelayOff() String
```

#### `ColorProfilesDefault`

Returns the color profiles of the process, choosing the backend on first use.

```foundation
fn ColorProfilesDefault() ColorProfiles
```

#### `ColordAvailable`

Tells whether colord runs or can be started on the system bus.

```foundation
fn ColordAvailable(bus Bus) bool
```

#### `ColordDeviceId`

Returns the colord device id of a display.

```foundation
fn ColordDeviceId(displayKey String) String
```

#### `ColordProfiles`

Lists the display profiles colord knows plus those in the user
directory, sorted by title.

```foundation
fn ColordProfiles(bus Bus) own Queue<ColorProfile>
```

#### `CommissionHomeDevice`

Commissions a device through a bridge with its pairing code.

```foundation
fn CommissionHomeDevice(bus Bus, bridge String, code String) String
```

#### `ComponentFindUid`

Returns the UID of the first VEVENT, VTODO or VJOURNAL inside a VCALENDAR,
or of a VCARD, or an empty text.

```foundation
fn ComponentFindUid(source String) String
```

#### `ComponentParse`

Parses the first top-level component of a text.

```foundation
fn ComponentParse(source String) Option<Component>
```

#### `ComponentParseAll`

Parses every top-level component of a text.

```foundation
fn ComponentParseAll(source String) Vec<Component>
```

#### `ComponentUnfold`

Joins folded lines (RFC 5545 section 3.1).

```foundation
fn ComponentUnfold(source String) List
```

#### `ConfigValue`

Reads a value of a Singularity configuration file, such as the Backend
of the [Suspend] group of singularity/power.conf.

Looks in the system configuration directories, then in the extra one,
and uses the first file that can be read; returns the fallback when it
has no such value.

```foundation
fn ConfigValue(file String, group String, key String, fallback String, extraDirectory String) String
```

#### `ConfiguredKeyboardLayouts`

Lists the configured layouts, the one in use first when it is missing.

```foundation
fn ConfiguredKeyboardLayouts() List
```

#### `ConfirmCarPairing`

Confirms the code a radio shows; tells whether the service accepted it.

```foundation
fn ConfirmCarPairing(bus Bus, code String) bool
```

#### `ConnectCalendarStatus`

Subscribes to account calendar changes on the main thread.

```foundation
fn ConnectCalendarStatus($changed fn() void) i32
```

#### `ContentLineEscapeText`

Escapes TEXT values (backslash, comma, semicolon, newline).

```foundation
fn ContentLineEscapeText(value String) String
```

#### `ContentLineFold`

Folds a line at 75 octets without splitting UTF-8 sequences.

```foundation
fn ContentLineFold(line String) String
```

#### `ContentLineParse`

Parses one unfolded line, or returns none when it has no colon.

```foundation
fn ContentLineParse(line String) Option<ContentLine>
```

#### `ContentLineUnescapeText`

Removes TEXT escaping.

```foundation
fn ContentLineUnescapeText(value String) String
```

#### `ControlMediaPlayer`

Sends PlayPause, Next or Previous to a media player.

```foundation
fn ControlMediaPlayer(bus Bus, player String, method String) void
```

#### `CoverCachePath`

Returns where the cover of the playing track is kept.

```foundation
fn CoverCachePath() String
```

#### `CoverSourceOf`

Tells where a cover address points.

```foundation
fn CoverSourceOf(url String) CoverSource
```

#### `CreateAccountUser`

Creates a user; done gets its object path, or an empty path and the error.

```foundation
fn CreateAccountUser(bus Bus, name String, fullName String, accountType i32, $done fn(String, String) void) void
```

#### `CurrentKeyboardLayout`

Returns the keyboard layout in use, such as it or us+intl.

```foundation
fn CurrentKeyboardLayout() String
```

#### `CurrentUserName`

Returns the login name of the process user.

```foundation
fn CurrentUserName() String
```

#### `DateTimeManagerDefault`

Returns the clock settings manager of the process, connected on first
use.

```foundation
fn DateTimeManagerDefault() DateTimeManager
```

#### `DefaultHubActions`

Returns the actions an item kind offers when its app names none: reply,
reply-all, forward, call, message, accept or decline.

```foundation
fn DefaultHubActions(kind HubItemKind) own Queue<HubAction>
```

#### `DeleteAccountUser`

Deletes a user, and its files when asked.

```foundation
fn DeleteAccountUser(bus Bus, uid u64, removeFiles bool, $done fn(String) void) void
```

#### `DeletePermission`

Removes the values of an app for an id of a table.

```foundation
fn DeletePermission(bus Bus, table String, id String, appId String, $done fn(bool) void) void
```

#### `DeletePermissionEntry`

Removes an id and all its app entries from a table.

```foundation
fn DeletePermissionEntry(bus Bus, table String, id String, $done fn(bool) void) void
```

#### `DeliverHubAction`

Sends an item action to the app that owns the item, through its
hub-action application action.

```foundation
fn DeliverHubAction(bus Bus, appId String, account String, id String, actionName String) void
```

#### `DetectFirewall`

Picks the firewall from Backend in singularity/firewall.conf: none,
sinty, firewalld or auto, which prefers the Sinty firewall.

```foundation
fn DetectFirewall(bus Bus) FirewallBackend
```

#### `DeviceAnswerOf`

Reads what an app was allowed in an a{sas} permissions value.

```foundation
fn DeviceAnswerOf(permissions Variant, appId String) DeviceAnswer
```

#### `DialVoice`

Creates and starts a voice call, reporting any failure to the dialer.

```foundation
fn DialVoice(bus Bus, modem String, number String, $done fn(String) void) void
```

#### `DisconnectCalendarStatus`

Removes a calendar status subscription.

```foundation
fn DisconnectCalendarStatus(id i32) void
```

#### `DiscoverCalendars`

Lists event calendars for an enabled Online Accounts entry on a worker.

```foundation
fn DiscoverCalendars(account Variant) Result<Vec<CalendarRemote>, CalendarSyncError>
```

#### `DisplayDeviceRemote`

Returns the address of the UPower display device, the summary of the
batteries the panel shows.

```foundation
fn DisplayDeviceRemote() Remote
```

#### `DoorFor`

Finds the door to open for a doorbell camera: an unlocked-capable lock
in the camera's room, else the first reachable locked one.

```foundation
fn DoorFor($devices own Queue<HomeDevice>, cameraRoom String) Option<HomeDevice>
```

#### `DoubleOf`

Returns an f64 property of an a{sv} dictionary, or a fallback.

```foundation
fn DoubleOf(properties Variant, key String, fallback f64) f64
```

#### `DownloadFile`

Streams a file on a worker and calls progress on that worker.

```foundation
fn DownloadFile(offer DownloadSpec, stop Cancellable, progress fn(i32) void) Result<void, String>
```

#### `DriveConditionParse`

Reads a condition as the service spells it.

```foundation
fn DriveConditionParse(state String) DriveCondition
```

#### `DriveHealthAll`

Asks for every drive the service remembers; the handler gets an empty
list when the service is absent.

```foundation
fn DriveHealthAll($done fn(Vec<DriveHealth>) void) void
```

#### `DriveHealthBusName`

Returns the D-Bus name of the disk health service.

```foundation
fn DriveHealthBusName() String
```

#### `DriveHealthFromVariant`

Reads one drive record, or nothing when it has another shape.

```foundation
fn DriveHealthFromVariant(value Variant) Option<DriveHealth>
```

#### `DriveHealthInterface`

Returns the interface of the disk health service.

```foundation
fn DriveHealthInterface() String
```

#### `DriveHealthLookup`

Asks for what is known about the drive behind a block device; the
handler gets nothing when the service does not know it or is absent.

```foundation
fn DriveHealthLookup(device String, $done fn(Option<DriveHealth>) void) void
```

#### `DriveHealthObjectPath`

Returns the object path of the disk health service.

```foundation
fn DriveHealthObjectPath() String
```

#### `DriveHealthReasonText`

Explains one reason the service gives.

```foundation
fn DriveHealthReasonText(reason String) String
```

#### `DriveHealthReportBackup`

Tells the service how a backup to the drive behind a device went.

```foundation
fn DriveHealthReportBackup(device String, ok bool, detail String) void
```

#### `DriveHealthSignature`

Returns the D-Bus type of one drive record.

```foundation
fn DriveHealthSignature() String
```

#### `DriveMountFor`

Returns the mount of a block device or of one of its partitions, such
as /dev/sdb1 for /dev/sdb, with its own reference; release it with
Release. Nothing when none is mounted.

```foundation
fn DriveMountFor(device String) Option<Mount>
```

#### `EjectRemovable`

Unmounts and locks every volume of a drive, then powers it off or
ejects it, off the main thread. Done gets .None on success.

```foundation
fn EjectRemovable(drive String, $done fn(EjectProblem) void) void
```

#### `EnrollOrganization`

Enrolls the device with a server, an enrollment code and a device name.

Done gets nothing on success, else the problem and the agent message.

```foundation
fn EnrollOrganization(bus Bus, server String, token String, name String, $done fn(Option<OrganizationProblem>, String) void) void
```

#### `EqualizerBandCount`

How many bands the equalizer has.

```foundation
fn EqualizerBandCount() i32
```

#### `EqualizerBandLabel`

Returns the short label of a band, such as "125" or "2k".

```foundation
fn EqualizerBandLabel(band i32) String
```

#### `EqualizerClampGain`

Clamps a gain to the band range, rounded to a tenth of a dB.

```foundation
fn EqualizerClampGain(gain f64) f64
```

#### `EqualizerFilterChainConf`

Writes the PipeWire filter-chain configuration of an equalizer.

```foundation
fn EqualizerFilterChainConf(node String, description String, target String, gains [10]f64) String
```

#### `EqualizerFindPreset`

Returns a preset by identifier.

```foundation
fn EqualizerFindPreset(id String) Option<EqualizerPreset>
```

#### `EqualizerFormatGain`

Writes a gain for people, such as "+3.5 dB" or "0 dB".

```foundation
fn EqualizerFormatGain(gain f64) String
```

#### `EqualizerFrequency`

Returns the center frequency of a band in Hz.

```foundation
fn EqualizerFrequency(band i32) i32
```

#### `EqualizerIsFlat`

Tells whether every band is at 0 dB.

```foundation
fn EqualizerIsFlat(gains [10]f64) bool
```

#### `EqualizerManagerDefault`

Returns the equalizer of the process, started on first use.

```foundation
fn EqualizerManagerDefault() EqualizerManager
```

#### `EqualizerMatchPreset`

Returns the preset whose gains match, or "custom".

```foundation
fn EqualizerMatchPreset(gains [10]f64) String
```

#### `EqualizerMaxGain`

The highest gain of a band, in dB.

```foundation
fn EqualizerMaxGain() f64
```

#### `EqualizerMinGain`

The lowest gain of a band, in dB.

```foundation
fn EqualizerMinGain() f64
```

#### `EqualizerNodeName`

Returns the PipeWire node name of the equalizer for an output.

```foundation
fn EqualizerNodeName(device String) String
```

#### `EqualizerNormalize`

Returns gains clamped to the band range.

```foundation
fn EqualizerNormalize(gains [10]f64) [10]f64
```

#### `EqualizerPreamp`

Returns the preamp that keeps the loudest band from clipping.

```foundation
fn EqualizerPreamp(gains [10]f64) f64
```

#### `EqualizerPresetAt`

Returns a preset by position, in the order they are offered.

```foundation
fn EqualizerPresetAt(index i32) EqualizerPreset
```

#### `EqualizerPresetCount`

Returns how many presets there are.

```foundation
fn EqualizerPresetCount() i32
```

#### `EqualizerStorePath`

Returns the file profiles are kept in.

```foundation
fn EqualizerStorePath() String
```

#### `FanControlRemote`

Returns the address of the Sinty fan control service.

```foundation
fn FanControlRemote() Remote
```

#### `FetchAccountUser`

Reads one user by object path; done gets nothing when it is gone.

```foundation
fn FetchAccountUser(bus Bus, path String, $done fn(Option<AccountUser>) void) void
```

#### `FetchCalendar`

Fetches a complete event snapshot. Errors preserve the mirror.

```foundation
fn FetchCalendar(account Variant, remote CalendarRemote) Result<Vec<CalendarItem>, CalendarSyncError>
```

#### `FetchCover`

Fetches a remote cover, an http or https address, into the cache;
tells whether the cache now holds it. Run it off the main loop.

```foundation
task FetchCover($url String) bool
```

#### `FetchFirmwareToCache`

Downloads an address, or copies a local file, into the firmware cache
and returns its path; it blocks, so call it from a worker.

```foundation
fn FetchFirmwareToCache(uri String) Result<String, String>
```

#### `FetchStreamingImage`

Returns the cached image path after a bounded download.

```foundation
task FetchStreamingImage($url String) String
```

#### `FindAccountUserById`

Finds the object path of a user by user id.

```foundation
fn FindAccountUserById(bus Bus, id i64, $done fn(String, String) void) void
```

#### `FindAccountUserByName`

Finds the object path of a user by login name.

Done gets the path, or an empty path and the error.

```foundation
fn FindAccountUserByName(bus Bus, name String, $done fn(String, String) void) void
```

#### `FirmwareCacheDirectory`

Returns the directory that keeps firmware downloads.

```foundation
fn FirmwareCacheDirectory() String
```

#### `FirmwareCachePath`

Returns where a download of an address is kept in the cache.

```foundation
fn FirmwareCachePath(uri String) String
```

#### `FirmwareDeviceOf`

Reads a device from an a{sv} dictionary of fwupd.

```foundation
fn FirmwareDeviceOf(values Variant) FirmwareDevice
```

#### `FirmwareDevices`

Lists the devices fwupd knows with their releases on offer, those with
an update first; it blocks, so call it from a worker.

```foundation
fn FirmwareDevices(bus Bus) Result<Vec<FirmwareDevice>, String>
```

#### `FirmwareHistory`

Lists the firmware updates done, newest first; it blocks.

```foundation
fn FirmwareHistory(bus Bus) Result<Vec<UpdateHistoryEntry>, String>
```

#### `FirmwareHistoryEntry`

Turns one fwupd history dictionary into a history entry.

```foundation
fn FirmwareHistoryEntry(values Variant) UpdateHistoryEntry
```

#### `FirmwareReleaseOf`

Reads a release from an a{sv} dictionary of fwupd.

```foundation
fn FirmwareReleaseOf(values Variant) FirmwareRelease
```

#### `FirmwareRemoteOf`

Reads a remote from an a{sv} dictionary of fwupd.

```foundation
fn FirmwareRemoteOf(values Variant) FirmwareRemote
```

#### `FirmwareRemotes`

Lists the sources of firmware metadata; it blocks.

```foundation
fn FirmwareRemotes(bus Bus) Result<Vec<FirmwareRemote>, String>
```

#### `FirmwareSecurityAttrs`

Lists the host security attributes; it blocks.

```foundation
fn FirmwareSecurityAttrs(bus Bus) Result<Vec<SecurityAttr>, String>
```

#### `FirmwareServicePresent`

Tells whether fwupd runs or can be started on the system bus.

```foundation
fn FirmwareServicePresent(bus Bus) bool
```

#### `ForgetCar`

Forgets a car; returns an empty text or the error.

```foundation
fn ForgetCar(bus Bus, address String) String
```

#### `ForgetCarRadio`

Forgets a paired radio; returns an empty text or the error.

```foundation
fn ForgetCarRadio(bus Bus, fingerprint String) String
```

#### `FormatDistance`

Formats a distance in metres as "120 m" or "1.4 km".

```foundation
fn FormatDistance(meters f64) String
```

#### `GameModeManagerDefault`

Returns the game mode manager of the process, probed on first use.

```foundation
fn GameModeManagerDefault() GameModeManager
```

#### `GetAllProperties`

Reads every property of an interface as an a{sv} dictionary.

```foundation
fn GetAllProperties(bus Bus, remote Remote, $done fn(Option<Variant>) void) void
```

#### `GetProperty`

Reads one property, unboxed.

```foundation
fn GetProperty(bus Bus, remote Remote, property String, $done fn(Option<Variant>) void) void
```

#### `HandsFreeCallActive`

Tells whether a Bluetooth headset microphone is open, which means a
call runs when there is no modem: the audio sources include a
bluez_input one.

```foundation
fn HandsFreeCallActive(sourceNames List) bool
```

#### `HangUpVoice`

Ends the selected call.

```foundation
fn HangUpVoice(bus Bus, path String, $done fn(String) void) void
```

#### `HapticKeyPress`

Plays the haptic tick of a key press when the user wants one.

```foundation
fn HapticKeyPress() void
```

#### `HapticsDefault`

Returns the shared haptics.

```foundation
fn HapticsDefault() Haptics
```

#### `HomeBridges`

Lists the bridges.

```foundation
fn HomeBridges(bus Bus) own Queue<HomeBridge>
```

#### `HomeDeviceKindOf`

Reads a device kind the hub names.

```foundation
fn HomeDeviceKindOf(id String) HomeDeviceKind
```

#### `HomeHubRemote`

Returns the address of the home hub on the system bus.

```foundation
fn HomeHubRemote() Remote
```

#### `HomeStateOf`

Reads a GetState reply, (a(ss)a(ssssa{sv})a(sss)).

```foundation
fn HomeStateOf(reply Variant) own HomeState
```

#### `HostDisplayName`

Returns the name a computer shows: the pretty name, else the host name.

```foundation
fn HostDisplayName(pretty String, hostname String) String
```

#### `HostnameBackendChoice`

Reads the Backend choice of the [Hostname] group of sharing.conf.

Looks in the system configuration directories, then in the extra one.

```foundation
fn HostnameBackendChoice(extraDirectory String) String
```

#### `HostnameRemote`

Returns the address of systemd-hostnamed on the system bus.

```foundation
fn HostnameRemote() Remote
```

#### `HsiHasRuntimeIssue`

Tells whether a host security id reports a runtime issue, a ! after
the level.

```foundation
fn HsiHasRuntimeIssue(hostSecurityId String) bool
```

#### `HsiLevel`

Returns the HSI level of a host security id such as HSI:2!, or -1.

```foundation
fn HsiLevel(hostSecurityId String) i32
```

#### `HttpRead`

Fetches an address with GET and reads at most limit bytes of the body.
Blocks: call it from a worker. Returns the transport error as text.

```foundation
fn HttpRead(url String, accept String, agent String, timeoutSeconds u32, limit u64) Result<HttpReply, String>
```

#### `HubAccountKindOf`

Reads an account kind key; unknown keys are voicemail.

```foundation
fn HubAccountKindOf(key String) HubAccountKind
```

#### `HubAccountOf`

Reads an account from an a{sv} dictionary; none without an id.

```foundation
fn HubAccountOf(value Variant) Option<HubAccount>
```

#### `HubActionName`

Returns the action name apps install to receive hub actions.

```foundation
fn HubActionName() String
```

#### `HubActionOf`

Reads an encoded action; none without an id and a label field.

```foundation
fn HubActionOf(spec String) Option<HubAction>
```

#### `HubAppAddress`

Returns the bus name and object path of an app id.

```foundation
fn HubAppAddress(appId String) List
```

#### `HubItemKindOf`

Reads an item kind key; unknown keys are notifications.

```foundation
fn HubItemKindOf(key String) HubItemKind
```

#### `HubItemOf`

Reads an item from an a{sv} dictionary; none without id or account.

```foundation
fn HubItemOf(value Variant) Option<HubItem>
```

#### `IcalUtc`

Formats a time as an iCalendar UTC date-time.

```foundation
fn IcalUtc(moment LocalTime) String
```

#### `ImportCarCertificate`

Installs a certificate and its key; returns an empty text or the error.

```foundation
fn ImportCarCertificate(bus Bus, certificate String, key String) String
```

#### `ImportColorProfile`

Imports a profile file into the user directory and registers it with
the backend; nothing when the file is not a display profile.

```foundation
fn ImportColorProfile(bus Bus, backend ColorBackend, source String) Option<ColorProfile>
```

#### `InstallFirmware`

Downloads a release, checks it and installs it on a device. It blocks.

```foundation
fn InstallFirmware(bus Bus, device FirmwareDevice, release FirmwareRelease) Result<void, String>
```

#### `Int32Of`

Returns an i32 property of an a{sv} dictionary, or a fallback.

```foundation
fn Int32Of(properties Variant, key String, fallback i32) i32
```

#### `Int64Of`

Returns an i64 property of an a{sv} dictionary, or a fallback.

```foundation
fn Int64Of(properties Variant, key String, fallback i64) i64
```

#### `IntsOf`

Returns an "ai" property of an a{sv} dictionary, or an empty list.

```foundation
fn IntsOf(properties Variant, key String) Ints
```

#### `KbdBrightnessManagerDefault`

Returns the keyboard backlight manager of the process.

```foundation
fn KbdBrightnessManagerDefault() KbdBrightnessManager
```

#### `KeyHapticsEnabled`

Tells whether keys give haptic feedback, as the desktop settings say.

```foundation
fn KeyHapticsEnabled() bool
```

#### `KeyboardLayoutsDefault`

Returns the shared keyboard layouts.

```foundation
fn KeyboardLayoutsDefault() KeyboardLayouts
```

#### `KeyboardLayoutsShortLabel`

Returns the upper-case short label of a layout id such as us+intl.

```foundation
fn KeyboardLayoutsShortLabel(id String) String
```

#### `KnownSecurityExplanation`

Returns why a known host security attribute matters, or an empty text.

```foundation
fn KnownSecurityExplanation(id String) String
```

#### `KnownSecurityTitle`

Returns the title of a known host security attribute, or an empty
text.

```foundation
fn KnownSecurityTitle(id String) String
```

#### `LastPrivacyUsage`

Returns the last time an app used a kind of access, or 0.

```foundation
fn LastPrivacyUsage(path String, appId String, category String) i64
```

#### `LaunchInTerminal`

Launches a command through the desktop's default terminal.

```foundation
fn LaunchInTerminal(command String) bool
```

#### `LeaseKindFromId`

Reads a stored lease kind name.

```foundation
fn LeaseKindFromId(id String) LeaseKind
```

#### `LeaseKindLabel`

Names a lease kind for people.

```foundation
fn LeaseKindLabel(kind LeaseKind) String
```

#### `LeaseKindToId`

Returns the stored name of a lease kind.

```foundation
fn LeaseKindToId(kind LeaseKind) String
```

#### `LeaveOrganization`

Removes the device from its organization, as EnrollOrganization reports.

```foundation
fn LeaveOrganization(bus Bus, $done fn(Option<OrganizationProblem>, String) void) void
```

#### `ListAccountUsers`

Lists the object paths of the cached users.

```foundation
fn ListAccountUsers(bus Bus, $done fn(List) void) void
```

#### `ListColorProfiles`

Lists the display profiles of a backend, sorted by title.

```foundation
fn ListColorProfiles(bus Bus, backend ColorBackend) own Queue<ColorProfile>
```

#### `ListPermissionIds`

Lists the ids of a table; done gets nothing when the store is absent.

```foundation
fn ListPermissionIds(bus Bus, table String, $done fn(Option<List>) void) void
```

#### `LoadGrants`

Lists the grants of a category; store categories read the portal
permission store on the session bus.

```foundation
fn LoadGrants(bus Bus, category PrivacyCategory) own Queue<Grant>
```

#### `LocalHostName`

Returns the host name of the machine as the kernel knows it.

```foundation
fn LocalHostName() String
```

#### `LocaleManagerEffectiveKeyboardLayout`

Returns the keyboard layout in use as Before and its variant as After.

```foundation
fn LocaleManagerEffectiveKeyboardLayout(settings Settings) Halves
```

#### `LocaleManagerKeyboardLayoutsFor`

Returns the keyboard layouts that suit a locale, ending with us.

```foundation
fn LocaleManagerKeyboardLayoutsFor(locale String) List
```

#### `LocaleRemote`

Returns the address of systemd-localed on the system bus.

```foundation
fn LocaleRemote() Remote
```

#### `LocateForNightLight`

Asks GeoClue for the position, for the sun schedule.

Done runs once, when a position arrives; nothing runs when GeoClue does
not answer within 30 seconds or the user turned location off.

```foundation
fn LocateForNightLight(bus Bus, $done fn(SunPlace) void) own LocationRequest
```

#### `LocationAllowed`

Tells whether the user lets the desktop use the location.

```foundation
fn LocationAllowed() bool
```

#### `LockOnSuspend`

Tells whether the screen locks before the machine suspends.

```foundation
fn LockOnSuspend() bool
```

#### `LoginManagerName`

Names the init that runs login sessions: logind or elogind.

```foundation
fn LoginManagerName() String
```

#### `LoginManagerRemote`

Returns the address of the login manager on the system bus.

```foundation
fn LoginManagerRemote() Remote
```

#### `LookupPermissions`

Reads the app entries of an id of a table.

```foundation
fn LookupPermissions(bus Bus, table String, id String, $done fn($Option<own Queue<PermissionEntry>>) void) void
```

#### `ManagedPolicyDefault`

Returns the policy of the device, read from the file the environment
names or the default one, and followed for good.

```foundation
fn ManagedPolicyDefault() ManagedPolicy
```

#### `ManagedPolicyDefaultPath`

Returns the policy file an organization installs on a managed device.

```foundation
fn ManagedPolicyDefaultPath() String
```

#### `ManagedPolicyEnv`

Returns the variable that points the policy at another file.

```foundation
fn ManagedPolicyEnv() String
```

#### `MarkupToText`

Turns the AppStream markup of release notes into plain text: list items
become bullet lines, paragraphs are kept apart by one empty line.

```foundation
fn MarkupToText(markup String) String
```

#### `MediaPlayerAppId`

Reads the desktop entry a media player names.

```foundation
fn MediaPlayerAppId(bus Bus, name String) String
```

#### `MediaPlayerRemote`

Returns the address of the player interface of a media player.

```foundation
fn MediaPlayerRemote(name String) Remote
```

#### `MicrophoneClientsDefault`

Returns the process wide microphone users.

```foundation
fn MicrophoneClientsDefault() MicrophoneClients
```

#### `MicrophoneClientsQuery`

Returns every microphone user: the local ones first, then the apps
PipeWire reports. Blocks on the PipeWire graph; run it off the UI thread.

```foundation
fn MicrophoneClientsQuery() Vec<CameraClient>
```

#### `ModemProblemOf`

Sorts a modem D-Bus error message by what the user can do about it.

```foundation
fn ModemProblemOf(message String) ModemProblem
```

#### `ModemSettingsPage`

Returns the Settings page that fixes a modem error, or an empty text.

```foundation
fn ModemSettingsPage(message String) String
```

#### `MoveHomeDevice`

Moves a device to a room.

```foundation
fn MoveHomeDevice(bus Bus, device HomeDevice, room String) String
```

#### `MuteVoice`

Changes microphone mute on supported calls.

```foundation
fn MuteVoice(bus Bus, path String, muted bool, $done fn(String) void) void
```

#### `NavigationRemote`

Returns the address of the Sinty navigation status service.

```foundation
fn NavigationRemote() Remote
```

#### `NearbyAppDesktopId`

Returns the desktop file id of the nearby devices app.

```foundation
fn NearbyAppDesktopId() String
```

#### `NearbyAppInstalled`

Tells whether the nearby devices app is installed.

```foundation
fn NearbyAppInstalled() bool
```

#### `NearbyBusName`

Returns the bus name of the nearby devices service.

```foundation
fn NearbyBusName() String
```

#### `NearbyClientDefault`

Returns the client of the nearby devices service of the session,
following the service from the first call on.

```foundation
fn NearbyClientDefault() NearbyClient
```

#### `NearbyDeviceOf`

Reads a device out of a dictionary the service sends; name, kind and icon
are kept when the dictionary leaves them out.

```foundation
fn NearbyDeviceOf(dict Variant, name String, kind String, icon String) NearbyDevice
```

#### `NearbyFeatureDescription`

Returns what a feature does.

```foundation
fn NearbyFeatureDescription(plugin String) String
```

#### `NearbyFeatureTitle`

Returns the title of a feature.

```foundation
fn NearbyFeatureTitle(plugin String) String
```

#### `NearbyFlagOf`

Returns the boolean of a dictionary entry, false when absent.

```foundation
fn NearbyFlagOf(dict Variant, key String) bool
```

#### `NearbyIntOf`

Returns a 32 or 64 bit integer entry of a dictionary, 0 when absent.

```foundation
fn NearbyIntOf(dict Variant, key String) i64
```

#### `NearbyInterface`

Returns the interface of the nearby devices service.

```foundation
fn NearbyInterface() String
```

#### `NearbyObjectPath`

Returns the object path of the nearby devices service.

```foundation
fn NearbyObjectPath() String
```

#### `NearbyPlugins`

Returns the features a paired device can offer, in settings order.

```foundation
fn NearbyPlugins() List
```

#### `NearbyTextOf`

Returns the text of a dictionary entry, or a fallback.

```foundation
fn NearbyTextOf(dict Variant, key String, fallback String) String
```

#### `NearbyVisibilities`

Returns the visibility modes, from the most private.

```foundation
fn NearbyVisibilities() List
```

#### `NearbyVisibilityDetail`

Returns what a visibility mode lets others do.

```foundation
fn NearbyVisibilityDetail(mode String) String
```

#### `NearbyVisibilityLabel`

Returns the name of a visibility mode.

```foundation
fn NearbyVisibilityLabel(mode String) String
```

#### `NewCallMonitor`

Returns a call monitor; without oFono modems it follows the audio inputs.

```foundation
fn NewCallMonitor() CallMonitor
```

#### `NewComponent`

Makes an empty component with an upper case name.

```foundation
fn NewComponent(name String) Component
```

#### `NewContentLine`

Makes a line with an upper case name.

```foundation
fn NewContentLine(name String, value String) ContentLine
```

#### `NewDownloadProgress`

Creates a counter with an unknown total.

```foundation
fn NewDownloadProgress() DownloadProgress
```

#### `NewGameMode`

Returns game mode over a session and a system bus, probed once.

```foundation
fn NewGameMode(session Bus, systemBus Bus) GameMode
```

#### `NewHubItem`

Returns a new unread item.

```foundation
fn NewHubItem(account String, id String, kind HubItemKind) HubItem
```

#### `NewInts`

Returns an empty list of i32 values.

```foundation
fn NewInts() Ints
```

#### `NewLocaleManager`

Returns a locale manager connected to systemd-localed.

```foundation
fn NewLocaleManager() LocaleManager
```

#### `NewPowerManager`

Returns a power manager that reads the display device and follows it.

```foundation
fn NewPowerManager() PowerManager
```

#### `NewRemote`

Makes the address of an interface of an object.

```foundation
fn NewRemote(name String, path String, iface String) Remote
```

#### `NewUtilizationMonitor`

Returns a stopped monitor of the machine.
The caller owns one reference to State and releases it with
gobject.Unref once the monitor is stopped.

```foundation
fn NewUtilizationMonitor() UtilizationMonitor
```

#### `NextKeyboardLayout`

Returns the layout after the one in use, wrapping around.

```foundation
fn NextKeyboardLayout() String
```

#### `NightLightFromKey`

Names the setting that holds the start of the night.

```foundation
fn NightLightFromKey() String
```

#### `NightLightManagerDefault`

Returns the night light manager of the process.

```foundation
fn NightLightManagerDefault() NightLightManager
```

#### `NightLightNeedsSun`

Tells whether the sun schedule has to be brought up to date.

```foundation
fn NightLightNeedsSun() bool
```

#### `NightLightToKey`

Names the setting that holds the end of the night.

```foundation
fn NightLightToKey() String
```

#### `NoCarLink`

Returns the state before the service answers.

```foundation
fn NoCarLink() CarLinkState
```

#### `NoNavigation`

Returns an idle navigation state.

```foundation
fn NoNavigation() NavigationState
```

#### `NoOrganization`

Returns the state of a device without management.

```foundation
fn NoOrganization() OrganizationState
```

#### `NoPowerState`

Returns the state shown when UPower does not answer.

```foundation
fn NoPowerState() PowerState
```

#### `NothingPlaying`

Returns the state when no player is followed.

```foundation
fn NothingPlaying() NowPlaying
```

#### `NowPlayingCacheDefault`

Returns the cache every view shares, starting it on first use.

```foundation
fn NowPlayingCacheDefault() NowPlayingCache
```

#### `NowPlayingOf`

Reads the player properties, an a{sv}, into what is playing.

```foundation
fn NowPlayingOf(player String, appId String, values Variant) NowPlaying
```

#### `OfonoCallCount`

Counts the voice calls oFono reports across all modems.

```foundation
fn OfonoCallCount(bus Bus) i32
```

#### `OfonoHasModems`

Tells whether oFono runs on the system bus with at least one modem.

```foundation
fn OfonoHasModems(bus Bus) bool
```

#### `OpenNearbyApp`

Opens the nearby devices app on a device and page, or the settings when
the app is not installed; empty texts open the app as it is.

```foundation
fn OpenNearbyApp(deviceId String, page String) void
```

#### `OpenNearbySettings`

Opens the connected devices page of the desktop settings.

```foundation
fn OpenNearbySettings() void
```

#### `OpenSettingsPage`

Asks the desktop shell to open a Settings page.

```foundation
fn OpenSettingsPage(bus Bus, page String) void
```

#### `OrganizationProblemOf`

Sorts an agent error into a problem.

```foundation
fn OrganizationProblemOf(failure String) OrganizationProblem
```

#### `OrganizationRemote`

Returns the address of the device management agent on the system bus.

```foundation
fn OrganizationRemote() Remote
```

#### `PackageFromId`

Reads a PackageKit package id, name;version;arch;data.

```foundation
fn PackageFromId(packageId String, summary String, security bool) UpdatePackage
```

#### `PackageKitHistoryEntry`

Turns one PackageKit old transaction into a history entry.

```foundation
fn PackageKitHistoryEntry(timespec String, succeeded bool, role u32, data String) UpdateHistoryEntry
```

#### `ParseBackgroundApps`

Reads the apps of an aa{sv} BackgroundApps value, skipping those
without an app id.

```foundation
fn ParseBackgroundApps(list Variant) own Queue<BackgroundApp>
```

#### `ParsePermissions`

Reads the entries of an a{sas} permissions value.

```foundation
fn ParsePermissions(permissions Variant) own Queue<PermissionEntry>
```

#### `PermissionStoreRemote`

Returns the address of the portal permission store.

```foundation
fn PermissionStoreRemote() Remote
```

#### `PickMediaPlayer`

Picks the media player to follow: the first that plays, else the first
one on the bus; an empty text when there is none.

```foundation
fn PickMediaPlayer(bus Bus) String
```

#### `PolicyKioskApp`

Returns the key with the app a kiosk runs.

```foundation
fn PolicyKioskApp() String
```

#### `PolicyScreenLockAfter`

Returns the key with the longest screen lock delay allowed, in seconds.

```foundation
fn PolicyScreenLockAfter() String
```

#### `PolicySigninNoticeText`

Returns the key with the text of the sign-in notice.

```foundation
fn PolicySigninNoticeText() String
```

#### `PolicySigninNoticeTitle`

Returns the key with the title of the sign-in notice.

```foundation
fn PolicySigninNoticeTitle() String
```

#### `PolicyUpdatesDeferDays`

Returns the key with the days updates are deferred.

```foundation
fn PolicyUpdatesDeferDays() String
```

#### `PolicyUpdatesWindow`

Returns the key with the window updates are installed in.

```foundation
fn PolicyUpdatesWindow() String
```

#### `PolicyUsbStorage`

Returns the key that allows or blocks USB storage.

```foundation
fn PolicyUsbStorage() String
```

#### `PortalAutostartApp`

Returns the app an autostart entry was made for by a portal, or an
empty text.

```foundation
fn PortalAutostartApp(file KeyFile) String
```

#### `PowerActionsDefault`

Returns the shared power actions, resolving the backend on first use.

```foundation
fn PowerActionsDefault() PowerActions
```

#### `PowerActionsLockOnSuspend`

Tells whether the screen locks before the machine suspends.

```foundation
fn PowerActionsLockOnSuspend() bool
```

#### `PowerConfigValue`

Reads a value of singularity/power.conf.

```foundation
fn PowerConfigValue(group String, key String, fallback String) String
```

#### `PowerProfilesBackend`

Returns the address of a power profiles daemon: 0 is the current
UPower name, 1 the older net.hadess one.

```foundation
fn PowerProfilesBackend(index usize) Remote
```

#### `PowerProfilesManagerDefault`

Returns the power profiles manager of the process, started on first
use.

```foundation
fn PowerProfilesManagerDefault() PowerProfilesManager
```

#### `PowerStateOf`

Reads a power state out of the display device properties.

```foundation
fn PowerStateOf(values Variant) PowerState
```

#### `PrivacyCategories`

Lists the categories in the order the privacy page shows them.

```foundation
fn PrivacyCategories() [9]PrivacyCategory
```

#### `PrivacyLeasesCategoryFor`

Returns the privacy category of a permission store entry, or "".

```foundation
fn PrivacyLeasesCategoryFor(table String, id String) String
```

#### `PrivacyLeasesGrant`

Replaces the lease of an app for a category; Always drops it.

```foundation
fn PrivacyLeasesGrant(appId String, category String, kind LeaseKind) void
```

#### `PrivacyLeasesLoad`

Reads the stored leases.

```foundation
fn PrivacyLeasesLoad() Vec<PrivacyLease>
```

#### `PrivacyLeasesPath`

Returns where the leases are stored.

```foundation
fn PrivacyLeasesPath() String
```

#### `PrivacyLeasesSave`

Stores the leases.

```foundation
fn PrivacyLeasesSave(leases Vec<PrivacyLease>) void
```

#### `PrivacyLeasesTableFor`

Returns the permission store table and id of a privacy category.

```foundation
fn PrivacyLeasesTableFor(category String) Option<LeaseTable>
```

#### `PrivacyUsagePath`

Returns where privacy usage is recorded.

```foundation
fn PrivacyUsagePath() String
```

#### `PrivacyUsageWindow`

Returns how long privacy usage is listed, a week in microseconds.

```foundation
fn PrivacyUsageWindow() i64
```

#### `ProbePermissionStore`

Tells whether the permission store answers.

```foundation
fn ProbePermissionStore(bus Bus, $done fn(bool) void) void
```

#### `PublishHubItem`

Publishes an item to the hub, when the hub runs.

```foundation
fn PublishHubItem(bus Bus, item HubItem) void
```

#### `PushCalendarItem`

Uploads one pending edit and returns its server identity and revision.

```foundation
fn PushCalendarItem(account Variant, remote CalendarRemote, item CalendarItem) Result<CalendarItem, CalendarSyncError>
```

#### `QuitApp`

Asks an app to quit through its quit action; done tells whether it
answered.

```foundation
fn QuitApp(bus Bus, appId String, $done fn(bool) void) void
```

#### `ReadBackgroundApps`

Reads the apps running in the background; done gets nothing when the
monitor does not answer.

```foundation
fn ReadBackgroundApps(bus Bus, $done fn($Option<own Queue<BackgroundApp>>) void) void
```

#### `ReadCarLink`

Reads the car link state; done gets nothing when the service is absent.

```foundation
fn ReadCarLink(bus Bus, $done fn(Option<CarLinkState>) void) void
```

#### `ReadDeviceAccess`

Reads what an app was allowed for a device of the permission store.

```foundation
fn ReadDeviceAccess(bus Bus, appId String, device String, $done fn(DeviceAnswer) void) void
```

#### `ReadFanChannels`

Reads the fan channels; done gets nothing when the service is absent.

```foundation
fn ReadFanChannels(bus Bus, $done fn($Option<own Queue<FanControlChannel>>) void) void
```

#### `ReadFirewall`

Reads the firewall state; an error when the firewall does not answer.

```foundation
fn ReadFirewall(bus Bus, backend FirewallBackend) Result<own FirewallStatus, String>
```

#### `ReadFirmwareDaemon`

Reads the daemon properties; it blocks, so call it from a worker.

```foundation
fn ReadFirmwareDaemon(bus Bus) Result<FirmwareDaemon, String>
```

#### `ReadHomeState`

Reads the home state; nothing when the hub does not run.

```foundation
fn ReadHomeState(bus Bus) Option<own HomeState>
```

#### `ReadHostname`

Reads the computer names from hostnamed, unless sharing.conf turns the
backend off; done gets the names and whether they can change.

```foundation
fn ReadHostname(bus Bus, extraDirectory String, $done fn(HostnameState) void) void
```

#### `ReadLocale`

Reads the system locale settings, such as LANG=it_IT.UTF-8.

```foundation
fn ReadLocale(bus Bus, $done fn(List) void) void
```

#### `ReadManagedPolicy`

Reads the text values of a policy file; an unreadable or malformed file
gives no values.

```foundation
fn ReadManagedPolicy(path String) PolicyValues
```

#### `ReadNavigation`

Reads the navigation state; done gets nothing without a service.

```foundation
fn ReadNavigation(bus Bus, $done fn(Option<Variant>) void) void
```

#### `ReadNightLightPlan`

Reads the night light settings and the clock into a plan.

```foundation
fn ReadNightLightPlan() NightLightPlan
```

#### `ReadNowPlaying`

Reads what a media player plays; done gets nothing when it does not
answer.

```foundation
fn ReadNowPlaying(bus Bus, player String, appId String, $done fn(Option<NowPlaying>) void) void
```

#### `ReadOnBattery`

Reads whether the system runs on battery; false when UPower does not
answer.

```foundation
fn ReadOnBattery(bus Bus, $done fn(bool) void) void
```

#### `ReadOrganization`

Reads the management state of the device from the system bus.

```foundation
fn ReadOrganization(bus Bus, $done fn(OrganizationState) void) void
```

#### `ReadPowerProfile`

Finds the power profiles daemon and reads the active profile.

```foundation
fn ReadPowerProfile(bus Bus, $done fn(PowerProfileState) void) void
```

#### `ReadPowerState`

Reads the battery state of the display device.

```foundation
fn ReadPowerState(bus Bus, $done fn(PowerState) void) void
```

#### `ReadRemovableUsage`

Fills in the filesystem size and free space of mounted media; this
reads the disk, so run it off the main thread.

```foundation
fn ReadRemovableUsage(media Vec<RemovableMedium>) Vec<RemovableMedium>
```

#### `ReadTimedate`

Reads the clock settings; done gets nothing when timedated is absent.

```foundation
fn ReadTimedate(bus Bus, $done fn(Option<TimedateState>) void) void
```

#### `ReadUDisks`

Reads every object UDisks2 exports; done gets nothing when the service
is missing or the call fails.

```foundation
fn ReadUDisks(bus Bus, $done fn(Option<UDisksObjects>) void) void
```

#### `ReadUDisksSync`

Reads every object UDisks2 exports and waits for the reply; gives nothing
when the service is missing or the call fails.

```foundation
fn ReadUDisksSync(bus Bus) Option<UDisksObjects>
```

#### `ReadUpdatedReply`

Reads an HTTP answer of the updated daemon: the body when the status
is 2xx, otherwise the error it names.

```foundation
fn ReadUpdatedReply(raw String) Result<String, String>
```

#### `ReadVoice`

Reads the modem, current call and optional microphone state.

```foundation
fn ReadVoice(bus Bus, $done fn(VoiceState) void) void
```

#### `RecentPrivacyUsage`

Lists the uses within a window before now, newest first; now 0 means
the current time.

```foundation
fn RecentPrivacyUsage(path String, now i64, window i64) own Queue<UsageEntry>
```

#### `RecordPrivacyUsage`

Records that an app used a kind of access at a time in microseconds,
0 meaning now; earlier records do not replace later ones.

```foundation
fn RecordPrivacyUsage(path String, appId String, category String, when i64) bool
```

#### `RecordStreamingTitle`

Moves a watched title to the top of the twenty most recent titles.

```foundation
fn RecordStreamingTitle(title StreamingTitle, platformId String) void
```

#### `RefreshAccountCalendars`

Requests an immediate sync for each active account.

```foundation
fn RefreshAccountCalendars() void
```

#### `RefreshFirmwareMetadata`

Downloads the metadata of every enabled remote and hands it to fwupd;
returns how many remotes were refreshed. It blocks.

```foundation
fn RefreshFirmwareMetadata(bus Bus) Result<i32, String>
```

#### `RefreshStreaming`

Refreshes the featured catalog without discarding a usable cache on failure.

```foundation
task RefreshStreaming() bool
```

#### `RegisterColorProfile`

Hands a profile file to colord; returns an empty text or the error.

```foundation
fn RegisterColorProfile(bus Bus, path String) String
```

#### `RegisterHubAccount`

Registers an account with the hub, when the hub runs.

```foundation
fn RegisterHubAccount(bus Bus, account HubAccount) void
```

#### `RejectCarPairing`

Refuses the radio asking to pair; returns an empty text or the error.

```foundation
fn RejectCarPairing(bus Bus) String
```

#### `RememberDeviceAccess`

Remembers whether an app may use a device.

```foundation
fn RememberDeviceAccess(bus Bus, appId String, device String, allowed bool, $done fn(bool) void) void
```

#### `RemoteErrorName`

Returns the D-Bus error name of a GDBus error message, or an empty text.

```foundation
fn RemoteErrorName(message String) String
```

#### `RemovableMediaIn`

Lists the removable media in a UDisks2 snapshot, leaving out drives that
hold system volumes. Usage is not filled in; see ReadRemovableUsage.

```foundation
fn RemovableMediaIn(objects UDisksObjects) Vec<RemovableMedium>
```

#### `RemovableMonitorDefault`

Returns the monitor of removable media, which follows UDisks2 from the
first call on.

```foundation
fn RemovableMonitorDefault() RemovableMonitor
```

#### `RemoveCarCertificate`

Removes the installed certificate; returns an empty text or the error.

```foundation
fn RemoveCarCertificate(bus Bus) String
```

#### `RemoveGrant`

Takes a grant away; tells whether it is gone.

```foundation
fn RemoveGrant(bus Bus, category PrivacyCategory, grant Grant) bool
```

#### `RemoveHomeBridge`

Removes a bridge; returns an empty text or the error.

```foundation
fn RemoveHomeBridge(bus Bus, id String) String
```

#### `ResetFanFirmware`

Gives a fan back to the firmware; done gets an empty text or the error.

```foundation
fn ResetFanFirmware(bus Bus, id String, $done fn(String) void) void
```

#### `ResourceMonitorDefault`

Returns the shared resource monitor.

```foundation
fn ResourceMonitorDefault() ResourceMonitor
```

#### `RevokeFirewallApp`

Closes the ports of an app; returns an empty text or the error.

```foundation
fn RevokeFirewallApp(bus Bus, backend FirewallBackend, id String) String
```

#### `RunDownload`

Runs one transfer per cancellation handle, reporting back on the UI.

```foundation
fn RunDownload<T>(stop Cancellable, counter DownloadProgress, $work transferable fn(Cancellable, DownloadProgress) T, $done fn(T) void) bool
```

#### `SafeHeadphoneVolume`

Returns the output volume in percent above which long listening on
headphones can harm hearing.

```foundation
fn SafeHeadphoneVolume() f64
```

#### `ScheduleCalendarSync`

Merge repeated edits before starting the next sync.

```foundation
fn ScheduleCalendarSync(provider String) void
```

#### `SecurityAttrOf`

Reads a security attribute from an a{sv} dictionary of fwupd.

```foundation
fn SecurityAttrOf(values Variant) SecurityAttr
```

#### `SelectKeyboardLayout`

Makes a layout the one in use and the first input source.

```foundation
fn SelectKeyboardLayout(id String) void
```

#### `ServerHost`

Returns the host of a server address, without scheme and path.

```foundation
fn ServerHost(server String) String
```

#### `ServicePresent`

Tells whether a bus name has an owner or can be started; it blocks.

```foundation
fn ServicePresent(bus Bus, name String) bool
```

#### `ServicePresentAsync`

Tells done whether a bus name has an owner or can be started.

```foundation
fn ServicePresentAsync(bus Bus, name String, $done fn(bool) void) void
```

#### `SessionManagerDefault`

Returns the session manager of the process.

```foundation
fn SessionManagerDefault() SessionManager
```

#### `SetAccountAutomaticLogin`

Turns automatic login of a user on or off.

```foundation
fn SetAccountAutomaticLogin(bus Bus, path String, enabled bool, $done fn(String) void) void
```

#### `SetAccountIconFile`

Sets the picture file of a user.

```foundation
fn SetAccountIconFile(bus Bus, path String, file String, $done fn(String) void) void
```

#### `SetAccountLocked`

Locks or unlocks a user.

```foundation
fn SetAccountLocked(bus Bus, path String, locked bool, $done fn(String) void) void
```

#### `SetAccountPassword`

Sets the password of a user with a hint.

```foundation
fn SetAccountPassword(bus Bus, path String, password String, hint String, $done fn(String) void) void
```

#### `SetAccountRealName`

Sets the full name of a user.

```foundation
fn SetAccountRealName(bus Bus, path String, name String, $done fn(String) void) void
```

#### `SetAccountType`

Makes a user standard (0) or an administrator (1).

```foundation
fn SetAccountType(bus Bus, path String, accountType i32, $done fn(String) void) void
```

#### `SetAccountUserName`

Sets the login name of a user.

```foundation
fn SetAccountUserName(bus Bus, path String, name String, $done fn(String) void) void
```

#### `SetBrightnessSoftwareBackend`

Sets how software dimming reaches the screen: the backend gets the
connector and the fraction of full brightness. Dimming asked for before
is passed on at once.

```foundation
fn SetBrightnessSoftwareBackend($backend fn(String, f64) void) void
```

#### `SetCarAccess`

Sets what a car may read; returns an empty text or the error.

```foundation
fn SetCarAccess(bus Bus, address String, kind String, state String) String
```

#### `SetCarTrustMode`

Sets the trust mode; returns an empty text or the error.

```foundation
fn SetCarTrustMode(bus Bus, mode String) String
```

#### `SetChargeThreshold`

Turns the charge end threshold of a battery on or off through UPower.

Done gets an empty text or the error.

```foundation
fn SetChargeThreshold(bus Bus, batteryName String, enabled bool, $done fn(String) void) void
```

#### `SetComputerName`

Sets the pretty name and the static name made from it.

Done gets an empty text or the error.

```foundation
fn SetComputerName(bus Bus, pretty String, $done fn(String) void) void
```

#### `SetDesktopAccountString`

Stores a value of the current user under the com.singularity.Desktop
extension of the accounts service, where the greeter reads it.

```foundation
fn SetDesktopAccountString(bus Bus, key String, value String, $done fn(String) void) void
```

#### `SetFanCurve`

Sets the curve of a fan; done gets an empty text or the error.

```foundation
fn SetFanCurve(bus Bus, id String, temps Ints, percents Ints, $done fn(String) void) void
```

#### `SetFirewallEnabled`

Switches the Sinty firewall on or off; firewalld is left to the system.
Returns an empty text or the error.

```foundation
fn SetFirewallEnabled(bus Bus, backend FirewallBackend, enabled bool) String
```

#### `SetFirewallProfile`

Sets the home or public profile; returns an empty text or the error.

```foundation
fn SetFirewallProfile(bus Bus, backend FirewallBackend, profile FirewallProfile) String
```

#### `SetGrantAllowed`

Switches a store grant on or off; done tells whether the store took it.

```foundation
fn SetGrantAllowed(bus Bus, category PrivacyCategory, grant Grant, allowed bool, $done fn(bool) void) void
```

#### `SetHomeDevice`

Sets attributes of a device, an a{sv}; returns an empty text or the
error.

```foundation
fn SetHomeDevice(bus Bus, id String, attributes Variant) String
```

#### `SetLocalRtc`

Makes the hardware clock keep local time or UTC.

```foundation
fn SetLocalRtc(bus Bus, local bool, $done fn(String) void) void
```

#### `SetNightLightTemperature`

Sets the night colour temperature, kept inside the range.

```foundation
fn SetNightLightTemperature(kelvin i32) void
```

#### `SetNtp`

Turns network time on or off; done gets an empty text or the error.

```foundation
fn SetNtp(bus Bus, active bool, $done fn(String) void) void
```

#### `SetPermission`

Stores the values of an app for an id of a table.

```foundation
fn SetPermission(bus Bus, table String, id String, appId String, values List, $done fn(bool) void) void
```

#### `SetPowerProfile`

Sets the active profile; done gets an empty text or the error.

```foundation
fn SetPowerProfile(bus Bus, serviceName String, profile String, $done fn(String) void) void
```

#### `SetProperty`

Writes one property; done gets an empty text or the error.

```foundation
fn SetProperty(bus Bus, remote Remote, property String, value Variant, $done fn(String) void) void
```

#### `SetSessionBrightness`

Sets a backlight or LED level through the login session, which lets the
user write it without root.

Subsystem is backlight or leds; done gets an empty text or the error.

```foundation
fn SetSessionBrightness(bus Bus, subsystem String, name String, level u32, $done fn(String) void) void
```

#### `SetTime`

Sets the clock to microseconds since 1970 UTC.

```foundation
fn SetTime(bus Bus, microseconds i64, $done fn(String) void) void
```

#### `SetTimezone`

Sets the system time zone; done gets an empty text or the error.

```foundation
fn SetTimezone(bus Bus, zone String, $done fn(String) void) void
```

#### `SettingBool`

Reads a boolean setting, or a fallback when the key is not installed.

```foundation
fn SettingBool(schema String, key String, fallback bool) bool
```

#### `SettingDouble`

Reads a real setting, or a fallback when the key is not installed.

```foundation
fn SettingDouble(schema String, key String, fallback f64) f64
```

#### `SettingInt`

Reads an integer setting, or a fallback when the key is not installed.

```foundation
fn SettingInt(schema String, key String, fallback i32) i32
```

#### `SettingText`

Reads a text setting, or a fallback when the key is not installed.

```foundation
fn SettingText(schema String, key String, fallback String) String
```

#### `ShellWords`

Splits a command line into words as a shell does, honouring single and
double quotes and backslashes; returns an empty list when unbalanced.

```foundation
fn ShellWords(line String) List
```

#### `SintyFirewallStatus`

Reads a Sinty firewall Status reply, (bsa(sbss)).

```foundation
fn SintyFirewallStatus(reply Variant) own FirewallStatus
```

#### `SintyPowerRemote`

Returns the address of the Sinty power daemon.

```foundation
fn SintyPowerRemote() Remote
```

#### `SortHistoryNewestFirst`

Sorts history entries newest first.

```foundation
fn SortHistoryNewestFirst(&entries Vec<UpdateHistoryEntry>) void
```

#### `StaticHostName`

Turns a pretty name into a valid static host name, such as my-laptop.

```foundation
fn StaticHostName(pretty String) String
```

#### `StopAccountCalendars`

Retires the active account sets and their timers.

```foundation
fn StopAccountCalendars() void
```

#### `StopBackgroundApp`

Stops a background app: its quit action first, then the stop command.

Done tells whether the app was stopped.

```foundation
fn StopBackgroundApp(bus Bus, app BackgroundApp, $done fn(bool) void) void
```

#### `StopWatchingDriveHealth`

Stops following the changes of a WatchDriveHealth subscription.

```foundation
fn StopWatchingDriveHealth(subscription u32) void
```

#### `StoreColorProfile`

Remembers the profile of a display in the desktop settings; an empty
path forgets it.

```foundation
fn StoreColorProfile(displayKey String, path String) void
```

#### `StoredColorProfile`

Returns the profile remembered for a display in the desktop settings,
or an empty text.

```foundation
fn StoredColorProfile(displayKey String) String
```

#### `StreamingCached`

Loads recent watches or featured titles for the current locale.

```foundation
fn StreamingCached(history bool) Vec<StreamingTitle>
```

#### `StreamingFeatured`

Ranks installed providers first within JustWatch results.

```foundation
fn StreamingFeatured(source String, limit i32) Vec<StreamingTitle>
```

#### `StreamingLocale`

Chooses the first language and country pair from the locale environment.

```foundation
fn StreamingLocale() StreamingRegion
```

#### `StreamingPlatformFor`

Looks up a supported service by its catalog identifier.

```foundation
fn StreamingPlatformFor(id String) Option<StreamingPlatform>
```

#### `StreamingService`

Maps backend package identifiers and deep links to a known provider.

```foundation
fn StreamingService(name String, url String) String
```

#### `StringsOf`

Returns an "as" property of an a{sv} dictionary, or an empty list.

```foundation
fn StringsOf(properties Variant, key String) List
```

#### `StripRemoteError`

Strips the remote error name GDBus prefixes to a D-Bus error message.

```foundation
fn StripRemoteError(message String) String
```

#### `Suspend`

Suspends the machine through the login manager.

Done gets an empty text or the error. A caller that locks the screen
first does so before calling this, as LockOnSuspend says.

```foundation
fn Suspend(bus Bus, $done fn(String) void) void
```

#### `TextOf`

Returns a text property of an a{sv} dictionary, or a fallback.

```foundation
fn TextOf(properties Variant, key String, fallback String) String
```

#### `TimedateRemote`

Returns the address of systemd-timedated on the system bus.

```foundation
fn TimedateRemote() Remote
```

#### `TimezonePlace`

Returns the position of the local time zone, as the sun schedule uses
before a location arrives.

```foundation
fn TimezonePlace() SunPlace
```

#### `ToggleHomeDevice`

Switches a device to the other state.

```foundation
fn ToggleHomeDevice(bus Bus, device HomeDevice) String
```

#### `ToggleNightLight`

Flips night light on or off.

```foundation
fn ToggleNightLight() void
```

#### `TrackAccountCalendars`

Starts and retires account sets from a ListAccounts reply.

```foundation
fn TrackAccountCalendars(rows Variant) List
```

#### `UDisksBlock`

Names the UDisks2 block device interface.

```foundation
fn UDisksBlock() String
```

#### `UDisksDrive`

Names the UDisks2 drive interface.

```foundation
fn UDisksDrive() String
```

#### `UDisksEncrypted`

Names the UDisks2 encrypted device interface.

```foundation
fn UDisksEncrypted() String
```

#### `UDisksFilesystem`

Names the UDisks2 filesystem interface.

```foundation
fn UDisksFilesystem() String
```

#### `UDisksLoop`

Names the UDisks2 loop device interface.

```foundation
fn UDisksLoop() String
```

#### `UDisksPartition`

Names the UDisks2 partition interface.

```foundation
fn UDisksPartition() String
```

#### `UDisksService`

Names the UDisks2 service on the system bus.

```foundation
fn UDisksService() String
```

#### `UPowerDeviceFor`

Finds the UPower object of a battery named like BAT0, or an empty text.

```foundation
fn UPowerDeviceFor(bus Bus, batteryName String, exact bool) String
```

#### `UPowerRemote`

Returns the address of the UPower daemon itself.

```foundation
fn UPowerRemote() Remote
```

#### `Uint32Of`

Returns a u32 property of an a{sv} dictionary, or a fallback.

```foundation
fn Uint32Of(properties Variant, key String, fallback u32) u32
```

#### `Uint64Of`

Returns a u64 property of an a{sv} dictionary, or a fallback.

```foundation
fn Uint64Of(properties Variant, key String, fallback u64) u64
```

#### `UpdateLocale`

Sets locale settings, keeping the current ones they do not replace.

Done gets an empty text or the error.

```foundation
fn UpdateLocale(bus Bus, settings List, current List, $done fn(String) void) void
```

#### `UpdateProviderCurrent`

Returns the update provider once it was found, or none while the
system is still being probed.

```foundation
fn UpdateProviderCurrent() Option<UpdateProvider>
```

#### `UpdateProviderDefault`

Finds the update service of the system, once per process, and hands
the provider to ready; later calls get the same provider.

```foundation
fn UpdateProviderDefault($ready fn(UpdateProvider) void) void
```

#### `UpdateStateOf`

Reads a state name such as up-to-date; unknown names are Unknown.

```foundation
fn UpdateStateOf(value String) UpdateState
```

#### `UpdateSunSchedule`

Writes today's sunset and sunrise of a position into the sun schedule
settings.

```foundation
fn UpdateSunSchedule(place SunPlace) void
```

#### `UpdatedObject`

Reads an answer body as a JSON object; anything else is empty.

```foundation
fn UpdatedObject(body String) own Object
```

#### `UpdatedRequest`

Sends an HTTP request to the updated daemon on a worker thread and
hands done the body of a 2xx answer, or the error; each step waits at
most seconds.

```foundation
fn UpdatedRequest(method String, path String, seconds u32, $done fn(Result<String, String>) void) void
```

#### `UpdatedSocket`

Returns the local socket of the system image update service.

```foundation
fn UpdatedSocket() String
```

#### `UserAutostartDirectory`

Returns the directory of the user autostart entries.

```foundation
fn UserAutostartDirectory() String
```

#### `ValidConsentToken`

Tells whether a consent token of the updated daemon is 64 hexadecimal
digits.

```foundation
fn ValidConsentToken(token String) bool
```

#### `VariantInts`

Makes an "ai" value of a list of i32 values.

```foundation
fn VariantInts(values Ints) Variant
```

#### `VerifyFirmwareChecksum`

Checks a downloaded file against a hexadecimal SHA-1, SHA-256 or
SHA-512 checksum; any other length is not checked.

```foundation
fn VerifyFirmwareChecksum(path String, expected String) Result<void, String>
```

#### `VoiceOf`

Chooses the first modem by object path and gives incoming calls priority.

```foundation
fn VoiceOf(objects Variant) VoiceState
```

#### `VoiceTone`

Sends a DTMF tone over an active call.

```foundation
fn VoiceTone(bus Bus, path String, tone String, $done fn(String) void) void
```

#### `WatchAccountUsers`

Reports users added to or deleted from the accounts service.

The handler gets the object path and true for an added user.

```foundation
fn WatchAccountUsers(bus Bus, $changed fn(String, bool) void) [2]u32
```

#### `WatchBackgroundApps`

Reports changes of the background apps and of the monitor itself.

```foundation
fn WatchBackgroundApps(bus Bus, $changed fn() void) [2]u32
```

#### `WatchCarKit`

Reports car kit signals; AccessRequested gives the address, name and
kind, other signals empty texts.

```foundation
fn WatchCarKit(bus Bus, $changed fn(String, String, String, String) void) u32
```

#### `WatchCarLink`

Reports car link property changes and changes of the paired radios.

```foundation
fn WatchCarLink(bus Bus, $changed fn(Option<Variant>) void) [2]u32
```

#### `WatchDeviceAccess`

Reports changes of the grants of a device.

```foundation
fn WatchDeviceAccess(bus Bus, device String, $changed fn() void) u32
```

#### `WatchDriveHealth`

Follows the changes the service announces; returns the subscription
to pass to StopWatchingDriveHealth, or 0 without a system bus.

```foundation
fn WatchDriveHealth($changed fn(DriveHealthChange) void) u32
```

#### `WatchFanChannels`

Reports when the fan channels change.

```foundation
fn WatchFanChannels(bus Bus, $changed fn() void) u32
```

#### `WatchFirmware`

Calls a handler when fwupd reports a change of its devices or state:
every signal of its interface, Changed and the Device ones; returns the
subscription for sinty.Bus.Unsubscribe.

```foundation
fn WatchFirmware(bus Bus, $changed fn() void) u32
```

#### `WatchHomeHub`

Reports home changes, with an empty device id, and doorbell rings, with
the camera id and the snapshot path.

```foundation
fn WatchHomeHub(bus Bus, $changed fn(String, String) void) [2]u32
```

#### `WatchLocale`

Reports changes of the system locale settings.

```foundation
fn WatchLocale(bus Bus, $changed fn() void) u32
```

#### `WatchMediaPlayers`

Reports media players that appear, with true, or leave, with false.

```foundation
fn WatchMediaPlayers(bus Bus, $changed fn(String, bool) void) u32
```

#### `WatchMinutes`

Calls tick at the start of every minute, as clocks in the panel need.

```foundation
fn WatchMinutes($tick fn() void) own MinuteClock
```

#### `WatchNavigation`

Reports changed navigation properties, to Apply on a state.

```foundation
fn WatchNavigation(bus Bus, $changed fn(Variant) void) u32
```

#### `WatchNavigationService`

Reports when the navigation service appears or goes away.

```foundation
fn WatchNavigationService(bus Bus, $changed fn(bool) void) u32
```

#### `WatchNowPlaying`

Reports changes of what a media player plays.

```foundation
fn WatchNowPlaying(bus Bus, player String, $changed fn() void) u32
```

#### `WatchOfonoCalls`

Reports calls oFono adds, with true, or removes, with false, by object
path.

```foundation
fn WatchOfonoCalls(bus Bus, $changed fn(String, bool) void) [2]u32
```

#### `WatchOnBattery`

Calls a handler with the new value whenever the system goes on or off
battery.

```foundation
fn WatchOnBattery(bus Bus, $changed fn(bool) void) u32
```

#### `WatchOrganization`

Reports changes of the management state.

```foundation
fn WatchOrganization(bus Bus, $changed fn() void) u32
```

#### `WatchPermissions`

Reports changed entries; the handler gets the table and the id.

```foundation
fn WatchPermissions(bus Bus, $changed fn(String, String) void) u32
```

#### `WatchPowerProfile`

Reports changes of the active profile of a daemon; the handler gets the
new profile, or an empty text when it must be read again.

```foundation
fn WatchPowerProfile(bus Bus, serviceName String, $changed fn(String) void) u32
```

#### `WatchPowerProfilesDaemons`

Reports when either power profiles daemon appears or goes away.

```foundation
fn WatchPowerProfilesDaemons(bus Bus, $changed fn() void) [2]u32
```

#### `WatchPowerState`

Reports changes of the display device, to read the state again.

```foundation
fn WatchPowerState(bus Bus, $changed fn() void) u32
```

#### `WatchProperties`

Reports property changes of an interface.

The handler gets the changed values as a{sv} and the names of the
properties that changed without a value.

```foundation
fn WatchProperties(bus Bus, remote Remote, $changed fn(Variant, List) void) u32
```

#### `WatchSignal`

Reports a signal of an interface; the handler gets its parameters.

```foundation
fn WatchSignal(bus Bus, remote Remote, member String, $handler fn(Variant) void) u32
```

#### `WatchTimedate`

Reports every change of the clock settings.

```foundation
fn WatchTimedate(bus Bus, $changed fn() void) u32
```

#### `WatchUDisks`

Runs changed once a burst of UDisks2 changes settles: objects or
interfaces added or removed, or properties changed. The watch lives
until Stop.

```foundation
fn WatchUDisks(bus Bus, $changed fn() void) UDisksWatch
```

#### `WatchVoice`

Reports changes to modems, calls and call states on the system bus.

```foundation
fn WatchVoice(bus Bus, $changed fn() void) [3]u32
```

#### `WithdrawHubItem`

Withdraws an item from the hub, when the hub runs.

```foundation
fn WithdrawHubItem(bus Bus, account String, id String) void
```
