# Foundation API Reference

## Package `sinty.system`

### Types

#### `Autostart`

Reads and changes the autostart entries of the user, over the entries
of the system.

```foundation
struct Autostart
```

Fields:

- `Directory String`

  Holds the user autostart directory.

##### Methods

###### `AddApp`

Makes an app start at login from its desktop file; tells whether the
entry was written.

```foundation
fn AddApp(self, desktopId String, sourcePath String, name String, command String, icon String) bool
```

###### `AddCommand`

Makes a command start at login; tells whether the entry was written.

```foundation
fn AddCommand(self, command String) bool
```

###### `Clone`

Copies the directories into an independent autostart reader.

```foundation
fn Clone(self) Autostart
```

###### `Contains`

Tells whether an app id starts at login.

```foundation
fn Contains(self, desktopId String) bool
```

###### `Entries`

Lists the desktop files of the user directory in name order.

```foundation
fn Entries(self) List
```

###### `IsSystemEntry`

Tells whether a path lies outside the user directory.

```foundation
fn IsSystemEntry(self, path String) bool
```

###### `LaunchableEntries`

Lists the entries that launch at login on a desktop.

```foundation
fn LaunchableEntries(self, desktop String) List
```

###### `Remove`

Stops an entry from starting at login, hiding a system entry behind
a user one; tells whether it worked.

```foundation
fn Remove(self, path String) bool
```

###### `VisibleEntries`

Lists the entries Settings shows.

```foundation
fn VisibleEntries(self) List
```

#### `AutostartEntry`

Holds an autostart entry file and where it comes from.

```foundation
struct AutostartEntry
```

Fields:

- `Path String`

  Holds the path of the file.
- `Kind AutostartKind`

  Holds where it comes from.

#### `BatteryHealth`

Holds the health of one battery as the kernel reports it.

```foundation
struct BatteryHealth
```

Fields:

- `Name String`

  Holds the power supply name, such as BAT0.
- `Path String`

  Holds the sysfs directory.
- `Model String`

  Holds the model name.
- `Status String`

  Holds the charging status.
- `Level i32`

  Holds the charge in percent, or -1.
- `Full f64`

  Holds the full energy or charge now.
- `Design f64`

  Holds the full energy or charge when new.
- `Cycles i32`

  Holds the charge cycles, or -1.
- `ChargeLimit i32`

  Holds the charge end threshold in percent, or -1.

##### Methods

###### `Health`

Returns the full capacity left in percent of the design, or -1.

```foundation
fn Health(self) i32
```

###### `LimitSupported`

Tells whether the battery takes a charge end threshold.

```foundation
fn LimitSupported(self) bool
```

###### `Refresh`

Reads the battery again.

```foundation
fn Refresh(&self) void
```

#### `BusyProcess`

Names the process that used the most processor time between two
snapshots and its share of one core in percent over some seconds.

```foundation
struct BusyProcess
```

Fields:

- `Name String`

  Holds the process name, or an empty text.
- `Share f64`

  Holds the share of one core in percent.

#### `CameraClient`

An app that is receiving pictures from a camera.

```foundation
struct CameraClient
```

Implements: `Cloner<CameraClient>`.

Fields:

- `Name String`

  Holds the name the app gave to its stream, such as "Firefox".
- `AppId String`

  Holds the portal app id when the app came through a portal, or "".
- `Pid i32`

  Holds the process id of the app, or 0 when unknown.
- `Binary String`

  Holds the executable name of the app, or "".

##### Methods

###### `Clone`

Returns a separate copy.

```foundation
fn Clone(self) CameraClient
```

#### `CapacityReading`

Holds how full a file system is.

```foundation
struct CapacityReading
```

Fields:

- `Label String`

  Holds the mount point.
- `UsedBytes u64`

  Holds the used bytes.
- `TotalBytes u64`

  Holds the size in bytes.

##### Methods

###### `Fraction`

Returns the used share from 0 to 1, or -1 for an empty size.

```foundation
fn Fraction(self) f64
```

#### `CaptureClients`

The apps that are using the cameras and the microphones.

```foundation
struct CaptureClients
```

Fields:

- `Cameras Vec<CameraClient>`
- `Microphones Vec<CameraClient>`

#### `ClipboardHolder`

Holds clipboard content the process offers to other programs.

The offer ends when the holder is dropped.

```foundation
struct ClipboardHolder
```

##### Methods

###### `Active`

Tells whether the offer still owns the clipboard.

```foundation
fn Active(self) bool
```

#### `ClockReading`

Holds the clock of one CPU policy.

```foundation
struct ClockReading
```

Fields:

- `Label String`

  Holds the policy name.
- `Khz i32`

  Holds the clock in kHz.
- `MaxKhz i32`

  Holds the top clock in kHz, 0 when unknown.

##### Methods

###### `Fraction`

Returns the clock as a fraction of the top, or -1 when unknown.

```foundation
fn Fraction(self) f64
```

#### `ColorProfile`

Describes a display color profile on disk.

```foundation
struct ColorProfile
```

Implements: `Cloner<ColorProfile>`.

Fields:

- `Path String`

  Holds the path of the ICC file.
- `Title String`

  Holds the description the profile carries, or its file name.
- `User bool`

  Tells whether the profile belongs to the user.

##### Methods

###### `Clone`

Returns an owned copy for collections.

```foundation
fn Clone(self) ColorProfile
```

###### `Copy`

Returns an owned copy.

```foundation
fn Copy(self) ColorProfile
```

#### `Coordinates`

Holds a place on Earth in degrees.

```foundation
struct Coordinates
```

Fields:

- `Latitude f64`

  Holds the latitude, north positive.
- `Longitude f64`

  Holds the longitude, east positive.

#### `Ddc`

Talks DDC/CI to a monitor over an i2c-dev bus such as /dev/i2c-4.

```foundation
struct Ddc
```

Fields:

- `DevicePath String`

  Holds the i2c-dev device path.

##### Methods

###### `GetVcp`

Reads a VCP feature such as brightness.

```foundation
fn GetVcp(self, code u8) Option<VcpValue>
```

###### `SetVcp`

Sets a VCP feature such as brightness.

```foundation
fn SetVcp(self, code u8, value u16) bool
```

#### `DeviceSecurity`

Holds what the computer offers to protect itself: the TPM, Secure Boot
and disk encryption.

```foundation
struct DeviceSecurity
```

Fields:

- `Root String`

  Holds a directory standing for /, empty for the real system.
- `TpmPresent bool`

  Tells whether a TPM is present.
- `TpmVersion String`

  Holds the TPM version, 2.0 or 1.2, or an empty text.
- `SecureBoot SecureBootState`

  Holds the Secure Boot state.
- `Encryption EncryptionState`

  Holds the encryption state.
- `EncryptionMethod String`

  Names the encryption, such as LUKS or fscrypt.
- `EncryptionScope String`

  Tells what is encrypted: system, home or an empty text.

##### Methods

###### `ReadAll`

Reads the TPM, Secure Boot and encryption; home is the home
directory of the user.

```foundation
fn ReadAll(&self, home String) void
```

###### `ReadEncryption`

Reads whether the system or the home directory is encrypted.

```foundation
fn ReadEncryption(&self, home String) void
```

###### `ReadSecureBoot`

Reads the Secure Boot state from the UEFI variables.

```foundation
fn ReadSecureBoot(&self) void
```

###### `ReadTpm`

Reads whether a TPM is present and its version.

```foundation
fn ReadTpm(&self) void
```

#### `DrmFdIndex`

Remembers which file descriptors of each process are DRM devices, so a
sampler reads only those fdinfo files and rescans a process rarely.

```foundation
struct DrmFdIndex
```

##### Methods

###### `Begin`

Starts a pass over the processes.

```foundation
fn Begin(&self) void
```

###### `Finish`

Ends a pass and forgets the processes that did not show up.

```foundation
fn Finish(&self) void
```

###### `Lookup`

Returns the DRM descriptors of a process fd directory, or nothing
when it cannot be read; key names the process.

```foundation
fn Lookup(&self, fdPath String, key String) Option<List>
```

#### `DurableFile`

Saves a file away from the calling thread: each write replaces the
contents still waiting, and the file is replaced in one step so a crash
leaves either the old or the new contents.

```foundation
struct DurableFile
```

##### Methods

###### `Flush`

Waits until every queued write has reached the disk.

```foundation
fn Flush(self) void
```

###### `Mode`

Returns the permissions given to the file.

```foundation
fn Mode(self) i32
```

###### `Path`

Returns the file written.

```foundation
fn Path(self) String
```

###### `Write`

Queues contents to be written; only the latest queued contents are
kept.

```foundation
fn Write(self, contents String) void
```

#### `EdidFacts`

Holds what a display's EDID tells about it.

```foundation
struct EdidFacts
```

Fields:

- `Id String`

  Holds a stable id of the panel, empty when the EDID is too short.
- `Emissive bool`

  Tells whether the panel makes its own light, such as OLED.

#### `FanReading`

Holds one fan and its PWM control.

```foundation
struct FanReading
```

Fields:

- `Label String`

  Holds the chip and label.
- `Rpm i32`

  Holds the speed.
- `Chip String`

  Holds the hwmon chip name.
- `HwmonPath String`

  Holds the hwmon directory.
