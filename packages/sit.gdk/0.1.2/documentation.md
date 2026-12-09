# Foundation API Reference

## Package `sit.gdk`

### Types

#### `Clipboard`

Holds one reference to a native Clipboard.

```foundation
struct Clipboard
```

Implements: `IsClipboard`.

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

#### `ContentProvider`

Holds one reference to a native ContentProvider.

```foundation
struct ContentProvider
```

Implements: `IsContentProvider`.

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

#### `Device`

Holds one reference to a native Device.

```foundation
struct Device
```

Implements: `IsDevice`.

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

#### `Display`

Holds one reference to a native Display.

```foundation
struct Display
```

Implements: `IsDisplay`.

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

#### `Drag`

Holds one reference to a native Drag.

```foundation
struct Drag
```

Implements: `IsDrag`.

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

#### `Paintable`

Holds one reference to a native Paintable.

```foundation
struct Paintable
```

Implements: `IsPaintable`.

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

#### `Surface`

Holds one reference to a native Surface.

```foundation
struct Surface
```

Implements: `IsSurface`.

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

#### `Texture`

Holds one reference to a native Texture.

```foundation
struct Texture
```

Implements: `IsTexture`.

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

#### `Toplevel`

Holds one reference to a native Toplevel.

```foundation
struct Toplevel
```

Implements: `IsToplevel`.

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

### Enums

#### `MemoryFormat`

Describes how pixels are laid out in memory.

```foundation
enum MemoryFormat
```

Variants:

- `B8G8R8A8Premultiplied`

  Holds 8 bit blue, green, red and premultiplied alpha.
- `A8R8G8B8Premultiplied`

  Holds 8 bit alpha and premultiplied red, green, blue.
- `R8G8B8A8Premultiplied`

  Holds 8 bit red, green, blue and premultiplied alpha.
- `B8G8R8A8`

  Holds 8 bit blue, green, red and alpha.
- `A8R8G8B8`

  Holds 8 bit alpha, red, green and blue.
- `R8G8B8A8`

  Holds 8 bit red, green, blue and alpha.
- `A8B8G8R8`

  Holds 8 bit alpha, blue, green and red.
- `R8G8B8`

  Holds 8 bit red, green and blue.
- `B8G8R8`

  Holds 8 bit blue, green and red.
- `R16G16B16`

  Holds 16 bit red, green and blue.
- `R16G16B16A16Premultiplied`

  Holds 16 bit red, green, blue and premultiplied alpha.
- `R16G16B16A16`

  Holds 16 bit red, green, blue and alpha.
- `R16G16B16Float`

  Holds half float red, green and blue.
- `R16G16B16A16FloatPremultiplied`

  Holds half float red, green, blue and premultiplied alpha.
- `R16G16B16A16Float`

  Holds half float red, green, blue and alpha.
- `R32G32B32Float`

  Holds float red, green and blue.
- `R32G32B32A32FloatPremultiplied`

  Holds float red, green, blue and premultiplied alpha.
- `R32G32B32A32Float`

  Holds float red, green, blue and alpha.
- `G8A8Premultiplied`

  Holds 8 bit grey and premultiplied alpha.
- `G8A8`

  Holds 8 bit grey and alpha.
- `G8`

  Holds 8 bit grey.
- `G16A16Premultiplied`

  Holds 16 bit grey and premultiplied alpha.
- `G16A16`

  Holds 16 bit grey and alpha.
- `G16`

  Holds 16 bit grey.
- `A8`

  Holds 8 bit alpha.
- `A16`

  Holds 16 bit alpha.
- `A16Float`

  Holds half float alpha.
- `A32Float`

  Holds float alpha.
- `A8B8G8R8Premultiplied`

  Holds 8 bit premultiplied alpha, blue, green and red.
- `B8G8R8X8`

  Holds 8 bit blue, green, red and padding.
- `X8R8G8B8`

  Holds 8 bit padding, red, green and blue.
- `R8G8B8X8`

  Holds 8 bit red, green, blue and padding.
