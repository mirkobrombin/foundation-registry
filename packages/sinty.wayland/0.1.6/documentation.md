# Foundation API Reference

## Package `sinty.wayland`

### Types

#### `CardRect`

Card geometry in logical pixels.

```foundation
struct CardRect
```

Fields:

- `X f64`

  Left edge.
- `Y f64`

  Top edge.
- `Width f64`

  Horizontal extent.
- `Height f64`

  Vertical extent.
- `Radius f64`

  Corner radius.

#### `IdleHandler`

Receives idle and resume notifications for a group of watches.

```foundation
struct IdleHandler
```

#### `InputContext`

The state committed by a text input client.

```foundation
struct InputContext
```

Fields:

- `Active bool`

  Whether a text input is focused.
- `Surrounding String`

  Text around the insertion point.
- `Cursor u32`

  Byte offset in Surrounding.
- `Purpose u32`

  Content purpose requested by the client.
- `Hints u32`

  Content hint flags requested by the client.

#### `InputKey`

A physical key resolved against the compositor's current XKB state.

```foundation
struct InputKey
```

Fields:

- `Code u32`

  Evdev key code.
- `Symbol u32`

  XKB keysym for the current layout.
- `Text String`

  Text produced by the key, if any.
- `Pressed bool`

  True on press and false on release.
- `Modifiers u32`

  Active Shift, Control, Alt and Super bits.

#### `MotionCard`

A compositor card retained by the gesture until its animation finishes.

```foundation
struct MotionCard
```

##### Methods

###### `Active`

Reports whether the compositor still owns the animation.

```foundation
fn Active(self) bool
```

###### `Close`

Frees the card at once, landed or not; it never reports landing.

```foundation
fn Close(self) void
```

###### `Land`

Finishes the gesture at the supplied position and velocity.

```foundation
fn Land(self, hide bool, rect CardRect, vx f64, vy f64) void
```

###### `OnLanded`

Runs when the compositor finishes placing the card.

```foundation
fn OnLanded(self, $done fn() void) void
```

###### `Place`

Updates the drag rectangle without releasing the card.

```foundation
fn Place(self, rect CardRect) void
```

#### `Projection`

A named output on a projection session.

```foundation
struct Projection
```

##### Methods

###### `Frame`

Commits the current touch frame.

```foundation
fn Frame(self) void
```

###### `Key`

Delivers one key transition.

```foundation
fn Key(self, code u32, pressed bool) void
```

###### `MapTouch`

Maps the touch device to this projection.

```foundation
fn MapTouch(self, device String) void
```

###### `Release`

Removes this output and releases the native proxy.

```foundation
fn Release(self) void
```

###### `SetMode`

Applies a new size and refresh rate.

```foundation
fn SetMode(self, width i32, height i32, refresh i32) bool
```

###### `Touch`

Appends one contact to the current frame.

```foundation
fn Touch(self, actionName u32, id i32, x i32, y i32) void
```

#### `ProjectionOutput`

The output name and size accepted by the compositor.

```foundation
struct ProjectionOutput
```

Fields:

- `Name String`

  Connector assigned by the compositor.
- `Width i32`

  Output width in pixels.
- `Height i32`

  Output height in pixels.

#### `StageState`

Persistent stage membership reported by the compositor.

```foundation
struct StageState
```

Fields:

- `Group u32`

  Zero for an ungrouped window.
- `Hidden bool`

  Whether the stage has hidden this window.

#### `WindowState`

Geometry and presentation state from the same compositor reply.

```foundation
struct WindowState
```

Fields:

- `Bounds Rectangle`

  Compositor coordinates.
- `Connector String`

  Output connector, if known.
- `Maximized bool`

  Whether the window occupies its work area.
- `Fullscreen bool`

  Whether the window covers the whole output.

### Functions

#### `ActivateWindow`

Activates a tracked window.

```foundation
fn ActivateWindow(key String) void
```

#### `ActivateWorkspace`

Activates a workspace that is still in the live workspace map.

```foundation
fn ActivateWorkspace(receiver Cancellable, key String) void
```