- `Channel i32`

  Holds the fan channel number.
- `PwmChannel i32`

  Holds the PWM channel number, 0 without one.
- `Pwm i32`

  Holds the PWM duty 0 to 255, -1 when unknown.
- `PwmEnable i32`

  Holds the PWM enable value, -1 when unknown.

##### Methods

###### `AutoPoints`

Reads the firmware curve points into temperatures and duties.

```foundation
fn AutoPoints(self, &temps List, &pwms List) void
```

###### `Copy`

Returns a copy of the reading.

```foundation
fn Copy(self) FanReading
```

###### `Mode`

Returns who drives the fan.

```foundation
fn Mode(self) FanMode
```

###### `PwmFraction`

Returns the duty from 0 to 1, or -1 when unknown.

```foundation
fn PwmFraction(self) f64
```

#### `FirewallRule`

Describes ports opened for an app or a service.

```foundation
struct FirewallRule
```

Fields:

- `Id String`

  Holds the rule id.
- `Label String`

  Holds the name shown for the rule.
- `Ports List`

  Holds the ports, such as 22/tcp or 6000-6010/udp.
- `PublicToo bool`

  Tells whether the ports open on public networks too.
- `Removable bool`

  Tells whether the desktop made the rule and may remove it.

##### Methods

###### `PortsText`

Returns the ports as people read them, such as 22 TCP, 53 UDP.

```foundation
fn PortsText(self) String
```

#### `GridCell`

Holds a grid cell position.

```foundation
struct GridCell
```

Fields:

- `X i32`

  Holds the column coordinate.
- `Y i32`

  Holds the row coordinate.

#### `HotCornerHit`

Tells which hot corner the pointer hints and whether it arms.

```foundation
struct HotCornerHit
```

Fields:

- `HintCorner i32`

  Holds the hinted corner index, or -1.
- `Arm bool`

  Tells whether the action of the hinted corner should arm.

#### `HotCornerSetup`

Holds the setup of the two hot corners of an edge.

```foundation
struct HotCornerSetup
```

Fields:

- `Width i32`

  Holds the width of the edge.
- `CornerSize i32`

  Holds the size of the hint area of a corner.
- `EdgeTrigger i32`

  Holds the distance from the edge that arms a corner.
- `LeftEnabled bool`

  Tells whether the left corner works.
- `RightEnabled bool`

  Tells whether the right corner works.
- `LeftCorner i32`

  Holds the index of the left corner.
- `RightCorner i32`

  Holds the index of the right corner.

#### `Hsv`

Holds a color as hue, saturation and value.

```foundation
struct Hsv
```

Fields:

- `Hue f64`

  Holds the hue in degrees, from 0 up to 360.
- `Saturation f64`

  Holds the saturation, from 0 to 1.
- `Value f64`

  Holds the value, from 0 to 1.

#### `InputSource`

Describes one keyboard layout or layout variant.

```foundation
struct InputSource
```

Fields:

- `Id String`

  Holds the XKB id, layout or layout+variant.
- `Name String`

  Holds the readable name.
- `Description String`

  Holds the description, the XKB id.

#### `JournalBoot`

Holds one boot recorded in the journal.

```foundation
struct JournalBoot
```

Fields:

- `Id String`

  Holds the boot id.
- `FirstTime u64`

  Holds the time of the first entry, in microseconds since 1970.
- `LastTime u64`

  Holds the time of the last entry, in microseconds since 1970.
- `Entries u64`

  Counts the entries of the boot.

#### `JournalEntry`

Holds one entry of the system journal.

```foundation
struct JournalEntry
```

Fields:

- `Time i64`

  Holds the wall clock time in microseconds since 1970.
- `Priority i32`

  Holds the syslog priority, 0 for emergencies up to 7 for debug.
- `Pid i32`

  Holds the process id.
- `Identifier String`

  Holds the syslog identifier.
- `Unit String`

  Holds the systemd unit.
- `Boot String`

  Holds the boot id.
- `Message String`

  Holds the message.

#### `KeyboardBacklight`

Describes the keyboard backlight LED of the machine.

```foundation
struct KeyboardBacklight
```

Fields:

- `Name String`

  Holds the LED name under /sys/class/leds.
- `Path String`

  Holds the LED directory.
- `MaxBrightness i32`

  Holds the top raw level, at least 1.
- `RawLevel i32`

  Holds the raw level last read or set.

##### Methods

###### `HardwareChangePath`

Returns the file the kernel marks when the firmware changes the
level, for a caller to watch.

```foundation
fn HardwareChangePath(self) String
```

###### `Levels`

Counts the steps, off included.

```foundation
fn Levels(self) i32
```

###### `NextLevel`

Returns the percent of the next level, wrapping from full to off.

```foundation
fn NextLevel(self) f64
```

###### `Percent`

Returns the brightness in percent.

```foundation
fn Percent(self) f64
```

###### `RawFor`

Returns the raw level of a brightness in percent.

```foundation
fn RawFor(self, percent f64) i32
```

###### `Read`

Reads the level again; tells whether it moved.

```foundation
fn Read(&self) bool
```

###### `Step`

Returns the percent one step up or down from now.

```foundation
fn Step(self, up bool) f64
```

#### `LineChange`

Describes one change between two versions of a text.

```foundation
struct LineChange
```

Fields:

- `Kind LineChangeKind`

  Tells what happened.
- `Start i32`

  Holds the first line in the new text, counted from 0.
- `Count i32`

  Counts the new lines; 0 for a deletion.
- `OldStart i32`

  Holds the first line in the old text, counted from 0.
- `OldLines List`

  Holds the removed lines.

#### `LocalSunTimes`

Holds sunrise and sunset as local HH:MM clock texts.

```foundation
struct LocalSunTimes
```

Fields:

- `Day SunDay`

  Tells whether the day has a sunrise and a sunset.
- `Sunrise String`

  Holds the local sunrise, empty without one.
- `Sunset String`

  Holds the local sunset, empty without one.

#### `NvidiaSample`

Holds one sample of an NVIDIA GPU.

```foundation
struct NvidiaSample
```

Fields:

- `Name String`

  Holds the name of the board.
- `Celsius i32`

  Holds the temperature in degrees.
- `Watts f64`

  Holds the board power in watts.
- `Utilization f64`

  Holds the utilization from 0 to 1, or -1.
- `VramUsed i64`

  Holds the used memory in bytes, or -1.
- `VramTotal i64`

  Holds the total memory in bytes, or -1.

#### `PixelSize`

Holds a width and a height in pixels.

```foundation
struct PixelSize
```

Fields:

- `Width i32`

  Holds the width.
- `Height i32`

  Holds the height.

#### `PortRange`

Holds a parsed port range.

```foundation
struct PortRange
```

Fields:

- `First i64`

  Holds the first port.
- `Last i64`

  Holds the last port.
- `Protocol String`

  Holds tcp or udp.

#### `PowerReading`

Holds one power rail.

```foundation
struct PowerReading
```

Fields:

- `Label String`

  Holds the chip and label.
- `Milliwatts i32`

  Holds the power in milliwatts.

#### `ProcessGpuUsage`

Measures how busy each process keeps the GPU and how much GPU memory it
holds, from the DRM fdinfo files under a proc directory.

```foundation
struct ProcessGpuUsage
```

Fields:

- `ProcRoot String`

  Holds the proc directory, /proc on the real machine.

##### Methods

###### `Busy`

Returns the share of a GPU engine a process kept busy, in percent.

```foundation
fn Busy(self, pid i32) f64
```

###### `HasClients`

Tells whether any process uses the GPU.

```foundation
fn HasClients(self) bool
```

###### `Memory`

Returns the GPU memory a process holds, in bytes.

```foundation
fn Memory(self, pid i32) i64
```

###### `Sample`

Reads every process again; call it on a timer.

```foundation
fn Sample(&self) void
```

###### `SampleAt`

Reads every process at a monotonic time in nanoseconds.

```foundation
fn SampleAt(&self, now i64) void
```

#### `ProcessNetworkUsage`

Measures the network rate of each process between samples.

```foundation
struct ProcessNetworkUsage
```

##### Methods

###### `Apply`

Updates the rates from connection counters read at a monotonic time
in microseconds.

```foundation
fn Apply(&self, &sockets Queue<SocketCounters>, now i64) void
```

###### `ReceivedRate`

Returns the bytes per second a process received.

```foundation
fn ReceivedRate(self, pid i32) f64
```

###### `Sample`

Reads the connections again and updates the rates.

```foundation
fn Sample(&self) void
```

###### `SentRate`

Returns the bytes per second a process sent.

```foundation
fn SentRate(self, pid i32) f64
```

#### `ResourceMonitor`

Watches memory and processor use and tells when to warn.

```foundation
struct ResourceMonitor
```

##### Methods

###### `Check`

Checks the readings of a meminfo and a stat text at a monotonic time
in microseconds; call it every ResourceCheckSeconds.

```foundation
fn Check(&self, meminfo String, stat String, now i64) ResourceAlert
```

###### `CheckNow`

Checks the live /proc files.

```foundation
fn CheckNow(&self, now i64) ResourceAlert
```

###### `StillBusy`

Tells whether the processor is still busy, as a spike alert needs
before it names the process.

