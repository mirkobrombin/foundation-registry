# Foundation API Reference

## Package `drm`

### Types

#### `Atomic`

Property values to commit at once with `Atomic.Commit`. Values set on
the same object are grouped when committed, in the order first set.

```foundation
struct Atomic
```

##### Methods

###### `Clear`

Forgets every value, keeping the room.

```foundation
fn Clear(&self) void
```

###### `Commit`

Commits the values with `flags`, such as `TestOnly()` or
`Nonblocking() | FlipEvent()`; `data` comes back in the flip event.
The error is the errno.

```foundation
fn Commit(self, card i32, flags u32, data u64) Result<void, i32>
```

###### `CommitWithFence`

Commits like `Commit` and returns the fence the kernel signals once
the commit is shown, read through the OUT_FENCE_PTR property of
`crtc`. The error is the errno. The commit can be retried as it is.

```foundation
fn CommitWithFence(&self, card i32, flags u32, crtc u32, fenceProperty u32) Result<i32, i32>
```

###### `Count`

Returns how many values are set.

```foundation
fn Count(self) u32
```

###### `Set`

Sets `property` of `object` to `value`.

```foundation
fn Set(&self, object u32, property u32, value u64) void
```

#### `ClipRect`

A rectangle of a framebuffer that changed, laid out as
`struct drm_clip_rect`.

```foundation
struct ClipRect
```

Fields:

- `Left u16`

  Holds the left edge.
- `Top u16`

  Holds the top edge.
- `Right u16`

  Holds the right edge, past the last column.
- `Bottom u16`

  Holds the bottom edge, past the last line.

#### `Connector`

A connector of a card, read with `ReadConnector`.

```foundation
struct Connector
```

##### Methods

###### `Connected`

Reports whether a display is attached.

```foundation
fn Connected(self) bool
```

###### `Encoder`

Returns the encoder in use, 0 for none.

```foundation
fn Encoder(self) u32
```

###### `EncoderAt`

Returns the id of encoder `index` of those that can drive the
connector, or 0 past the last.

```foundation
fn EncoderAt(self, index u32) u32
```

###### `EncoderCount`

Returns the number of encoders that can drive the connector.

```foundation
fn EncoderCount(self) u32
```

###### `Id`

Returns the id of the connector.

```foundation
fn Id(self) u32
```

###### `Mode`

Returns mode `index`, the display's preferred mode first on most
cards; `.None` past the last.

```foundation
fn Mode(self, index u32) Option<ModeInfo>
```

###### `ModeCount`

Returns the number of modes the display offers.

```foundation
fn ModeCount(self) u32
```

###### `PreferredMode`

Returns the mode the display prefers, or its first mode when none is
marked; `.None` when it offers none.

```foundation
fn PreferredMode(self) Option<ModeInfo>
```

#### `DumbBuffer`

A dumb buffer shown through a framebuffer, made with `CreateDumb`. Its
pixels are 32-bit XRGB, `Pitch` bytes per line. Dropping it unmaps the
pixels and frees the framebuffer and the buffer while the card is open.

```foundation
struct DumbBuffer
```

##### Methods

###### `Framebuffer`

Returns the framebuffer to show with `SetCrtc`.

```foundation
fn Framebuffer(self) u32
```

###### `Height`

Returns the height in lines.

```foundation
fn Height(self) u32
```

###### `Pitch`

Returns the bytes of one line.

```foundation
fn Pitch(self) u32
```

###### `Pixels`

Returns the mapped pixels, `Size` bytes.

SAFETY: the pixels stay valid only while the buffer lives; reads and
writes must stay below `Size`.

```foundation
fn Pixels(self) *u8
```

###### `Size`

Returns the bytes of the whole buffer.

```foundation
fn Size(self) u64
```

###### `Width`

Returns the width in pixels.

```foundation
fn Width(self) u32
```

#### `Encoder`

An encoder of a card, read with `ReadEncoder`.

```foundation
struct Encoder
```

Fields:

- `Crtc u32`

  Holds the CRTC it drives, 0 for none.
- `PossibleCrtcs u32`

  Holds the CRTCs it can drive, one bit for each in the order of
  `Resources.Crtc`.

#### `Event`

