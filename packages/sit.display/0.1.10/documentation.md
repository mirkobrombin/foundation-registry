# Foundation API Reference

## Package `sit.display`

### Types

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

#### `ButtonEvent`

Holds one reference to a native ButtonEvent.

```foundation
struct ButtonEvent
```

Implements: `IsButtonEvent`.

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

#### `CairoContext`

Holds one reference to a native CairoContext.

```foundation
struct CairoContext
```

Implements: `IsCairoContext`.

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

#### `CicpParams`

Holds one reference to a native CicpParams.

```foundation
struct CicpParams
```

Implements: `IsCicpParams`.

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

#### `ColorState`

Holds one reference to a native ColorState.

```foundation
struct ColorState
```

Implements: `IsColorState`.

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

#### `ContentDeserializer`

Holds one reference to a native ContentDeserializer.

```foundation
struct ContentDeserializer
```

Implements: `IsContentDeserializer`.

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

#### `ContentFormats`

Holds one reference to a native ContentFormats.

```foundation
struct ContentFormats
```

Implements: `IsContentFormats`.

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

#### `ContentFormatsBuilder`

Holds one reference to a native ContentFormatsBuilder.

```foundation
struct ContentFormatsBuilder
```

Implements: `IsContentFormatsBuilder`.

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

#### `ContentSerializer`

Holds one reference to a native ContentSerializer.

```foundation
struct ContentSerializer
```

Implements: `IsContentSerializer`.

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

#### `CrossingEvent`

Holds one reference to a native CrossingEvent.

```foundation
struct CrossingEvent
```

Implements: `IsCrossingEvent`.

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

#### `Cursor`

Holds one reference to a native Cursor.

```foundation
struct Cursor
```

Implements: `IsCursor`.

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

#### `DNDEvent`

Holds one reference to a native DNDEvent.

```foundation
struct DNDEvent
```

Implements: `IsDNDEvent`.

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

#### `DeleteEvent`

Holds one reference to a native DeleteEvent.

```foundation
struct DeleteEvent
```

Implements: `IsDeleteEvent`.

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

#### `DeviceGetSurfaceAtPositionResult`

Holds the values returned by sit_device_get_surface_at_position.

```foundation
struct DeviceGetSurfaceAtPositionResult
```

Fields:

- `WinX f64`

  Holds the win_x value.
- `WinY f64`

  Holds the win_y value.
- `Returned Option<Surface>`

  Holds the returned value.

#### `DevicePad`

Holds one reference to a native DevicePad.

```foundation
struct DevicePad
```

Implements: `IsDevicePad`.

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

#### `DeviceTool`

Holds one reference to a native DeviceTool.

```foundation
struct DeviceTool
```

Implements: `IsDeviceTool`.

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

#### `DisplayManager`

Holds one reference to a native DisplayManager.

```foundation
struct DisplayManager
```

Implements: `IsDisplayManager`.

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

#### `DisplayTranslateKeyResult`

Holds the values returned by sit_display_translate_key.

```foundation
struct DisplayTranslateKeyResult
```

Fields:

- `Keyval u32`

  Holds the keyval value.
- `EffectiveGroup i32`

  Holds the effective_group value.
- `Level i32`

  Holds the level value.
- `Consumed u32`

  Holds the consumed value.

#### `DmabufFormats`

Holds one reference to a native DmabufFormats.

```foundation
struct DmabufFormats
```

Implements: `IsDmabufFormats`.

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

#### `DmabufFormatsGetFormatResult`

Holds the values returned by sit_dmabuf_formats_get_format.

```foundation
struct DmabufFormatsGetFormatResult
```

Fields:

- `Fourcc u32`

  Holds the fourcc value.
- `Modifier u64`

  Holds the modifier value.

#### `DmabufTexture`

Holds one reference to a native DmabufTexture.

```foundation
struct DmabufTexture
```

Implements: `IsDmabufTexture`.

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

#### `DmabufTextureBuilder`

Holds one reference to a native DmabufTextureBuilder.

```foundation
struct DmabufTextureBuilder
```

Implements: `IsDmabufTextureBuilder`.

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

#### `DownloadedPixels`

Holds the pixels of a texture with the length of one row.

```foundation
struct DownloadedPixels
```

Fields:

- `Data own Bytes`

  Holds the rows of pixels.
- `Stride u64`

  Holds the number of bytes from one row to the next.

#### `DragOperation`

Holds one reference to a native DragOperation.

```foundation
struct DragOperation
```

Implements: `IsDragOperation`.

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

#### `DragSurface`

Holds one reference to a native DragSurface.

```foundation
struct DragSurface
```

Implements: `IsDragSurface`.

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

#### `DrawContext`

Holds one reference to a native DrawContext.

```foundation
struct DrawContext
```

Implements: `IsDrawContext`.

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

#### `DropOperation`

Holds one reference to a native DropOperation.

```foundation
struct DropOperation
```

Implements: `IsDropOperation`.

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

#### `Event`

Holds one reference to a native Event.

```foundation
struct Event
```

Implements: `IsEvent`.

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

#### `EventGetCenterResult`

Holds the values returned by sit_events_get_center.

```foundation
struct EventGetCenterResult
```

Fields:

- `X f64`

  Holds the x value.
- `Y f64`

  Holds the y value.

#### `EventGetPositionResult`

Holds the values returned by sit_event_get_position.

```foundation
struct EventGetPositionResult
```

Fields:

- `X f64`

  Holds the x value.
- `Y f64`

  Holds the y value.

#### `FocusEvent`

Holds one reference to a native FocusEvent.

```foundation
struct FocusEvent
```

Implements: `IsFocusEvent`.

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

#### `FrameClock`

Holds one reference to a native FrameClock.

```foundation
struct FrameClock
```

Implements: `IsFrameClock`.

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

#### `FrameClockGetRefreshInfoResult`

Holds the values returned by sit_frame_clock_get_refresh_info.

```foundation
struct FrameClockGetRefreshInfoResult
```

Fields:

- `RefreshIntervalReturn i64`

  Holds the refresh_interval_return value.
- `PresentationTimeReturn i64`

  Holds the presentation_time_return value.

#### `FrameTimings`

Holds one reference to a native FrameTimings.

```foundation
struct FrameTimings
```

Implements: `IsFrameTimings`.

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

#### `GLContext`

Holds one reference to a native GLContext.

```foundation
struct GLContext
```

Implements: `IsGLContext`.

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

#### `GLContextGetRequiredVersionResult`

Holds the values returned by sit_gl_context_get_required_version.

```foundation
struct GLContextGetRequiredVersionResult
```

Fields:

- `Major i32`

  Holds the major value.
- `Minor i32`

  Holds the minor value.

#### `GLContextGetVersionResult`

Holds the values returned by sit_gl_context_get_version.

```foundation
struct GLContextGetVersionResult
```

Fields:

- `Major i32`

  Holds the major value.
- `Minor i32`

  Holds the minor value.

#### `GLTexture`

Holds one reference to a native GLTexture.

```foundation
struct GLTexture
```

Implements: `IsGLTexture`.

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

#### `GLTextureBuilder`

Holds one reference to a native GLTextureBuilder.

```foundation
struct GLTextureBuilder
```

Implements: `IsGLTextureBuilder`.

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

#### `GrabBrokenEvent`

Holds one reference to a native GrabBrokenEvent.

```foundation
struct GrabBrokenEvent
```

Implements: `IsGrabBrokenEvent`.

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

#### `ImageSize`

Pixel dimensions reported by an image header.

```foundation
struct ImageSize
```

Fields:

- `Width i32`

  Width in pixels.
- `Height i32`

  Height in pixels.

#### `KeyEvent`

Holds one reference to a native KeyEvent.

```foundation
struct KeyEvent
```

Implements: `IsKeyEvent`.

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

#### `KeyEventGetMatchResult`

Holds the values returned by sit_key_event_get_match.

```foundation
struct KeyEventGetMatchResult
```

Fields:

- `Keyval u32`

  Holds the keyval value.
- `Modifiers u32`

  Holds the modifiers value.

#### `KeymapKey`

Represents a hardware key that can be mapped to a keyval.

```foundation
struct KeymapKey
```

Fields:

- `Keycode u32`

  the hardware keycode.
- `Group i32`

  indicates movement in a horizontal direction.
- `Level i32`

  indicates which symbol on the key will be used, in a vertical direction.

#### `KeyvalConvertCaseResult`

Holds the values returned by sit_keyval_convert_case.

```foundation
struct KeyvalConvertCaseResult
```

Fields:

- `Lower u32`

  Holds the lower value.
- `Upper u32`

  Holds the upper value.

#### `MemoryTexture`

Holds one reference to a native MemoryTexture.

```foundation
struct MemoryTexture
```

Implements: `IsMemoryTexture`.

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

#### `MemoryTextureBuilder`

Holds one reference to a native MemoryTextureBuilder.

```foundation
struct MemoryTextureBuilder
```

Implements: `IsMemoryTextureBuilder`.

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

#### `Monitor`

Holds one reference to a native Monitor.

```foundation
struct Monitor
```

Implements: `IsMonitor`.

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

#### `MotionEvent`

Holds one reference to a native MotionEvent.

```foundation
struct MotionEvent
```

Implements: `IsMotionEvent`.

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

#### `PadEvent`

Holds one reference to a native PadEvent.

```foundation
struct PadEvent
```

Implements: `IsPadEvent`.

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

#### `PadEventGetAxisValueResult`

Holds the values returned by sit_pad_event_get_axis_value.

```foundation
struct PadEventGetAxisValueResult
```

Fields:

- `Index u32`

  Holds the index value.
- `Value f64`

  Holds the value value.

#### `PadEventGetGroupModeResult`

Holds the values returned by sit_pad_event_get_group_mode.

```foundation
struct PadEventGetGroupModeResult
```

Fields:

- `Group u32`

  Holds the group value.
- `Mode u32`

  Holds the mode value.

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

#### `PaintableComputeConcreteSizeResult`

Holds the values returned by sit_paintable_compute_concrete_size.

```foundation
struct PaintableComputeConcreteSizeResult
```

Fields:

- `ConcreteWidth f64`

  Holds the concrete_width value.
- `ConcreteHeight f64`

  Holds the concrete_height value.

#### `Pixbuf`

A decoded GdkPixbuf with its original dimensions.

```foundation
struct Pixbuf
```

##### Methods

###### `Height`

Returns the height in pixels.

```foundation
fn Height(self) i32
```

###### `SavePng`

Writes the picture to a PNG file.

```foundation
fn SavePng(self, file String) Result<void, String>
```

###### `Scale`

Scales both dimensions with bilinear interpolation.

```foundation
fn Scale(self, width i32, height i32) Option<Pixbuf>
```

###### `Width`

Returns the width in pixels.

```foundation
fn Width(self) i32
```

#### `Popup`

Holds one reference to a native Popup.

```foundation
struct Popup
```

Implements: `IsPopup`.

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

#### `PopupLayout`

Holds one reference to a native PopupLayout.

```foundation
struct PopupLayout
```

Implements: `IsPopupLayout`.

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

#### `PopupLayoutGetOffsetResult`

Holds the values returned by sit_popup_layout_get_offset.

```foundation
struct PopupLayoutGetOffsetResult
```

Fields:

- `Dx i32`

  Holds the dx value.
- `Dy i32`

  Holds the dy value.

#### `PopupLayoutGetShadowWidthResult`

Holds the values returned by sit_popup_layout_get_shadow_width.

```foundation
struct PopupLayoutGetShadowWidthResult
```

Fields:

- `Left i32`

  Holds the left value.
- `Right i32`

  Holds the right value.
- `Top i32`

  Holds the top value.
- `Bottom i32`

  Holds the bottom value.

#### `ProximityEvent`

Holds one reference to a native ProximityEvent.

```foundation
struct ProximityEvent
```

Implements: `IsProximityEvent`.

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

#### `RGBA`

Represents a color, in a way that is compatible with cairo’s notion of
color.

```foundation
struct RGBA
```

Fields:

- `Red f32`

  The intensity of the red channel from 0.0 to 1.0 inclusive
- `Green f32`

  The intensity of the green channel from 0.0 to 1.0 inclusive
- `Blue f32`

  The intensity of the blue channel from 0.0 to 1.0 inclusive
- `Alpha f32`

  The opacity of the color from 0.0 for completely translucent to 1.0 for
  opaque

#### `Rectangle`

Represents a rectangle.

```foundation
struct Rectangle
```

Fields:

- `X i32`

  the x coordinate of the top left corner
- `Y i32`

  the y coordinate of the top left corner
- `Width i32`

  the width of the rectangle
- `Height i32`

  the height of the rectangle

#### `ScrollEvent`

Holds one reference to a native ScrollEvent.

```foundation
struct ScrollEvent
```

Implements: `IsScrollEvent`.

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

#### `ScrollEventGetDeltasResult`

Holds the values returned by sit_scroll_event_get_deltas.

```foundation
struct ScrollEventGetDeltasResult
```

Fields:

- `DeltaX f64`

  Holds the delta_x value.
- `DeltaY f64`

  Holds the delta_y value.

#### `Seat`

Holds one reference to a native Seat.

```foundation
struct Seat
```

Implements: `IsSeat`.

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

#### `SnapshotBase`

Holds one reference to a native SnapshotBase.

```foundation
struct SnapshotBase
```

Implements: `IsSnapshotBase`.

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

#### `SurfaceGetDevicePositionResult`

Holds the values returned by sit_surface_get_device_position.

```foundation
struct SurfaceGetDevicePositionResult
```

Fields:

- `X f64`

  Holds the x value.
- `Y f64`

  Holds the y value.
- `Mask u32`

  Holds the mask value.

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

#### `TextureDownloader`

Holds one reference to a native TextureDownloader.

```foundation
struct TextureDownloader
```

Implements: `IsTextureDownloader`.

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

#### `ToplevelLayout`

Holds one reference to a native ToplevelLayout.

```foundation
struct ToplevelLayout
```

Implements: `IsToplevelLayout`.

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

#### `TouchEvent`

Holds one reference to a native TouchEvent.

```foundation
struct TouchEvent
```

Implements: `IsTouchEvent`.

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

#### `TouchpadEvent`

Holds one reference to a native TouchpadEvent.

```foundation
struct TouchpadEvent
```

Implements: `IsTouchpadEvent`.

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

#### `TouchpadEventGetDeltasResult`

Holds the values returned by sit_touchpad_event_get_deltas.

```foundation
struct TouchpadEventGetDeltasResult
```

Fields:

- `Dx f64`

  Holds the dx value.
- `Dy f64`

  Holds the dy value.

### Enums

#### `AxisUse`

Defines how device axes are interpreted by SIT.

```foundation
enum AxisUse
```

Variants:

- `Ignore`

  The Ignore value.
- `X`

  The X value.
- `Y`

  The Y value.
- `DeltaX`

  The DeltaX value.
- `DeltaY`

  The DeltaY value.
- `Pressure`

  The Pressure value.
- `Xtilt`

  The Xtilt value.
- `Ytilt`

  The Ytilt value.
- `Wheel`

  The Wheel value.
- `Distance`

  The Distance value.
- `Rotation`

  The Rotation value.
- `Slider`

  The Slider value.
- `Last`

  The Last value.

#### `BackgroundEffect`

Values of BackgroundEffect.

```foundation
enum BackgroundEffect
```

Variants:

- `Disabled`

  The Disabled value.
- `Glass`

  The Glass value.
- `Blur`

  The Blur value.
- `Liquid`

  The Liquid value.

#### `CicpRange`

The values of this enumeration describe whether image data uses the full
range of 8-bit values.

```foundation
enum CicpRange
```

Variants:

- `Narrow`

  The Narrow value.
- `Full`

  The Full value.

#### `ColorChannel`

Enumerates the color channels of RGBA values as used in `SitColor` and
OpenGL/Vulkan shaders.

```foundation
enum ColorChannel
```

Variants:

- `Red`

  The Red value.
- `Green`

  The Green value.
- `Blue`

  The Blue value.
- `Alpha`

  The Alpha value.

#### `CrossingMode`

Specifies the crossing mode for enter and leave events.

```foundation
enum CrossingMode
```

Variants:

- `Normal`

  The Normal value.
- `Grab`

  The Grab value.
- `Ungrab`

  The Ungrab value.
- `SitGrab`

  The SitGrab value.
- `SitUngrab`

  The SitUngrab value.
- `StateChanged`

  The StateChanged value.
- `TouchBegin`

  The TouchBegin value.
- `TouchEnd`

  The TouchEnd value.
- `DeviceSwitch`

  The DeviceSwitch value.

#### `DevicePadFeature`

A pad feature.

```foundation
enum DevicePadFeature
```

Variants:

- `Button`

  The Button value.
- `Ring`

  The Ring value.
- `Strip`

  The Strip value.

#### `DeviceToolType`

Indicates the specific type of tool being used being a tablet.

```foundation
enum DeviceToolType
```

Variants:

- `Unknown`

  The Unknown value.
- `Pen`

  The Pen value.
- `Eraser`

  The Eraser value.
- `Brush`

  The Brush value.
- `Pencil`

  The Pencil value.
- `Airbrush`

  The Airbrush value.
- `Mouse`

  The Mouse value.
- `Lens`

  The Lens value.

#### `DmabufError`

Error enumeration for `SitDmabufTexture`.

```foundation
enum DmabufError
```

Variants:

- `NotAvailable`

  The NotAvailable value.
- `UnsupportedFormat`

  The UnsupportedFormat value.
- `CreationFailed`

  The CreationFailed value.

#### `DragCancelReason`

Used in `SitDragOperation` to the reason of a cancelled DND operation.

```foundation
enum DragCancelReason
```

Variants:

- `NoTarget`

  The NoTarget value.
- `UserCancelled`

  The UserCancelled value.
- `Error`

  The Error value.

#### `EventType`

Specifies the type of the event.

```foundation
enum EventType
```

Variants:

- `Delete`

  The Delete value.
- `MotionNotify`

  The MotionNotify value.
- `ButtonPress`

  The ButtonPress value.
- `ButtonRelease`

  The ButtonRelease value.
- `KeyPress`

  The KeyPress value.
- `KeyRelease`

  The KeyRelease value.
- `EnterNotify`

  The EnterNotify value.
- `LeaveNotify`

  The LeaveNotify value.
- `FocusChange`

  The FocusChange value.
- `ProximityIn`

  The ProximityIn value.
- `ProximityOut`

  The ProximityOut value.
- `DragEnter`

  The DragEnter value.
- `DragLeave`

  The DragLeave value.
- `DragMotion`

  The DragMotion value.
- `DropStart`

  The DropStart value.
- `Scroll`

  The Scroll value.
- `GrabBroken`

  The GrabBroken value.
- `TouchBegin`

  The TouchBegin value.
- `TouchUpdate`

  The TouchUpdate value.
- `TouchEnd`

  The TouchEnd value.
- `TouchCancel`

  The TouchCancel value.
- `TouchpadSwipe`

  The TouchpadSwipe value.
- `TouchpadPinch`

  The TouchpadPinch value.
- `PadButtonPress`

  The PadButtonPress value.
- `PadButtonRelease`

  The PadButtonRelease value.
- `PadRing`

  The PadRing value.
- `PadStrip`

  The PadStrip value.
- `PadGroupMode`

  The PadGroupMode value.
- `TouchpadHold`

  The TouchpadHold value.
- `PadDial`

  The PadDial value.
- `EventLast`

  The EventLast value.

#### `FullscreenMode`

Indicates which monitor a surface should span over when in fullscreen mode.

```foundation
enum FullscreenMode
```

Variants:

- `CurrentMonitor`

  The CurrentMonitor value.
- `AllMonitors`

  The AllMonitors value.

#### `GLError`

Error enumeration for `SitGLContext`.

```foundation
enum GLError
```

Variants:

- `NotAvailable`

  The NotAvailable value.
- `UnsupportedFormat`

  The UnsupportedFormat value.
- `UnsupportedProfile`

  The UnsupportedProfile value.
- `CompilationFailed`

  The CompilationFailed value.
- `LinkFailed`

  The LinkFailed value.

#### `Gravity`

Defines the reference point of a surface and is used in `SitPopupLayout`.

```foundation
enum Gravity
```

Variants:

- `NorthWest`

  The NorthWest value.
- `North`

  The North value.
- `NorthEast`

  The NorthEast value.
- `West`

  The West value.
- `Center`

  The Center value.
- `East`

  The East value.
- `SouthWest`

  The SouthWest value.
- `South`

  The South value.
- `SouthEast`

  The SouthEast value.
- `Static`

  The Static value.

#### `InputSource`