```foundation
fn StillBusy(self) bool
```

#### `Rgb`

Holds a color as red, green and blue, each from 0 to 1.

```foundation
struct Rgb
```

Fields:

- `Red f64`

  Holds the red channel.
- `Green f64`

  Holds the green channel.
- `Blue f64`

  Holds the blue channel.

#### `SealedLogWriter`

Writes the events of one component to the sealed log.

```foundation
struct SealedLogWriter
```

Fields:

- `Component String`

  Holds the component name.

##### Methods

###### `Log`

Sends one event with up to three numbers; false when the event is
unknown to the component's family or the daemon cannot be reached.

```foundation
fn Log(self, event String, numbers [u64]) bool
```

#### `SensorMonitor`

Reads the temperatures, fans, power rails, clocks and GPU load of the
machine from sysfs and procfs.

Refresh reads everything once; a caller runs it on a timer, off the UI
thread when it likes, and reads the results between refreshes.

```foundation
struct SensorMonitor
```

Fields:

- `SysfsRoot String`

  Holds a directory that stands in for / in tests, or an empty text.
- `CpuHint String`

  Holds a chip or label part that marks CPU sensors on this machine.
- `GpuHint String`

  Holds a chip or label part that marks GPU sensors on this machine.
- `GpuSampling bool`

  Tells whether GPU load and memory are sampled.
- `CpuMillidegrees i32`

  Holds the hottest CPU sensor in millidegrees, or -1.
- `GpuMillidegrees i32`

  Holds the hottest GPU sensor in millidegrees, or -1.
- `SystemMillidegrees i32`

  Holds the hottest other sensor in millidegrees, or -1.
- `CpuKhz i32`

  Holds the fastest CPU clock in kHz, or -1.
- `Available bool`

  Tells whether anything could be read.
- `GpuPowerMilliwatts i32`

  Holds the NVIDIA board power in milliwatts, or -1.
- `GpuUtilization f64`

  Holds the GPU utilization from 0 to 1, or -1.
- `VramUsedBytes i64`

  Holds the used GPU memory in bytes, or -1.
- `VramTotalBytes i64`

  Holds the total GPU memory in bytes, or -1.

##### Methods

###### `ApplyNvidia`

Applies NVIDIA samples, or clears them when there are none.

```foundation
fn ApplyNvidia(&self, $samples Option<own Queue<NvidiaSample>>) void
```

###### `Clocks`

Returns copies of the clocks, fastest first.

```foundation
fn Clocks(&self) own Queue<ClockReading>
```

###### `FanChannels`

Returns the fans that spin now and those of chips known to stop
their fans when idle, for fan control.

```foundation
fn FanChannels(&self) own Queue<FanReading>
```

###### `Fans`

Returns the fans that spin now.

```foundation
fn Fans(&self) own Queue<FanReading>
```

###### `PowerRails`

Returns copies of the power rails.

```foundation
fn PowerRails(&self) own Queue<PowerReading>
```

###### `Readings`

Returns copies of the temperature readings.

```foundation
fn Readings(&self) own Queue<SensorReading>
```

###### `Refresh`

Reads every sensor once and updates the published values.

```foundation
fn Refresh(&self) void
```

#### `SensorReading`

Holds one temperature sensor as the kernel reports it.

```foundation
struct SensorReading
```

Fields:

- `Label String`

  Holds the chip and label.
- `Millidegrees i32`

  Holds the temperature in millidegrees.
- `Kind SensorKind`

  Holds what the sensor measures.
- `LimitMillidegrees i32`

  Holds the limit in millidegrees, reported or assumed.
- `LimitIsReported bool`

  Tells whether the hardware reported the limit.
- `Level Severity`

  Holds how close the sensor is to the limit.
- `IsLabelled bool`

  Tells whether the driver named the sensor.

##### Methods

###### `Copy`

Returns a copy of the reading.

```foundation
fn Copy(self) SensorReading
```

###### `HeatFraction`

Returns how full a heat bar from room temperature to the limit is.

```foundation
fn HeatFraction(self) f64
```

###### `MarginMillidegrees`

Returns the degrees left before the limit, in millidegrees.

```foundation
fn MarginMillidegrees(self) i32
```

#### `SocketCounters`

Describes the traffic counters of one TCP connection.

```foundation
struct SocketCounters
```

Fields:

- `Key String`

  Holds the local and remote endpoints.
- `Pid i32`

  Holds the owning process.
- `Sent u64`

  Holds the bytes sent.
- `Received u64`

  Holds the bytes received.

#### `SunTimes`

Holds sunrise and sunset in minutes after midnight UTC.

```foundation
struct SunTimes
```

Fields:

- `Day SunDay`

  Tells whether the day has a sunrise and a sunset.
- `SunriseUtc f64`

  Holds the sunrise in minutes after midnight UTC.
- `SunsetUtc f64`

  Holds the sunset in minutes after midnight UTC.

#### `SwipeKey`

Holds one key of an on-screen keyboard for swipe typing.

```foundation
struct SwipeKey
```

Fields:

- `Codepoint u32`

  Holds the Unicode code point of the key.
- `X f64`

  Holds the key centre across.
- `Y f64`

  Holds the key centre down.

#### `TextMap`

Maps texts to texts, keeping the order keys were first set.

```foundation
struct TextMap
```

##### Methods

###### `Copy`

Returns a copy of the map.

```foundation
fn Copy(self) TextMap
```

###### `Get`

Returns the value of a key, or an empty text.

```foundation
fn Get(self, key String) String
```

###### `Has`

Tells whether a key is set.

```foundation
fn Has(self, key String) bool
```

###### `KeyAt`

Returns the key at a position, in insertion order.

```foundation
fn KeyAt(self, index i32) String
```

###### `Keys`

Returns the keys in insertion order.

```foundation
fn Keys(self) List
```

###### `Len`

Counts the keys.

```foundation
fn Len(self) i32
```

###### `Remove`

Removes a key; tells whether it was set.

```foundation
fn Remove(&self, key String) bool
```

###### `Set`

Sets the value of a key.

```foundation
fn Set(&self, key String, value String) void
```

###### `ValueAt`

Returns the value at a position, in insertion order.

```foundation
fn ValueAt(self, index i32) String
```

#### `TileNode`

Holds one node of a tile layout: a tile, or a split of two nodes.

```foundation
struct TileNode
```

Fields:

- `Tile String`

  Names the tile of a leaf; empty for a split.
- `Horizontal bool`

  Tells whether a split places its children side by side.
- `Ratio f64`

  Holds the share of the first child, from 0.05 to 0.95.
- `Start Option<own TileNode>`

  Holds the first child of a split.
- `End Option<own TileNode>`

  Holds the second child of a split.

##### Methods

###### `Copy`

Returns a deep copy of the node.

```foundation
fn Copy(&self) own TileNode
```

###### `Count`

Counts the tiles under the node.

```foundation
fn Count(&self) i32
```

###### `IsLeaf`

Tells whether the node is a tile.

```foundation
fn IsLeaf(self) bool
```

#### `TileRect`

Holds a tile area as fractions of the whole layout.

```foundation
struct TileRect
```

Fields:

- `X f64`

  Holds the left edge.
- `Y f64`

  Holds the top edge.
- `Width f64`

  Holds the width.
- `Height f64`

  Holds the height.

#### `TileTree`

Holds a tiling layout as a binary tree of splits.

Every change reports whether it happened, so the owner can redraw.

```foundation
struct TileTree
```

##### Methods

###### `Add`

Adds a tile next to the last one, alternating the split direction.

```foundation
fn Add(&self, id String) bool
```

###### `Contains`

Tells whether the layout holds a tile.

```foundation
fn Contains(&self, id String) bool
```

###### `Geometry`

Returns the area of a tile as fractions of the layout.

```foundation
fn Geometry(&self, id String) Option<TileRect>
```

###### `IsEmpty`

Tells whether the layout holds no tile.

```foundation
fn IsEmpty(&self) bool
```

###### `Move`

Moves a tile into a zone of another tile.

```foundation
fn Move(&self, id String, target String, zone TileZone) bool
```

###### `Neighbor`

Returns the closest tile in a direction, or an empty text.

```foundation
fn Neighbor(&self, id String, direction TileDirection) String
```

###### `Remove`

Removes a tile; its sibling takes the freed space.

```foundation
fn Remove(&self, id String) bool
```

###### `ReplaceRoot`

Replaces the whole layout.

```foundation
fn ReplaceRoot(&self, $node Option<own TileNode>) void
```

###### `Root`

Returns a copy of the root node, if any.

```foundation
fn Root(&self) Option<own TileNode>
```

###### `Size`

Counts the tiles.

```foundation
fn Size(&self) i32
```

###### `Split`

Splits a tile to place a new one in a zone of it.

An empty or unknown target splits the whole layout.

```foundation
fn Split(&self, target String, id String, zone TileZone) bool
```

###### `Swap`

Exchanges the places of two tiles.

```foundation
fn Swap(&self, first String, second String) bool
```

###### `Tiles`

Returns the tile ids in layout order.

```foundation
fn Tiles(&self) List
```

###### `ToJson`

Writes the layout as JSON; an empty layout is null.

```foundation
fn ToJson(&self) String
```

#### `UeventWatch`

