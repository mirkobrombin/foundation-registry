# Foundation API Reference

## Package `sinty.led`

### Types

#### `LedContext`

Named values that scene templates refer to as {name}.

```foundation
struct LedContext
```

##### Methods

###### `ConnectChanged`

Calls handler with the name of every value that changes.

```foundation
fn ConnectChanged(self, $handler fn(String) void) i32
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Expand`

Replaces every {name} in a template with its value.

```foundation
fn Expand(self, template String) String
```

###### `Keys`

Returns the names of the values set so far.

```foundation
fn Keys(self) List
```

###### `Pointer`

Returns the state object, for LedContextFrom.

```foundation
fn Pointer(self) *void
```

###### `SetValue`

Sets a value and tells listeners when it changed.

```foundation
fn SetValue(self, key String, value String) void
```

###### `Truthy`

Tells whether a condition holds: empty, or expanding to something
other than "", "0" or "false".

```foundation
fn Truthy(self, expression String) bool
```

###### `Value`

Returns a value, or "" when it was never set.

```foundation
fn Value(self, key String) String
```

#### `LedDevice`

A connection to the LED matrix daemon.

```foundation
struct LedDevice
```

Fields:

- `Width i32`
- `Height i32`
- `Levels i32`
- `Firmware u32`

##### Methods

###### `Brightness`

Sets the brightness, 0 to 7.

```foundation
fn Brightness(self, level i32) bool
```

###### `Clear`

Turns every pixel off.

```foundation
fn Clear(self) bool
```

###### `Clone`

Retains the same connection.

```foundation
fn Clone(self) LedDevice
```

###### `Close`

Closes the connection.

```foundation
fn Close(self) void
```

###### `ConnectLost`

Calls handler once when the connection breaks.

```foundation
fn ConnectLost(self, $handler fn() void) i32
```

###### `Frame`

Shows a frame of one brightness level per pixel.

```foundation
fn Frame(self, pixels Bytes) bool
```

###### `Hold`

Keeps the current frame on screen while held.

```foundation
fn Hold(self, held bool) bool
```

###### `Keep`

Keeps the connection on a GObject under a key until it is forgotten.

SAFETY: holder must be a live GObject.

```foundation
fn Keep(self, holder *void, key String) void
```

#### `LedFrame`

One frame of a bitmap layer, one brightness level per pixel.

```foundation
struct LedFrame
```

Implements: `Cloner<LedFrame>`.

Fields:

- `DurationMs i32`
- `Pixels Vec<i32>`

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) LedFrame
```

###### `Copy`

Returns an independent copy.

```foundation
fn Copy(self) LedFrame
```

#### `LedLayer`

One drawing step of a scene.

```foundation
struct LedLayer
```

Implements: `Cloner<LedLayer>`.

Fields:

- `Kind LedLayerKind`
- `Name String`
- `X i32`
- `Y i32`
- `Width i32`
- `Height i32`
- `Level i32`
- `When String`
- `BlinkMs i32`
- `Visible bool`
- `Text String`
- `Scroll LedScroll`
- `Speed i32`
- `Gap i32`
- `Tracking i32`
- `AlternateLevel i32`
- `Source String`
- `Vertical bool`
- `Frames Vec<LedFrame>`

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) LedLayer
```

###### `Copy`

Returns an independent copy.

```foundation
fn Copy(self) LedLayer
```

###### `FrameAt`

Returns the frame shown at a time, or nothing without frames.

```foundation
fn FrameAt(self, ms i64) Option<LedFrame>
```

###### `TotalMs`

Returns the length of one animation cycle in milliseconds.

```foundation
fn TotalMs(self) i32
```

#### `LedScene`

A picture or animation for the matrix, drawn layer by layer.

```foundation
struct LedScene
```

Fields:

- `Name String`
- `Width i32`
- `Height i32`
- `Layers Vec<LedLayer>`

##### Methods

###### `Copy`

Returns an independent copy.

```foundation
fn Copy(self) LedScene
```

###### `Save`

Writes the scene file, creating its folder.

```foundation
fn Save(self, file String) Result<void, String>
```

###### `ToJson`

Returns the scene as an indented scene file.

```foundation
fn ToJson(self) String
```

### Enums

#### `LedLayerKind`

What a layer draws.

```foundation
enum LedLayerKind
```

Variants:

- `Text`
- `Bitmap`
- `Bar`

#### `LedScroll`

How a text layer moves.

```foundation
enum LedScroll
```

Variants:

- `Never`
- `Auto`
- `Always`

### Functions

#### `LedAnimated`

Tells whether a scene changes over time and needs frequent redraws.

```foundation
fn LedAnimated(scene LedScene, context LedContext) bool
```