#### `ActiveOutputs`

Returns the current output event receiver when the desktop is active.

```foundation
fn ActiveOutputs() Option<Cancellable>
```

#### `ActiveReceiver`

Checks callback identity before accessing the event receiver.

SAFETY: compare callback data on the desktop thread. This check
neither reads the pointed-to memory nor retains the receiver.

```foundation
fn ActiveReceiver(data *void) bool
```

#### `ActiveXwaylandWindow`

Returns the active XWayland window, or zero when none has focus.

```foundation
fn ActiveXwaylandWindow() u32
```

#### `AddOutputHead`

Applies the output event to the attached display manager.

SAFETY: pass a live head handle on the display thread.

```foundation
fn AddOutputHead(head *void) void
```

#### `AddOutputMode`

Applies the output event to the attached display manager.

SAFETY: pass a live head handle on the display thread.

```foundation
fn AddOutputMode(head *void, width i32, height i32, refresh i32, preferred i32) void
```

#### `AnnounceLaunch`

Announces an application launch before the new toplevel is mapped.

```foundation
fn AnnounceLaunch(screen Display, appId String) void
```

#### `AttachClipboardBytes`

Keeps a clipboard payload alive until its event has been consumed.

```foundation
fn AttachClipboardBytes(event Cancellable, value NativeBytes) void
```

#### `AttachOutputs`

Registers the output event receiver for the desktop thread.

```foundation
fn AttachOutputs(receiver Cancellable) void
```

#### `AttachTracking`

Sets the window event receiver until StopTracking on the same thread.

```foundation
fn AttachTracking(receiver Cancellable) void
```

#### `BeginOutputs`

Begins an output transaction for the advertised serial.

```foundation
fn BeginOutputs(serial u32) void
```

#### `CanAnimate`

Reports whether the compositor supports animated placement.

```foundation
fn CanAnimate() bool
```

#### `CanTile`

Reports whether a live toplevel can participate in tiling.

```foundation
fn CanTile(key String) bool
```

#### `CancelPreview`

Cancels a pending capture when the widget leaves the switcher.

```foundation
fn CancelPreview(owner Box) void
```

#### `CapturePreview`

Requests one frame, optionally bound to a switcher item's lifetime.

```foundation
fn CapturePreview(key String, owner Option<Box>, $ready fn(Option<Texture>) void) void
```

#### `CardsAvailable`

Reports whether the display supports interactive window cards.

```foundation
fn CardsAvailable() bool
```

#### `ClearDropTarget`

Clears the current drop rectangle.

```foundation
fn ClearDropTarget() void
```

#### `ClearIconRects`

Removes all icon destinations for a hidden surface.

```foundation
fn ClearIconRects(surface Surface) void
```

#### `ClickPointer`

Sends a press and release for a Linux button code.

```foundation
fn ClickPointer(button u32) void
```

#### `CloseProgress`

Sets the compositor close gesture progress of a live window.

```foundation
fn CloseProgress(key String, amount f64) void
```

#### `CloseWindow`

Asks a tracked window to close.

```foundation
fn CloseWindow(key String) void
```

#### `ConfigureOutput`

Applies a mode only to a currently advertised output.

```foundation
fn ConfigureOutput(key String, enabled i32, x i32, y i32, scale f64, transform i32, width i32, height i32, refresh i32, adaptive i32) void
```

#### `ConfigurePulse`

Sets the trigger and the input sources for gesture recognition.

```foundation
fn ConfigurePulse(enabled bool, trigger u32, sources u32) void
```

#### `CreateProjection`

Creates a projection and binds its lifetime to the session.

```foundation
fn CreateProjection(session Cancellable, name String, width i32, height i32, refresh i32, factor String) Option<ProjectionOutput>
```

#### `CreateWorkspace`

Requests a workspace on the active connection.

```foundation
fn CreateWorkspace(receiver Cancellable, name String) void
```

#### `DetachOutputs`

Detaches only the receiver that is still registered.

```foundation
fn DetachOutputs(receiver Cancellable) void
```