/ A watch on kernel device events; it lasts until Stop.

```foundation
struct UeventWatch
```

##### Methods

###### `Stop`

/ Removes the watch and releases the udev monitor.

```foundation
fn Stop(self) void
```

#### `UpdateConfig`

Holds the update settings of singularity/updates.conf.

```foundation
struct UpdateConfig
```

Fields:

- `Backend UpdateBackend`

  Holds the chosen backend.
- `AtomicName String`

  Holds the name shown for the atomic provider.
- `AtomicOnSession bool`

  Tells whether the atomic provider is on the session bus.
- `AtomicBusName String`

  Holds the bus name of the atomic provider.
- `AtomicObjectPath String`

  Holds the object path of the atomic provider.
- `SourcePath String`

  Holds the file read, or an empty text.

#### `UtilizationMonitor`

Measures processor, memory, swap, disk and file system use.

```foundation
struct UtilizationMonitor
```

Fields:

- `ProcRoot String`

  Holds a fake root for tests, or an empty text for the machine.
- `CpuFraction f64`

  Holds the busy share of all cores, or -1.
- `MemoryFraction f64`

  Holds the used memory share, or -1.
- `MemoryUsedBytes u64`

  Holds the used memory in bytes.
- `MemoryTotalBytes u64`

  Holds the memory size in bytes.
- `SwapFraction f64`

  Holds the used swap share, or -1 without swap.

##### Methods

###### `Filesystems`

Reads the size and use of the real file systems in the mount table.
It blocks while each file system answers, so run it seldom, such as
once a minute.

```foundation
fn Filesystems(self) own Queue<CapacityReading>
```

###### `Memory`

Returns what the monitor keeps between polls, so a later poll can
resume from it with ResumeUtilizationMonitor.

```foundation
fn Memory(self) String
```

###### `Poll`

Reads processor, memory and disks; call it every two seconds.
Returns the per core and per disk readings.

```foundation
fn Poll(&self) own UtilizationRows
```

###### `PollAt`

Reads processor, memory and disks at a monotonic time in
microseconds.

```foundation
fn PollAt(&self, now i64) own UtilizationRows
```

###### `RealFilesystem`

Tells whether a mount table entry is a file system worth measuring.

```foundation
fn RealFilesystem(self, kind String, device String, mountPoint String) bool
```

#### `UtilizationReading`

Holds how busy one processor core or disk is.

```foundation
struct UtilizationReading
```

Fields:

- `Label String`

  Holds the core or disk name.
- `Kind SensorKind`

  Holds what was measured.
- `Fraction f64`

  Holds the busy share from 0 to 1, or -1 before two samples.

#### `UtilizationRows`

Holds the per core and per disk readings of one poll.

```foundation
struct UtilizationRows
```

Fields:

- `PerCpu own Queue<UtilizationReading>`

  Holds the processor cores.
- `Disks own Queue<UtilizationReading>`

  Holds the disks.

#### `VcpValue`

Holds the current and the largest value of a VCP feature.

```foundation
struct VcpValue
```

Fields:

- `Current u16`

  Holds the current value.
- `Maximum u16`

  Holds the largest value.

#### `WordList`

Holds an open word list for completion, correction and swipe typing.

```foundation
struct WordList
```

Fields:

- `Language String`

  Holds the language of the list, such as it_IT.

##### Methods

###### `Complete`

Returns up to max completions of a prefix, most likely first.

```foundation
fn Complete(self, prefix String, max i32) List
```

###### `Contains`

Tells whether a word is in the list.

```foundation
fn Contains(self, word String) bool
```

###### `Correct`

Returns up to max corrections of a word, most likely first.

```foundation
fn Correct(self, word String, max i32) List
```

###### `Swipe`

Returns up to max words a swipe across the keys may mean.

Points holds x and y pairs of the swipe path.

```foundation
fn Swipe(self, keys [SwipeKey], points [f64], max i32) List
```

###### `SwipePath`

Decodes a variable-length gesture recorded as consecutive x and y values.

```foundation
fn SwipePath(self, $layout own Queue<SwipeKey>, $path own Queue<f64>, max i32) List
```

### Enums

#### `AutostartKind`

Names where an autostart entry comes from.

```foundation
enum AutostartKind
```

Variants:

- `User`

  Lives in the user autostart directory.
- `Prefix`

  Lives in the /opt/local prefix.
- `System`

  Lives in a system directory.

#### `EncryptionState`

Names whether the disk holding the system or home is encrypted.

```foundation
enum EncryptionState
```

Variants:

- `Unknown`

  Not known.
- `Encrypted`

  Encrypted.
- `NotEncrypted`

  Not encrypted.

#### `FanMode`

Tells who drives a fan.

```foundation
enum FanMode
```

Variants:

- `Unknown`

  Is not known.
- `FullSpeed`

  Spins at full speed.
- `Manual`

  Follows a manual duty.
- `Automatic`

  Follows the firmware.

#### `FirewallProfile`

Names where the firewall puts this machine.

```foundation
enum FirewallProfile
```

Variants:

- `Home`

  Trusts the network.
- `Public`

  Distrusts the network.
- `Other`

  Uses a zone the desktop does not name.

#### `JournalError`

Tells why the journal could not be read.

```foundation
enum JournalError
```

Variants:

- `NotAvailable`

  Found no journal.
- `Failed(String)`

  Failed with a message.

#### `LineChangeKind`

Names what happened to a run of lines.

```foundation
enum LineChangeKind
```

Variants:

- `Added`

  New lines.
- `Modified`

  Lines replaced by others.
- `Deleted`

  Lines removed.

#### `QuickUnlockKind`

Names the quick unlock in use.

```foundation
enum QuickUnlockKind
```

Variants:

- `None`

  Uses only the full passphrase.
- `Pin`

  Unlocks with a short PIN.
- `Pattern`

  Unlocks with a drawn pattern.

#### `QuickUnlockResult`

Tells how a quick unlock request ended.

```foundation
enum QuickUnlockResult
```

Variants:

- `Ok`

  Accepted the request.
- `Fail`

  Refused the secret.
- `Locked`

  Locked quick unlock after too many tries.
- `Blocked`

  Blocked quick unlock until the passphrase is used.
- `Invalid`

  Refused an invalid secret.
- `Unavailable`

  Found no quick unlock support.

#### `ResourceAlert`

Names what a resource check found.

```foundation
enum ResourceAlert
```

Variants:

- `Quiet`

  Nothing to report.
- `MemoryHigh`

  Memory use passed 85 percent.
- `MemoryCritical`

  Memory use passed 95 percent.
- `ProcessorBusy`

  The processor stayed above 90 percent for a minute; compare two
  ProcessTimes snapshots taken two seconds apart to name the cause.

#### `SecureBootState`

Names whether Secure Boot guards the start of the system.

```foundation
enum SecureBootState
```

Variants:

- `Unknown`

  Not known.
- `Enabled`

  On.
- `Disabled`

  Off.
- `SetupMode`

  The firmware waits for keys to be enrolled.
- `Unsupported`

  The computer does not start through UEFI.

#### `SensorKind`

Names what a sensor measures.

```foundation
enum SensorKind
```

Variants:

- `Cpu`

  Measures a processor die.
- `Gpu`

  Measures a graphics die.
- `System`

  Measures something not recognised.
- `Npu`

  Measures a neural accelerator.
- `Vpu`

  Measures a video engine.
- `Memory`

  Measures memory.
- `Storage`

  Measures a drive.
- `Network`

  Measures a network adapter.
- `Board`

  Measures the board.

#### `Severity`

Tells how close a sensor is to the temperature the hardware acts on.

```foundation
enum Severity
```

Variants:

- `Normal`

  Has plenty of margin.
- `Warm`

  Is warm but not yet notable.
- `Hot`

  Is close to the limit.
- `Critical`

  Is at or past the limit.

#### `Snap`

Names where a tiled window snaps.

```foundation
enum Snap
```

Variants:

- `None`

  Leaves the window where it is.
- `Left`

  Fills the left half.
- `Right`

  Fills the right half.
- `Top`

  Fills the top half.
- `Bottom`

  Fills the bottom half.
- `TopLeft`

  Fills the top left quarter.
- `TopRight`

  Fills the top right quarter.
- `BottomLeft`

  Fills the bottom left quarter.
- `BottomRight`

  Fills the bottom right quarter.
- `Maximize`

  Fills the whole area.

#### `SunDay`

Tells whether the sun rises and sets on a day.

```foundation
enum SunDay
```

Variants:

- `Normal`

  Holds a sunrise and a sunset.
- `PolarDay`

  Keeps the sun up all day.
- `PolarNight`

  Keeps the sun down all day.

#### `ThumbnailSize`

Names the thumbnail sizes of the freedesktop cache.

```foundation
enum ThumbnailSize
```

Variants:

- `Normal`

  Up to 128 pixels.
- `Large`

  Up to 256 pixels.
- `ExtraLarge`

  Up to 512 pixels.
- `Huge`

  Up to 1024 pixels.

#### `TileDirection`

Names a direction to move between tiles.

```foundation
enum TileDirection
```

Variants:

- `Left`

  Moves to the tile on the left.
- `Right`

  Moves to the tile on the right.
- `Up`

  Moves to the tile above.