One event a card queued for this file.

```foundation
struct Event
```

Fields:

- `Kind u32`

  Holds the kind of the event: 1 a vertical blank, 2 a finished page
  flip, 0x80000000 and on those of the card's own driver.
- `Body own Bytes`

  Holds the bytes after the kind and the length.

#### `FramebufferPlane`

One plane of the pixels of a framebuffer.

```foundation
struct FramebufferPlane
```

Fields:

- `Handle u32`

  Holds the buffer handle.
- `Pitch u32`

  Holds the bytes of one line.
- `Offset u32`

  Holds where the plane starts in the buffer.

#### `KernelAtomic`

The request that commits object properties at once, laid out as
`struct drm_mode_atomic`.

```foundation
struct KernelAtomic
```

Fields:

- `Flags u32`

  Holds DRM_MODE_ATOMIC and DRM_MODE_PAGE_FLIP flags.
- `ObjectCount u32`

  Holds the number of objects.
- `Objects *u32`

  Holds the object ids.
- `PropertyCounts *u32`

  Holds how many properties each object sets.
- `Properties *u32`

  Holds the property ids, grouped by object.
- `Values *u64`

  Holds the property values, in the same order.
- `Reserved u64`

  Holds nothing.
- `UserData u64`

  Holds what the page flip event carries back.

#### `KernelBlob`

The request that stores a blob, laid out as
`struct drm_mode_create_blob`.

```foundation
struct KernelBlob
```

Fields:

- `Data *void`

  Holds the bytes to store.
- `Length u32`

  Holds the number of bytes.
- `Id u32`

  Holds the id the kernel gives the blob.

#### `KernelCapability`

The request that sets a client capability, laid out as
`struct drm_set_client_cap`.

```foundation
struct KernelCapability
```

Fields:

- `Capability u64`

  Holds the capability, such as 2 for universal planes or 3 for atomic.
- `Value u64`

  Holds the value to set.

#### `KernelClose`

The request that releases a buffer handle, laid out as
`struct drm_gem_close`.

```foundation
struct KernelClose
```

Fields:

- `Handle u32`

  Holds the handle to release.
- `Padding u32`

  Holds nothing; aligns the structure.

#### `KernelConnector`

The request that reads a connector, laid out as
`struct drm_mode_get_connector`.

```foundation
struct KernelConnector
```

Fields:

- `Encoders *u32`

  Holds where the kernel writes encoder ids.
- `Modes *ModeInfo`

  Holds where the kernel writes modes.
- `Properties *u32`

  Holds where the kernel writes property ids.
- `PropertyValues *u64`

  Holds where the kernel writes property values.
- `ModeCount u32`

  Holds the number of modes.
- `PropertyCount u32`

  Holds the number of properties.
- `EncoderCount u32`

  Holds the number of encoders.
- `Encoder u32`

  Holds the encoder in use, 0 for none.
- `Id u32`

  Holds the id of the connector.
- `Kind u32`

  Holds the DRM_MODE_CONNECTOR kind.
- `KindIndex u32`

  Holds the number of the connector among those of its kind.
- `Connection u32`

  Holds 1 when a display is attached, 2 when not, 3 when unknown.
- `WidthMillimetres u32`

  Holds the width of the display in millimetres.
- `HeightMillimetres u32`

  Holds the height of the display in millimetres.
- `Subpixel u32`

  Holds the subpixel order.
- `Padding u32`

  Holds nothing; aligns the structure.

#### `KernelCrtc`

The request that sets a CRTC, laid out as `struct drm_mode_crtc`.

```foundation
struct KernelCrtc
```

Fields:

- `Connectors *u32`

  Holds the connectors to drive.
- `ConnectorCount u32`

  Holds the number of connectors.
- `Id u32`

  Holds the id of the CRTC.
- `Framebuffer u32`

  Holds the framebuffer to show.
- `X u32`

  Holds the column of the framebuffer shown at the left edge.
- `Y u32`

  Holds the line of the framebuffer shown at the top edge.
- `GammaSize u32`

  Holds the size of the gamma table.
- `ModeValid u32`

  Holds 1 when `Mode` is set.
- `Mode ModeInfo`

  Holds the mode to show.

#### `KernelDirty`