#### `DetachTiled`

Detaches a window when a tiled drag becomes floating.

```foundation
fn DetachTiled(key String) void
```

#### `EnableSnapping`

Toggles interactive snapping.

```foundation
fn EnableSnapping(enabled bool) void
```

#### `FadeWindows`

Requests the version 3 window fade and returns whether the request was sent.

```foundation
fn FadeWindows(screen Display, faded bool, duration u32) bool
```

#### `FindCard`

Retrieves a card previously attached to this gesture.

```foundation
fn FindCard(state Object, slot String) MotionCard
```

#### `FindProjection`

Returns a reference to a named output until its lease is released.

```foundation
fn FindProjection(session Cancellable, name String) Option<Projection>
```

#### `FinishKeyHold`

Tells the compositor the shell is done with the current hold.

```foundation
fn FinishKeyHold() void
```

#### `FinishOutputs`

Submits the pending configuration.

```foundation
fn FinishOutputs() void
```

#### `ForwardInputKey`

Forwards unhandled presses and matches releases to forwarded presses.

```foundation
fn ForwardInputKey(code u32, pressed bool, handled bool) void
```

#### `GeometryUpdates`

Enables window geometry events when supported.

```foundation
fn GeometryUpdates(enabled bool) bool
```

#### `Globals`

Lists the global interfaces advertised on the display.

```foundation
fn Globals() String
```

#### `GrabInputMethod`

Requests the keyboard grab while this text input is active.

```foundation
fn GrabInputMethod(want bool) void
```

#### `HasProjection`

Reports whether the session holds a named output.

```foundation
fn HasProjection(session Cancellable, name String) bool
```

#### `HideInputPopup`

Hides the input method's candidate list.

```foundation
fn HideInputPopup() void
```

#### `IdleInputOnlySupported`

Tells whether idle can be measured from input alone, ignoring the
windows that keep the session awake.

```foundation
fn IdleInputOnlySupported() bool
```

#### `IdleNotifyInit`

Binds ext-idle-notify-v1 on the shell's display; false when the
compositor does not offer it.

```foundation
fn IdleNotifyInit() bool
```

#### `IdleUnwatch`

Removes the watch with an id.

```foundation
fn IdleUnwatch(id i32) void
```

#### `IdleWatch`

Reports through the handler when the session has been idle for a
timeout, replacing the watch with the same id.

```foundation
fn IdleWatch(id i32, timeoutMs u32, inputOnly bool, handler IdleHandler) void
```

#### `IdleWatchOn`

Reports through the handler kept on an object when the session has been
idle for a timeout, replacing the watch with the same id.

SAFETY: the pointer must be a live GObject.

```foundation
fn IdleWatchOn(instance *void, key String, id i32, timeoutMs u32, inputOnly bool) void
```

#### `InputSymbolUnicode`

Converts an XKB symbol to a Unicode scalar, or zero when it has none.

```foundation
fn InputSymbolUnicode(symbol u32) u32
```

#### `IsWindow`

Reports whether the compositor still tracks the given window.

```foundation
fn IsWindow(key String) bool
```

#### `KeepIdleHandler`

Hands a handler to an object: it lasts until the object dies, and
IdleWatchOn reports to it.

SAFETY: the pointer must be a live GObject.

```foundation
fn KeepIdleHandler(instance *void, key String, $handler own IdleHandler) void
```

#### `KeyboardLabel`

Returns the printable character at the requested shift level.

```foundation
fn KeyboardLabel(code u32, shifted bool) String
```

#### `LayoutArea`

Returns the usable area of the combined desktop.

```foundation
fn LayoutArea() Option<Rectangle>
```

#### `ListenSnap`

Registers a listener for the lifetime of the desktop application.

SAFETY: the bridge stores the callback and borrows the application
pointer. Use a static callback that checks the current application
before accessing it. Treat the window handle as a borrowed identity.

```foundation
fn ListenSnap(app Application, callback extern c fn(i32, *void, u32, i32, i32, i32, i32, i32, i32, i32, i32, *void) void) bool
```