- `Down`

  Moves to the tile below.

#### `TileZone`

Names the part of a tile a drop lands on.

```foundation
enum TileZone
```

Variants:

- `Left`

  Places the new tile on the left.
- `Right`

  Places the new tile on the right.
- `Top`

  Places the new tile above.
- `Bottom`

  Places the new tile below.
- `Center`

  Replaces the tile.

#### `UpdateBackend`

Names the update service the desktop drives.

```foundation
enum UpdateBackend
```

Variants:

- `Automatic`

  Picks the first service that answers.
- `PackageKit`

  PackageKit.
- `Atomic`

  An atomic image provider such as the Sinty one.
- `Updated`

  The updated daemon.
- `Disabled`

  No updates.

### Functions

#### `AmbientMillidegrees`

Returns room temperature, the floor a heat bar is drawn from.

```foundation
fn AmbientMillidegrees() i32
```

#### `ArmCoreName`

Returns the name of an Arm core part, or an empty text.

```foundation
fn ArmCoreName(implementer String, part String) String
```

#### `ArmCores`

Sums the Arm cores of a cpuinfo text, such as 4 × Cortex-A53; an empty
text when it lists no core parts.

```foundation
fn ArmCores(cpuinfo String) String
```

#### `AudioGraphDump`

Reads PipeWire nodes, clients and links synchronously in pw-dump format.

```foundation
fn AudioGraphDump() Option<String>
```

#### `AudioGraphReachable`

Tells whether the PipeWire graph answers.

```foundation
fn AudioGraphReachable() bool
```

#### `AudioSetControls`

Sets controls of a PipeWire node by name; returns 0 or a negative errno.

```foundation
fn AudioSetControls(node String, names List, values [f32]) i32
```

#### `AutostartConditionMet`

Tells whether an X-GNOME-AutostartCondition holds: if-exists,
unless-exists or a boolean gsettings key.

```foundation
fn AutostartConditionMet(condition String) bool
```

#### `AutostartDesktopName`

Returns the desktop name autostart entries are matched against.

```foundation
fn AutostartDesktopName() String
```

#### `AutostartEntryLaunches`

Tells whether an autostart entry should launch on a desktop.

System entries must name Singularity in OnlyShowIn; an empty desktop
means XDG_CURRENT_DESKTOP.

```foundation
fn AutostartEntryLaunches(path String, requireOnlyShowIn bool, desktop String) bool
```

#### `AutostartHidden`

Tells whether a desktop entry file sets Hidden.

```foundation
fn AutostartHidden(path String) bool
```

#### `AutostartWith`

Returns autostart over chosen directories, as tests use.

```foundation
fn AutostartWith(userDirectory String, prefixDirectories List, systemDirectories List) Autostart
```

#### `AvailableLocales`

Lists the locales the system can use.

Reads /usr/share/i18n/SUPPORTED, else the locales installed now.

```foundation
fn AvailableLocales() List
```

#### `BalancedTileTree`

Builds a layout that splits the tiles in halves, alternating direction.

```foundation
fn BalancedTileTree(ids List, horizontalFirst bool) TileTree
```

#### `BaseName`

Returns the last part of a path.

```foundation
fn BaseName(path String) String
```

#### `BatteryLevelIcon`

Returns the battery icon of a charge level when the service names none.

```foundation
fn BatteryLevelIcon(percentage f64) String
```

#### `BuildFilename`

Joins path elements with single slashes as `g_build_filename` does:
empty elements are skipped, separators where two elements meet collapse
into one, and the leading separators of the first element and the
trailing ones of the last are kept.

```foundation
fn BuildFilename(elements List) String
```

#### `BuildFilename2`

Joins two path elements as `g_build_filename` does.

```foundation
fn BuildFilename2(first String, second String) String
```

#### `BuildFilename3`

Joins three path elements as `g_build_filename` does.

```foundation
fn BuildFilename3(first String, second String, third String) String
```

#### `CameraClientsNow`

Finds the apps whose video streams a link connects to a camera source:
a Video/Source node of the v4l2 or libcamera backend. Names and ids
come from the stream node, completed by its client. Apps that reach a
camera through the camera portal go through PipeWire, which holds the
device itself. Blocks on the PipeWire graph; run it off the UI thread.

```foundation
fn CameraClientsNow() Vec<CameraClient>
```

#### `CanPreviewImage`

Tells whether a file of a MIME type can be shown as an image preview.

```foundation
fn CanPreviewImage(mime String) bool
```

#### `CaptureClientsNow`

Finds the apps behind cameras and microphones with one read of the PipeWire
graph. A side that is not asked for stays empty. Run it off the UI thread.

```foundation
fn CaptureClientsNow(cameras bool, microphones bool) CaptureClients
```

#### `ChargeLimitActive`

Tells whether a battery stops charging at or below the limit.

```foundation
fn ChargeLimitActive(battery BatteryHealth) bool
```

#### `ChargeLimitPercent`

Holds the charge end threshold the desktop sets when limiting charge.

```foundation
fn ChargeLimitPercent() i32
```

#### `ClampNightLightTemperature`

Keeps a colour temperature inside the night light range.

```foundation
fn ClampNightLightTemperature(kelvin i32) i32
```

#### `ClassifySensor`

Names a sensor kind from the chip name and the label of a sensor.

```foundation
fn ClassifySensor(chip String, label String, cpuHint String, gpuHint String) SensorKind
```

#### `ClassifyTemperature`

Bands a temperature by the margin left before a limit.

```foundation
fn ClassifyTemperature(millidegrees i32, limitMillidegrees i32) Severity
```

#### `CleanFirewallLabel`

Cleans a rule name: no control characters, quotes or backslashes, at
most 64 characters, App when nothing is left.

```foundation
fn CleanFirewallLabel(label String) String
```

#### `Collate`

Compares two texts in the order of the current locale.

```foundation
fn Collate(left String, right String) i32
```

#### `CollectSockets`

Reads the TCP connections of every process the user may see.

```foundation
fn CollectSockets() own Queue<SocketCounters>
```

#### `ColorConfigValue`

Reads singularity/color.conf from the user, system and /etc config
directories; the first readable one wins.

```foundation
fn ColorConfigValue(group String, key String, fallback String) String
```

#### `CompareLines`

Compares two texts line by line and returns the changed runs in order.
Large or very different texts come back as one replacement.

```foundation
fn CompareLines(oldText String, newText String) own Queue<LineChange>
```

#### `ComputeSunTimes`

Computes sunrise and sunset for a place and a calendar date.

```foundation
fn ComputeSunTimes(latitude f64, longitude f64, year i32, month i32, day i32) SunTimes
```

#### `CopyTexts`

Returns a copy of a list of texts.

```foundation
fn CopyTexts(list List) List
```

#### `DayOfYear`

Returns the day of the year, from 1, of a calendar date.

```foundation
fn DayOfYear(year i32, month i32, day i32) i32
```

#### `DecodeVcpReply`

Decodes a DDC/CI reply to a VCP read; nothing for an invalid reply.

```foundation
fn DecodeVcpReply(reply [11]u8, code u8) Option<VcpValue>
```

#### `DefaultAutostartSystemDirectories`

Lists the autostart directories of the system configuration, leaving out
the prefix one.

```foundation
fn DefaultAutostartSystemDirectories() List
```

#### `DefaultUpdateConfig`

Returns the update settings with nothing read.

```foundation
fn DefaultUpdateConfig() UpdateConfig
```

#### `DirectoryNames`

Lists the names in a directory, unsorted; empty when it cannot be read.

```foundation
fn DirectoryNames(directory String) List
```

#### `Disk`

Returns the disk size, such as 512.1 GB, or Unknown.

```foundation
fn Disk() String
```

#### `DisksFromSys`

Sums the size in bytes of the fixed disks under a /sys/block directory.

```foundation
fn DisksFromSys(block String) i64
```

#### `DisplayKey`

Returns the key a display is remembered by: vendor, model and serial,
else the connector.

```foundation
fn DisplayKey(vendor String, model String, serial String, connector String) String
```

#### `EdidFactsForConnector`

Reads the facts of the display on a DRM connector such as card1-eDP-1.

```foundation
fn EdidFactsForConnector(drmName String) EdidFacts
```

#### `EffectiveKeyboardLayout`

Returns the keyboard layout in use and its variant, as Before and After.

Takes the layout the user chose in settings when not empty, then
XKB_DEFAULT_LAYOUT, then the vconsole configuration, then the first
layout that suits LANG.

```foundation
fn EffectiveKeyboardLayout(chosenLayout String, chosenVariant String) Halves
```

#### `EncodeGetVcp`

Encodes the DDC/CI request that reads a VCP feature.

```foundation
fn EncodeGetVcp(code u8) [11]u8
```

#### `EncodeSetVcp`

Encodes the DDC/CI request that sets a VCP feature.

```foundation
fn EncodeSetVcp(code u8, value u16) [11]u8
```

#### `EnsureDirectory`

Creates a directory and its parents; tells whether it exists after.

```foundation
fn EnsureDirectory(path String) bool
```

#### `ErrnoText`

Describes a negative errno result of a system call.

```foundation
fn ErrnoText(code i32) String
```

#### `EvaluateHotCorner`

Evaluates the pointer position against the hot corners of an edge.