The request that tells a card a framebuffer changed, laid out as
`struct drm_mode_fb_dirty_cmd`.

```foundation
struct KernelDirty
```

Fields:

- `Framebuffer u32`

  Holds the id of the framebuffer.
- `Flags u32`

  Holds no flags.
- `Color u32`

  Holds the fill colour, unused here.
- `ClipCount u32`

  Holds the number of rectangles.
- `Clips *ClipRect`

  Holds the rectangles that changed.

#### `KernelDumb`

The request that creates a dumb buffer, laid out as
`struct drm_mode_create_dumb`.

```foundation
struct KernelDumb
```

Fields:

- `Height u32`

  Holds the height in lines.
- `Width u32`

  Holds the width in pixels.
- `Bits u32`

  Holds the bits per pixel.
- `Flags u32`

  Holds no flags.
- `Handle u32`

  Holds the handle the kernel gives the buffer.
- `Pitch u32`

  Holds the bytes of one line.
- `Size u64`

  Holds the bytes of the whole buffer.

#### `KernelEncoder`

The request that reads an encoder, laid out as
`struct drm_mode_get_encoder`.

```foundation
struct KernelEncoder
```

Fields:

- `Id u32`

  Holds the id of the encoder.
- `Kind u32`

  Holds the DRM_MODE_ENCODER kind.
- `Crtc u32`

  Holds the CRTC it drives, 0 for none.
- `PossibleCrtcs u32`

  Holds the CRTCs it can drive, one bit each.
- `PossibleClones u32`

  Holds the encoders it can clone, one bit each.

#### `KernelFramebuffer`

The request that makes a framebuffer, laid out as
`struct drm_mode_fb_cmd`.

```foundation
struct KernelFramebuffer
```

Fields:

- `Id u32`

  Holds the id the kernel gives the framebuffer.
- `Width u32`

  Holds the width in pixels.
- `Height u32`

  Holds the height in lines.
- `Pitch u32`

  Holds the bytes of one line.
- `Bits u32`

  Holds the bits per pixel.
- `Depth u32`

  Holds the colour depth.
- `Handle u32`

  Holds the handle of the buffer behind it.

#### `KernelFramebuffer2`

The request that makes a framebuffer from up to four planes, laid out as
`struct drm_mode_fb_cmd2`.

```foundation
struct KernelFramebuffer2
```

Fields:

- `Id u32`

  Holds the id the kernel gives the framebuffer.
- `Width u32`

  Holds the width in pixels.
- `Height u32`

  Holds the height in lines.
- `Format u32`

  Holds the DRM fourcc of the pixels.
- `Flags u32`

  Holds DRM_MODE_FB flags; 2 says the modifiers are set.
- `Handle0 u32`

  Holds the handle of plane 0.
- `Handle1 u32`

  Holds the handle of plane 1.
- `Handle2 u32`

  Holds the handle of plane 2.
- `Handle3 u32`

  Holds the handle of plane 3.
- `Pitch0 u32`

  Holds the bytes of one line of plane 0.
- `Pitch1 u32`

  Holds the bytes of one line of plane 1.
- `Pitch2 u32`

  Holds the bytes of one line of plane 2.
- `Pitch3 u32`

  Holds the bytes of one line of plane 3.
- `Offset0 u32`

  Holds where plane 0 starts in its buffer.
- `Offset1 u32`

  Holds where plane 1 starts in its buffer.
- `Offset2 u32`

  Holds where plane 2 starts in its buffer.
- `Offset3 u32`

  Holds where plane 3 starts in its buffer.
- `Padding u32`

  Holds nothing; aligns the modifiers.
- `Modifier0 u64`

  Holds the modifier of plane 0.
- `Modifier1 u64`

  Holds the modifier of plane 1.
- `Modifier2 u64`

  Holds the modifier of plane 2.
- `Modifier3 u64`

  Holds the modifier of plane 3.

#### `KernelMap`

The request that finds where a dumb buffer maps, laid out as
`struct drm_mode_map_dumb`.

```foundation
struct KernelMap
```

Fields:

- `Handle u32`

  Holds the handle of the buffer.
- `Padding u32`

  Holds nothing; aligns the structure.
- `Offset u64`

  Holds the offset to map at.