#### `Maximize`

Maximizes or restores a tracked window.

```foundation
fn Maximize(key String, value bool) void
```

#### `Minimize`

Minimizes or restores a tracked window.

```foundation
fn Minimize(key String, value bool) void
```

#### `MovePointer`

Moves the virtual pointer by a relative offset.

```foundation
fn MovePointer(x f64, y f64) void
```

#### `MoveWindow`

Moves a tracked window to a workspace by index.

```foundation
fn MoveWindow(key String, index u32) void
```

#### `NewIdleHandler`

Makes the handler that idle watches report to.

```foundation
fn NewIdleHandler($handler fn(i32, bool) void) own IdleHandler
```

#### `NightTemperature`

Applies the color temperature, with zero restoring the output defaults.

```foundation
fn NightTemperature(kelvin i32) void
```

#### `OutputArea`

Returns the usable area of the indexed output.

```foundation
fn OutputArea(index i32) Option<Rectangle>
```

#### `OutputCount`

Counts the work areas announced by the compositor.

```foundation
fn OutputCount() i32
```

#### `OutputPowerSetOn`

Powers the outputs on or off.

```foundation
fn OutputPowerSetOn(on bool) void
```

#### `OutputPowerSupported`

Tells whether the outputs can be powered off.

```foundation
fn OutputPowerSupported() bool
```

#### `OwnsInputMethod`

Returns whether this session owns the input method.

SAFETY: pass the session identity on the display thread. The check
compares addresses without dereferencing or retaining the pointer.

```foundation
fn OwnsInputMethod(owner *void) bool
```

#### `PasteClipboard`

Requests the standard paste shortcut through the virtual keyboard.

```foundation
fn PasteClipboard() bool
```

#### `PickerArea`

Sets the picker region in compositor coordinates.

```foundation
fn PickerArea(x i32, y i32, width i32, height i32) void
```

#### `PictureInPicture`

Requests picture in picture for a tracked window.

```foundation
fn PictureInPicture(key String) bool
```

#### `PlaceWindow`

Changes the bounds of a tracked window.

```foundation
fn PlaceWindow(key String, rect Rectangle, animated bool) void
```

#### `PressKeyboardKey`

Presses and releases one key with the selected modifiers.

```foundation
fn PressKeyboardKey(code u32, modifiers u32) void
```

#### `PressKeyboardSymbol`

Looks up the unshifted symbol before trying the shifted level.

```foundation
fn PressKeyboardSymbol(symbol u32, modifiers u32) bool
```

#### `PreviewZone`

Shows the current zone or clears it when the picker closes.

```foundation
fn PreviewZone(x i32, y i32, width i32, height i32, visible bool) void
```

#### `ProjectionAvailable`

Reports whether the compositor exposes the projection manager.

```foundation
fn ProjectionAvailable() bool
```

#### `ReadWindow`

Queries a live window and releases the reply's connector string.

```foundation
fn ReadWindow(key String) Option<WindowState>
```

#### `RemoveOutputHead`

Applies the output event to the attached display manager.

SAFETY: pass a live head handle on the display thread.

```foundation
fn RemoveOutputHead(head *void) void
```

#### `ReplaceInputText`

Replaces the given byte range around the caret.

```foundation
fn ReplaceInputText(left u32, right u32, value String) void
```

#### `RequestCursorPosition`

Requests the next position from the compositor.

```foundation
fn RequestCursorPosition() bool
```

#### `ScrollPointer`

Sends relative scroll distances to the seat.

```foundation
fn ScrollPointer(x f64, y f64) void
```

#### `SetBrightness`

Remembers a connector's level across display hotplug.

```foundation
fn SetBrightness(connector String, fraction f64) void
```

#### `SetClipboard`

Makes an immutable payload available as the current selection.

```foundation
fn SetClipboard(mime String, value NativeBytes) bool
```

#### `SetIconRect`

Reports the icon in surface coordinates. Zero size removes a previous target.

```foundation
fn SetIconRect(surface Surface, appId String, rect Rectangle) bool
```