#### `LedContextFrom`

Wraps the context whose state object is pointer, adding a reference.

SAFETY: pointer must be the state of a live context.

```foundation
fn LedContextFrom(pointer *void) LedContext
```

#### `LedDeviceForget`

Drops the connection kept on a GObject under a key.

SAFETY: holder must be a live GObject.

```foundation
fn LedDeviceForget(holder *void, key String) void
```

#### `LedDeviceKept`

Returns the connection kept on a GObject under a key.

SAFETY: holder must be a live GObject.

```foundation
fn LedDeviceKept(holder *void, key String) Option<LedDevice>
```

#### `LedDeviceOpen`

Connects to the matrix daemon and asks for the matrix size.

```foundation
fn LedDeviceOpen() Option<LedDevice>
```

#### `LedDevicePresent`

Tells whether the matrix daemon is running.

```foundation
fn LedDevicePresent() bool
```

#### `LedDeviceSocketPath`

The socket the matrix daemon listens on.

```foundation
fn LedDeviceSocketPath() String
```

#### `LedDrawGlyph`

Draws one character through plot, which gets x, y and whether the
alternate level applies; returns its width.

```foundation
fn LedDrawGlyph(code u64, x i32, y i32, alternate bool, plot fn(i32, i32, bool) void) i32
```

#### `LedDrawText`

Draws a text through plot; every second digit in a run uses the
alternate level.

```foundation
fn LedDrawText(value String, x i32, y i32, plot fn(i32, i32, bool) void, tracking i32) void
```

#### `LedFontHeight`

Height of a glyph in pixels.

```foundation
fn LedFontHeight() i32
```

#### `LedFontSpaceWidth`

Width of a space in pixels.

```foundation
fn LedFontSpaceWidth() i32
```

#### `LedGlyphWidth`

Returns the width of a character in pixels.

```foundation
fn LedGlyphWidth(code u64) i32
```

#### `LedLayerKindFrom`

Reads a layer kind from its identifier; unknown identifiers are text.

```foundation
fn LedLayerKindFrom(id String) LedLayerKind
```

#### `LedLayerKindId`

The identifier of a layer kind in a scene file.

```foundation
fn LedLayerKindId(kind LedLayerKind) String
```

#### `LedPixelBytes`

Packs rendered levels into bytes for the matrix.

```foundation
fn LedPixelBytes(pixels Vec<i32>) own Bytes
```

#### `LedRender`

Draws a scene at a time, returning one brightness level per pixel.

```foundation
fn LedRender(scene LedScene, context LedContext, ms i64) Vec<i32>
```

#### `LedSceneBuiltin`

Returns a scene that comes with the system; unknown identifiers give the
clock.

```foundation
fn LedSceneBuiltin(id String, width i32, height i32) LedScene
```

#### `LedSceneBuiltinIds`

The identifiers of the scenes that come with the system.

```foundation
fn LedSceneBuiltinIds() List
```

#### `LedSceneFormat`

The file format identifier of a scene.

```foundation
fn LedSceneFormat() String
```

#### `LedSceneFromJson`

Reads a scene file.

```foundation
fn LedSceneFromJson(data String) Result<LedScene, String>
```

#### `LedSceneLoad`

Reads a scene file from disk.

```foundation
fn LedSceneLoad(file String) Result<LedScene, String>
```

#### `LedSceneUserDir`

The folder holding the user's own scenes.

```foundation
fn LedSceneUserDir() String
```

#### `LedSceneVersion`

The newest scene file version this code reads.

```foundation
fn LedSceneVersion() i32
```

#### `LedScrollFrom`

Reads a scroll mode from its identifier; unknown identifiers never scroll.

```foundation
fn LedScrollFrom(id String) LedScroll
```

#### `LedScrollId`

The identifier of a scroll mode in a scene file.

```foundation
fn LedScrollId(scroll LedScroll) String
```

#### `LedTextWidth`

Returns the width of a text in pixels with the given space between
characters.

```foundation
fn LedTextWidth(value String, tracking i32) i32
```

#### `NewLedContext`

Returns an empty context.

```foundation
fn NewLedContext() LedContext
```

#### `NewLedFrame`

Returns a dark frame of the given size lasting 100 ms.

```foundation
fn NewLedFrame(width i32, height i32) LedFrame
```

#### `NewLedLayer`

Returns a text layer with the default settings.

```foundation
fn NewLedLayer() LedLayer
```

#### `NewLedScene`

Returns an empty scene.

```foundation
fn NewLedScene(name String, width i32, height i32) LedScene
```

#### `NewLedTextLayer`

Returns a text layer showing a template.

```foundation
fn NewLedTextLayer(template String) LedLayer
```