#### `KernelPageFlip`

The request that shows a framebuffer at the next vertical blank, laid
out as `struct drm_mode_crtc_page_flip`.

```foundation
struct KernelPageFlip
```

Fields:

- `Crtc u32`

  Holds the id of the CRTC.
- `Framebuffer u32`

  Holds the framebuffer to show.
- `Flags u32`

  Holds the DRM_MODE_PAGE_FLIP bits; 1 asks for an event.
- `Reserved u32`

  Holds nothing.
- `UserData u64`

  Holds a value the event carries back.

#### `KernelPlane`

The request that reads a plane, laid out as `struct drm_mode_get_plane`.

```foundation
struct KernelPlane
```

Fields:

- `Id u32`

  Holds the id of the plane.
- `Crtc u32`

  Holds the CRTC the plane is on, 0 when none.
- `Framebuffer u32`

  Holds the framebuffer the plane shows, 0 when none.
- `PossibleCrtcs u32`

  Holds one bit for each CRTC index the plane can be on.
- `GammaSize u32`

  Holds the size of the gamma table.
- `FormatCount u32`

  Holds the number of pixel formats.
- `Formats *u32`

  Holds where the kernel writes the pixel formats.

#### `KernelPlaneResources`

The request that lists the planes of a card, laid out as
`struct drm_mode_get_plane_res`.

```foundation
struct KernelPlaneResources
```

Fields:

- `Planes *u32`

  Holds where the kernel writes plane ids.
- `PlaneCount u32`

  Holds the number of planes.
- `Padding u32`

  Holds nothing; aligns the structure.

#### `KernelPrime`

The request that turns a dmabuf into a handle, laid out as
`struct drm_prime_handle`.

```foundation
struct KernelPrime
```

Fields:

- `Handle u32`

  Holds the handle the kernel gives the buffer.
- `Flags u32`

  Holds no flags.
- `Descriptor i32`

  Holds the dmabuf descriptor.

#### `KernelProperties`

The request that reads the properties of an object, laid out as
`struct drm_mode_obj_get_properties`.

```foundation
struct KernelProperties
```

Fields:

- `Ids *u32`

  Holds where the kernel writes property ids.
- `Values *u64`

  Holds where the kernel writes property values.
- `Count u32`

  Holds the number of properties.
- `Object u32`

  Holds the id of the object.
- `Kind u32`

  Holds the kind of the object, such as `PlaneObject()`.
- `Padding u32`

  Holds nothing; aligns the structure.

#### `KernelProperty`

The request that reads a property, laid out as
`struct drm_mode_get_property`.

```foundation
struct KernelProperty
```

Fields:

- `Values *u64`

  Holds where the kernel writes the allowed values.
- `Enums *u8`

  Holds where the kernel writes the enum names.
- `Id u32`

  Holds the id of the property.
- `Flags u32`

  Holds DRM_MODE_PROP flags.
- `Name0 u64`

  Holds bytes 0 to 7 of the name, which ends in a NUL.
- `Name1 u64`

  Holds bytes 8 to 15 of the name.
- `Name2 u64`

  Holds bytes 16 to 23 of the name.
- `Name3 u64`

  Holds bytes 24 to 31 of the name.
- `ValueCount u32`

  Holds the number of allowed values.
- `EnumCount u32`

  Holds the number of enum names.

#### `KernelResources`

The request that lists a card, laid out as `struct drm_mode_card_res`.

```foundation
struct KernelResources
```

Fields:

- `Framebuffers *u32`

  Holds where the kernel writes framebuffer ids.
- `Crtcs *u32`

  Holds where the kernel writes CRTC ids.
- `Connectors *u32`

  Holds where the kernel writes connector ids.
- `Encoders *u32`

  Holds where the kernel writes encoder ids.
- `FramebufferCount u32`

  Holds the number of framebuffers.
- `CrtcCount u32`

  Holds the number of CRTCs.
- `ConnectorCount u32`

  Holds the number of connectors.
- `EncoderCount u32`

  Holds the number of encoders.
- `MinimumWidth u32`

  Holds the smallest width the card scans out.
- `MaximumWidth u32`

  Holds the largest width the card scans out.
