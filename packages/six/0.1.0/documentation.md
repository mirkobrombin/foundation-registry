# Foundation API Reference

## Package `six`

### Types

#### `Door`

The connection to the SIX platform door, the native process that runs the
few native tools a Linux program under SIX cannot run itself. The door
hands every Linux process it starts a connected socket as descriptor 3
and names it in `SIX_PLATFORM_DOOR`.

```foundation
struct Door
```

##### Methods

###### `NextEvent`

Waits up to `milliseconds` for the next line the kernel writes to
`/dev/devctl`. Returns `.None` when nothing came in time, and an error
when the door cannot read device events.

```foundation
fn NextEvent(self, milliseconds u64) Result<Option<String>, String>
```

###### `Run`

Runs the native `tool` with `arguments` and waits for it to end. The
door refuses a tool or an argument outside the fixed list it serves,
with status 126.

```foundation
fn Run(self, tool String, arguments List) Result<Outcome, String>
```

###### `RunLogged`

Runs the native `tool` like `Run`, but appends what it writes to the
file `log` as it writes it, so the outcome carries no output. The log
must lie under `/var/log/six/`.

```foundation
fn RunLogged(self, log String, tool String, arguments List) Result<Outcome, String>
```

#### `Outcome`

What a native tool reported: its exit status and what it wrote to its
standard output and standard error, in the order it wrote them.

```foundation
struct Outcome
```

Fields:

- `Status i64`
- `Output String`

##### Methods

###### `Lines`

Returns the lines of the output, each without its end.

```foundation
fn Lines(self) List
```

###### `Succeeded`

Reports whether the tool exited with status 0.

```foundation
fn Succeeded(self) bool
```

### Functions

#### `DescriptorValue`

Returns the third word of the first line of a `usbconfig` dump that
mentions `key`, which is where `usbconfig` writes its value, or an empty
text.

```foundation
fn DescriptorValue(dump String, key String) String
```

#### `GraphicsModules`

Returns the DRM modules that drive the display controllers `pciconf -l`
lists: `i915kms` for Intel, `amdgpu` and `radeonkms` for AMD,
`linuxkpi_virtio` and `virtio_gpu_drm` for a virtio GPU, and `nouveau`
last for NVIDIA. Each module appears once.

```foundation
fn GraphicsModules(listing String) List
```

#### `GroupNumber`

Returns the number of the group `name` in the text of `/etc/group`, or
an empty text when the group is not there.

```foundation
fn GroupNumber(groups String, name String) String
```

#### `HasPCIDevice`

Reports whether `pciconf -l` lists the device `vendor` `device`, both
written as `0x` and four hexadecimal digits.

```foundation
fn HasPCIDevice(listing String, vendor String, device String) bool
```

#### `ModuleName`

Returns the module name a `devmatch` line names, without `.ko`.

```foundation
fn ModuleName(line String) String
```

#### `PassedDoor`

Returns the door this process was started with, or an error when it runs
outside SIX or was not started by the platform.

```foundation
fn PassedDoor() Result<Door, String>
```

#### `UnclaimedUSBIdentities`

Returns the device identities the kernel would report for each interface
of a USB device left without a driver, from the `usbconfig` dumps of its
device descriptor and current configuration, in the form `devmatch -p`
takes.

```foundation
fn UnclaimedUSBIdentities(device String, configuration String) List
```