#### `SetKeyHoldDelay`

Sets the compositor's hold threshold in milliseconds, or zero to disable.

```foundation
fn SetKeyHoldDelay(delay u32) void
```

#### `SetKeyboardLayout`

Selects the keymap for the on-screen keyboard.

```foundation
fn SetKeyboardLayout(layout String, variant String) bool
```

#### `SetMaxRate`

Limits the output frame rate until reset to zero or the monitor is removed.

```foundation
fn SetMaxRate(monitor Monitor, rate u32) bool
```

#### `SetPreedit`

Updates the composition preview in the focused field.

```foundation
fn SetPreedit(value String, first i32, last i32) void
```

#### `SetScrolling`

Switches the compositor's scrolling layout.

```foundation
fn SetScrolling(enabled bool) void
```

#### `SetStageGroup`

Changes the group of a tracked window.

```foundation
fn SetStageGroup(key String, group u32) void
```

#### `SetStageVisibility`

Animates a window to or from the strip rectangle.

```foundation
fn SetStageVisibility(key String, visible bool, bounds Rectangle) void
```

#### `SetTiled`

Marks a tracked toplevel as managed by the tiler.

```foundation
fn SetTiled(key String, tiled bool) void
```

#### `SetTypingLayout`

Prefer the user layout for shortcuts and modifiers.

```foundation
fn SetTypingLayout(layout String, variant String) void
```

#### `ShowDropTarget`

Shows the current drop rectangle.

```foundation
fn ShowDropTarget(rect Rectangle) void
```

#### `ShowInputPopup`

Copies the rendered candidate list into a Wayland popup.

```foundation
fn ShowInputPopup(surface Surface, scale i32) void
```

#### `ShowRegionPip`

Requests picture in picture for a region of the screen.

```foundation
fn ShowRegionPip(x i32, y i32, width i32, height i32) bool
```

#### `Snap`

Snaps a window to a compositor slot.

```foundation
fn Snap(key String, slot u32) void
```

#### `SnapZone`

Places a window in a zone expressed in thousandths of the output area.

```foundation
fn SnapZone(key String, centerX i32, centerY i32, x i32, y i32, width i32, height i32) void
```

#### `StageAvailable`

Reports whether the compositor advertises stage management.

```foundation
fn StageAvailable() bool
```

#### `StageWindow`

Reads a tracked window's group and visibility in one roundtrip.

```foundation
fn StageWindow(key String) StageState
```

#### `StartBrightness`

Binds software dimming on the active Wayland display.

```foundation
fn StartBrightness($reset fn() void) bool
```

#### `StartCard`

Attaches a new card to the gesture, retaining it until completion.

```foundation
fn StartCard(state Object, slot String, key String) MotionCard
```

#### `StartInputMethod`

Starts the input method and retains its callbacks until it is stopped.

```foundation
fn StartInputMethod(session Cancellable, $key fn(InputKey) bool, $context fn(InputContext) void, $click fn(f64, f64) void) bool
```

#### `StopClipboard`

Discards pending transfers and stops watching the selection.

```foundation
fn StopClipboard(session Cancellable) void
```

#### `StopCursorPosition`

Releases this request's cursor listener.

```foundation
fn StopCursorPosition(session Cancellable) void
```

#### `StopInputMethod`

Releases the grab, popup, and callbacks for this session.

```foundation
fn StopInputMethod(session Cancellable) void
```

#### `StopKeyHold`

Disables hold notifications for this session.

```foundation
fn StopKeyHold(session Cancellable) void
```

#### `StopPulse`

Removes this session's callbacks and disables gesture reporting.

```foundation
fn StopPulse(session Cancellable) void
```

#### `StopResume`

Detaches the session from resume notifications.

```foundation
fn StopResume(receiver Cancellable) void
```

#### `StopTracking`

Ends dispatch to the owner before it is released.

```foundation
fn StopTracking(receiver Cancellable) void
```

#### `SurfaceSetInputPassthrough`

Lets pointer and touch input pass through a widget's surface to what is
underneath.