- `MinimumHeight u32`

  Holds the smallest height the card scans out.
- `MaximumHeight u32`

  Holds the largest height the card scans out.

#### `KernelVersion`

The request that names the driver of a card, laid out as
`struct drm_version`.

```foundation
struct KernelVersion
```

Fields:

- `Major i32`

  Holds the major version of the driver.
- `Minor i32`

  Holds the minor version of the driver.
- `Patch i32`

  Holds the patch level of the driver.
- `Padding i32`

  Holds nothing; aligns the structure.
- `NameLength u64`

  Holds the length of the name.
- `Name *u8`

  Holds where the kernel writes the name.
- `DateLength u64`

  Holds the length of the date.
- `Date *u8`

  Holds where the kernel writes the date.
- `DescriptionLength u64`

  Holds the length of the description.
- `Description *u8`

  Holds where the kernel writes the description.

#### `ModeInfo`

A display mode, laid out as `struct drm_mode_modeinfo`.

```foundation
struct ModeInfo
```

Fields:

- `Clock u32`

  Holds the pixel clock in kHz.
- `Width u16`

  Holds the visible width in pixels.
- `HorizontalSyncStart u16`

  Holds the start of the horizontal sync.
- `HorizontalSyncEnd u16`

  Holds the end of the horizontal sync.
- `HorizontalTotal u16`

  Holds the total width, blanking included.
- `HorizontalSkew u16`

  Holds the horizontal skew.
- `Height u16`

  Holds the visible height in lines.
- `VerticalSyncStart u16`

  Holds the start of the vertical sync.
- `VerticalSyncEnd u16`

  Holds the end of the vertical sync.
- `VerticalTotal u16`

  Holds the total height, blanking included.
- `VerticalScan u16`

  Holds the vertical scan count.
- `Refresh u32`

  Holds the refresh rate in Hz.
- `Flags u32`

  Holds the DRM_MODE_FLAG bits.
- `Kind u32`

  Holds the DRM_MODE_TYPE bits; 8 marks the preferred mode.
- `Name0 u32`

  Holds bytes 0 to 3 of the name, such as `1920x1080`, which ends in
  a NUL.
- `Name1 u32`

  Holds bytes 4 to 7 of the name.
- `Name2 u32`

  Holds bytes 8 to 11 of the name.
- `Name3 u32`

  Holds bytes 12 to 15 of the name.
- `Name4 u32`

  Holds bytes 16 to 19 of the name.
- `Name5 u32`

  Holds bytes 20 to 23 of the name.
- `Name6 u32`

  Holds bytes 24 to 27 of the name.
- `Name7 u32`

  Holds bytes 28 to 31 of the name.

#### `Plane`

A plane of a card, read with `ReadPlane`.

```foundation
struct Plane
```

Fields:

- `Id u32`

  Holds the id of the plane.
- `Crtc u32`

  Holds the CRTC the plane is on, 0 when none.
- `Framebuffer u32`

  Holds the framebuffer the plane shows, 0 when none.
- `PossibleCrtcs u32`

  Holds one bit for each CRTC index the plane can be on.

#### `Planes`

The planes of a card, read with `ReadPlanes`.

```foundation
struct Planes
```

##### Methods

###### `At`

Returns the id of plane `index`, or 0 past the last.

```foundation
fn At(self, index u32) u32
```

###### `Count`

Returns the number of planes.

```foundation
fn Count(self) u32
```

#### `Properties`

The properties of an object, read with `ReadProperties`.

```foundation
struct Properties
```

##### Methods

###### `Count`

Returns the number of properties.

```foundation
fn Count(self) u32
```

###### `Id`

Returns the id of property `index`, or 0 past the last.

```foundation
fn Id(self, index u32) u32
```

###### `Value`

Returns the value of property `index`, or 0 past the last.

```foundation
fn Value(self, index u32) u64
```

#### `Resources`

The connectors and CRTCs of a card, read with `ReadResources`.

```foundation
struct Resources
```

##### Methods

###### `Connector`

Returns the id of connector `index`, or 0 past the last.

```foundation
fn Connector(self, index u32) u32
```

###### `ConnectorCount`

Returns the number of connectors.

```foundation
fn ConnectorCount(self) u32
```