An enumeration describing the type of an input device in general terms.

```foundation
enum InputSource
```

Variants:

- `Mouse`

  The Mouse value.
- `Pen`

  The Pen value.
- `Keyboard`

  The Keyboard value.
- `Touchscreen`

  The Touchscreen value.
- `Touchpad`

  The Touchpad value.
- `Trackpoint`

  The Trackpoint value.
- `TabletPad`

  The TabletPad value.

#### `KeyMatch`

Describes how well an event matches a given keyval and modifiers.

```foundation
enum KeyMatch
```

Variants:

- `None`

  The None value.
- `Partial`

  The Partial value.
- `Exact`

  The Exact value.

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

#### `NotifyType`

Specifies the kind of crossing for enter and leave events.

```foundation
enum NotifyType
```

Variants:

- `Ancestor`

  The Ancestor value.
- `Virtual`

  The Virtual value.
- `Inferior`

  The Inferior value.
- `Nonlinear`

  The Nonlinear value.
- `NonlinearVirtual`

  The NonlinearVirtual value.
- `Unknown`

  The Unknown value.

#### `ScrollDirection`

Specifies the direction for scroll events.

```foundation
enum ScrollDirection
```

Variants:

- `Up`

  The Up value.
- `Down`

  The Down value.
- `Left`

  The Left value.
- `Right`

  The Right value.
- `Smooth`

  The Smooth value.

#### `ScrollRelativeDirection`

Used in scroll events, to announce the direction relative to physical motion.

```foundation
enum ScrollRelativeDirection
```

Variants:

- `Identical`

  The Identical value.
- `Inverted`

  The Inverted value.
- `Unknown`

  The Unknown value.

#### `ScrollUnit`

Specifies the unit of scroll deltas.

```foundation
enum ScrollUnit
```

Variants:

- `Wheel`

  The Wheel value.
- `Surface`

  The Surface value.

#### `SubpixelLayout`

This enumeration describes how the red, green and blue components of physical
pixels on an output device are laid out.

```foundation
enum SubpixelLayout
```

Variants:

- `Unknown`

  The Unknown value.
- `None`

  The None value.
- `HorizontalRgb`

  The HorizontalRgb value.
- `HorizontalBgr`

  The HorizontalBgr value.
- `VerticalRgb`

  The VerticalRgb value.
- `VerticalBgr`

  The VerticalBgr value.

#### `SurfaceEdge`

Determines a surface edge or corner.

```foundation
enum SurfaceEdge
```

Variants:

- `NorthWest`

  The NorthWest value.
- `North`

  The North value.
- `NorthEast`

  The NorthEast value.
- `West`

  The West value.
- `East`

  The East value.
- `SouthWest`

  The SouthWest value.
- `South`

  The South value.
- `SouthEast`

  The SouthEast value.

#### `TextureError`

Possible errors that can be returned by `SitTexture` constructors.

```foundation
enum TextureError
```

Variants:

- `TooLarge`

  The TooLarge value.
- `CorruptImage`

  The CorruptImage value.
- `UnsupportedContent`

  The UnsupportedContent value.
- `UnsupportedFormat`

  The UnsupportedFormat value.

#### `TitlebarGesture`

The kind of title bar gesture to emit with
[method@Sit.Toplevel.titlebar_gesture].

```foundation
enum TitlebarGesture
```

Variants:

- `DoubleClick`

  The DoubleClick value.
- `RightClick`

  The RightClick value.
- `MiddleClick`

  The MiddleClick value.

#### `TouchpadGesturePhase`

Specifies the current state of a touchpad gesture.

```foundation
enum TouchpadGesturePhase
```

Variants:

- `Begin`

  The Begin value.
- `Update`

  The Update value.
- `End`

  The End value.
- `Cancel`

  The Cancel value.

#### `VulkanError`

Error enumeration for `SitVulkanContext`.

```foundation
enum VulkanError
```

Variants:

- `Unsupported`

  The Unsupported value.
- `NotAvailable`

  The NotAvailable value.

### Contracts

#### `IsAppLaunchContext`

Handles launching an application in a graphical context.

```foundation
contract IsAppLaunchContext
```

Methods:

##### `GetDisplay`

Gets the `SitDisplay` that @context is for.