A negative last position means the pointer was not seen before.

```foundation
fn EvaluateHotCorner(setup HotCornerSetup, x f64, lastX f64) HotCornerHit
```

#### `FallbackLimit`

Returns the limit assumed for a kind of sensor that reports none.

```foundation
fn FallbackLimit(kind SensorKind) i32
```

#### `FindFreeCell`

Walks down the grid, then to the next column, until a free cell.

The walk gives up after 4096 steps and returns the cell it reached.

```foundation
fn FindFreeCell(start GridCell, originY i32, grid i32, bottomLimit i32, taken fn(i32, i32) bool) GridCell
```

#### `FindKeyboardBacklight`

Finds the keyboard backlight of a leds directory such as
/sys/class/leds.

```foundation
fn FindKeyboardBacklight(directory String) Option<KeyboardBacklight>
```

#### `FindProgram`

Finds a program on PATH, or returns an empty text.

```foundation
fn FindProgram(program String) String
```

#### `FindSingularityProgram`

Finds a Singularity program: on PATH, beside this program, then in the
places Singularity installs to; returns an empty text when missing.

```foundation
fn FindSingularityProgram(name String) String
```

#### `FirewallConfigValue`

Returns a value of [Firewall] in singularity/firewall.conf from the
system config directories and /etc, or a fallback.

```foundation
fn FirewallConfigValue(key String, fallback String) String
```

#### `FirewallPortNumber`

Returns a port range as firewalld writes it, such as 22 or 6000-6010.

```foundation
fn FirewallPortNumber(range PortRange) String
```

#### `FirewallPortSpec`

Returns the ports in the form the Sinty firewall takes, comma separated
and normalized; invalid ports are left out.

```foundation
fn FirewallPortSpec(ports List) String
```

#### `Firmware`

Returns the firmware version.

```foundation
fn Firmware() String
```

#### `FormatsValue`

Returns the LC_TIME value of locale settings, else LANG.

```foundation
fn FormatsValue(settings List) String
```

#### `GpuFromCompatible`

Names a SoC GPU from its device tree compatible strings, or an empty
text.

```foundation
fn GpuFromCompatible(compatible List) String
```

#### `Graphics`

Names the graphics of the machine.

```foundation
fn Graphics() String
```

#### `GraphicsFromDrm`

Names the graphics a /sys/class/drm directory shows.

```foundation
fn GraphicsFromDrm(drm String) String
```

#### `GridSnap`

Snaps a coordinate to the nearest grid cell at or after the origin.

```foundation
fn GridSnap(value f64, origin i32, grid i32) i32
```

#### `HapticKey`

Gives the short tap of a key press when the motor exists and taps are on.

```foundation
fn HapticKey(enabled bool) void
```

#### `HapticPulse`

Vibrates for a time in milliseconds with a strength from 0 to 65535.

```foundation
fn HapticPulse(milliseconds u32, strength u16) void
```

#### `HapticsAvailable`

Tells whether the device has a vibration motor.

```foundation
fn HapticsAvailable() bool
```

#### `HardwareModel`

Returns the machine model from DMI or the device tree.

```foundation
fn HardwareModel() String
```

#### `HardwareModelFrom`

Returns the machine model from a DMI file, else a device tree file.

```foundation
fn HardwareModelFrom(dmiPath String, treePath String) String
```

#### `HostOsReleaseValue`

Returns a value of the os-release of the machine: the host's inside a cpak
that shares it, else the one of /etc/os-release.

```foundation
fn HostOsReleaseValue(key String) String
```

#### `HsvToHex`

Formats hue, saturation and value as a #rrggbb color.

```foundation
fn HsvToHex(hue f64, saturation f64, value f64) String
```

#### `HsvToRgb`

Converts hue, saturation and value to red, green and blue.

```foundation
fn HsvToRgb(hue f64, saturation f64, value f64) Rgb
```

#### `ImportColorProfile`

Copies ICC data into the user profile directory under a file name
ending in .icc or .icm; returns the new path, or nothing when the data is
not a display profile or cannot be written.

```foundation
fn ImportColorProfile(source String) Option<ColorProfile>
```

#### `InputSources`

Lists the keyboard layouts of the installed XKB rules, by name.

The list is empty when no evdev.lst is installed.

```foundation
fn InputSources() own List<InputSource>
```

#### `IsDisplayProfile`

Tells whether ICC data is a display profile: an acsp file of class mntr.

```foundation
fn IsDisplayProfile(data Bytes) bool
```

#### `IsNightAt`

Tells whether a minute of the day falls in a night from one minute to
another, which may wrap past midnight.

```foundation
fn IsNightAt(from i32, to i32, now i32) bool
```

#### `IsObjectPath`

Tells whether a text is a valid D-Bus object path.

```foundation
fn IsObjectPath(path String) bool
```

#### `IsSintyOs`

Tells whether this machine runs Sinty OS, as /etc/os-release says.

```foundation
fn IsSintyOs() bool
```

#### `IsSintyOsRelease`

Tells whether an os-release text names Sinty OS.

```foundation
fn IsSintyOsRelease(contents String) bool
```

#### `JournalAvailable`

Tells whether a journal directory, or the system journal, is readable.

```foundation
fn JournalAvailable(directory String) bool
```

#### `JournalBoots`

Lists the boots of a journal directory, or of the system journal.

```foundation
fn JournalBoots(directory String) Result<own Queue<JournalBoot>, JournalError>
```

#### `JournalQuery`

Reads a journal directory, or the system journal for an empty one.

Keeps entries up to a priority, of a boot and a unit when not empty,
and at most limit of them, newest last.

```foundation
fn JournalQuery(directory String, boot String, maxPriority i32, unit String, limit usize) Result<own Queue<JournalEntry>, JournalError>
```

#### `Kernel`

Returns the kernel version, as SIX reports it when it runs.

```foundation
fn Kernel() String
```

#### `KernelBase`

Returns the base kernel SIX runs on, or an empty text.

```foundation
fn KernelBase() String
```

#### `KernelLog`

Reads the kernel log ring.

```foundation
fn KernelLog() Result<own Queue<JournalEntry>, JournalError>
```

#### `KeyboardLayoutsFor`

Returns the keyboard layouts that suit a locale such as it_IT.UTF-8.

The list ends with us, the layout every keyboard can fall back to.

```foundation
fn KeyboardLayoutsFor(locale String) List
```

#### `KeymapLayouts`

Returns the layouts and variants of the keymap for a layout. One whose letters are not Latin is
followed by us, never reached by typing, where shortcuts such as Ctrl+C find their letter.

```foundation
fn KeymapLayouts(layout String, variant String) Halves
```

#### `LangValue`

Returns the LANG value of locale settings, or an empty text.

```foundation
fn LangValue(settings List) String
```

#### `LayoutShortNames`

Reads the short layout names of the installed XKB rules.

```foundation
fn LayoutShortNames() TextMap
```

#### `LinuxCompatibility`

Returns the Linux version SIX is compatible with, or an empty text.

```foundation
fn LinuxCompatibility() String
```

#### `LoadUpdateConfig`

Reads singularity/updates.conf from the system config directories and
/etc, the first one found winning.

```foundation
fn LoadUpdateConfig() UpdateConfig
```

#### `LocalSunTimesFor`

Returns the local sunrise and sunset of a calendar date.

```foundation
fn LocalSunTimesFor(latitude f64, longitude f64, year i32, month i32, day i32) LocalSunTimes
```

#### `LocalTimezoneId`

Returns the identifier of the local time zone, such as Europe/Rome.

Reads TZ, then the /etc/localtime link, then /etc/timezone; returns an
empty text when none names a zone.

```foundation
fn LocalTimezoneId() String
```

#### `Memory`

Returns the installed memory, such as 15.5 GiB.

```foundation
fn Memory() String
```

#### `MemoryFrom`

Returns the installed memory a meminfo file reports.

```foundation
fn MemoryFrom(path String) String
```

#### `MemoryKilobytes`

Reads the total and available memory of a meminfo text in kilobytes.

```foundation
fn MemoryKilobytes(meminfo String) [2]i64
```

#### `MergeLocale`

Merges locale settings such as LANG=it_IT.UTF-8 into the current ones.

A new setting replaces the current one of the same variable.

```foundation
fn MergeLocale(settings List, current List) List
```

#### `MicrophoneClientsFromGraph`

Finds the apps whose audio streams a link connects to a microphone: an
Audio/Source node read by a stream that is not a monitor. Names and ids
come from the stream node, completed by its client. Blocks on the
PipeWire graph; run it off the UI thread.

```foundation
fn MicrophoneClientsFromGraph() Vec<CameraClient>
```

#### `MicrophoneClientsMerge`

Adds the graph clients that the local list does not already name.

```foundation
fn MicrophoneClientsMerge(local Vec<CameraClient>, localIds List, graph Vec<CameraClient>) Vec<CameraClient>
```

#### `MonotonicMicroseconds`

Returns the monotonic clock in microseconds.

```foundation
fn MonotonicMicroseconds() i64
```

#### `NewAutostart`

Returns autostart over the user directory and the system ones.

```foundation
fn NewAutostart() Autostart
```

#### `NewDrmFdIndex`

Returns an empty DRM descriptor index.