###### `Crtc`

Returns the id of CRTC `index`, or 0 past the last.

```foundation
fn Crtc(self, index u32) u32
```

###### `CrtcCount`

Returns the number of CRTCs.

```foundation
fn CrtcCount(self) u32
```

### Functions

#### `AddFramebuffer`

Makes a framebuffer of `format`, a DRM fourcc, from one to four planes
with linear layout. `RemoveFramebuffer` releases it. The error is the
errno.

```foundation
fn AddFramebuffer(card i32, width u32, height u32, format u32, planes [FramebufferPlane]) Result<u32, i32>
```

#### `AllowModeset`

Returns the commit flag that allows a mode change.

```foundation
fn AllowModeset() u32
```

#### `AtomicCapability`

Returns the capability that allows atomic commits.

```foundation
fn AtomicCapability() u64
```

#### `CloseHandle`

Releases a buffer handle.

```foundation
fn CloseHandle(card i32, handle u32) void
```

#### `ConnectorObject`

Returns the object kind of a connector.

```foundation
fn ConnectorObject() u32
```

#### `CreateDumb`

Makes a dumb buffer of `width` by `height` pixels on an open card, a
framebuffer over it, and maps its pixels. The error is the errno.

```foundation
fn CreateDumb(card i32, width u32, height u32) Result<own DumbBuffer, i32>
```

#### `CrtcObject`

Returns the object kind of a CRTC.

```foundation
fn CrtcObject() u32
```

#### `DestroyBlob`

Releases a blob made with `ModeBlob`.

```foundation
fn DestroyBlob(card i32, blob u32) void
```

#### `DriverName`

Returns the name of the driver of an open card, such as `i915` or
`simpledrm`. The error is the errno.

```foundation
fn DriverName(card i32) Result<String, i32>
```

#### `DriverSignal`

Sends request `number` of the card's own driver, one that takes no
argument. The error is the errno.

```foundation
fn DriverSignal(card i32, number u64) Result<void, i32>
```

#### `DriverWrite`

Sends request `number` of the card's own driver with `data` as the
argument the kernel reads, asking again while it is interrupted. The
error is the errno.

```foundation
fn DriverWrite(card i32, number u64, data Bytes) Result<void, i32>
```

#### `DropMaster`

Gives up the DRM master of an open card so another process can take it.
The error is the errno.

```foundation
fn DropMaster(card i32) Result<void, i32>
```

#### `EncoderCrtc`

Returns the CRTC an encoder drives, 0 when it drives none. The error is
the errno.

```foundation
fn EncoderCrtc(card i32, encoder u32) Result<u32, i32>
```

#### `FindDisplayCard`

Returns the path of the first card under /dev/dri that drives a screen,
skipping render-only GPUs that may take a lower number. The error is the
errno of the last card tried, 19 when there is none.

```foundation
fn FindDisplayCard() Result<String, i32>
```

#### `FindProperty`

Finds the property of an object named `name`; 0 when it has none.

```foundation
fn FindProperty(card i32, object u32, kind u32, name String) u32
```

#### `FirmwareDriver`

Reports whether a driver only scans out the framebuffer the firmware
left, such as `simpledrm`, and gives way to the real driver of the card
when it loads.

```foundation
fn FirmwareDriver(name String) bool
```

#### `FlipEvent`

Returns the commit flag that asks for an event once the commit is shown.

```foundation
fn FlipEvent() u32
```

#### `ImportBuffer`

Turns a dmabuf of this card into a buffer handle, which `CloseHandle`
releases. The error is the errno.

```foundation
fn ImportBuffer(card i32, descriptor i32) Result<u32, i32>
```

#### `IsDisplayCard`

Reports whether an open card drives a screen: render-only GPUs have no
CRTC and cannot be asked for their resources.

```foundation
fn IsDisplayCard(card i32) bool
```

#### `MarkDirty`

Tells the card the whole of a framebuffer changed, which cards that
copy it out, such as `simpledrm` and USB displays, wait for. Cards that
scan it out directly refuse the request, which changes nothing.

```foundation
fn MarkDirty(card i32, framebuffer u32, width u32, height u32) void
```

#### `ModeBlob`