- `X8B8G8R8`

  Holds 8 bit padding, blue, green and red.

### Contracts

#### `IsClipboard`

Represents data shared between applications or inside an application.

```foundation
contract IsClipboard
```

Extends: `IsObject`.

Methods:

##### `ReadTextureAsync`

Asynchronously request the @clipboard contents converted to a
`GdkTexture`.

```foundation
fn ReadTextureAsync(self, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `ReadTextureFinish`

Finishes an asynchronous clipboard read.

```foundation
fn ReadTextureFinish(self, resultValue IsAsyncResult) Result<Option<Texture>, Error>
```

#### `IsContentProvider`

Provides content for the clipboard or for drag-and-drop operations in a
number of formats.

```foundation
contract IsContentProvider
```

Extends: `IsObject`.

#### `IsDevice`

Represents an input device, such as a keyboard, mouse or touchpad.

```foundation
contract IsDevice
```

Extends: `IsObject`.

#### `IsDisplay`

A representation of a workstation.

```foundation
contract IsDisplay
```

Extends: `IsObject`.

Methods:

##### `GetClipboard`

Gets the clipboard used for copy/paste operations.

```foundation
fn GetClipboard(self) Clipboard
```

#### `IsDrag`

Represents the source of an ongoing DND operation.

```foundation
contract IsDrag
```

Extends: `IsObject`.

#### `IsPaintable`

An interface for content that can be painted.

```foundation
contract IsPaintable
```

Extends: `IsObject`.

#### `IsSurface`

Represents a rectangular region on the screen.

```foundation
contract IsSurface
```

Extends: `IsObject`.

#### `IsTexture`

Refers to pixel data in various forms.

```foundation
contract IsTexture
```

Extends: `IsObject`, `IsPaintable`, `IsIcon`.

Methods:

##### `GetHeight`

Returns the height of the @texture, in pixels.

```foundation
fn GetHeight(self) i32
```

##### `GetWidth`

Returns the width of @texture, in pixels.

```foundation
fn GetWidth(self) i32
```

##### `SaveToPng`

Store the given @texture to the @filename as a PNG file.

```foundation
fn SaveToPng(self, filename String) bool
```

#### `IsToplevel`

A freestanding toplevel surface.

```foundation
contract IsToplevel
```

Extends: `IsObject`.

Methods:

##### `BeginMove`

Begins an interactive move operation.

```foundation
fn BeginMove(self, device IsDevice, button i32, x f64, y f64, timestamp u32) void
```

### Functions

#### `ClipboardFrom`

Wraps a native Clipboard, taking its reference when full.

SAFETY: the pointer must be a live Clipboard instance.

```foundation
fn ClipboardFrom(pointer *void, full bool) Clipboard
```

#### `ClipboardFromNullable`

Wraps a borrowed native Clipboard that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Clipboard.

```foundation
fn ClipboardFromNullable(pointer *void) Clipboard
```

#### `ClipboardFromOptional`

Wraps a native Clipboard that may be null.

SAFETY: the pointer must be null or a live Clipboard.

```foundation
fn ClipboardFromOptional(pointer *void, full bool) Option<Clipboard>
```

#### `ClipboardSetText`

Puts text on a clipboard.

```foundation
fn ClipboardSetText(clipboard IsClipboard, value String) void
```

#### `ContentProviderFrom`

Wraps a native ContentProvider, taking its reference when full.

SAFETY: the pointer must be a live ContentProvider instance.

```foundation
fn ContentProviderFrom(pointer *void, full bool) ContentProvider
```

#### `ContentProviderFromNullable`

Wraps a borrowed native ContentProvider that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ContentProvider.

```foundation
fn ContentProviderFromNullable(pointer *void) ContentProvider
```

#### `ContentProviderFromOptional`

Wraps a native ContentProvider that may be null.

SAFETY: the pointer must be null or a live ContentProvider.

```foundation
fn ContentProviderFromOptional(pointer *void, full bool) Option<ContentProvider>
```

#### `DeviceFrom`

Wraps a native Device, taking its reference when full.

SAFETY: the pointer must be a live Device instance.

```foundation
fn DeviceFrom(pointer *void, full bool) Device
```

#### `DeviceFromNullable`

Wraps a borrowed native Device that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Device.

```foundation
fn DeviceFromNullable(pointer *void) Device
```

#### `DeviceFromOptional`

Wraps a native Device that may be null.

SAFETY: the pointer must be null or a live Device.

```foundation
fn DeviceFromOptional(pointer *void, full bool) Option<Device>
```

#### `DisplayFrom`

Wraps a native Display, taking its reference when full.

SAFETY: the pointer must be a live Display instance.

```foundation
fn DisplayFrom(pointer *void, full bool) Display
```

#### `DisplayFromNullable`

Wraps a borrowed native Display that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Display.

```foundation
fn DisplayFromNullable(pointer *void) Display
```

#### `DisplayFromOptional`

Wraps a native Display that may be null.

SAFETY: the pointer must be null or a live Display.

```foundation
fn DisplayFromOptional(pointer *void, full bool) Option<Display>
```

#### `DisplayGetDefault`

Gets the default `GdkDisplay`.

```foundation
fn DisplayGetDefault() Option<Display>
```

#### `DragActionAsk`

The Ask flag of DragAction.

```foundation
fn DragActionAsk() u32
```

#### `DragActionCopy`

The Copy flag of DragAction.

```foundation
fn DragActionCopy() u32
```

#### `DragActionLink`

The Link flag of DragAction.

```foundation
fn DragActionLink() u32
```

#### `DragActionMove`

The Move flag of DragAction.

```foundation
fn DragActionMove() u32
```

#### `DragActionNone`

The None flag of DragAction.

```foundation
fn DragActionNone() u32
```

#### `DragFrom`

Wraps a native Drag, taking its reference when full.

SAFETY: the pointer must be a live Drag instance.

```foundation
fn DragFrom(pointer *void, full bool) Drag
```

#### `DragFromNullable`

Wraps a borrowed native Drag that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Drag.

```foundation
fn DragFromNullable(pointer *void) Drag
```

#### `DragFromOptional`

Wraps a native Drag that may be null.

SAFETY: the pointer must be null or a live Drag.

```foundation
fn DragFromOptional(pointer *void, full bool) Option<Drag>
```

#### `FrameTime`

Returns the time of the frame a frame clock is drawing, in microseconds.

SAFETY: clock must be a live GdkFrameClock.

```foundation
fn FrameTime(clock *void) i64
```

#### `KeyvalToLower`

Converts a key value to lower case, if applicable.

```foundation
fn KeyvalToLower(keyval u32) u32
```

#### `ModifierTypeAltMask`

The AltMask flag of ModifierType.

```foundation
fn ModifierTypeAltMask() u32
```

#### `ModifierTypeButton1Mask`

The Button1Mask flag of ModifierType.

```foundation
fn ModifierTypeButton1Mask() u32
```

#### `ModifierTypeButton2Mask`

The Button2Mask flag of ModifierType.

```foundation
fn ModifierTypeButton2Mask() u32
```

#### `ModifierTypeButton3Mask`

The Button3Mask flag of ModifierType.

```foundation
fn ModifierTypeButton3Mask() u32
```

#### `ModifierTypeButton4Mask`

The Button4Mask flag of ModifierType.

```foundation
fn ModifierTypeButton4Mask() u32
```

#### `ModifierTypeButton5Mask`

The Button5Mask flag of ModifierType.

```foundation
fn ModifierTypeButton5Mask() u32
```

#### `ModifierTypeControlMask`

The ControlMask flag of ModifierType.

```foundation
fn ModifierTypeControlMask() u32
```

#### `ModifierTypeHyperMask`

The HyperMask flag of ModifierType.

```foundation
fn ModifierTypeHyperMask() u32
```

#### `ModifierTypeLockMask`

The LockMask flag of ModifierType.

```foundation
fn ModifierTypeLockMask() u32
```

#### `ModifierTypeMetaMask`

The MetaMask flag of ModifierType.

```foundation
fn ModifierTypeMetaMask() u32
```

#### `ModifierTypeNoModifierMask`

The NoModifierMask flag of ModifierType.

```foundation
fn ModifierTypeNoModifierMask() u32
```

#### `ModifierTypeShiftMask`

The ShiftMask flag of ModifierType.

```foundation
fn ModifierTypeShiftMask() u32
```

#### `ModifierTypeSuperMask`

The SuperMask flag of ModifierType.

```foundation
fn ModifierTypeSuperMask() u32
```

#### `NewMemoryTexture`

Makes a texture from rows of pixels in a memory format.

```foundation
fn NewMemoryTexture(width i32, height i32, format MemoryFormat, data NativeBytes, stride u64) Texture
```

#### `NewTextureFromFilename`

Creates a new texture by loading an image from a file.

```foundation
fn NewTextureFromFilename(path String) Result<Texture, Error>
```

#### `PaintableFrom`

Wraps a native Paintable, taking its reference when full.

SAFETY: the pointer must be a live Paintable instance.

```foundation
fn PaintableFrom(pointer *void, full bool) Paintable
```

#### `PaintableFromNullable`

Wraps a borrowed native Paintable that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Paintable.

```foundation
fn PaintableFromNullable(pointer *void) Paintable
```

#### `PaintableFromOptional`

Wraps a native Paintable that may be null.

SAFETY: the pointer must be null or a live Paintable.

```foundation
fn PaintableFromOptional(pointer *void, full bool) Option<Paintable>
```

#### `ParseRgba`

Parses a CSS colour into a GdkRGBA of four floats.

SAFETY: rgba must hold four floats; spec must be NUL-terminated.

```foundation
fn ParseRgba(rgba *f32, spec *const u8) bool
```

#### `SurfaceFrom`

Wraps a native Surface, taking its reference when full.

SAFETY: the pointer must be a live Surface instance.

```foundation
fn SurfaceFrom(pointer *void, full bool) Surface
```

#### `SurfaceFromNullable`

Wraps a borrowed native Surface that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Surface.

```foundation
fn SurfaceFromNullable(pointer *void) Surface
```

#### `SurfaceFromOptional`

Wraps a native Surface that may be null.

SAFETY: the pointer must be null or a live Surface.

```foundation
fn SurfaceFromOptional(pointer *void, full bool) Option<Surface>
```

#### `TextureDownloadInto`

Copies the pixels of a texture into memory in a format, row by row.

SAFETY: the destination must hold height rows of stride bytes.

```foundation
fn TextureDownloadInto(texture IsTexture, format MemoryFormat, destination *u8, stride u64) void
```

#### `TextureFrom`

Wraps a native Texture, taking its reference when full.

SAFETY: the pointer must be a live Texture instance.

```foundation
fn TextureFrom(pointer *void, full bool) Texture
```

#### `TextureFromNullable`

Wraps a borrowed native Texture that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Texture.

```foundation
fn TextureFromNullable(pointer *void) Texture
```

#### `TextureFromOptional`

Wraps a native Texture that may be null.

SAFETY: the pointer must be null or a live Texture.

```foundation
fn TextureFromOptional(pointer *void, full bool) Option<Texture>
```

#### `ToplevelFrom`

Wraps a native Toplevel, taking its reference when full.

SAFETY: the pointer must be a live Toplevel instance.

```foundation
fn ToplevelFrom(pointer *void, full bool) Toplevel
```

#### `ToplevelFromNullable`

Wraps a borrowed native Toplevel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Toplevel.

```foundation
fn ToplevelFromNullable(pointer *void) Toplevel
```

#### `ToplevelFromOptional`

Wraps a native Toplevel that may be null.

SAFETY: the pointer must be null or a live Toplevel.

```foundation
fn ToplevelFromOptional(pointer *void, full bool) Option<Toplevel>
```