```foundation
fn NewDrmFdIndex() DrmFdIndex
```

#### `NewDurableFile`

Returns a file written in the background with the given permissions.

```foundation
fn NewDurableFile(path String, mode i32) DurableFile
```

#### `NewPrivateDurableFile`

Returns a file written in the background, readable only by its owner.

```foundation
fn NewPrivateDurableFile(path String) DurableFile
```

#### `NewProcessGpuUsage`

Starts measuring processes under a proc directory.

```foundation
fn NewProcessGpuUsage(procRoot String) own ProcessGpuUsage
```

#### `NewProcessNetworkUsage`

Starts measuring process network rates.

```foundation
fn NewProcessNetworkUsage() ProcessNetworkUsage
```

#### `NewResourceMonitor`

Starts a resource monitor.

```foundation
fn NewResourceMonitor() ResourceMonitor
```

#### `NewSensorMonitor`

Returns a sensor monitor that reads the real machine.

```foundation
fn NewSensorMonitor() own SensorMonitor
```

#### `NewSensorReading`

Makes a reading; a limit of 0 means the hardware reported none.

```foundation
fn NewSensorReading(label String, millidegrees i32, kind SensorKind, limitMillidegrees i32, isLabelled bool) SensorReading
```

#### `NewTextMap`

Returns an empty map.

```foundation
fn NewTextMap() TextMap
```

#### `NewTileTree`

Returns an empty layout.

```foundation
fn NewTileTree() TileTree
```

#### `NewUtilizationMonitor`

Starts measuring the machine, or a fake root for tests.

```foundation
fn NewUtilizationMonitor(procRoot String) own UtilizationMonitor
```

#### `NextLayout`

Returns the layout after the active one in a list of layout ids.

```foundation
fn NextLayout(configured List, active String) String
```

#### `NightLightStep`

Returns the temperature shown a fraction of the way between two, as a
transition draws it.

```foundation
fn NightLightStep(start i32, target i32, progress f64) i32
```

#### `NightLightTemperatureDefault`

Returns the colour temperature night light starts with.

```foundation
fn NightLightTemperatureDefault() i32
```

#### `NightLightTemperatureMax`

Returns the neutral colour temperature, where night light is off.

```foundation
fn NightLightTemperatureMax() i32
```

#### `NightLightTemperatureMin`

Returns the warmest colour temperature night light goes to, in kelvin.

```foundation
fn NightLightTemperatureMin() i32
```

#### `NormalMarginMillidegrees`

Returns the margin at or above which a sensor is unremarkable.

```foundation
fn NormalMarginMillidegrees() i32
```

#### `NormalizeInstalledLocales`

Names installed locales the way locale settings spell them.

```foundation
fn NormalizeInstalledLocales(names List) List
```

#### `OfferClipboard`

Offers data on the clipboard for the whole process, replacing the
offer made before, until another program takes the clipboard.

```foundation
fn OfferClipboard(data Bytes, mimeTypes List, primary bool) Result<bool, String>
```

#### `OpenSealedLog`

Opens the writer of a component, or nothing when the component is
neither built in nor listed in the dictionary.

```foundation
fn OpenSealedLog(component String) Option<SealedLogWriter>
```

#### `OpenSealedLogAt`

Opens the writer of a component against a given dictionary and socket.

```foundation
fn OpenSealedLogAt(component String, dictionary String, socket String) Option<SealedLogWriter>
```

#### `OpenWordList`

Opens the word list of a locale tag, if one is installed.

```foundation
fn OpenWordList(tag String) Option<WordList>
```

#### `OsName`

Returns the name of the operating system.

```foundation
fn OsName() String
```

#### `OsReleaseValue`

Returns a value of /etc/os-release, or an empty text.

```foundation
fn OsReleaseValue(key String) String
```

#### `OsReleaseValueIn`

Returns a value of an os-release text without quotes, or an empty text.

```foundation
fn OsReleaseValueIn(contents String, key String) String
```

#### `OwnsClipboardOffer`

Tells whether the process offer still owns the clipboard.

```foundation
fn OwnsClipboardOffer() bool
```

#### `ParentPath`

Returns the directory part of a path, or an empty text.

```foundation
fn ParentPath(path String) String
```

#### `ParseClockMinutes`

Parses an HH:MM time into minutes after midnight, or a fallback.

```foundation
fn ParseClockMinutes(clock String, fallback i32) i32
```

#### `ParseEdid`

Reads the facts out of an EDID block.

```foundation
fn ParseEdid(data Bytes) EdidFacts
```

#### `ParseFdinfoBytes`

Parses an fdinfo memory value such as "1024 KiB" into bytes.

```foundation
fn ParseFdinfoBytes(value String) i64
```

#### `ParseFirewallPort`

Parses a port such as 22/tcp or 6000-6010/udp.

```foundation
fn ParseFirewallPort(port String) Option<PortRange>
```

#### `ParseInputSources`

Reads the layouts and variants of an evdev.lst rules list.

```foundation
fn ParseInputSources(contents String) own List<InputSource>
```

#### `ParseIso6709`

Reads ISO 6709 coordinates such as +4154+01229, as zone.tab writes them.

```foundation
fn ParseIso6709(value String) Option<Coordinates>
```

#### `ParseLayoutShortNames`

Reads the short names of the layouts in an evdev.xml rules file.

```foundation
fn ParseLayoutShortNames(contents String) TextMap
```

#### `ParseNvidiaCsv`

Parses nvidia-smi CSV lines of name, temperature, fan, power, load,
used and total memory in MiB.

```foundation
fn ParseNvidiaCsv(csv String) own Queue<NvidiaSample>
```

#### `ParseSupportedLocales`

Reads the locales of a SUPPORTED list, one per line before a space.

```foundation
fn ParseSupportedLocales(contents String) List
```

#### `PrefixAutostartDirectory`

Returns the autostart directory of software installed under /opt/local.

```foundation
fn PrefixAutostartDirectory() String
```

#### `ProcessCommandLine`

Returns the command line of a process with its arguments joined by
spaces, or empty when the process is gone.

```foundation
fn ProcessCommandLine(pid i32) String
```

#### `ProcessTimes`

Reads the processor ticks of every process under a proc directory,
keyed by pid, a tab and the process name.

```foundation
fn ProcessTimes(proc String) TextMap
```

#### `Processor`

Returns the processor name.

```foundation
fn Processor() String
```

#### `ProcessorFrom`

Returns the processor name from a cpuinfo file, else the SoC name and
the Arm cores it lists.

```foundation
fn ProcessorFrom(cpuinfoPath String, socPath String) String
```

#### `ProcessorTicks`

Reads the busy and idle ticks of the first line of /proc/stat.

```foundation
fn ProcessorTicks(stat String) [2]i64
```

#### `ProfileDirectories`

Lists the places color profiles are searched, the user one first.

```foundation
fn ProfileDirectories() List
```

#### `ProfileTitle`

Returns the description of an ICC profile, or the fallback.

```foundation
fn ProfileTitle(data Bytes, fallback String) String
```

#### `PseudoFilesystem`

Tells whether a file system type holds no files of the user.

```foundation
fn PseudoFilesystem(kind String) bool
```

#### `QueryNvidia`

Samples the NVIDIA boards through NVML, or nothing when it cannot.

```foundation
fn QueryNvidia() Option<own Queue<NvidiaSample>>
```

#### `QuickUnlockAvailable`

Tells whether the device supports quick unlock.

```foundation
fn QuickUnlockAvailable() bool
```

#### `QuickUnlockClear`

Removes the quick unlock secret; the full PIN proves the owner.

```foundation
fn QuickUnlockClear(pin String) QuickUnlockResult
```

#### `QuickUnlockKindNow`

Returns the quick unlock kind set up.

```foundation
fn QuickUnlockKindNow() QuickUnlockKind
```

#### `QuickUnlockLockdown`

Turns quick unlock off until the passphrase is used.

```foundation
fn QuickUnlockLockdown() bool
```

#### `QuickUnlockSet`

Sets a quick unlock secret; the full PIN proves the owner.

The call blocks while the device checks the PIN.

```foundation
fn QuickUnlockSet(pin String, kind QuickUnlockKind, secret String) QuickUnlockResult
```

#### `QuickUnlockVerify`

Checks a quick unlock secret.

```foundation
fn QuickUnlockVerify(secret String) QuickUnlockResult
```

#### `ReadBattery`

Reads one battery from its sysfs directory.

```foundation
fn ReadBattery(name String, path String) BatteryHealth
```

#### `ReadColorProfile`

Reads a display profile file; nothing when it is not one.

```foundation
fn ReadColorProfile(path String, user bool) Option<ColorProfile>
```

#### `ReadDeviceSecurity`

Returns the security of the computer, as seen from root, an empty text
for the real system; home is the home directory of the user.

```foundation
fn ReadDeviceSecurity(root String, home String) DeviceSecurity
```

#### `ReadUpdateConfig`

Reads update settings from a file; none when it cannot be read.

```foundation
fn ReadUpdateConfig(path String) Option<UpdateConfig>
```

#### `ReleaseClipboardOffer`

Ends the process offer.

```foundation
fn ReleaseClipboardOffer() void
```

#### `ResolveWordList`

Finds the word list file for a locale tag such as it-IT or it_IT.UTF-8.