Stores a display mode as a blob, as the MODE_ID property of a CRTC
takes it. `DestroyBlob` releases it. The error is the errno.

```foundation
fn ModeBlob(card i32, mode ModeInfo) Result<u32, i32>
```

#### `ModeName`

Returns the name the kernel gives a mode, such as `1920x1080`, with any
byte outside printable ASCII shown as `?`.

```foundation
fn ModeName(mode ModeInfo) String
```

#### `NewAtomic`

Starts an empty set of property values.

```foundation
fn NewAtomic() own Atomic
```

#### `Nonblocking`

Returns the commit flag that returns before the commit is shown.

```foundation
fn Nonblocking() u32
```

#### `PageFlip`

Shows a framebuffer on a CRTC at the next vertical blank, asking the
card for an event when it does. The error is the errno.

```foundation
fn PageFlip(card i32, crtc u32, framebuffer u32) Result<void, i32>
```

#### `PlaneObject`

Returns the object kind of a plane.

```foundation
fn PlaneObject() u32
```

#### `PropertyName`

Returns the name of a property, such as `FB_ID`. The error is the errno.

```foundation
fn PropertyName(card i32, property u32) Result<String, i32>
```

#### `ReadConnector`

Reads a connector of an open card: whether a display is attached, its
encoder and its modes, asking again while their number changes between
the two requests. The error is the errno.

```foundation
fn ReadConnector(card i32, id u32) Result<own Connector, i32>
```

#### `ReadEncoder`

Reads an encoder of an open card. The error is the errno.

```foundation
fn ReadEncoder(card i32, encoder u32) Result<Encoder, i32>
```

#### `ReadEvents`

Reads the events queued for this file, waiting for one when the card
was opened to block. The error is the errno.

```foundation
fn ReadEvents(card i32) Result<own Queue<Event>, i32>
```

#### `ReadPlane`

Reads a plane of an open card. The error is the errno.

```foundation
fn ReadPlane(card i32, id u32) Result<Plane, i32>
```

#### `ReadPlanes`

Reads the planes of an open card; without `UniversalPlanes` set only
overlay planes are listed. The error is the errno.

```foundation
fn ReadPlanes(card i32) Result<own Planes, i32>
```

#### `ReadProperties`

Reads the properties of an object of `kind`, such as `PlaneObject()`.
The error is the errno.

```foundation
fn ReadProperties(card i32, object u32, kind u32) Result<own Properties, i32>
```

#### `ReadResources`

Reads the connectors and CRTCs of an open card, asking again while their
number changes between the two requests. The error is the errno.

```foundation
fn ReadResources(card i32) Result<own Resources, i32>
```

#### `RemoveFramebuffer`

Releases a framebuffer made with `AddFramebuffer`.

```foundation
fn RemoveFramebuffer(card i32, framebuffer u32) void
```

#### `SetClientCapability`

Sets a client capability of an open card. The error is the errno.

```foundation
fn SetClientCapability(card i32, capability u64, value u64) Result<void, i32>
```

#### `SetCrtc`

Shows a framebuffer through a CRTC on one connector in `mode`. The card
must be its DRM master. The error is the errno.

```foundation
fn SetCrtc(card i32, crtc u32, connector u32, framebuffer u32, mode ModeInfo) Result<void, i32>
```

#### `SetMaster`

Makes this process the DRM master of an open card, which changing what
it shows needs. The error is the errno.

```foundation
fn SetMaster(card i32) Result<void, i32>
```

#### `TestOnly`

Returns the commit flag that only checks a commit.

```foundation
fn TestOnly() u32
```

#### `UniversalPlanes`

Returns the capability that shows every plane, primary and cursor
included.

```foundation
fn UniversalPlanes() u64
```

#### `WaitFence`

Waits at most `milliseconds` for a fence, such as the acquire fence of
a buffer, to signal; a negative number waits without limit. Returns
whether it signalled. A fence of -1 has signalled.

```foundation
fn WaitFence(fence i32, milliseconds i32) bool
```

#### `WaitFlip`

Waits up to `milliseconds` for the card to report that a page flip
finished, reading the events it queued. Returns false when none came in
time. The error is the errno.

```foundation
fn WaitFlip(card i32, milliseconds i32) Result<bool, i32>
```