```foundation
fn SurfaceSetInputPassthrough(widget IsWidget) void
```

#### `TapInputKey`

Forwards a complete keystroke to the active client.

```foundation
fn TapInputKey(code u32) void
```

#### `ToggleDesktopReveal`

Toggles the compositor's desktop view.

```foundation
fn ToggleDesktopReveal() void
```

#### `TrackGestures`

Enables desktop gestures on the active receiver.

```foundation
fn TrackGestures(receiver Cancellable) void
```

#### `TrackTiling`

Enables tiling interaction events on the active receiver.

```foundation
fn TrackTiling(receiver Cancellable) void
```

#### `TrackWindows`

Registers window and workspace listeners before the initial roundtrip.

SAFETY: keep the receiver alive until StopTracking on the desktop
thread. Use static callbacks that check ActiveReceiver before accessing
the receiver. Window and workspace handles are borrowed. Copy any text
needed after the callback returns.

```foundation
fn TrackWindows(receiver Cancellable, opened extern c fn(*void, *const u8, *void) void, closed extern c fn(*void, *void) void, focused extern c fn(*void, *void) void, titled extern c fn(*void, *const u8, *void) void, changed extern c fn(*void, i32, i32, i32, *void) void, workspaceOpened extern c fn(*void, *const u8, *void) void, workspaceClosed extern c fn(*void, *void) void, workspaceChanged extern c fn(*void, u32, *void) void, outputChanged extern c fn(*void, *void) void, geometryChanged extern c fn(*void, *void) void) void
```

#### `Tracking`

Reports whether this receiver still owns the active callbacks.

```foundation
fn Tracking(receiver Cancellable) bool
```

#### `TrimPreviews`

Releases idle buffers on the display thread.

```foundation
fn TrimPreviews() void
```

#### `TypeText`

Queues Unicode text for the default seat on the display's main loop.

```foundation
fn TypeText(value String) void
```

#### `UpdateOutputHead`

Applies the output event to the attached display manager.

SAFETY: pass a live head handle on the display thread.
Both strings must remain null-terminated during the call.

```foundation
fn UpdateOutputHead(head *void, name *const u8, description *const u8, physicalWidth i32, physicalHeight i32, x i32, y i32, transform i32, scale f64, enabled i32) void
```

#### `WatchClipboard`

Watches non-sensitive clipboard selections on the default seat.

```foundation
fn WatchClipboard(session Cancellable, $handler fn(String, NativeBytes) void) bool
```

#### `WatchCursorPosition`

Replaces the default seat's cursor position listener.

```foundation
fn WatchCursorPosition(session Cancellable, $handler fn(i32, i32) void) void
```

#### `WatchKeyHold`

Reports whether a hold started or ended and whether it was cancelled.

```foundation
fn WatchKeyHold(session Cancellable, $handler fn(bool, bool) void) bool
```

#### `WatchPulse`

Registers the default seat's gesture callbacks.

```foundation
fn WatchPulse(session Cancellable, $begin fn(u32) void, $motion fn(f64, f64) void, $end fn(u32) void) bool
```

#### `WatchResume`

Routes resume requests to the current session.

```foundation
fn WatchResume(receiver Cancellable) void
```

#### `WindowArea`

Returns the usable area of the window output.

```foundation
fn WindowArea(key String) Option<Rectangle>
```

#### `WindowMonitor`

Returns the monitor of a tracked window.

```foundation
fn WindowMonitor(key String) Option<Monitor>
```

#### `WindowPid`

Returns the process reported for a tracked window, or zero.

```foundation
fn WindowPid(key String) i32
```

#### `WorkspaceConnector`

Returns the output associated with the workspace.

```foundation
fn WorkspaceConnector(key String) String
```

#### `WorkspaceGroup`

Returns the workspace group identifier for comparison across outputs.

```foundation
fn WorkspaceGroup(key String) String
```

#### `XwaylandIcon`

Reads the icon of an Xwayland window by application id and title.

```foundation
fn XwaylandIcon(id String, title String) Option<Texture>
```