```foundation
fn ResolveWordList(tag String) String
```

#### `ResourceCheckSeconds`

Returns the seconds between resource checks.

```foundation
fn ResourceCheckSeconds() u32
```

#### `ResourceCooldownMicroseconds`

Returns how long an alert stays quiet before it may show again.

```foundation
fn ResourceCooldownMicroseconds() i64
```

#### `ResumeUtilizationMonitor`

Returns a monitor that continues from what Memory returned, so the next
poll measures against the previous one.

```foundation
fn ResumeUtilizationMonitor(procRoot String, memory String) own UtilizationMonitor
```

#### `RgbToHsv`

Converts red, green and blue to hue, saturation and value.

```foundation
fn RgbToHsv(red f64, green f64, blue f64) Hsv
```

#### `SameSensor`

Tells whether two sensor names differ only in case and separators.

```foundation
fn SameSensor(left String, right String) bool
```

#### `ScanBatteries`

Lists the system batteries of a power_supply directory in name order,
leaving out device batteries such as those of a mouse.

```foundation
fn ScanBatteries(root String) own Queue<BatteryHealth>
```

#### `ScanColorProfiles`

Lists the display profiles in some directories, the first one being the
user's, sorted by title.

```foundation
fn ScanColorProfiles(directories List) own Queue<ColorProfile>
```

#### `SealedEventCode`

Returns the code of an event for a family, or -1 when it has none.

```foundation
fn SealedEventCode(family String, event String) i32
```

#### `SealedLog`

Reads the sealed log of an Atom Loops machine for a number of boots.

```foundation
fn SealedLog(key String, ring String, cold String, dictionary String, boots u32) Result<own Queue<JournalEntry>, JournalError>
```

#### `SealedLogDictionary`

Returns the dictionary that maps component names to numbers.

```foundation
fn SealedLogDictionary() String
```

#### `SealedLogSocket`

Returns the socket the sealed log daemon reads records from.

```foundation
fn SealedLogSocket() String
```

#### `SecondsUntilNightBoundary`

Returns the seconds until night light must look again: the next start
or end of the night, or midnight, plus two seconds of slack.

```foundation
fn SecondsUntilNightBoundary(from i32, to i32, now i32, second i32) i32
```

#### `SensorIntervalSeconds`

Returns how often a sensor monitor is meant to refresh, in seconds.

```foundation
fn SensorIntervalSeconds() i32
```

#### `SetClipboard`

Offers data on the clipboard, or the primary selection, as some types.

```foundation
fn SetClipboard(data Bytes, mimeTypes List, primary bool) Result<ClipboardHolder, String>
```

#### `ShellParseArgv`

Splits a command line into arguments the way g_shell_parse_argv does,
with its quoting, escapes and comments; nothing when the line does not
parse or holds no argument.

```foundation
fn ShellParseArgv(command String) Option<List>
```

#### `ShortLayoutLabel`

Returns the upper-case short label of a layout id such as us+intl.

```foundation
fn ShortLayoutLabel(id String, names TextMap) String
```

#### `SignalProcess`

Sends a signal to a process; returns whether it was delivered.

```foundation
fn SignalProcess(pid i32, signal i32) bool
```

#### `SignalTerminate`

The signal that asks a process to end.

```foundation
fn SignalTerminate() i32
```

#### `SnapFor`

Returns where a window snaps when count windows tile the area.

```foundation
fn SnapFor(count i32, index i32) Snap
```

#### `SocGpu`

Names the GPU of a SoC from the platform drivers bound under a
directory, or an empty text.

```foundation
fn SocGpu(drivers String) String
```

#### `SortColorProfiles`

Sorts profiles by title as people read them.

```foundation
fn SortColorProfiles(&profiles Queue<ColorProfile>) own Queue<ColorProfile>
```

#### `SortTexts`

Sorts texts in the order of the current locale.

```foundation
fn SortTexts(list List) List
```

#### `SplitLayoutId`

Splits a layout id such as de+nodeadkeys into layout and variant.

```foundation
fn SplitLayoutId(id String) Halves
```

#### `SplitLines`

Splits a text in lines, without a last empty line after a final newline.

```foundation
fn SplitLines(value String) List
```

#### `SrgbLuminance`

Returns the relative luminance of linear red, green and blue.

```foundation
fn SrgbLuminance(red f64, green f64, blue f64) f64
```

#### `ThumbnailFailurePath`

Returns where an app marks that it failed to thumbnail an address.

```foundation
fn ThumbnailFailurePath(app String, uri String) String
```

#### `ThumbnailFileName`

Returns the file name of the thumbnail of an address.

```foundation
fn ThumbnailFileName(uri String) String
```

#### `ThumbnailPath`

Returns where the thumbnail of an address at a size lives.

```foundation
fn ThumbnailPath(uri String, size ThumbnailSize) String
```

#### `ThumbnailRoot`

Returns the thumbnail cache directory.

```foundation
fn ThumbnailRoot() String
```

#### `ThumbnailScale`

Returns an image size shrunk so its longest side fits in pixels; images
already small enough keep their size.

```foundation
fn ThumbnailScale(width i32, height i32, pixels i32) PixelSize
```

#### `ThumbnailSizeAt`

Returns the size at a position from smallest, 0 to 3.

```foundation
fn ThumbnailSizeAt(index i32) ThumbnailSize
```

#### `ThumbnailSizeFor`

Returns the smallest size that holds a number of pixels.

```foundation
fn ThumbnailSizeFor(pixels i32) ThumbnailSize
```

#### `ThumbnailSizeIndex`

Returns the position of a size from smallest.

```foundation
fn ThumbnailSizeIndex(size ThumbnailSize) i32
```

#### `TileLeaf`

Returns a tile leaf.

```foundation
fn TileLeaf(id String) own TileNode
```

#### `TileSplit`

Returns a split of two nodes; the ratio is kept between 0.05 and 0.95.

```foundation
fn TileSplit(horizontal bool, $start own TileNode, $end own TileNode, ratio f64) own TileNode
```

#### `TileTreeFromJson`

Reads a layout written by ToJson.

Returns nothing unless the layout holds exactly the expected tiles, each
once.

```foundation
fn TileTreeFromJson(source String, expected List) Option<TileTree>
```

#### `TileZoneAt`

Returns the zone of a tile under a point, from the tile size.

```foundation
fn TileZoneAt(x f64, y f64, width f64, height f64) TileZone
```

#### `TimezoneCoordinates`

Finds the coordinates of a time zone in the zone tables of a directory.

An empty directory means TZDIR or /usr/share/zoneinfo.

```foundation
fn TimezoneCoordinates(zone String, directory String) Option<Coordinates>
```

#### `Timezones`

Lists the installed time zone ids, such as Europe/Rome.

Falls back to a few common zones when no zone table is installed.

```foundation
fn Timezones() List
```

#### `TimezonesIn`

Lists the time zone ids of a zoneinfo directory in locale order.

```foundation
fn TimezonesIn(directory String) List
```

#### `TopProcess`

Finds the busiest process between two ProcessTimes snapshots.

```foundation
fn TopProcess(before TextMap, after TextMap, seconds f64) BusyProcess
```

#### `UnescapeMountPath`

Decodes the octal escapes of a mount table path, such as \040.

```foundation
fn UnescapeMountPath(path String) String
```

#### `UpdateBackendOf`

Reads a backend name; unknown names pick automatically.

```foundation
fn UpdateBackendOf(value String) UpdateBackend
```

#### `UserProfileDirectory`

Returns where the user keeps color profiles.

```foundation
fn UserProfileDirectory() String
```

#### `UtilizationRowLimit`

Returns the most rows a utilization list holds.

```foundation
fn UtilizationRowLimit() i32
```

#### `ValidFirewallId`

Tells whether a rule id is 1 to 32 lowercase letters, digits or dashes.

```foundation
fn ValidFirewallId(id String) bool
```

#### `ValidFirewallPorts`

Tells whether every port of a non-empty list parses.

```foundation
fn ValidFirewallPorts(ports List) bool
```

#### `VcpBrightness`

Returns the VCP code of the brightness feature.

```foundation
fn VcpBrightness() u8
```

#### `VirtualGpu`

Returns the name of a virtual GPU vendor id, or an empty text.

```foundation
fn VirtualGpu(vendor String) String
```

#### `WarmMarginMillidegrees`

Returns the margin at or above which a sensor is warm but not notable.

```foundation
fn WarmMarginMillidegrees() i32
```

#### `WatchUevents`

/ Watches kernel device events of some subsystems, such as backlight and drm, as GUdevClient does: each entry is a
/ subsystem or subsystem/devtype, and an empty list watches every device. The handler gets the action, the subsystem
/ and the device name on the main loop. None when udev is not available.

```foundation
fn WatchUevents(subsystems List, $handler fn(String, String, String) void) Option<UeventWatch>
```

#### `WholeFile`

Returns the text of a file, or an empty text when it cannot be read.

```foundation
fn WholeFile(path String) String
```

#### `WordListDirectory`

Returns the directory holding the installed word lists.

```foundation
fn WordListDirectory() String
```

#### `WordListLanguages`

Lists the languages with an installed word list, such as it_IT.

```foundation
fn WordListLanguages() List
```