```foundation
fn GetDisplay(self) Display
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `SetDesktop`

Sets the workspace on which applications will be launched.

```foundation
fn SetDesktop(self, desktop i32) void
```

##### `SetIcon`

Sets the icon for applications that are launched with this context.

```foundation
fn SetIcon(self, icon IsIcon) void
```

##### `SetIconName`

Sets the icon for applications that are launched with this context.

```foundation
fn SetIconName(self, iconName String) void
```

##### `SetTimestamp`

Sets the timestamp of @context.

```foundation
fn SetTimestamp(self, timestamp u32) void
```

##### `UnsetIcon`

Sets the icon for applications that are launched with this context.

```foundation
fn UnsetIcon(self) void
```

#### `IsButtonEvent`

An event related to a button on a pointer device.

```foundation
contract IsButtonEvent
```

Extends: `IsEvent`.

Methods:

##### `GetButton`

Extract the button number from a button event.

```foundation
fn GetButton(self) u32
```

#### `IsCairoContext`

Represents the platform-specific draw context.

```foundation
contract IsCairoContext
```

Extends: `IsDrawContext`.

#### `IsCicpParams`

Contains the parameters that define a colorstate with cicp parameters.

```foundation
contract IsCicpParams
```

Extends: `IsObject`.

Methods:

##### `BuildColorState`

Creates a new `SitColorState` object for the cicp parameters in @self.

```foundation
fn BuildColorState(self) Result<ColorState, Error>
```

##### `GetColorPrimaries`

Returns the value of the color-primaries property of @self.

```foundation
fn GetColorPrimaries(self) u32
```

##### `GetMatrixCoefficients`

Gets the matrix-coefficients property of @self.

```foundation
fn GetMatrixCoefficients(self) u32
```

##### `GetRange`

Gets the range property of @self.

```foundation
fn GetRange(self) CicpRange
```

##### `GetTransferFunction`

Gets the transfer-function property of @self.

```foundation
fn GetTransferFunction(self) u32
```

##### `SetColorPrimaries`

Sets the color-primaries property of @self.

```foundation
fn SetColorPrimaries(self, colorPrimaries u32) void
```

##### `SetMatrixCoefficients`

@self a `SitCicpParams` Sets the matrix-coefficients property of @self.

```foundation
fn SetMatrixCoefficients(self, matrixCoefficients u32) void
```

##### `SetRange`

Sets the range property of @self

```foundation
fn SetRange(self, range CicpRange) void
```

##### `SetTransferFunction`

Sets the transfer-function property of @self.

```foundation
fn SetTransferFunction(self, transferFunction u32) void
```

#### `IsClipboard`

Represents data shared between applications or inside an application.

```foundation
contract IsClipboard
```

Extends: `IsObject`.

Methods:

##### `ConnectChanged`

Emitted when the clipboard changes ownership.

```foundation
fn ConnectChanged(self, $handler fn() void) u64
```

##### `GetContent`

Returns the `SitContentProvider` currently set on @clipboard.

```foundation
fn GetContent(self) Option<ContentProvider>
```

##### `GetDisplay`

Gets the `SitDisplay` that the clipboard was created for.

```foundation
fn GetDisplay(self) Display
```

##### `GetFormats`

Gets the formats that the clipboard can provide its current contents in.

```foundation
fn GetFormats(self) ContentFormats
```

##### `IsLocal`

Returns if the clipboard is local.

```foundation
fn IsLocal(self) bool
```

##### `ReadAsync`

Asynchronously requests an input stream to read the @clipboard's contents
from.

```foundation
fn ReadAsync(self, mimeTypes [String], ioPriority i32, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `ReadTextAsync`

Asynchronously request the @clipboard contents converted to a string.

```foundation
fn ReadTextAsync(self, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `ReadTextFinish`

Finishes an asynchronous clipboard read.

```foundation
fn ReadTextFinish(self, resultValue IsAsyncResult) Result<String, Error>
```

##### `ReadTextureAsync`

Asynchronously request the @clipboard contents converted to a
`SitTexture`.

```foundation
fn ReadTextureAsync(self, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `ReadTextureFinish`

Finishes an asynchronous clipboard read.

```foundation
fn ReadTextureFinish(self, resultValue IsAsyncResult) Result<Option<Texture>, Error>
```

##### `ReadValueAsync`

Asynchronously request the @clipboard contents converted to the given
@type.

```foundation
fn ReadValueAsync(self, typeValue usize, ioPriority i32, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `SetContent`

Sets a new content provider on @clipboard.

```foundation
fn SetContent(self, provider IsContentProvider) bool
```

##### `StoreAsync`

Asynchronously instructs the @clipboard to store its contents remotely.

```foundation
fn StoreAsync(self, ioPriority i32, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `StoreFinish`

Finishes an asynchronous clipboard store.

```foundation
fn StoreFinish(self, resultValue IsAsyncResult) Result<bool, Error>
```

##### `UnsetContent`

Sets a new content provider on @clipboard.

```foundation
fn UnsetContent(self) bool
```

#### `IsColorState`

Provides information to interpret colors and pixels in a variety of ways.

```foundation
contract IsColorState
```

Methods:

##### `CreateCicpParams`

Create a [class@Sit.CicpParams] representing the colorstate.

```foundation
fn CreateCicpParams(self) Option<CicpParams>
```

##### `Equal`

Compares two `SitColorStates` for equality.

```foundation
fn Equal(self, other IsColorState) bool
```

##### `Equivalent`

Compares two `SitColorStates` for equivalence.

```foundation
fn Equivalent(self, other IsColorState) bool
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsContentDeserializer`

Deserializes content received via inter-application data transfers.

```foundation
contract IsContentDeserializer
```

Extends: `IsObject`, `IsAsyncResult`.

Methods:

##### `GetCancellable`

Gets the cancellable for the current operation.

```foundation
fn GetCancellable(self) Option<Cancellable>
```

##### `GetGtype`

Gets the `GType` to create an instance of.

```foundation
fn GetGtype(self) usize
```

##### `GetMimeType`

Gets the mime type to deserialize from.

```foundation
fn GetMimeType(self) String
```

##### `GetPriority`

Gets the I/O priority for the current operation.

```foundation
fn GetPriority(self) i32
```

##### `ReturnSuccess`

Indicate that the deserialization has been successfully completed.

```foundation
fn ReturnSuccess(self) void
```

#### `IsContentFormats`

Used to advertise and negotiate the format of content.

```foundation
contract IsContentFormats
```

Methods:

##### `ContainGtype`

Checks if a given `GType` is part of the given @formats.

```foundation
fn ContainGtype(self, typeValue usize) bool
```

##### `ContainMimeType`

Checks if a given mime type is part of the given @formats.

```foundation
fn ContainMimeType(self, mimeType String) bool
```

##### `IsEmpty`

Returns whether the content formats contain any formats.

```foundation
fn IsEmpty(self) bool
```

##### `Match`

Checks if @first and @second have any matching formats.

```foundation
fn Match(self, second IsContentFormats) bool
```

##### `MatchGtype`

Finds the first `GType` from @first that is also contained in @second.

```foundation
fn MatchGtype(self, second IsContentFormats) usize
```

##### `MatchMimeType`

Finds the first mime type from @first that is also contained in @second.

```foundation
fn MatchMimeType(self, second IsContentFormats) String
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `ToString`

Prints the given @formats into a human-readable string.

```foundation
fn ToString(self) String
```

##### `Union`

Append all missing types from @second to @first, in the order they had in
@second.

```foundation
fn Union(self, second IsContentFormats) ContentFormats
```

##### `UnionDeserializeGtypes`

Add GTypes for mime types in @formats for which deserializers are
registered.

```foundation
fn UnionDeserializeGtypes(self) ContentFormats
```

##### `UnionDeserializeMimeTypes`

Add mime types for GTypes in @formats for which deserializers are
registered.

```foundation
fn UnionDeserializeMimeTypes(self) ContentFormats
```

##### `UnionSerializeGtypes`

Add GTypes for the mime types in @formats for which serializers are
registered.

```foundation
fn UnionSerializeGtypes(self) ContentFormats
```

##### `UnionSerializeMimeTypes`

Add mime types for GTypes in @formats for which serializers are
registered.

```foundation
fn UnionSerializeMimeTypes(self) ContentFormats
```

#### `IsContentFormatsBuilder`

Creates `SitContentFormats` objects.

```foundation
contract IsContentFormatsBuilder
```

Methods:

##### `AddFormats`

Appends all formats from @formats to @builder, skipping those that
already exist.

```foundation
fn AddFormats(self, formats IsContentFormats) void
```

##### `AddGtype`

Appends @type to @builder if it has not already been added.

```foundation
fn AddGtype(self, typeValue usize) void
```

##### `AddMimeType`

Appends @mime_type to @builder if it has not already been added.

```foundation
fn AddMimeType(self, mimeType String) void
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `ToFormats`

Creates a new `SitContentFormats` from the given @builder.

```foundation
fn ToFormats(self) ContentFormats
```

#### `IsContentProvider`

Provides content for the clipboard or for drag-and-drop operations in a
number of formats.

```foundation
contract IsContentProvider
```

Extends: `IsObject`.

Methods:

##### `ConnectContentChanged`

Emitted whenever the content provided by this provider has changed.

```foundation
fn ConnectContentChanged(self, $handler fn() void) u64
```

##### `ContentChanged`

Emits the ::content-changed signal.

```foundation
fn ContentChanged(self) void
```

##### `RefFormats`

Gets the formats that the provider can provide its current contents in.

```foundation
fn RefFormats(self) ContentFormats
```

##### `RefStorableFormats`

Gets the formats that the provider suggests other applications to store
the data in.

```foundation
fn RefStorableFormats(self) ContentFormats
```

##### `WriteMimeTypeFinish`

Finishes an asynchronous write operation.

```foundation
fn WriteMimeTypeFinish(self, resultValue IsAsyncResult) Result<bool, Error>
```

#### `IsContentSerializer`

Serializes content for inter-application data transfers.

```foundation
contract IsContentSerializer
```

Extends: `IsObject`, `IsAsyncResult`.

Methods:

##### `GetCancellable`

Gets the cancellable for the current operation.

```foundation
fn GetCancellable(self) Option<Cancellable>
```

##### `GetGtype`

Gets the `GType` to of the object to serialize.

```foundation
fn GetGtype(self) usize
```

##### `GetMimeType`

Gets the mime type to serialize to.

```foundation
fn GetMimeType(self) String
```

##### `GetPriority`

Gets the I/O priority for the current operation.

```foundation
fn GetPriority(self) i32
```

##### `ReturnSuccess`

Indicate that the serialization has been successfully completed.

```foundation
fn ReturnSuccess(self) void
```

#### `IsCrossingEvent`

An event caused by a pointing device moving between surfaces.

```foundation
contract IsCrossingEvent
```

Extends: `IsEvent`.

Methods:

##### `GetDetail`

Extracts the notify detail from a crossing event.

```foundation
fn GetDetail(self) NotifyType
```

##### `GetFocus`

Checks if the @event surface is the focus surface.

```foundation
fn GetFocus(self) bool
```

##### `GetMode`

Extracts the crossing mode from a crossing event.

```foundation
fn GetMode(self) CrossingMode
```

#### `IsCursor`

Used to create and destroy cursors.

```foundation
contract IsCursor
```

Extends: `IsObject`.

Methods:

##### `GetFallback`

Returns the fallback for this @cursor.

```foundation
fn GetFallback(self) Option<Cursor>
```

##### `GetHotspotX`

Returns the horizontal offset of the hotspot.

```foundation
fn GetHotspotX(self) i32
```

##### `GetHotspotY`

Returns the vertical offset of the hotspot.

```foundation
fn GetHotspotY(self) i32
```

##### `GetName`

Returns the name of the cursor.

```foundation
fn GetName(self) String
```

##### `GetTexture`

Returns the texture for the cursor.

```foundation
fn GetTexture(self) Option<Texture>
```

#### `IsDNDEvent`

An event related to drag and drop operations.

```foundation
contract IsDNDEvent
```

Extends: `IsEvent`.

Methods:

##### `GetDrop`

Gets the `SitDropOperation` object from a DND event.

```foundation
fn GetDrop(self) Option<DropOperation>
```

#### `IsDeleteEvent`

An event related to closing a top-level surface.

```foundation
contract IsDeleteEvent
```

Extends: `IsEvent`.

#### `IsDevice`

Represents an input device, such as a keyboard, mouse or touchpad.

```foundation
contract IsDevice
```

Extends: `IsObject`.

Methods:

##### `ConnectChanged`

Emitted either when the number of either axes or keys changes.

```foundation
fn ConnectChanged(self, $handler fn() void) u64
```

##### `ConnectToolChanged`

Emitted on pen/eraser devices whenever tools enter or leave proximity.

```foundation
fn ConnectToolChanged(self, $handler fn(DeviceTool) void) u64
```

##### `GetActiveLayoutIndex`

Retrieves the index of the active layout of the keyboard.

```foundation
fn GetActiveLayoutIndex(self) i32
```

##### `GetCapsLockState`

Retrieves whether the Caps Lock modifier of the keyboard is locked.

```foundation
fn GetCapsLockState(self) bool
```

##### `GetDeviceTool`

Retrieves the current tool for @device.

```foundation
fn GetDeviceTool(self) Option<DeviceTool>
```

##### `GetDisplay`

Returns the `SitDisplay` to which @device pertains.

```foundation
fn GetDisplay(self) Display
```

##### `GetHasCursor`

Determines whether the pointer follows device motion.

```foundation
fn GetHasCursor(self) bool
```

##### `GetLayoutNames`

Retrieves the names of the layouts of the keyboard.

```foundation
fn GetLayoutNames(self) own List<String>
```

##### `GetModifierState`

Retrieves the current modifier state of the keyboard.

```foundation
fn GetModifierState(self) u32
```

##### `GetName`

The name of the device, suitable for showing in a user interface.

```foundation
fn GetName(self) String
```

##### `GetNumLockState`

Retrieves whether the Num Lock modifier of the keyboard is locked.

```foundation
fn GetNumLockState(self) bool
```

##### `GetNumTouches`

Retrieves the number of touch points associated to @device.

```foundation
fn GetNumTouches(self) u32
```

##### `GetProductId`

Returns the product ID of this device.

```foundation
fn GetProductId(self) String
```

##### `GetScrollLockState`

Retrieves whether the Scroll Lock modifier of the keyboard is locked.

```foundation
fn GetScrollLockState(self) bool
```

##### `GetSeat`

Returns the `SitSeat` the device belongs to.

```foundation
fn GetSeat(self) Seat
```

##### `GetSource`

Determines the type of the device.

```foundation
fn GetSource(self) InputSource
```

##### `GetSurfaceAtPosition`

Obtains the surface underneath @device, returning the location of the
device in @win_x and @win_y.

```foundation
fn GetSurfaceAtPosition(self) DeviceGetSurfaceAtPositionResult
```

##### `GetTimestamp`

Returns the timestamp of the last activity for this device.

```foundation
fn GetTimestamp(self) u32
```

##### `GetVendorId`

Returns the vendor ID of this device.

```foundation
fn GetVendorId(self) String
```

##### `HasBidiLayouts`

Determines if layouts for both right-to-left and left-to-right languages
are in use on the keyboard.

```foundation
fn HasBidiLayouts(self) bool
```

#### `IsDevicePad`

An interface for tablet pad devices.

```foundation
contract IsDevicePad
```

Extends: `IsObject`, `IsDevice`.

Methods:

##### `GetFeatureGroup`

Returns the group the given @feature and @idx belong to.

```foundation
fn GetFeatureGroup(self, feature DevicePadFeature, featureIdx i32) i32
```

##### `GetGroupNModes`

Returns the number of modes that @group may have.

```foundation
fn GetGroupNModes(self, groupIdx i32) i32
```

##### `GetNFeatures`

Returns the number of features a tablet pad has.

```foundation
fn GetNFeatures(self, feature DevicePadFeature) i32
```

##### `GetNGroups`

Returns the number of groups this pad device has.

```foundation
fn GetNGroups(self) i32
```

#### `IsDeviceTool`

A physical tool associated to a `SitDevice`.

```foundation
contract IsDeviceTool
```

Extends: `IsObject`.

Methods:

##### `GetAxes`

Gets the axes of the tool.

```foundation
fn GetAxes(self) u32
```

##### `GetHardwareId`

Gets the hardware ID of this tool, or 0 if it's not known.

```foundation
fn GetHardwareId(self) u64
```

##### `GetSerial`

Gets the serial number of this tool.

```foundation
fn GetSerial(self) u64
```

##### `GetToolType`

Gets the `SitDeviceToolType` of the tool.

```foundation
fn GetToolType(self) DeviceToolType
```

#### `IsDisplay`

A representation of a workstation.

```foundation
contract IsDisplay
```

Extends: `IsObject`.

Methods:

##### `Beep`

Emits a short beep on @display

```foundation
fn Beep(self) void
```

##### `Close`

Closes the connection to the windowing system for the given display.

```foundation
fn Close(self) void
```

##### `ConnectClosed`

Emitted when the connection to the windowing system for @display is
closed.

```foundation
fn ConnectClosed(self, $handler fn(bool) void) u64
```

##### `ConnectOpened`

Emitted when the connection to the windowing system for @display is
opened.

```foundation
fn ConnectOpened(self, $handler fn() void) u64
```

##### `ConnectSeatAdded`

Emitted whenever a new seat is made known to the windowing system.

```foundation
fn ConnectSeatAdded(self, $handler fn(Seat) void) u64
```

##### `ConnectSeatRemoved`

Emitted whenever a seat is removed by the windowing system.

```foundation
fn ConnectSeatRemoved(self, $handler fn(Seat) void) u64
```

##### `ConnectSettingChanged`

Emitted whenever a setting changes its value.

```foundation
fn ConnectSettingChanged(self, $handler fn(String) void) u64
```

##### `CreateGlContext`

Creates a new `SitGLContext` for the `SitDisplay`.

```foundation
fn CreateGlContext(self) Result<GLContext, Error>
```

##### `DeviceIsGrabbed`

Returns true if there is an ongoing grab on @device for @display.

```foundation
fn DeviceIsGrabbed(self, device IsDevice) bool
```

##### `Flush`

Flushes any requests queued for the windowing system.

```foundation
fn Flush(self) void
```

##### `GetAppLaunchContext`

Returns a `SitAppLaunchContext` suitable for launching applications on
the given display.

```foundation
fn GetAppLaunchContext(self) AppLaunchContext
```

##### `GetClipboard`

Gets the clipboard used for copy/paste operations.

```foundation
fn GetClipboard(self) Clipboard
```

##### `GetDefaultSeat`

Returns the default `SitSeat` for this display.

```foundation
fn GetDefaultSeat(self) Option<Seat>
```

##### `GetDmabufFormats`

Returns the dma-buf formats that are supported on this display.

```foundation
fn GetDmabufFormats(self) DmabufFormats
```

##### `GetMonitorAtSurface`

Gets the monitor in which the largest area of @surface resides.

```foundation
fn GetMonitorAtSurface(self, surface IsSurface) Option<Monitor>
```

##### `GetName`

Gets the name of the display.

```foundation
fn GetName(self) String
```

##### `GetPrimaryClipboard`

Gets the clipboard used for the primary selection.

```foundation
fn GetPrimaryClipboard(self) Clipboard
```

##### `IsClosed`

Finds out if the display has been closed.

```foundation
fn IsClosed(self) bool
```

##### `IsComposited`

Returns whether surfaces can reasonably be expected to have their alpha
channel drawn correctly on the screen.

```foundation
fn IsComposited(self) bool
```

##### `IsRgba`

Returns whether surfaces on this @display are created with an alpha
channel.

```foundation
fn IsRgba(self) bool
```

##### `PrepareGl`

Checks that OpenGL is available for @self and ensures that it is properly
initialized.

```foundation
fn PrepareGl(self) Result<bool, Error>
```

##### `SupportsInputShapes`

Returns true if the display supports input shapes.

```foundation
fn SupportsInputShapes(self) bool
```

##### `SupportsShadowWidth`

Returns whether it's possible for a surface to draw outside of the window
area.

```foundation
fn SupportsShadowWidth(self) bool
```

##### `Sync`

Flushes any requests queued for the windowing system and waits until all
requests have been handled.

```foundation
fn Sync(self) void
```

##### `TranslateKey`

Translates the contents of a `SitEventKey` into a keyval, effective
group, and level.

```foundation
fn TranslateKey(self, keycode u32, state u32, group i32) Option<DisplayTranslateKeyResult>
```

#### `IsDisplayManager`

Offers notification when displays appear or disappear.

```foundation
contract IsDisplayManager
```

Extends: `IsObject`.

Methods:

##### `ConnectDisplayOpened`

Emitted when a display is opened.

```foundation
fn ConnectDisplayOpened(self, $handler fn(Display) void) u64
```

##### `GetDefaultDisplay`

Gets the default `SitDisplay`.

```foundation
fn GetDefaultDisplay(self) Option<Display>
```

##### `OpenDisplay`

Opens a display.

```foundation
fn OpenDisplay(self, name String) Option<Display>
```

##### `SetDefaultDisplay`

Sets @display as the default display.

```foundation
fn SetDefaultDisplay(self, displayValue IsDisplay) void
```

#### `IsDmabufFormats`

Provides information about supported DMA buffer formats.

```foundation
contract IsDmabufFormats
```

Methods:

##### `Contains`

Returns whether a given format is contained in @formats.

```foundation
fn Contains(self, fourcc u32, modifier u64) bool
```

##### `Equal`

Returns whether @formats1 and @formats2 contain the same dmabuf formats,
in the same order.

```foundation
fn Equal(self, formats2 IsDmabufFormats) bool
```

##### `GetFormat`

Gets the fourcc code and modifier for a format that is contained in
@formats.

```foundation
fn GetFormat(self, idx usize) DmabufFormatsGetFormatResult
```

##### `GetNFormats`

Returns the number of formats that the @formats object contains.

```foundation
fn GetNFormats(self) usize
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsDmabufTexture`

A `SitTexture` representing a DMA buffer.

```foundation
contract IsDmabufTexture
```

Extends: `IsTexture`, `IsIcon`, `IsPaintable`.

#### `IsDmabufTextureBuilder`

Constructs [class@Sit.Texture] objects from DMA buffers.

```foundation
contract IsDmabufTextureBuilder
```

Extends: `IsObject`.

Methods:

##### `GetColorState`

Gets the color state previously set via
sit_dmabuf_texture_builder_set_color_state().

```foundation
fn GetColorState(self) Option<ColorState>
```

##### `GetDisplay`

Returns the display that this texture builder is associated with.

```foundation
fn GetDisplay(self) Display
```

##### `GetFd`

Gets the file descriptor for a plane or -1 if none.

```foundation
fn GetFd(self, plane u32) i32
```

##### `GetFourcc`

Gets the format previously set via
sit_dmabuf_texture_builder_set_fourcc() or 0 if the format wasn't set.

```foundation
fn GetFourcc(self) u32
```

##### `GetHeight`

Gets the height previously set via
sit_dmabuf_texture_builder_set_height() or 0 if the height wasn't set.

```foundation
fn GetHeight(self) u32
```

##### `GetModifier`

Gets the modifier value.

```foundation
fn GetModifier(self) u64
```

##### `GetNPlanes`

Gets the number of planes.

```foundation
fn GetNPlanes(self) u32
```

##### `GetOffset`

Gets the offset value for a plane.

```foundation
fn GetOffset(self, plane u32) u32
```

##### `GetPremultiplied`

Whether the data is premultiplied.

```foundation
fn GetPremultiplied(self) bool
```

##### `GetStride`

Gets the stride value for a plane.

```foundation
fn GetStride(self, plane u32) u32
```

##### `GetUpdateRegion`

Gets the region previously set via
sit_dmabuf_texture_builder_set_update_region() or null if none was set.

```foundation
fn GetUpdateRegion(self) Option<Region>
```

##### `GetUpdateTexture`

Gets the texture previously set via
sit_dmabuf_texture_builder_set_update_texture() or null if none was set.

```foundation
fn GetUpdateTexture(self) Option<Texture>
```

##### `GetWidth`

Gets the width previously set via sit_dmabuf_texture_builder_set_width()
or 0 if the width wasn't set.

```foundation
fn GetWidth(self) u32
```

##### `SetColorState`

Sets the color state for the texture.

```foundation
fn SetColorState(self, colorState IsColorState) void
```

##### `SetDisplay`

Sets the display that this texture builder is associated with.

```foundation
fn SetDisplay(self, displayValue IsDisplay) void
```

##### `SetFd`

Sets the file descriptor for a plane or to -1 to unset it.

```foundation
fn SetFd(self, plane u32, fd i32) void
```

##### `SetFourcc`

Sets the format of the texture.

```foundation
fn SetFourcc(self, fourcc u32) void
```

##### `SetHeight`

Sets the height of the texture.

```foundation
fn SetHeight(self, height u32) void
```

##### `SetModifier`

Sets the modifier.

```foundation
fn SetModifier(self, modifier u64) void
```

##### `SetNPlanes`

Sets the number of planes of the texture.

```foundation
fn SetNPlanes(self, nPlanes u32) void
```

##### `SetOffset`

Sets the offset for a plane.

```foundation
fn SetOffset(self, plane u32, offset u32) void
```

##### `SetPremultiplied`

Sets whether the data is premultiplied.

```foundation
fn SetPremultiplied(self, premultiplied bool) void
```

##### `SetStride`

Sets the stride for a plane.

```foundation
fn SetStride(self, plane u32, stride u32) void
```

##### `SetUpdateRegion`

Sets the region to be updated by this texture.

```foundation
fn SetUpdateRegion(self, region IsRegion) void
```

##### `SetUpdateTexture`

Sets the texture to be updated by this texture.

```foundation
fn SetUpdateTexture(self, texture IsTexture) void
```

##### `SetWidth`

Sets the width of the texture.

```foundation
fn SetWidth(self, width u32) void
```

##### `UnsetColorState`

Sets the color state for the texture.

```foundation
fn UnsetColorState(self) void
```

##### `UnsetUpdateRegion`

Sets the region to be updated by this texture.

```foundation
fn UnsetUpdateRegion(self) void
```

##### `UnsetUpdateTexture`

Sets the texture to be updated by this texture.

```foundation
fn UnsetUpdateTexture(self) void
```

#### `IsDragOperation`

Represents the source of an ongoing DND operation.

```foundation
contract IsDragOperation
```

Extends: `IsObject`.

Methods:

##### `ConnectCancel`

Emitted when the drag operation is cancelled.

```foundation
fn ConnectCancel(self, $handler fn(DragCancelReason) void) u64
```

##### `ConnectDndFinished`

Emitted when the destination side has finished reading all data.

```foundation
fn ConnectDndFinished(self, $handler fn() void) u64
```

##### `ConnectDropPerformed`

Emitted when the drop operation is performed on an accepting client.

```foundation
fn ConnectDropPerformed(self, $handler fn() void) u64
```

##### `DropDone`

Informs SIT that the drop ended.

```foundation
fn DropDone(self, success bool) void
```

##### `GetActions`

Determines the bitmask of possible actions proposed by the source.

```foundation
fn GetActions(self) u32
```

##### `GetContent`

Returns the `SitContentProvider` associated to the `SitDragOperation`
object.

```foundation
fn GetContent(self) ContentProvider
```

##### `GetDevice`

Returns the `SitDevice` associated to the `SitDragOperation` object.

```foundation
fn GetDevice(self) Device
```

##### `GetDisplay`

Gets the `SitDisplay` that the drag object was created for.

```foundation
fn GetDisplay(self) Display
```

##### `GetDragSurface`

Returns the surface on which the drag icon should be rendered during the
drag operation.

```foundation
fn GetDragSurface(self) Option<Surface>
```

##### `GetFormats`

Retrieves the formats supported by this `SitDragOperation` object.

```foundation
fn GetFormats(self) ContentFormats
```

##### `GetSelectedAction`

Determines the action chosen by the drag destination.

```foundation
fn GetSelectedAction(self) u32
```

##### `GetSurface`

Returns the `SitSurface` where the drag originates.

```foundation
fn GetSurface(self) Surface
```

##### `SetHotspot`

Sets the position of the drag surface that will be kept under the cursor
hotspot.

```foundation
fn SetHotspot(self, hotX i32, hotY i32) void
```

#### `IsDragSurface`

A surface that is used during DND.

```foundation
contract IsDragSurface
```

Extends: `IsObject`, `IsSurface`.

Methods:

##### `Present`

Present @drag_surface.

```foundation
fn Present(self, width i32, height i32) bool
```

#### `IsDrawContext`

Base class for objects implementing different rendering methods.

```foundation
contract IsDrawContext
```

Extends: `IsObject`.

Methods:

##### `GetDisplay`

Retrieves the `SitDisplay` the @context is created for

```foundation
fn GetDisplay(self) Option<Display>
```

##### `GetSurface`

Retrieves the surface that @context is bound to.

```foundation
fn GetSurface(self) Option<Surface>
```

#### `IsDropOperation`

Represents the target of an ongoing DND operation.

```foundation
contract IsDropOperation
```

Extends: `IsObject`.

Methods:

##### `Finish`

Ends the drag operation after a drop.

```foundation
fn Finish(self, actionValue u32) void
```

##### `GetActions`

Returns the possible actions for this `SitDropOperation`.

```foundation
fn GetActions(self) u32
```

##### `GetDevice`

Returns the `SitDevice` performing the drop.

```foundation
fn GetDevice(self) Device
```

##### `GetDisplay`

Gets the `SitDisplay` that @self was created for.

```foundation
fn GetDisplay(self) Display
```

##### `GetDrag`

If this is an in-app drag-and-drop operation, returns the
`SitDragOperation` that corresponds to this drop.

```foundation
fn GetDrag(self) Option<DragOperation>
```

##### `GetFormats`

Returns the `SitContentFormats` that the drop offers the data to be read
in.

```foundation
fn GetFormats(self) ContentFormats
```

##### `GetSurface`

Returns the `SitSurface` performing the drop.

```foundation
fn GetSurface(self) Surface
```

##### `ReadAsync`

Asynchronously read the dropped data from a `SitDropOperation` in a
format that complies with one of the mime types.

```foundation
fn ReadAsync(self, mimeTypes [String], ioPriority i32, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `ReadValueAsync`

Asynchronously request the drag operation's contents converted to the
given @type.

```foundation
fn ReadValueAsync(self, typeValue usize, ioPriority i32, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `Status`

Selects all actions that are potentially supported by the destination.

```foundation
fn Status(self, actions u32, preferred u32) void
```

#### `IsEvent`

Represents windowing system events.

```foundation
contract IsEvent
```

Methods:

##### `GetAngle`

Returns the relative angle from @event1 to @event2.

```foundation
fn GetAngle(self, event2 IsEvent) Option<f64>
```

##### `GetAxis`

Extract the axis value for a particular axis use from an event structure.

```foundation
fn GetAxis(self, axisUse AxisUse) Option<f64>
```

##### `GetCenter`

Returns the point halfway between the events' positions.

```foundation
fn GetCenter(self, event2 IsEvent) Option<EventGetCenterResult>
```

##### `GetDevice`

Returns the device of an event.

```foundation
fn GetDevice(self) Option<Device>
```

##### `GetDeviceTool`

Returns a `SitDeviceTool` representing the tool that caused the event.

```foundation
fn GetDeviceTool(self) Option<DeviceTool>
```

##### `GetDisplay`

Retrieves the display associated to the @event.

```foundation
fn GetDisplay(self) Option<Display>
```

##### `GetDistance`

Returns the distance between the event locations.

```foundation
fn GetDistance(self, event2 IsEvent) Option<f64>
```

##### `GetEventType`

Retrieves the type of the event.

```foundation
fn GetEventType(self) EventType
```

##### `GetModifierState`

Returns the modifier state field of an event.

```foundation
fn GetModifierState(self) u32
```

##### `GetPointerEmulated`

Returns whether this event is an 'emulated' pointer event.

```foundation
fn GetPointerEmulated(self) bool
```

##### `GetPosition`

Extract the event surface relative x/y coordinates from an event.

```foundation
fn GetPosition(self) Option<EventGetPositionResult>
```

##### `GetSeat`

Returns the seat that originated the event.

```foundation
fn GetSeat(self) Option<Seat>
```

##### `GetSurface`

Extracts the surface associated with an event.

```foundation
fn GetSurface(self) Option<Surface>
```

##### `GetTime`

Returns the timestamp of @event.

```foundation
fn GetTime(self) u32
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `Ref`

Increase the ref count of @event.

```foundation
fn Ref(self) Event
```

##### `TriggersContextMenu`

Returns whether a `SitEvent` should trigger a context menu, according to
platform conventions.

```foundation
fn TriggersContextMenu(self) bool
```

##### `Unref`

Decrease the ref count of @event.

```foundation
fn Unref(self) void
```

#### `IsFocusEvent`

An event related to a keyboard focus change.

```foundation
contract IsFocusEvent
```

Extends: `IsEvent`.

Methods:

##### `GetIn`

Extracts whether this event is about focus entering or leaving the
surface.

```foundation
fn GetIn(self) bool
```

#### `IsFrameClock`

Tells the application when to update and repaint a surface.

```foundation
contract IsFrameClock
```

Extends: `IsObject`.

Methods:

##### `BeginUpdating`

Starts updates for an animation.

```foundation
fn BeginUpdating(self) void
```

##### `ConnectAfterPaint`

This signal ends processing of the frame.

```foundation
fn ConnectAfterPaint(self, $handler fn() void) u64
```

##### `ConnectBeforePaint`

Begins processing of the frame.

```foundation
fn ConnectBeforePaint(self, $handler fn() void) u64
```

##### `ConnectFlushEvents`

Used to flush pending motion events that are being batched up and
compressed together.

```foundation
fn ConnectFlushEvents(self, $handler fn() void) u64
```

##### `ConnectLayout`

Emitted as the second step of toolkit and application processing of the
frame.

```foundation
fn ConnectLayout(self, $handler fn() void) u64
```

##### `ConnectPaint`

Emitted as the third step of toolkit and application processing of the
frame.

```foundation
fn ConnectPaint(self, $handler fn() void) u64
```

##### `ConnectResumeEvents`

Emitted after processing of the frame is finished.

```foundation
fn ConnectResumeEvents(self, $handler fn() void) u64
```

##### `ConnectUpdate`

Emitted as the first step of toolkit and application processing of the
frame.

```foundation
fn ConnectUpdate(self, $handler fn() void) u64
```

##### `EndUpdating`

Stops updates for an animation.

```foundation
fn EndUpdating(self) void
```

##### `GetCurrentTimings`

Gets the frame timings for the current frame.

```foundation
fn GetCurrentTimings(self) Option<FrameTimings>
```

##### `GetFps`

Calculates the current frames-per-second, based on the frame timings of
@frame_clock.

```foundation
fn GetFps(self) f64
```

##### `GetFrameCounter`

`SitFrameClock` maintains a 64-bit counter that increments for each frame
drawn.

```foundation
fn GetFrameCounter(self) i64
```

##### `GetHistoryStart`

Returns the frame counter for the oldest frame available in history.

```foundation
fn GetHistoryStart(self) i64
```

##### `GetRefreshInfo`

Predicts a presentation time, based on history.

```foundation
fn GetRefreshInfo(self, baseTime i64) FrameClockGetRefreshInfoResult
```

##### `GetTimings`

Retrieves a `SitFrameTimings` object holding timing information for the
current frame or a recent frame.

```foundation
fn GetTimings(self, frameCounter i64) Option<FrameTimings>
```

##### `RequestPhase`

Asks the frame clock to run a particular phase.

```foundation
fn RequestPhase(self, phase u32) void
```

#### `IsFrameTimings`

Holds timing information for a single frame of the application’s displays.

```foundation
contract IsFrameTimings
```

Methods:

##### `GetComplete`

Returns whether @timings are complete.

```foundation
fn GetComplete(self) bool
```

##### `GetFrameCounter`

Gets the frame counter value of the `SitFrameClock` when this frame was
drawn.

```foundation
fn GetFrameCounter(self) i64
```

##### `GetFrameTime`

Returns the frame time for the frame.

```foundation
fn GetFrameTime(self) i64
```

##### `GetPredictedPresentationTime`

Gets the predicted time at which this frame will be displayed.

```foundation
fn GetPredictedPresentationTime(self) i64
```

##### `GetPresentationTime`

Reurns the presentation time.

```foundation
fn GetPresentationTime(self) i64
```

##### `GetRefreshInterval`

Gets the natural interval between presentation times for the display that
this frame was displayed on.

```foundation
fn GetRefreshInterval(self) i64
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsGLContext`

Represents a platform-specific OpenGL draw context.

```foundation
contract IsGLContext
```

Extends: `IsDrawContext`.

Methods:

##### `GLContextGetDisplay`

Retrieves the display the @context is created for

```foundation
fn GLContextGetDisplay(self) Option<Display>
```

##### `GLContextGetSurface`

Retrieves the surface used by the @context.

```foundation
fn GLContextGetSurface(self) Option<Surface>
```

##### `GetAllowedApis`

Gets the allowed APIs set via sit_gl_context_set_allowed_apis().

```foundation
fn GetAllowedApis(self) u32
```

##### `GetApi`

Gets the API currently in use.

```foundation
fn GetApi(self) u32
```

##### `GetDebugEnabled`

Retrieves whether the context is doing extra validations and runtime
checking.

```foundation
fn GetDebugEnabled(self) bool
```

##### `GetForwardCompatible`

Retrieves whether the context is forward-compatible.

```foundation
fn GetForwardCompatible(self) bool
```

##### `GetRequiredVersion`

Retrieves required OpenGL version set as a requirement for the @context
realization.

```foundation
fn GetRequiredVersion(self) GLContextGetRequiredVersionResult
```

##### `GetUseEs`

Checks whether the @context is using an OpenGL or OpenGL ES profile.

```foundation
fn GetUseEs(self) bool
```

##### `GetVersion`

Retrieves the OpenGL version of the @context.

```foundation
fn GetVersion(self) GLContextGetVersionResult
```

##### `IsLegacy`

Whether the `SitGLContext` is in legacy mode or not.

```foundation
fn IsLegacy(self) bool
```

##### `IsShared`

Checks if the two GL contexts can share resources.

```foundation
fn IsShared(self, other IsGLContext) bool
```

##### `MakeCurrent`

Makes the @context the current one.

```foundation
fn MakeCurrent(self) void
```

##### `Realize`

Realizes the given `SitGLContext`.

```foundation
fn Realize(self) Result<bool, Error>
```

##### `SetAllowedApis`

Sets the allowed APIs.

```foundation
fn SetAllowedApis(self, apis u32) void
```

##### `SetDebugEnabled`

Sets whether the `SitGLContext` should perform extra validations and
runtime checking.

```foundation
fn SetDebugEnabled(self, enabled bool) void
```

##### `SetForwardCompatible`

Sets whether the `SitGLContext` should be forward-compatible.

```foundation
fn SetForwardCompatible(self, compatible bool) void
```

##### `SetRequiredVersion`

Sets the major and minor version of OpenGL to request.

```foundation
fn SetRequiredVersion(self, major i32, minor i32) void
```

##### `SetUseEs`

Requests that SIT create an OpenGL ES context instead of an OpenGL one.

```foundation
fn SetUseEs(self, useEs i32) void
```

#### `IsGLTexture`

A `SitTexture` representing a GL texture object.

```foundation
contract IsGLTexture
```

Extends: `IsTexture`, `IsIcon`, `IsPaintable`.

Methods:

##### `Release`

Releases the GL resources held by a `SitGLTexture`.

```foundation
fn Release(self) void
```

#### `IsGLTextureBuilder`

Constructs [class@Sit.Texture] objects from GL textures.

```foundation
contract IsGLTextureBuilder
```

Extends: `IsObject`.

Methods:

##### `GetColorState`

Gets the color state previously set via
sit_gl_texture_builder_set_color_state().

```foundation
fn GetColorState(self) ColorState
```

##### `GetContext`

Gets the context previously set via sit_gl_texture_builder_set_context()
or null if none was set.

```foundation
fn GetContext(self) Option<GLContext>
```

##### `GetHasMipmap`

Gets whether the texture has a mipmap.

```foundation
fn GetHasMipmap(self) bool
```

##### `GetHeight`

Gets the height previously set via sit_gl_texture_builder_set_height() or
0 if the height wasn't set.

```foundation
fn GetHeight(self) i32
```

##### `GetId`

Gets the texture id previously set via sit_gl_texture_builder_set_id() or
0 if the id wasn't set.

```foundation
fn GetId(self) u32
```

##### `GetUpdateRegion`

Gets the region previously set via
sit_gl_texture_builder_set_update_region() or null if none was set.

```foundation
fn GetUpdateRegion(self) Option<Region>
```

##### `GetUpdateTexture`

Gets the texture previously set via
sit_gl_texture_builder_set_update_texture() or null if none was set.

```foundation
fn GetUpdateTexture(self) Option<Texture>
```

##### `GetWidth`

Gets the width previously set via sit_gl_texture_builder_set_width() or 0
if the width wasn't set.

```foundation
fn GetWidth(self) i32
```

##### `SetColorState`

Sets the color state for the texture.

```foundation
fn SetColorState(self, colorState IsColorState) void
```

##### `SetContext`

Sets the context to be used for the texture.

```foundation
fn SetContext(self, context IsGLContext) void
```

##### `SetHasMipmap`

Sets whether the texture has a mipmap.

```foundation
fn SetHasMipmap(self, hasMipmap bool) void
```

##### `SetHeight`

Sets the height of the texture.

```foundation
fn SetHeight(self, height i32) void
```

##### `SetId`

Sets the texture id of the texture.

```foundation
fn SetId(self, id u32) void
```

##### `SetUpdateRegion`

Sets the region to be updated by this texture.

```foundation
fn SetUpdateRegion(self, region IsRegion) void
```

##### `SetUpdateTexture`

Sets the texture to be updated by this texture.

```foundation
fn SetUpdateTexture(self, texture IsTexture) void
```

##### `SetWidth`

Sets the width of the texture.

```foundation
fn SetWidth(self, width i32) void
```

##### `UnsetContext`

Sets the context to be used for the texture.

```foundation
fn UnsetContext(self) void
```

##### `UnsetUpdateRegion`

Sets the region to be updated by this texture.

```foundation
fn UnsetUpdateRegion(self) void
```

##### `UnsetUpdateTexture`

Sets the texture to be updated by this texture.

```foundation
fn UnsetUpdateTexture(self) void
```

#### `IsGrabBrokenEvent`

An event related to a broken windowing system grab.

```foundation
contract IsGrabBrokenEvent
```

Extends: `IsEvent`.

Methods:

##### `GetGrabSurface`

Extracts the grab surface from a grab broken event.

```foundation
fn GetGrabSurface(self) Surface
```

##### `GetImplicit`

Checks whether the grab broken event is for an implicit grab.

```foundation
fn GetImplicit(self) bool
```

#### `IsKeyEvent`

An event related to a key-based device.

```foundation
contract IsKeyEvent
```

Extends: `IsEvent`.

Methods:

##### `GetConsumedModifiers`

Extracts the consumed modifiers from a key event.

```foundation
fn GetConsumedModifiers(self) u32
```

##### `GetKeycode`

Extracts the keycode from a key event.

```foundation
fn GetKeycode(self) u32
```

##### `GetKeyval`

Extracts the keyval from a key event.

```foundation
fn GetKeyval(self) u32
```

##### `GetLayout`

Extracts the layout from a key event.

```foundation
fn GetLayout(self) u32
```

##### `GetLevel`

Extracts the shift level from a key event.

```foundation
fn GetLevel(self) u32
```

##### `GetMatch`

Gets a keyval and modifier combination that will match the event.

```foundation
fn GetMatch(self) Option<KeyEventGetMatchResult>
```

##### `IsModifier`

Extracts whether the key event is for a modifier key.

```foundation
fn IsModifier(self) bool
```

##### `Matches`

Matches a key event against a keyval and modifiers.

```foundation
fn Matches(self, keyval u32, modifiers u32) KeyMatch
```

#### `IsMemoryTexture`

A `SitTexture` representing image data in memory.

```foundation
contract IsMemoryTexture
```

Extends: `IsTexture`, `IsIcon`, `IsPaintable`.

#### `IsMemoryTextureBuilder`

Constructs [class@Sit.Texture] objects from system memory provided via
[struct@GLib.Bytes].

```foundation
contract IsMemoryTextureBuilder
```

Extends: `IsObject`.

Methods:

##### `Build`

Builds a new `SitTexture` with the values set up in the builder.

```foundation
fn Build(self) Texture
```

##### `GetColorState`

Gets the colorstate previously set via
sit_memory_texture_builder_set_color_state().

```foundation
fn GetColorState(self) ColorState
```

##### `GetHeight`

Gets the height previously set via
sit_memory_texture_builder_set_height() or 0 if the height wasn't set.

```foundation
fn GetHeight(self) i32
```

##### `GetOffset`

Gets the offset previously set via
sit_memory_texture_builder_set_offset().

```foundation
fn GetOffset(self, plane u32) usize
```

##### `GetStride`

Gets the stride previously set via
sit_memory_texture_builder_set_stride().

```foundation
fn GetStride(self) usize
```

##### `GetStrideForPlane`

Gets the stride previously set via
sit_memory_texture_builder_set_stride_for_plane().

```foundation
fn GetStrideForPlane(self, plane u32) usize
```

##### `GetUpdateRegion`

Gets the region previously set via
sit_memory_texture_builder_set_update_region() or null if none was set.

```foundation
fn GetUpdateRegion(self) Option<Region>
```

##### `GetUpdateTexture`

Gets the texture previously set via
sit_memory_texture_builder_set_update_texture() or null if none was set.

```foundation
fn GetUpdateTexture(self) Option<Texture>
```

##### `GetWidth`

Gets the width previously set via sit_memory_texture_builder_set_width()
or 0 if the width wasn't set.

```foundation
fn GetWidth(self) i32
```

##### `SetColorState`

Sets the colorstate describing the data.

```foundation
fn SetColorState(self, colorState IsColorState) void
```

##### `SetHeight`

Sets the height of the texture.

```foundation
fn SetHeight(self, height i32) void
```

##### `SetOffset`

Sets the offset of the texture for @plane.

```foundation
fn SetOffset(self, plane u32, offset usize) void
```

##### `SetStride`

Sets the rowstride of the bytes used.

```foundation
fn SetStride(self, stride usize) void
```

##### `SetStrideForPlane`

Sets the stride of the texture for @plane.

```foundation
fn SetStrideForPlane(self, plane u32, stride usize) void
```

##### `SetUpdateRegion`

Sets the region to be updated by this texture.

```foundation
fn SetUpdateRegion(self, region IsRegion) void
```

##### `SetUpdateTexture`

Sets the texture to be updated by this texture.

```foundation
fn SetUpdateTexture(self, texture IsTexture) void
```

##### `SetWidth`

Sets the width of the texture.

```foundation
fn SetWidth(self, width i32) void
```

##### `UnsetUpdateRegion`

Sets the region to be updated by this texture.

```foundation
fn UnsetUpdateRegion(self) void
```

##### `UnsetUpdateTexture`

Sets the texture to be updated by this texture.

```foundation
fn UnsetUpdateTexture(self) void
```

#### `IsMonitor`

Represents the individual outputs that are associated with a `SitDisplay`.

```foundation
contract IsMonitor
```

Extends: `IsObject`.

Methods:

##### `ConnectInvalidate`

Emitted when the output represented by @monitor gets disconnected.

```foundation
fn ConnectInvalidate(self, $handler fn() void) u64
```

##### `GetConnector`

Gets the name of the monitor's connector, if available.

```foundation
fn GetConnector(self) String
```

##### `GetDescription`

Gets a string describing the monitor, if available.

```foundation
fn GetDescription(self) String
```

##### `GetDisplay`

Gets the display that this monitor belongs to.

```foundation
fn GetDisplay(self) Display
```

##### `GetGeometry`

Retrieves the size and position of the monitor within the display
coordinate space.

```foundation
fn GetGeometry(self) Rectangle
```

##### `GetHeightMm`

Gets the height in millimeters of the monitor.

```foundation
fn GetHeightMm(self) i32
```

##### `GetManufacturer`

Gets the name or PNP ID of the monitor's manufacturer.

```foundation
fn GetManufacturer(self) String
```

##### `GetModel`

Gets the string identifying the monitor model, if available.

```foundation
fn GetModel(self) String
```

##### `GetRefreshRate`

Gets the refresh rate of the monitor, if available.

```foundation
fn GetRefreshRate(self) i32
```

##### `GetScale`

Gets the internal scale factor that maps from monitor coordinates to
device pixels.

```foundation
fn GetScale(self) f64
```

##### `GetScaleFactor`

Gets the internal scale factor that maps from monitor coordinates to
device pixels.

```foundation
fn GetScaleFactor(self) i32
```

##### `GetSubpixelLayout`

Gets information about the layout of red, green and blue primaries for
pixels.

```foundation
fn GetSubpixelLayout(self) SubpixelLayout
```

##### `GetWidthMm`

Gets the width in millimeters of the monitor.

```foundation
fn GetWidthMm(self) i32
```

##### `IsValid`

Returns true if the @monitor object corresponds to a physical monitor.

```foundation
fn IsValid(self) bool
```

#### `IsMotionEvent`

An event related to a pointer or touch device motion.

```foundation
contract IsMotionEvent
```

Extends: `IsEvent`.

#### `IsPadEvent`

An event related to a pad-based device.

```foundation
contract IsPadEvent
```

Extends: `IsEvent`.

Methods:

##### `GetAxisValue`

Extracts the information from a pad strip or ring event.

```foundation
fn GetAxisValue(self) PadEventGetAxisValueResult
```

##### `GetButton`

Extracts information about the pressed button from a pad event.

```foundation
fn GetButton(self) u32
```

##### `GetGroupMode`

Extracts group and mode information from a pad event.

```foundation
fn GetGroupMode(self) PadEventGetGroupModeResult
```

#### `IsPaintable`

An interface for content that can be painted.

```foundation
contract IsPaintable
```

Extends: `IsObject`.

Methods:

##### `ComputeConcreteSize`

Compute a concrete size for the `SitPaintable`.

```foundation
fn ComputeConcreteSize(self, specifiedWidth f64, specifiedHeight f64, defaultWidth f64, defaultHeight f64) PaintableComputeConcreteSizeResult
```

##### `ConnectInvalidateContents`

Emitted when the contents of the @paintable change.

```foundation
fn ConnectInvalidateContents(self, $handler fn() void) u64
```

##### `ConnectInvalidateSize`

Emitted when the intrinsic size of the @paintable changes.

```foundation
fn ConnectInvalidateSize(self, $handler fn() void) u64
```

##### `GetCurrentImage`

Gets an immutable paintable for the current contents displayed by
@paintable.

```foundation
fn GetCurrentImage(self) Paintable
```

##### `GetFlags`

Get flags for the paintable.

```foundation
fn GetFlags(self) u32
```

##### `GetIntrinsicAspectRatio`

Gets the preferred aspect ratio the @paintable would like to be displayed
at.

```foundation
fn GetIntrinsicAspectRatio(self) f64
```

##### `GetIntrinsicHeight`

Gets the preferred height the @paintable would like to be displayed at.

```foundation
fn GetIntrinsicHeight(self) i32
```

##### `GetIntrinsicWidth`

Gets the preferred width the @paintable would like to be displayed at.

```foundation
fn GetIntrinsicWidth(self) i32
```

##### `InvalidateContents`

Called by implementations of `SitPaintable` to invalidate their contents.

```foundation
fn InvalidateContents(self) void
```

##### `InvalidateSize`

Called by implementations of `SitPaintable` to invalidate their size.

```foundation
fn InvalidateSize(self) void
```

##### `Snapshot`

Snapshots the given paintable with the given @width and @height.

```foundation
fn Snapshot(self, snapshot IsSnapshotBase, width f64, height f64) void
```

#### `IsPopup`

A surface that is attached to another surface.

```foundation
contract IsPopup
```

Extends: `IsObject`, `IsSurface`.

Methods:

##### `GetAutohide`

Returns whether this popup is set to hide on outside clicks.

```foundation
fn GetAutohide(self) bool
```

##### `GetParent`

Returns the parent surface of a popup.

```foundation
fn GetParent(self) Option<Surface>
```

##### `GetPositionX`

Obtains the position of the popup relative to its parent.

```foundation
fn GetPositionX(self) i32
```

##### `GetPositionY`

Obtains the position of the popup relative to its parent.

```foundation
fn GetPositionY(self) i32
```

##### `GetRectAnchor`

Gets the current popup rectangle anchor.

```foundation
fn GetRectAnchor(self) Gravity
```

##### `GetSurfaceAnchor`

Gets the current popup surface anchor.

```foundation
fn GetSurfaceAnchor(self) Gravity
```

##### `Present`

Present @popup after having processed the `SitPopupLayout` rules.

```foundation
fn Present(self, width i32, height i32, layout IsPopupLayout) bool
```

#### `IsPopupLayout`

Contains information that is necessary position a [iface@Sit.Popup] relative
to its parent.

```foundation
contract IsPopupLayout
```

Methods:

##### `Equal`

Check whether @layout and @other has identical layout properties.

```foundation
fn Equal(self, other IsPopupLayout) bool
```

##### `GetAnchorHints`

Get the anchor hints.

```foundation
fn GetAnchorHints(self) u32
```

##### `GetAnchorRect`

Get the anchor rectangle.

```foundation
fn GetAnchorRect(self) Rectangle
```

##### `GetOffset`

Retrieves the offset for the anchor rectangle.

```foundation
fn GetOffset(self) PopupLayoutGetOffsetResult
```

##### `GetRectAnchor`

Returns the anchor position on the anchor rectangle.

```foundation
fn GetRectAnchor(self) Gravity
```

##### `GetShadowWidth`

Obtains the shadow widths of this layout.

```foundation
fn GetShadowWidth(self) PopupLayoutGetShadowWidthResult
```

##### `GetSurfaceAnchor`

Returns the anchor position on the popup surface.

```foundation
fn GetSurfaceAnchor(self) Gravity
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `SetAnchorHints`

Set new anchor hints.

```foundation
fn SetAnchorHints(self, anchorHints u32) void
```

##### `SetAnchorRect`

Set the anchor rectangle.

```foundation
fn SetAnchorRect(self, anchorRect Rectangle) void
```

##### `SetOffset`

Offset the position of the anchor rectangle with the given delta.

```foundation
fn SetOffset(self, dx i32, dy i32) void
```

##### `SetRectAnchor`

Set the anchor on the anchor rectangle.

```foundation
fn SetRectAnchor(self, anchor Gravity) void
```

##### `SetShadowWidth`

Sets the shadow width of the popup.

```foundation
fn SetShadowWidth(self, left i32, right i32, top i32, bottom i32) void
```

##### `SetSurfaceAnchor`

Set the anchor on the popup surface.

```foundation
fn SetSurfaceAnchor(self, anchor Gravity) void
```

#### `IsProximityEvent`

An event related to the proximity of a tool to a device.

```foundation
contract IsProximityEvent
```

Extends: `IsEvent`.

#### `IsScrollEvent`

An event related to a scrolling motion.

```foundation
contract IsScrollEvent
```

Extends: `IsEvent`.

Methods:

##### `GetDeltas`

Extracts the scroll deltas of a scroll event.

```foundation
fn GetDeltas(self) ScrollEventGetDeltasResult
```

##### `GetDirection`

Extracts the direction of a scroll event.

```foundation
fn GetDirection(self) ScrollDirection
```

##### `GetRelativeDirection`

Extracts the scroll direction relative to the physical motion.

```foundation
fn GetRelativeDirection(self) ScrollRelativeDirection
```

##### `GetUnit`

Extracts the scroll delta unit of a scroll event.

```foundation
fn GetUnit(self) ScrollUnit
```

##### `IsStop`

Check whether a scroll event is a stop scroll event.

```foundation
fn IsStop(self) bool
```

#### `IsSeat`

Represents a collection of input devices that belong to a user.

```foundation
contract IsSeat
```

Extends: `IsObject`.

Methods:

##### `ConnectDeviceAdded`

Emitted when a new input device is related to this seat.

```foundation
fn ConnectDeviceAdded(self, $handler fn(Device) void) u64
```

##### `ConnectDeviceRemoved`

Emitted when an input device is removed (e.g.

```foundation
fn ConnectDeviceRemoved(self, $handler fn(Device) void) u64
```

##### `ConnectToolAdded`

Emitted whenever a new tool is made known to the seat.

```foundation
fn ConnectToolAdded(self, $handler fn(DeviceTool) void) u64
```

##### `ConnectToolRemoved`

Emitted whenever a tool is no longer known to this @seat.

```foundation
fn ConnectToolRemoved(self, $handler fn(DeviceTool) void) u64
```

##### `GetCapabilities`

Returns the capabilities this `SitSeat` currently has.

```foundation
fn GetCapabilities(self) u32
```

##### `GetDisplay`

Returns the `SitDisplay` this seat belongs to.

```foundation
fn GetDisplay(self) Display
```

##### `GetKeyboard`

Returns the device that routes keyboard events.

```foundation
fn GetKeyboard(self) Option<Device>
```

##### `GetPointer`

Returns the device that routes pointer events.

```foundation
fn GetPointer(self) Option<Device>
```

#### `IsSnapshotBase`

Base type for snapshot operations.

```foundation
contract IsSnapshotBase
```

Extends: `IsObject`.

#### `IsSurface`

Represents a rectangular region on the screen.

```foundation
contract IsSurface
```

Extends: `IsObject`.

Methods:

##### `Beep`

Emits a short beep associated to @surface.

```foundation
fn Beep(self) void
```

##### `ConnectEnterMonitor`

Emitted when @surface starts being present on the monitor.

```foundation
fn ConnectEnterMonitor(self, $handler fn(Monitor) void) u64
```

##### `ConnectEvent`

Emitted when SIT receives an input event for @surface.

```foundation
fn ConnectEvent(self, $handler fn(Event) bool) u64
```

##### `ConnectLayout`

Emitted when the size of @surface is changed, or when relayout should be
performed.

```foundation
fn ConnectLayout(self, $handler fn(i32, i32) void) u64
```

##### `ConnectLeaveMonitor`

Emitted when @surface stops being present on the monitor.

```foundation
fn ConnectLeaveMonitor(self, $handler fn(Monitor) void) u64
```

##### `ConnectRender`

Emitted when part of the surface needs to be redrawn.

```foundation
fn ConnectRender(self, $handler fn(Region) bool) u64
```

##### `CreateGlContext`

Creates a new `SitGLContext` for the `SitSurface`.

```foundation
fn CreateGlContext(self) Result<GLContext, Error>
```

##### `Destroy`

Destroys the window system resources associated with @surface and
decrements @surface's reference count.

```foundation
fn Destroy(self) void
```

##### `GetCursor`

Retrieves a `SitCursor` pointer for the cursor currently set on the
`SitSurface`.

```foundation
fn GetCursor(self) Option<Cursor>
```

##### `GetDeviceCursor`

Retrieves a `SitCursor` pointer for the @device currently set on the
specified `SitSurface`.

```foundation
fn GetDeviceCursor(self, device IsDevice) Option<Cursor>
```

##### `GetDevicePosition`

Obtains the current device position and modifier state.

```foundation
fn GetDevicePosition(self, device IsDevice) Option<SurfaceGetDevicePositionResult>
```

##### `GetDisplay`

Gets the `SitDisplay` associated with a `SitSurface`.

```foundation
fn GetDisplay(self) Display
```

##### `GetFrameClock`

Gets the frame clock for the surface.

```foundation
fn GetFrameClock(self) FrameClock
```

##### `GetHeight`

Returns the height of the given @surface.

```foundation
fn GetHeight(self) i32
```

##### `GetMapped`

Checks whether the surface has been mapped.

```foundation
fn GetMapped(self) bool
```

##### `GetScale`

Returns the internal scale that maps from surface coordinates to the
actual device pixels.

```foundation
fn GetScale(self) f64
```

##### `GetScaleFactor`

Returns the internal scale factor that maps from surface coordinates to
the actual device pixels.

```foundation
fn GetScaleFactor(self) i32
```

##### `GetWidth`

Returns the width of the given @surface.

```foundation
fn GetWidth(self) i32
```

##### `Hide`

Hide the surface.

```foundation
fn Hide(self) void
```

##### `IsDestroyed`

Check to see if a surface is destroyed.

```foundation
fn IsDestroyed(self) bool
```

##### `QueueRender`

Forces a [signal@Sit.Surface::render] signal emission for @surface to be
scheduled.

```foundation
fn QueueRender(self) void
```

##### `RequestLayout`

Request a layout phase from the surface's frame clock.

```foundation
fn RequestLayout(self) void
```

##### `SetCursor`

Sets the default mouse pointer for a `SitSurface`.

```foundation
fn SetCursor(self, cursor IsCursor) void
```

##### `SetDeviceCursor`

Sets a specific `SitCursor` for a given device when it gets inside
@surface.

```foundation
fn SetDeviceCursor(self, device IsDevice, cursor IsCursor) void
```

##### `SetInputRegion`

Apply the region to the surface for the purpose of event handling.

```foundation
fn SetInputRegion(self, region IsRegion) void
```

##### `UnsetCursor`

Sets the default mouse pointer for a `SitSurface`.

```foundation
fn UnsetCursor(self) void
```

##### `UnsetInputRegion`

Apply the region to the surface for the purpose of event handling.

```foundation
fn UnsetInputRegion(self) void
```

#### `IsTexture`

Refers to pixel data in various forms.

```foundation
contract IsTexture
```

Extends: `IsObject`, `IsIcon`, `IsPaintable`.

Methods:

##### `GetColorState`

Returns the color state associated with the texture.

```foundation
fn GetColorState(self) ColorState
```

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

##### `SaveToTiff`

Store the given @texture to the @filename as a TIFF file.

```foundation
fn SaveToTiff(self, filename String) bool
```

#### `IsTextureDownloader`

Used to download the contents of a [class@Sit.Texture].

```foundation
contract IsTextureDownloader
```

Methods:

##### `GetColorState`

Gets the color state that the data will be downloaded in.

```foundation
fn GetColorState(self) ColorState
```

##### `GetTexture`

Gets the texture that the downloader will download.

```foundation
fn GetTexture(self) Texture
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `SetColorState`

Sets the color state the downloader will convert the data to.

```foundation
fn SetColorState(self, colorState IsColorState) void
```

##### `SetTexture`

Changes the texture the downloader will download.

```foundation
fn SetTexture(self, texture IsTexture) void
```

#### `IsToplevel`

A freestanding toplevel surface.

```foundation
contract IsToplevel
```

Extends: `IsObject`, `IsSurface`.

Methods:

##### `BeginMove`

Begins an interactive move operation.

```foundation
fn BeginMove(self, device IsDevice, button i32, x f64, y f64, timestamp u32) void
```

##### `BeginResize`

Begins an interactive resize operation.

```foundation
fn BeginResize(self, edge SurfaceEdge, device IsDevice, button i32, x f64, y f64, timestamp u32) void
```

##### `Focus`

Sets keyboard focus to @surface.

```foundation
fn Focus(self, timestamp u32) void
```

##### `GetCapabilities`

The capabilities that are available for this toplevel.

```foundation
fn GetCapabilities(self) u32
```

##### `GetGravity`

Returns the gravity that is used when changing the toplevel size
programmatically.

```foundation
fn GetGravity(self) Gravity
```

##### `GetState`

Gets the bitwise or of the currently active surface state flags, from the
`SitToplevelState` enumeration.

```foundation
fn GetState(self) u32
```

##### `InhibitSystemShortcuts`

Requests that the @toplevel inhibit the system shortcuts.

```foundation
fn InhibitSystemShortcuts(self, event IsEvent) void
```

##### `Lower`

Asks to lower the @toplevel below other windows.

```foundation
fn Lower(self) bool
```

##### `Minimize`

Asks to minimize the @toplevel.

```foundation
fn Minimize(self) bool
```

##### `Present`

Present @toplevel after having processed the `SitToplevelLayout` rules.

```foundation
fn Present(self, layout IsToplevelLayout) void
```

##### `RestoreSystemShortcuts`

Restore default system keyboard shortcuts which were previously
inhibited.

```foundation
fn RestoreSystemShortcuts(self) void
```

##### `SetDecorated`

Sets the toplevel to be decorated.

```foundation
fn SetDecorated(self, decorated bool) void
```

##### `SetDeletable`

Sets the toplevel to be deletable.

```foundation
fn SetDeletable(self, deletable bool) void
```

##### `SetGravity`

Sets the gravity that is used when changing the toplevel size
programmatically.

```foundation
fn SetGravity(self, gravity Gravity) void
```

##### `SetModal`

Sets the toplevel to be modal.

```foundation
fn SetModal(self, modal bool) void
```

##### `SetStartupId`

Sets the startup notification ID.

```foundation
fn SetStartupId(self, startupId String) void
```

##### `SetTitle`

Sets the title of a toplevel surface.

```foundation
fn SetTitle(self, title String) void
```

##### `SetTransientFor`

Sets a transient-for parent.

```foundation
fn SetTransientFor(self, parent IsSurface) void
```

##### `ShowWindowMenu`

Asks the windowing system to show the window menu.

```foundation
fn ShowWindowMenu(self, event IsEvent) bool
```

##### `SupportsEdgeConstraints`

Returns whether the desktop environment supports tiled window states.

```foundation
fn SupportsEdgeConstraints(self) bool
```

##### `TitlebarGesture`

Performs a title bar gesture.

```foundation
fn TitlebarGesture(self, gesture TitlebarGesture) bool
```

#### `IsToplevelLayout`

Contains information that is necessary to present a sovereign window on
screen.

```foundation
contract IsToplevelLayout
```

Methods:

##### `Equal`

Check whether @layout and @other has identical layout properties.

```foundation
fn Equal(self, other IsToplevelLayout) bool
```

##### `GetFullscreen`

If the layout specifies whether to the toplevel should go fullscreen, the
value pointed to by @fullscreen is set to true if it should go
fullscreen, or false, if it should go unfullscreen.

```foundation
fn GetFullscreen(self) Option<bool>
```

##### `GetFullscreenMonitor`

Returns the monitor that the layout is fullscreening the surface on.

```foundation
fn GetFullscreenMonitor(self) Option<Monitor>
```

##### `GetMaximized`

If the layout specifies whether to the toplevel should go maximized, the
value pointed to by @maximized is set to true if it should go maximized,
or false, if it should go unmaximized.

```foundation
fn GetMaximized(self) Option<bool>
```

##### `GetResizable`

Returns whether the layout should allow the user to resize the surface.

```foundation
fn GetResizable(self) bool
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `SetFullscreen`

Sets whether the layout should cause the surface to be fullscreen when
presented.

```foundation
fn SetFullscreen(self, fullscreen bool, monitor IsMonitor) void
```

##### `SetMaximized`

Sets whether the layout should cause the surface to be maximized when
presented.

```foundation
fn SetMaximized(self, maximized bool) void
```

##### `SetResizable`

Sets whether the layout should allow the user to resize the surface after
it has been presented.

```foundation
fn SetResizable(self, resizable bool) void
```

##### `UnsetFullscreen`

Sets whether the layout should cause the surface to be fullscreen when
presented.

```foundation
fn UnsetFullscreen(self, fullscreen bool) void
```

#### `IsTouchEvent`

An event related to a touch-based device.

```foundation
contract IsTouchEvent
```

Extends: `IsEvent`.

Methods:

##### `GetEmulatingPointer`

Extracts whether a touch event is emulating a pointer event.

```foundation
fn GetEmulatingPointer(self) bool
```

#### `IsTouchpadEvent`

An event related to a gesture on a touchpad device.

```foundation
contract IsTouchpadEvent
```

Extends: `IsEvent`.

Methods:

##### `GetDeltas`

Extracts delta information from a touchpad event.

```foundation
fn GetDeltas(self) TouchpadEventGetDeltasResult
```

##### `GetGesturePhase`

Extracts the touchpad gesture phase from a touchpad event.

```foundation
fn GetGesturePhase(self) TouchpadGesturePhase
```

##### `GetNFingers`

Extracts the number of fingers from a touchpad event.

```foundation
fn GetNFingers(self) u32
```

##### `GetPinchAngleDelta`

Extracts the angle delta from a touchpad pinch event.

```foundation
fn GetPinchAngleDelta(self) f64
```

##### `GetPinchScale`

Extracts the scale from a touchpad pinch event.

```foundation
fn GetPinchScale(self) f64
```

### Functions

#### `AnchorHintsFlip`

The Flip flag of AnchorHints.

```foundation
fn AnchorHintsFlip() u32
```

#### `AnchorHintsFlipX`

The FlipX flag of AnchorHints.

```foundation
fn AnchorHintsFlipX() u32
```

#### `AnchorHintsFlipY`

The FlipY flag of AnchorHints.

```foundation
fn AnchorHintsFlipY() u32
```

#### `AnchorHintsResize`

The Resize flag of AnchorHints.

```foundation
fn AnchorHintsResize() u32
```

#### `AnchorHintsResizeX`

The ResizeX flag of AnchorHints.

```foundation
fn AnchorHintsResizeX() u32
```

#### `AnchorHintsResizeY`

The ResizeY flag of AnchorHints.

```foundation
fn AnchorHintsResizeY() u32
```

#### `AnchorHintsSlide`

The Slide flag of AnchorHints.

```foundation
fn AnchorHintsSlide() u32
```

#### `AnchorHintsSlideX`

The SlideX flag of AnchorHints.

```foundation
fn AnchorHintsSlideX() u32
```

#### `AnchorHintsSlideY`

The SlideY flag of AnchorHints.

```foundation
fn AnchorHintsSlideY() u32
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

#### `AxisFlagsDeltaX`

The DeltaX flag of AxisFlags.

```foundation
fn AxisFlagsDeltaX() u32
```

#### `AxisFlagsDeltaY`

The DeltaY flag of AxisFlags.

```foundation
fn AxisFlagsDeltaY() u32
```

#### `AxisFlagsDistance`

The Distance flag of AxisFlags.

```foundation
fn AxisFlagsDistance() u32
```

#### `AxisFlagsPressure`

The Pressure flag of AxisFlags.

```foundation
fn AxisFlagsPressure() u32
```

#### `AxisFlagsRotation`

The Rotation flag of AxisFlags.

```foundation
fn AxisFlagsRotation() u32
```

#### `AxisFlagsSlider`

The Slider flag of AxisFlags.

```foundation
fn AxisFlagsSlider() u32
```

#### `AxisFlagsWheel`

The Wheel flag of AxisFlags.

```foundation
fn AxisFlagsWheel() u32
```

#### `AxisFlagsX`

The X flag of AxisFlags.

```foundation
fn AxisFlagsX() u32
```

#### `AxisFlagsXtilt`

The Xtilt flag of AxisFlags.

```foundation
fn AxisFlagsXtilt() u32
```

#### `AxisFlagsY`

The Y flag of AxisFlags.

```foundation
fn AxisFlagsY() u32
```

#### `AxisFlagsYtilt`

The Ytilt flag of AxisFlags.

```foundation
fn AxisFlagsYtilt() u32
```

#### `AxisUseFrom`

Returns the AxisUse for a native value.

```foundation
fn AxisUseFrom(value i32) AxisUse
```

#### `AxisUseValue`

Returns the native value of a AxisUse.

```foundation
fn AxisUseValue(value AxisUse) i32
```

#### `BackgroundEffectFrom`

Returns the BackgroundEffect for a native value.

```foundation
fn BackgroundEffectFrom(value i32) BackgroundEffect
```

#### `BackgroundEffectValue`

Returns the native value of a BackgroundEffect.

```foundation
fn BackgroundEffectValue(value BackgroundEffect) i32
```

#### `BuildDmabufTexture`

Imports a dma-buf. On success the caller keeps the descriptors open
until release runs on the default main context. On error it owns them
immediately and release does not run.

```foundation
fn BuildDmabufTexture(builder DmabufTextureBuilder, $release fn() void) Result<Texture, String>
```

#### `ButtonEventFrom`

Wraps a native ButtonEvent, taking its reference when full.

SAFETY: the pointer must be a live ButtonEvent instance.

```foundation
fn ButtonEventFrom(pointer *void, full bool) ButtonEvent
```

#### `ButtonEventFromNullable`

Wraps a borrowed native ButtonEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ButtonEvent.

```foundation
fn ButtonEventFromNullable(pointer *void) ButtonEvent
```

#### `ButtonEventFromOptional`

Wraps a native ButtonEvent that may be null.

SAFETY: the pointer must be null or a live ButtonEvent.

```foundation
fn ButtonEventFromOptional(pointer *void, full bool) Option<ButtonEvent>
```

#### `ButtonEventType`

Returns the registered type of ButtonEvent.

```foundation
fn ButtonEventType() usize
```

#### `CairoContextFrom`

Wraps a native CairoContext, taking its reference when full.

SAFETY: the pointer must be a live CairoContext instance.

```foundation
fn CairoContextFrom(pointer *void, full bool) CairoContext
```

#### `CairoContextFromNullable`

Wraps a borrowed native CairoContext that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CairoContext.

```foundation
fn CairoContextFromNullable(pointer *void) CairoContext
```

#### `CairoContextFromOptional`

Wraps a native CairoContext that may be null.

SAFETY: the pointer must be null or a live CairoContext.

```foundation
fn CairoContextFromOptional(pointer *void, full bool) Option<CairoContext>
```

#### `CairoContextType`

Returns the registered type of CairoContext.

```foundation
fn CairoContextType() usize
```

#### `CicpParamsFrom`

Wraps a native CicpParams, taking its reference when full.

SAFETY: the pointer must be a live CicpParams instance.

```foundation
fn CicpParamsFrom(pointer *void, full bool) CicpParams
```

#### `CicpParamsFromNullable`

Wraps a borrowed native CicpParams that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CicpParams.

```foundation
fn CicpParamsFromNullable(pointer *void) CicpParams
```

#### `CicpParamsFromOptional`

Wraps a native CicpParams that may be null.

SAFETY: the pointer must be null or a live CicpParams.

```foundation
fn CicpParamsFromOptional(pointer *void, full bool) Option<CicpParams>
```

#### `CicpParamsType`

Returns the registered type of CicpParams.

```foundation
fn CicpParamsType() usize
```

#### `CicpRangeFrom`

Returns the CicpRange for a native value.

```foundation
fn CicpRangeFrom(value i32) CicpRange
```

#### `CicpRangeValue`

Returns the native value of a CicpRange.

```foundation
fn CicpRangeValue(value CicpRange) i32
```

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

#### `ClipboardSetTexture`

Puts an image on a clipboard.

```foundation
fn ClipboardSetTexture(clipboard IsClipboard, texture IsTexture) void
```

#### `ClipboardType`

Returns the registered type of Clipboard.

```foundation
fn ClipboardType() usize
```

#### `ColorChannelFrom`

Returns the ColorChannel for a native value.

```foundation
fn ColorChannelFrom(value i32) ColorChannel
```

#### `ColorChannelValue`

Returns the native value of a ColorChannel.

```foundation
fn ColorChannelValue(value ColorChannel) i32
```

#### `ColorStateFrom`

Wraps a native ColorState, taking its reference when full.

SAFETY: the pointer must be a live ColorState instance.

```foundation
fn ColorStateFrom(pointer *void, full bool) ColorState
```

#### `ColorStateFromNullable`

Wraps a borrowed native ColorState that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ColorState.

```foundation
fn ColorStateFromNullable(pointer *void) ColorState
```

#### `ColorStateFromOptional`

Wraps a native ColorState that may be null.

SAFETY: the pointer must be null or a live ColorState.

```foundation
fn ColorStateFromOptional(pointer *void, full bool) Option<ColorState>
```

#### `ColorStateGetOklab`

Returns the color state object representing the oklab color space.

```foundation
fn ColorStateGetOklab() ColorState
```

#### `ColorStateGetOklch`

Returns the color state object representing the oklch color space.

```foundation
fn ColorStateGetOklch() ColorState
```

#### `ColorStateGetRec2100Linear`

Returns the color state object representing the linear rec2100 color space.

```foundation
fn ColorStateGetRec2100Linear() ColorState
```

#### `ColorStateGetRec2100Pq`

Returns the color state object representing the rec2100-pq color space.

```foundation
fn ColorStateGetRec2100Pq() ColorState
```

#### `ColorStateGetSrgb`

Returns the color state object representing the sRGB color space.

```foundation
fn ColorStateGetSrgb() ColorState
```

#### `ColorStateGetSrgbLinear`

Returns the color state object representing the linearized sRGB color space.

```foundation
fn ColorStateGetSrgbLinear() ColorState
```

#### `ColorStateType`

Returns the registered type of ColorState.

```foundation
fn ColorStateType() usize
```

#### `ConnectMonitorConnector`

Calls handler when the connector name of a monitor changes.

```foundation
fn ConnectMonitorConnector(monitor IsMonitor, $handler fn() void) u64
```

#### `ConnectMonitorsChanged`

Calls handler with position, removed and added when monitors come and go.

```foundation
fn ConnectMonitorsChanged(display IsDisplay, $handler fn(u32, u32, u32) void) u64
```

#### `ContentDeserializerFrom`

Wraps a native ContentDeserializer, taking its reference when full.

SAFETY: the pointer must be a live ContentDeserializer instance.

```foundation
fn ContentDeserializerFrom(pointer *void, full bool) ContentDeserializer
```

#### `ContentDeserializerFromNullable`

Wraps a borrowed native ContentDeserializer that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ContentDeserializer.

```foundation
fn ContentDeserializerFromNullable(pointer *void) ContentDeserializer
```

#### `ContentDeserializerFromOptional`

Wraps a native ContentDeserializer that may be null.

SAFETY: the pointer must be null or a live ContentDeserializer.

```foundation
fn ContentDeserializerFromOptional(pointer *void, full bool) Option<ContentDeserializer>
```

#### `ContentDeserializerType`

Returns the registered type of ContentDeserializer.

```foundation
fn ContentDeserializerType() usize
```

#### `ContentFormatsBuilderFrom`

Wraps a native ContentFormatsBuilder, taking its reference when full.

SAFETY: the pointer must be a live ContentFormatsBuilder instance.

```foundation
fn ContentFormatsBuilderFrom(pointer *void, full bool) ContentFormatsBuilder
```

#### `ContentFormatsBuilderFromNullable`

Wraps a borrowed native ContentFormatsBuilder that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ContentFormatsBuilder.

```foundation
fn ContentFormatsBuilderFromNullable(pointer *void) ContentFormatsBuilder
```

#### `ContentFormatsBuilderFromOptional`

Wraps a native ContentFormatsBuilder that may be null.

SAFETY: the pointer must be null or a live ContentFormatsBuilder.

```foundation
fn ContentFormatsBuilderFromOptional(pointer *void, full bool) Option<ContentFormatsBuilder>
```

#### `ContentFormatsBuilderType`

Returns the registered type of ContentFormatsBuilder.

```foundation
fn ContentFormatsBuilderType() usize
```

#### `ContentFormatsFrom`

Wraps a native ContentFormats, taking its reference when full.

SAFETY: the pointer must be a live ContentFormats instance.

```foundation
fn ContentFormatsFrom(pointer *void, full bool) ContentFormats
```

#### `ContentFormatsFromNullable`

Wraps a borrowed native ContentFormats that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ContentFormats.

```foundation
fn ContentFormatsFromNullable(pointer *void) ContentFormats
```

#### `ContentFormatsFromOptional`

Wraps a native ContentFormats that may be null.

SAFETY: the pointer must be null or a live ContentFormats.

```foundation
fn ContentFormatsFromOptional(pointer *void, full bool) Option<ContentFormats>
```

#### `ContentFormatsParse`

Parses the given @string into `SitContentFormats` and returns the formats.

```foundation
fn ContentFormatsParse(string String) Option<ContentFormats>
```

#### `ContentFormatsType`

Returns the registered type of ContentFormats.

```foundation
fn ContentFormatsType() usize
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

#### `ContentProviderType`

Returns the registered type of ContentProvider.

```foundation
fn ContentProviderType() usize
```

#### `ContentSerializeFinish`

Finishes a content serialization operation.

```foundation
fn ContentSerializeFinish(resultValue IsAsyncResult) Result<bool, Error>
```

#### `ContentSerializerFrom`

Wraps a native ContentSerializer, taking its reference when full.

SAFETY: the pointer must be a live ContentSerializer instance.

```foundation
fn ContentSerializerFrom(pointer *void, full bool) ContentSerializer
```

#### `ContentSerializerFromNullable`

Wraps a borrowed native ContentSerializer that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ContentSerializer.

```foundation
fn ContentSerializerFromNullable(pointer *void) ContentSerializer
```

#### `ContentSerializerFromOptional`

Wraps a native ContentSerializer that may be null.

SAFETY: the pointer must be null or a live ContentSerializer.

```foundation
fn ContentSerializerFromOptional(pointer *void, full bool) Option<ContentSerializer>
```

#### `ContentSerializerType`

Returns the registered type of ContentSerializer.

```foundation
fn ContentSerializerType() usize
```

#### `ContentUnion`

Combines two or three formats in preference order.

```foundation
fn ContentUnion(first IsContentProvider, second IsContentProvider, third Option<ContentProvider>) Option<ContentProvider>
```

#### `CrossingEventFrom`

Wraps a native CrossingEvent, taking its reference when full.

SAFETY: the pointer must be a live CrossingEvent instance.

```foundation
fn CrossingEventFrom(pointer *void, full bool) CrossingEvent
```

#### `CrossingEventFromNullable`

Wraps a borrowed native CrossingEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CrossingEvent.

```foundation
fn CrossingEventFromNullable(pointer *void) CrossingEvent
```

#### `CrossingEventFromOptional`

Wraps a native CrossingEvent that may be null.

SAFETY: the pointer must be null or a live CrossingEvent.

```foundation
fn CrossingEventFromOptional(pointer *void, full bool) Option<CrossingEvent>
```

#### `CrossingEventType`

Returns the registered type of CrossingEvent.

```foundation
fn CrossingEventType() usize
```

#### `CrossingModeFrom`

Returns the CrossingMode for a native value.

```foundation
fn CrossingModeFrom(value i32) CrossingMode
```

#### `CrossingModeValue`

Returns the native value of a CrossingMode.

```foundation
fn CrossingModeValue(value CrossingMode) i32
```

#### `CursorFrom`

Wraps a native Cursor, taking its reference when full.

SAFETY: the pointer must be a live Cursor instance.

```foundation
fn CursorFrom(pointer *void, full bool) Cursor
```

#### `CursorFromNullable`

Wraps a borrowed native Cursor that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Cursor.

```foundation
fn CursorFromNullable(pointer *void) Cursor
```

#### `CursorFromOptional`

Wraps a native Cursor that may be null.

SAFETY: the pointer must be null or a live Cursor.

```foundation
fn CursorFromOptional(pointer *void, full bool) Option<Cursor>
```

#### `CursorType`

Returns the registered type of Cursor.

```foundation
fn CursorType() usize
```

#### `DNDEventFrom`

Wraps a native DNDEvent, taking its reference when full.

SAFETY: the pointer must be a live DNDEvent instance.

```foundation
fn DNDEventFrom(pointer *void, full bool) DNDEvent
```

#### `DNDEventFromNullable`

Wraps a borrowed native DNDEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DNDEvent.

```foundation
fn DNDEventFromNullable(pointer *void) DNDEvent
```

#### `DNDEventFromOptional`

Wraps a native DNDEvent that may be null.

SAFETY: the pointer must be null or a live DNDEvent.

```foundation
fn DNDEventFromOptional(pointer *void, full bool) Option<DNDEvent>
```

#### `DNDEventType`

Returns the registered type of DNDEvent.

```foundation
fn DNDEventType() usize
```

#### `DeleteEventFrom`

Wraps a native DeleteEvent, taking its reference when full.

SAFETY: the pointer must be a live DeleteEvent instance.

```foundation
fn DeleteEventFrom(pointer *void, full bool) DeleteEvent
```

#### `DeleteEventFromNullable`

Wraps a borrowed native DeleteEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DeleteEvent.

```foundation
fn DeleteEventFromNullable(pointer *void) DeleteEvent
```

#### `DeleteEventFromOptional`

Wraps a native DeleteEvent that may be null.

SAFETY: the pointer must be null or a live DeleteEvent.

```foundation
fn DeleteEventFromOptional(pointer *void, full bool) Option<DeleteEvent>
```

#### `DeleteEventType`

Returns the registered type of DeleteEvent.

```foundation
fn DeleteEventType() usize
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

#### `DevicePadFeatureFrom`

Returns the DevicePadFeature for a native value.

```foundation
fn DevicePadFeatureFrom(value i32) DevicePadFeature
```

#### `DevicePadFeatureValue`

Returns the native value of a DevicePadFeature.

```foundation
fn DevicePadFeatureValue(value DevicePadFeature) i32
```

#### `DevicePadFrom`

Wraps a native DevicePad, taking its reference when full.

SAFETY: the pointer must be a live DevicePad instance.

```foundation
fn DevicePadFrom(pointer *void, full bool) DevicePad
```

#### `DevicePadFromNullable`

Wraps a borrowed native DevicePad that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DevicePad.

```foundation
fn DevicePadFromNullable(pointer *void) DevicePad
```

#### `DevicePadFromOptional`

Wraps a native DevicePad that may be null.

SAFETY: the pointer must be null or a live DevicePad.

```foundation
fn DevicePadFromOptional(pointer *void, full bool) Option<DevicePad>
```

#### `DevicePadType`

Returns the registered type of DevicePad.

```foundation
fn DevicePadType() usize
```

#### `DeviceToolFrom`

Wraps a native DeviceTool, taking its reference when full.

SAFETY: the pointer must be a live DeviceTool instance.

```foundation
fn DeviceToolFrom(pointer *void, full bool) DeviceTool
```

#### `DeviceToolFromNullable`

Wraps a borrowed native DeviceTool that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DeviceTool.

```foundation
fn DeviceToolFromNullable(pointer *void) DeviceTool
```

#### `DeviceToolFromOptional`

Wraps a native DeviceTool that may be null.

SAFETY: the pointer must be null or a live DeviceTool.

```foundation
fn DeviceToolFromOptional(pointer *void, full bool) Option<DeviceTool>
```

#### `DeviceToolType`

Returns the registered type of DeviceTool.

```foundation
fn DeviceToolType() usize
```

#### `DeviceToolTypeFrom`

Returns the DeviceToolType for a native value.

```foundation
fn DeviceToolTypeFrom(value i32) DeviceToolType
```

#### `DeviceToolTypeValue`

Returns the native value of a DeviceToolType.

```foundation
fn DeviceToolTypeValue(value DeviceToolType) i32
```

#### `DeviceType`

Returns the registered type of Device.

```foundation
fn DeviceType() usize
```

#### `DisconnectMonitorsChanged`

Removes a handler added by ConnectMonitorsChanged.

```foundation
fn DisconnectMonitorsChanged(display IsDisplay, handler u64) void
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

Gets the default `SitDisplay`.

```foundation
fn DisplayGetDefault() Option<Display>
```

#### `DisplayManagerFrom`

Wraps a native DisplayManager, taking its reference when full.

SAFETY: the pointer must be a live DisplayManager instance.

```foundation
fn DisplayManagerFrom(pointer *void, full bool) DisplayManager
```

#### `DisplayManagerFromNullable`

Wraps a borrowed native DisplayManager that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DisplayManager.

```foundation
fn DisplayManagerFromNullable(pointer *void) DisplayManager
```

#### `DisplayManagerFromOptional`

Wraps a native DisplayManager that may be null.

SAFETY: the pointer must be null or a live DisplayManager.

```foundation
fn DisplayManagerFromOptional(pointer *void, full bool) Option<DisplayManager>
```

#### `DisplayManagerGet`

Gets the singleton `SitDisplayManager` object.

```foundation
fn DisplayManagerGet() DisplayManager
```

#### `DisplayManagerType`

Returns the registered type of DisplayManager.

```foundation
fn DisplayManagerType() usize
```

#### `DisplayMonitorAt`

Returns the monitor at a position of the display's monitor list.

```foundation
fn DisplayMonitorAt(display IsDisplay, position u32) Option<Monitor>
```

#### `DisplayMonitorCount`

Counts the monitors of a display.

```foundation
fn DisplayMonitorCount(display IsDisplay) u32
```

#### `DisplayOpen`

Opens a display.

```foundation
fn DisplayOpen(displayName String) Option<Display>
```

#### `DisplayType`

Returns the registered type of Display.

```foundation
fn DisplayType() usize
```

#### `DmabufErrorFrom`

Returns the DmabufError for a native value.

```foundation
fn DmabufErrorFrom(value i32) DmabufError
```

#### `DmabufErrorValue`

Returns the native value of a DmabufError.

```foundation
fn DmabufErrorValue(value DmabufError) i32
```

#### `DmabufFormatsFrom`

Wraps a native DmabufFormats, taking its reference when full.

SAFETY: the pointer must be a live DmabufFormats instance.

```foundation
fn DmabufFormatsFrom(pointer *void, full bool) DmabufFormats
```

#### `DmabufFormatsFromNullable`

Wraps a borrowed native DmabufFormats that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DmabufFormats.

```foundation
fn DmabufFormatsFromNullable(pointer *void) DmabufFormats
```

#### `DmabufFormatsFromOptional`

Wraps a native DmabufFormats that may be null.

SAFETY: the pointer must be null or a live DmabufFormats.

```foundation
fn DmabufFormatsFromOptional(pointer *void, full bool) Option<DmabufFormats>
```

#### `DmabufFormatsType`

Returns the registered type of DmabufFormats.

```foundation
fn DmabufFormatsType() usize
```

#### `DmabufTextureBuilderFrom`

Wraps a native DmabufTextureBuilder, taking its reference when full.

SAFETY: the pointer must be a live DmabufTextureBuilder instance.

```foundation
fn DmabufTextureBuilderFrom(pointer *void, full bool) DmabufTextureBuilder
```

#### `DmabufTextureBuilderFromNullable`

Wraps a borrowed native DmabufTextureBuilder that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DmabufTextureBuilder.

```foundation
fn DmabufTextureBuilderFromNullable(pointer *void) DmabufTextureBuilder
```

#### `DmabufTextureBuilderFromOptional`

Wraps a native DmabufTextureBuilder that may be null.

SAFETY: the pointer must be null or a live DmabufTextureBuilder.

```foundation
fn DmabufTextureBuilderFromOptional(pointer *void, full bool) Option<DmabufTextureBuilder>
```

#### `DmabufTextureBuilderType`

Returns the registered type of DmabufTextureBuilder.

```foundation
fn DmabufTextureBuilderType() usize
```

#### `DmabufTextureFrom`

Wraps a native DmabufTexture, taking its reference when full.

SAFETY: the pointer must be a live DmabufTexture instance.

```foundation
fn DmabufTextureFrom(pointer *void, full bool) DmabufTexture
```

#### `DmabufTextureFromNullable`

Wraps a borrowed native DmabufTexture that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DmabufTexture.

```foundation
fn DmabufTextureFromNullable(pointer *void) DmabufTexture
```

#### `DmabufTextureFromOptional`

Wraps a native DmabufTexture that may be null.

SAFETY: the pointer must be null or a live DmabufTexture.

```foundation
fn DmabufTextureFromOptional(pointer *void, full bool) Option<DmabufTexture>
```

#### `DmabufTextureType`

Returns the registered type of DmabufTexture.

```foundation
fn DmabufTextureType() usize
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

#### `DragCancelReasonFrom`

Returns the DragCancelReason for a native value.

```foundation
fn DragCancelReasonFrom(value i32) DragCancelReason
```

#### `DragCancelReasonValue`

Returns the native value of a DragCancelReason.

```foundation
fn DragCancelReasonValue(value DragCancelReason) i32
```

#### `DragOperationBegin`

Starts a drag and creates a new drag context for it.

```foundation
fn DragOperationBegin(surface IsSurface, device IsDevice, content IsContentProvider, actions u32, dx f64, dy f64) Option<DragOperation>
```

#### `DragOperationFrom`

Wraps a native DragOperation, taking its reference when full.

SAFETY: the pointer must be a live DragOperation instance.

```foundation
fn DragOperationFrom(pointer *void, full bool) DragOperation
```

#### `DragOperationFromNullable`

Wraps a borrowed native DragOperation that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DragOperation.

```foundation
fn DragOperationFromNullable(pointer *void) DragOperation
```

#### `DragOperationFromOptional`

Wraps a native DragOperation that may be null.

SAFETY: the pointer must be null or a live DragOperation.

```foundation
fn DragOperationFromOptional(pointer *void, full bool) Option<DragOperation>
```

#### `DragOperationType`

Returns the registered type of DragOperation.

```foundation
fn DragOperationType() usize
```

#### `DragSurfaceFrom`

Wraps a native DragSurface, taking its reference when full.

SAFETY: the pointer must be a live DragSurface instance.

```foundation
fn DragSurfaceFrom(pointer *void, full bool) DragSurface
```

#### `DragSurfaceFromNullable`

Wraps a borrowed native DragSurface that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DragSurface.

```foundation
fn DragSurfaceFromNullable(pointer *void) DragSurface
```

#### `DragSurfaceFromOptional`

Wraps a native DragSurface that may be null.

SAFETY: the pointer must be null or a live DragSurface.

```foundation
fn DragSurfaceFromOptional(pointer *void, full bool) Option<DragSurface>
```

#### `DragSurfaceType`

Returns the registered type of DragSurface.

```foundation
fn DragSurfaceType() usize
```

#### `DrawContextFrom`

Wraps a native DrawContext, taking its reference when full.

SAFETY: the pointer must be a live DrawContext instance.

```foundation
fn DrawContextFrom(pointer *void, full bool) DrawContext
```

#### `DrawContextFromNullable`

Wraps a borrowed native DrawContext that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DrawContext.

```foundation
fn DrawContextFromNullable(pointer *void) DrawContext
```

#### `DrawContextFromOptional`

Wraps a native DrawContext that may be null.

SAFETY: the pointer must be null or a live DrawContext.

```foundation
fn DrawContextFromOptional(pointer *void, full bool) Option<DrawContext>
```

#### `DrawContextType`

Returns the registered type of DrawContext.

```foundation
fn DrawContextType() usize
```

#### `DropOperationFrom`

Wraps a native DropOperation, taking its reference when full.

SAFETY: the pointer must be a live DropOperation instance.

```foundation
fn DropOperationFrom(pointer *void, full bool) DropOperation
```

#### `DropOperationFromNullable`

Wraps a borrowed native DropOperation that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DropOperation.

```foundation
fn DropOperationFromNullable(pointer *void) DropOperation
```

#### `DropOperationFromOptional`

Wraps a native DropOperation that may be null.

SAFETY: the pointer must be null or a live DropOperation.

```foundation
fn DropOperationFromOptional(pointer *void, full bool) Option<DropOperation>
```

#### `DropOperationType`

Returns the registered type of DropOperation.

```foundation
fn DropOperationType() usize
```

#### `EventFrom`

Wraps a native Event, taking its reference when full.

SAFETY: the pointer must be a live Event instance.

```foundation
fn EventFrom(pointer *void, full bool) Event
```

#### `EventFromNullable`

Wraps a borrowed native Event that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Event.

```foundation
fn EventFromNullable(pointer *void) Event
```

#### `EventFromOptional`

Wraps a native Event that may be null.

SAFETY: the pointer must be null or a live Event.

```foundation
fn EventFromOptional(pointer *void, full bool) Option<Event>
```

#### `EventType`

Returns the registered type of Event.

```foundation
fn EventType() usize
```

#### `EventTypeFrom`

Returns the EventType for a native value.

```foundation
fn EventTypeFrom(value i32) EventType
```

#### `EventTypeValue`

Returns the native value of a EventType.

```foundation
fn EventTypeValue(value EventType) i32
```

#### `FocusEventFrom`

Wraps a native FocusEvent, taking its reference when full.

SAFETY: the pointer must be a live FocusEvent instance.

```foundation
fn FocusEventFrom(pointer *void, full bool) FocusEvent
```

#### `FocusEventFromNullable`

Wraps a borrowed native FocusEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FocusEvent.

```foundation
fn FocusEventFromNullable(pointer *void) FocusEvent
```

#### `FocusEventFromOptional`

Wraps a native FocusEvent that may be null.

SAFETY: the pointer must be null or a live FocusEvent.

```foundation
fn FocusEventFromOptional(pointer *void, full bool) Option<FocusEvent>
```

#### `FocusEventType`

Returns the registered type of FocusEvent.

```foundation
fn FocusEventType() usize
```

#### `FrameClockFrom`

Wraps a native FrameClock, taking its reference when full.

SAFETY: the pointer must be a live FrameClock instance.

```foundation
fn FrameClockFrom(pointer *void, full bool) FrameClock
```

#### `FrameClockFromNullable`

Wraps a borrowed native FrameClock that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FrameClock.

```foundation
fn FrameClockFromNullable(pointer *void) FrameClock
```

#### `FrameClockFromOptional`

Wraps a native FrameClock that may be null.

SAFETY: the pointer must be null or a live FrameClock.

```foundation
fn FrameClockFromOptional(pointer *void, full bool) Option<FrameClock>
```

#### `FrameClockPhaseAfterPaint`

The AfterPaint flag of FrameClockPhase.

```foundation
fn FrameClockPhaseAfterPaint() u32
```

#### `FrameClockPhaseBeforePaint`

The BeforePaint flag of FrameClockPhase.

```foundation
fn FrameClockPhaseBeforePaint() u32
```

#### `FrameClockPhaseFlushEvents`

The FlushEvents flag of FrameClockPhase.

```foundation
fn FrameClockPhaseFlushEvents() u32
```

#### `FrameClockPhaseLayout`

The Layout flag of FrameClockPhase.

```foundation
fn FrameClockPhaseLayout() u32
```

#### `FrameClockPhaseNone`

The None flag of FrameClockPhase.

```foundation
fn FrameClockPhaseNone() u32
```

#### `FrameClockPhasePaint`

The Paint flag of FrameClockPhase.

```foundation
fn FrameClockPhasePaint() u32
```

#### `FrameClockPhaseResumeEvents`

The ResumeEvents flag of FrameClockPhase.

```foundation
fn FrameClockPhaseResumeEvents() u32
```

#### `FrameClockPhaseUpdate`

The Update flag of FrameClockPhase.

```foundation
fn FrameClockPhaseUpdate() u32
```

#### `FrameClockType`

Returns the registered type of FrameClock.

```foundation
fn FrameClockType() usize
```

#### `FrameTime`

Returns the time of the frame a frame clock is drawing, in microseconds.

SAFETY: clock must be a live SitFrameClock.

```foundation
fn FrameTime(clock *void) i64
```

#### `FrameTimingsFrom`

Wraps a native FrameTimings, taking its reference when full.

SAFETY: the pointer must be a live FrameTimings instance.

```foundation
fn FrameTimingsFrom(pointer *void, full bool) FrameTimings
```

#### `FrameTimingsFromNullable`

Wraps a borrowed native FrameTimings that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FrameTimings.

```foundation
fn FrameTimingsFromNullable(pointer *void) FrameTimings
```

#### `FrameTimingsFromOptional`

Wraps a native FrameTimings that may be null.

SAFETY: the pointer must be null or a live FrameTimings.

```foundation
fn FrameTimingsFromOptional(pointer *void, full bool) Option<FrameTimings>
```

#### `FrameTimingsType`

Returns the registered type of FrameTimings.

```foundation
fn FrameTimingsType() usize
```

#### `FullscreenModeFrom`

Returns the FullscreenMode for a native value.

```foundation
fn FullscreenModeFrom(value i32) FullscreenMode
```

#### `FullscreenModeValue`

Returns the native value of a FullscreenMode.

```foundation
fn FullscreenModeValue(value FullscreenMode) i32
```

#### `GLAPIGl`

The Gl flag of GLAPI.

```foundation
fn GLAPIGl() u32
```

#### `GLAPIGles`

The Gles flag of GLAPI.

```foundation
fn GLAPIGles() u32
```

#### `GLContextClearCurrent`

Clears the current `SitGLContext`.

```foundation
fn GLContextClearCurrent() void
```

#### `GLContextFrom`

Wraps a native GLContext, taking its reference when full.

SAFETY: the pointer must be a live GLContext instance.

```foundation
fn GLContextFrom(pointer *void, full bool) GLContext
```

#### `GLContextFromNullable`

Wraps a borrowed native GLContext that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GLContext.

```foundation
fn GLContextFromNullable(pointer *void) GLContext
```

#### `GLContextFromOptional`

Wraps a native GLContext that may be null.

SAFETY: the pointer must be null or a live GLContext.

```foundation
fn GLContextFromOptional(pointer *void, full bool) Option<GLContext>
```

#### `GLContextGetCurrent`

Retrieves the current `SitGLContext`.

```foundation
fn GLContextGetCurrent() Option<GLContext>
```

#### `GLContextType`

Returns the registered type of GLContext.

```foundation
fn GLContextType() usize
```

#### `GLErrorFrom`

Returns the GLError for a native value.

```foundation
fn GLErrorFrom(value i32) GLError
```

#### `GLErrorValue`

Returns the native value of a GLError.

```foundation
fn GLErrorValue(value GLError) i32
```

#### `GLTextureBuilderFrom`

Wraps a native GLTextureBuilder, taking its reference when full.

SAFETY: the pointer must be a live GLTextureBuilder instance.

```foundation
fn GLTextureBuilderFrom(pointer *void, full bool) GLTextureBuilder
```

#### `GLTextureBuilderFromNullable`

Wraps a borrowed native GLTextureBuilder that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GLTextureBuilder.

```foundation
fn GLTextureBuilderFromNullable(pointer *void) GLTextureBuilder
```

#### `GLTextureBuilderFromOptional`

Wraps a native GLTextureBuilder that may be null.

SAFETY: the pointer must be null or a live GLTextureBuilder.

```foundation
fn GLTextureBuilderFromOptional(pointer *void, full bool) Option<GLTextureBuilder>
```

#### `GLTextureBuilderType`

Returns the registered type of GLTextureBuilder.

```foundation
fn GLTextureBuilderType() usize
```

#### `GLTextureFrom`

Wraps a native GLTexture, taking its reference when full.

SAFETY: the pointer must be a live GLTexture instance.

```foundation
fn GLTextureFrom(pointer *void, full bool) GLTexture
```

#### `GLTextureFromNullable`

Wraps a borrowed native GLTexture that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GLTexture.

```foundation
fn GLTextureFromNullable(pointer *void) GLTexture
```

#### `GLTextureFromOptional`

Wraps a native GLTexture that may be null.

SAFETY: the pointer must be null or a live GLTexture.

```foundation
fn GLTextureFromOptional(pointer *void, full bool) Option<GLTexture>
```

#### `GLTextureType`

Returns the registered type of GLTexture.

```foundation
fn GLTextureType() usize
```

#### `GrabBrokenEventFrom`

Wraps a native GrabBrokenEvent, taking its reference when full.

SAFETY: the pointer must be a live GrabBrokenEvent instance.

```foundation
fn GrabBrokenEventFrom(pointer *void, full bool) GrabBrokenEvent
```

#### `GrabBrokenEventFromNullable`

Wraps a borrowed native GrabBrokenEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GrabBrokenEvent.

```foundation
fn GrabBrokenEventFromNullable(pointer *void) GrabBrokenEvent
```

#### `GrabBrokenEventFromOptional`

Wraps a native GrabBrokenEvent that may be null.

SAFETY: the pointer must be null or a live GrabBrokenEvent.

```foundation
fn GrabBrokenEventFromOptional(pointer *void, full bool) Option<GrabBrokenEvent>
```

#### `GrabBrokenEventType`

Returns the registered type of GrabBrokenEvent.

```foundation
fn GrabBrokenEventType() usize
```

#### `GravityFrom`

Returns the Gravity for a native value.

```foundation
fn GravityFrom(value i32) Gravity
```

#### `GravityValue`

Returns the native value of a Gravity.

```foundation
fn GravityValue(value Gravity) i32
```

#### `InputSourceFrom`

Returns the InputSource for a native value.

```foundation
fn InputSourceFrom(value i32) InputSource
```

#### `InputSourceValue`

Returns the native value of a InputSource.

```foundation
fn InputSourceValue(value InputSource) i32
```

#### `InternMimeType`

Canonicalizes the given mime type and interns the result.

```foundation
fn InternMimeType(string String) String
```

#### `KeyEventFrom`

Wraps a native KeyEvent, taking its reference when full.

SAFETY: the pointer must be a live KeyEvent instance.

```foundation
fn KeyEventFrom(pointer *void, full bool) KeyEvent
```

#### `KeyEventFromNullable`

Wraps a borrowed native KeyEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live KeyEvent.

```foundation
fn KeyEventFromNullable(pointer *void) KeyEvent
```

#### `KeyEventFromOptional`

Wraps a native KeyEvent that may be null.

SAFETY: the pointer must be null or a live KeyEvent.

```foundation
fn KeyEventFromOptional(pointer *void, full bool) Option<KeyEvent>
```

#### `KeyEventType`

Returns the registered type of KeyEvent.

```foundation
fn KeyEventType() usize
```

#### `KeyMatchFrom`

Returns the KeyMatch for a native value.

```foundation
fn KeyMatchFrom(value i32) KeyMatch
```

#### `KeyMatchValue`

Returns the native value of a KeyMatch.

```foundation
fn KeyMatchValue(value KeyMatch) i32
```

#### `KeyvalConvertCase`

Obtains the upper- and lower-case versions of the keyval @symbol.

```foundation
fn KeyvalConvertCase(symbol u32) KeyvalConvertCaseResult
```

#### `KeyvalFromName`

Converts a key name to a key value.

```foundation
fn KeyvalFromName(keyvalName String) u32
```

#### `KeyvalIsLower`

Returns true if the given key value is in lower case.

```foundation
fn KeyvalIsLower(keyval u32) bool
```

#### `KeyvalIsUpper`

Returns true if the given key value is in upper case.

```foundation
fn KeyvalIsUpper(keyval u32) bool
```

#### `KeyvalName`

Converts a key value into a symbolic name.

```foundation
fn KeyvalName(keyval u32) String
```

#### `KeyvalToLower`

Converts a key value to lower case, if applicable.

```foundation
fn KeyvalToLower(keyval u32) u32
```

#### `KeyvalToUnicode`

Converts from a SIT key symbol to the corresponding Unicode character.

```foundation
fn KeyvalToUnicode(keyval u32) u32
```

#### `KeyvalToUpper`

Converts a key value to upper case, if applicable.

```foundation
fn KeyvalToUpper(keyval u32) u32
```

#### `MemoryTextureBuilderFrom`

Wraps a native MemoryTextureBuilder, taking its reference when full.

SAFETY: the pointer must be a live MemoryTextureBuilder instance.

```foundation
fn MemoryTextureBuilderFrom(pointer *void, full bool) MemoryTextureBuilder
```

#### `MemoryTextureBuilderFromNullable`

Wraps a borrowed native MemoryTextureBuilder that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MemoryTextureBuilder.

```foundation
fn MemoryTextureBuilderFromNullable(pointer *void) MemoryTextureBuilder
```

#### `MemoryTextureBuilderFromOptional`

Wraps a native MemoryTextureBuilder that may be null.

SAFETY: the pointer must be null or a live MemoryTextureBuilder.

```foundation
fn MemoryTextureBuilderFromOptional(pointer *void, full bool) Option<MemoryTextureBuilder>
```

#### `MemoryTextureBuilderType`

Returns the registered type of MemoryTextureBuilder.

```foundation
fn MemoryTextureBuilderType() usize
```

#### `MemoryTextureFrom`

Wraps a native MemoryTexture, taking its reference when full.

SAFETY: the pointer must be a live MemoryTexture instance.

```foundation
fn MemoryTextureFrom(pointer *void, full bool) MemoryTexture
```

#### `MemoryTextureFromNullable`

Wraps a borrowed native MemoryTexture that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MemoryTexture.

```foundation
fn MemoryTextureFromNullable(pointer *void) MemoryTexture
```

#### `MemoryTextureFromOptional`

Wraps a native MemoryTexture that may be null.

SAFETY: the pointer must be null or a live MemoryTexture.

```foundation
fn MemoryTextureFromOptional(pointer *void, full bool) Option<MemoryTexture>
```

#### `MemoryTextureType`

Returns the registered type of MemoryTexture.

```foundation
fn MemoryTextureType() usize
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

#### `MonitorCopy`

Returns another handle to the same monitor, or none.

```foundation
fn MonitorCopy(monitor Option<Monitor>) Option<Monitor>
```

#### `MonitorFrom`

Wraps a native Monitor, taking its reference when full.

SAFETY: the pointer must be a live Monitor instance.

```foundation
fn MonitorFrom(pointer *void, full bool) Monitor
```

#### `MonitorFromNullable`

Wraps a borrowed native Monitor that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Monitor.

```foundation
fn MonitorFromNullable(pointer *void) Monitor
```

#### `MonitorFromOptional`

Wraps a native Monitor that may be null.

SAFETY: the pointer must be null or a live Monitor.

```foundation
fn MonitorFromOptional(pointer *void, full bool) Option<Monitor>
```

#### `MonitorGeometry`

Writes x, y, width and height of a monitor into four integers.

SAFETY: area must hold four integers.

```foundation
fn MonitorGeometry(monitor IsMonitor, area *i32) void
```

#### `MonitorType`

Returns the registered type of Monitor.

```foundation
fn MonitorType() usize
```

#### `MotionEventFrom`

Wraps a native MotionEvent, taking its reference when full.

SAFETY: the pointer must be a live MotionEvent instance.

```foundation
fn MotionEventFrom(pointer *void, full bool) MotionEvent
```

#### `MotionEventFromNullable`

Wraps a borrowed native MotionEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MotionEvent.

```foundation
fn MotionEventFromNullable(pointer *void) MotionEvent
```

#### `MotionEventFromOptional`

Wraps a native MotionEvent that may be null.

SAFETY: the pointer must be null or a live MotionEvent.

```foundation
fn MotionEventFromOptional(pointer *void, full bool) Option<MotionEvent>
```

#### `MotionEventType`

Returns the registered type of MotionEvent.

```foundation
fn MotionEventType() usize
```

#### `NewCicpParams`

Creates a new `SitCicpParams` object.

```foundation
fn NewCicpParams() CicpParams
```

#### `NewContentFormats`

Creates a new `SitContentFormats` from an array of mime types.

```foundation
fn NewContentFormats(mimeTypes [String]) ContentFormats
```

#### `NewContentFormatsBuilder`

Create a new `SitContentFormatsBuilder` object.

```foundation
fn NewContentFormatsBuilder() ContentFormatsBuilder
```

#### `NewContentFormatsForGtype`

Creates a new `SitContentFormats` for a given `GType`.

```foundation
fn NewContentFormatsForGtype(typeValue usize) ContentFormats
```

#### `NewCursorFromName`

Creates a new cursor by looking up @name in the current cursor theme.

```foundation
fn NewCursorFromName(name String, fallback IsCursor) Cursor
```

#### `NewCursorFromTexture`

Creates a new cursor from a `SitTexture`.

```foundation
fn NewCursorFromTexture(texture IsTexture, hotspotX i32, hotspotY i32, fallback IsCursor) Cursor
```

#### `NewDmabufTextureBuilder`

Creates a new texture builder.

```foundation
fn NewDmabufTextureBuilder() DmabufTextureBuilder
```

#### `NewGLTextureBuilder`

Creates a new texture builder.

```foundation
fn NewGLTextureBuilder() GLTextureBuilder
```

#### `NewMemoryTexture`

Makes a texture from rows of pixels in a memory format.

```foundation
fn NewMemoryTexture(width i32, height i32, format MemoryFormat, data NativeBytes, stride u64) Texture
```

#### `NewMemoryTextureBuilder`

Creates a new texture builder.

```foundation
fn NewMemoryTextureBuilder() MemoryTextureBuilder
```

#### `NewPixbufFromBytes`

Decodes an image held in memory.

```foundation
fn NewPixbufFromBytes(data NativeBytes) Option<Pixbuf>
```

#### `NewPopupLayout`

Create a popup layout description.

```foundation
fn NewPopupLayout(anchorRect Rectangle, rectAnchor Gravity, surfaceAnchor Gravity) PopupLayout
```

#### `NewRgbTexture`

Makes a texture from 8-bit RGB or straight-alpha RGBA rows.

```foundation
fn NewRgbTexture(data NativeBytes, width i32, height i32, stride i32, alpha bool) Option<Texture>
```

#### `NewSurfacePopup`

Create a new popup surface.

```foundation
fn NewSurfacePopup(parent IsSurface, autohide bool) Surface
```

#### `NewSurfaceToplevel`

Creates a new toplevel surface.

```foundation
fn NewSurfaceToplevel(displayValue IsDisplay) Surface
```

#### `NewTextureFromFile`

Creates a new texture by loading an image from a file.

```foundation
fn NewTextureFromFile(file IsFile) Result<Texture, Error>
```

#### `NewTextureFromFilename`

Creates a new texture by loading an image from a file.

```foundation
fn NewTextureFromFilename(path String) Result<Texture, Error>
```

#### `NewTextureFromNativeBytes`

Decodes an encoded image, such as PNG or JPEG, into a texture.

```foundation
fn NewTextureFromNativeBytes(block NativeBytes) Result<Texture, Error>
```

#### `NewTextureFromResource`

Creates a new texture by loading an image from a resource.

```foundation
fn NewTextureFromResource(resourcePath String) Texture
```

#### `NewTextureFromSurface`

Makes a texture holding a copy of the pixels of a cairo image surface.

```foundation
fn NewTextureFromSurface(surface Surface) Result<Texture, Error>
```

#### `NewToplevelLayout`

Create a toplevel layout description.

```foundation
fn NewToplevelLayout() ToplevelLayout
```

#### `NotifyTypeFrom`

Returns the NotifyType for a native value.

```foundation
fn NotifyTypeFrom(value i32) NotifyType
```

#### `NotifyTypeValue`

Returns the native value of a NotifyType.

```foundation
fn NotifyTypeValue(value NotifyType) i32
```

#### `PadEventFrom`

Wraps a native PadEvent, taking its reference when full.

SAFETY: the pointer must be a live PadEvent instance.

```foundation
fn PadEventFrom(pointer *void, full bool) PadEvent
```

#### `PadEventFromNullable`

Wraps a borrowed native PadEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PadEvent.

```foundation
fn PadEventFromNullable(pointer *void) PadEvent
```

#### `PadEventFromOptional`

Wraps a native PadEvent that may be null.

SAFETY: the pointer must be null or a live PadEvent.

```foundation
fn PadEventFromOptional(pointer *void, full bool) Option<PadEvent>
```

#### `PadEventType`

Returns the registered type of PadEvent.

```foundation
fn PadEventType() usize
```

#### `PaintableFlagsStaticContents`

The StaticContents flag of PaintableFlags.

```foundation
fn PaintableFlagsStaticContents() u32
```

#### `PaintableFlagsStaticSize`

The StaticSize flag of PaintableFlags.

```foundation
fn PaintableFlagsStaticSize() u32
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

#### `PaintableNewEmpty`

Returns a paintable that has the given intrinsic size and draws nothing.

```foundation
fn PaintableNewEmpty(intrinsicWidth i32, intrinsicHeight i32) Paintable
```

#### `PaintableType`

Returns the registered type of Paintable.

```foundation
fn PaintableType() usize
```

#### `ParseRgba`

Parses a CSS colour into a SitRGBA of four floats.

SAFETY: rgba must hold four floats; spec must be NUL-terminated.

```foundation
fn ParseRgba(rgba *f32, spec *const u8) bool
```

#### `PopupFrom`

Wraps a native Popup, taking its reference when full.

SAFETY: the pointer must be a live Popup instance.

```foundation
fn PopupFrom(pointer *void, full bool) Popup
```

#### `PopupFromNullable`

Wraps a borrowed native Popup that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Popup.

```foundation
fn PopupFromNullable(pointer *void) Popup
```

#### `PopupFromOptional`

Wraps a native Popup that may be null.

SAFETY: the pointer must be null or a live Popup.

```foundation
fn PopupFromOptional(pointer *void, full bool) Option<Popup>
```

#### `PopupLayoutFrom`

Wraps a native PopupLayout, taking its reference when full.

SAFETY: the pointer must be a live PopupLayout instance.

```foundation
fn PopupLayoutFrom(pointer *void, full bool) PopupLayout
```

#### `PopupLayoutFromNullable`

Wraps a borrowed native PopupLayout that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PopupLayout.

```foundation
fn PopupLayoutFromNullable(pointer *void) PopupLayout
```

#### `PopupLayoutFromOptional`

Wraps a native PopupLayout that may be null.

SAFETY: the pointer must be null or a live PopupLayout.

```foundation
fn PopupLayoutFromOptional(pointer *void, full bool) Option<PopupLayout>
```

#### `PopupLayoutType`

Returns the registered type of PopupLayout.

```foundation
fn PopupLayoutType() usize
```

#### `PopupType`

Returns the registered type of Popup.

```foundation
fn PopupType() usize
```

#### `ProbeImageSize`

Reads image dimensions without loading the complete texture.

```foundation
fn ProbeImageSize(file String) Option<ImageSize>
```

#### `ProximityEventFrom`

Wraps a native ProximityEvent, taking its reference when full.

SAFETY: the pointer must be a live ProximityEvent instance.

```foundation
fn ProximityEventFrom(pointer *void, full bool) ProximityEvent
```

#### `ProximityEventFromNullable`

Wraps a borrowed native ProximityEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ProximityEvent.

```foundation
fn ProximityEventFromNullable(pointer *void) ProximityEvent
```

#### `ProximityEventFromOptional`

Wraps a native ProximityEvent that may be null.

SAFETY: the pointer must be null or a live ProximityEvent.

```foundation
fn ProximityEventFromOptional(pointer *void, full bool) Option<ProximityEvent>
```

#### `ProximityEventType`

Returns the registered type of ProximityEvent.

```foundation
fn ProximityEventType() usize
```

#### `RetainButtonEvent`

Takes one reference to a native ButtonEvent.

SAFETY: the pointer must be a live ButtonEvent instance.

```foundation
fn RetainButtonEvent(pointer *void) *void
```

#### `RetainColorState`

Takes one reference to a native ColorState.

SAFETY: the pointer must be a live ColorState instance.

```foundation
fn RetainColorState(pointer *void) *void
```

#### `RetainContentFormats`

Takes one reference to a native ContentFormats.

SAFETY: the pointer must be a live ContentFormats instance.

```foundation
fn RetainContentFormats(pointer *void) *void
```

#### `RetainContentFormatsBuilder`

Takes one reference to a native ContentFormatsBuilder.

SAFETY: the pointer must be a live ContentFormatsBuilder instance.

```foundation
fn RetainContentFormatsBuilder(pointer *void) *void
```

#### `RetainCrossingEvent`

Takes one reference to a native CrossingEvent.

SAFETY: the pointer must be a live CrossingEvent instance.

```foundation
fn RetainCrossingEvent(pointer *void) *void
```

#### `RetainDNDEvent`

Takes one reference to a native DNDEvent.

SAFETY: the pointer must be a live DNDEvent instance.

```foundation
fn RetainDNDEvent(pointer *void) *void
```

#### `RetainDeleteEvent`

Takes one reference to a native DeleteEvent.

SAFETY: the pointer must be a live DeleteEvent instance.

```foundation
fn RetainDeleteEvent(pointer *void) *void
```

#### `RetainDmabufFormats`

Takes one reference to a native DmabufFormats.

SAFETY: the pointer must be a live DmabufFormats instance.

```foundation
fn RetainDmabufFormats(pointer *void) *void
```

#### `RetainEvent`

Takes one reference to a native Event.

SAFETY: the pointer must be a live Event instance.

```foundation
fn RetainEvent(pointer *void) *void
```

#### `RetainFocusEvent`

Takes one reference to a native FocusEvent.

SAFETY: the pointer must be a live FocusEvent instance.

```foundation
fn RetainFocusEvent(pointer *void) *void
```

#### `RetainFrameTimings`

Takes one reference to a native FrameTimings.

SAFETY: the pointer must be a live FrameTimings instance.

```foundation
fn RetainFrameTimings(pointer *void) *void
```

#### `RetainGrabBrokenEvent`

Takes one reference to a native GrabBrokenEvent.

SAFETY: the pointer must be a live GrabBrokenEvent instance.

```foundation
fn RetainGrabBrokenEvent(pointer *void) *void
```

#### `RetainKeyEvent`

Takes one reference to a native KeyEvent.

SAFETY: the pointer must be a live KeyEvent instance.

```foundation
fn RetainKeyEvent(pointer *void) *void
```

#### `RetainMotionEvent`

Takes one reference to a native MotionEvent.

SAFETY: the pointer must be a live MotionEvent instance.

```foundation
fn RetainMotionEvent(pointer *void) *void
```

#### `RetainPadEvent`

Takes one reference to a native PadEvent.

SAFETY: the pointer must be a live PadEvent instance.

```foundation
fn RetainPadEvent(pointer *void) *void
```

#### `RetainPopupLayout`

Takes one reference to a native PopupLayout.

SAFETY: the pointer must be a live PopupLayout instance.

```foundation
fn RetainPopupLayout(pointer *void) *void
```

#### `RetainProximityEvent`

Takes one reference to a native ProximityEvent.

SAFETY: the pointer must be a live ProximityEvent instance.

```foundation
fn RetainProximityEvent(pointer *void) *void
```

#### `RetainScrollEvent`

Takes one reference to a native ScrollEvent.

SAFETY: the pointer must be a live ScrollEvent instance.

```foundation
fn RetainScrollEvent(pointer *void) *void
```

#### `RetainTextureDownloader`

Takes one reference to a native TextureDownloader.

SAFETY: the pointer must be a live TextureDownloader instance.

```foundation
fn RetainTextureDownloader(pointer *void) *void
```

#### `RetainToplevelLayout`

Takes one reference to a native ToplevelLayout.

SAFETY: the pointer must be a live ToplevelLayout instance.

```foundation
fn RetainToplevelLayout(pointer *void) *void
```

#### `RetainTouchEvent`

Takes one reference to a native TouchEvent.

SAFETY: the pointer must be a live TouchEvent instance.

```foundation
fn RetainTouchEvent(pointer *void) *void
```

#### `RetainTouchpadEvent`

Takes one reference to a native TouchpadEvent.

SAFETY: the pointer must be a live TouchpadEvent instance.

```foundation
fn RetainTouchpadEvent(pointer *void) *void
```

#### `ScrollDirectionFrom`

Returns the ScrollDirection for a native value.

```foundation
fn ScrollDirectionFrom(value i32) ScrollDirection
```

#### `ScrollDirectionValue`

Returns the native value of a ScrollDirection.

```foundation
fn ScrollDirectionValue(value ScrollDirection) i32
```

#### `ScrollEventFrom`

Wraps a native ScrollEvent, taking its reference when full.

SAFETY: the pointer must be a live ScrollEvent instance.

```foundation
fn ScrollEventFrom(pointer *void, full bool) ScrollEvent
```

#### `ScrollEventFromNullable`

Wraps a borrowed native ScrollEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ScrollEvent.

```foundation
fn ScrollEventFromNullable(pointer *void) ScrollEvent
```

#### `ScrollEventFromOptional`

Wraps a native ScrollEvent that may be null.

SAFETY: the pointer must be null or a live ScrollEvent.

```foundation
fn ScrollEventFromOptional(pointer *void, full bool) Option<ScrollEvent>
```

#### `ScrollEventType`

Returns the registered type of ScrollEvent.

```foundation
fn ScrollEventType() usize
```

#### `ScrollRelativeDirectionFrom`

Returns the ScrollRelativeDirection for a native value.

```foundation
fn ScrollRelativeDirectionFrom(value i32) ScrollRelativeDirection
```

#### `ScrollRelativeDirectionValue`

Returns the native value of a ScrollRelativeDirection.

```foundation
fn ScrollRelativeDirectionValue(value ScrollRelativeDirection) i32
```

#### `ScrollUnitFrom`

Returns the ScrollUnit for a native value.

```foundation
fn ScrollUnitFrom(value i32) ScrollUnit
```

#### `ScrollUnitValue`

Returns the native value of a ScrollUnit.

```foundation
fn ScrollUnitValue(value ScrollUnit) i32
```

#### `SeatCapabilitiesAll`

The All flag of SeatCapabilities.

```foundation
fn SeatCapabilitiesAll() u32
```

#### `SeatCapabilitiesAllPointing`

The AllPointing flag of SeatCapabilities.

```foundation
fn SeatCapabilitiesAllPointing() u32
```

#### `SeatCapabilitiesKeyboard`

The Keyboard flag of SeatCapabilities.

```foundation
fn SeatCapabilitiesKeyboard() u32
```

#### `SeatCapabilitiesNone`

The None flag of SeatCapabilities.

```foundation
fn SeatCapabilitiesNone() u32
```

#### `SeatCapabilitiesPointer`

The Pointer flag of SeatCapabilities.

```foundation
fn SeatCapabilitiesPointer() u32
```

#### `SeatCapabilitiesTabletPad`

The TabletPad flag of SeatCapabilities.

```foundation
fn SeatCapabilitiesTabletPad() u32
```

#### `SeatCapabilitiesTabletStylus`

The TabletStylus flag of SeatCapabilities.

```foundation
fn SeatCapabilitiesTabletStylus() u32
```

#### `SeatCapabilitiesTouch`

The Touch flag of SeatCapabilities.

```foundation
fn SeatCapabilitiesTouch() u32
```

#### `SeatFrom`

Wraps a native Seat, taking its reference when full.

SAFETY: the pointer must be a live Seat instance.

```foundation
fn SeatFrom(pointer *void, full bool) Seat
```

#### `SeatFromNullable`

Wraps a borrowed native Seat that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Seat.

```foundation
fn SeatFromNullable(pointer *void) Seat
```

#### `SeatFromOptional`

Wraps a native Seat that may be null.

SAFETY: the pointer must be null or a live Seat.

```foundation
fn SeatFromOptional(pointer *void, full bool) Option<Seat>
```

#### `SeatType`

Returns the registered type of Seat.

```foundation
fn SeatType() usize
```

#### `SetAllowedBackends`

Sets a list of backends that SIT should try to use.

```foundation
fn SetAllowedBackends(backends String) void
```

#### `SetWaylandApplicationId`

Gives a Wayland toplevel the desktop identity of its window.

```foundation
fn SetWaylandApplicationId(surface IsSurface, id String) void
```

#### `SnapshotBaseFrom`

Wraps a native SnapshotBase, taking its reference when full.

SAFETY: the pointer must be a live SnapshotBase instance.

```foundation
fn SnapshotBaseFrom(pointer *void, full bool) SnapshotBase
```

#### `SnapshotBaseFromNullable`

Wraps a borrowed native SnapshotBase that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SnapshotBase.

```foundation
fn SnapshotBaseFromNullable(pointer *void) SnapshotBase
```

#### `SnapshotBaseFromOptional`

Wraps a native SnapshotBase that may be null.

SAFETY: the pointer must be null or a live SnapshotBase.

```foundation
fn SnapshotBaseFromOptional(pointer *void, full bool) Option<SnapshotBase>
```

#### `SnapshotBaseType`

Returns the registered type of SnapshotBase.

```foundation
fn SnapshotBaseType() usize
```

#### `SubpixelLayoutFrom`

Returns the SubpixelLayout for a native value.

```foundation
fn SubpixelLayoutFrom(value i32) SubpixelLayout
```

#### `SubpixelLayoutValue`

Returns the native value of a SubpixelLayout.

```foundation
fn SubpixelLayoutValue(value SubpixelLayout) i32
```

#### `SurfaceEdgeFrom`

Returns the SurfaceEdge for a native value.

```foundation
fn SurfaceEdgeFrom(value i32) SurfaceEdge
```

#### `SurfaceEdgeValue`

Returns the native value of a SurfaceEdge.

```foundation
fn SurfaceEdgeValue(value SurfaceEdge) i32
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

#### `SurfaceType`

Returns the registered type of Surface.

```foundation
fn SurfaceType() usize
```

#### `TextProvider`

Offers UTF-8 bytes under the supplied MIME type.

```foundation
fn TextProvider(mime String, value String) Option<ContentProvider>
```

#### `TextureDownloadBytes`

Copies the pixels of a texture in a format into a new buffer.

```foundation
fn TextureDownloadBytes(texture IsTexture, format MemoryFormat) Result<DownloadedPixels, Error>
```

#### `TextureDownloadInto`

Copies the pixels of a texture into memory in a format, row by row.

SAFETY: the destination must hold height rows of stride bytes.

```foundation
fn TextureDownloadInto(texture IsTexture, format MemoryFormat, destination *u8, stride u64) void
```

#### `TextureDownloaderFrom`

Wraps a native TextureDownloader, taking its reference when full.

SAFETY: the pointer must be a live TextureDownloader instance.

```foundation
fn TextureDownloaderFrom(pointer *void, full bool) TextureDownloader
```

#### `TextureDownloaderFromNullable`

Wraps a borrowed native TextureDownloader that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TextureDownloader.

```foundation
fn TextureDownloaderFromNullable(pointer *void) TextureDownloader
```

#### `TextureDownloaderFromOptional`

Wraps a native TextureDownloader that may be null.

SAFETY: the pointer must be null or a live TextureDownloader.

```foundation
fn TextureDownloaderFromOptional(pointer *void, full bool) Option<TextureDownloader>
```

#### `TextureDownloaderType`

Returns the registered type of TextureDownloader.

```foundation
fn TextureDownloaderType() usize
```

#### `TextureErrorFrom`

Returns the TextureError for a native value.

```foundation
fn TextureErrorFrom(value i32) TextureError
```

#### `TextureErrorValue`

Returns the native value of a TextureError.

```foundation
fn TextureErrorValue(value TextureError) i32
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

#### `TextureSaveToPngBytes`

Encodes a texture as a PNG file held in memory.

```foundation
fn TextureSaveToPngBytes(texture IsTexture) Result<own Bytes, Error>
```

#### `TextureToSurface`

Copies the pixels of a texture into a new cairo image surface, to scale
or paint it with cairo.

```foundation
fn TextureToSurface(texture IsTexture) Result<own Surface, Error>
```

#### `TextureType`

Returns the registered type of Texture.

```foundation
fn TextureType() usize
```

#### `TitlebarGestureFrom`

Returns the TitlebarGesture for a native value.

```foundation
fn TitlebarGestureFrom(value i32) TitlebarGesture
```

#### `TitlebarGestureValue`

Returns the native value of a TitlebarGesture.

```foundation
fn TitlebarGestureValue(value TitlebarGesture) i32
```

#### `ToplevelCapabilitiesEdgeConstraints`

The EdgeConstraints flag of ToplevelCapabilities.

```foundation
fn ToplevelCapabilitiesEdgeConstraints() u32
```

#### `ToplevelCapabilitiesFullscreen`

The Fullscreen flag of ToplevelCapabilities.

```foundation
fn ToplevelCapabilitiesFullscreen() u32
```

#### `ToplevelCapabilitiesInhibitShortcuts`

The InhibitShortcuts flag of ToplevelCapabilities.

```foundation
fn ToplevelCapabilitiesInhibitShortcuts() u32
```

#### `ToplevelCapabilitiesLower`

The Lower flag of ToplevelCapabilities.

```foundation
fn ToplevelCapabilitiesLower() u32
```

#### `ToplevelCapabilitiesMaximize`

The Maximize flag of ToplevelCapabilities.

```foundation
fn ToplevelCapabilitiesMaximize() u32
```

#### `ToplevelCapabilitiesMinimize`

The Minimize flag of ToplevelCapabilities.

```foundation
fn ToplevelCapabilitiesMinimize() u32
```

#### `ToplevelCapabilitiesTitlebarGestures`

The TitlebarGestures flag of ToplevelCapabilities.

```foundation
fn ToplevelCapabilitiesTitlebarGestures() u32
```

#### `ToplevelCapabilitiesWindowMenu`

The WindowMenu flag of ToplevelCapabilities.

```foundation
fn ToplevelCapabilitiesWindowMenu() u32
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

#### `ToplevelLayoutFrom`

Wraps a native ToplevelLayout, taking its reference when full.

SAFETY: the pointer must be a live ToplevelLayout instance.

```foundation
fn ToplevelLayoutFrom(pointer *void, full bool) ToplevelLayout
```

#### `ToplevelLayoutFromNullable`

Wraps a borrowed native ToplevelLayout that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ToplevelLayout.

```foundation
fn ToplevelLayoutFromNullable(pointer *void) ToplevelLayout
```

#### `ToplevelLayoutFromOptional`

Wraps a native ToplevelLayout that may be null.

SAFETY: the pointer must be null or a live ToplevelLayout.

```foundation
fn ToplevelLayoutFromOptional(pointer *void, full bool) Option<ToplevelLayout>
```

#### `ToplevelLayoutType`

Returns the registered type of ToplevelLayout.

```foundation
fn ToplevelLayoutType() usize
```

#### `ToplevelStateAbove`

The Above flag of ToplevelState.

```foundation
fn ToplevelStateAbove() u32
```

#### `ToplevelStateBelow`

The Below flag of ToplevelState.

```foundation
fn ToplevelStateBelow() u32
```

#### `ToplevelStateBottomResizable`

The BottomResizable flag of ToplevelState.

```foundation
fn ToplevelStateBottomResizable() u32
```

#### `ToplevelStateBottomTiled`

The BottomTiled flag of ToplevelState.

```foundation
fn ToplevelStateBottomTiled() u32
```

#### `ToplevelStateFocused`

The Focused flag of ToplevelState.

```foundation
fn ToplevelStateFocused() u32
```

#### `ToplevelStateFullscreen`

The Fullscreen flag of ToplevelState.

```foundation
fn ToplevelStateFullscreen() u32
```

#### `ToplevelStateLeftResizable`

The LeftResizable flag of ToplevelState.

```foundation
fn ToplevelStateLeftResizable() u32
```

#### `ToplevelStateLeftTiled`

The LeftTiled flag of ToplevelState.

```foundation
fn ToplevelStateLeftTiled() u32
```

#### `ToplevelStateMaximized`

The Maximized flag of ToplevelState.

```foundation
fn ToplevelStateMaximized() u32
```

#### `ToplevelStateMinimized`

The Minimized flag of ToplevelState.

```foundation
fn ToplevelStateMinimized() u32
```

#### `ToplevelStateRightResizable`

The RightResizable flag of ToplevelState.

```foundation
fn ToplevelStateRightResizable() u32
```

#### `ToplevelStateRightTiled`

The RightTiled flag of ToplevelState.

```foundation
fn ToplevelStateRightTiled() u32
```

#### `ToplevelStateSticky`

The Sticky flag of ToplevelState.

```foundation
fn ToplevelStateSticky() u32
```

#### `ToplevelStateSuspended`

The Suspended flag of ToplevelState.

```foundation
fn ToplevelStateSuspended() u32
```

#### `ToplevelStateTiled`

The Tiled flag of ToplevelState.

```foundation
fn ToplevelStateTiled() u32
```

#### `ToplevelStateTopResizable`

The TopResizable flag of ToplevelState.

```foundation
fn ToplevelStateTopResizable() u32
```

#### `ToplevelStateTopTiled`

The TopTiled flag of ToplevelState.

```foundation
fn ToplevelStateTopTiled() u32
```

#### `ToplevelType`

Returns the registered type of Toplevel.

```foundation
fn ToplevelType() usize
```

#### `TouchEventFrom`

Wraps a native TouchEvent, taking its reference when full.

SAFETY: the pointer must be a live TouchEvent instance.

```foundation
fn TouchEventFrom(pointer *void, full bool) TouchEvent
```

#### `TouchEventFromNullable`

Wraps a borrowed native TouchEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TouchEvent.

```foundation
fn TouchEventFromNullable(pointer *void) TouchEvent
```

#### `TouchEventFromOptional`

Wraps a native TouchEvent that may be null.

SAFETY: the pointer must be null or a live TouchEvent.

```foundation
fn TouchEventFromOptional(pointer *void, full bool) Option<TouchEvent>
```

#### `TouchEventType`

Returns the registered type of TouchEvent.

```foundation
fn TouchEventType() usize
```

#### `TouchpadEventFrom`

Wraps a native TouchpadEvent, taking its reference when full.

SAFETY: the pointer must be a live TouchpadEvent instance.

```foundation
fn TouchpadEventFrom(pointer *void, full bool) TouchpadEvent
```

#### `TouchpadEventFromNullable`

Wraps a borrowed native TouchpadEvent that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TouchpadEvent.

```foundation
fn TouchpadEventFromNullable(pointer *void) TouchpadEvent
```

#### `TouchpadEventFromOptional`

Wraps a native TouchpadEvent that may be null.

SAFETY: the pointer must be null or a live TouchpadEvent.

```foundation
fn TouchpadEventFromOptional(pointer *void, full bool) Option<TouchpadEvent>
```

#### `TouchpadEventType`

Returns the registered type of TouchpadEvent.

```foundation
fn TouchpadEventType() usize
```

#### `TouchpadGesturePhaseFrom`

Returns the TouchpadGesturePhase for a native value.

```foundation
fn TouchpadGesturePhaseFrom(value i32) TouchpadGesturePhase
```

#### `TouchpadGesturePhaseValue`

Returns the native value of a TouchpadGesturePhase.

```foundation
fn TouchpadGesturePhaseValue(value TouchpadGesturePhase) i32
```

#### `UnicodeToKeyval`

Converts from a Unicode character to a key symbol.

```foundation
fn UnicodeToKeyval(wc u32) u32
```

#### `VulkanErrorFrom`

Returns the VulkanError for a native value.

```foundation
fn VulkanErrorFrom(value i32) VulkanError
```

#### `VulkanErrorValue`

Returns the native value of a VulkanError.

```foundation
fn VulkanErrorValue(value VulkanError) i32
```

#### `WaylandSurfaceSetBackgroundEffect`

Queues the material for the next surface update.

```foundation
fn WaylandSurfaceSetBackgroundEffect(surface IsSurface, mode BackgroundEffect, region Option<Rectangle>, strength u32) bool
```

#### `WaylandSurfaceSetBackgroundEffectCornerRadius`

Queues the corner radius used by refractive materials for the next surface
update.

```foundation
fn WaylandSurfaceSetBackgroundEffectCornerRadius(surface IsSurface, radius u32) bool
```

#### `WaylandSurfaceSetBackgroundEffectRegion`

Copies the region and queues the material for the next surface update.

```foundation
fn WaylandSurfaceSetBackgroundEffectRegion(surface IsSurface, mode BackgroundEffect, region IsRegion, strength u32) bool
```
