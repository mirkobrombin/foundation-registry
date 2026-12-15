# Foundation API Reference

## Package `sinty`

### Types

#### `AboutInfo`

Holds what the About dialog shows. Empty fields are left out.

```foundation
struct AboutInfo
```

Fields:

- `Name String`

  Holds the human-readable application name.
- `Icon String`

  Holds the icon name of the application.
- `Version String`

  Holds the version, such as "1.0.0".
- `Description String`

  Holds a one-line description of the application.
- `Website String`

  Holds the project website URI.
- `License String`

  Holds the human-readable license name.
- `Credits String`

  Holds a credits line, such as data providers.

#### `ActionRow`

Holds a row with a title, an optional subtitle and suffix widgets.

```foundation
struct ActionRow
```

Fields:

- `Row ListBoxRow`

  Holds the list row.

##### Methods

###### `Activate`

Runs the activation handlers.

```foundation
fn Activate(self) void
```

###### `AddPrefix`

Adds a widget before the icon and the labels.

```foundation
fn AddPrefix(self, widget IsWidget) void
```

###### `AddSuffix`

Adds a widget at the end of the row.

```foundation
fn AddSuffix(self, widget IsWidget) void
```

###### `OnActivated`

Calls a handler when the row is clicked outside its controls, or
activated with the keyboard.

```foundation
fn OnActivated(self, $handler fn() void) void
```

###### `PrependSuffix`

Adds a widget before the other suffix widgets.

```foundation
fn PrependSuffix(self, widget IsWidget) void
```

###### `SetIconName`

Shows an icon before the labels, replacing the one shown before.

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetSubtitle`

Changes the subtitle, adding its label the first time it is not
empty.

```foundation
fn SetSubtitle(self, subtitle String) void
```

###### `SetTitle`

Changes the title.

```foundation
fn SetTitle(self, title String) void
```

###### `Subtitle`

Returns the subtitle, or empty.

```foundation
fn Subtitle(self) String
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

#### `AdaptiveBin`

Holds a child built for the form factor of its window, and builds it
again when the window moves to a form factor of another kind.

```foundation
struct AdaptiveBin
```

Fields:

- `Widget Widget`

  Holds the bin.

##### Methods

###### `Kind`

Returns the form factor the child was built for.

```foundation
fn Kind(self) FormFactorKind
```

###### `Rebuild`

Builds the child again for the current form factor.

```foundation
fn Rebuild(self) void
```

#### `AgentCall`

Holds one call from the system agent, read with AgentCallOf.

```foundation
struct AgentCall
```

Fields:

- `Call Call`

  Holds the call to answer.
- `Method String`

  Names the method: ListIntents, Context or Invoke.
- `Intent String`

  Names the intent invoked.
- `Arguments String`

  Holds the arguments of the intent as a JSON object.

#### `AnchoredDrag`

Measures a drag in surface coordinates, so the travel stays right while
the dragged surface itself moves under the pointer.

```foundation
struct AnchoredDrag
```

Fields:

- `Gesture GestureDrag`

  Holds the drag gesture it measures.

##### Methods

###### `TravelX`

Returns the horizontal travel since the drag began.

```foundation
fn TravelX(self) f64
```

###### `TravelY`

Returns the vertical travel since the drag began.

```foundation
fn TravelY(self) f64
```

#### `Animation`

Owns a reference to an animation driven by a widget's frame clock or by
the manual clock of Motion.

Progress comes from elapsed time, never from a frame count, so an
animation lasts the same at any refresh rate. Elapsed time follows the
duration scale and the manual clock of Motion. A playing animation keeps
itself alive until it finishes.

```foundation
struct Animation
```

##### Methods

###### `AddFrame`

Adds a keyframe at an offset from 0 to 1, reached with a curve.

```foundation
fn AddFrame(self, offset f64, value f64, curve Curve) void
```

###### `Delay`

Returns the delay in milliseconds.

```foundation
fn Delay(self) u32
```

###### `Drive`

Drives the animation with the frame clock of a widget; without one
it advances only with the manual clock or a fallback timer. The
animation does not keep the widget alive: it resets when the widget
is disposed.

```foundation
fn Drive(self, widget IsWidget) void
```

###### `Duration`

Returns the duration in milliseconds.

```foundation
fn Duration(self) u32
```

###### `Ease`

Returns the eased progress at a linear progress t.

```foundation
fn Ease(self, t f64) f64
```

###### `Elapsed`

Returns the milliseconds elapsed since the end of the delay.

```foundation
fn Elapsed(self) f64
```

###### `EstimatedDuration`

Returns the milliseconds a spring needs to settle.

```foundation
fn EstimatedDuration(self) f64
```

###### `From`

Returns the start value.

```foundation
fn From(self) f64
```

###### `IsPlaying`

Tells whether the animation is playing.

```foundation
fn IsPlaying(self) bool
```

###### `OnDone`

Runs a handler each time the animation reaches its final value.

```foundation
fn OnDone(self, $handler fn() void) void
```

###### `OnTick`

Runs a handler on every frame while playing.

```foundation
fn OnTick(self, $handler fn() void) void
```

###### `OnValue`

Sends the value to a receiver on every frame and once more at the
end. The receiver is dropped when the animation finishes or resets.

```foundation
fn OnValue(self, $sink fn(f64) void) void
```

###### `OverrideVelocity`

Replaces the velocity of a running spring, keeping its target.

```foundation
fn OverrideVelocity(self, velocity f64) void
```

###### `Pause`

Pauses at the current frame; Play resumes.

```foundation
fn Pause(self) void
```

###### `Play`

Starts or resumes playback; it does nothing while playing.

```foundation
fn Play(self) void
```

###### `Release`

Lets a tracked spring go towards a value with the measured velocity.

```foundation
fn Release(self, to f64) void
```

###### `ReleaseWith`

Lets a tracked spring go towards a value with a given velocity.

```foundation
fn ReleaseWith(self, to f64, velocity f64) void
```

###### `Reset`

Stops without reaching the end, forgetting the value receiver.

```foundation
fn Reset(self) void
```

###### `Retarget`

Sends a spring towards a new value from where it is, keeping its
velocity; it starts the spring if it is not playing.

```foundation
fn Retarget(self, to f64) void
```

###### `SetBezier`

Follows a CSS-style cubic bezier.

```foundation
fn SetBezier(self, x1 f64, y1 f64, x2 f64, y2 f64) void
```

###### `SetClamp`

Stops a spring the first time it crosses the final value.

```foundation
fn SetClamp(self, clamp bool) void
```

###### `SetCurrent`

Moves a spring to a value, keeping its velocity.

```foundation
fn SetCurrent(self, value f64) void
```

###### `SetCurve`

Follows one of the Motion curves.

```foundation
fn SetCurve(self, curve Curve) void
```

###### `SetDamping`

Sets the damping of a spring.

```foundation
fn SetDamping(self, value f64) void
```

###### `SetDelay`

Sets the delay in milliseconds before the first moving frame.

```foundation
fn SetDelay(self, milliseconds u32) void
```

###### `SetDuration`

Sets the duration in milliseconds of a timed or keyframe animation.

```foundation
fn SetDuration(self, milliseconds u32) void
```

###### `SetEasing`

Sets the easing of a timed animation.

```foundation
fn SetEasing(self, easing Easing) void
```

###### `SetEpsilon`

Sets how close to rest a spring must be to stop.

```foundation
fn SetEpsilon(self, value f64) void
```

###### `SetFrom`

Sets the start value.

```foundation
fn SetFrom(self, value f64) void
```

###### `SetInitialVelocity`

Sets the velocity a spring starts with.

```foundation
fn SetInitialVelocity(self, velocity f64) void
```

###### `SetMass`

Sets the mass of a spring.

```foundation
fn SetMass(self, value f64) void
```

###### `SetReducedMode`

Sets what the animation does while Reduced Motion is on.

```foundation
fn SetReducedMode(self, mode ReducedMode) void
```

###### `SetStiffness`

Sets the stiffness of a spring.

```foundation
fn SetStiffness(self, value f64) void
```

###### `SetTo`

Sets the final value.

```foundation
fn SetTo(self, value f64) void
```

###### `Share`

Returns another owner of the same animation.

```foundation
fn Share(self) Animation
```

###### `Skip`

Jumps to the final value and finishes.

```foundation
fn Skip(self) void
```

###### `State`

Returns the playback state.

```foundation
fn State(self) AnimationState
```

###### `To`

Returns the final value.

```foundation
fn To(self) f64
```

###### `Track`

Follows a value the user drives, such as a finger, measuring its
velocity for Release.

```foundation
fn Track(self, value f64) void
```

###### `TrackAt`

Follows a driven value sampled at a time in microseconds.

```foundation
fn TrackAt(self, time f64, value f64) void
```

###### `Tracking`

Tells whether Track is following a driven value.

```foundation
fn Tracking(self) bool
```

###### `UseSpring`

Uses the physics of a Motion spring.

```foundation
fn UseSpring(self, spring Spring) void
```

###### `Value`

Returns the current value.

```foundation
fn Value(self) f64
```

###### `ValueAt`

Returns the keyframe value at a progress t from 0 to 1.

```foundation
fn ValueAt(self, t f64) f64
```

###### `Velocity`

Returns the current velocity in units per second.

```foundation
fn Velocity(self) f64
```

#### `AnimationGroup`

Plays animations and other groups together or one after the other.

```foundation
struct AnimationGroup
```

##### Methods

###### `Add`

Adds an animation; a running parallel group starts it at once.

```foundation
fn Add(self, $child Animation) void
```

###### `AddGroup`

Adds a group as a child.

```foundation
fn AddGroup(self, $child AnimationGroup) void
```

###### `Delay`

Returns the delay in milliseconds.

```foundation
fn Delay(self) u32
```

###### `IsRunning`

Tells whether the group is playing.

```foundation
fn IsRunning(self) bool
```

###### `Len`

Returns the number of children.

```foundation
fn Len(self) u32
```

###### `Mode`

Tells whether the children play one after the other.

```foundation
fn Mode(self) GroupMode
```

###### `OnDone`

Runs a handler each time the group finishes.

```foundation
fn OnDone(self, $handler fn() void) void
```

###### `Play`

Starts the group; it keeps itself alive until it finishes.

```foundation
fn Play(self) void
```

###### `Reset`

Stops every child without finishing.

```foundation
fn Reset(self) void
```

###### `SetDelay`

Sets the delay before the group moves.

```foundation
fn SetDelay(self, milliseconds u32) void
```

###### `Share`

Returns another owner of the same group.

```foundation
fn Share(self) AnimationGroup
```

###### `Skip`

Jumps every child to its end.

```foundation
fn Skip(self) void
```

#### `AppAgent`

Describes what an application lets the system agent do in it.

```foundation
struct AppAgent
```

##### Methods

###### `AddIntent`

Adds an intent. The schema is a JSON schema of its arguments.

```foundation
fn AddIntent(&self, name String, description String, schema String, risk IntentRisk) void
```

###### `Admit`

Tells whether a call comes from the system agent; when it does
not, it is refused here and false comes back.

```foundation
fn Admit(self, call AgentCall) bool
```

###### `HandleBuiltin`

Runs the intents every app has, app_actions, app_action and
app_action_confirmed. Returns false for any other intent.

```foundation
fn HandleBuiltin(self, call AgentCall) bool
```

###### `ReplyContext`

Answers Context; extra is a JSON value about the app, or empty.

```foundation
fn ReplyContext(self, call AgentCall, extra String) void
```

###### `ReplyList`

Answers ListIntents.

```foundation
fn ReplyList(self, call AgentCall) void
```

#### `AppDialog`

Holds a dialog: a card with a centred title, a close button and
content, kept above its parent window.

```foundation
struct AppDialog
```

Fields:

- `Window Window`

  Holds the window.
- `Content Box`

  Holds the content of the card.

#### `AppLink`

An application to open, with the URI to hand it, or the Store page
of an application that is not installed.

```foundation
struct AppLink
```

Fields:

- `App AppInfo`

  The application that opens the link.
- `Uri String`

  The URI to open, or empty to just start the application.
- `InStore bool`

  Tells that the application is the Store showing the page of a
  missing application.

##### Methods

###### `Launch`

Starts the application with the URI; tells whether it started.

```foundation
fn Launch(self) bool
```

#### `AppMenu`

Follows whether the desktop top panel shows application menus, for
widgets outside an application window.

```foundation
struct AppMenu
```

##### Methods

###### `GlobalMenuInUse`

Tells whether the top panel shows the menus.

```foundation
fn GlobalMenuInUse(self) bool
```

###### `OnChanged`

Runs a handler when the answer changes.

```foundation
fn OnChanged(self, $handler fn() void) void
```

#### `AppSettingField`

One input of the form that adds an item to a list setting.

```foundation
struct AppSettingField
```

Implements: `Cloner<AppSettingField>`.

Fields:

- `Key String`

  The key the value is passed under.
- `Label String`

  The label shown for it.
- `Placeholder String`

  The hint shown while it is empty.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AppSettingField
```

#### `AppSettingItem`

One setting an app shows in the Settings panel.

```foundation
struct AppSettingItem
```

Implements: `Cloner<AppSettingItem>`.

Fields:

- `Key String`

  The settings key.
- `Label String`

  The label shown beside the control.
- `Subtitle String`

  The line shown under the label, or empty.
- `SettingType String`

  The value type: boolean, int, double or string.
- `Widget String`

  The control: toggle, slider, combo, entry, list and others.
- `ThemeSet String`

  The theme set of a color scheme selector, or empty.
- `Min f64`

  The lowest value of a slider.
- `Max f64`

  The highest value of a slider.
- `Options Vec<AppSettingOption>`

  The values of a combo.
- `SchemaId String`

  The schema when it is not the one of the descriptor, or empty.
- `Path String`

  The settings path of a relocatable schema, or empty.
- `Profile bool`

  Whether profiles can change the setting.
- `ListCommand List`

  The command that lists the items of a list setting.
- `AddCommand List`

  The command that adds an item to a list setting.
- `RemoveCommand List`

  The command that removes an item from a list setting.
- `AddLabel String`

  The label of the add button, or empty.
- `AddDescription String`

  The text of the add form, or empty.
- `RemoveDescription String`

  The question asked before removing, or empty.
- `EmptyLabel String`

  The text shown when the list is empty, or empty.
- `ItemIcon String`

  The icon of every list item, or empty.
- `ItemId String`

  The member holding the id of a listed item.
- `ItemTitle String`

  The member holding the title of a listed item.
- `ItemSubtitle String`

  The member holding the subtitle of a listed item.
- `ItemRemovable String`

  The member telling whether a listed item can be removed.
- `Fields Vec<AppSettingField>`

  The inputs of the add form.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AppSettingItem
```

###### `IsList`

Tells whether the item is a list driven by commands.

```foundation
fn IsList(self) bool
```

#### `AppSettingOption`

One value a combo setting can take.

```foundation
struct AppSettingOption
```

Implements: `Cloner<AppSettingOption>`.

Fields:

- `Id String`

  The value stored in the setting.
- `Label String`

  The label shown for it.
- `Subtitle String`

  The line shown under the label, or empty.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AppSettingOption
```

#### `AppSettingsDescriptor`

The settings panel an app describes in a JSON file under
singularity/app-settings in a data folder.

```foundation
struct AppSettingsDescriptor
```

Fields:

- `SchemaId String`

  The schema the items belong to unless they name another.
- `Items Vec<AppSettingItem>`

  The items, in the order they are shown.

#### `AppSettingsListGroup`

Shows the entries described by an application settings list.

```foundation
struct AppSettingsListGroup
```

Fields:

- `Group PreferencesGroup`

  Holds the list and its add button.

##### Methods

###### `OnChanged`

Calls the handler after an entry is added or removed.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `Reload`

Fetches the entries again.

```foundation
fn Reload(self) void
```

#### `AppSidebar`

Holds an application sidebar: a scrolled list of rows with an optional
row of bubbles on top that collapses into a more bubble when narrow.

```foundation
struct AppSidebar
```

Fields:

- `Root Box`

  Holds the sidebar.
- `Content Box`

  Holds the box the rows go in.

##### Methods

###### `AddBubbleIcon`

Adds an icon bubble.

```foundation
fn AddBubbleIcon(self, icon String, tooltip String, $handler fn() void) Button
```

###### `AddBubbleLabel`

Adds a label bubble; a dimmed one reads as a caption.

```foundation
fn AddBubbleLabel(self, label String, dimmed bool) Label
```

###### `AddBubbleMenu`

Adds an icon bubble that opens a popover below it.

```foundation
fn AddBubbleMenu(self, icon String, tooltip String, popover Popover) Button
```

###### `AddBubbleSearch`

Adds a search bubble; the handler gets the text on every change.

```foundation
fn AddBubbleSearch(self, placeholder String, $handler fn(String) void) SearchBubble
```

###### `AddBubbleSuggested`

Adds the accent bubble of the main action.

```foundation
fn AddBubbleSuggested(self, label String, $handler fn() void) Button
```

###### `AddBubbleText`

Adds a text bubble.

```foundation
fn AddBubbleText(self, label String, $handler fn() void) Button
```

###### `AddBubbleWidget`

Adds any widget as a bubble.

```foundation
fn AddBubbleWidget(self, widget IsWidget) void
```

###### `FocusSearch`

Puts the cursor in a search bubble, expanding it when collapsed.

```foundation
fn FocusSearch(self, search SearchBubble) void
```

###### `HasBubbles`

Tells whether the sidebar has bubbles.

```foundation
fn HasBubbles(self) bool
```

###### `SetBubblePriority`

Sets how long a bubble stays in a narrow row; lower moves first.

```foundation
fn SetBubblePriority(self, bubble IsWidget, priority i32) void
```

###### `SetWidth`

Sets the sidebar width in pixels.

```foundation
fn SetWidth(self, width i32) void
```

###### `Width`

Returns the sidebar width in pixels.

```foundation
fn Width(self) i32
```

#### `AppWindow`

Holds a Singularity application window: a rounded frame with the
sidebar, the content and the bubble bar over the content, or the
classic titlebar when the desktop asks for it.

```foundation
struct AppWindow
```

Fields:

- `Window Window`

  Holds the native window.

##### Methods

###### `AddBubble`

Adds any widget as a bubble.

```foundation
fn AddBubble(self, widget IsWidget) void
```

###### `AddBubbleIcon`

Adds an icon bubble.

```foundation
fn AddBubbleIcon(self, icon String, tooltip String, $handler fn() void) Button
```

###### `AddBubbleLabel`

Adds a label bubble; a dimmed one reads as a small caption.

```foundation
fn AddBubbleLabel(self, label String, dimmed bool) Label
```

###### `AddBubbleMenu`

Adds an icon bubble that opens a popover below it, and closes it
when clicked again.

```foundation
fn AddBubbleMenu(self, icon String, tooltip String, popover Popover) Button
```

###### `AddBubbleSearch`

Adds a search bubble; the handler gets the text on every change.

```foundation
fn AddBubbleSearch(self, placeholder String, $handler fn(String) void) SearchBubble
```

###### `AddBubbleSuggested`

Adds the accent bubble of the main action, posting code when
clicked.

```foundation
fn AddBubbleSuggested(self, label String, emitter Emitter, code u64) Button
```

###### `AddBubbleText`

Adds a text bubble that posts code when clicked.

```foundation
fn AddBubbleText(self, label String, emitter Emitter, code u64) Button
```

###### `AddBubbleWidget`

Adds any widget as a bubble.

```foundation
fn AddBubbleWidget(self, widget IsWidget) void
```

###### `AddToast`

Shows a toast over the window, one at a time; its action posts its
code through the emitter the window was made with.

```foundation
fn AddToast(self, toast Toast) void
```

###### `AddTool`

Moves a widget into the tool row of a window with the classic
titlebar, at the start or the end.

```foundation
fn AddTool(self, widget IsWidget, trailing bool, first bool) void
```

###### `BubbleContextMenu`

Returns a context menu pointing at a bubble; it goes away after
it closes.

```foundation
fn BubbleContextMenu(self, bubble IsWidget) ContextMenu
```

###### `BubblesHidden`

Tells whether the bubble row is hidden.

```foundation
fn BubblesHidden(self) bool
```

###### `ClaimStartEdge`

Counts a view claiming the start edge, so the drawer does not open
from that edge while the claim holds.

```foundation
fn ClaimStartEdge(self, claim bool) void
```

###### `ContentArea`

Returns the area that holds the content.

```foundation
fn ContentArea(self) Box
```

###### `ContentSize`

Scales a content size for the form factor: twice as large on TV.

```foundation
fn ContentSize(self, size i32) i32
```

###### `ContentWindowControls`

Tells whether the content brings its own window controls.

```foundation
fn ContentWindowControls(self) bool
```

###### `Destroy`

Destroys the window.

```foundation
fn Destroy(self) void
```

###### `Flat`

Tells whether the window hides its toolbar so the content reaches
the top edge.

```foundation
fn Flat(self) bool
```

###### `FloatingBubbles`

Tells whether the window controls float as bubbles over the
content.

```foundation
fn FloatingBubbles(self) bool
```

###### `ForceSsd`

Tells whether the desktop draws the window titlebar.

```foundation
fn ForceSsd(self) bool
```

###### `FormFactor`

Returns the form factor of the output the window is on.

```foundation
fn FormFactor(self) FormFactorKind
```

###### `FormFactorCompat`

Tells whether the window runs in the compatibility mode of a form
factor it was not made for.

```foundation
fn FormFactorCompat(self) bool
```

###### `FullscreenLocked`

Tells whether the form factor holds the window fullscreen.

```foundation
fn FullscreenLocked(self) bool
```

###### `GlobalMenuInUse`

Tells whether the desktop top panel shows the application menus.

```foundation
fn GlobalMenuInUse(self) bool
```

###### `HasAppMenu`

Tells whether the window offers the application menu itself.

```foundation
fn HasAppMenu(self) bool
```

###### `HasBubbles`

Tells whether the window has a bubble bar.

```foundation
fn HasBubbles(self) bool
```

###### `LeaveFullscreen`

Leaves fullscreen unless the form factor holds it; tells whether
it left.

```foundation
fn LeaveFullscreen(self) bool
```

###### `LegacyTitlebar`

Tells whether the window shows the classic titlebar in place of
the floating bubbles.

```foundation
fn LegacyTitlebar(self) bool
```

###### `MainContainer`

Returns the row that holds the sidebar and the content.

```foundation
fn MainContainer(self) Box
```

###### `OnFormFactorChanged`

Runs a handler with the previous form factor when it changes.

```foundation
fn OnFormFactorChanged(self, $handler fn(FormFactorKind) void) void
```

###### `OnKey`

Posts a message for the keys a mapping recognises.

The mapping gets the key value and the modifier state and returns a
message, or 0 to let the key through.

```foundation
fn OnKey(self, emitter Emitter, $mapping fn(u32, u32) u64) void
```

###### `OnToastAction`

Runs a handler with the code of a toast action.

```foundation
fn OnToastAction(self, $handler fn(u64) void) void
```

###### `PopupAppMenu`

Opens the application menu the window offers; tells whether it
opened.

```foundation
fn PopupAppMenu(self) bool
```

###### `Present`

Shows the window. On a touch-first form factor an editable field
that took the focus on its own gives it back, so no keyboard pops up
before the user asks.

```foundation
fn Present(self) void
```

###### `RestoreWidgetState`

Restores a sidebar state saved by SaveWidgetState.

```foundation
fn RestoreWidgetState(self, state Variant) void
```

###### `RetargetFocus`

Moves the TV focus to the widget a page registered under a key.

```foundation
fn RetargetFocus(self, key String) void
```

###### `SaveWidgetState`

Returns the sidebar state to keep across a move: wanted, hidden by
the user, drawer open.

```foundation
fn SaveWidgetState(self) Variant
```

###### `SetBandColor`

Sets the colour painted behind the band under the bubbles, or
none when empty.

```foundation
fn SetBandColor(self, spec String) void
```

###### `SetBubblePriority`

Sets how long a bubble stays in a narrow row; lower moves first.

```foundation
fn SetBubblePriority(self, bubble IsWidget, priority i32) void
```

###### `SetBubblesHidden`

Hides the bubble row or shows it again.

```foundation
fn SetBubblesHidden(self, hidden bool) void
```

###### `SetBubblesOnHover`

Shows the bubbles only while the pointer is over the content.

```foundation
fn SetBubblesOnHover(self, onHover bool) void
```

###### `SetContent`

Places the main content, replacing the previous one.

```foundation
fn SetContent(self, widget IsWidget) void
```

###### `SetContentWindowControls`

Lets the content bring its own window controls, so the window
makes no bubble bar of its own.

```foundation
fn SetContentWindowControls(self, enabled bool) void
```

###### `SetFlat`

Hides the toolbar so the content reaches the top edge, or shows it.

```foundation
fn SetFlat(self, flat bool) void
```

###### `SetShowClose`

Offers a close control or not.

```foundation
fn SetShowClose(self, shown bool) void
```

###### `SetSidebar`

Places a widget in the sidebar, replacing the previous one.

```foundation
fn SetSidebar(self, widget IsWidget) void
```

###### `SetSidebarVisible`

Shows or hides the sidebar; on a narrow window it opens or closes
the drawer.

```foundation
fn SetSidebarVisible(self, visible bool) void
```

###### `SetSidebarWidth`

Sets the sidebar width in pixels.

```foundation
fn SetSidebarWidth(self, width i32) void
```

###### `SetTitle`

Sets the window title; the toolbar shows it unless the desktop
draws the titlebar.

```foundation
fn SetTitle(self, title String) void
```

###### `SetTvHeadHidden`

Hides the TV head row, for content that shows its own.

```foundation
fn SetTvHeadHidden(self, hidden bool) void
```

###### `SetTvScaleDisabled`

Turns the TV scaling off, for content laid out for the distance.

```foundation
fn SetTvScaleDisabled(self, disabled bool) void
```

###### `ShowClose`

Tells whether the window offers a close control.

```foundation
fn ShowClose(self) bool
```

###### `SidebarArea`

Returns the area that holds the sidebar.

```foundation
fn SidebarArea(self) Box
```

###### `SidebarToggleShown`

Tells whether the window shows its own sidebar toggle bubble.

```foundation
fn SidebarToggleShown(self) bool
```

###### `SidebarVisible`

Tells whether the sidebar shows: the column, or the drawer on a
narrow window.

```foundation
fn SidebarVisible(self) bool
```

###### `ToggleFullscreen`

Enters or leaves fullscreen.

```foundation
fn ToggleFullscreen(self) void
```

###### `ToolBar`

Returns the toolbar: the classic titlebar, or the hidden bar of
a window with floating bubbles.

```foundation
fn ToolBar(self) ToolBar
```

###### `ToolRow`

Returns the row of tools under the classic titlebar, if the window
has one.

```foundation
fn ToolRow(self) Option<Widget>
```

###### `TvHeadHidden`

Tells whether the TV head row stays hidden.

```foundation
fn TvHeadHidden(self) bool
```

###### `TvScaleDisabled`

Tells whether the TV scaling stays off.

```foundation
fn TvScaleDisabled(self) bool
```

#### `Application`

Holds the Sit application: one instance per user unless asked
otherwise, with its actions, accelerators and menu bar.

```foundation
struct Application
```

Fields:

- `Native Application`

  Holds the native application.

##### Methods

###### `AddAction`

Adds an application action that posts a message when activated.

```foundation
fn AddAction(self, name String, code u64) SimpleAction
```

###### `Base`

Returns the GIO view of the application.

```foundation
fn Base(self) Application
```

###### `Bus`

Returns the session bus connection of the application.

```foundation
fn Bus(self) Option<Bus>
```

###### `Hold`

Keeps the application alive without windows.

```foundation
fn Hold(self) void
```

###### `Id`

Returns the application id.

```foundation
fn Id(self) String
```

###### `ObjectPath`

Returns the object path of the application on the bus.

```foundation
fn ObjectPath(self) String
```

###### `Release`

Undoes one Hold.

```foundation
fn Release(self) void
```

###### `SetAbout`

Sets what the automatic About dialog shows. Empty fields fall back
to the desktop entry and the application id.

```foundation
fn SetAbout(self, $info AboutInfo) void
```

###### `SetAboutIcon`

Sets the icon shown in the About dialog and on the TV header.

```foundation
fn SetAboutIcon(self, icon String) void
```

###### `SetAccels`

Sets the keyboard shortcuts of an action, such as "app.quit".

```foundation
fn SetAccels(self, detailed String, accels [String]) void
```

###### `SetFormFactors`

Declares the form factors the application is made for, as ids such
as desktop, tablet, phone and tv. On a TV an application without tv
runs in compatibility mode. Undeclared, the X-Sinty-FormFactors key
of the desktop entry is used.

```foundation
fn SetFormFactors(self, ids List) void
```

###### `SetMenubar`

Sets the menu bar, shown in the top panel or the App Menu.

```foundation
fn SetMenubar(self, menu Menu) void
```

###### `ShowAbout`

Opens the About dialog over the active window, filled from info
like the automatic app.about action.

```foundation
fn ShowAbout(self, info AboutInfo) void
```

###### `ShowShortcuts`

Opens the keyboard shortcuts dialog built from the menu bar and the
accelerators, as app.shortcuts and Ctrl+? do.

```foundation
fn ShowShortcuts(self) void
```

#### `Asset`

A reusable design asset, such as a colour, a gradient or a material,
kept in the asset library shared by the creative apps. Copies of the
value share the same asset.

```foundation
struct Asset
```

Implements: `Cloner<Asset>`.

##### Methods

###### `App`

Returns the id of the app that made the asset.

```foundation
fn App(self) String
```

###### `Clone`

Returns another value for the same asset.

```foundation
fn Clone(self) Asset
```

###### `Copy`

Returns a separate asset with the same id and contents.

```foundation
fn Copy(self) Asset
```

###### `Field`

Returns a field, or the fallback when it is not set.

```foundation
fn Field(self, key String, fallback String) String
```

###### `FieldNames`

Returns the names of the fields, in the order they were first set.

```foundation
fn FieldNames(self) List
```

###### `HasField`

Tells whether a field is set.

```foundation
fn HasField(self, key String) bool
```

###### `Id`

Returns the id, or nothing until the library adds the asset.

```foundation
fn Id(self) String
```

###### `Kind`

Returns the kind, such as "color".

```foundation
fn Kind(self) String
```

###### `Modified`

Returns when the asset last changed, in seconds since 1970.

```foundation
fn Modified(self) i64
```

###### `Name`

Returns the name shown to people.

```foundation
fn Name(self) String
```

###### `Number`

Returns a field read as a number, or the fallback when it is not set
or not a number.

```foundation
fn Number(self, key String, fallback f64) f64
```

###### `Pointer`

Returns the object that keeps the asset.

```foundation
fn Pointer(self) *void
```

###### `SetApp`

Sets the id of the app that made the asset.

```foundation
fn SetApp(self, value String) void
```

###### `SetField`

Sets a field.

```foundation
fn SetField(self, key String, value String) void
```

###### `SetId`

Sets the id.

```foundation
fn SetId(self, value String) void
```

###### `SetKind`

Sets the kind.

```foundation
fn SetKind(self, value String) void
```

###### `SetModified`

Sets when the asset last changed, in seconds since 1970.

```foundation
fn SetModified(self, value i64) void
```

###### `SetName`

Sets the name shown to people.

```foundation
fn SetName(self, value String) void
```

###### `SetVersion`

Sets the version.

```foundation
fn SetVersion(self, value i32) void
```

###### `ToJson`

Returns the asset as JSON text.

```foundation
fn ToJson(self) String
```

###### `Version`

Returns how many times the asset was updated, starting at 1.

```foundation
fn Version(self) i32
```

###### `WriteJson`

Writes the asset as a JSON object member of a writer, fields sorted
by name.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `AssetLibrary`

The assets shared by the creative apps, kept in one JSON file and
reloaded when another app changes it.

```foundation
struct AssetLibrary
```

##### Methods

###### `Add`

Adds an asset at the end, replacing one with the same id, stamps it
and saves the library. An asset without an id gets one. Tells whether
the file was written.

```foundation
fn Add(self, asset Asset) bool
```

###### `ConnectChanged`

Runs a handler each time the assets change.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Find`

Returns the asset with an id, if any.

```foundation
fn Find(self, id String) Option<Asset>
```

###### `FromDragText`

Returns the asset a dragged text names, if it is in the library.

```foundation
fn FromDragText(self, value String) Option<Asset>
```

###### `List`

Returns the assets of a kind whose name, code or supplier contains a
query, ignoring case, in library order. An empty kind or query
matches every asset.

```foundation
fn List(self, kind String, query String) Vec<Asset>
```

###### `Load`

Reads the file again; a missing or broken file leaves no assets.

```foundation
fn Load(self) void
```

###### `Path`

Returns the library file.

```foundation
fn Path(self) String
```

###### `Pointer`

Returns the object that keeps the library.

```foundation
fn Pointer(self) *void
```

###### `Remove`

Deletes an asset and saves the library; tells whether it was there.

```foundation
fn Remove(self, id String) bool
```

###### `Save`

Writes every asset to the file; tells whether it was written.

```foundation
fn Save(self) bool
```

###### `Update`

Replaces the asset with the same id, one version later, moving it to
the end, and saves the library. Tells whether the file was written.

```foundation
fn Update(self, asset Asset) bool
```

#### `Async`

Runs work on worker threads and brings its results to the main loop.

Keep it in the application state and, whenever the loop receives
Code, apply what Next returns to that state. Work of one class of
service starts in the order it was dispatched.

```foundation
struct Async<A>
```

##### Methods

###### `Code`

Returns the message code that announces a finished job.

```foundation
fn Code<A>(self) u64
```

###### `Dispatch`

Runs work on a worker thread, then applies the function it returns
on the main thread. When owner is a widget, the work is cancelled
and its function dropped once the widget is destroyed; pass nothing
for work that must finish anyway, such as writing files.

```foundation
fn Dispatch<A>(&self, owner Option<Widget>, qos Qos, $work AsyncWork<A>) void
```

###### `Next`

Takes the next finished result. Call it once for every Code
message and apply the function, when there is one, to the state.

```foundation
fn Next<A>(&self) Option<transferable fn(&A) void>
```

###### `Poster`

Returns a poster that work can capture to reach the main thread.

```foundation
fn Poster<A>(self) AsyncPoster<A>
```

###### `Run`

Runs work as Dispatch does, cancelled through token instead of a
widget. The work sees the token and decides what a cancelled run
applies.

```foundation
fn Run<A>(&self, qos Qos, $token Cancellation, $work AsyncWork<A>) void
```

###### `Shutdown`

Drops the work that has not started and stops watching widgets.
Work already running finishes before the threads stop.

```foundation
fn Shutdown<A>(&self) void
```

#### `AsyncPoster`

Posts functions to the main thread from any thread.

Capture it in the work to report progress: Post calls arrive in the
order they were made, after the main loop takes them.

```foundation
struct AsyncPoster<A>
```

##### Methods

###### `Post`

Sends a function the main thread applies.

```foundation
fn Post<A>(self, $apply transferable fn(&A) void) void
```

#### `AsyncWork`

Runs on a worker thread and returns what to apply on the main thread.

The work must not touch widgets: it returns data, captured by the
function it returns, which the main loop applies once it is done.
Returning nothing applies nothing.

```foundation
struct AsyncWork<A>
```

#### `BackgroundWork`

Runs long work at idle CPU and disk priority so the desktop stays
responsive, and back at normal priority while a progress bar of it is
on screen in the active window.

```foundation
struct BackgroundWork
```

##### Methods

###### `Enter`

Moves the calling thread under this work, for work made on the main
thread with NewBackgroundWork and handed to a worker.

```foundation
fn Enter(self) void
```

###### `Finish`

Restores normal priority for good; safe from any thread.

```foundation
fn Finish(self) void
```

###### `Follow`

Raises the priority while a progress bar is mapped in the active
window. Call on the main thread.

```foundation
fn Follow(self, bar IsWidget) void
```

###### `Foreground`

Tells whether the work runs at normal priority because its bar is
in view.

```foundation
fn Foreground(self) bool
```

###### `Share`

Returns another handle on the same work, for a worker thread.

```foundation
fn Share(self) BackgroundWork
```

###### `Unfollow`

Stops following the bar and goes back to idle priority.

```foundation
fn Unfollow(self) void
```

#### `Banner`

An inline bar at the top of a content area, with a message, an optional
icon and up to two buttons. Place it above the content it talks about
and toggle its visibility.

```foundation
struct Banner
```

Fields:

- `Root Box`

  Holds the bar.

##### Methods

###### `OnButtonClicked`

Adds a handler run when the main button is pressed.

```foundation
fn OnButtonClicked(self, $handler fn() void) void
```

###### `OnSecondaryClicked`

Adds a handler run when the secondary button is pressed.

```foundation
fn OnSecondaryClicked(self, $handler fn() void) void
```

###### `SetButtonLabel`

Shows the main button with a label, or hides it when empty.

```foundation
fn SetButtonLabel(self, label String) void
```

###### `SetIconName`

Shows an icon before the message, or none when empty.

```foundation
fn SetIconName(self, icon String) void
```

###### `SetSecondaryLabel`

Shows the secondary button with a label, or hides it when empty.

```foundation
fn SetSecondaryLabel(self, label String) void
```

###### `SetStyle`

Changes how the banner looks.

```foundation
fn SetStyle(self, style BannerStyle) void
```

###### `SetTitle`

Shows a message; screen readers hear it when the bar is shown.

```foundation
fn SetTitle(self, title String) void
```

###### `Title`

Returns the message.

```foundation
fn Title(self) String
```

#### `BorderBox`

Holds the corners of the border box of a widget.

```foundation
struct BorderBox
```

Fields:

- `Box Bounds`

  Holds the box in widget coordinates.
- `TopLeft f64`

  Holds the top left radius.
- `TopRight f64`

  Holds the top right radius.
- `BottomRight f64`

  Holds the bottom right radius.
- `BottomLeft f64`

  Holds the bottom left radius.

#### `Bounds`

Holds a rectangle in widget coordinates.

```foundation
struct Bounds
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

#### `BrowserPill`

Holds the floating pill of a browser view: a padlock, the site's
domain and a reload button.

```foundation
struct BrowserPill
```

Fields:

- `Root Box`

  Holds the pill.

##### Methods

###### `OnReloadRequested`

Calls a handler when reload is pressed.

```foundation
fn OnReloadRequested(self, $handler fn() void) void
```

###### `UpdateFromUri`

Shows the domain and security of an address; an empty or internal
address shows New Tab.

```foundation
fn UpdateFromUri(self, uri String) void
```

#### `BubbleBox`

Holds the bubbles of a bubble row. Bubbles sit at their natural width;
when the row is too narrow, search bubbles collapse to an icon, view
switchers to a bubble with the current option, then bubbles move into
an automatic more bubble: lowest priority first, and among equal
priorities the last added first. Suggested actions, search bubbles,
sidebar toggles and other widgets never move.

```foundation
struct BubbleBox
```

Fields:

- `Widget Widget`

  Holds the row.

##### Methods

###### `AddItem`

Adds a bubble at the end of the row.

```foundation
fn AddItem(self, widget IsWidget) void
```

###### `Expanded`

Tells whether a search bubble is expanded across the row.

```foundation
fn Expanded(self) bool
```

###### `ExpandedSearch`

Returns the search bubble expanded across the row.

```foundation
fn ExpandedSearch(self) Option<SearchBubble>
```

###### `HasSidebarToggle`

Tells whether a bubble toggles the sidebar.

```foundation
fn HasSidebarToggle(self) bool
```

###### `MarkAppMenu`

Marks the bubble that opens the app menu, kept on welcome pages.

```foundation
fn MarkAppMenu(self, widget IsWidget) void
```

###### `MarkTrailing`

Places a bubble after the more bubble, at the far end of the row.

```foundation
fn MarkTrailing(self, widget IsWidget) void
```

###### `OnSearchActivated`

Runs a handler when a collapsed search bubble is clicked.

```foundation
fn OnSearchActivated(self, $handler fn(SearchBubble) void) void
```

###### `OnSearchCloseRequested`

Runs a handler when the close button of an expanded search is hit.

```foundation
fn OnSearchCloseRequested(self, $handler fn() void) void
```

###### `OnSearchFits`

Runs a handler when the row grows wide enough for the whole search.

```foundation
fn OnSearchFits(self, $handler fn() void) void
```

###### `PackStart`

Keeps the bubbles at the start of the row while some overflow.

```foundation
fn PackStart(self) bool
```

###### `SetExpanded`

Expands a search bubble across the row, or collapses it back.

```foundation
fn SetExpanded(self, search Option<SearchBubble>, overhead i32) void
```

###### `SetPackStart`

Keeps the bubbles at the start of the row while some overflow.

```foundation
fn SetPackStart(self, start bool) void
```

###### `SetPriority`

Changes how long a bubble stays in the row; higher stays longer.

```foundation
fn SetPriority(self, widget IsWidget, priority i32) void
```

###### `SetWelcome`

Hides every bubble but the app menu, for a welcome page.

```foundation
fn SetWelcome(self, welcome bool) void
```

#### `Bus`

Holds a D-Bus connection.

```foundation
struct Bus
```

##### Methods

###### `Call`

Calls a method and passes the reply, or the error message, to done.

```foundation
fn Call(self, name String, path String, iface String, method String, parameters Variant, limit i32, $done fn(Option<Variant>, String) void) void
```

###### `CallSync`

Calls a method and waits for the reply.

```foundation
fn CallSync(self, name String, path String, iface String, method String, parameters Variant, limit i32) Result<Variant, String>
```

###### `CallSyncWith`

Calls a method with call flags, such as BusCallNoAutoStart, and
waits for the reply.

```foundation
fn CallSyncWith(self, name String, path String, iface String, method String, parameters Variant, flags u32, limit i32) Result<Variant, String>
```

###### `CallTakingFile`

Calls a method that answers with a file handle first, such as a
logind inhibitor, without waiting; the handler gets the reply, the
handle it now owns (-1 without one) and the error.

```foundation
fn CallTakingFile(self, name String, path String, iface String, method String, parameters Variant, limit i32, $done fn(Option<Variant>, i32, String) void) void
```

###### `CallWith`

Calls a method with call flags, such as BusCallNoAutoStart, without
waiting; the handler gets the reply, or nothing and the error.

```foundation
fn CallWith(self, name String, path String, iface String, method String, parameters Variant, flags u32, limit i32, $done fn(Option<Variant>, String) void) void
```

###### `CallWritingFile`

Sends a writable file as handle zero and returns the method reply.

```foundation
fn CallWritingFile(self, name String, path String, iface String, method String, parameters Variant, file String, flags u32, limit i32, $done fn(Option<Variant>, String) void) void
```

###### `Emit`

Emits a signal to every listener.

```foundation
fn Emit(self, path String, iface String, event String, parameters Variant) void
```

###### `EmitTo`

Sends a signal only to the named peer on this connection.

```foundation
fn EmitTo(self, peer String, path String, iface String, event String, parameters Variant) void
```

###### `Export`

Exports an object implementing one interface of an introspection
document. Every call, property access included, reaches the handler.

```foundation
fn Export(self, path String, xml String, iface String, $handler fn(Invocation, Variant) void) Result<own Export, String>
```

###### `HasOwner`

Tells whether a name has an owner now.

```foundation
fn HasOwner(self, name String) bool
```

###### `NameOwner`

Returns the unique owner of a name, or nothing.

```foundation
fn NameOwner(self, name String) String
```

###### `OwnName`

Asks for a well-known name without queueing for it.

```foundation
fn OwnName(self, name String) u32
```

###### `OwnNameWith`

Asks for a well-known name with ownership flags, such as 1 to allow
replacement and 2 to replace the current owner; lost runs when the
name is lost or cannot be had.

```foundation
fn OwnNameWith(self, name String, flags u32, $lost fn() void) u32
```

###### `Pointer`

Returns the native connection.

SAFETY: the pointer is valid while this connection is alive.

```foundation
fn Pointer(self) *void
```

###### `Subscribe`

Listens to a signal; empty strings match anything. The handler gets
the sender and the parameters.

```foundation
fn Subscribe(self, sender String, iface String, member String, path String, first String, $handler fn(String, Variant) void) u32
```

###### `SubscribeWith`

Subscribes to a signal with match flags, such as
BusMatchArgumentNamespace, until Unsubscribe.

```foundation
fn SubscribeWith(self, sender String, iface String, member String, path String, first String, flags u32, $handler fn(String, Variant) void) u32
```

###### `UniqueName`

Returns the unique name the bus gave this connection, such as ":1.42".

```foundation
fn UniqueName(self) String
```

###### `Unsubscribe`

Stops a subscription.

```foundation
fn Unsubscribe(self, id u32) void
```

###### `WatchName`

Reports whenever a name gains or loses its owner.

```foundation
fn WatchName(self, name String, $changed fn(bool) void) u32
```

#### `ByteQueue`

Keeps immutable byte blocks in arrival order on a single main context.

```foundation
struct ByteQueue
```

##### Methods

###### `Pop`

Takes the oldest block.

```foundation
fn Pop(self) Option<NativeBytes>
```

###### `Push`

Adds a copy of one block.

```foundation
fn Push(self, data Bytes) bool
```

###### `Snapshot`

Copies all blocks in arrival order without consuming them.

```foundation
fn Snapshot(self, length u64) Option<own Bytes>
```

#### `CalendarNavPicker`

A small month grid with previous and next buttons and a Today button,
for picking one day.

```foundation
struct CalendarNavPicker
```

Fields:

- `Root Box`

  Holds the picker.

##### Methods

###### `DisplayedMonth`

Returns the month shown, 1 to 12.

```foundation
fn DisplayedMonth(self) i32
```

###### `DisplayedYear`

Returns the year of the month shown.

```foundation
fn DisplayedYear(self) i32
```

###### `OnDateSelected`

Adds a handler run with the year, month and day picked.

```foundation
fn OnDateSelected(self, $handler fn(i32, i32, i32) void) void
```

###### `OnMonthChanged`

Adds a handler run with the year and month shown when it changes.

```foundation
fn OnMonthChanged(self, $handler fn(i32, i32) void) void
```

###### `OnTodayClicked`

Adds a handler run when Today is clicked.

```foundation
fn OnTodayClicked(self, $handler fn() void) void
```

###### `SetBusyDays`

Marks days, written as YYYY-MM-DD, as busy.

```foundation
fn SetBusyDays(self, days List) void
```

###### `SetDate`

Shows the month of a day and selects the day.

```foundation
fn SetDate(self, year i32, month i32, day i32) void
```

#### `Call`

Carries one D-Bus method call that arrived as an application message.

```foundation
struct Call
```

Fields:

- `Invocation Invocation`

  Replies to the caller, once.
- `Parameters Variant`

  Holds the parameters of the call.

#### `Canvas`

Paints on a drawing area while it draws.

```foundation
struct Canvas
```

##### Methods

###### `Arc`

Adds an arc around a centre, angles in radians.

```foundation
fn Arc(self, x f64, y f64, radius f64, from f64, to f64) void
```

###### `ClosePath`

Closes the current piece of the path.

```foundation
fn ClosePath(self) void
```

###### `Context`

Returns the cairo context for anything the shortcuts below do not
cover; it is valid while the draw callback runs.

```foundation
fn Context(self) Context
```

###### `Fill`

Fills the path and clears it.

```foundation
fn Fill(self) void
```

###### `FillPreserve`

Fills the path and keeps it.

```foundation
fn FillPreserve(self) void
```

###### `LineTo`

Adds a straight line to the path.

```foundation
fn LineTo(self, x f64, y f64) void
```

###### `MoveTo`

Starts a new piece of the path.

```foundation
fn MoveTo(self, x f64, y f64) void
```

###### `Rectangle`

Adds a rectangle to the path.

```foundation
fn Rectangle(self, x f64, y f64, width f64, height f64) void
```

###### `RoundJoins`

Rounds the corners where lines meet.

```foundation
fn RoundJoins(self) void
```

###### `SetColor`

Chooses the colour, each channel from 0 to 1.

```foundation
fn SetColor(self, red f64, green f64, blue f64, alpha f64) void
```

###### `SetLineWidth`

Chooses the width of lines.

```foundation
fn SetLineWidth(self, width f64) void
```

###### `Stroke`

Strokes the path and clears it.

```foundation
fn Stroke(self) void
```

###### `StrokePreserve`

Strokes the path and keeps it.

```foundation
fn StrokePreserve(self) void
```

###### `Translate`

Moves the origin.

```foundation
fn Translate(self, x f64, y f64) void
```

#### `Carousel`

Holds pages shown one at a time with sliding transitions and a row of
dots, moved by horizontal scrolling or a swipe.

```foundation
struct Carousel
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `AppendPage`

Adds a page at the end; the first page added is shown.

```foundation
fn AppendPage(self, page IsWidget) void
```

###### `Clear`

Removes every page.

```foundation
fn Clear(self) void
```

###### `Interactive`

Tells whether scrolling and swiping move between pages.

```foundation
fn Interactive(self) bool
```

###### `NthPage`

Returns the page at an index.

```foundation
fn NthPage(self, index i32) Option<Widget>
```

###### `OnPageChanged`

Calls a handler with the index of each page shown.

```foundation
fn OnPageChanged(self, $handler fn(i32) void) void
```

###### `PageCount`

Returns the number of pages.

```foundation
fn PageCount(self) i32
```

###### `Position`

Returns the index of the page shown.

```foundation
fn Position(self) i32
```

###### `ScrollToIndex`

Shows the page at an index, sliding when animate is set.

```foundation
fn ScrollToIndex(self, index i32, animate bool) void
```

###### `ScrollToPage`

Shows a page that was added before.

```foundation
fn ScrollToPage(self, page IsWidget, animate bool) void
```

###### `SetInteractive`

Lets scrolling and swiping move between pages, or not.

```foundation
fn SetInteractive(self, interactive bool) void
```

###### `SetShowIndicator`

Shows or hides the dots.

```foundation
fn SetShowIndicator(self, shown bool) void
```

###### `SetTransitionDuration`

Changes the length of a page change in milliseconds.

```foundation
fn SetTransitionDuration(self, milliseconds u32) void
```

###### `ShowIndicator`

Tells whether the dots are shown.

```foundation
fn ShowIndicator(self) bool
```

###### `TransitionDuration`

Returns the length of a page change in milliseconds.

```foundation
fn TransitionDuration(self) u32
```

#### `ChildPlacement`

Holds the size and place a transformed child is laid out at.

```foundation
struct ChildPlacement
```

Fields:

- `Width i32`

  Holds the width.
- `Height i32`

  Holds the height.
- `X f64`

  Holds the horizontal offset.
- `Y f64`

  Holds the vertical offset.

#### `ChildTransform`

Moves and scales a child at layout time without its parent knowing,
for motion that must not change the layout around it.

```foundation
struct ChildTransform
```

Implements: `Animatable`.

Fields:

- `Child Widget`

  Holds the child.

##### Methods

###### `AnimatedObject`

Returns the child the motion is remembered on.

```foundation
fn AnimatedObject(self) *void
```

###### `ClockWidget`

Returns the child whose frame clock drives the motion.

```foundation
fn ClockWidget(self) *void
```

###### `Hold`

Tells whether the child stays laid out by the transform even at
rest.

```foundation
fn Hold(self) bool
```

###### `IsIdentity`

Tells whether the transform leaves the child untouched.

```foundation
fn IsIdentity(self) bool
```

###### `OriginX`

Returns the horizontal origin of the scale, from 0 to 1.

```foundation
fn OriginX(self) f64
```

###### `OriginY`

Returns the vertical origin of the scale, from 0 to 1.

```foundation
fn OriginY(self) f64
```

###### `ReadNumber`

Reads translate-x, translate-y, scale-x, scale-y, origin-x or
origin-y.

```foundation
fn ReadNumber(self, property String) f64
```

###### `ResetTransform`

Puts the child back where its parent places it.

```foundation
fn ResetTransform(self) void
```

###### `ScaleX`

Returns the horizontal scale.

```foundation
fn ScaleX(self) f64
```

###### `ScaleY`

Returns the vertical scale.

```foundation
fn ScaleY(self) f64
```

###### `SetHold`

Keeps the child laid out by the transform even at rest.

```foundation
fn SetHold(self, hold bool) void
```

###### `SetOriginX`

Changes the horizontal origin of the scale.

```foundation
fn SetOriginX(self, value f64) void
```

###### `SetOriginY`

Changes the vertical origin of the scale.

```foundation
fn SetOriginY(self, value f64) void
```

###### `SetPlacement`

Lays the child out at the size and place a closure returns, instead
of filling its parent.

```foundation
fn SetPlacement(self, $placement fn() ChildPlacement) void
```

###### `SetScaleX`

Changes the horizontal scale.

```foundation
fn SetScaleX(self, value f64) void
```

###### `SetScaleY`

Changes the vertical scale.

```foundation
fn SetScaleY(self, value f64) void
```

###### `SetTranslateX`

Changes the horizontal shift.

```foundation
fn SetTranslateX(self, value f64) void
```

###### `SetTranslateY`

Changes the vertical shift.

```foundation
fn SetTranslateY(self, value f64) void
```

###### `TranslateX`

Returns the horizontal shift.

```foundation
fn TranslateX(self) f64
```

###### `TranslateY`

Returns the vertical shift.

```foundation
fn TranslateY(self) f64
```

###### `WriteNumber`

Writes one of the numbers ReadNumber reads and lays the child out
again.

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `ChipBar`

Holds a bar of chips, one per item, such as the tabs of a pane.

Each chip carries its id as its widget name. Choosing a chip posts
activateCode and its close button posts closeCode, both with the chip
as the event item; read the id with ChipId. Reordering by dragging
posts reorderCode; read the new order with Ids.

```foundation
struct ChipBar
```

Fields:

- `Root Box`

  Holds the bar.

##### Methods

###### `Add`

Adds a chip at the end.

```foundation
fn Add(self, id String, label String) void
```

###### `Ids`

Lists the chip ids in order.

```foundation
fn Ids(self) List
```

###### `Owns`

Tells whether an event item belongs to this bar.

```foundation
fn Owns(self, item Object) bool
```

###### `Remove`

Takes a chip away.

```foundation
fn Remove(self, id String) void
```

###### `SetActive`

Marks one chip as the active one; an empty id marks none.

```foundation
fn SetActive(self, id String) void
```

###### `SetLabel`

Changes the label of a chip.

```foundation
fn SetLabel(self, id String, label String) void
```

#### `ChoiceAction`

Holds an action whose state is one of several named choices, shown by
menus as radio items such as "win.mode::basic".

```foundation
struct ChoiceAction
```

Fields:

- `Native SimpleAction`

  Holds the native action.

##### Methods

###### `SetChoice`

Changes the choice shown by menus.

```foundation
fn SetChoice(self, choice String) void
```

###### `SetEnabled`

Makes the action usable or greys it out in menus.

```foundation
fn SetEnabled(self, enabled bool) void
```

#### `ChoiceButton`

Shows the chosen item of a list and opens the list as a menu with a
check on the chosen one, scrolling when long and filtered by a search
field when asked.

```foundation
struct ChoiceButton
```

Fields:

- `Button Button`

  Holds the button.

##### Methods

###### `Model`

Returns the list the button chooses from.

```foundation
fn Model(self) Option<ListModel>
```

###### `OnSelected`

Runs a handler when the choice changes.

```foundation
fn OnSelected(self, $handler fn(u32) void) void
```

###### `RestoreWidgetState`

Restores a choice saved by SaveWidgetState.

```foundation
fn RestoreWidgetState(self, state Variant) void
```

###### `SaveWidgetState`

Returns the choice to keep across a move.

```foundation
fn SaveWidgetState(self) Variant
```

###### `Selected`

Returns the index of the chosen item, or 4294967295 for none.

```foundation
fn Selected(self) u32
```

###### `SelectedItem`

Returns the chosen item.

```foundation
fn SelectedItem(self) Option<Object>
```

###### `SetDescriptions`

Sets a description per item, shown under the label in the menu.

```foundation
fn SetDescriptions(self, descriptions List) void
```

###### `SetEnableSearch`

Shows a search field over the menu.

```foundation
fn SetEnableSearch(self, enabled bool) void
```

###### `SetIconNames`

Sets an icon per item, by index.

```foundation
fn SetIconNames(self, icons List) void
```

###### `SetIconOnly`

Shows only the icon of the chosen item, when it has one.

```foundation
fn SetIconOnly(self, iconOnly bool) void
```

###### `SetLabelFunc`

Names items with a function instead of their string.

```foundation
fn SetLabelFunc(self, $label fn(Object) String) void
```

###### `SetModel`

Replaces the list; the first item gets chosen.

```foundation
fn SetModel(self, model Option<ListModel>) void
```

###### `SetSelected`

Chooses an item by index.

```foundation
fn SetSelected(self, value u32) void
```

###### `SetStrings`

Replaces the list with plain strings.

```foundation
fn SetStrings(self, strings List) void
```

#### `CircularProgress`

Holds a ring that fills clockwise from the top to show a fraction, with
an optional label in its middle, drawn in the foreground colour unless a
colour is set.

```foundation
struct CircularProgress
```

Fields:

- `Widget Widget`

  Holds the drawing area.

##### Methods

###### `Fraction`

Returns the filled part, from 0 to 1.

```foundation
fn Fraction(self) f64
```

###### `SetColor`

Changes the ring colour, such as "#3584e4"; an empty colour follows
the foreground colour.

```foundation
fn SetColor(self, color String) void
```

###### `SetFraction`

Changes the filled part, from 0 to 1.

```foundation
fn SetFraction(self, fraction f64) void
```

###### `SetLabel`

Changes the text in the middle; an empty text shows none.

```foundation
fn SetLabel(self, label String) void
```

#### `Color`

Holds a colour with red, green, blue and alpha from 0 to 1.

```foundation
struct Color
```

Fields:

- `Red f64`

  Holds the red component.
- `Green f64`

  Holds the green component.
- `Blue f64`

  Holds the blue component.
- `Alpha f64`

  Holds the opacity.

#### `ColorPick`

Holds how a colour pick ended and the colour when one was picked.

```foundation
struct ColorPick
```

Fields:

- `Outcome ColorPickOutcome`

  Tells how the pick ended.
- `Color Color`

  Holds the colour, opaque, when one was picked.
- `Detail String`

  Holds the error text of a failed call.

#### `ColorPickerButton`

Shows a colour as a rounded swatch and opens a palette of colours,
the recent picks and a custom colour dialog to change it.

```foundation
struct ColorPickerButton
```

Fields:

- `Button Button`

  Holds the button.

##### Methods

###### `Color`

Returns the colour.

```foundation
fn Color(self) Color
```

###### `OnColorChanged`

Runs a handler with each colour the user picks.

```foundation
fn OnColorChanged(self, $handler fn(Color) void) void
```

###### `SetColor`

Shows another colour.

```foundation
fn SetColor(self, color Color) void
```

#### `ColorSchemePreview`

Holds a 140x80 preview swatch for a TerminalTheme.

```foundation
struct ColorSchemePreview
```

Fields:

- `Widget Widget`

  Holds the drawing area widget.

##### Methods

###### `Selected`

Tells whether this swatch is selected.

```foundation
fn Selected(self) bool
```

###### `SetSelected`

Marks this swatch selected or unselected and redraws it.

```foundation
fn SetSelected(self, selected bool) void
```

#### `ColorSchemeRow`

Holds a PreferencesRow displaying a FlowBox of colour-scheme swatches.

```foundation
struct ColorSchemeRow
```

Fields:

- `Row PreferencesRow`

  Holds the underlying PreferencesRow.

##### Methods

###### `CurrentScheme`

Returns the currently selected scheme id.

```foundation
fn CurrentScheme(self) String
```

###### `OnSchemeSelected`

Registers a callback invoked with the chosen scheme id when clicked.

```foundation
fn OnSchemeSelected(self, $handler fn(String) void) void
```

###### `SetCurrentScheme`

Updates the selected scheme id and refreshes swatch selection state.

```foundation
fn SetCurrentScheme(self, schemeId String) void
```

#### `ColorStop`

Holds a colour and its position along a gradient.

```foundation
struct ColorStop
```

Implements: `Cloner<ColorStop>`.

Fields:

- `Offset f64`

  The position between 0 and 1.
- `Color Color`

  The colour at this position.

##### Methods

###### `Clone`

Returns a copy of the stop.

```foundation
fn Clone(self) ColorStop
```

#### `ColorSwatch`

Holds a rounded swatch of a colour, drawn over a checkerboard when the
colour is translucent.

```foundation
struct ColorSwatch
```

Fields:

- `Widget Widget`

  Holds the drawing area.

##### Methods

###### `Color`

Returns the colour shown.

```foundation
fn Color(self) Color
```

###### `SetColor`

Shows another colour.

```foundation
fn SetColor(self, color Color) void
```

#### `ColumnBrowser`

Holds columns side by side in a horizontal scroller, as in a Finder
style file browser: picking in one column opens the next.

```foundation
struct ColumnBrowser
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `Clear`

Removes every column.

```foundation
fn Clear(self) void
```

###### `Hadjustment`

Returns the horizontal scroll position of the columns.

```foundation
fn Hadjustment(self) Adjustment
```

###### `OnPaneAdded`

Calls a handler with the index and column of each column added.

```foundation
fn OnPaneAdded(self, $handler fn(i32, ColumnBrowserPane) void) void
```

###### `OnPaneRemoved`

Calls a handler with the index of each column removed.

```foundation
fn OnPaneRemoved(self, $handler fn(i32) void) void
```

###### `Pane`

Returns the column at an index.

```foundation
fn Pane(self, index i32) Option<ColumnBrowserPane>
```

###### `PaneCount`

Returns the number of columns.

```foundation
fn PaneCount(self) i32
```

###### `PopTo`

Removes every column after the one at an index; -1 removes all.

```foundation
fn PopTo(self, index i32) void
```

###### `PushPane`

Adds a column of a width at the end and returns it.

```foundation
fn PushPane(self, width i32) ColumnBrowserPane
```

###### `SetViewport`

Shows size columns from start and hides the others; a negative size
shows every column from start.

```foundation
fn SetViewport(self, start i32, size i32) void
```

#### `ColumnBrowserPane`

Holds one column of a column browser: a scrolling list, or a status
page while it has nothing to show.

```foundation
struct ColumnBrowserPane
```

Fields:

- `Root Box`

  Holds the column.

##### Methods

###### `ListBox`

Returns the list of the column.

```foundation
fn ListBox(self) ListBox
```

###### `Scroll`

Returns the scrolled window around the list.

```foundation
fn Scroll(self) ScrolledWindow
```

###### `SetEmpty`

Replaces the list with a status page.

```foundation
fn SetEmpty(self, iconName String, title String, description String) void
```

###### `SetFilled`

Shows the list again after SetEmpty.

```foundation
fn SetFilled(self) void
```

#### `CommandPalette`

Holds a command palette: an overlay search over a set of commands that
runs the one picked.

```foundation
struct CommandPalette
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `Close`

Hides the palette.

```foundation
fn Close(self) void
```

###### `OnCloseRequested`

Calls a handler when the palette asks to be closed.

```foundation
fn OnCloseRequested(self, $handler fn() void) void
```

###### `Open`

Shows the palette and focuses its field.

```foundation
fn Open(self) void
```

###### `SetItems`

Replaces the commands; run is called with the index of the command
picked.

```foundation
fn SetItems(self, items [CommandPaletteItem], $run fn(i32) void) void
```

#### `CommandPaletteItem`

Holds one command of a command palette.

```foundation
struct CommandPaletteItem
```

Fields:

- `IconName String`

  Holds the icon name.
- `Title String`

  Holds the title.
- `Subtitle String`

  Holds an optional line under the title, empty for none.
- `Hotkey String`

  Holds an optional shortcut label, empty for none.
- `Category String`

  Holds the category.

#### `CommandProcess`

A child with a stdout pipe and optional stdin pipe.

```foundation
struct CommandProcess
```

##### Methods

###### `Collect`

Sends optional binary input and returns the child's text output.

```foundation
fn Collect(self, input Option<NativeBytes>, limit u64, $done fn(bool, String) void) void
```

###### `ForceExit`

Terminates the child immediately.

```foundation
fn ForceExit(self) void
```

###### `Identifier`

Returns the child's identifier while running.

```foundation
fn Identifier(self) String
```

###### `Pointer`

Returns a borrowed reference for object storage.

SAFETY: the child remains borrowed until this process is dropped.

```foundation
fn Pointer(self) *void
```

###### `ReadLine`

Reads a UTF-8 line or returns None at the end of the stream.

```foundation
fn ReadLine(self, $done fn(Option<String>) void) void
```

###### `ReadOutput`

Completes when the pipes have closed and the child has exited.

```foundation
fn ReadOutput(self, $done fn(bool, bool, String) void) void
```

###### `Reload`

Requests a configuration reload with SIGHUP.

```foundation
fn Reload(self) void
```

###### `Terminate`

Requests an orderly shutdown.

```foundation
fn Terminate(self) void
```

###### `Wait`

Waits asynchronously for the process to exit with status zero.

```foundation
fn Wait(self, $done fn(bool) void) void
```

###### `WaitStatus`

Reports a normal exit status, or -1 on a signal or wait failure.

```foundation
fn WaitStatus(self, $done fn(i32, String) void) void
```

#### `CommandResult`

Runs a program and gives back its exit code and output.

```foundation
struct CommandResult
```

Fields:

- `Succeeded bool`

  Whether the program exited with status zero.
- `ExitCode i32`

  The exit status, or minus one when it did not exit normally.
- `Output String`

  What the program wrote to its standard output.
- `ErrorOutput String`

  What the program wrote to its standard error.

#### `Compute`

Shares computed results between Sinty apps through sinty-compute.

A Compute is a plain value: work on worker threads may capture it.
Without sinty-compute every call simply runs its producer.

```foundation
struct Compute
```

##### Methods

###### `Call`

Returns the bytes stored under key in region, running produce
only when no app has computed them yet.

```foundation
fn Call(self, region u32, key Bytes, $produce fn() own Bytes) own Bytes
```

#### `ConfirmDialog`

Holds an app dialog that asks one question: an optional icon and text,
a custom area, then Cancel, another action and the main action.

```foundation
struct ConfirmDialog
```

Fields:

- `Dialog AppDialog`

  Holds the dialog.

##### Methods

###### `CancelLabel`

Returns the label of Cancel.

```foundation
fn CancelLabel(self) String
```

###### `CloseDialog`

Closes the dialog without an answer of its own.

```foundation
fn CloseDialog(self) void
```

###### `ClosesOnPrimary`

Tells whether the main action closes the dialog.

```foundation
fn ClosesOnPrimary(self) bool
```

###### `CustomArea`

Returns the box between the text and the buttons, for extra
controls.

```foundation
fn CustomArea(self) Box
```

###### `FocusPrimary`

Moves the keyboard focus to the main action.

```foundation
fn FocusPrimary(self) void
```

###### `HasCancel`

Tells whether Cancel is shown.

```foundation
fn HasCancel(self) bool
```

###### `OnResponse`

Calls a handler with the answer; closing the window answers Cancel.

```foundation
fn OnResponse(self, $handler fn(ConfirmResponse) void) void
```

###### `Present`

Shows the dialog.

```foundation
fn Present(self) void
```

###### `PrimaryLabel`

Returns the label of the main action.

```foundation
fn PrimaryLabel(self) String
```

###### `PrimarySensitive`

Tells whether the main action can be pressed.

```foundation
fn PrimarySensitive(self) bool
```

###### `SetCancelLabel`

Changes the label of Cancel.

```foundation
fn SetCancelLabel(self, label String) void
```

###### `SetClosesOnPrimary`

Keeps the dialog open after the main action, for one that checks
what was typed first.

```foundation
fn SetClosesOnPrimary(self, closes bool) void
```

###### `SetHasCancel`

Shows or hides Cancel; without it Escape answers with the main
action.

```foundation
fn SetHasCancel(self, shown bool) void
```

###### `SetPrimaryLabel`

Changes the label of the main action.

```foundation
fn SetPrimaryLabel(self, label String) void
```

###### `SetPrimarySensitive`

Enables or disables the main action.

```foundation
fn SetPrimarySensitive(self, sensitive bool) void
```

###### `SetSecondary`

Shows the other action with a label and a colour.

```foundation
fn SetSecondary(self, label String, style ConfirmActionStyle) void
```

#### `ConfirmRow`

Holds an action row with a delete button that asks for confirmation
in place, both from the button and from activating the row.

```foundation
struct ConfirmRow
```

Fields:

- `Action ActionRow`

  Holds the action row.

##### Methods

###### `OnConfirmed`

Runs a handler once the removal is confirmed.

```foundation
fn OnConfirmed(self, $handler fn() void) void
```

###### `SetCancelLabel`

Changes the label of the cancel button.

```foundation
fn SetCancelLabel(self, label String) void
```

###### `SetConfirmLabel`

Changes the label of the confirm button.

```foundation
fn SetConfirmLabel(self, label String) void
```

###### `SetSuggestConfirm`

Makes the confirm button the suggested one instead of cancel.

```foundation
fn SetSuggestConfirm(self, confirm bool) void
```

#### `ContentBin`

Holds one child and lets the window shrink below the child's minimum
width: the child keeps its minimum and is clipped.

```foundation
struct ContentBin
```

Fields:

- `Widget Widget`

  Holds the bin.

##### Methods

###### `Child`

Returns the child.

```foundation
fn Child(self) Option<Widget>
```

###### `ChildMinimumWidth`

Returns the child's own minimum width.

```foundation
fn ChildMinimumWidth(self) i32
```

###### `SetChild`

Replaces the child.

```foundation
fn SetChild(self, child Option<Widget>) void
```

#### `ContentWindow`

Holds an application window whose content brings its own window
controls, as hover bubbles over each pane.

```foundation
struct ContentWindow
```

Fields:

- `Window ApplicationWindow`

  Holds the window.
- `Content Box`

  Holds the content area.

#### `ContextMenu`

Holds a context menu: a popover of rows with icons, opened at a point.

```foundation
struct ContextMenu
```

Fields:

- `Popover Popover`

  Holds the popover.

##### Methods

###### `AddCheckItem`

Adds a row with a check mark shown while active.

```foundation
fn AddCheckItem(self, label String, active bool, $handler fn() void) void
```

###### `AddIconItem`

Adds a row with an icon such as an application icon; without one it
shows a generic program icon.

```foundation
fn AddIconItem(self, label String, icon Option<Icon>, $handler fn() void) void
```

###### `AddItem`

Adds a row; choosing it closes the menu and runs the handler. An
empty icon shows none.

```foundation
fn AddItem(self, label String, icon String, $handler fn() void) void
```

###### `AddSeparator`

Adds a line between groups of rows.

```foundation
fn AddSeparator(self) void
```

###### `AddStyledItem`

Adds a row with a style class, such as "destructive".

```foundation
fn AddStyledItem(self, label String, icon String, cssClass String, $handler fn() void) void
```

###### `AddSubmenu`

Adds a row that opens a submenu at the same spot, and returns the
submenu to fill.

```foundation
fn AddSubmenu(self, label String, icon String) ContextMenu
```

###### `AddWidget`

Adds any widget to the menu.

```foundation
fn AddWidget(self, widget IsWidget) void
```

###### `EntryCount`

Returns how many items and submenus the menu holds.

```foundation
fn EntryCount(self) i32
```

###### `EntryLabel`

Returns the label of an item.

```foundation
fn EntryLabel(self, index i32) String
```

###### `EntryRow`

Returns the row of an item.

```foundation
fn EntryRow(self, index i32) Widget
```

###### `EntrySubmenu`

Returns the submenu an item opens, if it opens one.

```foundation
fn EntrySubmenu(self, index i32) Option<ContextMenu>
```

###### `PointAt`

Points the menu at a spot of its parent.

```foundation
fn PointAt(self, x i32, y i32) void
```

###### `Popup`

Opens the menu.

```foundation
fn Popup(self) void
```

###### `RemoveTrailingSeparator`

Drops a separator left at the end of the menu.

```foundation
fn RemoveTrailingSeparator(self) void
```

#### `ContextRibbon`

Holds a contextual ribbon: tabs that switch between strips of tools,
with the toolbar style chosen in Settings for the application.

```foundation
struct ContextRibbon
```

Fields:

- `Root Box`

  Holds the ribbon.

##### Methods

###### `ActiveContext`

Returns the id of the context shown.

```foundation
fn ActiveContext(self) String
```

###### `AddContext`

Adds a context with its tab.

```foundation
fn AddContext(self, id String, title String, icon String) RibbonContext
```

###### `AppId`

Returns the application id the style is kept for.

```foundation
fn AppId(self) String
```

###### `Attach`

Puts the tabs among the bubbles of a window.

```foundation
fn Attach(self, window AppWindow) void
```

###### `Context`

Returns the context with an id.

```foundation
fn Context(self, id String) Option<RibbonContext>
```

###### `ContextAt`

Returns the context at an index.

```foundation
fn ContextAt(self, index i32) RibbonContext
```

###### `ContextCount`

Returns the number of contexts.

```foundation
fn ContextCount(self) i32
```

###### `OnContextChanged`

Runs a handler with the id of each context shown.

```foundation
fn OnContextChanged(self, $handler fn(String) void) void
```

###### `SetActiveContext`

Shows a context by id.

```foundation
fn SetActiveContext(self, id String) void
```

###### `SetTabsInRibbon`

Moves the tabs into a row inside the ribbon, or back where they
were, such as the window bubbles.

```foundation
fn SetTabsInRibbon(self, inside bool) void
```

###### `SetToolbarStyle`

Sets the toolbar style of every item.

```foundation
fn SetToolbarStyle(self, style ToolbarStyle) void
```

###### `Stack`

Returns the stack of strips.

```foundation
fn Stack(self) Stack
```

###### `Tabs`

Returns the tabs, a bubble switcher.

```foundation
fn Tabs(self) Switcher
```

###### `TabsInRibbon`

Tells whether the tabs show in a row inside the ribbon.

```foundation
fn TabsInRibbon(self) bool
```

###### `ToolbarStyle`

Returns the toolbar style.

```foundation
fn ToolbarStyle(self) ToolbarStyle
```

#### `ContractProvider`

Describes the installed app that answers an interface.

```foundation
struct ContractProvider
```

Fields:

- `Interface String`

  The D-Bus interface the app answers.
- `BusName String`

  The well-known bus name the app owns.
- `ObjectPath String`

  The object that answers the interface.
- `AppId String`

  The app id, the name of its desktop file without .desktop.

#### `ControlLayout`

Says which window controls a layout shows and on which side.

```foundation
struct ControlLayout
```

Fields:

- `OnStart bool`

  Tells whether the controls sit at the start.
- `Close bool`

  Shows the close button.
- `Minimize bool`

  Shows the minimize button.
- `Maximize bool`

  Shows the maximize button.

#### `ControlStrip`

Holds a strip of small controls along the top or bottom of a view.

```foundation
struct ControlStrip
```

Fields:

- `Box Box`

  Holds the strip.

##### Methods

###### `AddGroup`

Adds a linked group to put related buttons in.

```foundation
fn AddGroup(self) Box
```

###### `AddIconButton`

Adds a flat icon button.

```foundation
fn AddIconButton(self, iconName String, tooltip String, into Option<Box>) Button
```

###### `AddIconMenu`

Adds an icon button that opens a menu.

```foundation
fn AddIconMenu(self, iconName String, tooltip String, menu MenuModel, into Option<Box>) MenuButton
```

###### `AddIconToggle`

Adds a flat icon toggle.

```foundation
fn AddIconToggle(self, iconName String, tooltip String, into Option<Box>) ToggleButton
```

###### `AddNumericLabel`

Adds a label with tabular figures, for counts and positions.

```foundation
fn AddNumericLabel(self) Label
```

###### `AddSeparator`

Adds a thin vertical separator.

```foundation
fn AddSeparator(self) void
```

###### `AddSpacer`

Adds space that pushes what follows to the far end.

```foundation
fn AddSpacer(self) void
```

###### `AddTextButton`

Adds a flat text button.

```foundation
fn AddTextButton(self, label String, tooltip String) Button
```

###### `AddTextToggle`

Adds a flat text toggle.

```foundation
fn AddTextToggle(self, label String, tooltip String) ToggleButton
```

#### `CurveControl`

Holds the control points of a cubic bezier.

```foundation
struct CurveControl
```

Fields:

- `X1 f64`

  Holds the first control x.
- `Y1 f64`

  Holds the first control y.
- `X2 f64`

  Holds the second control x.
- `Y2 f64`

  Holds the second control y.

#### `CustomWidget`

Holds a widget whose drawing, size and layout can come from closures.

Without closures it behaves as a bin: children fill it and draw in order.

```foundation
struct CustomWidget
```

Fields:

- `Widget Widget`

  Holds the widget.

##### Methods

###### `Adopt`

Makes a widget a child; the custom widget releases it when disposed.

```foundation
fn Adopt(self, child IsWidget) void
```

###### `AdoptBefore`

Makes a widget a child placed before another child.

```foundation
fn AdoptBefore(self, child IsWidget, next IsWidget) void
```

###### `AskHeightForWidth`

Asks for height-for-width sizing, whatever its children ask for.

```foundation
fn AskHeightForWidth(self) void
```

###### `FollowChildRequestMode`

Asks for height-for-width or width-for-height sizing the way the
first child asks for it, as a bin around that child does.

```foundation
fn FollowChildRequestMode(self) void
```

###### `OnAllocate`

Places the children with a closure that gets the allocated size.

```foundation
fn OnAllocate(self, $place fn(i32, i32, i32) void) void
```

###### `OnContains`

Decides with a closure which points of the widget take the pointer;
points it refuses go to the widgets below it.

```foundation
fn OnContains(self, $contains fn(f64, f64) bool) void
```

###### `OnDraw`

Paints the widget with a closure that gets the snapshot and the size.

```foundation
fn OnDraw(self, $draw fn(Snapshot, i32, i32) void) void
```

###### `OnMeasure`

Measures the widget with a closure; orientation 0 is horizontal and
forSize is the size along the other direction, or -1.

```foundation
fn OnMeasure(self, $measure fn(i32, i32) Measure) void
```

###### `Redraw`

Redraws the widget on the next frame.

```foundation
fn Redraw(self) void
```

###### `Relayout`

Measures and places the widget again on the next frame.

```foundation
fn Relayout(self) void
```

###### `Release`

Takes a child away.

```foundation
fn Release(self, child IsWidget) void
```

#### `DataGridView`

Holds a scrolling grid of items from a list model.

```foundation
struct DataGridView
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `Grid`

Returns the grid.

```foundation
fn Grid(self) GridView
```

###### `MaxColumns`

Returns the most columns.

```foundation
fn MaxColumns(self) u32
```

###### `MinColumns`

Returns the fewest columns.

```foundation
fn MinColumns(self) u32
```

###### `OnBackgroundRightClicked`

Calls a handler with the point of a secondary click on the
background.

```foundation
fn OnBackgroundRightClicked(self, $handler fn(f64, f64) void) void
```

###### `OnItemActivated`

Calls a handler with the position of an activated item.

```foundation
fn OnItemActivated(self, $handler fn(u32) void) void
```

###### `Scroll`

Returns the scrolled window.

```foundation
fn Scroll(self) ScrolledWindow
```

###### `SetFactory`

Builds the item widgets with a factory.

```foundation
fn SetFactory(self, factory IsListItemFactory) void
```

###### `SetMaxColumns`

Changes the most columns.

```foundation
fn SetMaxColumns(self, columns u32) void
```

###### `SetMinColumns`

Changes the fewest columns.

```foundation
fn SetMinColumns(self, columns u32) void
```

###### `SetSelectionModel`

Shows the items of a selection model.

```foundation
fn SetSelectionModel(self, model IsSelectionModel) void
```

#### `DataListView`

Holds a scrolling table of rows from a list model, one column per
field.

```foundation
struct DataListView
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `AddColumn`

Adds a column with a title whose cells come from a factory.

```foundation
fn AddColumn(self, title String, factory IsListItemFactory) ColumnViewColumn
```

###### `Columns`

Returns the table.

```foundation
fn Columns(self) ColumnView
```

###### `EmitGroupToggle`

Asks the owner to open or close a group row.

```foundation
fn EmitGroupToggle(self, group *void) void
```

###### `OnBackgroundRightClicked`

Calls a handler with the point of a secondary click on the
background.

```foundation
fn OnBackgroundRightClicked(self, $handler fn(f64, f64) void) void
```

###### `OnGroupToggleRequested`

Calls a handler with the item of a group row that asks to open or
close.

```foundation
fn OnGroupToggleRequested(self, $handler fn(*void) void) void
```

###### `OnRowActivated`

Calls a handler with the position of an activated row.

```foundation
fn OnRowActivated(self, $handler fn(u32) void) void
```

###### `Scroll`

Returns the scrolled window.

```foundation
fn Scroll(self) ScrolledWindow
```

###### `SetSelectionModel`

Shows the rows of a selection model.

```foundation
fn SetSelectionModel(self, model IsSelectionModel) void
```

#### `DesktopApp`

An installed application: its desktop id, name, description and icon.

```foundation
struct DesktopApp
```

Implements: `Cloner<DesktopApp>`.

Fields:

- `Id String`

  The desktop id, such as org.example.App.desktop.
- `Name String`

  The name of the application.
- `Description String`

  The description, or empty.
- `Icon Option<Icon>`

  The icon, or nothing.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) DesktopApp
```

#### `DesktopPermission`

Holds a permission object for the current desktop user.

```foundation
struct DesktopPermission
```

##### Methods

###### `Allowed`

Reads the current decision from the permission provider.

```foundation
fn Allowed(self) bool
```

###### `Instance`

Returns the instance used to watch changes to the allowed property.

```foundation
fn Instance(self) Object
```

###### `Request`

Requests or releases authorization through the permission provider.

```foundation
fn Request(self, acquire bool, $done fn(bool, String) void) void
```

#### `DetailPane`

Shows a side panel next to the main view, or over it when narrow, with
a swipe from the panel edge to close it.

```foundation
struct DetailPane
```

Fields:

- `Widget Widget`

  Holds the pane.

##### Methods

###### `AttachBackBubble`

Adds a back bubble to the window, shown while the panel covers.

```foundation
fn AttachBackBubble(self, window AppWindow) void
```

###### `MainMinWidth`

Returns the narrowest the main view may be beside the panel.

```foundation
fn MainMinWidth(self) i32
```

###### `OnOverlayModeChanged`

Runs a handler when the panel starts or stops covering the view.

```foundation
fn OnOverlayModeChanged(self, $handler fn() void) void
```

###### `OnPanelClosed`

Runs a handler when the panel finishes closing.

```foundation
fn OnPanelClosed(self, $handler fn() void) void
```

###### `OnPanelRevealedChanged`

Runs a handler as the panel moves.

```foundation
fn OnPanelRevealedChanged(self, $handler fn() void) void
```

###### `OverlayMode`

Tells whether the panel covers the main view.

```foundation
fn OverlayMode(self) bool
```

###### `PanelRevealed`

Tells whether any part of the panel shows.

```foundation
fn PanelRevealed(self) bool
```

###### `PanelWidth`

Returns the width of the panel beside the main view.

```foundation
fn PanelWidth(self) i32
```

###### `RevealPanel`

Tells whether the panel is open or opening.

```foundation
fn RevealPanel(self) bool
```

###### `SetMainMinWidth`

Sets the narrowest the main view may be beside the panel.

```foundation
fn SetMainMinWidth(self, width i32) void
```

###### `SetPanel`

Places a widget in the panel, or empties it.

```foundation
fn SetPanel(self, panel Option<Widget>) void
```

###### `SetPanelWidth`

Sets the width of the panel beside the main view.

```foundation
fn SetPanelWidth(self, width i32) void
```

###### `SetRevealPanel`

Opens or closes the panel.

```foundation
fn SetRevealPanel(self, reveal bool) void
```

#### `DeviceUseWatch`

Watches the device files whose path starts with a prefix, such as
"/dev/video", for being opened and closed, and their folder for devices
that come and go. Changed runs once a burst of events settles.

```foundation
struct DeviceUseWatch
```

Fields:

- `State Object`

  Holds the state of the watch.

##### Methods

###### `Complete`

Tells whether every present device is watched; when not, callers
poll as well.

```foundation
fn Complete(self) bool
```

###### `Stop`

Stops the watch and closes its descriptor.

```foundation
fn Stop(self) void
```

#### `DiffView`

Shows a unified diff read-only: added lines on green, removed lines on
red, hunk headers in blue and file headers dimmed.

```foundation
struct DiffView
```

Fields:

- `Root Box`

  Holds the view with its scrolled window, ready to place.
- `Source SourceView`

  Holds the source view showing the diff.

##### Methods

###### `Clear`

Empties the view.

```foundation
fn Clear(self) void
```

###### `ShowDiff`

Shows a diff and colours its lines.

```foundation
fn ShowDiff(self, diff String) void
```

###### `ShowMessage`

Shows a message instead of a diff.

```foundation
fn ShowMessage(self, message String) void
```

#### `DockMenu`

Publishes a menu of entries the dock shows for the application.

Choosing an entry posts code with a text item holding the entry id;
read it with ItemText.

```foundation
struct DockMenu
```

##### Methods

###### `AddItem`

Adds an entry; an empty icon shows none.

```foundation
fn AddItem(&self, id String, label String, icon String) void
```

###### `AddSeparator`

Adds a line between entries.

```foundation
fn AddSeparator(&self) void
```

###### `Clear`

Forgets every entry; Publish sends the new ones.

```foundation
fn Clear(&self) void
```

###### `Publish`

Sends the entries to the dock, now and whenever it starts again.

```foundation
fn Publish(self) void
```

###### `Unpublish`

Takes the menu away from the dock.

```foundation
fn Unpublish(self) void
```

#### `DragLift`

Holds the lift of a drag source: the item dims in place and a card of
it lifts under the pointer, then the item springs back when dropped.

```foundation
struct DragLift
```

Fields:

- `Source DragSource`

  Holds the drag source.

##### Methods

###### `OnLifted`

Calls a handler with the card each time it lifts.

```foundation
fn OnLifted(self, $handler fn(MotionBin) void) void
```

###### `SetUseIcon`

Shows or hides the card of the item under the pointer.

```foundation
fn SetUseIcon(self, enabled bool) void
```

###### `UseIcon`

Tells whether the drag shows a card of the item.

```foundation
fn UseIcon(self) bool
```

#### `DrawnNumbers`

Animates numbers kept on a widget with SetObjectNumber, redrawing it
on every frame, for custom drawn widgets.

```foundation
struct DrawnNumbers
```

Implements: `Animatable`.

##### Methods

###### `AnimatedObject`

Returns the widget the numbers live on.

```foundation
fn AnimatedObject(self) *void
```

###### `ClockWidget`

Returns the widget whose frame clock drives the animation.

```foundation
fn ClockWidget(self) *void
```

###### `ReadNumber`

Reads a number.

```foundation
fn ReadNumber(self, property String) f64
```

###### `WriteNumber`

Writes a number and redraws the widget.

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `DriveHealth`

The health record of one drive.

```foundation
struct DriveHealth
```

Fields:

- `Key String`

  Holds the stable key of the drive.
- `Device String`

  Holds the device node when connected, or empty.
- `Name String`

  Holds the model name.
- `Serial String`

  Holds the serial number.
- `Size u64`

  Holds the size in bytes.
- `Condition DriveCondition`

  Holds how the drive is doing.
- `Reasons List`

  Holds the reasons behind the condition.
- `LastSeen i64`

  Holds when the drive was last seen, in Unix seconds.
- `RealSize u64`

  Holds the real capacity when it is smaller than the reported one.

#### `DriveHealthMonitor`

Follows the health service and reports every change.

```foundation
struct DriveHealthMonitor
```

Fields:

- `Subscription u32`

  Holds the subscription on the system bus.

#### `EdgeSheet`

Holds a panel that slides in from an edge of a host over a dimming
scrim, following an edge swipe. Its state lives on its widget.

```foundation
struct EdgeSheet
```

Fields:

- `Widget Widget`

  Holds the sheet widget, laid over the host.
- `Swipe EdgeSwipe`

  Holds the swipe that moves the sheet.

##### Methods

###### `CanOpen`

Tells whether a swipe may open the closed sheet.

```foundation
fn CanOpen(self) bool
```

###### `Child`

Returns the content of the sheet, if any.

```foundation
fn Child(self) Option<Widget>
```

###### `Edge`

Returns the edge the sheet slides from.

```foundation
fn Edge(self) PackType
```

###### `EdgeZone`

Returns the width in pixels of the edge strip where a swipe starts.

```foundation
fn EdgeZone(self) i32
```

###### `FromStart`

Tells whether the sheet slides from the start edge.

```foundation
fn FromStart(self) bool
```

###### `Gap`

Returns the space in pixels the open sheet leaves uncovered.

```foundation
fn Gap(self) i32
```

###### `Revealed`

Tells whether the sheet is open or opening.

```foundation
fn Revealed(self) bool
```

###### `SetCanOpen`

Allows or refuses opening the closed sheet with a swipe.

```foundation
fn SetCanOpen(self, canOpen bool) void
```

###### `SetChild`

Sets the content of the sheet, replacing the previous one.

```foundation
fn SetChild(self, child Option<Widget>) void
```

###### `SetEdgeZone`

Sets the width in pixels of the edge strip where a swipe starts.

```foundation
fn SetEdgeZone(self, zone i32) void
```

###### `SetGap`

Sets the space in pixels the open sheet leaves uncovered.

```foundation
fn SetGap(self, gap i32) void
```

###### `SetRevealed`

Opens or closes the sheet with a spring.

```foundation
fn SetRevealed(self, revealed bool) void
```

#### `EdgeSwipe`

Follows a horizontal touch swipe from an edge of a host widget and
springs to open or closed when the finger lifts. Its state lives on its
gesture, so copies of the handle share it.

```foundation
struct EdgeSwipe
```

##### Methods

###### `Detach`

Stops any spring and takes the gesture off its host.

```foundation
fn Detach(self) void
```

###### `Direction`

Returns 1 when opening moves right and -1 when it moves left.

```foundation
fn Direction(self) i32
```

###### `Distance`

Returns the distance in pixels between closed and open.

```foundation
fn Distance(self) i32
```

###### `Enabled`

Tells whether new swipes may start.

```foundation
fn Enabled(self) bool
```

###### `IsOpen`

Tells whether the swipe rests open.

```foundation
fn IsOpen(self) bool
```

###### `OnBeginTrack`

Runs a handler when a finger takes hold of the swipe.

```foundation
fn OnBeginTrack(self, $handler fn() void) void
```

###### `OnProgress`

Runs a handler each time the progress changes.

```foundation
fn OnProgress(self, $handler fn() void) void
```

###### `OnSettled`

Runs a handler with the resting state each time the swipe settles
open or closed.

```foundation
fn OnSettled(self, $handler fn(bool) void) void
```

###### `Progress`

Returns how far open the swipe is, from 0 to 1.

```foundation
fn Progress(self) f64
```

###### `SetAccept`

Sets the test a touch at a point must pass to start a swipe; with
none set, no swipe starts.

```foundation
fn SetAccept(self, $accept fn(f64, f64) bool) void
```

###### `SetDirection`

Sets which way opening moves: 1 right, -1 left.

```foundation
fn SetDirection(self, direction i32) void
```

###### `SetDistance`

Sets the distance in pixels between closed and open.

```foundation
fn SetDistance(self, distance i32) void
```

###### `SetEnabled`

Allows or refuses new swipes.

```foundation
fn SetEnabled(self, enabled bool) void
```

###### `SetOpen`

Opens or closes the swipe, with a spring or at once.

```foundation
fn SetOpen(self, value bool, animate bool) void
```

###### `Settling`

Tells whether a spring is moving the swipe to its target.

```foundation
fn Settling(self) bool
```

###### `Target`

Returns where the swipe is heading: 0 closed, 1 open.

```foundation
fn Target(self) f64
```

###### `Tracking`

Tells whether a finger is moving the swipe.

```foundation
fn Tracking(self) bool
```

#### `EmailRow`

Holds an EntryRow that validates its input as an email address.

```foundation
struct EmailRow
```

Fields:

- `Row EntryRow`

  Holds the underlying EntryRow.

##### Methods

###### `SetText`

Sets the email text and updates validation state.

```foundation
fn SetText(self, value String) void
```

###### `Text`

Returns the current email text.

```foundation
fn Text(self) String
```

###### `Valid`

Returns whether the current text is a valid email address.

```foundation
fn Valid(self) bool
```

#### `Emitter`

Posts application messages from widget callbacks.

An Emitter is a plain value: callbacks capture it and post a numeric
message, and the application loop handles the message with its state.

```foundation
struct Emitter
```

##### Methods

###### `Emit`

Posts a message.

```foundation
fn Emit(self, code u64) void
```

###### `EmitWith`

Posts a message together with an instance the receiver gets.

```foundation
fn EmitWith(self, code u64, item IsObject) void
```

###### `Handler`

Returns a callback that posts a message.

```foundation
fn Handler(self, code u64) fn() void
```

#### `EntryRow`

Holds a row that edits one line of text: an action row whose title
sits above the field. Clicking the row focuses the field.

```foundation
struct EntryRow
```

Fields:

- `Row ListBoxRow`

  Holds the list row.
- `Entry Entry`

  Holds the text field.

##### Methods

###### `Action`

Returns the row as an action row, to set its icon or subtitle.

```foundation
fn Action(self) ActionRow
```

###### `AddSuffix`

Adds a widget at the end of the row.

```foundation
fn AddSuffix(self, widget IsWidget) void
```

###### `GrabFocus`

Moves the keyboard focus into the field.

```foundation
fn GrabFocus(self) bool
```

###### `OnChanged`

Calls a handler whenever the text changes.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `OnEntryActivated`

Calls a handler when Enter is pressed in the field.

```foundation
fn OnEntryActivated(self, $handler fn() void) void
```

###### `SetIconName`

Shows an icon before the title.

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetStatusIcon`

Shows a small status icon at the end of the row, or hides it when
the name is empty.

```foundation
fn SetStatusIcon(self, iconName String) void
```

###### `SetText`

Replaces the text in the field.

```foundation
fn SetText(self, value String) void
```

###### `Text`

Returns the text in the field.

```foundation
fn Text(self) String
```

#### `Event`

Carries one application message and an optional instance with it.

```foundation
struct Event
```

Fields:

- `Code u64`

  Identifies the message.
- `Item Option<Object>`

  Holds an instance that came with the message, such as a chosen file.

##### Methods

###### `HasItem`

Reports whether an instance came with the message.

```foundation
fn HasItem(self) bool
```

###### `ItemPointer`

Returns the native instance that came with the message, or null.

SAFETY: the pointer is valid while the event is alive.

```foundation
fn ItemPointer(self) *void
```

#### `EventQueue`

Holds widget events for a controller with its own dispatch loop.

```foundation
struct EventQueue
```

##### Methods

###### `Emitter`

Returns a sender valid until the queue is released.

```foundation
fn Emitter(self) Emitter
```

###### `Next`

Takes the next event without iterating the main context.

```foundation
fn Next(self) Option<Event>
```

#### `ExpanderRow`

Holds a row that reveals more rows below it when clicked.

```foundation
struct ExpanderRow
```

Fields:

- `Action ActionRow`

  Holds the header row.

##### Methods

###### `AddRow`

Adds a row inside.

```foundation
fn AddRow(self, row IsWidget) void
```

###### `ClearRows`

Removes every row inside.

```foundation
fn ClearRows(self) void
```

###### `Expanded`

Tells whether the inner rows are shown.

```foundation
fn Expanded(self) bool
```

###### `OnExpandedChanged`

Calls a handler whenever the row opens or closes.

```foundation
fn OnExpandedChanged(self, $handler fn() void) void
```

###### `Row`

Returns the list row to add to a group.

```foundation
fn Row(self) ListBoxRow
```

###### `SetExpanded`

Shows or hides the inner rows.

```foundation
fn SetExpanded(self, expanded bool) void
```

#### `Export`

Keeps an object exported until it is dropped.

```foundation
struct Export
```

##### Methods

###### `KeepOn`

Hands the export to an object: it lasts until the object dies or
ForgetObjectData drops the key.

SAFETY: the pointer must be a live GObject.

```foundation
fn KeepOn(&self, instance *void, key String) void
```

#### `FindReplaceBar`

Holds a find bar that slides down over a document, with an optional
replace row.

```foundation
struct FindReplaceBar
```

Fields:

- `Box Box`

  Holds the bar.

##### Methods

###### `FindText`

Returns the text searched for.

```foundation
fn FindText(self) String
```

###### `OnClosed`

Calls a handler when the bar closes.

```foundation
fn OnClosed(self, $handler fn() void) void
```

###### `OnFindNext`

Calls a handler with the query to find the next match.

```foundation
fn OnFindNext(self, $handler fn(String) void) void
```

###### `OnFindPrevious`

Calls a handler with the query to find the previous match.

```foundation
fn OnFindPrevious(self, $handler fn(String) void) void
```

###### `OnReplaceAll`

Calls a handler with the query and replacement for every match.

```foundation
fn OnReplaceAll(self, $handler fn(String, String) void) void
```

###### `OnReplaceOne`

Calls a handler with the query and replacement for one match.

```foundation
fn OnReplaceOne(self, $handler fn(String, String) void) void
```

###### `OpenFind`

Opens the bar on the find field.

```foundation
fn OpenFind(self) void
```

###### `OpenReplace`

Opens the bar with the replace row, on the replace field.

```foundation
fn OpenReplace(self) void
```

###### `ReplaceText`

Returns the replacement text.

```foundation
fn ReplaceText(self) String
```

###### `RevealChild`

Tells whether the bar is shown.

```foundation
fn RevealChild(self) bool
```

###### `SetFindText`

Replaces the text searched for.

```foundation
fn SetFindText(self, value String) void
```

###### `SetMatchInfo`

Shows which match is current out of how many, or that none matched.

```foundation
fn SetMatchInfo(self, current i32, total i32) void
```

###### `SetRevealChild`

Shows or hides the bar.

```foundation
fn SetRevealChild(self, reveal bool) void
```

#### `FixedWidth`

A box that always asks for the same width whatever its child needs,
clips the child, and gives it the height it needs at that width. Name
is used in the warning logged when the child is wider.

```foundation
struct FixedWidth
```

Fields:

- `Root Box`

  Holds the box.

##### Methods

###### `SetWidth`

Changes the width the box asks for.

```foundation
fn SetWidth(self, width i32) void
```

###### `Width`

Returns the width the box asks for.

```foundation
fn Width(self) i32
```

#### `FloatingFormatBar`

Holds a bar of text formats that floats over a selection without taking
the focus from the text.

```foundation
struct FloatingFormatBar
```

Fields:

- `Popover Popover`

  Holds the popover.
- `TextColor ColorPickerButton`

  Holds the text colour picker.
- `Highlight ColorPickerButton`

  Holds the highlight colour picker.

##### Methods

###### `OnAlignmentChanged`

Calls a handler with the alignment picked.

```foundation
fn OnAlignmentChanged(self, $handler fn(Justification) void) void
```

###### `OnColorChanged`

Calls a handler with text or highlight and the colour chosen.

```foundation
fn OnColorChanged(self, $handler fn(String, Color) void) void
```

###### `OnFormatToggled`

Calls a handler with a format name (bold, italic, underline or
strikethrough) and whether it is on, each time one is toggled.

```foundation
fn OnFormatToggled(self, $handler fn(String, bool) void) void
```

###### `OnLinkRequested`

Calls a handler when a link is asked for.

```foundation
fn OnLinkRequested(self, $handler fn() void) void
```

###### `SetAlignment`

Shows one alignment as picked.

```foundation
fn SetAlignment(self, justification Justification) void
```

###### `SetFormatState`

Shows a format as on or off without reporting it.

```foundation
fn SetFormatState(self, format String, active bool) void
```

###### `ShowAtRect`

Shows the bar above a rectangle of its parent unless it is open.

```foundation
fn ShowAtRect(self, rect Rectangle) void
```

#### `FloatingPanel`

Holds a panel floating over an overlay, moved by its top strip and
resized by its corner grip.

```foundation
struct FloatingPanel
```

Fields:

- `Root Box`

  Holds the panel.

##### Methods

###### `Dismiss`

Takes the panel off the overlay.

```foundation
fn Dismiss(self) void
```

###### `IsShown`

Tells whether the panel is shown.

```foundation
fn IsShown(self) bool
```

###### `Place`

Shows the panel at a spot of the overlay and focuses its content.

```foundation
fn Place(self, x i32, y i32) void
```

###### `SetContent`

Sets the content of the panel.

```foundation
fn SetContent(self, widget IsWidget) void
```

###### `SetSize`

Sets the size of the panel.

```foundation
fn SetSize(self, width i32, height i32) void
```

###### `SetTitle`

Sets the title shown at the top left; empty hides it.

```foundation
fn SetTitle(self, value String) void
```

#### `FocusOrigin`

Remembers where focus was inside a window: the widget, its focus key
and its child index path from the window root.

```foundation
struct FocusOrigin
```

Fields:

- `Key Option<String>`

  Holds the focus key of the widget, if it has one.
- `Path Vec<i32>`

  Holds the child index of each step from the root to the widget.

##### Methods

###### `BestKeyed`

Finds the widget under root with the same focus key whose path
shares the most steps; sibling tells whether it sits beside the
remembered widget or replaces it.

```foundation
fn BestKeyed(self, root IsWidget, &sibling bool) Option<Widget>
```

###### `Follow`

Walks the remembered path from root and returns the deepest widget
still there, or nothing when even the first step is gone.

```foundation
fn Follow(self, root IsWidget) Option<Widget>
```

###### `SharedDepth`

Returns how many leading steps a candidate's path shares with this one.

```foundation
fn SharedDepth(self, candidate IsWidget, root IsWidget) i32
```

###### `Widget`

Returns the widget while it is alive.

```foundation
fn Widget(self) Option<Widget>
```

#### `FocusRing`

Draws a ring around the focused widget of a window while focus is
shown, gliding from one widget to the next.

```foundation
struct FocusRing
```

Fields:

- `Widget Widget`

  Holds the ring layer, laid over the window content.

##### Methods

###### `Refresh`

Follows the focus of the window again.

```foundation
fn Refresh(self) void
```

###### `Shown`

Tells whether the ring shows.

```foundation
fn Shown(self) bool
```

###### `Target`

Returns the widget the ring is around, if any.

```foundation
fn Target(self) Option<Widget>
```

#### `Fold`

Follows the hinge, lid and tablet switch of a foldable or convertible
device; one instance is shared by the whole process.

```foundation
struct Fold
```

##### Methods

###### `Clamshell`

Tells whether the device is a flip phone.

```foundation
fn Clamshell(self) bool
```

###### `Convertible`

Tells whether the device is a convertible laptop.

```foundation
fn Convertible(self) bool
```

###### `Description`

Returns the description of the device, if it folds.

```foundation
fn Description(self) Option<FoldDescription>
```

###### `DisconnectChanged`

Removes a handler added with OnChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Foldable`

Tells whether the device folds or converts.

```foundation
fn Foldable(self) bool
```

###### `HingeAngle`

Returns the hinge angle in degrees, negative when unknown.

```foundation
fn HingeAngle(self) f64
```

###### `HingeCrosses`

Tells whether the hinge crosses a monitor while half open.

```foundation
fn HingeCrosses(self, monitor Option<Monitor>) bool
```

###### `HingeCrossesOutput`

Tells whether the hinge crosses an output while half open.

```foundation
fn HingeCrossesOutput(self, connector String, width i32, height i32) bool
```

###### `HingeIsVertical`

Tells whether the hinge runs vertically across a monitor.

```foundation
fn HingeIsVertical(self, monitor Monitor) bool
```

###### `HingeIsVerticalFor`

Tells whether the hinge is vertical on a screen of this size.

```foundation
fn HingeIsVerticalFor(self, width i32, height i32) bool
```

###### `HingeOffset`

Finds where a vertical hinge crosses a widget of a maximized or
fullscreen window, as an x offset inside the widget.

```foundation
fn HingeOffset(self, widget IsWidget, &offset i32) bool
```

###### `IsCover`

Tells whether a monitor is the cover screen.

```foundation
fn IsCover(self, monitor Option<Monitor>) bool
```

###### `IsCoverOutput`

Tells whether an output is the cover screen.

```foundation
fn IsCoverOutput(self, connector String, width i32, height i32) bool
```

###### `IsInner`

Tells whether a monitor is the inner screen.

```foundation
fn IsInner(self, monitor Option<Monitor>) bool
```

###### `IsInnerOutput`

Tells whether an output is the inner screen.

```foundation
fn IsInnerOutput(self, connector String, width i32, height i32) bool
```

###### `OnChanged`

Calls a handler with the previous posture whenever it changes and
returns an id for DisconnectChanged.

```foundation
fn OnChanged(self, $handler fn(FoldPosture) void) i32
```

###### `Posture`

Returns the current posture.

```foundation
fn Posture(self) FoldPosture
```

###### `Tabletop`

Finds where a horizontal hinge crosses a widget of a maximized or
fullscreen window, as a y offset inside the widget.

```foundation
fn Tabletop(self, widget IsWidget, &offset i32) bool
```

###### `Update`

Applies a new lid state, hinge angle and tablet switch.

```foundation
fn Update(self, lidClosed bool, hingeAngle f64, tabletMode bool) void
```

###### `WantsGlance`

Tells whether a monitor should show the glance face of a flip phone.

```foundation
fn WantsGlance(self, monitor Option<Monitor>) bool
```

###### `WantsGlanceOutput`

Tells whether an output should show the glance face of a flip phone.

```foundation
fn WantsGlanceOutput(self, connector String, width i32, height i32) bool
```

###### `WantsTablet`

Tells whether a monitor should be laid out as a tablet.

```foundation
fn WantsTablet(self, monitor Option<Monitor>) bool
```

###### `WantsTabletOutput`

Tells whether an output should be laid out as a tablet.

```foundation
fn WantsTabletOutput(self, connector String, width i32, height i32) bool
```

#### `FoldDescription`

Describes a foldable, convertible or clamshell device.

```foundation
struct FoldDescription
```

Fields:

- `Id String`

  Holds the catalog id.
- `Inner FoldScreen`

  Holds the main screen, shown when open.
- `HasCover bool`

  Tells whether the device has an outer screen.
- `Cover FoldScreen`

  Holds the outer screen when HasCover is set.
- `HingeSplitsLongSide bool`

  Tells whether the hinge runs across the long side of the inner screen.
- `Convertible bool`

  Tells whether the device is a laptop that turns into a tablet.
- `Clamshell bool`

  Tells whether the device is a flip phone.

##### Methods

###### `HingeIsVertical`

Tells whether the hinge is vertical for a screen of this size.

```foundation
fn HingeIsVertical(self, width i32, height i32) bool
```

###### `IsCover`

Tells whether an output is the cover screen.

```foundation
fn IsCover(self, connector String, width i32, height i32) bool
```

###### `IsInner`

Tells whether an output is the inner screen.

```foundation
fn IsInner(self, connector String, width i32, height i32) bool
```

#### `FoldScreen`

Describes one screen of a foldable device, by connector or by size.

```foundation
struct FoldScreen
```

Fields:

- `Connector String`

  Holds the connector, empty to match by size only.
- `LongSide i32`

  Holds the longer side in pixels.
- `ShortSide i32`

  Holds the shorter side in pixels.

##### Methods

###### `Matches`

Tells whether an output with this connector and size is this screen.

```foundation
fn Matches(self, name String, width i32, height i32) bool
```

#### `FormFactor`

Tracks the form factor of the device and of each output, from the
environment, the desktop settings, the hardware and dev.sinty.Core1.

```foundation
struct FormFactor
```

##### Methods

###### `Choose`

Stores a form factor id, or auto, for the device; tells whether the
settings took it.

```foundation
fn Choose(self, id String) bool
```

###### `ChooseForOutput`

Stores a form factor id, or auto, for an output; tells whether the
settings took it.

```foundation
fn ChooseForOutput(self, connector String, id String) bool
```

###### `Configurable`

Tells whether the form factor can be chosen in the settings.

```foundation
fn Configurable(self) bool
```

###### `DisconnectChanged`

Removes a handler added with OnChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `DisconnectOutputsChanged`

Removes a handler added with OnOutputsChanged.

```foundation
fn DisconnectOutputsChanged(self, id i32) void
```

###### `ForMonitor`

Returns the form factor of a monitor: projections and per-output
choices first, the device form factor on the main monitor, then
the fold state and the screen size.

```foundation
fn ForMonitor(self, monitor Option<Monitor>) FormFactorKind
```

###### `Forced`

Tells whether the environment forces the form factor.

```foundation
fn Forced(self) bool
```

###### `Kind`

Returns the form factor of the device.

```foundation
fn Kind(self) FormFactorKind
```

###### `OnChanged`

Calls a handler with the previous form factor whenever it changes;
returns the id to pass to DisconnectChanged.

```foundation
fn OnChanged(self, $handler fn(FormFactorKind) void) i32
```

###### `OnOutputsChanged`

Calls a handler whenever outputs or their form factors change;
returns the id to pass to DisconnectOutputsChanged.

```foundation
fn OnOutputsChanged(self, $handler fn() void) i32
```

###### `OutputPreference`

Returns the form factor chosen for an output, or auto.

```foundation
fn OutputPreference(self, connector String) String
```

###### `OutputsConfigurable`

Tells whether per-output form factors can be chosen in the settings.

```foundation
fn OutputsConfigurable(self) bool
```

###### `Preference`

Returns the chosen preference: a form factor id or auto.

```foundation
fn Preference(self) String
```

#### `Glass`

Holds the parameters of native glass.

```foundation
struct Glass
```

Fields:

- `Blur f64`

  Holds the blur radius.
- `Refraction f64`

  Holds how far the rim bends what is behind it.
- `Bezel f64`

  Holds the width of the bending rim.
- `Zoom f64`

  Holds the magnification.
- `Saturation f64`

  Holds the colour saturation.
- `Opacity f64`

  Holds the opacity.

##### Methods

###### `Append`

Draws this glass inside a rounded rectangle of a snapshot and tells
whether native glass drew it.

```foundation
fn Append(self, snapshot Snapshot, x f64, y f64, width f64, height f64, radius f64) bool
```

###### `Apply`

Puts this glass behind a widget and tells whether native glass is
available; zero opacity removes it.

```foundation
fn Apply(self, widget IsWidget) bool
```

###### `WithOpacity`

Returns the same glass with another opacity.

```foundation
fn WithOpacity(self, opacity f64) Glass
```

#### `GlassBin`

Holds a widget drawn over native glass; without native glass it keeps
the plain style of its CSS.

```foundation
struct GlassBin
```

Fields:

- `Widget Widget`

  Holds the widget.

##### Methods

###### `ClearChild`

Removes the child.

```foundation
fn ClearChild(self) void
```

###### `Material`

Returns the material.

```foundation
fn Material(self) GlassMaterial
```

###### `SetChild`

Replaces the child.

```foundation
fn SetChild(self, child IsWidget) void
```

###### `SetMaterial`

Changes the material.

```foundation
fn SetMaterial(self, material GlassMaterial) void
```

#### `GlassIndicator`

Draws the pill that springs between the options of a switcher; it
lifts while it moves and stretches with its speed.

```foundation
struct GlassIndicator
```

##### Methods

###### `Draw`

Draws the pill; the host calls it from its draw handler.

```foundation
fn Draw(self, snapshot Snapshot) void
```

###### `MoveTo`

Moves the pill to an option of the host, springing when the host
shows and motion is allowed.

```foundation
fn MoveTo(self, option Option<Widget>) void
```

###### `SetTint`

Sets the colour of the pill.

```foundation
fn SetTint(self, color Color) void
```

###### `Tint`

Returns the colour of the pill.

```foundation
fn Tint(self) Color
```

#### `GlassTuning`

Holds the glass tuning the user picks in Settings, each from 0 to 1.

```foundation
struct GlassTuning
```

Fields:

- `Vibrancy f64`

  Holds how much colour glass gains.
- `Refraction f64`

  Holds how much glass bends what is behind it.
- `Highlight f64`

  Holds how bright the rim highlight is.
- `Mode String`

  Holds the background effect: "disabled", "glass", "blur" or
  "liquid".

#### `GlassTuningWatch`

Holds a watch on the glass tuning; dropping it stops the handler.

```foundation
struct GlassTuningWatch
```

#### `GlobalMenu`

Follows whether the desktop shows application menus in its top panel:
the shell runs and its global menu is on. An application then offers
no menu button of its own.

```foundation
struct GlobalMenu
```

##### Methods

###### `InUse`

Tells whether the top panel shows the menus.

```foundation
fn InUse(self) bool
```

###### `Refresh`

Reads again whether the shell runs, after a change was posted.

```foundation
fn Refresh(&self) void
```

#### `GlobalMenuBar`

Shows the top level entries of a menu model as a row of buttons; each
opens its submenu in a popover, and moving the pointer across the row
while one is open opens the next. Entries run through action groups
registered by prefix.

```foundation
struct GlobalMenuBar
```

Fields:

- `Box Box`

  Holds the row.

##### Methods

###### `RegisterActionGroup`

Registers the action group that runs entries named prefix.action;
none removes it.

```foundation
fn RegisterActionGroup(self, prefix String, group Option<ActionGroup>) void
```

###### `UpdateModel`

Rebuilds the row from a menu model; none clears it.

```foundation
fn UpdateModel(self, model Option<MenuModel>) void
```

#### `GridCell`

Holds a grid cell position.

```foundation
struct GridCell
```

Fields:

- `X i32`

  Holds the horizontal position.
- `Y i32`

  Holds the vertical position.

#### `HingeParts`

Splits a height between a top child and a bottom one sized to its
natural height; on a half-open foldable the split follows the hinge.

```foundation
struct HingeParts
```

Fields:

- `TopHeight i32`

  Holds the height of the top child.
- `BottomY i32`

  Holds where the bottom child starts.
- `BottomHeight i32`

  Holds the height of the bottom child.

#### `HingeSplit`

Holds a widget with a top and a bottom child that splits on the hinge
of a foldable standing half open, and stacks them otherwise.

```foundation
struct HingeSplit
```

Fields:

- `Widget Widget`

  Holds the widget.

##### Methods

###### `Bottom`

Returns the bottom child.

```foundation
fn Bottom(self) Option<Widget>
```

###### `OnTabletopChanged`

Calls a handler whenever Tabletop changes.

```foundation
fn OnTabletopChanged(self, $handler fn(bool) void) void
```

###### `OverlayBottom`

Tells whether the bottom child floats over the top one instead of
taking space from it.

```foundation
fn OverlayBottom(self) bool
```

###### `SetBottom`

Changes the bottom child.

```foundation
fn SetBottom(self, child Option<Widget>) void
```

###### `SetOverlayBottom`

Lets the bottom child float over the top one, or not.

```foundation
fn SetOverlayBottom(self, overlay bool) void
```

###### `SetTop`

Changes the top child.

```foundation
fn SetTop(self, child Option<Widget>) void
```

###### `Tabletop`

Tells whether the split currently follows the hinge.

```foundation
fn Tabletop(self) bool
```

###### `Top`

Returns the top child.

```foundation
fn Top(self) Option<Widget>
```

#### `HostedEmitter`

Delivers application messages inside a GLib main loop that another
program runs, such as a C or Vala application hosting a Foundation
widget.

Widgets post to Emitter as they would in a Foundation application, and
the handler gets each message from the main loop as soon as it is
posted.

```foundation
struct HostedEmitter
```

##### Methods

###### `Emitter`

Returns the emitter widgets post to.

```foundation
fn Emitter(self) Emitter
```

#### `HotCornerHit`

Holds what a pointer position means for the hot corners.

```foundation
struct HotCornerHit
```

Fields:

- `Corner i32`

  Holds the corner the pointer hints at, or -1.
- `Arm bool`

  Tells whether the action of that corner should arm.

#### `HoverControls`

Lays a row of bubbles over a content widget: window controls placed
after the button layout preference, and the app bubbles. Under
server-side decorations or the classic titlebar the app bubbles go to
the tool row of the window instead.

```foundation
struct HoverControls
```

Fields:

- `Root Box`

  Holds the widget to place.

##### Methods

###### `Add`

Adds a bubble at the end of the row.

```foundation
fn Add(self, widget IsWidget) void
```

###### `AddCloseMenuItem`

Adds an item to the menu the close bubble opens. With no items the
close bubble closes the window directly.

```foundation
fn AddCloseMenuItem(self, label String, icon String, $handler fn() void) void
```

###### `AddCloseMenuSeparator`

Adds a separator to the menu the close bubble opens.

```foundation
fn AddCloseMenuSeparator(self) void
```

###### `AddSeparator`

Adds a separator between groups of bubbles.

```foundation
fn AddSeparator(self) void
```

###### `AddSuggestedButton`

Adds the accent bubble of the main action.

```foundation
fn AddSuggestedButton(self, label String, $handler fn() void) Button
```

###### `AddTextButton`

Adds a plain text bubble.

```foundation
fn AddTextButton(self, label String, $handler fn() void) Button
```

###### `CollapseSearch`

Closes the expanded search and clears its text.

```foundation
fn CollapseSearch(self) void
```

###### `HasOwnSidebarToggle`

Tells whether the app added its own sidebar toggle.

```foundation
fn HasOwnSidebarToggle(self) bool
```

###### `IsSsdBypass`

Tells whether the bubbles go to the tool row of the window.

```foundation
fn IsSsdBypass(self) bool
```

###### `MarkAppMenu`

Marks the bubble of the app menu, kept on welcome pages.

```foundation
fn MarkAppMenu(self, bubble IsWidget) void
```

###### `MarkTrailing`

Places a bubble at the far end of the row.

```foundation
fn MarkTrailing(self, bubble IsWidget) void
```

###### `SearchExpanded`

Tells whether a collapsed search is expanded across the row.

```foundation
fn SearchExpanded(self) bool
```

###### `SetBubblePriority`

Sets how long a bubble stays in a narrow row; lower moves first.

```foundation
fn SetBubblePriority(self, bubble IsWidget, priority i32) void
```

###### `SetCompactControls`

Keeps only the close and maximize bubbles, for phone widths.

```foundation
fn SetCompactControls(self, compact bool) void
```

###### `SetContent`

Sets the content under the bubbles.

```foundation
fn SetContent(self, widget IsWidget) void
```

###### `SetRowHidden`

Fades the whole row out, or back in.

```foundation
fn SetRowHidden(self, hidden bool) void
```

###### `SetSidebarToggle`

Places the sidebar toggle at the start of the row.

```foundation
fn SetSidebarToggle(self, toggle Button) void
```

###### `SetTv`

Drops the window controls on a TV, where the remote closes apps.

```foundation
fn SetTv(self, tv bool) void
```

###### `SetWelcome`

Hides every bubble but the app menu while a welcome page shows.

```foundation
fn SetWelcome(self, welcome bool) void
```

#### `Hsv`

Holds a colour as hue in degrees from 0 to 360, saturation and value
from 0 to 1.

```foundation
struct Hsv
```

Fields:

- `Hue f64`

  Holds the hue in degrees.
- `Saturation f64`

  Holds the saturation.
- `Value f64`

  Holds the value.

#### `HubCardActions`

Routes card actions back to the item provider.

```foundation
struct HubCardActions
```

##### Methods

###### `Invoke`

Invokes an action by name, including attachment indices.

```foundation
fn Invoke(self, id String) void
```

#### `IconButton`

Holds a frameless button showing one icon.

```foundation
struct IconButton
```

Fields:

- `Button Button`

  Holds the button.

##### Methods

###### `Icon`

Returns the icon name.

```foundation
fn Icon(self) String
```

###### `OnClicked`

Runs a handler when the button is clicked.

```foundation
fn OnClicked(self, $handler fn() void) void
```

###### `SetIcon`

Changes the icon.

```foundation
fn SetIcon(self, icon String) void
```

###### `SetIconSize`

Changes the icon size in pixels.

```foundation
fn SetIconSize(self, size i32) void
```

#### `IconHover`

Plays the motion of an icon when the pointer rests on it, once per
visit.

```foundation
struct IconHover
```

Fields:

- `State Object`

  Holds the object the hover state lives on.

##### Methods

###### `Activated`

Plays the motion for a click unless the hover already played it.

```foundation
fn Activated(self, image Option<Image>) void
```

###### `Entered`

Starts the wait for a pointer that entered over an image; detail
scales how much of the motion plays.

```foundation
fn Entered(self, image Option<Image>, detail f64) void
```

###### `Left`

Stops the wait as the pointer leaves.

```foundation
fn Left(self) void
```

#### `ImageViewer`

Holds a full-screen viewer for a set of images that may still be
loading, with zoom, pan, pinch and arrow keys.

```foundation
struct ImageViewer
```

Fields:

- `Window Window`

  Holds the window.

##### Methods

###### `SetImage`

Shows an image that finished loading at an index.

```foundation
fn SetImage(self, index i32, paintable IsPaintable) void
```

#### `InspectorPanel`

Holds a side panel of tabbed pages: primary pages get a tab, secondary
ones open from a menu and show a back button in the header.

```foundation
struct InspectorPanel
```

Fields:

- `Widget Widget`

  Holds the panel.
- `Stack Stack`

  Holds the pages.
- `Switcher SidebarTabs`

  Holds the tabs of the primary pages.
- `Top Box`

  Holds a slot under the header for controls shared by every page.

##### Methods

###### `AddPage`

Adds a page; a primary page gets a tab, a secondary one a menu item.

```foundation
fn AddPage(self, name String, title String, icon String, content IsWidget, primary bool) void
```

###### `CompactTabs`

Tells whether tabs take their own width instead of equal shares.

```foundation
fn CompactTabs(self) bool
```

###### `OnPageChosen`

Runs a handler when someone picks a page from a tab, the menu or
the back button. The handler decides whether to show it.

```foundation
fn OnPageChosen(self, $handler fn(String) void) void
```

###### `Page`

Returns the name of the page shown.

```foundation
fn Page(self) String
```

###### `RemovePage`

Removes a page and its tab or menu item.

```foundation
fn RemovePage(self, name String) void
```

###### `ScrollPages`

Tells whether each page scrolls on its own.

```foundation
fn ScrollPages(self) bool
```

###### `SetCompactTabs`

Lets tabs take their own width instead of equal shares.

```foundation
fn SetCompactTabs(self, compact bool) void
```

###### `SetPage`

Shows a page; a secondary page shows its title and a back button.

```foundation
fn SetPage(self, name String) void
```

###### `SetScrollPages`

Makes each page added afterwards scroll on its own.

```foundation
fn SetScrollPages(self, scroll bool) void
```

#### `Invocation`

Holds a D-Bus method call that waits for its reply.

Reply exactly once with Return or Fail; the call is released then.

```foundation
struct Invocation
```

Fields:

- `Sender String`

  Names the sender, a unique bus name.
- `Path String`

  Holds the object path called.
- `Interface String`

  Names the interface called; property access arrives as
  org.freedesktop.DBus.Properties with Get, GetAll or Set.
- `Method String`

  Names the method called.

##### Methods

###### `DeferFailure`

Returns a one-shot failure callback for the owning main context.
Send exactly one reply or failure for this invocation.

```foundation
fn DeferFailure(self) fn(String, String) void
```

###### `DeferReply`

Takes responsibility for a pending reply on the owning main context.
Send a results tuple or a message for org.freedesktop.DBus.Error.Failed.

```foundation
fn DeferReply(self) fn(Result<Variant, String>) void
```

###### `Fail`

Replies with a D-Bus error such as org.freedesktop.DBus.Error.Failed.

```foundation
fn Fail(self, name String, message String) void
```

###### `Return`

Replies with a tuple of results.

```foundation
fn Return(self, results Variant) void
```

###### `ReturnEmpty`

Replies with no results.

```foundation
fn ReturnEmpty(self) void
```

#### `KeywordAt`

A byte position where a keyword starts or ends.

```foundation
struct KeywordAt
```

Implements: `Cloner<KeywordAt>`.

Fields:

- `At u64`

  The byte offset.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) KeywordAt
```

#### `LedMatrixView`

Holds a grid of round LEDs at seven brightness levels, which a pointer
can paint when editable.

```foundation
struct LedMatrixView
```

Fields:

- `Widget CustomWidget`

  Holds the widget.

##### Methods

###### `CellSize`

Returns the fixed cell size, or 0 to fit the space.

```foundation
fn CellSize(self) i32
```

###### `Color`

Returns the colour of a lit LED.

```foundation
fn Color(self) Color
```

###### `Columns`

Returns the number of columns.

```foundation
fn Columns(self) i32
```

###### `Editable`

Tells whether a pointer can paint the grid.

```foundation
fn Editable(self) bool
```

###### `OnPaint`

Calls a handler with a cell a stroke reaches, whether it erases and
whether it starts the stroke.

```foundation
fn OnPaint(self, $handler fn(i32, i32, bool, bool) void) void
```

###### `OnStrokeFinished`

Calls a handler when a stroke ends.

```foundation
fn OnStrokeFinished(self, $handler fn() void) void
```

###### `Padding`

Returns the room around the grid.

```foundation
fn Padding(self) i32
```

###### `Rows`

Returns the number of rows.

```foundation
fn Rows(self) i32
```

###### `SetCellSize`

Fixes the cell size, or fits the space for 0.

```foundation
fn SetCellSize(self, size i32) void
```

###### `SetColor`

Changes the colour of a lit LED.

```foundation
fn SetColor(self, color Color) void
```

###### `SetEditable`

Lets a pointer paint the grid or not.

```foundation
fn SetEditable(self, editable bool) void
```

###### `SetPadding`

Changes the room around the grid.

```foundation
fn SetPadding(self, padding i32) void
```

###### `SetPixels`

Shows one brightness from 0 to 7 per LED, row by row; data of the
wrong length is ignored.

```foundation
fn SetPixels(self, data String) void
```

###### `SetShowGrid`

Shows or hides lines between the cells.

```foundation
fn SetShowGrid(self, show bool) void
```

###### `SetSize`

Changes the grid size, which turns every LED off.

```foundation
fn SetSize(self, columns i32, rows i32) void
```

###### `ShowGrid`

Tells whether faint lines separate the cells.

```foundation
fn ShowGrid(self) bool
```

#### `ListAnimator`

Animates the rows of a container around a change: rows that move slide
from where they were, new rows grow in and removed rows fade out.

```foundation
struct ListAnimator
```

Fields:

- `Container Widget`

  Holds the container.

##### Methods

###### `Insert`

Runs a change that adds a row, then grows the row in and slides the
rows it pushed.

```foundation
fn Insert(self, row IsWidget, $change fn() void) void
```

###### `MaxNewRows`

Returns how many new rows a rebuild animates in; more appear at once.

```foundation
fn MaxNewRows(self) u32
```

###### `Move`

Runs a change that reorders rows, then slides each to its place.

```foundation
fn Move(self, $change fn() void) void
```

###### `Rebuild`

Runs a change that rebuilds rows tagged with SetListKey, then slides
kept rows from where they were and grows a few new ones in.

```foundation
fn Rebuild(self, $change fn() void) void
```

###### `Remove`

Fades a row out, then runs the change that removes it and slides
the rows that close the gap.

```foundation
fn Remove(self, row IsWidget, $change fn() void) void
```

###### `SetMaxNewRows`

Changes how many new rows a rebuild animates in.

```foundation
fn SetMaxNewRows(self, count u32) void
```

#### `ListPopover`

Holds a popover with a title, an add button and a list of entries.

```foundation
struct ListPopover
```

Fields:

- `Popover Popover`

  Holds the popover.

##### Methods

###### `AddRow`

Adds an entry named id. Clicking it posts activateCode, its edit
button editCode and its delete button deleteCode; each message
carries a widget named id, read with WidgetName.

```foundation
fn AddRow(&self, id String, icon String, title String, subtitle String, editIcon String, codes ListPopoverCodes) void
```

###### `Show`

Shows the empty text when no entry was added, then the popover.

```foundation
fn Show(self, emptyText String) void
```

#### `ListPopoverCodes`

Holds the messages the entries of a ListPopover post.

```foundation
struct ListPopoverCodes
```

Fields:

- `Activate u64`

  Posted when an entry is clicked.
- `Edit u64`

  Posted by the editor button.
- `Delete u64`

  Posted by the delete button.

#### `Measure`

Holds a smallest and a preferred size along one direction.

```foundation
struct Measure
```

Fields:

- `Minimum i32`

  Holds the smallest size the widget accepts.
- `Natural i32`

  Holds the size the widget prefers.

#### `MediaArt`

Holds the artwork of a media item: an icon until a picture is set, with
an optional progress bar along the bottom.

```foundation
struct MediaArt
```

Fields:

- `Box Box`

  Holds the frame.
- `Icon Image`

  Holds the icon shown without a picture.

##### Methods

###### `Paintable`

Returns the picture, or none while the icon shows.

```foundation
fn Paintable(self) Option<Paintable>
```

###### `Progress`

Returns the progress shown, or -1 when there is none.

```foundation
fn Progress(self) f64
```

###### `SetBare`

Grows the icon to fill most of the tile, without a frame.

```foundation
fn SetBare(self, bare bool) void
```

###### `SetPaintable`

Shows a picture, or the icon again for none.

```foundation
fn SetPaintable(self, paintable Option<Paintable>) void
```

###### `SetProgress`

Shows a progress from 0 to 1, or hides it for a negative value.

```foundation
fn SetProgress(self, value f64) void
```

#### `MediaArtwork`

Holds the cover art of what is playing, with the icon of the app that
plays it in a corner.

```foundation
struct MediaArtwork
```

Fields:

- `Widget Widget`

  Holds the widget.

##### Methods

###### `BadgeSize`

Returns the side of the app icon.

```foundation
fn BadgeSize(self) i32
```

###### `SetApp`

Shows the icon of an app by its identifier, with or without
.desktop; an unknown app shows none.

```foundation
fn SetApp(self, appId String) void
```

###### `SetAppIcon`

Shows an app icon in the corner, or none.

```foundation
fn SetAppIcon(self, icon Option<Icon>) void
```

###### `SetBadgeSize`

Changes the side of the app icon.

```foundation
fn SetBadgeSize(self, size i32) void
```

###### `SetCover`

Shows a cover, or a placeholder note when there is none.

```foundation
fn SetCover(self, cover Option<Paintable>) void
```

###### `SetSize`

Changes the side of the cover.

```foundation
fn SetSize(self, size i32) void
```

###### `Size`

Returns the side of the cover.

```foundation
fn Size(self) i32
```

#### `MediaHero`

Holds the lead item of a media page: large artwork beside a title, a
subtitle and up to two actions.

```foundation
struct MediaHero
```

Fields:

- `Box Box`

  Holds the hero.
- `Art MediaArt`

  Holds the artwork.

##### Methods

###### `Eyebrow`

Returns the small line above the title.

```foundation
fn Eyebrow(self) String
```

###### `FocusPrimary`

Moves the focus to the main action.

```foundation
fn FocusPrimary(self) void
```

###### `OnPrimaryClicked`

Calls a handler when the main action is clicked.

```foundation
fn OnPrimaryClicked(self, $handler fn() void) void
```

###### `OnSecondaryClicked`

Calls a handler when the second action is clicked.

```foundation
fn OnSecondaryClicked(self, $handler fn() void) void
```

###### `PrimaryLabel`

Returns the label of the main action.

```foundation
fn PrimaryLabel(self) String
```

###### `SecondaryLabel`

Returns the label of the second action.

```foundation
fn SecondaryLabel(self) String
```

###### `SetEyebrow`

Changes the small line above the title, hidden when empty.

```foundation
fn SetEyebrow(self, value String) void
```

###### `SetPrimaryLabel`

Changes the label of the main action.

```foundation
fn SetPrimaryLabel(self, value String) void
```

###### `SetSecondaryLabel`

Changes the label of the second action, hidden when empty.

```foundation
fn SetSecondaryLabel(self, value String) void
```

###### `SetSubtitle`

Changes the subtitle, hidden when empty.

```foundation
fn SetSubtitle(self, value String) void
```

###### `SetTitle`

Changes the title.

```foundation
fn SetTitle(self, value String) void
```

###### `Subtitle`

Returns the subtitle.

```foundation
fn Subtitle(self) String
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

#### `MediaShelf`

Holds a titled row of media tiles that scrolls sideways.

```foundation
struct MediaShelf
```

Fields:

- `Box Box`

  Holds the shelf.

##### Methods

###### `AppendTile`

Adds a tile with a name, an optional subtitle and an optional focus
key, and returns its artwork for a picture or progress.

```foundation
fn AppendTile(self, iconName String, title String, subtitle String, key Option<String>) MediaArt
```

###### `Bare`

Tells whether new tiles show bare icons.

```foundation
fn Bare(self) bool
```

###### `Clear`

Removes every tile and scrolls back to the start.

```foundation
fn Clear(self) void
```

###### `Count`

Returns how many tiles the shelf holds.

```foundation
fn Count(self) u32
```

###### `OnItemActivated`

Calls a handler with the index of a tile clicked.

```foundation
fn OnItemActivated(self, $handler fn(u32) void) void
```

###### `SetBare`

Makes new tiles show bare icons, centred under their names.

```foundation
fn SetBare(self, bare bool) void
```

###### `SetTileHeight`

Changes the art height of new tiles.

```foundation
fn SetTileHeight(self, height i32) void
```

###### `SetTitle`

Changes the title.

```foundation
fn SetTitle(self, value String) void
```

###### `TileHeight`

Returns the art height of new tiles, or -1 for square art.

```foundation
fn TileHeight(self) i32
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

#### `MediaStreams`

The audio streams a media stream control found for a player.

```foundation
struct MediaStreams
```

Fields:

- `Found bool`

  Tells whether any stream belongs to the player.
- `Muted bool`

  Tells whether those streams are muted.

#### `Menu`

Holds a popover menu of labelled items.

```foundation
struct Menu
```

Fields:

- `Popover Popover`

  Holds the popover.

##### Methods

###### `AddItem`

Adds an item; choosing it closes the menu and runs the handler.

```foundation
fn AddItem(self, icon String, label String, $handler fn() void) void
```

###### `AddSeparator`

Adds a separator between groups of items.

```foundation
fn AddSeparator(self) void
```

###### `Popup`

Opens the menu.

```foundation
fn Popup(self) void
```

#### `MenuItem`

One entry being built for a gio.Menu: a label with an action, a submenu
or a section, and extra attributes.

```foundation
struct MenuItem
```

##### Methods

###### `AppendTo`

Appends this entry to a menu, which copies it.

```foundation
fn AppendTo(self, menu Menu) void
```

###### `Pointer`

Returns the native GMenuItem.

SAFETY: the pointer is valid while this item is alive.

```foundation
fn Pointer(self) *void
```

###### `SetActionAndTarget`

Runs an action with a target value when the entry is chosen.

```foundation
fn SetActionAndTarget(self, command String, target Variant) void
```

###### `SetAttribute`

Sets an attribute such as "accel" or "hidden-when".

```foundation
fn SetAttribute(self, key String, value Variant) void
```

###### `SetSection`

Shows a section in place of this entry.

```foundation
fn SetSection(self, section IsMenuModel) void
```

###### `SetSubmenu`

Opens a submenu from this entry.

```foundation
fn SetSubmenu(self, submenu IsMenuModel) void
```

#### `MenuRow`

Holds a menu entry with an optional icon, subtitle, check mark and
submenu arrow.

```foundation
struct MenuRow
```

Fields:

- `Button Button`

  Holds the button.

##### Methods

###### `Checked`

Tells whether the check mark shows.

```foundation
fn Checked(self) bool
```

###### `Label`

Returns the label.

```foundation
fn Label(self) String
```

###### `OnClicked`

Runs a handler when the row is clicked.

```foundation
fn OnClicked(self, $handler fn() void) void
```

###### `SetChecked`

Shows or hides the check mark.

```foundation
fn SetChecked(self, checked bool) void
```

###### `SetHasSubmenu`

Shows or hides the submenu arrow.

```foundation
fn SetHasSubmenu(self, submenu bool) void
```

###### `SetIcon`

Changes the icon; empty hides it.

```foundation
fn SetIcon(self, icon String) void
```

###### `SetLabel`

Changes the label.

```foundation
fn SetLabel(self, label String) void
```

###### `SetSubtitle`

Changes the subtitle; empty hides it.

```foundation
fn SetSubtitle(self, subtitle String) void
```

#### `MigrationError`

Holds why an app state could not move.

```foundation
struct MigrationError
```

Fields:

- `Failure MigrationFailure`

  Says what kind of failure it was.
- `Message String`

  Describes the failure.

#### `MigrationExport`

Keeps an app reachable for moves: the object at its path and, for an
app that is not unique, the bus name MigrationAddressOf gives.

```foundation
struct MigrationExport
```

#### `MigrationPicture`

Holds the RGBA pixels of a window, or nothing when it could not be
painted.

```foundation
struct MigrationPicture
```

Fields:

- `Painted bool`

  Tells whether the window was painted.
- `Pixels own Bytes`

  Holds the pixels, four bytes each, row after row.

#### `MigrationReport`

Holds what a restore or a certification found.

```foundation
struct MigrationReport
```

Fields:

- `Exact bool`

  Tells whether the app came back exactly as it was.
- `Differences List`

  Lists every difference found.

#### `MigrationService`

Answers dev.sinty.Migration1 for an app, one move at a time. Calls
arrive as code from ExportMigration; the waits of a move arrive as
code + 1. Hand every message Owns accepts to Handle.

```foundation
struct MigrationService<A>
```

##### Methods

###### `Handle`

Handles a message the service owns. Returns false for other codes.

```foundation
fn Handle<A Migratable<A>>(&self, &state A, code u64, item Option<Object>) bool
```

###### `Owns`

Tells whether a message belongs to the service.

```foundation
fn Owns<A Migratable<A>>(self, code u64) bool
```

#### `MigrationWidgets`

Captures and restores the state a person sees inside the windows of
an app: text and its undo history, selections, scroll positions,
toggles, pages, and the focus. Widgets are found again by path.

```foundation
struct MigrationWidgets
```

##### Methods

###### `Adapted`

Lists the saved widgets the last Apply left out because the
device has another form factor.

```foundation
fn Adapted(self) List
```

###### `Apply`

Puts saved widget state back into a window, path by path, and
records what it could not find. Scroll positions, open popovers
and the focus that need the window laid out first wait for Settle.

```foundation
fn Apply(&self, window Window, state Variant) void
```

###### `Capture`

Saves every widget of a window that has state, by path.

```foundation
fn Capture(&self, window Window) Variant
```

###### `Missing`

Lists the saved widgets the last Apply did not find.

```foundation
fn Missing(self) List
```

###### `Settle`

Moves pending scroll positions closer and opens pending popovers
and focus once every scroll is in place. Returns true when nothing
is left to do.

```foundation
fn Settle(&self) bool
```

###### `Unsupported`

Lists the widgets whose undo history Capture could not save.

```foundation
fn Unsupported(self) List
```

#### `MiniBar`

Holds a thin vertical bar filled from the bottom to a fraction, in the
accent colour unless a colour is set.

```foundation
struct MiniBar
```

Fields:

- `Widget Widget`

  Holds the drawing area.

##### Methods

###### `SetColor`

Changes the fill colour, such as "#e01b24"; an empty colour follows
the accent.

```foundation
fn SetColor(self, hex String) void
```

###### `SetValue`

Fills the bar to a fraction from 0 to 1.

```foundation
fn SetValue(self, value f64) void
```

###### `Value`

Returns the filled fraction.

```foundation
fn Value(self) f64
```

#### `MorphFit`

Holds the shift and scale that put a widget's content over a target.

```foundation
struct MorphFit
```

Fields:

- `TranslateX f64`

  Holds the horizontal shift.
- `TranslateY f64`

  Holds the vertical shift.
- `Scale f64`

  Holds the uniform scale.

#### `MorphTransform`

Holds the move and scale that turn one rectangle into another.

```foundation
struct MorphTransform
```

Fields:

- `TranslateX f64`

  Holds the horizontal move.
- `TranslateY f64`

  Holds the vertical move.
- `ScaleX f64`

  Holds the horizontal scale.
- `ScaleY f64`

  Holds the vertical scale.

#### `MotionBin`

Holds a widget that moves, scales and squashes its child while it
draws, without changing its layout; animations drive it through the
Animatable properties translate-x, translate-y, scale, scale-x,
scale-y, squash, origin-x, origin-y and opacity.

```foundation
struct MotionBin
```

Implements: `Animatable`.

Fields:

- `Widget Widget`

  Holds the widget.

##### Methods

###### `AnimatedObject`

Returns the object the animation of a property is remembered on.

SAFETY: the pointer is valid while the bin is alive.

```foundation
fn AnimatedObject(self) *void
```

###### `Child`

Returns the child, if any.

```foundation
fn Child(self) Option<Widget>
```

###### `ClearChild`

Removes the child.

```foundation
fn ClearChild(self) void
```

###### `ClockWidget`

Returns the widget whose frame clock drives the animation.

SAFETY: the pointer is valid while the bin is alive.

```foundation
fn ClockWidget(self) *void
```

###### `IsIdentity`

Tells whether the child is drawn where it is laid out.

```foundation
fn IsIdentity(self) bool
```

###### `OnScaleChanged`

Calls handler each time the scale of the bin changes.

```foundation
fn OnScaleChanged(self, $handler fn() void) void
```

###### `ReadNumber`

Reads a transform property, or the opacity.

```foundation
fn ReadNumber(self, property String) f64
```

###### `ResetTransform`

Puts the child back where it is laid out.

```foundation
fn ResetTransform(self) void
```

###### `ScaleX`

Returns the horizontal scale.

```foundation
fn ScaleX(self) f64
```

###### `ScaleY`

Returns the vertical scale.

```foundation
fn ScaleY(self) f64
```

###### `SetChild`

Replaces the child.

```foundation
fn SetChild(self, child IsWidget) void
```

###### `SetOriginX`

Sets the horizontal origin of the scale, from 0 to 1.

```foundation
fn SetOriginX(self, value f64) void
```

###### `SetOriginY`

Sets the vertical origin of the scale, from 0 to 1.

```foundation
fn SetOriginY(self, value f64) void
```

###### `SetScale`

Scales the child in both directions.

```foundation
fn SetScale(self, value f64) void
```

###### `SetScaleX`

Scales the child horizontally.

```foundation
fn SetScaleX(self, value f64) void
```

###### `SetScaleY`

Scales the child vertically.

```foundation
fn SetScaleY(self, value f64) void
```

###### `SetSquash`

Squashes the child: positive widens and flattens it.

```foundation
fn SetSquash(self, value f64) void
```

###### `SetTransformInput`

Moves the child for input too, by allocating it with the transform
instead of only drawing it there.

```foundation
fn SetTransformInput(self, enabled bool) void
```

###### `SetTranslateX`

Moves the child horizontally, in pixels.

```foundation
fn SetTranslateX(self, value f64) void
```

###### `SetTranslateY`

Moves the child vertically, in pixels.

```foundation
fn SetTranslateY(self, value f64) void
```

###### `SetVisualClip`

Clips the drawing of the child to a rounded rectangle, and tells
whether the toolkit can.

```foundation
fn SetVisualClip(self, x f64, y f64, width f64, height f64, radius f64) bool
```

###### `Squash`

Returns the squash.

```foundation
fn Squash(self) f64
```

###### `TransformInput`

Tells whether the transform applies to input too.

```foundation
fn TransformInput(self) bool
```

###### `TranslateX`

Returns the horizontal move.

```foundation
fn TranslateX(self) f64
```

###### `TranslateY`

Returns the vertical move.

```foundation
fn TranslateY(self) f64
```

###### `UsesNativeTransform`

Tells whether the toolkit moves the child itself, without a
transform node in the snapshot.

```foundation
fn UsesNativeTransform(self) bool
```

###### `WriteNumber`

Writes a transform property, or the opacity.

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `MotionOrigin`

Holds the point a popover grows from, from 0 to 1 on each axis.

```foundation
struct MotionOrigin
```

Fields:

- `X f64`

  Holds the horizontal origin.
- `Y f64`

  Holds the vertical origin.

#### `MotionWatch`

Removes a Motion change handler when dropped.

```foundation
struct MotionWatch
```

#### `Note`

A markdown note kept as one file of the notes folder. Copies of the value
share the same note, as every holder sees its edits.

```foundation
struct Note
```

Implements: `Cloner<Note>`.

##### Methods

###### `Body`

Returns the markdown text.

```foundation
fn Body(self) String
```

###### `Clone`

Returns another value for the same note.

```foundation
fn Clone(self) Note
```

###### `Copy`

Returns a separate note with the same id and contents.

```foundation
fn Copy(self) Note
```

###### `Created`

Returns when the note was made, in seconds since 1970, or 0.

```foundation
fn Created(self) i64
```

###### `Folder`

Returns the folder path, such as "Work/Ideas", or nothing.

```foundation
fn Folder(self) String
```

###### `Id`

Returns the id, which is also the file name without the extension.

```foundation
fn Id(self) String
```

###### `Matches`

Tells whether every word of a query is in the text or the folder,
ignoring case.

```foundation
fn Matches(self, query String) bool
```

###### `Modified`

Returns when the note last changed, in seconds since 1970, or 0.

```foundation
fn Modified(self) i64
```

###### `Pinned`

Tells whether the note is pinned above the others.

```foundation
fn Pinned(self) bool
```

###### `Pointer`

Returns the object that keeps the note.

```foundation
fn Pointer(self) *void
```

###### `SameVersion`

Tells whether two notes were read from or written as the same file
contents.

```foundation
fn SameVersion(self, other Note) bool
```

###### `Serialize`

Returns the file contents: a front matter block with the folder, pin
and times, then the markdown text.

```foundation
fn Serialize(self) String
```

###### `SetBody`

Replaces the markdown text.

```foundation
fn SetBody(self, value String) void
```

###### `SetCreated`

Sets when the note was made, in seconds since 1970.

```foundation
fn SetCreated(self, value i64) void
```

###### `SetFolder`

Moves the note to a folder path; empty for none.

```foundation
fn SetFolder(self, value String) void
```

###### `SetModified`

Sets when the note last changed, in seconds since 1970.

```foundation
fn SetModified(self, value i64) void
```

###### `SetPinned`

Pins or unpins the note.

```foundation
fn SetPinned(self, value bool) void
```

###### `Snippet`

Returns the text after the title, without markdown, about 160 bytes.

```foundation
fn Snippet(self) String
```

###### `Title`

Returns the first line with text, without markdown.

```foundation
fn Title(self) String
```

#### `NoteRef`

Describes a note that text was added to.

```foundation
struct NoteRef
```

Fields:

- `Id String`

  The note id.
- `Title String`

  The note title.
- `Created bool`

  Tells whether the note was made for this text.

#### `NoteStore`

The folder of markdown notes shared by Notes, the quick notes widget and
every app that adds to a note. Saving merges edits made meanwhile by
another process, line by line, and keeps a conflicted copy when they
overlap.

```foundation
struct NoteStore
```

##### Methods

###### `AddFolder`

Adds an empty folder; tells whether it was added.

```foundation
fn AddFolder(self, name String) bool
```

###### `All`

Returns every note, pinned first, then the most recently changed.

```foundation
fn All(self) Vec<Note>
```

###### `AttachmentsDir`

Returns the folder of the files attached to a note.

```foundation
fn AttachmentsDir(self, id String) String
```

###### `ConnectChanged`

Runs a handler each time the notes or folders change.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `Create`

Makes and saves a new note; nothing when it cannot be written.

```foundation
fn Create(self, body String, folder String) Option<Note>
```

###### `Dir`

Returns the folder of the note files.

```foundation
fn Dir(self) String
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Ensure`

Returns the note with an id, or a new unsaved one when there is none.

```foundation
fn Ensure(self, id String, pinned bool) Note
```

###### `EnsureDir`

Makes the notes folder, readable only by its owner.

```foundation
fn EnsureDir(self) void
```

###### `ExtraFolders`

Returns the folders made with AddFolder, in the order they were made.

```foundation
fn ExtraFolders(self) List
```

###### `Folders`

Returns the folders of the notes and the empty folders made with
AddFolder, once each ignoring case, sorted ignoring case.

```foundation
fn Folders(self) List
```

###### `ImportLegacy`

Moves quick-notes.txt and the desktop widget notes of older versions
into the folder, once each; returns how many were moved.

```foundation
fn ImportLegacy(self) i32
```

###### `LegacyDataDir`

Returns the folder that held quick-notes.txt before notes were files.

```foundation
fn LegacyDataDir(self) String
```

###### `LegacyDocumentsDir`

Returns the folder that held the desktop widget notes.

```foundation
fn LegacyDocumentsDir(self) String
```

###### `Load`

Reads every note file again, forgetting the notes kept before.

```foundation
fn Load(self) void
```

###### `Lookup`

Returns the note with an id, if it is in the store.

```foundation
fn Lookup(self, id String) Option<Note>
```

###### `PathFor`

Returns the file of a note.

```foundation
fn PathFor(self, id String) String
```

###### `Pointer`

Returns the object that keeps the store.

```foundation
fn Pointer(self) *void
```

###### `ReloadExternal`

Reads the files changed by other processes and forgets the deleted
ones; tells whether anything changed.

```foundation
fn ReloadExternal(self) bool
```

###### `Remove`

Deletes a note and its file; tells whether the file is gone.

```foundation
fn Remove(self, id String) bool
```

###### `RemoveFolder`

Removes a folder; its notes move to no folder. Tells whether every
change was written.

```foundation
fn RemoveFolder(self, name String) bool
```

###### `RemoveUnchanged`

Deletes a note only when its file still holds what was read; when
another process changed it, the store keeps the new contents
instead. Tells whether the note was deleted.

```foundation
fn RemoveUnchanged(self, note Note) bool
```

###### `Save`

Writes a note, first merging what another process saved since it
was read, and stamps the change time when touch is set. Tells whether
it was written.

```foundation
fn Save(self, note Note, touch bool) bool
```

###### `Search`

Returns the notes that match a query, in the order of All.

```foundation
fn Search(self, query String) Vec<Note>
```

###### `SearchFolder`

Returns the notes in a folder or below it that match a query.

```foundation
fn SearchFolder(self, query String, folder String) Vec<Note>
```

###### `SetLegacyDataDir`

Sets the folder that held quick-notes.txt.

```foundation
fn SetLegacyDataDir(self, value String) void
```

###### `SetLegacyDocumentsDir`

Sets the folder that held the desktop widget notes.

```foundation
fn SetLegacyDocumentsDir(self, value String) void
```

###### `Watch`

Follows changes made to the folder by other processes, reloading a
quarter of a second after the last one.

```foundation
fn Watch(self) void
```

#### `ObjectProperties`

Animates numeric properties of a GObject, such as the opacity of a
widget.

```foundation
struct ObjectProperties
```

Implements: `Animatable`.

##### Methods

###### `AnimatedObject`

Returns the object the animation of a property is remembered on.

SAFETY: the pointer is valid while the wrapped object is alive.

```foundation
fn AnimatedObject(self) *void
```

###### `ClockWidget`

Returns the widget whose frame clock drives the animation, or null.

SAFETY: the pointer is valid while the wrapped object is alive.

```foundation
fn ClockWidget(self) *void
```

###### `ReadNumber`

Reads a property as a number.

```foundation
fn ReadNumber(self, property String) f64
```

###### `WriteNumber`

Writes a property from a number.

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `OneTimeCode`

A one-time code found in a message.

```foundation
struct OneTimeCode
```

Fields:

- `Code String`

  The code to type, without separators or a letter prefix.
- `Service String`

  The service the code is for, or empty when unknown.
- `Domain String`

  The web domain the code is bound to, or empty.
- `Token String`

  The code exactly as the message wrote it.

##### Methods

###### `Mask`

Hides the code in a text, both as written and as typed.

```foundation
fn Mask(self, value String) String
```

#### `OrganizationDevice`

Describes the current organization enrollment.

```foundation
struct OrganizationDevice
```

Fields:

- `Available bool`

  The device agent is installed.
- `Enrolled bool`

  This device has an active enrollment.
- `Server String`

  Address reported by the agent.
- `Device String`

  Device identifier assigned by the organization.
- `Group String`

  Group assigned by the organization.

##### Methods

###### `ServerHost`

Returns the server name without protocol or path.

```foundation
fn ServerHost(self) String
```

#### `OsdOverlay`

Top-centre pill OSD overlay for transient system feedback: volume,
brightness, keyboard backlight and caps/num-lock. It anchors to the top of
the primary monitor through the layer shell and hides itself shortly after.

```foundation
struct OsdOverlay
```

Fields:

- `Window Window`

  Holds the window.

##### Methods

###### `ShowLevel`

Shows a named level, such as the volume, with its value and an
optional note.

```foundation
fn ShowLevel(self, iconName String, value f64, title String, note String, muted bool, max f64) void
```

###### `ShowMedia`

Shows the track that started playing, with its cover or app icon.

```foundation
fn ShowMedia(self, cover Option<Paintable>, appId String, title String, artist String, playing bool) void
```

###### `ShowOsd`

Shows an icon with an optional progress value from 0 to 100, or a
negative value for the icon and label only, and hides after 1.5 s.

```foundation
fn ShowOsd(self, iconName String, value f64, message String) void
```

#### `OverlaySearch`

Holds a floating search card with a list of matches under the field,
moved with the arrow keys and closed with Escape.

```foundation
struct OverlaySearch
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `AddItem`

Adds an item at the end.

```foundation
fn AddItem(self, item OverlaySearchItem) void
```

###### `ClearItems`

Removes every item.

```foundation
fn ClearItems(self) void
```

###### `ClearText`

Empties the field.

```foundation
fn ClearText(self) void
```

###### `Close`

Hides the card.

```foundation
fn Close(self) void
```

###### `EmptyText`

Returns the text shown when nothing matches.

```foundation
fn EmptyText(self) String
```

###### `InternalFilter`

Tells whether the card filters its own items by the text.

```foundation
fn InternalFilter(self) bool
```

###### `OnCloseRequested`

Calls a handler when Escape is pressed.

```foundation
fn OnCloseRequested(self, $handler fn() void) void
```

###### `OnEntryActivated`

Calls a handler with the text when Enter is pressed and no item is
listed.

```foundation
fn OnEntryActivated(self, $handler fn(String) void) void
```

###### `OnItemActivated`

Calls a handler with the identifier of a picked item.

```foundation
fn OnItemActivated(self, $handler fn(String) void) void
```

###### `OnQueryChanged`

Calls a handler with the text after every change.

```foundation
fn OnQueryChanged(self, $handler fn(String) void) void
```

###### `Open`

Shows the card, with an optional starting text, and focuses the
field with everything selected.

```foundation
fn Open(self, prefill String) void
```

###### `Placeholder`

Returns the text in the field's placeholder.

```foundation
fn Placeholder(self) String
```

###### `SetEmptyText`

Changes the text shown when nothing matches.

```foundation
fn SetEmptyText(self, value String) void
```

###### `SetInternalFilter`

Lets the card filter its own items, or leaves filtering to the
owner, who listens to OnQueryChanged and sets the items.

```foundation
fn SetInternalFilter(self, internal bool) void
```

###### `SetItems`

Replaces the items.

```foundation
fn SetItems(self, items [OverlaySearchItem]) void
```

###### `SetPlaceholder`

Changes the text shown while the field is empty.

```foundation
fn SetPlaceholder(self, placeholder String) void
```

###### `SetShowList`

Shows or hides the list of matches, for a search that only takes
text.

```foundation
fn SetShowList(self, shown bool) void
```

###### `SetTopOffset`

Changes the gap above the card.

```foundation
fn SetTopOffset(self, offset i32) void
```

###### `ShowList`

Tells whether the list of matches is shown.

```foundation
fn ShowList(self) bool
```

###### `Text`

Returns the text typed.

```foundation
fn Text(self) String
```

###### `TopOffset`

Returns the gap above the card.

```foundation
fn TopOffset(self) i32
```

#### `OverlaySearchItem`

Holds one entry of an overlay search list.

```foundation
struct OverlaySearchItem
```

Fields:

- `Id String`

  Holds the identifier reported when the entry is picked.
- `IconName String`

  Holds the icon name.
- `Title String`

  Holds the title.
- `Subtitle String`

  Holds an optional line under the title, empty for none.
- `Hotkey String`

  Holds an optional shortcut label, empty for none.
- `Category String`

  Holds an optional category, empty for none.

#### `PageCanvas`

Holds a page of a word processor: a ruler over a sheet of the page size
that holds the content.

```foundation
struct PageCanvas
```

Fields:

- `Box Box`

  Holds the canvas.
- `Ruler RulerWidget`

  Holds the ruler.

##### Methods

###### `LeftMarginMm`

Returns the left margin in millimetres.

```foundation
fn LeftMarginMm(self) f64
```

###### `OnMarginsChanged`

Calls a handler with both margins when the ruler handles move.

```foundation
fn OnMarginsChanged(self, $handler fn(f64, f64) void) void
```

###### `PageWidthMm`

Returns the page width in millimetres.

```foundation
fn PageWidthMm(self) f64
```

###### `RightMarginMm`

Returns the right margin in millimetres.

```foundation
fn RightMarginMm(self) f64
```

###### `SetContentWidget`

Puts a widget on the page in place of the current content.

```foundation
fn SetContentWidget(self, content IsWidget) void
```

###### `SetLeftMarginMm`

Changes the left margin in millimetres.

```foundation
fn SetLeftMarginMm(self, value f64) void
```

###### `SetPageWidthMm`

Changes the page width in millimetres.

```foundation
fn SetPageWidthMm(self, value f64) void
```

###### `SetRightMarginMm`

Changes the right margin in millimetres.

```foundation
fn SetRightMarginMm(self, value f64) void
```

###### `ShowRuler`

Shows or hides the ruler.

```foundation
fn ShowRuler(self, show bool) void
```

#### `PageHero`

Holds the large icon and title that head a page; it can also show the
state of one of the pages below it.

```foundation
struct PageHero
```

Fields:

- `Root Box`

  Holds the hero, ready to be placed.

##### Methods

###### `DropState`

Stops showing the state of a widget.

```foundation
fn DropState(self, owner IsWidget) void
```

###### `IconName`

Returns the name of the icon.

```foundation
fn IconName(self) String
```

###### `SetIconName`

Changes the icon, playing its motion when it is shown.

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetTitle`

Changes the title.

```foundation
fn SetTitle(self, title String) void
```

###### `ShowState`

Shows the state of a widget below the hero; the first widget to show
one wins.

```foundation
fn ShowState(self, owner IsWidget, shown String) void
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

###### `Watch`

Makes the hero head a content box, so pages inside it can show their
state in it.

```foundation
fn Watch(self, content IsWidget) void
```

#### `PageTransition`

Holds the page motion of a stack: the new page fades in and slides a
short way in the direction of travel.

```foundation
struct PageTransition
```

Fields:

- `Stack Stack`

  Holds the stack.

##### Methods

###### `Back`

Makes the next page change move back.

```foundation
fn Back(self) void
```

###### `Enabled`

Tells whether page changes move.

```foundation
fn Enabled(self) bool
```

###### `Forward`

Makes the next page change move forward.

```foundation
fn Forward(self) void
```

###### `OnStarted`

Calls a handler with each page that starts moving in and its
direction.

```foundation
fn OnStarted(self, $handler fn(Widget, PageDirection) void) void
```

###### `SetEnabled`

Turns page motion on or off.

```foundation
fn SetEnabled(self, enabled bool) void
```

#### `PatternPad`

Lets the user draw an unlock pattern through a three by three grid of
dots; a line between two dots crosses the dot between them.

```foundation
struct PatternPad
```

Fields:

- `Widget Widget`

  Holds the pad.

##### Methods

###### `OnDrawn`

Runs a handler with the drawn sequence, digits 1 to 9.

```foundation
fn OnDrawn(self, $handler fn(String) void) void
```

###### `OnNodeAdded`

Runs a handler each time a dot joins the pattern.

```foundation
fn OnNodeAdded(self, $handler fn() void) void
```

###### `OnTooShort`

Runs a handler when a pattern is shorter than four dots.

```foundation
fn OnTooShort(self, $handler fn() void) void
```

###### `Reset`

Clears the pattern.

```foundation
fn Reset(self) void
```

###### `ShowError`

Shows the pattern as wrong.

```foundation
fn ShowError(self) void
```

#### `PortalRequest`

A request to the desktop portal that the user answers in a dialog,
such as choosing a file. Closing it dismisses the dialog.

```foundation
struct PortalRequest
```

Fields:

- `State Object`

  Holds the state of the request.

##### Methods

###### `Close`

Dismisses the dialog; the request finishes with no answer.

```foundation
fn Close(self) void
```

###### `OpenFile`

Asks the portal to let the user open one file. Patterns are globs
such as "*.ics" shown under the filter name; none means any file.
Done gets the chosen URI, or "" when the user cancels or the portal
fails.

```foundation
fn OpenFile(self, title String, filterName String, patterns List, $done fn(String) void) void
```

###### `Pending`

Tells whether the request still waits for an answer.

```foundation
fn Pending(self) bool
```

###### `PickColor`

Asks the portal to let the user pick a colour on the screen. Done
gets the colour, or nothing when the user cancels or the portal
fails.

```foundation
fn PickColor(self, $done fn(Option<Color>) void) void
```

###### `PickColorOutcome`

Asks the portal to let the user pick a colour on the screen. Done
learns how the pick ended, with the colour when one was picked.

```foundation
fn PickColorOutcome(self, $done fn(ColorPick) void) void
```

#### `PreferencesGroup`

Holds a group of rows with an optional title and description.

```foundation
struct PreferencesGroup
```

Fields:

- `Root Box`

  Holds the group, ready to be placed in a page.

##### Methods

###### `AddHeaderSuffix`

Adds a widget at the end of the header.

```foundation
fn AddHeaderSuffix(self, widget IsWidget) void
```

###### `AddRow`

Appends a row.

```foundation
fn AddRow(self, row IsWidget) void
```

###### `Clear`

Removes every row.

```foundation
fn Clear(self) void
```

###### `Description`

Returns the description, or empty.

```foundation
fn Description(self) String
```

###### `OnRowAdded`

Calls a handler with each row added.

SAFETY: the pointer is a row widget that lives as long as the group.

```foundation
fn OnRowAdded(self, $handler fn(*void) void) void
```

###### `OnRowSelected`

Calls a handler when the picked row changes; it gets null when none
is picked.

SAFETY: the pointer is a row widget of the group, or null.

```foundation
fn OnRowSelected(self, $handler fn(*void) void) void
```

###### `RemoveRow`

Removes a row added before.

```foundation
fn RemoveRow(self, row IsWidget) void
```

###### `RowAt`

Returns the row at a position, as it was added.

```foundation
fn RowAt(self, index i32) Widget
```

###### `RowCount`

Returns how many rows the group holds.

```foundation
fn RowCount(self) i32
```

###### `Rows`

Returns the rows in the order they were added.

```foundation
fn Rows(self) Vec<Widget>
```

###### `SelectIndex`

Selects the row at a position of a selectable group.

```foundation
fn SelectIndex(self, index i32) void
```

###### `Selectable`

Tells whether one row can be picked and stays highlighted.

```foundation
fn Selectable(self) bool
```

###### `SetDescription`

Changes the line under the title; an empty one is hidden.

```foundation
fn SetDescription(self, description String) void
```

###### `SetSelectable`

Lets the user pick one row, which stays highlighted.

```foundation
fn SetSelectable(self, selectable bool) void
```

###### `SetTitle`

Changes the title, showing the header.

```foundation
fn SetTitle(self, title String) void
```

###### `Title`

Returns the title, or empty.

```foundation
fn Title(self) String
```

#### `PreferencesPage`

Holds a page of preference groups.

```foundation
struct PreferencesPage
```

Fields:

- `Box Box`

  Holds the page.

##### Methods

###### `AppendGroup`

Adds a group at the end of the page.

```foundation
fn AppendGroup(self, group IsWidget) void
```

#### `PreferencesRow`

Holds a row of a preferences group. Any list row made by this library
can ask for a confirmation in place: its content slides away for a
confirm and a cancel button.

```foundation
struct PreferencesRow
```

Fields:

- `Row ListBoxRow`

  Holds the list row.

##### Methods

###### `AddSwipeAction`

Adds an action shown when the row is swiped, and in its menu.

```foundation
fn AddSwipeAction(self, edge SwipeEdge, choice SwipeAction) void
```

###### `AppendSwipeActions`

Adds the swipe actions to a context menu.

```foundation
fn AppendSwipeActions(self, menu ContextMenu) void
```

###### `ClearSwipeActions`

Removes every swipe action.

```foundation
fn ClearSwipeActions(self) void
```

###### `CloseSwipe`

Slides the row back over its swipe actions.

```foundation
fn CloseSwipe(self) void
```

###### `ConfirmationBlocksActivation`

Tells whether activating the row should do nothing, because the
confirmation shows or is closing.

```foundation
fn ConfirmationBlocksActivation(self) bool
```

###### `ConfirmationVisible`

Tells whether the confirmation buttons are showing.

```foundation
fn ConfirmationVisible(self) bool
```

###### `OnConfirmationCancelled`

Runs a handler when the cancel button is pressed.

```foundation
fn OnConfirmationCancelled(self, $handler fn() void) void
```

###### `OnConfirmed`

Runs a handler when the confirm button is pressed.

```foundation
fn OnConfirmed(self, $handler fn() void) void
```

###### `RequestConfirmation`

Slides the row content away for a confirm and a cancel button.

```foundation
fn RequestConfirmation(self, confirmLabel String, cancelLabel String, suggested ConfirmationSuggestedAction) void
```

###### `SetSwipeMenu`

Lists the swipe actions in the context menu, or not.

```foundation
fn SetSwipeMenu(self, enabled bool) void
```

###### `SwipeMenu`

Tells whether the context menu lists the swipe actions.

```foundation
fn SwipeMenu(self) bool
```

#### `Profile`

A set of settings applied together, with the rules that activate it.

```foundation
struct Profile
```

Implements: `Cloner<Profile>`.

Fields:

- `Id String`

  The stable id.
- `Name String`

  The name the user gave it.
- `IconName String`

  The icon name.
- `Builtin bool`

  Whether the system ships it.
- `Shortcut String`

  The keyboard shortcut that activates it, or empty.
- `Announce bool`

  Whether activating it is announced.
- `Rules Vec<ProfileRule>`

  The rules that activate it.
- `Values Vec<ProfileValue>`

  The settings it changes, sorted by area and key.

##### Methods

###### `Areas`

Returns the areas the profile changes, sorted.

```foundation
fn Areas(self) List
```

###### `BestSpecificity`

Returns the specificity of the most specific rule that holds, or 0.

```foundation
fn BestSpecificity(self, facts ProfileFacts) i32
```

###### `ClearArea`

Stops changing every setting of an area.

```foundation
fn ClearArea(&self, area String) void
```

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Profile
```

###### `CountValues`

Returns how many settings the profile changes.

```foundation
fn CountValues(self) i32
```

###### `GetValue`

Returns the JSON text of one setting, or nothing when the profile
does not change it.

```foundation
fn GetValue(self, area String, key String) Option<String>
```

###### `MatchingRule`

Returns the position of the most specific rule that holds, or -1.

```foundation
fn MatchingRule(self, facts ProfileFacts) i32
```

###### `SetValue`

Sets one setting to a JSON value.

```foundation
fn SetValue(&self, area String, key String, json String) void
```

###### `ToData`

Writes the profile as compact JSON.

```foundation
fn ToData(self) String
```

###### `UnsetValue`

Stops changing one setting.

```foundation
fn UnsetValue(&self, area String, key String) void
```

###### `ValuesFor`

Returns the settings of one area, sorted by key.

```foundation
fn ValuesFor(self, area String) Vec<ProfileValue>
```

###### `WriteJson`

Writes the profile as a JSON object.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `ProfileArea`

A settings area a process offers to profiles over D-Bus: profiles read
a snapshot of its options and apply saved values to it.

```foundation
struct ProfileArea
```

##### Methods

###### `Add`

Adds an option whose value the read and write handlers of Export
keep.

```foundation
fn Add(self, option ProfileOption) ProfileOption
```

###### `BindSetting`

Adds an option kept in a settings key, announced whenever it
changes.

```foundation
fn BindSetting(self, settings Settings, settingsKey String, option ProfileOption) ProfileOption
```

###### `Export`

Exports the area on a bus. Options added with Add are read and
written through the handlers; bound options use their settings.
The area stays exported while the returned value is kept.

```foundation
fn Export(self, bus Bus, $read fn(String) Option<String>, $write fn(String, String) void) Option<own Export>
```

###### `ExportBound`

Exports an area whose options are all bound to settings.

```foundation
fn ExportBound(self, bus Bus) Option<own Export>
```

###### `Info`

Returns what the area is called and which options it has.

```foundation
fn Info(self) ProfileAreaInfo
```

###### `NotifyChanged`

Announces that options changed, once the area is exported.

```foundation
fn NotifyChanged(self, keys List) void
```

###### `ObjectPath`

Returns the object path the area is exported at.

```foundation
fn ObjectPath(self) String
```

###### `Replace`

Puts an option in place of the one with the same key, such as a
list of VPN connections that changed, and announces it; adds it when
the area has no option with that key.

```foundation
fn Replace(self, option ProfileOption) void
```

###### `Unexported`

Forgets the bus once the export is dropped.

```foundation
fn Unexported(self) void
```

#### `ProfileAreaInfo`

What a settings area is called and which options it has.

```foundation
struct ProfileAreaInfo
```

Implements: `Cloner<ProfileAreaInfo>`.

Fields:

- `Id String`

  The area id, such as "appearance" or "app:dev.sinty.Write".
- `Label String`

  The label shown for it.
- `IconName String`

  The icon name.
- `Options Vec<ProfileOption>`

  The options, in the order they are shown.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileAreaInfo
```

###### `Find`

Returns the position of an option, or -1.

```foundation
fn Find(self, key String) i32
```

###### `ToData`

Writes the area as compact JSON.

```foundation
fn ToData(self) String
```

###### `WriteJson`

Writes the area as a JSON object.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `ProfileChoice`

One value a choice option can take.

```foundation
struct ProfileChoice
```

Implements: `Cloner<ProfileChoice>`.

Fields:

- `Value String`

  The value, as stored.
- `Label String`

  The label shown for it.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileChoice
```

#### `ProfileCondition`

One condition of a profile rule.

```foundation
struct ProfileCondition
```

Implements: `Cloner<ProfileCondition>`.

Fields:

- `Kind String`

  The kind, one of ProfileConditionKinds.
- `Days i32`

  The days a time condition holds, Monday as the lowest bit.
- `StartMinute i32`

  The minute of the day a time condition starts.
- `EndMinute i32`

  The minute of the day a time condition ends.
- `Match String`

  The network, screen, device or key owner to match, or empty.
- `BelowPercent i32`

  The battery level a battery condition holds below.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileCondition
```

###### `Covers`

Tells whether a moment falls inside a time condition.

```foundation
fn Covers(self, time LocalTime) bool
```

###### `HasDay`

Tells whether the condition includes a day, 1 for Monday.

```foundation
fn HasDay(self, dayOfWeek i32) bool
```

###### `Holds`

Tells whether the condition holds for the facts.

```foundation
fn Holds(self, facts ProfileFacts) bool
```

###### `WriteJson`

Writes the condition as a JSON object.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `ProfileFacts`

What is true now, for deciding which profile applies.

```foundation
struct ProfileFacts
```

Fields:

- `Now LocalTime`

  The local time.
- `WifiSsid String`

  The Wi-Fi network in use, or empty.
- `Screens List`

  The names of the connected screens.
- `Devices List`

  The names of the connected devices.
- `Fullscreen bool`

  Whether an app is full screen.
- `Game bool`

  Whether a game runs.
- `Presenting bool`

  Whether the screen is presented or shared.
- `KeyPresent bool`

  Whether a Sinty Key is inserted.
- `KeyOwner String`

  The owner of the inserted Sinty Key.
- `OnBattery bool`

  Whether the device runs on battery.
- `BatteryPercent i32`

  The battery charge in percent.

#### `ProfileOption`

One setting of an area that a profile can change.

```foundation
struct ProfileOption
```

Implements: `Cloner<ProfileOption>`.

Fields:

- `Key String`

  The key inside the area.
- `Label String`

  The label shown for it.
- `Subtitle String`

  The line shown under the label, or empty.
- `Kind String`

  The kind: boolean, integer, number, text, choice or structured.
- `Min f64`

  The lowest value of a number.
- `Max f64`

  The highest value of a number.
- `ReadOnly bool`

  Whether profiles can only record it.
- `Choices Vec<ProfileChoice>`

  The values of a choice.

##### Methods

###### `AddChoice`

Returns the option with one more choice.

```foundation
fn AddChoice(self, value String, label String) ProfileOption
```

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileOption
```

###### `LabelFor`

Returns the label of a choice value, or nothing for other kinds.

```foundation
fn LabelFor(self, json String) Option<String>
```

###### `WithRange`

Returns the option with a range.

```foundation
fn WithRange(self, low f64, high f64) ProfileOption
```

###### `WithSubtitle`

Returns the option with a subtitle.

```foundation
fn WithSubtitle(self, subtitle String) ProfileOption
```

###### `WriteJson`

Writes the option as a JSON object.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `ProfileRule`

A rule that activates a profile when all its conditions hold.

```foundation
struct ProfileRule
```

Implements: `Cloner<ProfileRule>`.

Fields:

- `Conditions Vec<ProfileCondition>`

  The conditions, all of which must hold.
- `Enabled bool`

  Whether the rule is in use.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileRule
```

###### `Holds`

Tells whether the rule holds for the facts.

```foundation
fn Holds(self, facts ProfileFacts) bool
```

###### `Specificity`

Returns how specific the rule is: its number of conditions.

```foundation
fn Specificity(self) i32
```

###### `WriteJson`

Writes the rule as a JSON object.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `ProfileSelection`

The profile chosen for the current facts.

```foundation
struct ProfileSelection
```

Fields:

- `Profile i32`

  The position of the profile in the set, or -1 for none.
- `Rule i32`

  The position of the rule that chose it, or -1.
- `Manual bool`

  Whether the user chose it by hand.

#### `ProfileSet`

The profiles of the user.

```foundation
struct ProfileSet
```

Fields:

- `Profiles Vec<Profile>`

  The profiles, in the order the user sees them.

##### Methods

###### `Choose`

Chooses the profile to apply: the manual one when it exists, else
the profile with the most specific rule that holds.

```foundation
fn Choose(self, manualId String, suppressedId String, facts ProfileFacts) ProfileSelection
```

###### `Find`

Returns the position of a profile, or -1.

```foundation
fn Find(self, id String) i32
```

###### `ToData`

Writes the set as the pretty JSON the profile file holds.

```foundation
fn ToData(self) String
```

###### `UniqueId`

Returns a new id derived from a name that no profile uses.

```foundation
fn UniqueId(self, name String) String
```

#### `ProfileValue`

One setting a profile changes, as the JSON text of its value.

```foundation
struct ProfileValue
```

Implements: `Cloner<ProfileValue>`.

Fields:

- `Area String`

  The area the setting belongs to.
- `Key String`

  The key of the setting inside its area.
- `Json String`

  The value, as JSON text.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileValue
```

#### `ProfilesClient`

Talks to the profiles service for the whole process: follows which
profile is active and why, and asks the service to load, save and
switch profiles.

```foundation
struct ProfilesClient
```

##### Methods

###### `Activate`

Activates a profile; a source names who asked, or is empty.

```foundation
fn Activate(self, id String, source String, $done fn(String) void) void
```

###### `ActiveProfile`

Returns the id of the active profile, or empty.

```foundation
fn ActiveProfile(self) String
```

###### `Areas`

Lists the settings areas profiles can change.

```foundation
fn Areas(self, $done fn(Vec<ProfileAreaInfo>, String) void) void
```

###### `Available`

Tells whether the service answers.

```foundation
fn Available(self) bool
```

###### `Capture`

Captures the current settings into a profile with an id.

```foundation
fn Capture(self, id String, $done fn(Option<Profile>, String) void) void
```

###### `Deactivate`

Leaves the active profile.

```foundation
fn Deactivate(self, $done fn(String) void) void
```

###### `Detail`

Returns the detail of the reason, such as the rule that matched.

```foundation
fn Detail(self) String
```

###### `Facts`

Reads the facts the service decides with, as a JSON object.

```foundation
fn Facts(self, $done fn(String, String) void) void
```

###### `Load`

Loads the saved profiles; the handler gets them, or nothing and
the error.

```foundation
fn Load(self, $done fn(Option<ProfileSet>, String) void) void
```

###### `OnProfilesChanged`

Calls a handler whenever the saved profiles change.

```foundation
fn OnProfilesChanged(self, $handler fn() void) void
```

###### `OnStatusChanged`

Calls a handler whenever the active profile or its reason changes.

```foundation
fn OnStatusChanged(self, $handler fn() void) void
```

###### `Pointer`

Returns the instance used to connect and disconnect profile changes.
SAFETY: the pointer is borrowed for the lifetime of the client.

```foundation
fn Pointer(self) *void
```

###### `Reason`

Returns why the active profile is active: manual, rule or empty.

```foundation
fn Reason(self) String
```

###### `Remove`

Deletes a profile; the handler gets the error, or empty.

```foundation
fn Remove(self, id String, $done fn(String) void) void
```

###### `Save`

Saves a profile; the handler gets its id, or nothing and the error.

```foundation
fn Save(self, profile Profile, $done fn(Option<String>, String) void) void
```

#### `QuickSettingTile`

Holds a quick setting tile: an icon, a title and an optional subtitle,
cycling through states when clicked.

```foundation
struct QuickSettingTile
```

Fields:

- `Button Button`

  Holds the button.

##### Methods

###### `Active`

Tells whether the tile is in its last state.

```foundation
fn Active(self) bool
```

###### `AutoToggle`

Tells whether a click moves to the next state.

```foundation
fn AutoToggle(self) bool
```

###### `IconName`

Returns the icon name.

```foundation
fn IconName(self) String
```

###### `OnActiveChanged`

Runs a handler when the state changes.

```foundation
fn OnActiveChanged(self, $handler fn() void) void
```

###### `SetActive`

Moves to the last state, or back to the first.

```foundation
fn SetActive(self, active bool) void
```

###### `SetAutoToggle`

Lets a click move to the next state, or leaves it to the caller.

```foundation
fn SetAutoToggle(self, auto bool) void
```

###### `SetCompact`

Shows only the icon, for a narrow grid.

```foundation
fn SetCompact(self, compact bool) void
```

###### `SetIconName`

Shows another icon.

```foundation
fn SetIconName(self, icon String) void
```

###### `SetState`

Sets the state, kept within the states.

```foundation
fn SetState(self, state i32) void
```

###### `SetStateCount`

Sets how many states the tile cycles through, two or more.

```foundation
fn SetStateCount(self, count i32) void
```

###### `SetSubtitle`

Shows a subtitle under the title, or none when empty.

```foundation
fn SetSubtitle(self, subtitle String) void
```

###### `SetTitle`

Shows another title.

```foundation
fn SetTitle(self, title String) void
```

###### `State`

Returns the state, from zero.

```foundation
fn State(self) i32
```

###### `StateCount`

Returns how many states the tile cycles through.

```foundation
fn StateCount(self) i32
```

###### `Subtitle`

Returns the subtitle.

```foundation
fn Subtitle(self) String
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

#### `ReadAloudButton`

Reads text aloud through the desktop speech service and stops when
clicked again, reporting each word as it is spoken.

```foundation
struct ReadAloudButton
```

Fields:

- `Icon IconButton`

  Holds the icon button.

##### Methods

###### `OnDone`

Runs a handler when reading ends, telling whether it reached the
end.

```foundation
fn OnDone(self, $handler fn(bool) void) void
```

###### `OnWord`

Runs a handler with the offset and length of each word read.

```foundation
fn OnWord(self, $handler fn(i32, i32) void) void
```

###### `Reading`

Tells whether it is reading.

```foundation
fn Reading(self) bool
```

###### `SetText`

Sets the text to read.

```foundation
fn SetText(self, value String) void
```

###### `SetTextFunc`

Reads the text a function returns at the time of the click instead.

```foundation
fn SetTextFunc(self, $source fn() String) void
```

###### `Text`

Returns the text to read.

```foundation
fn Text(self) String
```

###### `Toggle`

Starts reading, or stops.

```foundation
fn Toggle(self) void
```

#### `RecentColorsRow`

Shows the colours picked last with the desktop colour picker, as
swatches that report their colour when clicked. Hidden while empty.

```foundation
struct RecentColorsRow
```

Fields:

- `Root Box`

  Holds the row.

##### Methods

###### `OnPicked`

Runs a handler with the hex code of a picked swatch.

```foundation
fn OnPicked(self, $handler fn(String) void) void
```

#### `RecentDocument`

A document the recent files list holds.

```foundation
struct RecentDocument
```

Implements: `Cloner<RecentDocument>`.

Fields:

- `Uri String`

  Holds the URI of the document.
- `DisplayName String`

  Holds the name to show.
- `Description String`

  Holds the description, or "".
- `MimeType String`

  Holds the MIME type, or "".
- `Modified i64`

  Holds when it was last changed, in seconds since 1970.

##### Methods

###### `Clone`

Returns a separate copy.

```foundation
fn Clone(self) RecentDocument
```

#### `RibbonButton`

Holds a ribbon button that runs an action or a handler.

```foundation
struct RibbonButton
```

Fields:

- `Item RibbonItem`

  Holds the item.

##### Methods

###### `Button`

Returns the button.

```foundation
fn Button(self) Button
```

#### `RibbonContext`

Holds one context of a ribbon: a named strip of items, with its tab.

```foundation
struct RibbonContext
```

Fields:

- `Strip Widget`

  Holds the strip.

##### Methods

###### `Add`

Adds an item at the end.

```foundation
fn Add(self, item RibbonItem) RibbonItem
```

###### `AddButton`

Adds a button.

```foundation
fn AddButton(self, icon String, label String, tooltip String, command String, target Option<Variant>) RibbonButton
```

###### `AddMenu`

Adds a menu button.

```foundation
fn AddMenu(self, icon String, label String, tooltip String) RibbonMenu
```

###### `AddSelector`

Adds a selector.

```foundation
fn AddSelector(self, tooltip String, widthChars i32, icon String) RibbonSelector
```

###### `AddSeparator`

Adds a separator.

```foundation
fn AddSeparator(self) RibbonItem
```

###### `AddToggle`

Adds a toggle.

```foundation
fn AddToggle(self, icon String, label String, tooltip String, command String, target Option<Variant>) RibbonToggle
```

###### `AddWidget`

Adds any widget.

```foundation
fn AddWidget(self, widget IsWidget, label String, icon String) RibbonItem
```

###### `IconName`

Returns the icon name.

```foundation
fn IconName(self) String
```

###### `Id`

Returns the id.

```foundation
fn Id(self) String
```

###### `ItemAt`

Returns the item at an index.

```foundation
fn ItemAt(self, index i32) RibbonItem
```

###### `ItemCount`

Returns the number of items.

```foundation
fn ItemCount(self) i32
```

###### `SetShown`

Shows or hides the tab, such as for a context that applies only to
a selection.

```foundation
fn SetShown(self, shown bool) void
```

###### `Shown`

Tells whether the tab shows.

```foundation
fn Shown(self) bool
```

###### `Title`

Returns the title shown on the tab.

```foundation
fn Title(self) String
```

#### `RibbonItem`

Holds one item of a ribbon context: a button, toggle, selector, menu,
separator or any widget. Items that do not fit go to the More menu.

```foundation
struct RibbonItem
```

Fields:

- `Widget Widget`

  Holds the widget the strip shows.

##### Methods

###### `IconName`

Returns the icon name.

```foundation
fn IconName(self) String
```

###### `Id`

Returns the id of the item.

```foundation
fn Id(self) String
```

###### `Kind`

Returns the kind: button, toggle, selector, menu, separator or
widget.

```foundation
fn Kind(self) String
```

###### `Label`

Returns the label.

```foundation
fn Label(self) String
```

###### `OnActivated`

Runs a handler when the item is used.

```foundation
fn OnActivated(self, $handler fn() void) void
```

###### `SetIconName`

Shows another icon.

```foundation
fn SetIconName(self, icon String) void
```

###### `SetLabel`

Shows another label.

```foundation
fn SetLabel(self, label String) void
```

###### `SetLabelInCompact`

Shows the label next to the icon in the compact style too.

```foundation
fn SetLabelInCompact(self, shown bool) void
```

###### `SetShortcut`

Sets the shortcut shown in the tooltip, in place of the one of the
action.

```foundation
fn SetShortcut(self, shortcut String) void
```

###### `SetTooltip`

Sets the tooltip; the label is used when empty.

```foundation
fn SetTooltip(self, tooltip String) void
```

###### `Tooltip`

Returns the tooltip.

```foundation
fn Tooltip(self) String
```

#### `RibbonMenu`

Holds a ribbon menu button: its menu comes from a builder run each time
it opens, or from a menu model.

```foundation
struct RibbonMenu
```

Fields:

- `Item RibbonItem`

  Holds the item.

##### Methods

###### `Popup`

Opens the menu.

```foundation
fn Popup(self) void
```

###### `SetBuilder`

Builds the menu with a function each time it opens.

```foundation
fn SetBuilder(self, $build fn(ContextMenu) void) void
```

###### `SetFace`

Shows a widget, such as a colour swatch, in place of the icon.

```foundation
fn SetFace(self, face IsWidget) void
```

###### `SetMenuModel`

Shows a menu model as the menu.

```foundation
fn SetMenuModel(self, model IsMenuModel) void
```

#### `RibbonSelector`

Holds a ribbon selector: the chosen option and a menu of options,
separators and extra rows.

```foundation
struct RibbonSelector
```

Fields:

- `Item RibbonItem`

  Holds the item.

##### Methods

###### `AddExtra`

Adds rows built by a function each time the menu opens.

```foundation
fn AddExtra(self, $build fn(ContextMenu) void) void
```

###### `AddOption`

Adds an option.

```foundation
fn AddOption(self, id String, label String) void
```

###### `AddSeparator`

Adds a separator between options.

```foundation
fn AddSeparator(self) void
```

###### `Choose`

Chooses an option by id or label as if the user picked it; tells
whether one matched.

```foundation
fn Choose(self, option String) bool
```

###### `ClearOptions`

Removes every option.

```foundation
fn ClearOptions(self) void
```

###### `OnChanged`

Runs a handler with the id of each option the user chooses.

```foundation
fn OnChanged(self, $handler fn(String) void) void
```

###### `Selected`

Returns the id of the chosen option.

```foundation
fn Selected(self) String
```

###### `SetSelected`

Chooses an option by id and shows its label.

```foundation
fn SetSelected(self, id String) void
```

###### `SetText`

Shows a text, such as a value that is not among the options.

```foundation
fn SetText(self, value String) void
```

###### `Text`

Returns the text shown.

```foundation
fn Text(self) String
```

#### `RibbonToggle`

Holds a ribbon toggle.

```foundation
struct RibbonToggle
```

Fields:

- `Item RibbonItem`

  Holds the item.

##### Methods

###### `Active`

Tells whether it is on.

```foundation
fn Active(self) bool
```

###### `Button`

Returns the toggle button.

```foundation
fn Button(self) ToggleButton
```

###### `OnToggled`

Runs a handler with the new state when it changes.

```foundation
fn OnToggled(self, $handler fn(bool) void) void
```

###### `SetActive`

Turns it on or off.

```foundation
fn SetActive(self, active bool) void
```

#### `RowSwipe`

Holds the swipe actions of a row and the gestures that reveal them.

```foundation
struct RowSwipe
```

##### Methods

###### `Add`

Adds an action to one side.

```foundation
fn Add(self, edge SwipeEdge, choice SwipeAction) void
```

###### `AppendTo`

Adds every action to a context menu.

```foundation
fn AppendTo(self, menu ContextMenu) void
```

###### `Clear`

Removes every action.

```foundation
fn Clear(self) void
```

###### `Close`

Slides the row back over its actions.

```foundation
fn Close(self) void
```

###### `CloseNow`

Puts the row back over its actions at once.

```foundation
fn CloseNow(self) void
```

###### `IsOpen`

Tells whether the actions show.

```foundation
fn IsOpen(self) bool
```

###### `MenuEnabled`

Tells whether the context menu lists the swipe actions.

```foundation
fn MenuEnabled(self) bool
```

###### `SetMenuEnabled`

Lists the swipe actions in the context menu, or not.

```foundation
fn SetMenuEnabled(self, enabled bool) void
```

#### `RulerWidget`

Holds a ruler over a page, in millimetres, whose margin handles drag.

```foundation
struct RulerWidget
```

Fields:

- `Area Widget`

  Holds the drawing area.

##### Methods

###### `LeftMarginMm`

Returns the left margin in millimetres.

```foundation
fn LeftMarginMm(self) f64
```

###### `OnMarginsChanged`

Calls a handler with both margins each time a handle moves.

```foundation
fn OnMarginsChanged(self, $handler fn(f64, f64) void) void
```

###### `PageWidthMm`

Returns the page width in millimetres.

```foundation
fn PageWidthMm(self) f64
```

###### `RightMarginMm`

Returns the right margin in millimetres.

```foundation
fn RightMarginMm(self) f64
```

###### `SetLeftMarginMm`

Changes the left margin in millimetres.

```foundation
fn SetLeftMarginMm(self, value f64) void
```

###### `SetPageWidthMm`

Changes the page width in millimetres.

```foundation
fn SetPageWidthMm(self, value f64) void
```

###### `SetRightMarginMm`

Changes the right margin in millimetres.

```foundation
fn SetRightMarginMm(self, value f64) void
```

#### `Runtime`

Owns the toolkit loop and the message queue of an application.

```foundation
struct Runtime
```

##### Methods

###### `Accent`

Returns the accent colour in use, as #rrggbb.

```foundation
fn Accent(self) String
```

###### `After`

Posts a message after a delay in milliseconds.

```foundation
fn After(self, milliseconds u32, code u64) u32
```

###### `AppDark`

Tells whether the application shows its dark look.

```foundation
fn AppDark(self) bool
```

###### `Emitter`

Returns the emitter widgets use to post messages.

```foundation
fn Emitter(self) Emitter
```

###### `FollowScheme`

Lets the application follow the desktop light or dark look again.

```foundation
fn FollowScheme(self) void
```

###### `FollowShellTone`

Makes the look follow the shell tone, for the desktop shell.

```foundation
fn FollowShellTone(self) void
```

###### `ForceAccent`

Keeps one accent colour, as #rrggbb, whatever the desktop says.

```foundation
fn ForceAccent(self, hex String) void
```

###### `ForceScheme`

Keeps the application light or dark whatever the desktop says.

```foundation
fn ForceScheme(self, dark bool) void
```

###### `Next`

Waits for the next message, running the toolkit meanwhile.

Returns nothing once Quit was called and no message is waiting.

```foundation
fn Next(self) Option<Event>
```

###### `NotifyThemeChanges`

Posts code whenever the light or dark look or the accent changes;
zero stops it. The code must fit in 32 bits.

```foundation
fn NotifyThemeChanges(self, code u64) void
```

###### `Quit`

Ends the loop after the waiting messages.

```foundation
fn Quit(self) void
```

#### `SandboxApp`

An installed sandbox app and its desktop and portal identifiers.

```foundation
struct SandboxApp
```

Implements: `Cloner<SandboxApp>`.

Fields:

- `Backend String`

  Identifies the provider.
- `Id String`

  Names the app in its provider.
- `Name String`

  Holds the name displayed to the user.
- `DesktopId String`

  Names the desktop entry.
- `PortalId String`

  Identifies the app in portal grants.
- `IconName String`

  Holds the icon of the desktop entry.
- `Version String`

  Holds the installed version.

##### Methods

###### `BackendLabel`

Returns the provider name for badges.

```foundation
fn BackendLabel(self) String
```

###### `Clone`

Copies the app and its declared permissions.

```foundation
fn Clone(self) SandboxApp
```

###### `Matches`

Compares a desktop, package or portal identifier.

```foundation
fn Matches(self, id String) bool
```

#### `SandboxPermission`

One sandbox permission and the defaults used to reset it.

```foundation
struct SandboxPermission
```

Implements: `Cloner<SandboxPermission>`.

Fields:

- `Group String`

  Section identifier.
- `Key String`

  Name within the section.
- `Kind String`

  Toggle, filesystem, bus policy or value.
- `Label String`

  Short display label.
- `Detail String`

  Explanation of the permission.
- `Enabled bool`

  Whether the permission is currently allowed.
- `DefaultEnabled bool`

  Whether the application requested it.
- `Value String`

  Effective access mode or value.
- `DefaultValue String`

  Original access mode or value.
- `Overridden bool`

  Whether a user override is active.
- `Editable bool`

  Whether this row supports a switch.
- `Revocable bool`

  Whether this is a file picker grant.
- `NativeKey String`

  Provider-specific setting.
- `Category String`

  Privacy category, if any.

##### Methods

###### `Clone`

Returns a copy of the permission.

```foundation
fn Clone(self) SandboxPermission
```

#### `ScaleBin`

Holds a bin that draws its child larger by a factor, as a TV window
and its dialogs do, while the child keeps laying out at its own size.

```foundation
struct ScaleBin
```

Fields:

- `Custom CustomWidget`

  Holds the widget to place in a parent.

##### Methods

###### `Factor`

Returns the scale factor, 1 when the child is drawn at its size.

```foundation
fn Factor(self) f64
```

###### `SetFactor`

Changes the scale factor and lays the child out again.

```foundation
fn SetFactor(self, factor f64) void
```

#### `ScaledImage`

The pixels of a decoded and scaled image, straight red, green, blue and
alpha bytes in every row.

```foundation
struct ScaledImage
```

Fields:

- `Width i32`

  Width of the image in pixels.
- `Height i32`

  Height of the image in pixels.
- `HasAlpha bool`

  Tells whether every pixel holds an alpha byte.
- `Pixels DownloadedPixels`

  Holds the rows of pixels.

#### `ScreenshotCarousel`

Holds the screenshots of an app page: one shown at a time in a frame,
with arrows, dots and a full-screen viewer.

```foundation
struct ScreenshotCarousel
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `Count`

Returns the number of screenshots.

```foundation
fn Count(self) i32
```

###### `OpenViewer`

Opens the full-screen viewer on the current screenshot.

```foundation
fn OpenViewer(self) void
```

###### `SetImage`

Shows a screenshot that finished loading at an index.

```foundation
fn SetImage(self, index i32, paintable IsPaintable) void
```

#### `ScrollFade`

Fades the edges of a scrolled window where more content is hidden.

```foundation
struct ScrollFade
```

Fields:

- `Widget Widget`

  Holds the bin.

##### Methods

###### `FadeSize`

Returns the height of each fade.

```foundation
fn FadeSize(self) i32
```

###### `SetFadeSize`

Sets the height of each fade.

```foundation
fn SetFadeSize(self, size i32) void
```

###### `SetTopOffset`

Sets the band at the top left unfaded, such as under a header.

```foundation
fn SetTopOffset(self, offset i32) void
```

###### `TopOffset`

Returns the band at the top left unfaded.

```foundation
fn TopOffset(self) i32
```

#### `SearchActions`

Collects the secondary buttons of one search result.

```foundation
struct SearchActions
```

##### Methods

###### `Add`

Adds a button. The label is the tooltip, or the button text when
there is no icon; the icon is a symbolic icon name or nothing.

```foundation
fn Add(&self, id String, label String, icon String) void
```

#### `SearchBubble`

Holds a search field shaped as a bubble for the floating bar.

```foundation
struct SearchBubble
```

Fields:

- `Root Box`

  Holds the bubble.

##### Methods

###### `Clear`

Empties the field.

```foundation
fn Clear(self) void
```

###### `Entry`

Returns the toolkit search field.

```foundation
fn Entry(self) SearchEntry
```

###### `GrabFocusEntry`

Moves keyboard focus into the field.

```foundation
fn GrabFocusEntry(self) void
```

###### `Large`

Tells whether the bubble is the large, row-filling kind.

```foundation
fn Large(self) bool
```

###### `OnSearchChanged`

Calls a handler with the text whenever the search changes.

```foundation
fn OnSearchChanged(self, $handler fn(String) void) u64
```

###### `Placeholder`

Returns the placeholder shown while the field is empty.

```foundation
fn Placeholder(self) String
```

###### `SetExpanded`

Lets the bubble fill its row or keeps it at the end.

```foundation
fn SetExpanded(self, expanded bool) void
```

###### `SetLarge`

Makes the bubble large and filling its row, or small again.

```foundation
fn SetLarge(self, value bool) void
```

###### `SetPlaceholder`

Replaces the placeholder shown while the field is empty.

```foundation
fn SetPlaceholder(self, value String) void
```

###### `SetText`

Replaces the text of the field.

```foundation
fn SetText(self, value String) void
```

###### `Text`

Returns the text typed in the field.

```foundation
fn Text(self) String
```

#### `SearchCall`

Holds one call from the desktop search, read with SearchCallOf.

```foundation
struct SearchCall
```

Fields:

- `Call Call`

  Holds the call to answer.
- `Method String`

  Names the method: GetInitialResultSet, GetSubsearchResultSet,
  GetResultMetas, ActivateResult, ActivateAction or LaunchSearch.
- `Terms List`

  Holds the query split on whitespace.
- `Ids List`

  Holds the result ids asked for by GetResultMetas.
- `Id String`

  Holds the result activated.
- `Action String`

  Holds the action activated by ActivateAction.

#### `SearchEntry`

Holds a search field.

```foundation
struct SearchEntry
```

Fields:

- `Root Box`

  Holds the widget to place.
- `Entry SearchEntry`

  Holds the search field.

#### `SearchMeta`

Describes one search result for the desktop search. Keep secrets out
of every field: the shell shows them in the launcher.

```foundation
struct SearchMeta
```

Fields:

- `Id String`

  Identifies the result when it is activated.
- `Name String`

  Holds the title of the row.
- `Description String`

  Holds the second line of the row, or nothing.
- `Icon String`

  Names a themed icon for the row, or nothing for the app icon.
- `Score f64`

  Ranks the result within the app; higher comes first.

#### `SearchMetas`

Collects the metas answering GetResultMetas.

```foundation
struct SearchMetas
```

##### Methods

###### `Add`

Adds one result.

```foundation
fn Add(&self, meta SearchMeta) void
```

###### `AddWithActions`

Adds one result with secondary buttons; clicking one sends
ActivateAction with its id.

```foundation
fn AddWithActions(&self, meta SearchMeta, &actions SearchActions) void
```

#### `SearchableExpanderRow`

Holds an expander row with a search field and a list of rows below it.

```foundation
struct SearchableExpanderRow
```

Fields:

- `Expander ExpanderRow`

  Holds the expander.
- `Search SearchEntry`

  Holds the search field.
- `List ListBox`

  Holds the list the rows go in.

#### `SectionedList`

Holds a searchable list of choices grouped under headers, with the
header of the section scrolled past kept pinned at the top.

```foundation
struct SectionedList
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `AddItem`

Adds a row to the last section, with an optional line under it.

```foundation
fn AddItem(self, id String, label String, subtitle String) void
```

###### `AddSection`

Starts a new section with a title; later rows go under it.

```foundation
fn AddSection(self, title String) void
```

###### `OnSelected`

Calls a handler with the identifier of each chosen row.

```foundation
fn OnSelected(self, $handler fn(String) void) void
```

###### `Select`

Chooses the row with an identifier and scrolls its section into
view.

```foundation
fn Select(self, id String) void
```

###### `SelectedId`

Returns the identifier of the chosen row, or an empty text.

```foundation
fn SelectedId(self) String
```

#### `SelectionItem`

One choice of a selection row.

```foundation
struct SelectionItem
```

Implements: `Cloner<SelectionItem>`.

Fields:

- `Id String`

  The value reported when it is picked.
- `Label String`

  The text shown.
- `Subtitle String`

  The line under the text, or empty.
- `Icon Option<Icon>`

  The icon shown before the text, or nothing.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) SelectionItem
```

#### `SelectionRow`

Holds an expander row that lets the user pick one value from a list;
the chosen value is shown dimmed in the header.

```foundation
struct SelectionRow
```

Fields:

- `Expander ExpanderRow`

  Holds the expander.

##### Methods

###### `CurrentValue`

Returns the value of the chosen item.

```foundation
fn CurrentValue(self) String
```

###### `OnSelected`

Calls a handler with the value the user picks.

```foundation
fn OnSelected(self, $handler fn(String) void) void
```

###### `Row`

Returns the list row to add to a group.

```foundation
fn Row(self) ListBoxRow
```

###### `SelectedIndex`

Returns the position of the chosen item, or -1.

```foundation
fn SelectedIndex(self) i32
```

###### `SetCurrentValue`

Chooses the item with a value, showing its text in the header.

```foundation
fn SetCurrentValue(self, chosen String) void
```

###### `SetDetailedItems`

Replaces the items with values, texts, subtitles and icons.

```foundation
fn SetDetailedItems(self, items Vec<SelectionItem>) void
```

###### `SetItems`

Replaces the items, each value being its text.

```foundation
fn SetItems(self, labels List) void
```

###### `SetSelectedIndex`

Chooses the item at a position.

```foundation
fn SetSelectedIndex(self, position i32) void
```

###### `ShowValue`

Shows a value in the header without choosing it.

```foundation
fn ShowValue(self, shown String) void
```

#### `ShadeBin`

Darkens a child by drawing black over it at a given strength.

```foundation
struct ShadeBin
```

Fields:

- `Widget Widget`

  Holds the bin.

##### Methods

###### `SetShade`

Sets the strength, from 0 to 1.

```foundation
fn SetShade(self, shade f64) void
```

###### `Shade`

Returns the strength, from 0 to 1.

```foundation
fn Shade(self) f64
```

#### `SharedClock`

Ticks once at the start of every local minute, for every clock on screen.

```foundation
struct SharedClock
```

Fields:

- `State *void`

##### Methods

###### `ConnectMinuteChanged`

Calls handler at each new minute; returns an id for Disconnect.

```foundation
fn ConnectMinuteChanged(self, $handler fn() void) i32
```

###### `Disconnect`

Removes a handler added with ConnectMinuteChanged.

```foundation
fn Disconnect(self, id i32) void
```

#### `ShellConfirmDialog`

Holds a full-screen shell confirmation: an icon, a title, a description,
optional choices and Cancel, another action and the main action.

```foundation
struct ShellConfirmDialog
```

Fields:

- `Dialog ShellDialog`

  Holds the dialog.

##### Methods

###### `ActivatePrimary`

Presses the main action when it can be pressed.

```foundation
fn ActivatePrimary(self) void
```

###### `AddOption`

Adds a choice above the buttons, with an optional line under it.

```foundation
fn AddOption(self, title String, subtitle String) Button
```

###### `Body`

Returns the description.

```foundation
fn Body(self) String
```

###### `CancelButton`

Returns the Cancel button.

```foundation
fn CancelButton(self) Button
```

###### `CloseDialog`

Answers Cancel unless already answered, then fades the dialog out.

```foundation
fn CloseDialog(self) void
```

###### `ClosesOnPrimary`

Tells whether the main action closes the dialog.

```foundation
fn ClosesOnPrimary(self) bool
```

###### `ClosesOnResponse`

Tells whether an answer closes the dialog.

```foundation
fn ClosesOnResponse(self) bool
```

###### `CustomArea`

Returns the area between the text and the buttons.

```foundation
fn CustomArea(self) Box
```

###### `FadeOut`

Fades the dialog out and hides it.

```foundation
fn FadeOut(self) void
```

###### `FocusPrimary`

Moves the keyboard focus to the main action.

```foundation
fn FocusPrimary(self) void
```

###### `HasCancel`

Tells whether Cancel is shown.

```foundation
fn HasCancel(self) bool
```

###### `Heading`

Returns the title.

```foundation
fn Heading(self) String
```

###### `OnResponse`

Calls a handler with the answer.

```foundation
fn OnResponse(self, $handler fn(ConfirmResponse) void) void
```

###### `OpenDialog`

Fades the dialog in.

```foundation
fn OpenDialog(self) void
```

###### `Present`

Shows the dialog.

```foundation
fn Present(self) void
```

###### `PrimaryButton`

Returns the main action button.

```foundation
fn PrimaryButton(self) Button
```

###### `PrimarySensitive`

Tells whether the main action can be pressed.

```foundation
fn PrimarySensitive(self) bool
```

###### `SetBody`

Changes the description, hidden when empty.

```foundation
fn SetBody(self, body String) void
```

###### `SetClosesOnPrimary`

Keeps the dialog open after the main action, for one that checks
what was typed first.

```foundation
fn SetClosesOnPrimary(self, closes bool) void
```

###### `SetClosesOnResponse`

Keeps the dialog open after any answer.

```foundation
fn SetClosesOnResponse(self, closes bool) void
```

###### `SetHasCancel`

Shows or hides Cancel.

```foundation
fn SetHasCancel(self, shown bool) void
```

###### `SetHeading`

Changes the title.

```foundation
fn SetHeading(self, heading String) void
```

###### `SetPrimarySensitive`

Lets the main action be pressed or not.

```foundation
fn SetPrimarySensitive(self, sensitive bool) void
```

###### `SetSecondary`

Shows the other action with a label and a style.

```foundation
fn SetSecondary(self, label String, style ConfirmActionStyle) void
```

#### `ShellDialog`

Holds a layer-shell window used as a dialog in the shell: above the
normal windows, closed with Escape.

```foundation
struct ShellDialog
```

Fields:

- `Window Window`

  Holds the window.

##### Methods

###### `CloseDialog`

Hides the dialog; a confirmation answers Cancel first.

```foundation
fn CloseDialog(self) void
```

###### `ContentBox`

Returns the area to put the content in.

```foundation
fn ContentBox(self) Box
```

###### `MarginBottom`

Returns the bottom-edge margin in pixels.

```foundation
fn MarginBottom(self) i32
```

###### `MarginLeft`

Returns the left-edge margin in pixels.

```foundation
fn MarginLeft(self) i32
```

###### `MarginRight`

Returns the right-edge margin in pixels.

```foundation
fn MarginRight(self) i32
```

###### `MarginTop`

Returns the top-edge margin in pixels.

```foundation
fn MarginTop(self) i32
```

###### `OpenDialog`

Shows the dialog; a confirmation fades in.

```foundation
fn OpenDialog(self) void
```

###### `SetMargins`

Sets layer-shell edge margins in pixels.

```foundation
fn SetMargins(self, top i32, bottom i32, left i32, right i32) void
```

#### `SidebarRow`

Holds a navigation row of an application sidebar: one icon and one
label on a flat button, with an optional detail line and badge.

```foundation
struct SidebarRow
```

Fields:

- `Button Button`

  Holds the clickable row.

##### Methods

###### `AddSuffix`

Adds a widget after the title, such as a count.

```foundation
fn AddSuffix(self, widget IsWidget) void
```

###### `Badge`

Returns the badge text, empty when there is none.

```foundation
fn Badge(self) String
```

###### `Detail`

Returns the detail line, empty when there is none.

```foundation
fn Detail(self) String
```

###### `IconName`

Returns the icon name the row was made with.

```foundation
fn IconName(self) String
```

###### `SetActive`

Marks the row as the current destination.

```foundation
fn SetActive(self, active bool) void
```

###### `SetBadge`

Shows a badge at the end of the row; empty hides it.

```foundation
fn SetBadge(self, value String) void
```

###### `SetDetail`

Shows a detail line under the title; empty hides it.

```foundation
fn SetDetail(self, value String) void
```

###### `Text`

Returns the title the row was made with.

```foundation
fn Text(self) String
```

###### `UpdateIconName`

Swaps the icon of the row, such as an empty or a full trash.

```foundation
fn UpdateIconName(self, name String) void
```

#### `SidebarTabs`

Switches the pages of a sidebar with evenly sized bubbles.

```foundation
struct SidebarTabs
```

Fields:

- `Switcher Switcher`

  Holds the switcher.

##### Methods

###### `SetReserveBubbleBand`

Reserves the band under the window bubbles above the tabs.

```foundation
fn SetReserveBubbleBand(self, reserve bool) void
```

#### `Signal`

Calls every connected handler, with the same rules as SignalOf.

```foundation
struct Signal
```

##### Methods

###### `Connect`

Connects a handler until the returned watch is dropped.

```foundation
fn Connect(&self, $handler fn() void) SignalWatch
```

###### `Connected`

Counts the handlers still connected.

```foundation
fn Connected(self) i32
```

###### `Emit`

Calls the handlers connected before this call, in connection order.

```foundation
fn Emit(&self) void
```

#### `SignalOf`

Calls every connected handler with a value. Handlers connected while it
emits wait for the next emission; handlers disconnected while it emits
are not called again.

```foundation
struct SignalOf<T>
```

##### Methods

###### `Connect`

Connects a handler until the returned watch is dropped.

```foundation
fn Connect<T>(&self, $handler fn(T) void) SignalWatch
```

###### `Connected`

Counts the handlers still connected.

```foundation
fn Connected<T>(self) i32
```

###### `Emit`

Calls the handlers connected before this call, in connection order.

```foundation
fn Emit<T>(&self, value T) void
```

#### `SignalWatch`

Keeps a handler connected to a signal; dropping it disconnects the
handler, also while the signal is emitting.

```foundation
struct SignalWatch
```

#### `Skeleton`

Holds a placeholder that marks content still loading, with a slow sheen
unless Reduced Motion is on.

```foundation
struct Skeleton
```

Fields:

- `Widget Widget`

  Holds the widget.

##### Methods

###### `Animating`

Tells whether the sheen is moving.

```foundation
fn Animating(self) bool
```

###### `Radius`

Returns the corner radius of a line or block.

```foundation
fn Radius(self) i32
```

###### `SetRadius`

Changes the corner radius of a line or block.

```foundation
fn SetRadius(self, radius i32) void
```

#### `Snapshot`

Paints a widget for one frame; it wraps the SitSnapshot Sit hands to a
custom widget.

```foundation
struct Snapshot
```

##### Methods

###### `Child`

Draws a widget child of the widget being painted.

```foundation
fn Child(self, child IsWidget) void
```

###### `Children`

Draws every child of the widget being painted, in order.

```foundation
fn Children(self) void
```

###### `Fill`

Fills a rectangle with a colour.

```foundation
fn Fill(self, color Color, x f64, y f64, width f64, height f64) void
```

###### `FillRounded`

Fills a rounded rectangle with a colour.

```foundation
fn FillRounded(self, color Color, x f64, y f64, width f64, height f64, radius f64) void
```

###### `InsetShadow`

Draws an inset shadow inside a rounded rectangle, moved by dx and
dy, grown by spread and blurred by blur.

```foundation
fn InsetShadow(self, color Color, x f64, y f64, width f64, height f64, radius f64, offset [2]f64, spread f64, blur f64) void
```

###### `Outline`

Draws an outline of a given width inside a rounded rectangle.

```foundation
fn Outline(self, color Color, x f64, y f64, width f64, height f64, radius f64, thickness f64) void
```

###### `Paintable`

Draws a paintable at the origin, scaled to the given size.

```foundation
fn Paintable(self, paintable Paintable, width f64, height f64) void
```

###### `Pointer`

Returns the native snapshot, for drawing calls not wrapped here.

SAFETY: the pointer is valid only while the draw callback runs.

```foundation
fn Pointer(self) *void
```

###### `Pop`

Ends the last opacity, clip or blur.

```foundation
fn Pop(self) void
```

###### `PushBlur`

Blurs what follows until Pop.

```foundation
fn PushBlur(self, radius f64) void
```

###### `PushClip`

Clips what follows to a rectangle until Pop.

```foundation
fn PushClip(self, x f64, y f64, width f64, height f64) void
```

###### `PushOpacity`

Makes what follows translucent until Pop.

```foundation
fn PushOpacity(self, opacity f64) void
```

###### `PushRoundedClip`

Clips what follows to a rounded rectangle until Pop.

```foundation
fn PushRoundedClip(self, x f64, y f64, width f64, height f64, radius f64) void
```

###### `PushSaturation`

Changes the saturation of what follows, until Pop; 1 keeps the
colours, 0 turns them grey and values above 1 make them richer.

```foundation
fn PushSaturation(self, amount f64) void
```

###### `Restore`

Brings back the transform saved last.

```foundation
fn Restore(self) void
```

###### `Rotate`

Rotates what follows, in degrees clockwise.

```foundation
fn Rotate(self, degrees f64) void
```

###### `Save`

Saves the transform; Restore brings it back.

```foundation
fn Save(self) void
```

###### `Scale`

Scales what follows.

```foundation
fn Scale(self, x f64, y f64) void
```

###### `Translate`

Moves the origin of what follows.

```foundation
fn Translate(self, x f64, y f64) void
```

#### `SourceLanguageCatalog`

The languages described by the definition files in the search folders,
in GtkSourceView's language-spec 2.0 format.

```foundation
struct SourceLanguageCatalog
```

##### Methods

###### `Find`

Returns the position of a language, or -1.

```foundation
fn Find(self, id String) i32
```

###### `Guess`

Picks the language for a file from its name and content type, the
way GtkSourceView does: a name match whose type also fits wins, then
the first name match, then the first type match. Returns "" when no
language fits.

```foundation
fn Guess(self, fileName String, contentType String) String
```

###### `IdAt`

Returns the id of a language, such as "c".

```foundation
fn IdAt(self, index i32) String
```

###### `IsHiddenAt`

Tells whether a language is only meant to be included by others.

```foundation
fn IsHiddenAt(self, index i32) bool
```

###### `Len`

Counts the languages.

```foundation
fn Len(self) i32
```

###### `NameAt`

Returns the name of a language for people.

```foundation
fn NameAt(self, index i32) String
```

###### `PathOf`

Returns the definition file of a language, or "".

```foundation
fn PathOf(self, id String) String
```

###### `SectionAt`

Returns the section of a language, such as "Source" or "Markup".

```foundation
fn SectionAt(self, index i32) String
```

#### `SourceStyleScheme`

The styles of a GtkSourceView style scheme, with every colour resolved
and the parent scheme's styles merged under its own.

```foundation
struct SourceStyleScheme
```

Fields:

- `Id String`

  Identifies the scheme, such as "classic" or "sinty-nord".
- `Name String`

  Names the scheme for people.

##### Methods

###### `BackgroundAt`

Returns the background colour of a style at a position, or "".

```foundation
fn BackgroundAt(self, index i32) String
```

###### `ForegroundAt`

Returns the text colour of a style at a position, or "".

```foundation
fn ForegroundAt(self, index i32) String
```

###### `Has`

Tells whether the scheme defines a style, such as "def:comment".

```foundation
fn Has(self, name String) bool
```

###### `IndexOf`

Returns the position of a style, or -1.

```foundation
fn IndexOf(self, name String) i32
```

#### `SourceView`

A text view set up for editing code and other plain text: monospace,
automatic indentation, spaces for tabs, a smart backspace that removes
a whole indentation step, the Singularity context menu, and optional
line numbers and current line highlight.

```foundation
struct SourceView
```

Fields:

- `View TextView`

  Holds the text view, ready to be put in a scrolled window.

##### Methods

###### `AutoIndent`

Tells whether a new line keeps the indentation of the one before.

```foundation
fn AutoIndent(self) bool
```

###### `Buffer`

Returns the buffer of the view.

```foundation
fn Buffer(self) TextBuffer
```

###### `CompletionWords`

Tells whether typing proposes words already in the text.

```foundation
fn CompletionWords(self) bool
```

###### `HighlightCurrentLine`

Tells whether the line with the cursor is highlighted.

```foundation
fn HighlightCurrentLine(self) bool
```

###### `IndentWidth`

Returns how many columns one indentation step is; 0 or less means
the tab width.

```foundation
fn IndentWidth(self) i32
```

###### `InsertSpaces`

Tells whether Tab inserts spaces instead of a tab character.

```foundation
fn InsertSpaces(self) bool
```

###### `Language`

Returns the language id of the text, or "".

```foundation
fn Language(self) String
```

###### `Pointer`

Returns the native view.

```foundation
fn Pointer(self) *void
```

###### `SetAutoIndent`

Turns automatic indentation on or off.

```foundation
fn SetAutoIndent(self, value bool) void
```

###### `SetBuffer`

Replaces the buffer of the view.

```foundation
fn SetBuffer(self, buffer TextBuffer) void
```

###### `SetCompletionWords`

Proposes words already in the text while typing, after three
characters, or stops.

```foundation
fn SetCompletionWords(self, value bool) void
```

###### `SetHighlightCurrentLine`

Highlights the line with the cursor, or stops.

```foundation
fn SetHighlightCurrentLine(self, value bool) void
```

###### `SetIndentWidth`

Sets how many columns one indentation step is.

```foundation
fn SetIndentWidth(self, value i32) void
```

###### `SetInsertSpaces`

Makes Tab insert spaces or a tab character.

```foundation
fn SetInsertSpaces(self, value bool) void
```

###### `SetLanguage`

Highlights the text with a language by id, such as "c" or "python";
"" stops highlighting.

```foundation
fn SetLanguage(self, id String) void
```

###### `SetLanguageForFile`

Highlights the text with the language that fits a file name, and
returns its id, or "" when none fits.

```foundation
fn SetLanguageForFile(self, fileName String) String
```

###### `SetShowLineNumbers`

Shows or hides the line numbers.

```foundation
fn SetShowLineNumbers(self, value bool) void
```

###### `SetSmartBackspace`

Turns the smart backspace on or off.

```foundation
fn SetSmartBackspace(self, value bool) void
```

###### `SetStyleScheme`

Colours the highlighted text with a style scheme by id.

```foundation
fn SetStyleScheme(self, id String) void
```

###### `SetTabWidth`

Sets how many spaces wide a tab is drawn.

```foundation
fn SetTabWidth(self, value i32) void
```

###### `SetToolbarTopPadding`

Sets the room above the first line.

```foundation
fn SetToolbarTopPadding(self, value i32) void
```

###### `SetUseContextMenu`

Turns the Singularity context menu on or off.

```foundation
fn SetUseContextMenu(self, value bool) void
```

###### `ShowLineNumbers`

Tells whether line numbers are shown.

```foundation
fn ShowLineNumbers(self) bool
```

###### `SmartBackspace`

Tells whether Backspace in the indentation removes a whole step.

```foundation
fn SmartBackspace(self) bool
```

###### `StyleScheme`

Returns the id of the style scheme, or "".

```foundation
fn StyleScheme(self) String
```

###### `TabWidth`

Returns how many spaces wide a tab is drawn.

```foundation
fn TabWidth(self) i32
```

###### `ToolbarTopPadding`

Returns the room above the first line, kept for a floating toolbar.

```foundation
fn ToolbarTopPadding(self) i32
```

###### `UseContextMenu`

Tells whether a right click opens the Singularity context menu.

```foundation
fn UseContextMenu(self) bool
```

#### `SparkLine`

A compact line chart that plots a rolling history of normalised values.

```foundation
struct SparkLine
```

Fields:

- `Area Widget`

  Holds the drawing area.

#### `Speech`

Talks to the desktop speech service: speaks text, reports each word
and sentence as it is spoken, and tells when a job ends.

```foundation
struct Speech
```

##### Methods

###### `Announce`

Speaks a short announcement over what is being read.

```foundation
fn Announce(self, text String) void
```

###### `Disconnect`

Removes a handler added by one of the On functions.

```foundation
fn Disconnect(self, event String, id i32) void
```

###### `HasFinished`

Tells whether a job of this client already ended.

```foundation
fn HasFinished(self, job u32) bool
```

###### `OnFinished`

Runs a handler when a job of this client ends, telling whether it
was spoken to the end.

```foundation
fn OnFinished(self, $handler fn(u32, bool) void) i32
```

###### `OnSentence`

Runs a handler with the job, offset and length of each sentence.

```foundation
fn OnSentence(self, $handler fn(u32, i32, i32) void) i32
```

###### `OnStarted`

Runs a handler when a job of this client starts; returns an id for
Disconnect.

```foundation
fn OnStarted(self, $handler fn(u32) void) i32
```

###### `OnWord`

Runs a handler with the job, offset and length of each word spoken.

```foundation
fn OnWord(self, $handler fn(u32, i32, i32) void) i32
```

###### `Pause`

Pauses the current job.

```foundation
fn Pause(self) void
```

###### `Paused`

Tells whether the service holds a paused job.

```foundation
fn Paused(self) bool
```

###### `Preview`

Speaks a sample with a voice.

```foundation
fn Preview(self, voice String) void
```

###### `Resume`

Resumes a paused job.

```foundation
fn Resume(self) void
```

###### `Say`

Speaks text and runs the handler once it ends, telling whether it
was spoken to the end.

```foundation
fn Say(self, text String, voice String, rate f64, pitch f64, $done fn(bool) void) void
```

###### `Speak`

Speaks text with a voice, rate and pitch, empty and zero for the
defaults; the handler gets the job, or zero and the reason.

```foundation
fn Speak(self, text String, voice String, rate f64, pitch f64, $done fn(u32, String) void) void
```

###### `Speaking`

Tells whether the service is speaking.

```foundation
fn Speaking(self) bool
```

###### `Stop`

Stops speaking.

```foundation
fn Stop(self) void
```

###### `Voices`

Lists the voices; the handler gets them, or none and the reason.

```foundation
fn Voices(self, $done fn(Vec<SpeechVoiceInfo>, String) void) void
```

#### `SpeechVoiceInfo`

Holds a voice the speech service offers.

```foundation
struct SpeechVoiceInfo
```

Fields:

- `Id String`

  Holds the id to pass to Speak.
- `Name String`

  Holds the name to show.
- `Language String`

  Holds the language tag.
- `Engine String`

  Holds the engine that speaks it.

#### `SpellChecker`

Checks words against the dictionaries of the languages the desktop
spells in, or of one language. Spelling loads libenchant at run time;
without it every word passes.

```foundation
struct SpellChecker
```

##### Methods

###### `AddToDictionary`

Adds a word to the personal word list of the first dictionary.

```foundation
fn AddToDictionary(self, word String) void
```

###### `Available`

Tells whether any dictionary is loaded.

```foundation
fn Available(self) bool
```

###### `Check`

Tells whether a word is spelled right in any loaded dictionary;
without dictionaries every word passes.

```foundation
fn Check(self, word String) bool
```

###### `Disconnect`

Removes a handler added with OnChanged.

```foundation
fn Disconnect(self, id i32) void
```

###### `Enabled`

Tells whether spell checking is switched on in the desktop settings.

```foundation
fn Enabled(self) bool
```

###### `OnChanged`

Calls a handler when the dictionaries or the switch change; returns
an id for Disconnect.

```foundation
fn OnChanged(self, $handler fn() void) i32
```

###### `Pointer`

Returns the native instance holding the checker state.

```foundation
fn Pointer(self) *void
```

###### `Suggest`

Returns up to limit distinct suggestions for a word.

```foundation
fn Suggest(self, word String, limit i32) List
```

#### `SpinRow`

Holds a row with a number field.

```foundation
struct SpinRow
```

Fields:

- `Row ListBoxRow`

  Holds the list row.
- `Spin SpinButton`

  Holds the number field.

#### `SplitView`

Shows a list and a detail side by side, or one at a time when narrow.

```foundation
struct SplitView
```

Fields:

- `Widget Widget`

  Holds the view.

##### Methods

###### `AttachBackBubble`

Adds a back bubble to the window, shown when collapsed on the detail.

```foundation
fn AttachBackBubble(self, window AppWindow) void
```

###### `Collapsed`

Tells whether only one of list and detail fits.

```foundation
fn Collapsed(self) bool
```

###### `DetailMinWidth`

Returns the narrowest the detail may be before the view collapses.

```foundation
fn DetailMinWidth(self) i32
```

###### `GoBack`

Returns to the list when collapsed on the detail.

```foundation
fn GoBack(self) void
```

###### `ListFraction`

Returns the share of the width the list takes, or 0 for a fixed width.

```foundation
fn ListFraction(self) f64
```

###### `ListWidth`

Returns the width of the list beside the detail.

```foundation
fn ListWidth(self) i32
```

###### `OnBackRequested`

Runs a handler when the view returns to the list.

```foundation
fn OnBackRequested(self, $handler fn() void) void
```

###### `OnCollapsedChanged`

Runs a handler when the view collapses or expands.

```foundation
fn OnCollapsedChanged(self, $handler fn() void) void
```

###### `SetDetailMinWidth`

Sets the narrowest the detail may be before the view collapses.

```foundation
fn SetDetailMinWidth(self, width i32) void
```

###### `SetListFraction`

Sets the share of the width the list takes; 0 keeps the fixed width.

```foundation
fn SetListFraction(self, fraction f64) void
```

###### `SetListWidth`

Sets the width of the list beside the detail.

```foundation
fn SetListWidth(self, width i32) void
```

###### `SetShowDetail`

Shows the detail instead of the list when collapsed.

```foundation
fn SetShowDetail(self, show bool) void
```

###### `ShowDetail`

Tells whether the detail shows when collapsed.

```foundation
fn ShowDetail(self) bool
```

#### `SpringState`

Holds the position and speed of a spring at one instant.

```foundation
struct SpringState
```

Fields:

- `Position f64`

  Holds the displacement from the rest point.
- `Speed f64`

  Holds the speed in units per second.

#### `StartupBoot`

Runs the start-up plan of an application for every request it gets:
the first request builds and starts a plan, later ones wait until the
app is interactive and then reach the app. A request that comes while
a service start-up is still settling waits for it too.

```foundation
struct StartupBoot<A>
```

##### Methods

###### `Cancel`

Cancels the running start-up, if any.

```foundation
fn Cancel<A StartupBootable<A>>(&self) void
```

###### `Handle`

Handles a message the boot owns. Returns false for other codes.

```foundation
fn Handle<A StartupBootable<A>>(&self, &state A, code u64) bool
```

###### `Owns`

Tells whether the boot owns a message code, so the loop hands it to
Handle.

```foundation
fn Owns<A StartupBootable<A>>(self, code u64) bool
```

###### `Report`

Returns the start-up report as JSON.

```foundation
fn Report<A StartupBootable<A>>(self) String
```

###### `Request`

Handles a request: an activation, files to open, or a service call.

```foundation
fn Request<A StartupBootable<A>>(&self, &state A, request StartupRequest) void
```

###### `WaitFor`

Posts code once a milestone is reached, or at once when the app has
already reached it, has settled or failed. An app that has not
started yet starts for a service request first.

```foundation
fn WaitFor<A StartupBootable<A>>(&self, &state A, milestone StartupMilestone, code u64) void
```

#### `StartupContext`

Holds what start-up tasks share: the app, the request, the window once
a task made it, named values, and the way to hold or drop features.

A context is a plain value: tasks and callbacks may capture it.

```foundation
struct StartupContext
```

##### Methods

###### `App`

Returns the application that starts.

```foundation
fn App(self) Application
```

###### `Cancelled`

Tells whether start-up was cancelled.

```foundation
fn Cancelled(self) bool
```

###### `Disable`

Drops a feature: tasks that provide it are skipped.

```foundation
fn Disable(self, feature String) void
```

###### `Get`

Returns a value an earlier task kept under a name.

```foundation
fn Get(self, key String) Option<Object>
```

###### `Hold`

Keeps the running main task open after it returns, until every hold
is released or one fails. Only valid inside a main task.

```foundation
fn Hold(self) StartupHold
```

###### `Put`

Keeps a value under a name for later tasks.

```foundation
fn Put(self, key String, value IsObject) void
```

###### `Request`

Returns the request that started the app.

```foundation
fn Request(self) StartupRequest
```

###### `SetWindow`

Records the window of the app, used to show start-up errors.

```foundation
fn SetWindow(self, window Option<Window>) void
```

###### `Window`

Returns the window a task made, if any.

```foundation
fn Window(self) Option<Window>
```

#### `StartupError`

Carries why a task did not finish.

```foundation
struct StartupError
```

Fields:

- `Message String`

  Describes the problem.
- `Cancelled bool`

  Tells whether start-up was cancelled rather than failed.

#### `StartupHold`

Keeps a main task open after it returns, until the work it started
calls Release or Fail.

```foundation
struct StartupHold
```

##### Methods

###### `Fail`

Ends the hold with an error; the task fails once every hold ended.

```foundation
fn Fail(self, error StartupError) void
```

###### `Release`

Ends the hold; the task finishes once every hold ended.

```foundation
fn Release(self) void
```

#### `StartupMilestoneAt`

Holds a milestone and when it was reached.

```foundation
struct StartupMilestoneAt
```

Fields:

- `Milestone StartupMilestone`

  Names the milestone.
- `AtUs i64`

  Holds when it was reached, from the start of the process.

#### `StartupPlan`

Holds the start-up plan of an app: its tasks in declaration order.

```foundation
struct StartupPlan<A>
```

Fields:

- `Kind StartupPlanKind`

  Says how the plan was made.
- `Version String`

  Changes when the plan changes, so recorded durations start over.

##### Methods

###### `Add`

Adds a task.

```foundation
fn Add<A>(&self, $step StartupStep<A>) void
```

###### `At`

Returns the task at a position in declaration order.

```foundation
fn At<A>(self, index i32) StartupTask
```

###### `DependentsOf`

Returns the positions of the tasks that wait for a task.

```foundation
fn DependentsOf<A>(self, index i32) Vec<i32>
```

###### `IndexOf`

Returns the position of the first task with an id, or -1.

```foundation
fn IndexOf<A>(self, id String) i32
```

###### `Len`

Counts the tasks.

```foundation
fn Len<A>(self) i32
```

###### `Task`

Returns the task with an id.

```foundation
fn Task<A>(self, id String) Option<StartupTask>
```

###### `Validate`

Checks the plan: unique ids, known dependencies, no cycles, every
early milestone gated, and no early milestone waiting on deferred
work. Service requests do not require milestones.

```foundation
fn Validate<A>(self, requireMilestones bool) Result<void, String>
```

#### `StartupPolicy`

Says which start-up policies are on.

```foundation
struct StartupPolicy
```

Fields:

- `Compute bool`

  Reuses results other apps computed through sinty-compute.
- `Scheduler bool`

  Runs deferred work at background priority.
- `Memory bool`

  Returns start-up memory to the system once start-up settles.

#### `StartupProfile`

Holds how long the tasks of an app took on earlier start-ups, per
request condition, so the runner can schedule the longest path first.
A profile resets when the plan or the app binary changes.

```foundation
struct StartupProfile
```

##### Methods

###### `Trusted`

Tells whether enough start-ups were recorded to trust the times.

```foundation
fn Trusted(self) bool
```

#### `StartupRequest`

Holds one request to start or wake the app.

```foundation
struct StartupRequest
```

Fields:

- `Kind StartupRequestKind`

  Says what started the app.
- `Hint String`

  Carries a hint from the caller, such as a page to show.

##### Methods

###### `Clone`

Returns a copy of the request.

```foundation
fn Clone(self) StartupRequest
```

###### `Files`

Returns the URIs of the files to open.

```foundation
fn Files(self) List
```

#### `StartupResult`

Holds what a worker task returned, which may be nothing, while the main
thread applies it.

```foundation
struct StartupResult
```

##### Methods

###### `Object`

Returns the object the worker returned, if any.

```foundation
fn Object(self) Option<Object>
```

#### `StartupRunner`

Runs a start-up plan: main tasks on the main thread in order of the
milestones they gate and the longest path after them, worker tasks on
up to MaxWorkers threads. The application loop starts it with Start and
hands it every message whose code it owns through Handle.

```foundation
struct StartupRunner<A>
```

Fields:

- `Plan StartupPlan<A>`

  Holds the plan being run.
- `Context StartupContext`

  Holds what the tasks share.
- `Running bool`

  Tells whether tasks still run.
- `Failed bool`

  Tells whether an essential task failed.
- `MaxWorkers i32`

  Holds how many worker tasks may run at once.
- `StartedUs i64`

  Holds when the plan started, from the start of the process, or -1.
- `Policies StartupPolicy`

  Holds the start-up policies in force.

##### Methods

###### `Cancel`

Cancels start-up: tasks not started are cancelled, running workers
see their token cancelled.

```foundation
fn Cancel<A>(&self) void
```

###### `Code`

Returns the code of the messages the runner owns: this one and the
next.

```foundation
fn Code<A>(self) u64
```

###### `DisabledFeatures`

Returns the features dropped so far.

```foundation
fn DisabledFeatures<A>(self) List
```

###### `Handle`

Handles a message the runner owns. Returns false for other codes.

```foundation
fn Handle<A>(&self, &state A, code u64) bool
```

###### `HasReached`

Tells whether a milestone was reached.

```foundation
fn HasReached<A>(self, milestone StartupMilestone) bool
```

###### `LongestSliceUs`

Returns the longest time a main slice took, in microseconds.

```foundation
fn LongestSliceUs<A>(self) i64
```

###### `Owns`

Tells whether a message belongs to the runner.

```foundation
fn Owns<A>(self, code u64) bool
```

###### `Predict`

Tells the runner how long a task took on earlier start-ups, so the
longest path is scheduled first.

```foundation
fn Predict<A>(&self, id String, durationUs i64) void
```

###### `ReachedAt`

Returns when a milestone was reached, or -1.

```foundation
fn ReachedAt<A>(self, milestone StartupMilestone) i64
```

###### `Start`

Checks the plan and starts it. Service requests do not need
milestones.

```foundation
fn Start<A>(&self, &state A) Result<void, String>
```

###### `TakeEvents`

Takes the events since the last call.

```foundation
fn TakeEvents<A>(&self) Vec<StartupEvent>
```

#### `StartupStep`

Holds a task together with the work it does, ready for Plan.Add.

```foundation
struct StartupStep<A>
```

##### Methods

###### `Budget`

Sets how long a main slice may take, in milliseconds.

```foundation
fn Budget<A>(&self, milliseconds u32) void
```

###### `Cache`

Sets the key a cached result is stored under.

```foundation
fn Cache<A>(&self, key String) void
```

###### `DependsOn`

Makes the task wait for another one.

```foundation
fn DependsOn<A>(&self, other String) void
```

###### `HeavyIo`

Marks the task as one that mostly waits on storage.

```foundation
fn HeavyIo<A>(&self) void
```

###### `Memory`

Sets the memory the task expects to use, in bytes.

```foundation
fn Memory<A>(&self, size u64) void
```

###### `Reaches`

Makes a milestone wait for the task.

```foundation
fn Reaches<A>(&self, milestone StartupMilestone) void
```

###### `Recoverable`

Lets start-up go on without the task, dropping a feature when it
fails. An empty feature drops nothing.

```foundation
fn Recoverable<A>(&self, feature String) void
```

###### `Uncancellable`

Keeps the task running when start-up is cancelled.

```foundation
fn Uncancellable<A>(&self) void
```

#### `StartupTask`

Describes one start-up task: what it waits for, which milestones it
gates, and how it may fail. Build it with MainTask, StepsTask,
WorkerTask or CachedTask and add it to a plan.

```foundation
struct StartupTask
```

Implements: `Cloner<StartupTask>`.

Fields:

- `Id String`

  Names the task inside its plan.
- `Category StartupCategory`

  Says what part of start-up the task belongs to.
- `Placement StartupPlacement`

  Says where the task runs.
- `Failure StartupFailure`

  Says what a failure does to start-up.
- `Cancellable bool`

  Tells whether cancelling start-up cancels the task.
- `BudgetMs u32`

  Holds the time a main slice may take, in milliseconds; 0 is none.
- `CacheKey String`

  Holds the key a cached task stores its result under.
- `IoHeavy bool`

  Tells whether the task mostly waits on storage.
- `MemoryHint u64`

  Holds the memory the task expects to use, in bytes.
- `Feature String`

  Names the feature that goes away when the task fails or is skipped.
- `State StartupTaskState`

  Says where the task stands.
- `StartedUs i64`

  Holds when the task started, from the start of the process, or -1.
- `FinishedUs i64`

  Holds when the task finished, from the start of the process, or -1.
- `OverrunUs i64`

  Holds how far the task went past its budget.
- `Error String`

  Holds the message of the error the task failed with.
- `HasError bool`

  Tells whether the task failed.
- `Cached bool`

  Tells whether a cached task reused a result another app computed.
- `Lingering bool`

  Tells whether the task kept running after start-up was cancelled.

##### Methods

###### `Clone`

Returns a copy of the task.

```foundation
fn Clone(self) StartupTask
```

###### `Dependencies`

Returns the ids of the tasks this one waits for.

```foundation
fn Dependencies(self) List
```

###### `DurationUs`

Returns how long the task ran, in microseconds.

```foundation
fn DurationUs(self) i64
```

###### `Finished`

Tells whether the task will not run any more.

```foundation
fn Finished(self) bool
```

###### `HasMilestones`

Tells whether the task gates any milestone.

```foundation
fn HasMilestones(self) bool
```

###### `ReachesMilestone`

Tells whether the task gates a milestone.

```foundation
fn ReachesMilestone(self, milestone StartupMilestone) bool
```

#### `StatusPage`

Holds a status page: an icon, a title, a description and a child area.

```foundation
struct StatusPage
```

Fields:

- `Root Box`

  Holds the page.

##### Methods

###### `Add`

Adds a widget below the description.

```foundation
fn Add(self, widget IsWidget) void
```

###### `Compact`

Returns whether the page uses the compact variant.

```foundation
fn Compact(self) bool
```

###### `Description`

Returns the description.

```foundation
fn Description(self) String
```

###### `SetChild`

Places the widget shown below the description, replacing any other.

```foundation
fn SetChild(self, child Option<Widget>) void
```

###### `SetCompact`

Makes the page fit a small panel: a smaller icon, a heading-sized
title and tighter spacing.

```foundation
fn SetCompact(self, compact bool) void
```

###### `SetDescription`

Sets the description; an empty description hides it.

```foundation
fn SetDescription(self, description String) void
```

###### `SetIconName`

Shows an icon at the top, in its full-color version when the theme
has one; an empty name hides it.

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetTitle`

Sets the title; an empty title hides it.

```foundation
fn SetTitle(self, title String) void
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

#### `StepIsland`

Holds the floating bar of a multi-step flow: Back, a row of step dots
with the current step's title, and Next.

```foundation
struct StepIsland
```

Fields:

- `Root Box`

  Holds the bar.

##### Methods

###### `BackVisible`

Tells whether Back is shown.

```foundation
fn BackVisible(self) bool
```

###### `NextEnabled`

Tells whether Next can be pressed.

```foundation
fn NextEnabled(self) bool
```

###### `NextLabel`

Returns the label of Next.

```foundation
fn NextLabel(self) String
```

###### `OnBackClicked`

Calls a handler when Back is pressed.

```foundation
fn OnBackClicked(self, $handler fn() void) void
```

###### `OnNextClicked`

Calls a handler when Next is pressed.

```foundation
fn OnNextClicked(self, $handler fn() void) void
```

###### `SetBackVisible`

Shows or hides Back.

```foundation
fn SetBackVisible(self, shown bool) void
```

###### `SetNextEnabled`

Enables or disables Next.

```foundation
fn SetNextEnabled(self, enabled bool) void
```

###### `SetNextLabel`

Changes the label of Next, such as Finish on the last step.

```foundation
fn SetNextLabel(self, label String) void
```

###### `SetStep`

Moves to a step, sliding the dots and changing the title.

```foundation
fn SetStep(self, step i32) void
```

###### `Step`

Returns the current step.

```foundation
fn Step(self) i32
```

#### `StyleChooser`

Holds a menu button that picks a paragraph style.

```foundation
struct StyleChooser
```

Fields:

- `Box Box`

  Holds the chooser.

##### Methods

###### `OnStyleSelected`

Calls a handler with the identifier and name of a style picked.

```foundation
fn OnStyleSelected(self, $handler fn(String, String) void) void
```

###### `SetCurrentStyle`

Shows the name of the style with an identifier.

```foundation
fn SetCurrentStyle(self, id String) void
```

#### `SwipeAction`

Holds an action a row shows when swiped, and in its context menu.

```foundation
struct SwipeAction
```

##### Methods

###### `Activate`

Runs the action.

```foundation
fn Activate(self) void
```

###### `IconName`

Returns the icon name.

```foundation
fn IconName(self) String
```

###### `Label`

Returns the label.

```foundation
fn Label(self) String
```

###### `OnActivated`

Runs a handler when the action is chosen.

```foundation
fn OnActivated(self, $handler fn() void) void
```

###### `Style`

Returns the style.

```foundation
fn Style(self) SwipeStyle
```

#### `SwipeNavigation`

Wraps content so a two finger horizontal swipe goes back or forward,
with an arrow that grows from the edge as the swipe goes on.

```foundation
struct SwipeNavigation
```

Fields:

- `Root Box`

  Holds the wrapper.

##### Methods

###### `OnBack`

Runs a handler when a swipe goes back.

```foundation
fn OnBack(self, $handler fn() void) void
```

###### `OnForward`

Runs a handler when a swipe goes forward.

```foundation
fn OnForward(self, $handler fn() void) void
```

###### `SetCanGoBack`

Lets the swipe go back.

```foundation
fn SetCanGoBack(self, can bool) void
```

###### `SetCanGoForward`

Lets the swipe go forward.

```foundation
fn SetCanGoForward(self, can bool) void
```

#### `SwitchMotion`

Holds the motion of a switch: the knob follows the finger, springs to
its side and swells into a glass lens while held.

```foundation
struct SwitchMotion
```

Fields:

- `Target Switch`

  Holds the switch.

##### Methods

###### `Lens`

Returns how much the lens is shown, from 0 to 1.

```foundation
fn Lens(self) f64
```

###### `Position`

Returns where the knob is, 0 off and 1 on.

```foundation
fn Position(self) f64
```

###### `Press`

Swells or settles the knob as a press starts or ends.

```foundation
fn Press(self, pressed bool) void
```

#### `SwitchRow`

Holds a row with a switch; clicking anywhere on the row toggles it.

```foundation
struct SwitchRow
```

Fields:

- `Action ActionRow`

  Holds the row.
- `Switch Switch`

  Holds the switch, for binding it to a setting.

##### Methods

###### `Active`

Tells whether the switch is on.

```foundation
fn Active(self) bool
```

###### `SetActive`

Turns the switch on or off.

```foundation
fn SetActive(self, active bool) void
```

#### `Switcher`

Holds a row of options with a springing pill under the current one;
it can follow the pages of a stack.

```foundation
struct Switcher
```

Fields:

- `Root Widget`

  Holds the widget to place.

##### Methods

###### `Active`

Returns the current option, or an empty text.

```foundation
fn Active(self) String
```

###### `AddOption`

Adds an option.

```foundation
fn AddOption(self, name String, label String) void
```

###### `IsOptionVisible`

Tells whether an option exists and shows.

```foundation
fn IsOptionVisible(self, name String) bool
```

###### `OnSelected`

Runs a handler with the name of an option the user picks when no
stack drives the switcher.

```foundation
fn OnSelected(self, $handler fn(String) void) void
```

###### `RemoveOption`

Removes an option.

```foundation
fn RemoveOption(self, name String) void
```

###### `SetActive`

Makes an option current.

```foundation
fn SetActive(self, name String) void
```

###### `SetOptionLabel`

Changes the label of an option.

```foundation
fn SetOptionLabel(self, name String, label String) void
```

###### `SetOptionVisible`

Shows or hides an option; hiding the current one moves to the
next visible option.

```foundation
fn SetOptionVisible(self, name String, visible bool) void
```

###### `SetStack`

Follows the pages of a stack: one option per page, named and
titled after it.

```foundation
fn SetStack(self, stack Stack) void
```

#### `TabBar`

Holds a row of tabs that mirrors the pages of a notebook.

```foundation
struct TabBar
```

Fields:

- `Box Box`

  Holds the bar.

#### `TabButton`

Holds a tab inside a tab bar: an ellipsized label and a close button.

```foundation
struct TabButton
```

Fields:

- `Box Box`

  Holds the tab.

##### Methods

###### `OnClicked`

Runs a handler when the tab is picked.

```foundation
fn OnClicked(self, $handler fn() void) void
```

###### `OnCloseClicked`

Runs a handler when the close button is pressed.

```foundation
fn OnCloseClicked(self, $handler fn() void) void
```

###### `Page`

Returns the page the tab stands for.

```foundation
fn Page(self) Widget
```

###### `SetActive`

Marks the tab as the active one.

```foundation
fn SetActive(self, active bool) void
```

###### `SetLabel`

Changes the label.

```foundation
fn SetLabel(self, text String) void
```

###### `SetSingleMode`

Hides the close button and drops the active look for a lone tab.

```foundation
fn SetSingleMode(self, single bool) void
```

#### `TabContainer`

Holds pages under a tab bar that appears once two or more pages exist.

```foundation
struct TabContainer
```

Fields:

- `Box Box`

  Holds the container.
- `TabScroll ScrolledWindow`

  Holds the scroller around the tab bar.
- `TabBar TabBar`

  Holds the tab bar.
- `Notebook Notebook`

  Holds the notebook with its own tabs hidden.

##### Methods

###### `AddTab`

Adds a page with a title.

```foundation
fn AddTab(self, content IsWidget, title String) void
```

###### `CurrentPage`

Returns the page shown.

```foundation
fn CurrentPage(self) Option<Widget>
```

###### `OnPageAdded`

Runs a handler when a page is added.

```foundation
fn OnPageAdded(self, $handler fn(Widget, u32) void) void
```

###### `OnPageRemoved`

Runs a handler when a page is removed.

```foundation
fn OnPageRemoved(self, $handler fn(Widget, u32) void) void
```

###### `OnSwitchPage`

Runs a handler after the shown page changes.

```foundation
fn OnSwitchPage(self, $handler fn(Widget, u32) void) void
```

###### `PageCount`

Returns the number of pages.

```foundation
fn PageCount(self) i32
```

###### `RemoveTab`

Removes the page holding a widget.

```foundation
fn RemoveTab(self, content IsWidget) void
```

###### `SetTabTitle`

Changes the title of the page holding a widget.

```foundation
fn SetTabTitle(self, content IsWidget, title String) void
```

#### `TerminalTheme`

Describes the colours of a terminal: background, text and the sixteen
palette entries, each as a #rrggbb string.

```foundation
struct TerminalTheme
```

Fields:

- `Id String`

  Identifies the theme in settings, such as "nord".
- `Name String`

  Names the theme for people.
- `Background String`

  Holds the background colour.
- `Foreground String`

  Holds the text colour.
- `Palette List`

  Holds the sixteen palette colours in order.

##### Methods

###### `PaletteValue`

Returns a palette entry as a 0xRRGGBB number.

```foundation
fn PaletteValue(self, index i32) u32
```

#### `ThemeModeWatch`

Holds a theme mode handler; dropping it removes the handler.

```foundation
struct ThemeModeWatch
```

#### `ThemePreview`

Holds a small drawing of the desktop in a light or dark shell with a
light or dark app window, tinted with an accent colour.

```foundation
struct ThemePreview
```

Fields:

- `Widget Widget`

  Holds the drawing area.

##### Methods

###### `AppDark`

Tells whether the app window is drawn dark.

```foundation
fn AppDark(self) bool
```

###### `SetAccentHex`

Changes the accent colour, such as "#3584e4"; an invalid colour is
ignored.

```foundation
fn SetAccentHex(self, hex String) void
```

###### `SetAppDark`

Draws the app window dark or light.

```foundation
fn SetAppDark(self, dark bool) void
```

###### `SetShellDark`

Draws the shell dark or light.

```foundation
fn SetShellDark(self, dark bool) void
```

###### `ShellDark`

Tells whether the shell is drawn dark.

```foundation
fn ShellDark(self) bool
```

#### `ThemeWatch`

Keeps the Singularity look in step with the system until it is dropped.

```foundation
struct ThemeWatch
```

##### Methods

###### `Accent`

Returns the accent colour in use as #rrggbb.

```foundation
fn Accent(self) String
```

###### `AppDark`

Tells whether applications look dark, after any forced scheme.

```foundation
fn AppDark(self) bool
```

###### `FollowScheme`

Lets applications follow the system scheme again.

```foundation
fn FollowScheme(self) void
```

###### `FollowShellTone`

Makes the look follow the shell tone: dark unless the theme mode is
fully light, kept in step with mode changes and adaptive windows.

```foundation
fn FollowShellTone(self) void
```

###### `ForceAccent`

Uses a #rrggbb accent colour whatever the system says.

```foundation
fn ForceAccent(self, hex String) void
```

###### `ForceScheme`

Makes applications dark or light whatever the system says.

```foundation
fn ForceScheme(self, dark bool) void
```

###### `NotifyChanges`

Posts code whenever the look changes; zero stops it. The code must
fit in 32 bits.

```foundation
fn NotifyChanges(self, code u64) void
```

#### `TileCache`

Holds square tiles of a large drawing rendered once and reused while
the view scrolls, so only newly exposed tiles are drawn again.

```foundation
struct TileCache
```

Fields:

- `State Object`

  Holds the object the tiles live on.

##### Methods

###### `Invalidate`

Drops every tile, after the whole drawing changed.

```foundation
fn Invalidate(self) void
```

###### `InvalidateArea`

Drops the tiles that touch a rectangle of content, after that part
changed.

```foundation
fn InvalidateArea(self, x f64, y f64, width f64, height f64) void
```

###### `MaxTiles`

Returns the most tiles kept.

```foundation
fn MaxTiles(self) i32
```

###### `RenderedLastFrame`

Returns how many tiles the last frame had to draw.

```foundation
fn RenderedLastFrame(self) i32
```

###### `ReusedLastFrame`

Returns how many tiles the last frame reused.

```foundation
fn ReusedLastFrame(self) i32
```

###### `SetMaxTiles`

Changes the most tiles kept; the least recently used go first.

```foundation
fn SetMaxTiles(self, count i32) void
```

###### `Snapshot`

Draws the part of the content under a viewport, at contentX and
contentY, reusing tiles and calling draw for the missing ones with a
context already placed in content units and the tile's rectangle.

```foundation
fn Snapshot(self, snapshot Snapshot, widget IsWidget, viewport Bounds, contentX f64, contentY f64, draw fn(Context, f64, f64, f64, f64) void) void
```

###### `TileSize`

Returns the side of a tile in content units.

```foundation
fn TileSize(self) i32
```

#### `TileTree`

Splits an area among tiles, as a binary tree of side by side and
stacked splits. A tree is a value: changing it returns nothing and
edits it in place.

```foundation
struct TileTree
```

##### Methods

###### `Add`

Adds a tile after the last one, alternating side by side and
stacked splits.

```foundation
fn Add(&self, id String) void
```

###### `Contains`

Tells whether a tile is in the tree.

```foundation
fn Contains(self, id String) bool
```

###### `Count`

Counts the tiles of the subtree that starts at a node.

```foundation
fn Count(self, node i32) i32
```

###### `Find`

Finds the node of a tile, or -1.

```foundation
fn Find(self, id String) i32
```

###### `First`

Returns the first child of a split node.

```foundation
fn First(self, node i32) i32
```

###### `Horizontal`

Tells whether a split node is side by side.

```foundation
fn Horizontal(self, node i32) bool
```

###### `IsEmpty`

Tells whether the tree has no tile.

```foundation
fn IsEmpty(self) bool
```

###### `IsTile`

Tells whether a node is a tile.

```foundation
fn IsTile(self, node i32) bool
```

###### `Len`

Counts the tiles.

```foundation
fn Len(self) i32
```

###### `Move`

Moves a tile beside another one.

```foundation
fn Move(&self, id String, target String, zone TileZone) bool
```

###### `Nodes`

Returns the node list, for saving the tree.

```foundation
fn Nodes(self) List
```

###### `Ratio`

Returns the share of the first child of a split node.

```foundation
fn Ratio(self, node i32) f64
```

###### `Remove`

Takes a tile out; its sibling takes the place of their split.

```foundation
fn Remove(&self, id String) bool
```

###### `Second`

Returns the second child of a split node.

```foundation
fn Second(self, node i32) i32
```

###### `SetRatio`

Changes the share of the first child of a split node.

```foundation
fn SetRatio(&self, node i32, ratio f64) void
```

###### `Span`

Counts the nodes of the subtree that starts at a node.

```foundation
fn Span(self, node i32) i32
```

###### `Split`

Puts a tile beside another one; without that one, the whole tree
is split. Returns false for the centre or a tile already present.

```foundation
fn Split(&self, target String, id String, zone TileZone) bool
```

###### `Swap`

Swaps the places of two tiles.

```foundation
fn Swap(&self, first String, second String) bool
```

###### `Tile`

Returns the id of a tile node.

```foundation
fn Tile(self, node i32) String
```

###### `Tiles`

Lists the tile ids in order.

```foundation
fn Tiles(self) List
```

#### `TimePicker`

A compact HH:MM time picker: two zero-padded fields with stacked
steppers, separated by a colon. Hours wrap 0-23 and minutes 0-59.

```foundation
struct TimePicker
```

Fields:

- `Root Box`

  Holds the picker.

##### Methods

###### `Hour`

Returns the hour.

```foundation
fn Hour(self) i32
```

###### `Minute`

Returns the minute.

```foundation
fn Minute(self) i32
```

###### `OnChanged`

Adds a handler run when the user changes the hour or minute.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `SetHour`

Sets the hour.

```foundation
fn SetHour(self, hour i32) void
```

###### `SetMinute`

Sets the minute.

```foundation
fn SetMinute(self, minute i32) void
```

###### `SetTime`

Sets the time from "HH:MM"; other text is ignored.

```foundation
fn SetTime(self, value String) void
```

###### `Time`

Returns the time as a zero-padded "HH:MM".

```foundation
fn Time(self) String
```

#### `Toast`

Says one thing that just happened, with an optional action.

```foundation
struct Toast
```

Implements: `Cloner<Toast>`.

Fields:

- `Title String`

  The message.
- `Action String`

  The label of the action button, or empty for none.
- `ActionCode u64`

  The code posted when the action is pressed.
- `Seconds u32`

  How many seconds the toast stays up.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Toast
```

#### `ToastBar`

Shows toasts one at a time at the bottom of a window.

Put Root over the content with an overlay. The application passes the
bar every message whose code is between the base code and the base code
plus ToastCodeCount.

```foundation
struct ToastBar
```

Fields:

- `Root Box`

  The bar to place over the content.

##### Methods

###### `Dismiss`

Hides the toast on screen and shows the next one.

```foundation
fn Dismiss(&self) void
```

###### `Handle`

Handles a message for the bar; reports whether it belonged here.

```foundation
fn Handle(&self, code u64) bool
```

###### `Show`

Shows a toast, after the ones already waiting.

```foundation
fn Show(&self, $toast Toast) void
```

#### `ToastHost`

Shows toasts over a widget, one at a time, with a fade and slide.
Toasts added while one shows wait in a queue. Screen readers announce
each toast when it appears.

```foundation
struct ToastHost
```

Fields:

- `Slot Widget`

  Holds the slot to lay over the content, such as in an overlay.

##### Methods

###### `Add`

Shows a toast, or queues it while another one shows.

```foundation
fn Add(self, toast Toast) void
```

###### `Dismiss`

Removes the toast on screen and shows the next one.

```foundation
fn Dismiss(self) void
```

#### `ToastOverlay`

Holds a widget with a toast host over it, for toasts over one area
such as a pane of a split view.

```foundation
struct ToastOverlay
```

Fields:

- `Root Overlay`

  Holds the overlay.

##### Methods

###### `AddToast`

Shows a toast, or queues it while another one shows.

```foundation
fn AddToast(self, toast Toast) void
```

###### `SetChild`

Places the widget the toasts show over.

```foundation
fn SetChild(self, child Option<Widget>) void
```

#### `ToggleAction`

Holds an action with an on or off state, such as fullscreen.

```foundation
struct ToggleAction
```

Fields:

- `Native SimpleAction`

  Holds the native action.

##### Methods

###### `SetState`

Changes the state shown by menus.

```foundation
fn SetState(self, active bool) void
```

#### `ToolBar`

Holds the toolbar of a window: a leading area, a centred title and a
trailing area with the window controls.

```foundation
struct ToolBar
```

Fields:

- `Box Box`

  Holds the bar.
- `TitleLabel Label`

  Holds the title.
- `StartBox Box`

  Holds the leading area.
- `EndBox Box`

  Holds the trailing area.
- `MinimizeButton Button`

  Holds the minimize button, hidden by default.
- `MaximizeButton Button`

  Holds the maximize button, hidden by default.
- `CloseButton Button`

  Holds the close button.

##### Methods

###### `EnableWindowControls`

Shows the minimize and maximize controls that the button layout
preference asks for, and follows its changes.

```foundation
fn EnableWindowControls(self) void
```

###### `Height`

Returns the height of the bar.

```foundation
fn Height(self) i32
```

###### `IsStatic`

Tells whether the bar sits in the layout or floats over content.

```foundation
fn IsStatic(self) bool
```

###### `OnIsStaticChanged`

Runs a handler when the bar moves in or out of the layout.

```foundation
fn OnIsStaticChanged(self, $handler fn() void) void
```

###### `PackEnd`

Adds a widget to the trailing area, before the window controls.

```foundation
fn PackEnd(self, widget IsWidget) void
```

###### `PackStart`

Adds a widget to the leading area.

```foundation
fn PackStart(self, widget IsWidget) void
```

###### `SetIsStatic`

Puts the bar in the layout, or floats it over the content.

```foundation
fn SetIsStatic(self, value bool) void
```

###### `SetSsdMode`

Turns the bar into the strip under server-side decorations.

```foundation
fn SetSsdMode(self, enabled bool) void
```

###### `SetTitle`

Shows a title in the centre.

```foundation
fn SetTitle(self, title String) void
```

###### `SetTitleWidget`

Puts a widget in place of the title, or the title back when none.

```foundation
fn SetTitleWidget(self, widget Option<Widget>) void
```

#### `ToolPalette`

Holds a floating palette of tools in a grid of one or more columns,
with an optional footer under a separator.

```foundation
struct ToolPalette
```

Fields:

- `Box Box`

  Holds the palette.

##### Methods

###### `AddSeparator`

Adds a line between groups of tools.

```foundation
fn AddSeparator(self) void
```

###### `AddTool`

Adds a tool button the caller manages.

```foundation
fn AddTool(self, iconName String, tooltip String) ToggleButton
```

###### `AddToolId`

Adds a tool that stays selected until another one is picked.

```foundation
fn AddToolId(self, id String, iconName String, label String) ToggleButton
```

###### `AppendFooter`

Adds a widget under the tools.

```foundation
fn AppendFooter(self, widget IsWidget) void
```

###### `Inset`

Keeps the palette clear of an edge of the given size.

```foundation
fn Inset(self, edge i32) void
```

###### `OnToolSelected`

Runs a handler when a tool added by id is picked.

```foundation
fn OnToolSelected(self, $handler fn(String) void) void
```

###### `RowsFor`

Returns how many rows the tools need in a number of columns.

```foundation
fn RowsFor(self, columns i32) i32
```

###### `SetActive`

Selects a tool without telling the handlers.

```foundation
fn SetActive(self, id String) void
```

###### `SetColumns`

Lays the tools out in a number of columns.

```foundation
fn SetColumns(self, columns i32) void
```

###### `SetTooltip`

Changes the tooltip and the spoken label of a tool.

```foundation
fn SetTooltip(self, id String, tooltip String, label String) void
```

#### `TvTextKeys`

Lets a remote control type into text fields of a TV window through
the on-screen keyboard service.

```foundation
struct TvTextKeys
```

##### Methods

###### `Key`

Handles a key press in a window: while the keyboard is open the
arrows, OK and Back drive it; otherwise OK on an untyped text field
opens it. Tells whether the key was used.

```foundation
fn Key(self, window IsWindow, keyval u32) bool
```

###### `Release`

Closes the link to the keyboard and forgets the field.

```foundation
fn Release(self) void
```

#### `Variant`

Holds one GVariant value.

```foundation
struct Variant
```

##### Methods

###### `At`

Returns a child of a container.

```foundation
fn At(self, index i32) Variant
```

###### `Bool`

Returns a boolean value.

```foundation
fn Bool(self) bool
```

###### `Byte`

Returns a byte value.

```foundation
fn Byte(self) u8
```

###### `ByteText`

Returns the text of an "ay" byte string up to its first zero byte,
or "" for any other type.

```foundation
fn ByteText(self) String
```

###### `Copy`

Returns another reference to the same value.

```foundation
fn Copy(self) Variant
```

###### `Double`

Returns a floating point value.

```foundation
fn Double(self) f64
```

###### `Equal`

Tells whether two values have the same type and content.

```foundation
fn Equal(self, other Variant) bool
```

###### `Handle`

Returns a file descriptor index value.

```foundation
fn Handle(self) i32
```

###### `Int16`

Returns a signed 16-bit value.

```foundation
fn Int16(self) i16
```

###### `Int32`

Returns a 32-bit integer value.

```foundation
fn Int32(self) i32
```

###### `Int64`

Returns a 64-bit integer value.

```foundation
fn Int64(self) i64
```

###### `Is`

Tells whether the value has a type string.

```foundation
fn Is(self, kind String) bool
```

###### `Len`

Counts the children of a container.

```foundation
fn Len(self) i32
```

###### `Lookup`

Looks up an entry of an "a{sv}" dictionary and unboxes it.

```foundation
fn Lookup(self, key String) Option<Variant>
```

###### `LookupBool`

Returns the boolean of a dictionary entry, or a fallback.

```foundation
fn LookupBool(self, key String, fallback bool) bool
```

###### `LookupText`

Returns the text of a dictionary entry, or a fallback.

```foundation
fn LookupText(self, key String, fallback String) String
```

###### `Pointer`

Returns the native value for a call that does not take it.

SAFETY: the pointer is valid only while this value is alive.

```foundation
fn Pointer(self) *void
```

###### `Print`

Returns the value in the GVariant text format.

```foundation
fn Print(self) String
```

###### `PrintPlain`

Returns the value in the GVariant text format without type
annotations.

```foundation
fn PrintPlain(self) String
```

###### `Strings`

Returns the strings of an "as" value.

```foundation
fn Strings(self) List
```

###### `Text`

Returns the text of a string or object path value.

```foundation
fn Text(self) String
```

###### `TypeString`

Returns the type string, such as "(ss)".

```foundation
fn TypeString(self) String
```

###### `Uint16`

Returns an unsigned 16-bit value.

```foundation
fn Uint16(self) u16
```

###### `Uint32`

Returns an unsigned 32-bit value.

```foundation
fn Uint32(self) u32
```

###### `Uint64`

Returns an unsigned 64-bit value.

```foundation
fn Uint64(self) u64
```

###### `Unboxed`

Returns the value boxed in a variant value.

```foundation
fn Unboxed(self) Variant
```

#### `VariantBuilder`

Builds a container value item by item.

```foundation
struct VariantBuilder
```

##### Methods

###### `Add`

Adds an item.

```foundation
fn Add(&self, value Variant) void
```

###### `AddEntry`

Adds a dictionary entry with a boxed value to an "a{sv}" builder.

```foundation
fn AddEntry(&self, key String, value Variant) void
```

###### `End`

Finishes the container.

```foundation
fn End(&self) Variant
```

#### `VelocityTracker`

Estimates a velocity from recent samples of a value, such as a finger
position, with a least-squares fit over the last 100 ms.

```foundation
struct VelocityTracker
```

##### Methods

###### `Add`

Adds a sample taken at a time in microseconds.

```foundation
fn Add(&self, time i64, value f64) void
```

###### `Reset`

Forgets every sample.

```foundation
fn Reset(&self) void
```

###### `Velocity`

Returns the estimated velocity in units per second.

```foundation
fn Velocity(self) f64
```

#### `WallpaperBrowseReply`

Reply handle passed to a WallpaperProvider browse implementation.

```foundation
struct WallpaperBrowseReply
```

##### Methods

###### `Reject`

Fails the browse request with an error message.

```foundation
fn Reject(self, message String) void
```

###### `Resolve`

Completes the browse request with a result page.

```foundation
fn Resolve(self, $result WallpaperProviderResult) void
```

#### `WallpaperChoicesReply`

Reply handle passed to a WallpaperProvider choices implementation.

```foundation
struct WallpaperChoicesReply
```

##### Methods

###### `Reject`

Fails the choices request with an error message.

```foundation
fn Reject(self, message String) void
```

###### `Resolve`

Completes the choices request with a list of choices.

```foundation
fn Resolve(self, $choices Vec<WallpaperProviderChoice>) void
```

###### `SetDisplayName`

Updates the provider name before delivering the choices.

```foundation
fn SetDisplayName(self, name String) void
```

#### `WallpaperHelperProvider`

Runs external wallpaper helper processes with a hard timeout and
cooperative cancellation.

```foundation
struct WallpaperHelperProvider
```

Fields:

- `Helper String`

  Path or executable name of the helper binary.

##### Methods

###### `Command`

Runs the helper command asynchronously and delivers stdout or an error.

```foundation
fn Command(self, argv List, cancel Option<Cancellable>, limitSeconds u32, forceRefresh bool, input Option<String>, $done fn(Result<String, String>) void) void
```

#### `WallpaperImportReply`

Reply handle passed to a WallpaperProvider import_item implementation.

```foundation
struct WallpaperImportReply
```

##### Methods

###### `Reject`

Fails the import request with an error message.

```foundation
fn Reject(self, message String) void
```

###### `Resolve`

Completes the import request with the installed wallpaper path or id.

```foundation
fn Resolve(self, imported String) void
```

#### `WallpaperItem`

A single wallpaper offered by a WallpaperProvider, ready to display or
import.

```foundation
struct WallpaperItem
```

Implements: `Cloner<WallpaperItem>`.

Fields:

- `OwnerId String`

  Provider that owns the item.
- `ProviderId String`

  Network or source provider identifier.
- `Id String`

  Provider-scoped item identifier.
- `Name String`

  Display title of the wallpaper.
- `Author String`

  Author or copyright credit.
- `License String`

  License name or summary.
- `Preview String`

  Remote preview URL, when served over the network.
- `FullResUrl String`

  Full-resolution download URL, when available.
- `Attribution String`

  Pre-formatted attribution text.
- `PageUrl String`

  Detail page URL.
- `CreatorUrl String`

  Creator profile URL.
- `LicenseUrl String`

  License text URL.
- `Width i32`

  Pixel width, or zero when unknown.
- `Height i32`

  Pixel height, or zero when unknown.
- `Tags List`

  Normalized tags associated with the item.
- `ThumbnailPath String`

  Local filesystem thumbnail path for local/Bing providers.
- `LocalPath String`

  Local image path applied directly with LocalWallpaperApply.
- `Pinned bool`

  Whether the item is pinned in the provider archive.
- `Market String`

  Regional market code for Bing items.
- `ArchiveDate String`

  Archive date string for Bing items.
- `BingImageId String`

  Bing image identifier when present.

##### Methods

###### `Clone`

Returns a copy of this wallpaper item.

```foundation
fn Clone(self) WallpaperItem
```

###### `Key`

Canonical identity key: "<provider_id>:<id>".

```foundation
fn Key(self) String
```

#### `WallpaperOcsError`

Error returned when parsing untrusted wallpaper provider payloads.

```foundation
struct WallpaperOcsError
```

Fields:

- `Message String`

  Human-readable description of the parse or validation error.

#### `WallpaperProvider`

Contract for a wallpaper source shown in the wallpaper browser.

```foundation
struct WallpaperProvider
```

Implements: `Cloner<WallpaperProvider>`.

##### Methods

###### `Browse`

Browses wallpapers for a choice, query, and page asynchronously.

```foundation
fn Browse(self, choiceId String, query String, page i32, forceRefresh bool, cancel Option<Cancellable>, $done fn(Result<WallpaperProviderResult, String>) void) void
```

###### `Choices`

Lists browsable categories, markets, or collections asynchronously.

```foundation
fn Choices(self, categoryIndex String, cancel Option<Cancellable>, $done fn(Result<Vec<WallpaperProviderChoice>, String>) void) void
```

###### `Clone`

Returns another handle to the same provider.

```foundation
fn Clone(self) WallpaperProvider
```

###### `DisplayName`

Human-readable display name.

```foundation
fn DisplayName(self) String
```

###### `Id`

Stable provider identifier.

```foundation
fn Id(self) String
```

###### `ImportItem`

Imports a selected wallpaper item asynchronously.

```foundation
fn ImportItem(self, item WallpaperItem, cancel Option<Cancellable>, $done fn(Result<String, String>) void) void
```

###### `RequiresCredentials`

Whether the provider requires user credentials.

```foundation
fn RequiresCredentials(self) bool
```

###### `SameAs`

Reports whether two handles reference the same provider instance.

```foundation
fn SameAs(self, other WallpaperProvider) bool
```

###### `SupportsSearch`

Whether the provider supports free-text search queries.

```foundation
fn SupportsSearch(self) bool
```

#### `WallpaperProviderChoice`

A single browsable category, market, or collection offered by a provider.

```foundation
struct WallpaperProviderChoice
```

Implements: `Cloner<WallpaperProviderChoice>`.

Fields:

- `Id String`

  Stable identifier for the choice.
- `Name String`

  Human-readable name shown in the UI.

##### Methods

###### `Clone`

Returns a copy of this choice.

```foundation
fn Clone(self) WallpaperProviderChoice
```

#### `WallpaperProviderRegistry`

Global registry of wallpaper providers.

```foundation
struct WallpaperProviderRegistry
```

##### Methods

###### `Add`

Registers a provider if no provider with the same id is present.

```foundation
fn Add(self, provider WallpaperProvider) void
```

###### `ConnectChanged`

Subscribes to registry changes; returns a handler id for Disconnect.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `Count`

Returns the number of registered providers.

```foundation
fn Count(self) i32
```

###### `DisconnectChanged`

Unsubscribes a handler previously registered with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `List`

Returns all currently registered providers.

```foundation
fn List(self) Vec<WallpaperProvider>
```

###### `Lookup`

Finds a registered provider by id.

```foundation
fn Lookup(self, id String) Option<WallpaperProvider>
```

###### `OnChanged`

Subscribes to registry changes for the lifetime of the registry.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `Remove`

Unregisters a provider matching the same handle or id.

```foundation
fn Remove(self, provider WallpaperProvider) void
```

#### `WallpaperProviderResult`

Result of one WallpaperProvider.Browse call.

```foundation
struct WallpaperProviderResult
```

Fields:

- `Items Vec<WallpaperItem>`

  Wallpapers returned for the requested page.
- `PageCount i32`

  Total number of pages available.
- `Stale bool`

  True when served from stale cached data.
- `Warning String`

  Optional non-fatal warning message.

#### `WatchFaceOption`

A setting offered by one watch face.

```foundation
struct WatchFaceOption
```

Implements: `Cloner<WatchFaceOption>`.

Fields:

- `Key String`

  Persistent key.
- `Label String`

  Translated title.
- `Kind String`

  Either choice, color or toggle.
- `DefaultValue String`

  Default stored value.
- `Values List`

  Stored values in presentation order.
- `Labels List`

  Display labels in the same order.

##### Methods

###### `Clone`

Copies the option and its choices.

```foundation
fn Clone(self) WatchFaceOption
```

#### `WatchFaceProvider`

One registered watch face.

```foundation
struct WatchFaceProvider
```

Implements: `Cloner<WatchFaceProvider>`.

Fields:

- `Id String`

  Stable watch face id.
- `Name String`

  Localized display name.
- `Options Vec<WatchFaceOption>`

  User-configurable settings.
- `External bool`

  True when the provider came from a watch face manifest.

##### Methods

###### `Clone`

Copies the face description.

```foundation
fn Clone(self) WatchFaceProvider
```

#### `WelcomePage`

Holds a welcome page: the app icon, a title and a list of actions.

```foundation
struct WelcomePage
```

Fields:

- `Root Box`

  Holds the page.

##### Methods

###### `ActionCount`

Returns how many actions the page holds.

```foundation
fn ActionCount(self) i32
```

###### `ActionDescription`

Returns the description of the action at a position.

```foundation
fn ActionDescription(self, index i32) String
```

###### `ActionIconName`

Returns the icon name of the action at a position.

```foundation
fn ActionIconName(self, index i32) String
```

###### `ActionLabel`

Returns the title of the action at a position.

```foundation
fn ActionLabel(self, index i32) String
```

###### `ActionWidget`

Returns the row of the action at a position, or nothing.

```foundation
fn ActionWidget(self, index i32) Option<Widget>
```

###### `AddAction`

Adds an action with an icon, a title and a short description.

```foundation
fn AddAction(self, icon String, title String, description String, $handler fn() void) void
```

###### `IsSection`

Tells whether the page starts a section.

```foundation
fn IsSection(self) bool
```

###### `IsState`

Tells whether the page reports a state.

```foundation
fn IsState(self) bool
```

###### `SetActionDescription`

Changes the description of the action at a position.

```foundation
fn SetActionDescription(self, index i32, description String) void
```

###### `SetCompact`

Lays the page out for a narrow column, such as the shell sidebar.

```foundation
fn SetCompact(self, compact bool) void
```

###### `SetEmbedded`

Lays the page out inside another scrolling view, such as a settings
page: it stops scrolling and reports the full height of its content.

```foundation
fn SetEmbedded(self, embedded bool) void
```

###### `SetSection`

Marks the page as the start of a section inside the app rather than
the app's start screen.

```foundation
fn SetSection(self, section bool) void
```

###### `SetState`

Marks a section page as reporting a state, such as an empty list.

```foundation
fn SetState(self, state bool) void
```

###### `SetSubtitle`

Changes the line under the title; an empty text hides it.

```foundation
fn SetSubtitle(self, subtitle String) void
```

###### `SetTitle`

Changes the title.

```foundation
fn SetTitle(self, title String) void
```

###### `Title`

Returns the title of the page.

```foundation
fn Title(self) String
```

###### `TriggerAction`

Runs the action at a position, as if its row had been clicked.

```foundation
fn TriggerAction(self, index i32) void
```

#### `WindowForm`

Follows the form factor of the output a window is on and drives the TV
mode of the window: fullscreen, dark look, a header with the sidebar
pages as tabs, spatial focus moved by the arrows, OK and Back keys, and
a pointer for applications that are not made for TV.

```foundation
struct WindowForm
```

##### Methods

###### `Compat`

Tells whether the window is on a TV and its application is not
made for TV.

```foundation
fn Compat(self) bool
```

###### `HoldsFullscreen`

Tells whether the TV mode keeps the window fullscreen.

```foundation
fn HoldsFullscreen(self) bool
```

###### `Kind`

Returns the form factor of the output the window is on.

```foundation
fn Kind(self) FormFactorKind
```

###### `OnChanged`

Runs a handler with the previous form factor when it changes.

```foundation
fn OnChanged(self, $handler fn(FormFactorKind) void) void
```

###### `Release`

Stops following the form factor.

```foundation
fn Release(self) void
```

###### `Retarget`

Points the last remembered focus at a focus key, for pages that
rebuild their widgets.

```foundation
fn Retarget(self, key String) void
```

### Enums

#### `AnimationState`

Tells where an animation is in its life.

```foundation
enum AnimationState
```

Variants:

- `Idle`

  Has not started yet.
- `Paused`

  Is suspended; Play resumes it.
- `Playing`

  Is running.
- `Finished`

  Has reached its final value.

#### `BackgroundEffectMode`

Picks what the compositor draws behind translucent surfaces.

```foundation
enum BackgroundEffectMode
```

Variants:

- `Disabled`

  Draws nothing behind the surface.
- `Glass`

  Draws frosted glass.
- `Blur`

  Draws a plain blur.
- `Liquid`

  Draws refracting glass.

#### `BannerStyle`

Says how a banner looks.

```foundation
enum BannerStyle
```

Variants:

- `Info`

  Neutral information, such as working offline.
- `Warning`

  Something needs attention but the content still works.
- `Error`

  Something failed, such as a server refusing a password.

#### `BubbleKind`

Says what a bubble is, which decides how it gives way when the row is
too narrow.

```foundation
enum BubbleKind
```

Variants:

- `Button`

  A button or menu button; moves into the more bubble.
- `Search`

  A search bubble; collapses to an icon.
- `Switcher`

  A view switcher; collapses to a bubble showing the current option.
- `Label`

  A status label; moves into the more bubble as a caption.
- `Separator`

  A separator between groups.
- `Other`

  Any other widget; stays and gives up width.

#### `ColorFormat`

Names a notation for writing a colour as text.

```foundation
enum ColorFormat
```

Variants:

- `Hex`

  Writes #rrggbb, with alpha when the colour is translucent.
- `Rgb`

  Writes rgb() or rgba() with bytes.
- `Hsl`

  Writes hsl() with degrees and percentages.
- `Hsv`

  Writes hsv() with degrees and percentages.
- `Cmyk`

  Writes cmyk() with percentages.
- `Lab`

  Writes CIELAB lab().
- `Lch`

  Writes CIE LCh lch().
- `Oklch`

  Writes OKLCH oklch().

#### `ColorMode`

Names how the desktop picks light and dark.

```foundation
enum ColorMode
```

Variants:

- `Dual`

  Light apps on a dark shell.
- `Light`

  Light everywhere.
- `Dark`

  Dark everywhere.

#### `ColorPickOutcome`

Tells how a colour pick through the desktop portal ended.

```foundation
enum ColorPickOutcome
```

Variants:

- `Picked`

  A colour was picked.
- `Cancelled`

  The user cancelled.
- `Unsupported`

  The desktop portal is missing or cannot pick colours.
- `Refused`

  The portal answered that the pick failed.
- `Missing`

  The portal answered without a colour.
- `Invalid`

  The portal answered with a colour that is not a number.
- `Failed`

  The call to the portal failed; the detail tells why.

#### `CommandStreams`

Specifies the streams inherited by a child process.

```foundation
enum CommandStreams
```

Variants:

- `Inherit`

  Inherit standard output and errors.
- `Quiet`

  Silence output and errors.
- `QuietOutput`

  Silence output and inherit errors.
- `Capture`

  Read output and silence errors.
- `Control`

  Write input and read output with inherited errors.
- `Pipe`

  Write input and read output with errors silenced.

#### `ConfirmActionStyle`

Colours the action button of a confirmation.

```foundation
enum ConfirmActionStyle
```

Variants:

- `Default`

  A plain button.
- `Suggested`

  The action the user most likely wants.
- `Destructive`

  An action that loses data.

#### `ConfirmResponse`

Tells which button closed a confirmation.

```foundation
enum ConfirmResponse
```

Variants:

- `Primary`

  The main action.
- `Secondary`

  The other action.
- `Cancel`

  Cancel, Escape or closing the window.

#### `ConfirmationSuggestedAction`

Which button of a row confirmation is the suggested one.

```foundation
enum ConfirmationSuggestedAction
```

Variants:

- `Confirm`

  The confirm button.
- `Cancel`

  The cancel button.

#### `Curve`

Names the shared easing curves.

```foundation
enum Curve
```

Variants:

- `Linear`

  Moves at a constant speed.
- `Standard`

  Eases out, the default for most changes.
- `Enter`

  Decelerates, for things that arrive.
- `Exit`

  Accelerates, for things that leave.
- `Emphasized`

  Overshoots softly, for emphasis.

#### `DriveCondition`

How a drive is doing, as the disk health service reports it.

```foundation
enum DriveCondition
```

Variants:

- `Unknown`

  Holds no verdict yet.
- `Good`

  Holds a healthy drive.
- `Watch`

  Holds a drive with a few errors.
- `Worn`

  Holds a worn drive.
- `Failing`

  Holds a failing drive.

#### `Duration`

Names the shared motion durations.

```foundation
enum Duration
```

Variants:

- `Instant`

  Takes no time.
- `Micro`

  Takes 90 ms, for presses and toggles.
- `Small`

  Takes 140 ms, for small state changes.
- `Medium`

  Takes 220 ms, the default.
- `Large`

  Takes 320 ms, for larger surfaces.
- `Page`

  Takes 380 ms, for page changes.
- `Scene`

  Takes 600 ms, for whole-scene changes.

#### `Easing`

Names the easing of a timed animation.

```foundation
enum Easing
```

Variants:

- `Linear`

  Moves at a constant speed.
- `EaseInQuad`

  Starts slowly, quadratic.
- `EaseOutQuad`

  Ends slowly, quadratic.
- `EaseInOutQuad`

  Starts and ends slowly, quadratic.
- `EaseInCubic`

  Starts slowly, cubic.
- `EaseOutCubic`

  Ends slowly, cubic.
- `EaseInOutCubic`

  Starts and ends slowly, cubic.
- `CubicBezier`

  Follows the bezier set with SetBezier.

#### `FileEvent`

Tells what happened to a watched file.

```foundation
enum FileEvent
```

Variants:

- `Changed`

  The contents changed.
- `ChangesDone`

  A series of changes is done.
- `Deleted`

  The file was deleted.
- `Created`

  The file was created.
- `AttributeChanged`

  An attribute changed.
- `PreUnmount`

  The file will be unmounted.
- `Unmounted`

  The file was unmounted.
- `Moved`

  The file was moved; the other name is the destination.
- `Renamed`

  The file was renamed inside the folder.
- `MovedIn`

  A file was moved into the folder.
- `MovedOut`

  A file was moved out of the folder.

#### `FoldPosture`

Names how a foldable or convertible device is held.

```foundation
enum FoldPosture
```

Variants:

- `Unfoldable`

  The device does not fold.
- `Closed`

  The device is shut.
- `HalfOpen`

  The device is partly open, like a book being read.
- `Flat`

  The device is open flat.
- `Tent`

  The device stands on its two halves.
- `FoldedBack`

  The device is folded back on itself.

#### `FormFactorKind`

Names the kind of device a screen belongs to.

```foundation
enum FormFactorKind
```

Variants:

- `Desktop`

  A desktop or laptop screen.
- `Tablet`

  A tablet.
- `Phone`

  A phone.
- `Tv`

  A television.
- `Watch`

  A watch.
- `Car`

  A car dashboard.
- `Home`

  A home hub.

#### `GlassMaterial`

Names how a glass surface looks.

```foundation
enum GlassMaterial
```

Variants:

- `Lens`

  Bends what is behind it without blur, for small moving parts.
- `Frosted`

  Blurs what is behind it, for panels.

#### `GroupMode`

Tells how a group plays its children.

```foundation
enum GroupMode
```

Variants:

- `Parallel`

  Plays every child at once and finishes with the last one.
- `Sequence`

  Plays the children one after the other.

#### `IntentFailure`

Says why an intent failed; the system agent reads the kind.

```foundation
enum IntentFailure
```

Variants:

- `Failed`

  Something went wrong.
- `NotFound`

  The thing asked for does not exist.
- `InvalidArgument`

  An argument is missing or wrong.
- `PermissionDenied`

  The intent needs the confirmed variant.
- `Busy`

  The thing is busy right now.

#### `IntentRisk`

Says how much an intent can change.

```foundation
enum IntentRisk
```

Variants:

- `Read`

  Only reads.
- `Undoable`

  Changes something the person can undo.
- `Irreversible`

  Changes something for good; the person confirms it first.

#### `MigrationFailure`

Says why an app state could not move.

```foundation
enum MigrationFailure
```

Variants:

- `Unsupported`

  The app cannot move or receive state.
- `Invalid`

  The state is not one this app can read.
- `Failed`

  Moving failed.

#### `PageDirection`

Holds the way a page change moves.

```foundation
enum PageDirection
```

Variants:

- `Auto`

  Follows the order of the pages.
- `Forward`

  Moves on to a later page.
- `Back`

  Moves back to an earlier page.

#### `Preset`

Names the entrance and exit presets of Reveal and Conceal.

```foundation
enum Preset
```

Variants:

- `Fade`

  Fades only.
- `FadeSlide`

  Fades and slides up.
- `ScaleFade`

  Fades and grows.

#### `Qos`

Says how urgent background work is. Interactive and user work always
start before utility work, and background work runs at idle CPU and
I/O priority.

```foundation
enum Qos
```

Variants:

- `Interactive`

  Work the person is waiting on right now, such as a first frame.
- `User`

  Work that follows from something the person did.
- `Utility`

  Work that may take a while, such as indexing.
- `Background`

  Work nobody waits on, such as cache cleanup.

#### `ReducedMode`

Tells how an animation behaves while Reduced Motion is on.

```foundation
enum ReducedMode
```

Variants:

- `Jump`

  Skips straight to the final value.
- `Shorten`

  Plays a short linear change instead.
- `Full`

  Ignores Reduced Motion; only for motion the user drives directly.

#### `SkeletonShape`

Names the outline of a loading placeholder.

```foundation
enum SkeletonShape
```

Variants:

- `Line`

  A line of text.
- `Block`

  A rectangle with rounded corners.
- `Circle`

  A circle, such as an avatar.

#### `Spring`

Names the shared springs.

```foundation
enum Spring
```

Variants:

- `Gentle`

  Settles slowly without bouncing.
- `Snappy`

  Settles quickly, the default.
- `Bouncy`

  Bounces before settling.

#### `StartupCategory`

Says what part of start-up a task belongs to.

```foundation
enum StartupCategory
```

Variants:

- `Prepare`

  Work that must finish before anything shows.
- `Shell`

  Work that builds the window shell.
- `Content`

  Work that fills the window with content.
- `Deferred`

  Work that can wait until the window is in use.

#### `StartupEvent`

Says what happened while start-up ran, in the order it happened.

```foundation
enum StartupEvent
```

Variants:

- `MilestoneReached(StartupMilestoneAt)`

  A milestone was reached, at a time from the start of the process.
- `TaskFinished(i32)`

  The task at a position finished, failed or was skipped.
- `EssentialFailure(i32)`

  The essential task at a position failed.
- `Settled`

  Every task finished.

#### `StartupFailure`

Says what a failed task does to start-up.

```foundation
enum StartupFailure
```

Variants:

- `Essential`

  Start-up fails and the app shows the error.
- `Recoverable`

  Start-up goes on without the feature of the task.

#### `StartupMilestone`

Names a point of start-up that tasks reach together.

```foundation
enum StartupMilestone
```

Variants:

- `ShellReady`

  The window shell shows.
- `ContentReady`

  The window shows its content.
- `Interactive`

  The window answers input.
- `Settled`

  Every task finished.

#### `StartupPlacement`

Says where a task runs.

```foundation
enum StartupPlacement
```

Variants:

- `Main`

  On the main thread, where it may touch widgets.
- `Worker`

  On a worker thread, returning what the main thread applies.

#### `StartupPlanKind`

Says how a plan was made.

```foundation
enum StartupPlanKind
```

Variants:

- `Structured`

  The app declares its start-up as tasks.
- `LegacyWrapped`

  The app activates in one step, wrapped as a single task.

#### `StartupRequestKind`

Says what started the app.

```foundation
enum StartupRequestKind
```

Variants:

- `Activate`

  The app was launched without files.
- `Open`

  The app was asked to open files.
- `Service`

  Another program woke the app for a service, without a window.

#### `StartupTaskState`

Says where a task stands.

```foundation
enum StartupTaskState
```

Variants:

- `Waiting`

  The task waits for its dependencies.
- `Running`

  The task runs.
- `Done`

  The task finished.
- `Failed`

  The task failed.
- `Skipped`

  The task did not run because a dependency or its feature is gone.
- `Cancelled`

  Start-up was cancelled before the task finished.

#### `SwipeEdge`

Names the side a swipe action shows on.

```foundation
enum SwipeEdge
```

Variants:

- `Leading`

  The start of the row, revealed by swiping towards the end.
- `Trailing`

  The end of the row, revealed by swiping towards the start.

#### `SwipeStyle`

Names how a swipe action looks.

```foundation
enum SwipeStyle
```

Variants:

- `Neutral`

  Plain.
- `Accent`

  In the accent color.
- `Warning`

  As a warning.
- `Destructive`

  As a destructive action.

#### `TileSnap`

Names the place a tiled window takes on its output.

```foundation
enum TileSnap
```

Variants:

- `None`

  Leaves the window where it is.
- `Left`

  Takes the left half.
- `Right`

  Takes the right half.
- `Top`

  Takes the top half.
- `Bottom`

  Takes the bottom half.
- `TopLeft`

  Takes the top left quarter.
- `TopRight`

  Takes the top right quarter.
- `BottomLeft`

  Takes the bottom left quarter.
- `BottomRight`

  Takes the bottom right quarter.
- `Maximize`

  Fills the output.

#### `TileZone`

Names where a tile goes relative to another one.

```foundation
enum TileZone
```

Variants:

- `Left`

  Places the tile on the left.
- `Right`

  Places the tile on the right.
- `Top`

  Places the tile above.
- `Bottom`

  Places the tile below.
- `Center`

  Stacks the tile on the other one.

#### `ToolbarStyle`

Chooses how ribbon items show: icons, icons with labels, or labels.

```foundation
enum ToolbarStyle
```

Variants:

- `Compact`
- `Expanded`
- `TextOnly`

### Contracts

#### `Animatable`

Reads and writes numbers an animation can drive, such as a property of
an object or a transform of a MotionBin.

```foundation
contract Animatable
```

Methods:

##### `AnimatedObject`

Returns the object the animation of a property is remembered on.

```foundation
fn AnimatedObject(self) *void
```

##### `ClockWidget`

Returns the widget whose frame clock drives the animation, or null.

```foundation
fn ClockWidget(self) *void
```

##### `ReadNumber`

Reads a property as a number.

```foundation
fn ReadNumber(self, property String) f64
```

##### `WriteNumber`

Writes a property from a number.

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `Migratable`

Is implemented by the state of an app whose windows can move to
another device. WindowKind names what each window is, or returns ""
for a window that stays behind; RebuildWindow builds a window of a
kind from what SaveWindow kept, without presenting it.

```foundation
contract Migratable<A>
```

Methods:

##### `MigrationFiles`

Lists the files the app has open, as portable paths.

```foundation
fn MigrationFiles(&self) List
```

##### `MovedAway`

Runs once the app moved to another device and let go of its
windows; an app with nothing left to show ends here.

```foundation
fn MovedAway(&self) void
```

##### `PrepareMove`

Gets ready to move, or says why the app cannot move now.

```foundation
fn PrepareMove(&self) Result<void, MigrationError>
```

##### `RebuildWindow`

Builds a window of a kind from saved data, or nothing.

```foundation
fn RebuildWindow(&self, kind String, data Variant) Option<Window>
```

##### `ReleaseWindow`

Lets go of a window that is about to be destroyed.

```foundation
fn ReleaseWindow(&self, window Window) void
```

##### `RestoreModel`

Puts back the data of the app before its windows are rebuilt.

```foundation
fn RestoreModel(&self, model Variant) Result<void, MigrationError>
```

##### `SaveModel`

Returns the data of the app that lives outside its windows.

```foundation
fn SaveModel(&self) Variant
```

##### `SaveWindow`

Returns what a window needs to be rebuilt on another device.

```foundation
fn SaveWindow(&self, window Window) Variant
```

##### `WaitForContent`

Posts code once the app shows its content and returns true, or
returns false when it already does.

```foundation
fn WaitForContent(&self, code u64) bool
```

##### `WaitForWindow`

Posts code once a rebuilt window shows its content and returns
true, or returns false when it already does.

```foundation
fn WaitForWindow(&self, window Window, code u64) bool
```

##### `WindowKind`

Names the kind of a window, or returns "" for one that stays.

```foundation
fn WindowKind(&self, window Window) String
```

#### `StartupBootable`

Is implemented by the state of an application that starts from a
plan. BuildPlan makes the plan for the first request, HandleRequest
receives every later request once the app is interactive, and
ShowStartupError shows an essential failure, usually by calling
ShowStartupErrorDialog.

```foundation
contract StartupBootable<A>
```

Methods:

##### `BuildPlan`

Builds the start-up plan for the first request.

```foundation
fn BuildPlan(&self, $request StartupRequest) StartupPlan<A>
```

##### `HandleRequest`

Handles a request that comes once the app is interactive.

```foundation
fn HandleRequest(&self, $request StartupRequest) void
```

##### `ShowStartupError`

Shows that a task the app needs failed.

```foundation
fn ShowStartupError(&self, $window Option<Window>, $entry StartupTask, $error StartupError) void
```

#### `StartupBytesWork`

Makes the bytes of a cached task on a worker thread. A copy may run
more than once when a stored result cannot be used.

```foundation
contract StartupBytesWork<W>
```

Methods:

##### `Clone`

Returns a separate copy of the work.

```foundation
fn Clone(self) W
```

##### `Produce`

Makes the bytes, stopping early once the token is cancelled.

```foundation
fn Produce(self, token Cancellation) Result<own Bytes, StartupError>
```

### Functions

#### `AcceleratorLabel`

Turns an accelerator such as "<Control>q" into the label shown to
people, such as "Ctrl+Q". Empty when it does not parse.

```foundation
fn AcceleratorLabel(accel String) String
```

#### `AccentDarkForeground`

Returns the text colour that reads on a dark accent.

```foundation
fn AccentDarkForeground() String
```

#### `AccessibilityBusProblem`

Tells why the accessibility bus cannot be reached, or an empty text when
it can: libatspi aborts the process when it cannot reach it, so callers
check first. Blocks for up to a second.

```foundation
fn AccessibilityBusProblem() String
```

#### `AccountPassword`

Prepares an AccountsService password with the platform crypt provider.

SAFETY: provider must implement crypt(3) and run on the calling thread.

```foundation
fn AccountPassword(password String, provider extern c fn(*const u8, *const u8) *const u8) Option<String>
```

#### `ActionEnabled`

Tells whether an action can be activated now.

```foundation
fn ActionEnabled(command SimpleAction) bool
```

#### `ActionGroupHas`

Tells whether an action group holds an action with this name.

```foundation
fn ActionGroupHas(group IsActionGroup, name String) bool
```

#### `ActionGroupList`

Lists the action names of a group; on a remote group the first call
subscribes to its changes.

```foundation
fn ActionGroupList(group IsActionGroup) own List<String>
```

#### `ActionRowFrom`

Returns the action row whose list row is at a pointer.

SAFETY: the pointer must be a list row made by NewActionRow.

```foundation
fn ActionRowFrom(pointer *void) ActionRow
```

#### `ActivateAppAction`

Activates an action an application exports through
org.freedesktop.Application, launching the application first when it
is not running and start is set.

```foundation
fn ActivateAppAction(appId String, actionName String, parameter Option<Variant>, start bool) void
```

#### `ActivateRemoteAction`

Activates an action an application exports on the session bus through
org.gtk.Actions, with an optional parameter; done gets whether the call
went through. The application starts through D-Bus activation when it
is not running.

```foundation
fn ActivateRemoteAction(name String, path String, actionName String, parameter Option<Variant>, limit i32, $done fn(bool) void) void
```

#### `ActiveAnimationCount`

Returns how many animations are running.

```foundation
fn ActiveAnimationCount() u32
```

#### `AddChoiceAction`

Adds an action choosing among named values to an action map such as
an application window. Activating it with a target posts a message
with the target, read with ItemText; the state changes only through
SetChoice.

```foundation
fn AddChoiceAction(map IsActionMap, name String, choice String, emitter Emitter, code u64) ChoiceAction
```

#### `AddFileToNote`

Attaches a file to a note and appends Markdown linking it. A {link} in
the Markdown is replaced by the link; without one the link goes on its
own line at the end.

```foundation
fn AddFileToNote(noteId String, newTitle String, path String, name String, markdown String, $done fn(Option<NoteRef>, String) void) void
```

#### `AddIconSearchPath`

Lets the icon theme find icons in a folder laid out like hicolor.

```foundation
fn AddIconSearchPath(path String) void
```

#### `AddToNote`

Appends Markdown to a note, or to a new note with a title when the id is
empty. The handler gets the note, or nothing and the reason.

```foundation
fn AddToNote(noteId String, newTitle String, markdown String, $done fn(Option<NoteRef>, String) void) void
```

#### `AddToggleAction`

Adds an action with an on or off state to an action map such as an
application window; activating it posts a message.

```foundation
fn AddToggleAction(map IsActionMap, name String, active bool, emitter Emitter, code u64) ToggleAction
```

#### `AddWindowAction`

Adds a plain command to an action map such as an application window.

```foundation
fn AddWindowAction(map IsActionMap, name String, emitter Emitter, code u64) SimpleAction
```

#### `AddWindowBubbleIcon`

Adds an icon bubble to the window bubbles, running an action on click.

```foundation
fn AddWindowBubbleIcon(window AppWindow, iconName String, tooltip String, $handler fn() void) Button
```

#### `AddWindowControls`

Adds the window actions win.close and win.fullscreen; the second one
keeps its state in step with the window.

```foundation
fn AddWindowControls(window ApplicationWindow) void
```

#### `AdvanceDispatch`

Applies a completed job on the main thread.

```foundation
fn AdvanceDispatch(&queue Async<u8>) void
```

#### `AdvanceMotion`

Moves the manual clock forward, in frames at hz or in one step when hz
is zero.

```foundation
fn AdvanceMotion(milliseconds u32, hz u32) void
```

#### `AgentArguments`

Parses the arguments of an intent; anything but an object is empty.

```foundation
fn AgentArguments(call AgentCall) own Object
```

#### `AgentBool`

Takes a true or false argument.

```foundation
fn AgentBool(&arguments Object, key String) bool
```

#### `AgentCallOf`

Reads a call from the system agent that came with a message.

```foundation
fn AgentCallOf(item Object) AgentCall
```

#### `AgentNumber`

Takes a whole number argument clamped between low and high.

```foundation
fn AgentNumber(&arguments Object, key String, fallback i64, low i64, high i64) i64
```

#### `AgentRaw`

Takes an argument as JSON text, or empty when it is missing.

```foundation
fn AgentRaw(&arguments Object, key String) String
```

#### `AgentText`

Takes a text argument, or empty.

```foundation
fn AgentText(&arguments Object, key String) String
```

#### `AllocateChild`

Places a child widget at a position with a size.

```foundation
fn AllocateChild(child IsWidget, x i32, y i32, width i32, height i32) void
```

#### `AllocateChildScaled`

Places a child at its own size, scaled by a factor about its centre,
with that centre at a point of the parent.

```foundation
fn AllocateChildScaled(child IsWidget, width i32, height i32, centerX f64, centerY f64, scale f64) void
```

#### `AllocateChildShifted`

Places a child widget moved by a fractional offset, keeping a baseline.

```foundation
fn AllocateChildShifted(child IsWidget, x f64, y f64, width i32, height i32, baseline i32) void
```

#### `Angle`

Returns the angle of a point from the x axis, in radians.

```foundation
fn Angle(y f64, x f64) f64
```

#### `AnimationsEnabled`

Tells whether the toolkit runs animations at all.

```foundation
fn AnimationsEnabled() bool
```

#### `AppById`

Returns the installed application with a desktop id such as
dev.sinty.store.desktop, hidden ones included.

```foundation
fn AppById(id String) Option<AppInfo>
```

#### `AppDescription`

Returns the application description or its name as a fallback.

```foundation
fn AppDescription(info AppInfo) String
```

#### `AppInstalled`

Tells whether an application with this id is installed.

```foundation
fn AppInstalled(appId String) bool
```

#### `AppLookupFind`

Finds an installed application by its application id.

```foundation
fn AppLookupFind(appId String) Option<AppInfo>
```

#### `AppMenuDefault`

Returns the shared application menu state.

```foundation
fn AppMenuDefault() AppMenu
```

#### `AppSettingItemFromJson`

Reads one item of a settings descriptor.

```foundation
fn AppSettingItemFromJson(&object Object) AppSettingItem
```

#### `AppSettings`

Opens the settings of an application. When the schema is not
installed, a data/gschemas.compiled beside the executable is used, as
in a development build.

```foundation
fn AppSettings(schema String) Option<Settings>
```

#### `AppSettingsFor`

Returns the settings an item is stored in: its own schema at its path,
or the schema of the descriptor. Nothing when the schema is not
installed or lacks the key.

```foundation
fn AppSettingsFor(descriptor AppSettingsDescriptor, item AppSettingItem) Option<Settings>
```

#### `AppSettingsFromData`

Reads a settings descriptor from JSON text, or nothing when it is not
a JSON object.

```foundation
fn AppSettingsFromData(data String) Option<AppSettingsDescriptor>
```

#### `AppSidebarOf`

Returns the application sidebar a widget is, if it was made by
NewAppSidebar.

```foundation
fn AppSidebarOf(widget IsWidget) Option<AppSidebar>
```

#### `AppWindowOf`

Returns the application window a native window is, if it was made by
NewAppWindow or one of its variants.

```foundation
fn AppWindowOf(window IsWindow) Option<AppWindow>
```

#### `ApplicationAboutIcon`

Returns the icon name an application set for its About dialog, or empty.

```foundation
fn ApplicationAboutIcon(application *void) String
```

#### `ApplicationFormFactors`

Returns the form factor ids an application declares, from its own
declaration or its desktop entry; nothing means all of them.

```foundation
fn ApplicationFormFactors(application *void) Option<List>
```

#### `ApplicationHandle`

Returns another handle on an application, for state that outlives the
value it came from.

```foundation
fn ApplicationHandle(application Application) Application
```

#### `ApplicationWindows`

Returns the windows of an application, the most recently focused first.

```foundation
fn ApplicationWindows(application Application) Vec<Window>
```

#### `ApplyBackgroundEffect`

Sets the background effect of the surface of a widget over an area of
it, or over the whole surface when the area is empty.

```foundation
fn ApplyBackgroundEffect(widget IsWidget, mode BackgroundEffectMode, x i32, y i32, width i32, height i32) void
```

#### `ApplyBackgroundShapes`

Sets the background effect of a window behind the border boxes of some
of its widgets, with their CSS corners. Falls back to the whole surface
when the toolkit cannot shape the effect.

```foundation
fn ApplyBackgroundShapes(window IsWidget, &shapes Vec<Widget>, mode BackgroundEffectMode) void
```

#### `ApplyBubbleInset`

Keeps the top margin of a widget clear of the window bubbles: the
floating amount under floating bubbles, the classic one otherwise.

```foundation
fn ApplyBubbleInset(widget IsWidget, floating i32, classic i32) void
```

#### `ApplyDefaultBubbleInset`

Keeps a widget clear of the window bubbles with the standard bands.

```foundation
fn ApplyDefaultBubbleInset(widget IsWidget) void
```

#### `ApplyImageEffect`

Caches grayscale or three box blur passes by pixel content.

```foundation
fn ApplyImageEffect($image ScaledImage, effect String, blurRadius i32) Option<ScaledImage>
```

#### `ApplyStartupProfile`

Hands the recorded times of a profile to a runner once they can be
trusted.

```foundation
fn ApplyStartupProfile<A>(profile StartupProfile, &runner StartupRunner<A>) void
```

#### `ApplyTitlebarInset`

Keeps the top margin of a full-height content surface clear of the
bubble strip of its window, following the window state.

```foundation
fn ApplyTitlebarInset(widget IsWidget) void
```

#### `ApplyViewEdge`

Marks a content surface that sits right under the bubble bar: it gets
the view edge class and, with floating bubbles, a top margin so its
content starts below them.

```foundation
fn ApplyViewEdge(widget IsWidget) void
```

#### `AppsForType`

Lists the applications recommended for a content type, or every one
that can open it when none is recommended.

```foundation
fn AppsForType(mime String) Vec<DesktopApp>
```

#### `AssetDragText`

Returns the text an asset is dragged as between apps.

```foundation
fn AssetDragText(asset Asset) String
```

#### `AssetFrom`

Returns another value for the asset kept by an object.

SAFETY: the pointer must be the object of a live asset.

```foundation
fn AssetFrom(pointer *void) Asset
```

#### `AssetFromJson`

Reads an asset from a JSON object; nothing when the value is not an
object. A missing id gets a new one.

```foundation
fn AssetFromJson(json String) Option<Asset>
```

#### `AttachAnchoredDrag`

Starts measuring a drag gesture in surface coordinates.

```foundation
fn AttachAnchoredDrag(gesture GestureDrag) AnchoredDrag
```

#### `AttachDragLift`

Returns the lift of a drag source, attaching it on first use; item is
the widget that dims, the source widget when none.

```foundation
fn AttachDragLift(source DragSource, item Option<Widget>) DragLift
```

#### `AttachDragSource`

```foundation
fn AttachDragSource(widget IsWidget, kind String, id String, dragClass String) DragSource
```

#### `AttachDragSourceWhen`

Attaches a moving drag to a widget that starts only while allowed says so.

```foundation
fn AttachDragSourceWhen(widget IsWidget, kind String, id String, dragClass String, $allowed fn() bool) DragSource
```

#### `AttachDropTarget`

Lets a widget take drags of one kind started by AttachDragSource.

moved reports the pointer while a drag hovers, left reports that it
went away, and dropped gets the id with the drop point and tells
whether it was taken.

```foundation
fn AttachDropTarget(widget IsWidget, kind String, $moved fn(f64, f64) void, $left fn() void, $dropped fn(String, f64, f64) bool) DropTarget
```

#### `AttachEditableMenu`

Gives a text widget the usual right-click menu: cut, copy, paste and
select all, with undo and redo first when asked.

```foundation
fn AttachEditableMenu(host IsWidget, withUndo bool) void
```

#### `AttachFileDropTarget`

Accepts files from file managers and lines of text from other applications.

```foundation
fn AttachFileDropTarget(widget IsWidget, $dropped fn(List, f64, f64) bool) DropTarget
```

#### `AttachFileOrTextDropTarget`

Accepts files from file managers and text from other applications, like
AttachFileDropTarget, and tells dropped whether the items came as text
(one per line, as written) or as files (one URI each).

```foundation
fn AttachFileOrTextDropTarget(widget IsWidget, $dropped fn(List, bool, f64, f64) bool) DropTarget
```

#### `AttachIconHover`

Plays the motion of an image when the pointer rests on a widget.

```foundation
fn AttachIconHover(target IsWidget, image Image) void
```

#### `AttachIconPress`

Squashes the motion bin of a pressed widget and springs it back on
release, unless its icon is already moving. bin finds the bin and icon
the image at the moment of the press.

```foundation
fn AttachIconPress(target IsWidget, $bin fn() Option<MotionBin>, $icon fn() Option<Image>) void
```

#### `AttachPageTransition`

Returns the page motion of a stack, attaching it on first use; the
stack's own transition is turned off.

```foundation
fn AttachPageTransition(stack Stack) PageTransition
```

#### `AttachPictureDragSource`

Attaches a drag source carrying a payload whose icon is the picture's
paintable, fitted into a square of maxSide.

```foundation
fn AttachPictureDragSource(widget IsWidget, kind String, id String, picture Picture, maxSide f64) DragSource
```

#### `AttachSnapLayouts`

Connects a maximize button drawn by the app to the snap layout picker
of the desktop: resting the pointer on it shows the picker, like the
maximize button of a compositor titlebar. Where the compositor has no
picker the button stays a plain maximize button. Repeated calls on the
same button do nothing.

```foundation
fn AttachSnapLayouts(button IsWidget) void
```

#### `AttachSpelling`

Spell checks a widget now if it is a text field that wants it.

```foundation
fn AttachSpelling(widget IsWidget) void
```

#### `AttachSwitchMotion`

Returns the motion of a switch, attaching it on first use.

```foundation
fn AttachSwitchMotion(target Switch) SwitchMotion
```

#### `AttachTextDragSource`

Lets a widget be dragged as text to any application. read gives the
text when the drag starts; an empty text cancels the drag.

```foundation
fn AttachTextDragSource(widget IsWidget, $read fn() String) DragSource
```

#### `AttachTextDrop`

Accepts texts copied or moved onto a widget; dropped gets the text and the
point and tells whether it was taken.

```foundation
fn AttachTextDrop(widget IsWidget, $dropped fn(String, f64, f64) bool) DropTarget
```

#### `AttachTextDropTarget`

Accepts texts dropped on a widget. entered and moved tell whether the
drop is welcome at a point; dropped gets the text and the point and
tells whether it was taken.

```foundation
fn AttachTextDropTarget(widget IsWidget, $entered fn(f64, f64) bool, $moved fn(f64, f64) bool, $left fn() void, $dropped fn(String, f64, f64) bool) DropTarget
```

#### `AttachTextMoveSource`

Lets a widget be moved by dragging, carrying a text; payload returns the
text, or nothing to refuse the drag.

```foundation
fn AttachTextMoveSource(widget IsWidget, $payload fn() Option<String>) DragSource
```

#### `AttachWindowDrag`

Lets the pointer move the window by dragging a widget.

```foundation
fn AttachWindowDrag(widget IsWidget) void
```

#### `AutoTerminalTheme`

Builds the "auto" theme from a #rrggbb accent colour, light or dark.

```foundation
fn AutoTerminalTheme(accent String, dark bool) TerminalTheme
```

#### `BackgroundEffect`

Names the background effect of the desktop: "disabled", "glass",
"blur" or "liquid".

```foundation
fn BackgroundEffect() String
```

#### `BackgroundEffectModeFromToken`

Reads a background effect from its settings token, Disabled when the
token is unknown.

```foundation
fn BackgroundEffectModeFromToken(token String) BackgroundEffectMode
```

#### `BackgroundEffectToken`

Returns the settings token of a background effect.

```foundation
fn BackgroundEffectToken(mode BackgroundEffectMode) String
```

#### `BackgroundWorkForProcess`

Lowers a whole process with its threads and children.

```foundation
fn BackgroundWorkForProcess(pid i32) BackgroundWork
```

#### `BalancedTileTree`

Lays tiles out evenly, alternating side by side and stacked splits.

```foundation
fn BalancedTileTree(ids List, horizontal bool) TileTree
```

#### `BannerFrom`

Returns the banner whose bar is at a pointer.

SAFETY: the pointer must be a bar made by NewBanner.

```foundation
fn BannerFrom(pointer *void) Banner
```

#### `Base64Decode`

Decodes base64 into a text; an empty text when the bytes are not UTF-8.

```foundation
fn Base64Decode(value String) String
```

#### `Base64Encode`

Encodes the bytes of a text as base64.

```foundation
fn Base64Encode(value String) String
```

#### `BezierDerivative`

Returns the slope of a cubic bezier easing at time t.

```foundation
fn BezierDerivative(x1 f64, y1 f64, x2 f64, y2 f64, t f64) f64
```

#### `BezierParameter`

Solves the curve parameter whose x coordinate is x, for a cubic bezier
running from (0, 0) to (1, 1) with control points x1 and x2.

```foundation
fn BezierParameter(x1 f64, x2 f64, x f64) f64
```

#### `BezierSolve`

Returns the eased progress of a CSS-style cubic bezier at time t.

```foundation
fn BezierSolve(x1 f64, y1 f64, x2 f64, y2 f64, t f64) f64
```

#### `BorrowBus`

Wraps a GDBusConnection without taking its reference.

SAFETY: connection must stay alive for each operation on the returned bus.

```foundation
fn BorrowBus(connection *void) Bus
```

#### `BubbleBandHeight`

Height of the band floating window bubbles cover at the top of a page.

```foundation
fn BubbleBandHeight() i32
```

#### `BubblePrepare`

Styles a widget as a bubble of the floating bar.

```foundation
fn BubblePrepare(widget IsWidget) void
```

#### `BubblePriorityPinned`

Priority that keeps a bubble in the row whatever the width.

```foundation
fn BubblePriorityPinned() i32
```

#### `BuildDragLiftIcon`

Builds the card of an item a drag carries: a picture of it with room
for a shadow, in a motion bin.

```foundation
fn BuildDragLiftIcon(item IsWidget) MotionBin
```

#### `BuildHubCard`

Builds a card for the Hub item dictionary or falls back to a text card.

```foundation
fn BuildHubCard(item Variant, $activate fn(String) void) Widget
```

#### `BusCallNoAutoStart`

Returns the call flag that keeps the bus from starting a missing service.

```foundation
fn BusCallNoAutoStart() u32
```

#### `BusErrorAccessDenied`

Makes the error reply name for a refused call.

```foundation
fn BusErrorAccessDenied() String
```

#### `BusErrorFailed`

Makes the error reply name for a failed call.

```foundation
fn BusErrorFailed() String
```

#### `BusErrorUnknownMethod`

Makes the error reply name for an unknown method.

```foundation
fn BusErrorUnknownMethod() String
```

#### `BusMatchArgumentNamespace`

Returns the signal flag that matches the first argument as a bus name
namespace instead of a whole name.

```foundation
fn BusMatchArgumentNamespace() u32
```

#### `CachedTask`

Declares a worker task whose bytes another app may already have
computed: with sinty-compute, the bytes stored under the id and key are
reused, otherwise work makes them. The main thread then applies them.

```foundation
fn CachedTask<A, W transferable StartupBytesWork<W>>(id String, category StartupCategory, key String, $work W, $apply fn(&A, StartupContext, Bytes) Result<void, StartupError>) StartupStep<A>
```

#### `CalendarDaysInMonth`

Returns how many days a month has.

```foundation
fn CalendarDaysInMonth(year i32, month i32) i32
```

#### `CalendarFirstWeekday`

Returns the first day of the week for the time locale: 1 for Monday,
7 for Sunday.

```foundation
fn CalendarFirstWeekday() i32
```

#### `CalendarNavPickerFrom`

Returns the picker whose root box is at a pointer.

SAFETY: the pointer must be a box made by NewCalendarNavPicker.

```foundation
fn CalendarNavPickerFrom(pointer *void) CalendarNavPicker
```

#### `CalendarWeekdayLabel`

Returns the name of the weekday shown in a column of a month grid.

```foundation
fn CalendarWeekdayLabel(column i32, abbreviated bool) String
```

#### `CalendarWeekdayName`

Returns the name of a weekday, 1 for Monday to 7 for Sunday.

```foundation
fn CalendarWeekdayName(weekday i32, abbreviated bool) String
```

#### `CallCancellable`

Calls a bus method and allows the caller to cancel it before the timeout.

```foundation
fn CallCancellable(bus Bus, name String, path String, iface String, method String, parameters Variant, flags u32, limit i32, cancel Cancellable, $done fn(Option<Variant>, String) void) void
```

#### `CallCapability`

Calls a method of the app that answers an interface, starting the app
first when it is not running. The handler gets the reply, or nothing and
the reason.

```foundation
fn CallCapability(named String, method String, parameters Variant, $done fn(Option<Variant>, String) void) void
```

#### `CallCapabilityAndForget`

Calls a method of the app that answers an interface and reports only
failures, as warnings.

```foundation
fn CallCapabilityAndForget(named String, method String, parameters Variant) void
```

#### `CallCapabilitySync`

Calls a method of the app that answers an interface and waits for the
reply, starting the app first when it is not running.

```foundation
fn CallCapabilitySync(named String, method String, parameters Variant) Result<Variant, String>
```

#### `CallOf`

Returns the D-Bus call that came with a message from ExportCalls.

```foundation
fn CallOf(item Object) Call
```

#### `CancelCapturedCommand`

Cancels the pending capture on an object without delivering stale output.

SAFETY: owner must be a live GObject.

```foundation
fn CancelCapturedCommand(owner *void) void
```

#### `CancelMotion`

Stops the animation running on a property of an object.

```foundation
fn CancelMotion<T Animatable>(target T, property String) void
```

#### `CapabilityAvailable`

Tells whether an installed app answers an interface.

```foundation
fn CapabilityAvailable(named String) bool
```

#### `CapabilityProvider`

Finds the installed app that answers an interface. The user's
capability files come first, then the system's in their order.

```foundation
fn CapabilityProvider(named String) Option<ContractProvider>
```

#### `CaptureWidget`

Renders a mapped widget into a PNG file and tells whether it worked.

```foundation
fn CaptureWidget(widget Widget, path String) bool
```

#### `CaptureWidgetTexture`

Renders a mapped widget as it shows now, at its own size, or none when
it has no size, no renderer or is not mapped.

```foundation
fn CaptureWidgetTexture(widget Widget) Option<Texture>
```

#### `CarouselFrom`

Wraps a carousel made by NewCarousel.

```foundation
fn CarouselFrom(pointer *void) Carousel
```

#### `Cascade`

Reveals widgets one after the other with a stagger.

```foundation
fn Cascade(widgets [Widget], preset Preset, step u32, cap u32) AnimationGroup
```

#### `CeilToInt`

Rounds a number up to the next integer, clamped to the i32 range.

```foundation
fn CeilToInt(value f64) i32
```

#### `ChangeOrganization`

Enrolls with a server, code and device name or leaves the organization.

```foundation
fn ChangeOrganization(bus Bus, enroll bool, server String, code String, name String, $done fn(bool, String) void) void
```

#### `ChildTransformOf`

Returns the transform of a child, creating it on first use.

```foundation
fn ChildTransformOf(child IsWidget) ChildTransform
```

#### `ChipId`

Returns the id of the chip that came with an event.

```foundation
fn ChipId(item Object) String
```

#### `ChoiceButtonFrom`

Wraps a button made by NewChoiceButton.

```foundation
fn ChoiceButtonFrom(pointer *void) ChoiceButton
```

#### `ChooseOpenFile`

Asks for a file to open and posts code with the chosen gio.File.

Nothing is posted when the person cancels.

```foundation
fn ChooseOpenFile(window IsWindow, title String, filterName String, suffix String, emitter Emitter, code u64) void
```

#### `ChooseSaveFile`

Asks where to save a file and posts code with the chosen gio.File.

Nothing is posted when the person cancels.

```foundation
fn ChooseSaveFile(window IsWindow, title String, initialName String, emitter Emitter, code u64) void
```

#### `ChooseWatchFace`

Makes a watch face current.

```foundation
fn ChooseWatchFace(face WatchFaceProvider) void
```

#### `CircularProgressFrom`

Wraps a ring made by NewCircularProgress.

```foundation
fn CircularProgressFrom(pointer *void) CircularProgress
```

#### `ClaimWindowStartEdge`

Counts a view claiming the start edge of its window, so the window
stops opening its sidebar drawer from that edge while the claim holds.

```foundation
fn ClaimWindowStartEdge(widget IsWidget, claim bool) bool
```

#### `ClampMaximum`

Returns the widest a clamp lets its child grow.

```foundation
fn ClampMaximum(clamp IsWidget) i32
```

#### `ClearBox`

Removes every child of a box.

```foundation
fn ClearBox(box Box) void
```

#### `ClearThemeOverride`

Drops the forced colour mode.

```foundation
fn ClearThemeOverride() void
```

#### `ClipboardHasOnlyImage`

Tells whether the clipboard holds an image and no text, so that a
paste should bring the image instead.

```foundation
fn ClipboardHasOnlyImage(widget IsWidget) bool
```

#### `CloseCommandInput`

Signals end of input to a child process.

```foundation
fn CloseCommandInput(process CommandProcess) void
```

#### `ColorCss`

Formats a colour for CSS as rgba(r, g, b, a).

```foundation
fn ColorCss(color Color) String
```

#### `ColorFormatFromId`

Returns the format with an identifier, or Hex when none matches.

```foundation
fn ColorFormatFromId(id String) ColorFormat
```

#### `ColorFormatId`

Returns the stable identifier of a format, as stored in settings.

```foundation
fn ColorFormatId(notation ColorFormat) String
```

#### `ColorFormatLabel`

Returns the name of a format as shown to people.

```foundation
fn ColorFormatLabel(notation ColorFormat) String
```

#### `ColorFromHex`

Parses #rgb, #rgba, #rrggbb or #rrggbbaa, with or without the #.

```foundation
fn ColorFromHex(source String) Option<Color>
```

#### `ColorHex`

Formats a colour as #rrggbb, ignoring alpha.

```foundation
fn ColorHex(color Color) String
```

#### `ColorHexWith`

Formats a colour as #rrggbb, adding the alpha byte when the colour is
translucent or when alpha is asked for.

```foundation
fn ColorHexWith(color Color, alpha bool, upper bool) String
```

#### `ColorPickerButtonFrom`

Wraps a button made by NewColorPickerButton.

```foundation
fn ColorPickerButtonFrom(pointer *void) ColorPickerButton
```

#### `ColorSchemePreviewFrom`

Reconstructs a ColorSchemePreview handle from its widget pointer.

SAFETY: pointer must be a widget created by NewColorSchemePreview.

```foundation
fn ColorSchemePreviewFrom(pointer *void) ColorSchemePreview
```

#### `ColorSchemeRowFrom`

Reconstructs a ColorSchemeRow handle from its list row pointer.

SAFETY: pointer must be a list row created by NewColorSchemeRow.

```foundation
fn ColorSchemeRowFrom(pointer *void) ColorSchemeRow
```

#### `ColorSwatchFrom`

Wraps a swatch made by NewColorSwatch.

```foundation
fn ColorSwatchFrom(pointer *void) ColorSwatch
```

#### `ColorValue`

Converts a #rrggbb colour to a 0xRRGGBB number.

```foundation
fn ColorValue(hex String) u32
```

#### `ColumnBrowserFrom`

Wraps a browser made by NewColumnBrowser.

```foundation
fn ColumnBrowserFrom(pointer *void) ColumnBrowser
```

#### `ColumnBrowserPaneFrom`

Wraps a column made by NewColumnBrowserPane.

```foundation
fn ColumnBrowserPaneFrom(pointer *void) ColumnBrowserPane
```

#### `CommandFlagsCapture`

Captures the standard output and error of the program.

```foundation
fn CommandFlagsCapture() u32
```

#### `CommandFlagsQuiet`

Hides the output of the program.

```foundation
fn CommandFlagsQuiet() u32
```

#### `CommandLineArguments`

Reads the arguments of a command line forwarded by another instance.

```foundation
fn CommandLineArguments(item Object) List
```

#### `CommandLineDirectory`

Reads the working directory of a forwarded command line.

```foundation
fn CommandLineDirectory(item Object) String
```

#### `CommandPaletteFrom`

Wraps a palette made by NewCommandPalette.

```foundation
fn CommandPaletteFrom(pointer *void) CommandPalette
```

#### `CommandProcessFrom`

Holds an extra reference to an existing pipe command.
SAFETY: pointer must be a live process returned by StartPipeCommand.

```foundation
fn CommandProcessFrom(pointer *void) CommandProcess
```

#### `ComputeAvailable`

Tells whether sinty-compute is installed.

```foundation
fn ComputeAvailable() bool
```

#### `ComputeKey`

Derives a cache key from a kind and the bytes that identify the input.

```foundation
fn ComputeKey(kind String, data Bytes) own Bytes
```

#### `ComputePrimaryColor`

Finds the most vibrant pixel of an image and returns it as a CSS hex
string, "#555555" when every pixel is muted and "#3584e4" when the image
cannot be loaded.

```foundation
fn ComputePrimaryColor(path String) String
```

#### `Conceal`

Fades a widget out; a motion bin around it also slides or shrinks it
with the preset.

```foundation
fn Conceal(widget IsWidget, preset Preset, delay u32) AnimationGroup
```

#### `ConfigureWatchFace`

Updates a native view after a setting changes.

```foundation
fn ConfigureWatchFace(widget Widget, face WatchFaceProvider) void
```

#### `ConfirmDialogFrom`

Wraps a dialog made by NewConfirmDialog.

```foundation
fn ConfirmDialogFrom(pointer *void) ConfirmDialog
```

#### `ConflictedCopyBody`

Returns the body of a copy kept when two edits of a note cannot be
merged: the first line is marked as a conflicted copy.

```foundation
fn ConflictedCopyBody(content String) String
```

#### `ConicGradient`

Paints a gradient around a centre, rotated by an angle in degrees.

```foundation
fn ConicGradient(snapshot Snapshot, x f64, y f64, radius f64, angle f64, stops Vec<ColorStop>) void
```

#### `ConnectActionStateChanged`

Runs handler with the name and new state of an action whose state changed.

```foundation
fn ConnectActionStateChanged(group IsActionGroup, $handler fn(String, Variant) void) u64
```

#### `ConnectMenuChanged`

Observes changes to a menu until the caller disconnects the handler.

```foundation
fn ConnectMenuChanged(model MenuModel, $changed fn(MenuModel) void) u64
```

#### `ConnectObjectEvent`

Adds a handler run when EmitObjectEvent runs with the key, and returns
an id for DisconnectObjectEvent.

SAFETY: the pointer must be a live GObject.

```foundation
fn ConnectObjectEvent(instance *void, key String, $handler fn() void) i32
```

#### `ConnectObjectPointer`

Adds a handler that gets a pointer when EmitObjectPointer runs with the
key, and returns an id for DisconnectObjectEvent.

SAFETY: the pointer must be a live GObject.

```foundation
fn ConnectObjectPointer(instance *void, key String, $handler fn(*void) void) i32
```

#### `ConnectObjectText`

Adds a handler that gets text when EmitObjectText runs with the key, and
returns an id for DisconnectObjectEvent.

SAFETY: the pointer must be a live GObject.

```foundation
fn ConnectObjectText(instance *void, key String, $handler fn(String) void) i32
```

#### `ConnectObjectVariant`

Adds a handler that gets a variant when EmitObjectVariant runs with the
key, and returns an id for DisconnectObjectEvent.

SAFETY: the pointer must be a live GObject.

```foundation
fn ConnectObjectVariant(instance *void, key String, $handler fn(Variant) void) i32
```

#### `ConnectThemeModeChanged`

Runs a handler whenever the colour mode may have changed, until the
returned id goes to DisconnectThemeModeChanged.

```foundation
fn ConnectThemeModeChanged($handler fn() void) i32
```

#### `ContainBounds`

Returns the largest rectangle of a content aspect that fits a size,
centred in it.

```foundation
fn ContainBounds(width f64, height f64, contentWidth f64, contentHeight f64) Bounds
```

#### `ContentBinFloor`

Floor under which a content bin clips its child instead of forcing the
window wider.

```foundation
fn ContentBinFloor() i32
```

#### `ContentTypeIcon`

Returns the themed icon of a content type, or the generic text icon when
the type is unknown.

```foundation
fn ContentTypeIcon(kind String) Icon
```

#### `ContextMenuFrom`

Returns the context menu whose popover is at a pointer.
SAFETY: the pointer must be a live popover created by NewContextMenu.

```foundation
fn ContextMenuFrom(pointer *void) ContextMenu
```

#### `ContextRibbonOf`

Returns the ribbon a widget is, if it was made by NewContextRibbon.

```foundation
fn ContextRibbonOf(widget IsWidget) Option<ContextRibbon>
```

#### `ContractCalendar`

The interface of apps that keep a calendar.

```foundation
fn ContractCalendar() String
```

#### `ContractCollab`

The interface of apps that share documents for editing together.

```foundation
fn ContractCollab() String
```

#### `ContractColors`

The interface of apps that pick colours.

```foundation
fn ContractColors() String
```

#### `ContractMail`

The interface of apps that send mail.

```foundation
fn ContractMail() String
```

#### `ContractMaps`

The interface of apps that show places on a map.

```foundation
fn ContractMaps() String
```

#### `ContractMessages`

The interface of apps that send messages.

```foundation
fn ContractMessages() String
```

#### `ContractNotes`

The interface of apps that keep notes.

```foundation
fn ContractNotes() String
```

#### `ContractProviderFromFile`

Reads a provider from a capability file; files that do not name a
valid interface, bus name and object path give nothing.

```foundation
fn ContractProviderFromFile(path String) Option<ContractProvider>
```

#### `ContractSpreadsheet`

The interface of apps that edit spreadsheets.

```foundation
fn ContractSpreadsheet() String
```

#### `ContractTasks`

The interface of apps that keep tasks.

```foundation
fn ContractTasks() String
```

#### `ContractTranslate`

The interface of apps that translate text for people.

```foundation
fn ContractTranslate() String
```

#### `ContractTranslation`

The interface of services that translate text for other apps.

```foundation
fn ContractTranslation() String
```

#### `ContractWeather`

The interface of apps that report the weather.

```foundation
fn ContractWeather() String
```

#### `ContrastForegroundFor`

Returns white or the dark accent text colour, whichever reads better
on a background; white wins from a ratio of 3.

```foundation
fn ContrastForegroundFor(background String) String
```

#### `ContrastRatio`

Returns the WCAG contrast ratio of two colours, from 1 to 21.

```foundation
fn ContrastRatio(first Color, second Color) f64
```

#### `CopyNativeBytes`

Copies the contents of a GBytes value, with zero meaning no size limit.

```foundation
fn CopyNativeBytes(value NativeBytes, limit u64) Option<own Bytes>
```

#### `CopyText`

Copies text to the clipboard of a widget's display.

```foundation
fn CopyText(widget IsWidget, value String) void
```

#### `CopyTextToDisplay`

Copies text to the clipboard of the default display, for code with no
widget at hand.

```foundation
fn CopyTextToDisplay(value String) void
```

#### `Cosine`

Returns the cosine of an angle in radians.

```foundation
fn Cosine(value f64) f64
```

#### `CreateAppMenuPopover`

Creates a popover with the menu bar of an application, if it has one.

```foundation
fn CreateAppMenuPopover(application Application) Option<PopoverMenu>
```

#### `Crossfade`

Fades one widget out and another in; the first is hidden at the end.

```foundation
fn Crossfade(from IsWidget, to IsWidget) AnimationGroup
```

#### `CurrentAccent`

Returns the accent colour the desktop uses now.

```foundation
fn CurrentAccent() Color
```

#### `CurrentAccentForeground`

Returns the text colour drawn over the current accent.

```foundation
fn CurrentAccentForeground() Color
```

#### `CurrentAccentForegroundHex`

Returns the text colour drawn over the current accent as #rrggbb.

```foundation
fn CurrentAccentForegroundHex() String
```

#### `CurrentAccentHex`

Returns the accent colour the desktop uses now as #rrggbb.

```foundation
fn CurrentAccentHex() String
```

#### `CurrentEnvironment`

Lists the environment of this process as NAME=value entries.

```foundation
fn CurrentEnvironment() List
```

#### `CurrentGlassTuning`

Reads the glass tuning; without the desktop schema every value is 0.5.

```foundation
fn CurrentGlassTuning() GlassTuning
```

#### `CurrentWatchFace`

Returns the selected face, falling back to Meridian for a missing provider.

```foundation
fn CurrentWatchFace(faces Vec<WatchFaceProvider>) String
```

#### `CurveCss`

Returns a curve as a CSS timing function.

```foundation
fn CurveCss(curve Curve) String
```

#### `CurveCssName`

Returns the CSS name of a curve, as in --motion-curve-enter.

```foundation
fn CurveCssName(curve Curve) String
```

#### `CurveEase`

Returns the eased progress of a curve at a linear progress t.

```foundation
fn CurveEase(curve Curve, t f64) f64
```

#### `CurvePoints`

Returns the bezier control points of a curve.

```foundation
fn CurvePoints(curve Curve) CurveControl
```

#### `CustomWidgetOf`

Wraps a widget made by NewCustomWidget, such as a child found by walking
the tree, to change its closures.

```foundation
fn CustomWidgetOf(widget IsWidget) CustomWidget
```

#### `DaemonRunning`

Tells whether a program started with StartDaemon is still running.

SAFETY: owner must be a live GObject.

```foundation
fn DaemonRunning(owner *void, key String) bool
```

#### `DataGridViewFrom`

Wraps a grid made by NewDataGridView.

```foundation
fn DataGridViewFrom(pointer *void) DataGridView
```

#### `DataListViewFrom`

Wraps a table made by NewDataListView.

```foundation
fn DataListViewFrom(pointer *void) DataListView
```

#### `DecorationLayout`

Returns the window button layout, such as ":minimize,maximize,close":
the desktop preference first, then the toolkit setting.

```foundation
fn DecorationLayout() String
```

#### `DefaultAppForType`

Returns the default application for a content type, or nothing.

```foundation
fn DefaultAppForType(mime String) Option<DesktopApp>
```

#### `DefaultApplication`

Returns the application of the process, if one is registered.

```foundation
fn DefaultApplication() Option<Application>
```

#### `DefaultAssetLibrary`

Returns the library every app of the process shares. Main thread only.

```foundation
fn DefaultAssetLibrary() AssetLibrary
```

#### `DefaultAssetLibraryPath`

Returns the library file: SINGULARITY_ASSET_LIBRARY when set, otherwise
singularity/library/assets.json in the user data folder.

```foundation
fn DefaultAssetLibraryPath() String
```

#### `DefaultNoteStore`

Returns the store of the notes folder shared by the whole process, made
on first use: older notes imported, every note read and the folder
watched. Main thread only.

```foundation
fn DefaultNoteStore() NoteStore
```

#### `DefaultNotesDir`

Returns the notes folder: SINGULARITY_NOTES_DIR when set, otherwise
singularity/notes in the user data folder.

```foundation
fn DefaultNotesDir() String
```

#### `DefaultSpellChecker`

Returns the checker for the languages chosen in the desktop settings,
or the languages of the session when none is chosen.

```foundation
fn DefaultSpellChecker() SpellChecker
```

#### `DescribedAppArea`

Returns the area of an app whose described settings carry the profile
flag, or nothing when the app describes none.

```foundation
fn DescribedAppArea(appId String, label String, iconName String) Option<ProfileArea>
```

#### `DescribedApps`

Returns the ids of the apps that describe their settings, each once,
the user folder first.

```foundation
fn DescribedApps() List
```

#### `DesktopAppForExecutable`

Finds the installed app for an executable name: the app whose desktop
id is that name, then the first app whose command runs it.

```foundation
fn DesktopAppForExecutable(name String) Option<DesktopApp>
```

#### `DesktopAppForFile`

Finds the app whose desktop file is at a path.

```foundation
fn DesktopAppForFile(path String) Option<DesktopApp>
```

#### `DesktopAppForId`

Finds the installed app with a desktop id such as
"org.example.App.desktop"; names come as the desktop shows them.

```foundation
fn DesktopAppForId(id String) Option<DesktopApp>
```

#### `DesktopAppForProcess`

Finds the app a process belongs to: the desktop file its launcher
recorded in its environment, then the app for its program name.

```foundation
fn DesktopAppForProcess(pid i32) Option<DesktopApp>
```

#### `DesktopAppInstalled`

Tells whether an application with this id, without .desktop, is
installed.

```foundation
fn DesktopAppInstalled(appId String) bool
```

#### `DesktopApps`

Lists the installed applications with a desktop id, in the order the
system reports them.

```foundation
fn DesktopApps() Vec<DesktopApp>
```

#### `DetailPaneFrom`

Wraps a detail pane found by walking the tree.

```foundation
fn DetailPaneFrom(widget IsWidget) DetailPane
```

#### `DeviceScale`

Returns the scale of the surface a widget draws on, such as 2 on a
HiDPI output, or its integer scale factor before it is shown.

```foundation
fn DeviceScale(widget IsWidget) f64
```

#### `DeviceUseWatchFrom`

Returns the watch whose state object is at a pointer.

SAFETY: the pointer must be the state of a live watch.

```foundation
fn DeviceUseWatchFrom(pointer *void) DeviceUseWatch
```

#### `DisconnectObjectEvent`

Removes a handler added with ConnectObjectEvent and frees it.

SAFETY: the pointer must be a live GObject.

```foundation
fn DisconnectObjectEvent(instance *void, key String, id i32) void
```

#### `DisconnectObjectPointer`

Removes a handler added with ConnectObjectPointer and frees it.

SAFETY: the pointer must be a live GObject.

```foundation
fn DisconnectObjectPointer(instance *void, key String, id i32) void
```

#### `DisconnectObjectText`

Removes a handler added with ConnectObjectText and frees it.

SAFETY: the pointer must be a live GObject.

```foundation
fn DisconnectObjectText(instance *void, key String, id i32) void
```

#### `DisconnectObjectVariant`

Removes a handler added with ConnectObjectVariant and frees it.

SAFETY: the pointer must be a live GObject.

```foundation
fn DisconnectObjectVariant(instance *void, key String, id i32) void
```

#### `DisconnectThemeModeChanged`

Stops a handler added with ConnectThemeModeChanged.

```foundation
fn DisconnectThemeModeChanged(id i32) void
```

#### `DispatchWork`

Cancels work with its widget and applies the result on the main thread.

```foundation
fn DispatchWork(&queue Async<u8>, owner Widget, qos Qos, $work transferable fn(Cancellation) Option<transferable fn() void>) void
```

#### `DragLiftDimOpacity`

Returns the opacity an item keeps in place while it is dragged.

```foundation
fn DragLiftDimOpacity() f64
```

#### `DragLiftScale`

Returns how much a dragged item grows as it lifts.

```foundation
fn DragLiftScale() f64
```

#### `DragLiftShadowRoom`

Returns the room around a drag icon for its shadow.

```foundation
fn DragLiftShadowRoom() i32
```

#### `DrawnNumbersOf`

Animates the numbers a custom drawn widget keeps with SetObjectNumber.

```foundation
fn DrawnNumbersOf(widget IsWidget) DrawnNumbers
```

#### `DriveConditionParse`

Reads the condition text the service reports.

```foundation
fn DriveConditionParse(value String) DriveCondition
```

#### `DriveHealthAll`

Lists every drive the health service knows.

```foundation
fn DriveHealthAll($done fn(Option<Vec<DriveHealth>>, String) void) void
```

#### `DriveHealthBusName`

Returns the bus name of the disk health service.

```foundation
fn DriveHealthBusName() String
```

#### `DriveHealthExplain`

Explains every reason behind the condition, one per line.

```foundation
fn DriveHealthExplain(health DriveHealth) String
```

#### `DriveHealthFrom`

Reads one drive record from a variant.

```foundation
fn DriveHealthFrom(value Variant) Option<DriveHealth>
```

#### `DriveHealthIcon`

Returns the icon that marks the condition.

```foundation
fn DriveHealthIcon(health DriveHealth) String
```

#### `DriveHealthInterface`

Returns the interface of the disk health service.

```foundation
fn DriveHealthInterface() String
```

#### `DriveHealthLookup`

Asks the health of one device; nothing when it is not known.

```foundation
fn DriveHealthLookup(device String, $done fn(Option<DriveHealth>, String) void) void
```

#### `DriveHealthMonitorNew`

Starts following the health service.

```foundation
fn DriveHealthMonitorNew($changed fn(String, DriveCondition, List, bool) void) DriveHealthMonitor
```

#### `DriveHealthMonitorStop`

Stops following the health service.

```foundation
fn DriveHealthMonitorStop(monitor DriveHealthMonitor) void
```

#### `DriveHealthObjectPath`

Returns the object path of the disk health service.

```foundation
fn DriveHealthObjectPath() String
```

#### `DriveHealthReasonText`

Explains one reason code.

```foundation
fn DriveHealthReasonText(reason String) String
```

#### `DriveHealthServiceRunning`

Tells whether the health service owns its name on the system bus.

```foundation
fn DriveHealthServiceRunning($done fn(bool) void) void
```

#### `DriveHealthSummary`

Describes the condition in one line.

```foundation
fn DriveHealthSummary(health DriveHealth) String
```

#### `DriveHealthTroubled`

Tells whether the drive is worn or failing.

```foundation
fn DriveHealthTroubled(health DriveHealth) bool
```

#### `DurationCssName`

Returns the CSS name of a duration, as in --motion-duration-medium.

```foundation
fn DurationCssName(duration Duration) String
```

#### `DurationExitMs`

Returns the milliseconds of a duration when something leaves.

```foundation
fn DurationExitMs(duration Duration) u32
```

#### `DurationMs`

Returns the milliseconds of a duration.

```foundation
fn DurationMs(duration Duration) u32
```

#### `EdgeSwipeFrom`

Wraps a swipe kept by its gesture pointer.

```foundation
fn EdgeSwipeFrom(drag *void) EdgeSwipe
```

#### `EdgeSwipePointer`

Returns the gesture behind the swipe, to keep it on a widget.

```foundation
fn EdgeSwipePointer(swipe EdgeSwipe) *void
```

#### `EmailRowFrom`

Reconstructs an EmailRow handle from its list row pointer.

SAFETY: pointer must be a list row created by NewEmailRow.

```foundation
fn EmailRowFrom(pointer *void) EmailRow
```

#### `EmitObjectEvent`

Runs the handlers added with OnObjectEvent for a key.

SAFETY: the pointer must be a live GObject.

```foundation
fn EmitObjectEvent(instance *void, key String) void
```

#### `EmitObjectNumber`

Runs the number handlers added with OnObjectNumber for a key.

SAFETY: the pointer must be a live GObject.

```foundation
fn EmitObjectNumber(instance *void, key String, value f64) void
```

#### `EmitObjectPointer`

Runs the pointer handlers added with OnObjectPointer for a key.

SAFETY: the pointer must be a live GObject.

```foundation
fn EmitObjectPointer(instance *void, key String, value *void) void
```

#### `EmitObjectText`

Runs the text handlers added with OnObjectText for a key.

SAFETY: the pointer must be a live GObject.

```foundation
fn EmitObjectText(instance *void, key String, value String) void
```

#### `EmitObjectVariant`

Runs the handlers added with ConnectObjectVariant for a key.

SAFETY: the pointer must be a live GObject.

```foundation
fn EmitObjectVariant(instance *void, key String, value Variant) void
```

#### `EnterBackgroundWork`

Lowers the calling thread now; Finish restores it.

```foundation
fn EnterBackgroundWork() BackgroundWork
```

#### `EnterPopover`

Fades a popover in and grows its content from its anchor.

```foundation
fn EnterPopover(popover Popover) void
```

#### `EnterScale`

Returns the scale something enters from.

```foundation
fn EnterScale() f64
```

#### `EntryRowFrom`

Returns the entry row whose list row is at a pointer.

SAFETY: the pointer must be a row made by NewEntryRow.

```foundation
fn EntryRowFrom(pointer *void) EntryRow
```

#### `EvaluateHotCorner`

Decides which hot corner a pointer at x hints at on an output of width
w, and whether it pushed far enough into the edge to arm it. lastX is
the previous position, or a negative number when unknown.

```foundation
fn EvaluateHotCorner(w i32, x f64, lastX f64, cornerSize i32, edgeTrigger i32, leftEnabled bool, rightEnabled bool, leftCorner i32, rightCorner i32) HotCornerHit
```

#### `ExcludePageTransition`

Keeps page motion off a stack.

```foundation
fn ExcludePageTransition(stack Stack) void
```

#### `ExcludePopoverMotion`

Keeps the entrance motion off a popover.

```foundation
fn ExcludePopoverMotion(popover Popover) void
```

#### `ExitFactor`

Returns how much shorter an exit is than an entrance.

```foundation
fn ExitFactor() f64
```

#### `ExitScale`

Returns the scale something leaves to.

```foundation
fn ExitScale() f64
```

#### `ExpanderRowFrom`

Returns the expander row whose list row is at a pointer.

SAFETY: the pointer must be a list row made by NewExpanderRow.

```foundation
fn ExpanderRowFrom(pointer *void) ExpanderRow
```

#### `Exponential`

Returns e raised to a power.

```foundation
fn Exponential(value f64) f64
```

#### `ExportAppAgent`

Serves the system agent at the application path. Every call reaches
the loop as code; read it with AgentCallOf.

```foundation
fn ExportAppAgent(application Application, emitter Emitter, code u64) Result<own Export, String>
```

#### `ExportCalls`

Exports an object implementing one interface of an introspection
document. Every call reaches the application loop as code, with the
call as the event item; read it with CallOf and reply from the loop.

```foundation
fn ExportCalls(bus Bus, path String, xml String, iface String, emitter Emitter, code u64) Result<own Export, String>
```

#### `ExportMigration`

Serves dev.sinty.Migration1 at the object path of an application.
Every call reaches the loop as code; hand it to MigrationService.

```foundation
fn ExportMigration(application Application, emitter Emitter, code u64) Result<own MigrationExport, String>
```

#### `ExportMotionDebugIfRequested`

Exports dev.sinty.MotionDebug on the session bus once, when
SINGULARITY_MOTION_DEBUG is 1, so tests can drive the motion clock and
capture windows.

```foundation
fn ExportMotionDebugIfRequested() void
```

#### `ExportSearchProvider`

Serves the desktop search at the application path plus
"/SearchProvider". Every call reaches the loop as code; read it with
SearchCallOf and answer with the Reply functions.

```foundation
fn ExportSearchProvider(application Application, emitter Emitter, code u64) Result<own Export, String>
```

#### `ExportStartupBoot`

Exports the start-up state of an application as dev.sinty.Startup1 at
its object path: the plan kind, the state, the report, and a Milestone
signal for every milestone reached. The export lasts until dropped.

```foundation
fn ExportStartupBoot(app Application, bus Bus, path String) Result<own Export, String>
```

#### `ExternalWatchFace`

Constructs a view owned by a provider from a watch face manifest.

```foundation
fn ExternalWatchFace(id String) Option<Widget>
```

#### `ExtractPrimaryColor`

Returns the dominant colour of an image as a CSS hex string, from memory,
the accent-colors cache file or a new computation.

```foundation
fn ExtractPrimaryColor(path String) String
```

#### `FailIntent`

Answers an intent with a failure the system agent shows.

```foundation
fn FailIntent(call AgentCall, failure IntentFailure, message String) void
```

#### `FailUnknownIntent`

Answers an unknown intent.

```foundation
fn FailUnknownIntent(call AgentCall) void
```

#### `FileEventArrived`

Tells whether an event created or brought a file into the folder.

```foundation
fn FileEventArrived(event FileEvent) bool
```

#### `FileExists`

Tells whether a path exists.

```foundation
fn FileExists(path String) bool
```

#### `FileHistoryEnabled`

Tells whether the desktop keeps a history of opened files, so apps
and the dock may list recent documents. Unknown means yes.

```foundation
fn FileHistoryEnabled() bool
```

#### `FileStem`

Returns a file name without its last extension.

```foundation
fn FileStem(name String) String
```

#### `FillCheckerboard`

Fills the current path with a light checkerboard of 8 pixel cells, the
backdrop for translucent colours, and clears the path.

```foundation
fn FillCheckerboard(canvas Canvas, width f64, height f64) void
```

#### `FindApp`

Finds an installed application by id, with or without .desktop, also
among the desktop files of the user that the menu has not indexed yet.

```foundation
fn FindApp(appId String) Option<AppInfo>
```

#### `FindData`

Finds a data file below the XDG data directories.

Returns an empty String when no directory has it.

```foundation
fn FindData(relative String) String
```

#### `FindFreeCell`

Walks down then right from a cell, one grid step at a time, until taken
reports a free cell; a column that passes bottom wraps to originY.

```foundation
fn FindFreeCell(start GridCell, originY i32, grid i32, bottom i32, taken fn(i32, i32) bool) GridCell
```

#### `FindOneTimeCode`

Finds the one-time code in a message: the candidate closest to a code
keyword, or a web OTP line bound to a domain. Title and sender help name
the service and may be empty.

```foundation
fn FindOneTimeCode(title String, body String, sender String) Option<OneTimeCode>
```

#### `FindThemeDirectory`

Returns the folder of an installed theme that ships a Singularity
style sheet, or an empty text.

```foundation
fn FindThemeDirectory(name String) String
```

#### `FinishSnapshotCrossfades`

Ends every running crossfade at once.

```foundation
fn FinishSnapshotCrossfades() void
```

#### `FlashScreen`

Shows a full-screen white flash over every window, as a screenshot
does, and closes it after 350 ms.

```foundation
fn FlashScreen() void
```

#### `FloatOf`

Converts a 64-bit integer to a float.

```foundation
fn FloatOf(value i64) f64
```

#### `FloatOfInt`

Converts a 32-bit integer to a float.

```foundation
fn FloatOfInt(value i32) f64
```

#### `FloatOfUnsigned`

Converts an unsigned 32-bit integer to a float.

```foundation
fn FloatOfUnsigned(value u32) f64
```

#### `FocusIsCancel`

Tells whether a widget is marked as the cancel one.

```foundation
fn FocusIsCancel(widget IsWidget) bool
```

#### `FocusIsCovered`

Tells whether something drawn over an overlay covers the centre of a
widget, seen from a root widget.

```foundation
fn FocusIsCovered(widget IsWidget, root IsWidget) bool
```

#### `FocusIsPrimary`

Tells whether a widget is marked primary or is a suggested action.

```foundation
fn FocusIsPrimary(widget IsWidget) bool
```

#### `FocusKey`

Returns the focus key of a widget, if it has one.

```foundation
fn FocusKey(widget IsWidget) Option<String>
```

#### `FocusPathOf`

Returns the child index of each step from root down to target.

```foundation
fn FocusPathOf(target IsWidget, root IsWidget) Vec<i32>
```

#### `FocusRetarget`

Asks the window of a widget to move its focus to the widget with a key.

```foundation
fn FocusRetarget(widget IsWidget, key String) void
```

#### `FocusRingInterpolate`

```foundation
fn FocusRingInterpolate(from ringRect, to ringRect, t f64) ringRect
```

#### `FocusRingTarget`

Returns the widget the ring goes around for a focused widget: a target
set with SetFocusRingTarget, or the entry that holds a focused text.

```foundation
fn FocusRingTarget(focus IsWidget) Widget
```

#### `FocusSetCancel`

Marks a widget as the one that cancels its surface.

```foundation
fn FocusSetCancel(widget IsWidget, cancel bool) void
```

#### `FocusSetKey`

Tags a widget with the focus key windows use to find it again; an
empty key removes the tag.

```foundation
fn FocusSetKey(widget IsWidget, key Option<String>) void
```

#### `FocusSetPrimary`

Marks a widget as the one a window focuses first.

```foundation
fn FocusSetPrimary(widget IsWidget, primary bool) void
```

#### `FoldAngleProperty`

Returns the D-Bus property with the hinge angle.

```foundation
fn FoldAngleProperty() String
```

#### `FoldCatalogEnv`

Returns the environment variable naming a fold catalog to use instead
of the installed ones.

```foundation
fn FoldCatalogEnv() String
```

#### `FoldClosedBelow`

Returns the hinge angle below which the device counts as closed.

```foundation
fn FoldClosedBelow() f64
```

#### `FoldDefault`

Returns the shared fold tracker, loading the description on first use.

```foundation
fn FoldDefault() Fold
```

#### `FoldDescriptionForConvertible`

Returns the description used for a convertible laptop without a
catalog entry.

```foundation
fn FoldDescriptionForConvertible() FoldDescription
```

#### `FoldDescriptionPick`

Picks the catalog entry for the running device from its device-tree
compatibles, its DMI product name or its model; a single entry without
match rules always applies.

```foundation
fn FoldDescriptionPick(catalog String, compatibles List, product String, model String) Option<FoldDescription>
```

#### `FoldFlatFrom`

Returns the hinge angle from which the device counts as flat.

```foundation
fn FoldFlatFrom() f64
```

#### `FoldHingeOffset`

Returns where a vertical hinge crosses a widget, from its left edge, when
the widget fills a maximized window on the inner screen of a half-open
foldable.

```foundation
fn FoldHingeOffset(widget IsWidget) Option<i32>
```

#### `FoldIsBuiltin`

Tells whether a connector names a built-in panel.

```foundation
fn FoldIsBuiltin(connector String) bool
```

#### `FoldIsConvertibleChassis`

Tells whether a DMI chassis type is a convertible or a detachable.

```foundation
fn FoldIsConvertibleChassis(chassisType String) bool
```

#### `FoldLoadDescription`

Finds the description of the running device: from the catalog named by
SINTY_FOLD_CATALOG, or from /etc/sinty/fold.json and the installed
singularity/folds.json files, or from a convertible chassis type.

```foundation
fn FoldLoadDescription() Option<FoldDescription>
```

#### `FoldModelMatches`

Tells whether a model name is a catalog model name, whole: Flip7 FE
matches Flip7, Flip70 does not.

```foundation
fn FoldModelMatches(model String, wanted String) bool
```

#### `FoldMonitorHeight`

Returns the height of a monitor in device pixels.

```foundation
fn FoldMonitorHeight(monitor Monitor) i32
```

#### `FoldMonitorWidth`

Returns the width of a monitor in device pixels.

```foundation
fn FoldMonitorWidth(monitor Monitor) i32
```

#### `FoldPostureFor`

Returns the posture for a lid state, a hinge angle in degrees, negative
when unknown, and the tablet mode switch.

```foundation
fn FoldPostureFor(lidClosed bool, hingeAngle f64, tabletMode bool) FoldPosture
```

#### `FoldPostureId`

Returns the id of a posture, such as half-open.

```foundation
fn FoldPostureId(posture FoldPosture) String
```

#### `FoldPostureIsOpen`

Tells whether a posture shows the inner screen.

```foundation
fn FoldPostureIsOpen(posture FoldPosture) bool
```

#### `FoldPostureIsTablet`

Tells whether a posture is used as a tablet.

```foundation
fn FoldPostureIsTablet(posture FoldPosture) bool
```

#### `FoldScreenBuiltin`

Returns the connector name that stands for any built-in panel.

```foundation
fn FoldScreenBuiltin() String
```

#### `FoldTabletProperty`

Returns the D-Bus property with the tablet mode switch.

```foundation
fn FoldTabletProperty() String
```

#### `FoldTabletop`

Returns where a horizontal hinge crosses a widget, from its top edge,
when a foldable stands half open like a laptop.

```foundation
fn FoldTabletop(widget IsWidget) Option<i32>
```

#### `FoldTentFrom`

Returns the hinge angle from which the device counts as a tent.

```foundation
fn FoldTentFrom() f64
```

#### `FoldTentUntil`

Returns the hinge angle from which the device counts as folded back.

```foundation
fn FoldTentUntil() f64
```

#### `FolderNames`

Lists the names in a folder, in no particular order.

```foundation
fn FolderNames(path String) List
```

#### `ForegroundColor`

Returns the foreground colour the style gives a widget.

```foundation
fn ForegroundColor(widget IsWidget) Color
```

#### `ForgetAnimation`

Stops and releases the animation kept on an object under a key.

SAFETY: the pointer must be a live GObject.

```foundation
fn ForgetAnimation(instance *void, key String) void
```

#### `ForgetObjectData`

Removes what is stored on an object under a key, running its release.

SAFETY: the pointer must be a live GObject.

```foundation
fn ForgetObjectData(instance *void, key String) void
```

#### `ForgetWatch`

Stops the watch kept on an object under a key.

SAFETY: the instance must be a live GObject.

```foundation
fn ForgetWatch(instance *void, key String) void
```

#### `FormFactorApplyCssClass`

Keeps a form-<id> class on a widget for the form factor of its
monitor, or of a fixed monitor, until the widget is destroyed.

```foundation
fn FormFactorApplyCssClass(widget IsWidget, monitor Option<Monitor>) void
```

#### `FormFactorAt`

Returns the form factor of a monitor, or of the device when none.

```foundation
fn FormFactorAt(monitor Option<Monitor>) FormFactorKind
```

#### `FormFactorAuto`

Returns the preference that picks the form factor from the hardware.

```foundation
fn FormFactorAuto() String
```

#### `FormFactorClassify`

Guesses the kind of a screen from its connector and size in
millimetres.

```foundation
fn FormFactorClassify(connector String, widthMm i32, heightMm i32) FormFactorKind
```

#### `FormFactorClassifyMain`

Guesses the kind of the main screen: only handheld kinds stand, the
rest count as desktop.

```foundation
fn FormFactorClassifyMain(connector String, widthMm i32, heightMm i32) FormFactorKind
```

#### `FormFactorCurrent`

Returns the form factor of the device.

```foundation
fn FormFactorCurrent() FormFactorKind
```

#### `FormFactorDefault`

Returns the shared form factor tracker, reading the environment and
the settings on first use.

```foundation
fn FormFactorDefault() FormFactor
```

#### `FormFactorDetect`

Guesses the kind of a monitor from its connector and size.

```foundation
fn FormFactorDetect(monitor Monitor) FormFactorKind
```

#### `FormFactorEnv`

Returns the environment variable that forces a form factor.

```foundation
fn FormFactorEnv() String
```

#### `FormFactorIsMain`

Tells whether a monitor is the one holding the shell, or whether no
monitor is known.

```foundation
fn FormFactorIsMain(monitor Monitor) bool
```

#### `FormFactorIsProjection`

Tells whether an output description marks a projection.

```foundation
fn FormFactorIsProjection(description String) bool
```

#### `FormFactorIsProjectionMonitor`

Tells whether a monitor is a projection.

```foundation
fn FormFactorIsProjectionMonitor(monitor Monitor) bool
```

#### `FormFactorKey`

Returns the desktop settings key with the chosen form factor.

```foundation
fn FormFactorKey() String
```

#### `FormFactorKindAt`

Returns a kind by its position in declaration order.

```foundation
fn FormFactorKindAt(index i32) FormFactorKind
```

#### `FormFactorKindCount`

Counts the kinds.

```foundation
fn FormFactorKindCount() i32
```

#### `FormFactorKindEquals`

Tells whether two kinds are the same.

```foundation
fn FormFactorKindEquals(first FormFactorKind, second FormFactorKind) bool
```

#### `FormFactorKindId`

Returns the id of a kind, such as phone.

```foundation
fn FormFactorKindId(kind FormFactorKind) String
```

#### `FormFactorKindIsFullScreen`

Tells whether a kind runs every window full screen.

```foundation
fn FormFactorKindIsFullScreen(kind FormFactorKind) bool
```

#### `FormFactorKindIsHandheld`

Tells whether a kind is held in the hand.

```foundation
fn FormFactorKindIsHandheld(kind FormFactorKind) bool
```

#### `FormFactorKindIsTouchFirst`

Tells whether a kind is used mostly by touch.

```foundation
fn FormFactorKindIsTouchFirst(kind FormFactorKind) bool
```

#### `FormFactorKindParse`

Reads a kind id, ignoring case and surrounding spaces.

```foundation
fn FormFactorKindParse(id String) Option<FormFactorKind>
```

#### `FormFactorMainMonitor`

Returns the monitor holding the shell: the one named in the settings,
else the first that is not a projection.

```foundation
fn FormFactorMainMonitor() Option<Monitor>
```

#### `FormFactorMonitorOf`

Returns the monitor a widget's window is on.

```foundation
fn FormFactorMonitorOf(widget IsWidget) Option<Monitor>
```

#### `FormFactorOfWidget`

Returns the form factor of the monitor a widget is on.

```foundation
fn FormFactorOfWidget(widget IsWidget) FormFactorKind
```

#### `FormFactorOutputsEnv`

Returns the environment variable that forces per-output form factors.

```foundation
fn FormFactorOutputsEnv() String
```

#### `FormFactorOutputsKey`

Returns the desktop settings key with the per-output form factors.

```foundation
fn FormFactorOutputsKey() String
```

#### `FormFactorProjectedKind`

Reads the kind a projected output asks for from its description.

```foundation
fn FormFactorProjectedKind(description String) Option<FormFactorKind>
```

#### `FormFactorProjectedMonitorKind`

Reads the kind a projected monitor asks for.

```foundation
fn FormFactorProjectedMonitorKind(monitor Monitor) Option<FormFactorKind>
```

#### `FormFactorProjectionPrefix`

Returns the description prefix of projected outputs.

```foundation
fn FormFactorProjectionPrefix() String
```

#### `FormFactorShellMonitorKey`

Returns the desktop settings key with the monitor that holds the shell.

```foundation
fn FormFactorShellMonitorKey() String
```

#### `FormFactorsSupport`

Tells whether declared form factor ids include a kind; nothing declared
supports every kind.

```foundation
fn FormFactorsSupport(ids Option<List>, kind FormFactorKind) bool
```

#### `FormatColor`

Writes a colour in a notation, with upper-case digits for Hex when
asked.

```foundation
fn FormatColor(color Color, notation ColorFormat, upperHex bool) String
```

#### `FormatNoteTime`

Formats seconds since 1970 as UTC, such as 2026-12-14T09:30:00Z.

```foundation
fn FormatNoteTime(seconds i64) String
```

#### `FormatUnixLocal`

Formats a Unix time in the local time zone; empty when the time or the
format is not valid.

```foundation
fn FormatUnixLocal(seconds i64, format String) String
```

#### `FormatUnixUtc`

Formats a Unix timestamp in UTC.

```foundation
fn FormatUnixUtc(seconds i64, format String) String
```

#### `FrostedGlass`

Returns the frosted glass for panels, tuned by the user.

```foundation
fn FrostedGlass() Glass
```

#### `GlassAccelerated`

Tells whether glass under a widget is drawn by the GPU.

```foundation
fn GlassAccelerated(widget IsWidget) bool
```

#### `GlassOf`

Returns the glass of a material.

```foundation
fn GlassOf(material GlassMaterial) Glass
```

#### `GlassSupported`

Tells whether the running toolkit can draw native glass.

```foundation
fn GlassSupported() bool
```

#### `GlobMatch`

Tells whether a name matches a shell pattern with * and ?.

```foundation
fn GlobMatch(pattern String, name String) bool
```

#### `GuessSourceLanguage`

Picks the language id for a file from its name and guessed content
type, or "" when none fits.

```foundation
fn GuessSourceLanguage(fileName String) String
```

#### `HandlesUriScheme`

Reports whether an installed application opens links of `scheme`, such
as geo or mailto, so a menu offers only actions something can carry out.

```foundation
fn HandlesUriScheme(scheme String) bool
```

#### `HasApp`

Tells whether an app with this id is installed.

```foundation
fn HasApp(appId String) bool
```

#### `HasChosenDefaultApp`

Tells whether someone chose a default app for a kind of file in a
mimeapps.list file, instead of leaving it to the system order.

```foundation
fn HasChosenDefaultApp(contentType String) bool
```

#### `HasDesktopApp`

Tells whether a desktop entry such as "dev.sinty.calendar" is installed.

```foundation
fn HasDesktopApp(appId String) bool
```

#### `HasFloatingBubbles`

Tells whether the window of a widget draws its bubbles over the content.

```foundation
fn HasFloatingBubbles(widget IsWidget) bool
```

#### `HasObjectHandlers`

Tells whether handlers were added for a key.

SAFETY: the pointer must be a live GObject.

```foundation
fn HasObjectHandlers(instance *void, key String) bool
```

#### `HighlightSourceBufferNow`

Highlights the whole buffer now instead of in idle steps, for printing
or exporting.

```foundation
fn HighlightSourceBufferNow(buffer TextBuffer) void
```

#### `HingeSplitFrom`

Wraps a split made by NewHingeSplit.

```foundation
fn HingeSplitFrom(pointer *void) HingeSplit
```

#### `HingeSplitParts`

Works out the split of a HingeSplit of a height.

```foundation
fn HingeSplitParts(height i32, bottomNatural i32, overlay bool, onFold bool, foldAt i32) HingeParts
```

#### `HoldTvDark`

Keeps applications dark while a window shows on a TV; each window
that enters TV mode holds it once and releases it when it leaves.

```foundation
fn HoldTvDark(entering bool) void
```

#### `HoverControlsForWindow`

Creates hover controls that carry the window controls of a window: a
drag bubble, minimize and maximize as the button layout asks, and a
close bubble. Under server-side decorations or the classic titlebar
the bubbles go to the tool row of the window instead.

```foundation
fn HoverControlsForWindow(window IsWidget, withDrag bool, withClose bool) HoverControls
```

#### `HsvToColor`

Converts hue, saturation and value into an opaque colour.

```foundation
fn HsvToColor(hue f64, saturation f64, value f64) Color
```

#### `HsvToHex`

Formats hue, saturation and value as #rrggbb.

```foundation
fn HsvToHex(hue f64, saturation f64, value f64) String
```

#### `IconColor`

Returns the colour that best stands for an icon: the weighted average
of its vivid pixels, or of all its pixels when it has few vivid ones.
Results are kept for the life of the process.

```foundation
fn IconColor(icon IsIcon) Option<Color>
```

#### `IconForString`

Parses an icon written as a name, a path or a serialized icon, as desktop
entries store it.

```foundation
fn IconForString(value String) Option<Icon>
```

#### `IconHoverDwellMs`

Returns how long the pointer rests on an icon before it moves.

```foundation
fn IconHoverDwellMs() u32
```

#### `IconMotionAnimated`

Tells whether an image shows an icon with motion.

```foundation
fn IconMotionAnimated(image Image) bool
```

#### `IconMotionDockLimit`

The longest motion, in milliseconds, an icon plays in the dock.

```foundation
fn IconMotionDockLimit() u32
```

#### `IconMotionEnabled`

Tells whether the user lets icons move; on when the setting is missing.

```foundation
fn IconMotionEnabled() bool
```

#### `IconMotionPlay`

Plays the motion of an animated icon once; returns whether it plays.

```foundation
fn IconMotionPlay(image Image, limitMs u32, detail f64, delayMs u32) bool
```

#### `IconMotionPlayWhenShown`

Plays the motion of an image each time it is shown.

```foundation
fn IconMotionPlayWhenShown(image Image) void
```

#### `IconMotionSetSource`

Records the file an image was loaded from, for playing its motion.

```foundation
fn IconMotionSetSource(image Image, file Option<File>) void
```

#### `IconMotionStop`

Stops the motion an image plays.

```foundation
fn IconMotionStop(image Image) void
```

#### `IconPressSquash`

Returns how much an icon squashes while pressed.

```foundation
fn IconPressSquash() f64
```

#### `ImageViewerFrom`

Wraps a viewer made by NewImageViewer.

```foundation
fn ImageViewerFrom(pointer *void) ImageViewer
```

#### `IndicatorLift`

Returns how many pixels the indicator grows while it moves.

```foundation
fn IndicatorLift() f64
```

#### `IndicatorMaxStretch`

Returns the most the indicator stretches.

```foundation
fn IndicatorMaxStretch() f64
```

#### `IndicatorMovingClass`

Returns the class a host carries while its indicator moves.

```foundation
fn IndicatorMovingClass() String
```

#### `IndicatorStretch`

Returns how much the indicator stretches per pixel a second.

```foundation
fn IndicatorStretch() f64
```

#### `InspectorEmptyState`

Creates the compact empty state an inspector page shows when it has
nothing to inspect.

```foundation
fn InspectorEmptyState(icon String, title String, description String) Widget
```

#### `InstallBubbleButtons`

Gives every plain button of the process the bubble look and every menu
popover its background effect as they are first shown; later calls do
nothing.

```foundation
fn InstallBubbleButtons() void
```

#### `InstallFocusRing`

Lays a focus ring over a window, following its focus.

```foundation
fn InstallFocusRing(window IsWidget, overlay Overlay) FocusRing
```

#### `InstallMotionCss`

Installs the motion CSS variables for the display and keeps them
current.

```foundation
fn InstallMotionCss() void
```

#### `InstallSpellIntegration`

Turns on spell checking for every text field of an application. Any
text textView or entry that takes the keyboard focus in one of its windows
gets misspelled words underlined, with corrections and "Add to
Dictionary" in its context menu. Password, number, email, URL and
terminal fields are skipped, as are fields that ask for no spell
checking and source code views that do not ask for it.

```foundation
fn InstallSpellIntegration(application Application) void
```

#### `InstallWidgetMotion`

Gives every switch, page stack and popover of the process its motion
as it is first shown; later calls do nothing.

```foundation
fn InstallWidgetMotion() void
```

#### `IsActionRow`

Tells whether a widget is a row made by NewActionRow.

```foundation
fn IsActionRow(widget IsWidget) bool
```

#### `IsBusName`

Checks a bus name using GIO.

```foundation
fn IsBusName(name String) bool
```

#### `IsDarkBackground`

Tells whether a #rrggbb background reads as dark.

```foundation
fn IsDarkBackground(hex String) bool
```

#### `IsExecutable`

Tells whether a path is a program that can run.

```foundation
fn IsExecutable(path String) bool
```

#### `IsFolder`

Tells whether a path is a folder.

```foundation
fn IsFolder(path String) bool
```

#### `IsObjectPath`

Checks a D-Bus object path.

```foundation
fn IsObjectPath(path String) bool
```

#### `IsPageLikeTransition`

Tells whether a stack transition moves whole pages sideways or fades
them, the kinds page motion replaces.

```foundation
fn IsPageLikeTransition(kind StackTransitionType) bool
```

#### `IsPlainButton`

Tells whether a button is a plain one that takes the bubble look: it
carries only neutral classes and sits in no control that draws its own
buttons.

```foundation
fn IsPlainButton(button Button) bool
```

#### `IsPreferencesGroup`

Tells whether a widget is the root of a preferences group.

```foundation
fn IsPreferencesGroup(widget IsWidget) bool
```

#### `IsPresent`

Tells whether an option holds a value.

```foundation
fn IsPresent<T>(value Option<T>) bool
```

#### `IsSearchBubble`

Tells whether a widget is the root of a search bubble.

```foundation
fn IsSearchBubble(widget IsWidget) bool
```

#### `IsSegmentedControl`

Tells whether a widget is a segmented control made by NewSegmentedControl.

```foundation
fn IsSegmentedControl(widget IsWidget) bool
```

#### `IsSelectionRow`

Reports whether a widget is the list row of a selection control.

```foundation
fn IsSelectionRow(widget IsWidget) bool
```

#### `IsSidebarToggle`

Tells whether a bubble toggles the window sidebar.

```foundation
fn IsSidebarToggle(widget IsWidget) bool
```

#### `IsSwitcher`

Tells whether a widget is a bubble switcher or a segmented control.

```foundation
fn IsSwitcher(widget IsWidget) bool
```

#### `IsWelcomePage`

Tells whether a widget is the root of a welcome page.

```foundation
fn IsWelcomePage(widget IsWidget) bool
```

#### `ItemText`

Returns the text an item from NewTextItem carries.

```foundation
fn ItemText(item Object) String
```

#### `KeepAgentCall`

Keeps a call from the system agent to answer it later; resume it with
ResumeAgentCall, exactly once.

SAFETY: the pointer holds one reference that ResumeAgentCall takes over;
it must be resumed exactly once.

```foundation
fn KeepAgentCall(call AgentCall) *void
```

#### `KeepAnimation`

Keeps an animation alive on an object under a key, replacing and
releasing the one stored before. An animation driven by the same
widget keeps it alive too: call ForgetAnimation when it is destroyed.

SAFETY: the pointer must be a live GObject.

```foundation
fn KeepAnimation(instance *void, key String, animation Animation) void
```

#### `KeptAnimation`

Returns the animation kept on an object under a key.

SAFETY: the pointer must be a live GObject.

```foundation
fn KeptAnimation(instance *void, key String) Option<Animation>
```

#### `LargeIconName`

Returns the full colour form of a symbolic icon when the Singularity
icon theme draws one, for icons shown large; otherwise the name itself.

```foundation
fn LargeIconName(name String) String
```

#### `Launch`

Opens a URI with the application that handles it.

```foundation
fn Launch(window IsWindow, uri String) void
```

#### `LaunchCommand`

Launches a program with an explicit argument vector.

```foundation
fn LaunchCommand($args own List<String>, streams CommandStreams) Result<CommandProcess, String>
```

#### `LaunchDesktopApp`

Starts the application of a desktop entry such as "dev.sinty.calendar"
on the default display; returns why it could not, or nothing.

```foundation
fn LaunchDesktopApp(appId String) String
```

#### `LaunchDesktopAppAction`

Starts an action of an application, such as the updates action of a
store, or the application itself when it does not declare the action.
Returns an empty text, or what went wrong.

```foundation
fn LaunchDesktopAppAction(appId String, actionName String) String
```

#### `LaunchDesktopAppWithUri`

Opens a URI with the application of a desktop entry such as
"dev.sinty.files"; returns why it could not, or nothing.

```foundation
fn LaunchDesktopAppWithUri(appId String, uri String) String
```

#### `LaunchSessionHelper`

Starts a quiet helper that receives SIGTERM when its parent exits.

```foundation
fn LaunchSessionHelper($args own List<String>) Result<CommandProcess, String>
```

#### `LedMatrixViewFrom`

Wraps the grid whose widget is pointer.

SAFETY: pointer must be the widget of a live LedMatrixView.

```foundation
fn LedMatrixViewFrom(pointer *void) LedMatrixView
```

#### `LensGlass`

Returns the lens glass for small moving parts, tuned by the user.

```foundation
fn LensGlass() Glass
```

#### `LiftDragIcon`

Marks a drag card as lifted and grows it.

```foundation
fn LiftDragIcon(bin MotionBin) void
```

#### `LimitProcessPools`

Limits retained memory before starting the desktop worker threads.

```foundation
fn LimitProcessPools(count i32) void
```

#### `LinearGradient`

Paints a gradient over a rectangle, running from one point to another.

```foundation
fn LinearGradient(snapshot Snapshot, x f64, y f64, width f64, height f64, fromX f64, fromY f64, toX f64, toY f64, stops Vec<ColorStop>) void
```

#### `ListKeyOf`

Returns the tag of a row, empty when untagged.

```foundation
fn ListKeyOf(row IsWidget) String
```

#### `ListSingularityThemes`

Lists the installed themes that ship a Singularity style sheet, sorted
and without the built-in Singularity theme.

```foundation
fn ListSingularityThemes() List
```

#### `LoadAppSettings`

Reads the settings descriptor of an app, with or without a .desktop
suffix; apps with a toolbar also get the toolbar style item. Nothing
when the app describes no settings.

```foundation
fn LoadAppSettings(appId String) Option<AppSettingsDescriptor>
```

#### `LoadCss`

Loads application style rules above the shared theme.

```foundation
fn LoadCss(css String) void
```

#### `LoadCssUnderTheme`

Loads application style rules beneath the shared theme, so theme rules win.

```foundation
fn LoadCssUnderTheme(css String) void
```

#### `LoadScaledImage`

Loads an image from a file, scaled to fit a size in pixels while keeping
its aspect ratio, or stretched to that size.

```foundation
fn LoadScaledImage(path String, width i32, height i32, keepAspect bool) Result<ScaledImage, Error>
```

#### `LoadScaledTexture`

Loads an image from a file as a texture, scaled to fit a size in pixels
while keeping its aspect ratio, or stretched to that size.

```foundation
fn LoadScaledTexture(path String, width i32, height i32, keepAspect bool) Result<Texture, Error>
```

#### `LoadStartupProfile`

Loads the profile of an app for the condition of a request. Times of
tasks the plan no longer has are dropped.

```foundation
fn LoadStartupProfile<A>(appId String, plan StartupPlan<A>, request StartupRequest) StartupProfile
```

#### `LoadStyle`

Loads an application style sheet above the shared theme.

```foundation
fn LoadStyle(path String) void
```

#### `LoadTheme`

Loads the shared Singularity look and keeps it in step with the system.

The style sheets are built into the program; a copy below the XDG data
directories in singularity/style overrides the built-in one. Dropping
the returned watch stops following the system and removes the look.

```foundation
fn LoadTheme() ThemeWatch
```

#### `LocalWallpaperApply`

Sets the regular file at path as the desktop wallpaper directly.

```foundation
fn LocalWallpaperApply(path String) bool
```

#### `LocalWallpaperFallBackIfMissing`

Resets the wallpaper to the default when the current local file no longer
exists; returns true when reset.

```foundation
fn LocalWallpaperFallBackIfMissing() bool
```

#### `LocalWallpaperIsActive`

Reports whether the active wallpaper is the local file at path.

```foundation
fn LocalWallpaperIsActive(path String) bool
```

#### `LookupChildTransform`

Returns the transform of a child if one was made.

```foundation
fn LookupChildTransform(child IsWidget) Option<ChildTransform>
```

#### `LookupPageTransition`

Returns the page motion of a stack if it has one.

```foundation
fn LookupPageTransition(stack Stack) Option<PageTransition>
```

#### `LookupSwitchMotion`

Returns the motion of a switch if it has one.

```foundation
fn LookupSwitchMotion(target Switch) Option<SwitchMotion>
```

#### `LowerProcessPriority`

Lowers the CPU and disk priority of the whole process for good.

```foundation
fn LowerProcessPriority() void
```

#### `MainService`

Keeps a named service alive for the lifetime of the main loop.

SAFETY: the main thread borrows the service held under this key.

```foundation
fn MainService(name String) *void
```

#### `MainState`

Returns the process state for main loop services.

SAFETY: borrow this process-owned object on the main thread only.

```foundation
fn MainState() *void
```

#### `MainTask`

Declares a task that runs once on the main thread.

```foundation
fn MainTask<A>(id String, category StartupCategory, $work fn(&A, StartupContext) Result<void, StartupError>) StartupStep<A>
```

#### `MakeFolder`

Makes a folder and its parents, readable by everyone.

```foundation
fn MakeFolder(path String) bool
```

#### `MakePrivateFolder`

Makes a folder and its parents, readable only by its owner.

```foundation
fn MakePrivateFolder(path String) bool
```

#### `MarkMigrationLive`

Marks a widget whose pixels change on their own, such as a clock or a
graph: a move does not compare what it and its children show.

```foundation
fn MarkMigrationLive(widget IsWidget) void
```

#### `MeasureChild`

Measures a child widget along one direction.

```foundation
fn MeasureChild(child IsWidget, orientation i32, forSize i32) Measure
```

#### `MediaArtworkFrom`

Wraps an artwork made by NewMediaArtwork.

```foundation
fn MediaArtworkFrom(pointer *void) MediaArtwork
```

#### `MediaBackdrop`

Scales the blur to the output width before applying the color gain.

```foundation
fn MediaBackdrop(path String, width i32, blur i32, gain f64) Option<Texture>
```

#### `MediaPlayerCardAlwaysVisible`

Tells whether a media player card stays shown while nothing plays.

```foundation
fn MediaPlayerCardAlwaysVisible(card IsWidget) bool
```

#### `MediaStreamsChanged`

Tells every media player card that the audio streams changed.

```foundation
fn MediaStreamsChanged() void
```

#### `MenuAction`

Creates a parameterless action for a menu entry.

```foundation
fn MenuAction(name String) SimpleAction
```

#### `MenuCount`

Counts the entries in a menu model.

```foundation
fn MenuCount(model IsMenuModel) i32
```

#### `MenuInt32Action`

Creates a menu action that takes an int32 target and hands it to handler.

```foundation
fn MenuInt32Action(name String, $handler fn(i32) void) SimpleAction
```

#### `MenuLink`

Opens an entry's submenu or section.

```foundation
fn MenuLink(model IsMenuModel, index i32, key String) Option<MenuModel>
```

#### `MenuRemoveAll`

Removes every entry of a menu.

```foundation
fn MenuRemoveAll(menu Menu) void
```

#### `MenuSection`

Builds a menu section from label and detailed command pairs.

```foundation
fn MenuSection(entries List) Menu
```

#### `MenuString`

Reads a string attribute, ignoring entries with another variant type.

```foundation
fn MenuString(model IsMenuModel, index i32, key String) String
```

#### `MergeNoteLines`

Merges two edits of a text made from the same base, line by line. None
when both changed the same lines differently, or when a text has more
than 4000 lines.

```foundation
fn MergeNoteLines(base String, local String, remote String) Option<String>
```

#### `MigrationAddressOf`

Returns the bus name an app instance that is not unique owns to
receive moves.

```foundation
fn MigrationAddressOf(appId String) String
```

#### `MigrationCapture`

Captures the state of an app that implements Migratable: its data,
the files it uses, and every window it can rebuild, with the state
of their widgets and which window each one belongs to.

```foundation
fn MigrationCapture<A Migratable<A>>(app Application, &state A) Result<Variant, MigrationError>
```

#### `MigrationCompare`

Compares two captured app states and lists what differs: the app
data, the windows, and every saved widget value except on live
widgets.

```foundation
fn MigrationCompare(before Variant, after Variant, &differences List) void
```

#### `MigrationComparedPicture`

Returns the picture of a window with live widgets and overlay
scrollbars blanked, so two pictures compare only what stays still.

```foundation
fn MigrationComparedPicture(window Window) MigrationPicture
```

#### `MigrationLocalPath`

Returns where a portable path is on this device, as a path, or as the
URI it was kept as.

```foundation
fn MigrationLocalPath(portable String) String
```

#### `MigrationMarkLive`

Marks the tiles whose pixels differ between two pictures of the same
size as live.

```foundation
fn MigrationMarkLive(first MigrationPicture, second MigrationPicture, width i32, &live Vec<bool>) void
```

#### `MigrationPathOf`

Returns the path of a widget below a root, or "/" for the root.

```foundation
fn MigrationPathOf(root Widget, widget Widget) String
```

#### `MigrationPictureOf`

Returns the pixels of a window as it is drawn now, four bytes each.

```foundation
fn MigrationPictureOf(window Window) MigrationPicture
```

#### `MigrationPortablePath`

Returns a path that means the same file on another device: inside the
home folder it starts with "~". A file without a path is kept as its
URI.

```foundation
fn MigrationPortablePath(path String) String
```

#### `MigrationRelease`

Lets go of every window an app can rebuild, after it moved away.

```foundation
fn MigrationRelease<A Migratable<A>>(app Application, &state A) void
```

#### `MigrationSamePicture`

Tells whether two pictures are the same, except in live tiles.

```foundation
fn MigrationSamePicture(first MigrationPicture, second MigrationPicture, width i32, live Vec<bool>) bool
```

#### `MigrationSegment`

Returns the step of a widget in a path: its name and its place among
the siblings that share it, or its type and its place among the
siblings of that type that have no name of their own.

```foundation
fn MigrationSegment(widget Widget) String
```

#### `MigrationSnapshot`

Returns a picture of every window that can move, for the preview a
device shows before it takes the app.

```foundation
fn MigrationSnapshot<A Migratable<A>>(app Application, &state A) Variant
```

#### `MigrationStateType`

Returns the type of a captured app state.

```foundation
fn MigrationStateType() String
```

#### `MigrationVersion`

Returns the version of the app state format.

```foundation
fn MigrationVersion() u32
```

#### `MigrationWidgetsType`

Returns the type of the saved widgets of a window.

```foundation
fn MigrationWidgetsType() String
```

#### `MigrationWindowsOf`

Returns the windows of an application, oldest first.

```foundation
fn MigrationWindowsOf(app Application) Vec<windowAt>
```

#### `MillimetrePixels`

Returns how many pixels a millimetre takes at 96 dots per inch.

```foundation
fn MillimetrePixels() f64
```

#### `MiniBarFrom`

Wraps a bar made by NewMiniBar.

```foundation
fn MiniBarFrom(pointer *void) MiniBar
```

#### `MissingMigrationPicture`

Returns the picture of a window that could not be painted.

```foundation
fn MissingMigrationPicture() MigrationPicture
```

#### `MixColor`

Mixes two colours, with progress 0 giving the first and 1 the second.

```foundation
fn MixColor(from Color, to Color, progress f64) Color
```

#### `Morph`

Morphs a motion bin from a rectangle into its place, or from its place
into the rectangle when towards is set; a spring drives the arrival.

```foundation
fn Morph(bin MotionBin, rect Bounds, relative IsWidget, towards bool, spring bool) AnimationGroup
```

#### `MorphBetween`

Returns the transform that draws a rectangle laid out at to where from
is.

```foundation
fn MorphBetween(from Bounds, to Bounds) MorphTransform
```

#### `MorphFitFor`

Returns the shift and scale, from a top left origin, that put the part
content of a widget at bounds over target, or none for empty content.

```foundation
fn MorphFitFor(widget Bounds, content Bounds, target Bounds) Option<MorphFit>
```

#### `MorphGrow`

Grows a widget out of a rectangle of relative, such as a thumbnail it
opens from, while it fades in.

```foundation
fn MorphGrow(widget IsWidget, target Bounds, relative IsWidget, content Option<Bounds>) AnimationGroup
```

#### `MorphShrink`

Shrinks a widget back into a rectangle of relative while it fades out,
then puts it back as it was.

```foundation
fn MorphShrink(widget IsWidget, target Bounds, relative IsWidget, content Option<Bounds>) AnimationGroup
```

#### `MotionBinFor`

Returns the motion bin a widget is, or the one around it.

```foundation
fn MotionBinFor(widget IsWidget) Option<MotionBin>
```

#### `MotionCss`

Returns the CSS variables of the motion tokens, honouring reduced
motion and the duration scale.

```foundation
fn MotionCss() String
```

#### `MotionCssVariablesSupported`

Tells whether the toolkit understands CSS variables.

```foundation
fn MotionCssVariablesSupported() bool
```

#### `MotionDebugPath`

Returns the object path the motion debug interface is exported at.

```foundation
fn MotionDebugPath() String
```

#### `MotionDurationScale`

Returns the factor every duration is multiplied by.

```foundation
fn MotionDurationScale() f64
```

#### `MotionManualClock`

Tells whether animations follow the manual clock.

```foundation
fn MotionManualClock() bool
```

#### `MotionManualTime`

Returns the manual clock time in microseconds.

```foundation
fn MotionManualTime() f64
```

#### `MotionPaper`

Tells whether the paper look is on, which turns durations to zero.

```foundation
fn MotionPaper() bool
```

#### `MotionPaused`

Tells whether animations are paused on the manual clock.

```foundation
fn MotionPaused() bool
```

#### `MotionReduced`

Tells whether motion should be reduced: the user asked for it, the
paper look is on or the toolkit runs no animations.

```foundation
fn MotionReduced() bool
```

#### `MotionRunning`

Tells whether an animation is playing on a property of an object.

```foundation
fn MotionRunning<T Animatable>(target T, property String) bool
```

#### `MotionScale`

Scales a duration by the duration scale; the paper look gives zero.

```foundation
fn MotionScale(milliseconds u32) u32
```

#### `NewAboutDialog`

Creates a dialog presenting an application: icon, name, version,
description and a Project group with the website, license and credits.

```foundation
fn NewAboutDialog(parent Option<Window>, info AboutInfo) AppDialog
```

#### `NewAboutInfo`

Returns an AboutInfo with every field empty.

```foundation
fn NewAboutInfo() AboutInfo
```

#### `NewActionRow`

Creates a row with a title and a subtitle, which may be empty.

```foundation
fn NewActionRow(title String, subtitle String) ActionRow
```

#### `NewActionToast`

Makes a toast with a button that posts code when pressed.

```foundation
fn NewActionToast(title String, label String, code u64) Toast
```

#### `NewAdaptiveBin`

Creates a bin whose child comes from a builder, called again on change.

```foundation
fn NewAdaptiveBin($builder fn(FormFactorKind) Widget) AdaptiveBin
```

#### `NewAnchoredShellDialog`

Creates a shell dialog anchored to some edges; all four cover the
screen and centre the content.

```foundation
fn NewAnchoredShellDialog(application Option<Application>, top bool, bottom bool, left bool, right bool) ShellDialog
```

#### `NewAnchoredShellDialogWithMargins`

Creates an anchored shell dialog with explicit top/bottom/left/right margins.

```foundation
fn NewAnchoredShellDialogWithMargins(application Option<Application>, top bool, bottom bool, left bool, right bool, topMargin i32, bottomMargin i32, leftMargin i32, rightMargin i32) ShellDialog
```

#### `NewAnimationGroup`

Creates an empty group.

```foundation
fn NewAnimationGroup(mode GroupMode) AnimationGroup
```

#### `NewAppAgent`

Describes an application to the system agent, with the intents every
app has.

```foundation
fn NewAppAgent(application Application) AppAgent
```

#### `NewAppDialog`

Creates a dialog for a parent window. Escape and the close button
destroy it.

```foundation
fn NewAppDialog(parent IsWindow, title String, width i32, modal bool) AppDialog
```

#### `NewAppSettingItem`

Returns an item with no values set.

```foundation
fn NewAppSettingItem() AppSettingItem
```

#### `NewAppSettingsListGroup`

Creates the list for one item in the settings descriptor.

```foundation
fn NewAppSettingsListGroup(item AppSettingItem) AppSettingsListGroup
```

#### `NewAppSidebar`

Creates an application sidebar of a width in pixels.

```foundation
fn NewAppSidebar(width i32) AppSidebar
```

#### `NewAppWindow`

Creates an application window.

Closing it, by the close bubble or by the system, posts closeCode; the
application destroys the window when it is ready.

```foundation
fn NewAppWindow(title String, width i32, height i32, emitter Emitter, closeCode u64) AppWindow
```

#### `NewAppWindowFor`

Creates an application window that belongs to an application: it keeps
the application running while open and carries "win." actions. The
menu bar shows in the desktop top panel, in the app menu bubble, or in
the classic titlebar.

Closing it, by the close bubble or by the system, posts closeCode; the
application destroys the window when it is ready.

```foundation
fn NewAppWindowFor(application Application, title String, width i32, height i32, emitter Emitter, closeCode u64) AppWindow
```

#### `NewApplication`

Creates the application. Activation and command lines forwarded by
other instances post activateCode and commandCode; the command line
comes as the event item, read with CommandLineArguments.

```foundation
fn NewApplication(identifier String, emitter Emitter, single bool, activateCode u64, commandCode u64) Application
```

#### `NewAsset`

Makes an empty colour asset at version 1.

```foundation
fn NewAsset() Asset
```

#### `NewAssetLibrary`

Opens the library in a file, or the default one when the path is empty,
and follows changes other apps make to it.

```foundation
fn NewAssetLibrary(file String) AssetLibrary
```

#### `NewAsync`

Creates the worker threads for an application loop. Finished work is
announced on the loop with code; see Async.Next.

```foundation
fn NewAsync<A>(emitter Emitter, code u64) Async<A>
```

#### `NewAsyncWork`

Wraps a function as work for Dispatch or Run.

```foundation
fn NewAsyncWork<A>($run transferable fn(Cancellation) Option<transferable fn(&A) void>) AsyncWork<A>
```

#### `NewAvatar`

Creates a round avatar showing initials on a colour picked from seed.

Size is 36 or 112 pixels; other sizes use the 36 pixel lettering.

```foundation
fn NewAvatar(initials String, seed String, size i32) Label
```

#### `NewBackgroundWork`

Makes work on the main thread that follows a progress bar; a worker
thread joins it with Share and Enter.

```foundation
fn NewBackgroundWork(bar IsWidget) BackgroundWork
```

#### `NewBanner`

Creates a banner with a message and a look.

```foundation
fn NewBanner(title String, style BannerStyle) Banner
```

#### `NewBottomShellDialog`

Creates a shell dialog anchored to the bottom edge, a margin above it.

```foundation
fn NewBottomShellDialog(application Option<Application>, margin i32) ShellDialog
```

#### `NewBrowserPill`

Creates a pill showing New Tab.

```foundation
fn NewBrowserPill() BrowserPill
```

#### `NewBubbleBox`

Creates an empty bubble row.

```foundation
fn NewBubbleBox() BubbleBox
```

#### `NewBubbleButton`

Creates a bubble button showing a symbolic icon, sized and styled for
hover controls.

```foundation
fn NewBubbleButton(icon String, tooltip String) Button
```

#### `NewBubbleSwitcher`

Creates the pill row of options that switches pages.

```foundation
fn NewBubbleSwitcher() Switcher
```

#### `NewCalendarNavPicker`

Creates a picker showing the current month with today selected.

```foundation
fn NewCalendarNavPicker() CalendarNavPicker
```

#### `NewCarousel`

Creates an empty carousel.

```foundation
fn NewCarousel() Carousel
```

#### `NewChipBar`

Creates an empty chip bar whose chips can be reordered by dragging.

```foundation
fn NewChipBar(emitter Emitter, activateCode u64, closeCode u64, reorderCode u64) ChipBar
```

#### `NewChoiceButton`

Creates a choice button over a list, or empty.

```foundation
fn NewChoiceButton(model Option<ListModel>) ChoiceButton
```

#### `NewChoiceButtonFromStrings`

Creates a choice button over plain strings.

```foundation
fn NewChoiceButtonFromStrings(strings List) ChoiceButton
```

#### `NewCircularButton`

Creates the round icon button used for secondary actions.

```foundation
fn NewCircularButton(icon String, tooltip String, size i32) IconButton
```

#### `NewCircularProgress`

Creates a ring of a diameter in pixels, at least 12.

```foundation
fn NewCircularProgress(diameter i32) CircularProgress
```

#### `NewClamp`

Centres a child and caps its width, for reading-width columns. The child
shrinks below the maximum when the space is narrower.

```foundation
fn NewClamp(child IsWidget, maximum i32) Widget
```

#### `NewCloseButton`

Creates the button that closes a window or panel.

```foundation
fn NewCloseButton() IconButton
```

#### `NewColorPickerButton`

Creates a colour picker button showing a colour.

```foundation
fn NewColorPickerButton(initial Color) ColorPickerButton
```

#### `NewColorSchemePreview`

Creates a 140x80 colour-scheme preview swatch for theme.

```foundation
fn NewColorSchemePreview(theme TerminalTheme) ColorSchemePreview
```

#### `NewColorSchemeRow`

Creates a PreferencesRow with a FlowBox of colour-scheme swatches.

```foundation
fn NewColorSchemeRow(title String, themes Vec<TerminalTheme>, current String) ColorSchemeRow
```

#### `NewColorStop`

Returns a stop at a position with a colour.

```foundation
fn NewColorStop(offset f64, color Color) ColorStop
```

#### `NewColorSwatch`

Creates a black swatch of a size, with corners of a radius.

```foundation
fn NewColorSwatch(width i32, height i32, radius f64) ColorSwatch
```

#### `NewColumnBrowser`

Creates a browser without columns.

```foundation
fn NewColumnBrowser() ColumnBrowser
```

#### `NewColumnBrowserPane`

Creates an empty column of a width.

```foundation
fn NewColumnBrowserPane(width i32) ColumnBrowserPane
```

#### `NewCommandPalette`

Creates a hidden command palette.

```foundation
fn NewCommandPalette() CommandPalette
```

#### `NewConfirmDialog`

Creates a question for a parent window with a title, an optional icon
and description (empty for none) and the label and colour of the main
action.

```foundation
fn NewConfirmDialog(parent IsWindow, title String, iconName String, description String, primaryLabel String, primaryStyle ConfirmActionStyle) ConfirmDialog
```

#### `NewConfirmRow`

Creates a row that removes something after a confirmation; an empty
icon shows none.

```foundation
fn NewConfirmRow(title String, subtitle String, iconName String) ConfirmRow
```

#### `NewContentBin`

Creates an empty content bin.

```foundation
fn NewContentBin() ContentBin
```

#### `NewContentWindow`

Creates an application window with no bubble row of its own. Closing
it by the system posts closeCode with the window as the event item;
the application destroys it when ready.

```foundation
fn NewContentWindow(application Application, title String, width i32, height i32, emitter Emitter, closeCode u64) ContentWindow
```

#### `NewContextMenu`

Creates a context menu attached to a widget. Once closed, the menu
takes itself off the widget.

```foundation
fn NewContextMenu(parent IsWidget) ContextMenu
```

#### `NewContextRibbon`

Creates a ribbon for an application; an empty id uses the running
application, whose toolbar settings then choose the style.

```foundation
fn NewContextRibbon(appId String) ContextRibbon
```

#### `NewControlStrip`

Creates a control strip with the given top and bottom margins.

```foundation
fn NewControlStrip(top i32, bottom i32) ControlStrip
```

#### `NewCurveAnimation`

Creates a timed animation that follows one of the Motion curves.

```foundation
fn NewCurveAnimation(from f64, to f64, milliseconds u32, curve Curve) Animation
```

#### `NewCustomAnimation`

Creates an animation whose frames come from a closure that gets the
elapsed milliseconds and returns whether to keep going.

```foundation
fn NewCustomAnimation($update fn(f64) bool) Animation
```

#### `NewCustomWidget`

Creates a custom widget carrying a CSS class.

```foundation
fn NewCustomWidget(cssClass String) CustomWidget
```

#### `NewDataGridView`

Creates an empty grid of two to eight columns.

```foundation
fn NewDataGridView() DataGridView
```

#### `NewDataListView`

Creates an empty table with row separators.

```foundation
fn NewDataListView() DataListView
```

#### `NewDescribedPreferencesGroup`

Creates a group of rows with a title and a line under it; either may be
empty.

```foundation
fn NewDescribedPreferencesGroup(title String, description String) PreferencesGroup
```

#### `NewDesktopPermission`

Creates a permission for the calling process using a policy provider.

SAFETY: provider must implement the PolkitPermission constructor ABI.

```foundation
fn NewDesktopPermission(name String, provider extern c fn(*const u8, *void, *void, **void) *void) Result<DesktopPermission, String>
```

#### `NewDetailPane`

Creates a detail pane around the main view.

```foundation
fn NewDetailPane(main IsWidget) DetailPane
```

#### `NewDetailedSelectionRow`

Creates a selection row whose choices carry values, subtitles and
icons.

```foundation
fn NewDetailedSelectionRow(title String, items Vec<SelectionItem>, current String) SelectionRow
```

#### `NewDiffView`

Makes an empty diff view.

```foundation
fn NewDiffView() DiffView
```

#### `NewDockMenu`

Creates an empty dock menu for an application id. Nothing shows until
Publish.

```foundation
fn NewDockMenu(bus Bus, identifier String, emitter Emitter, code u64) DockMenu
```

#### `NewDrawingArea`

Creates a drawing area painted by draw with its width and height.

```foundation
fn NewDrawingArea($draw fn(Canvas, i32, i32) void) Widget
```

#### `NewEdgeSheet`

Creates a sheet that slides from an edge of a host, which gets the
swipe gesture. Lay the sheet over the host, such as in an overlay.

```foundation
fn NewEdgeSheet(host IsWidget, edge PackType) EdgeSheet
```

#### `NewEdgeSwipe`

Creates an edge swipe that follows touches on a host widget.

```foundation
fn NewEdgeSwipe(host IsWidget) EdgeSwipe
```

#### `NewEmailRow`

Creates an EntryRow that validates input as an email address.

```foundation
fn NewEmailRow(title String) EmailRow
```

#### `NewEmptyMotionBin`

Creates a motion bin with no child.

```foundation
fn NewEmptyMotionBin() MotionBin
```

#### `NewEntryRow`

Creates a row that edits text, showing the title as its placeholder.

```foundation
fn NewEntryRow(title String, value String) EntryRow
```

#### `NewEventQueue`

Creates an empty queue for widget events.

```foundation
fn NewEventQueue() EventQueue
```

#### `NewExpanderRow`

Creates a row that reveals rows added with AddRow; an icon name may be
empty.

```foundation
fn NewExpanderRow(title String, subtitle String, iconName String) ExpanderRow
```

#### `NewFindReplaceBar`

Creates a find and replace bar, hidden until opened.

```foundation
fn NewFindReplaceBar() FindReplaceBar
```

#### `NewFixedWidth`

Wraps child in a box of a fixed width.

```foundation
fn NewFixedWidth(child Widget, width i32, name String) FixedWidth
```

#### `NewFloatingFormatBar`

Creates the floating format bar.

```foundation
fn NewFloatingFormatBar() FloatingFormatBar
```

#### `NewFloatingPanel`

Creates a floating panel for an overlay. The close button takes the
panel off and posts closeCode.

```foundation
fn NewFloatingPanel(overlay Overlay, emitter Emitter, closeCode u64) FloatingPanel
```

#### `NewFocusOrigin`

Remembers a focused widget inside root.

```foundation
fn NewFocusOrigin(target IsWidget, root IsWidget) FocusOrigin
```

#### `NewFoldScreen`

Creates a screen description; the sides can be given in any order.

```foundation
fn NewFoldScreen(connector String, width i32, height i32) FoldScreen
```

#### `NewGlassBin`

Creates a glass bin around a child with a material.

```foundation
fn NewGlassBin(child Option<Widget>, material GlassMaterial) GlassBin
```

#### `NewGlassIndicator`

Creates the indicator of a host widget whose draw handler calls Draw.

```foundation
fn NewGlassIndicator(host IsWidget) GlassIndicator
```

#### `NewGlobalMenuBar`

Creates an empty menu bar.

```foundation
fn NewGlobalMenuBar() GlobalMenuBar
```

#### `NewGroupExpanderImage`

Returns the small hidden arrow a group header shows once it has rows.

```foundation
fn NewGroupExpanderImage() Image
```

#### `NewGroupedDataListView`

Creates an empty table whose rows can be grouped under expandable
headers.

```foundation
fn NewGroupedDataListView() DataListView
```

#### `NewHingeSplit`

Creates an empty split.

```foundation
fn NewHingeSplit() HingeSplit
```

#### `NewHostedEmitter`

Creates an emitter whose messages reach a handler from the GLib main
loop of the process.

```foundation
fn NewHostedEmitter($handler fn(Event) void) own HostedEmitter
```

#### `NewHoverControls`

Creates hover controls with an empty bubble row and no window controls.

```foundation
fn NewHoverControls() HoverControls
```

#### `NewIconBubble`

Creates an icon bubble for the floating bar.

```foundation
fn NewIconBubble(icon String, tooltip String) Button
```

#### `NewIconButton`

Creates a frameless icon button; an empty tooltip sets none.

```foundation
fn NewIconButton(icon String, tooltip String, size i32) IconButton
```

#### `NewIconHover`

Creates a hover that plays at most limitMs of motion.

```foundation
fn NewIconHover(limitMs u32) IconHover
```

#### `NewIconMenuRow`

Creates a menu row showing an icon such as an application icon; without
one it shows a generic program icon.

```foundation
fn NewIconMenuRow(label String, icon Option<Icon>) Button
```

#### `NewImageViewer`

Creates a viewer over a parent window for count images, showing the one
at index; images arrive with SetImage.

```foundation
fn NewImageViewer(parent Option<Window>, count i32, index i32) ImageViewer
```

#### `NewInspectorPanel`

Creates an inspector panel of a fixed width. With an inset header the
header clears the window bubbles, otherwise the whole body does.

```foundation
fn NewInspectorPanel(width i32, insetHeader bool) InspectorPanel
```

#### `NewKeyframeAnimation`

Creates a keyframe animation that starts at a value; add frames with
AddFrame.

```foundation
fn NewKeyframeAnimation(milliseconds u32, start f64) Animation
```

#### `NewLedMatrixView`

Creates a 13 by 8 grid of dark LEDs in orange.

```foundation
fn NewLedMatrixView() LedMatrixView
```

#### `NewListAnimator`

Creates an animator for the rows of a container.

```foundation
fn NewListAnimator(container IsWidget) ListAnimator
```

#### `NewListPopover`

Creates a list popover pointing at anchor; its add button posts
addCode.

```foundation
fn NewListPopover(anchor IsWidget, title String, addTooltip String, emitter Emitter, addCode u64) ListPopover
```

#### `NewMediaArt`

Creates artwork of a size showing an icon; round makes it a circle and
a positive height makes it taller or shorter than wide.

```foundation
fn NewMediaArt(size i32, iconName String, round bool, height i32) MediaArt
```

#### `NewMediaArtwork`

Creates an artwork with a cover side and an app icon side.

```foundation
fn NewMediaArtwork(size i32, badgeSize i32) MediaArtwork
```

#### `NewMediaHero`

Creates a hero with artwork of a size showing an icon.

```foundation
fn NewMediaHero(iconName String, artSize i32, artHeight i32) MediaHero
```

#### `NewMediaPlayerCard`

Creates the card that shows the media player playing now over the
MPRIS bus: cover, title, artist, transport buttons, a seek bar, the
player's app with a dot per player when several run, and a mute button.
It hides itself while nothing plays.

```foundation
fn NewMediaPlayerCard() Widget
```

#### `NewMediaShelf`

Creates a shelf with a title whose tiles are tileSize wide, round for
people and artists.

```foundation
fn NewMediaShelf(title String, tileSize i32, round bool) MediaShelf
```

#### `NewMenu`

Creates a menu that opens below an anchor widget.

```foundation
fn NewMenu(anchor IsWidget) Menu
```

#### `NewMenuItem`

Creates a menu entry with a label and, when not empty, a detailed action.

```foundation
fn NewMenuItem(label String, detailedAction String) own MenuItem
```

#### `NewMenuRow`

Creates a menu row; an empty icon shows none.

```foundation
fn NewMenuRow(label String, icon String) MenuRow
```

#### `NewMessageDialog`

Creates a message with a single button, OK unless a label is given.

```foundation
fn NewMessageDialog(parent IsWindow, title String, iconName String, description String, buttonLabel String) ConfirmDialog
```

#### `NewMigrationPicture`

Returns a picture of the given pixels.

```foundation
fn NewMigrationPicture($pixels own Bytes) MigrationPicture
```

#### `NewMigrationService`

Starts serving moves for an app. Calls reach the loop as code and the
waits of a move as code + 1.

```foundation
fn NewMigrationService<A Migratable<A>>(application Application, emitter Emitter, code u64) MigrationService<A>
```

#### `NewMigrationWidgets`

Returns an empty widget state.

```foundation
fn NewMigrationWidgets() MigrationWidgets
```

#### `NewMiniBar`

Creates an empty bar with an optional colour, empty for the accent.

```foundation
fn NewMiniBar(color String) MiniBar
```

#### `NewMotionBin`

Creates a motion bin around a child.

```foundation
fn NewMotionBin(child IsWidget) MotionBin
```

#### `NewNavigation`

Creates the box that holds the rows of an application sidebar.

```foundation
fn NewNavigation() Box
```

#### `NewNote`

Makes an empty note with an id.

```foundation
fn NewNote(id String) Note
```

#### `NewNoteId`

Makes an id for a new note.

```foundation
fn NewNoteId() String
```

#### `NewNoteStore`

Makes a store over a folder, with the folders of older versions to
import from in their usual places.

```foundation
fn NewNoteStore(dir String) NoteStore
```

#### `NewOptionsSelectionRow`

Creates a selection row from app setting options: values are option
ids, texts their labels.

```foundation
fn NewOptionsSelectionRow(title String, options Vec<AppSettingOption>, current String) SelectionRow
```

#### `NewOverlaySearch`

Creates a hidden overlay search card.

```foundation
fn NewOverlaySearch() OverlaySearch
```

#### `NewPageCanvas`

Creates an A4 page with its ruler.

```foundation
fn NewPageCanvas() PageCanvas
```

#### `NewPageHero`

Creates a hero with a large icon and a title.

```foundation
fn NewPageHero(iconName String, title String) PageHero
```

#### `NewPasswordRow`

Creates a row that edits a hidden password, with a button that shows
it.

```foundation
fn NewPasswordRow(title String, value String) EntryRow
```

#### `NewPatternPad`

Creates an empty pattern pad.

```foundation
fn NewPatternPad() PatternPad
```

#### `NewPortalRequest`

Starts a portal request that has not asked anything yet.

```foundation
fn NewPortalRequest() PortalRequest
```

#### `NewPreferencesGroup`

Creates a group of rows; an empty title or description is left out.

```foundation
fn NewPreferencesGroup(title String) PreferencesGroup
```

#### `NewPreferencesPage`

Creates an empty preferences page with the standard margins.

```foundation
fn NewPreferencesPage() PreferencesPage
```

#### `NewPreferencesRow`

Creates an empty preferences row; give it a child with SetChild.

```foundation
fn NewPreferencesRow() PreferencesRow
```

#### `NewPreferencesWindow`

Creates a Preferences dialog that scrolls a page; it is meant for the
settings an app keeps outside the system Settings.

```foundation
fn NewPreferencesWindow(parent Option<Window>, page IsWidget, modal bool) AppDialog
```

#### `NewProfile`

Returns a profile with no rules and no settings.

```foundation
fn NewProfile(id String, name String, iconName String, builtin bool) Profile
```

#### `NewProfileArea`

Returns an area with no options, not yet exported.

```foundation
fn NewProfileArea(id String, label String, iconName String) ProfileArea
```

#### `NewProfileAreaInfo`

Returns an area with no options.

```foundation
fn NewProfileAreaInfo(id String, label String, iconName String) ProfileAreaInfo
```

#### `NewProfileCondition`

Returns a condition of a kind with its default values.

```foundation
fn NewProfileCondition(kind String) ProfileCondition
```

#### `NewProfileFacts`

Returns the facts of a moment with nothing connected or running.

```foundation
fn NewProfileFacts() ProfileFacts
```

#### `NewProfileOption`

Returns an option with the default range and no choices.

```foundation
fn NewProfileOption(key String, label String, kind String) ProfileOption
```

#### `NewProfileRule`

Returns an enabled rule without conditions.

```foundation
fn NewProfileRule() ProfileRule
```

#### `NewQuickSettingTile`

Creates a quick setting tile with a title and an icon.

```foundation
fn NewQuickSettingTile(title String, icon String, active bool) QuickSettingTile
```

#### `NewReadAloudButton`

Creates a read aloud button.

```foundation
fn NewReadAloudButton() ReadAloudButton
```

#### `NewRecentColorsRow`

Creates a row of up to max recent colours, filled once the colour
picker answers.

```foundation
fn NewRecentColorsRow(max i32) RecentColorsRow
```

#### `NewRibbonButton`

Creates a ribbon button; an empty action leaves the click to
OnActivated.

```foundation
fn NewRibbonButton(id String, icon String, label String, tooltip String, command String, target Option<Variant>) RibbonButton
```

#### `NewRibbonMenu`

Creates a ribbon menu button.

```foundation
fn NewRibbonMenu(id String, icon String, label String, tooltip String) RibbonMenu
```

#### `NewRibbonSelector`

Creates a ribbon selector showing widthChars characters of the chosen
option.

```foundation
fn NewRibbonSelector(id String, tooltip String, widthChars i32, icon String) RibbonSelector
```

#### `NewRibbonSeparator`

Creates a vertical separator between groups of items.

```foundation
fn NewRibbonSeparator(id String) RibbonItem
```

#### `NewRibbonToggle`

Creates a ribbon toggle; an empty action leaves the state to
OnToggled.

```foundation
fn NewRibbonToggle(id String, icon String, label String, tooltip String, command String, target Option<Variant>) RibbonToggle
```

#### `NewRibbonWidget`

Places any widget in a ribbon; with a label, a button child shows in
the More menu when it does not fit.

```foundation
fn NewRibbonWidget(id String, child IsWidget, label String, icon String) RibbonItem
```

#### `NewRulerWidget`

Creates a ruler for an A4 page with 25 mm margins.

```foundation
fn NewRulerWidget() RulerWidget
```

#### `NewScaleBin`

Creates a bin around a child, at factor 1.

```foundation
fn NewScaleBin(child IsWidget) ScaleBin
```

#### `NewScreenshotCarousel`

Creates a carousel for count screenshots; with none it stays hidden.

```foundation
fn NewScreenshotCarousel(count i32) ScreenshotCarousel
```

#### `NewScrollFade`

Creates a fade around a scrolled window.

```foundation
fn NewScrollFade(scrolled ScrolledWindow) ScrollFade
```

#### `NewSearchActions`

Starts an empty set of secondary buttons.

```foundation
fn NewSearchActions() SearchActions
```

#### `NewSearchBubble`

Creates a search bubble; an empty placeholder shows "Search…".

```foundation
fn NewSearchBubble(placeholder String) SearchBubble
```

#### `NewSearchEntry`

Creates a search field that fills its row.

```foundation
fn NewSearchEntry(placeholder String) SearchEntry
```

#### `NewSearchMetas`

Starts an empty answer to GetResultMetas.

```foundation
fn NewSearchMetas() SearchMetas
```

#### `NewSearchableExpanderRow`

Creates an expander row with a search field above a scrolling list.

```foundation
fn NewSearchableExpanderRow(title String, subtitle String, iconName String) SearchableExpanderRow
```

#### `NewSectionedList`

Creates an empty list with a search field.

```foundation
fn NewSectionedList() SectionedList
```

#### `NewSegmentedControl`

Creates the segmented control: buttons in one track with a springing
accent pill under the current one.

```foundation
fn NewSegmentedControl() Switcher
```

#### `NewSelectionItem`

Returns a choice whose value is its text.

```foundation
fn NewSelectionItem(label String) SelectionItem
```

#### `NewSelectionRow`

Creates a selection row of plain choices, each value being its text.

```foundation
fn NewSelectionRow(title String, labels List, current String) SelectionRow
```

#### `NewShadeBin`

Creates a shade bin around a child.

```foundation
fn NewShadeBin(child IsWidget) ShadeBin
```

#### `NewShellConfirmDialog`

Creates a full-screen confirmation, hidden; an empty icon or
description is left out.

```foundation
fn NewShellConfirmDialog(application Option<Application>, title String, iconName String, description String, primaryLabel String, primaryStyle ConfirmActionStyle) ShellConfirmDialog
```

#### `NewShellDialog`

Creates a shell dialog that draws its content on a card, with no
anchors.

```foundation
fn NewShellDialog(application Option<Application>) ShellDialog
```

#### `NewShortcutsDialog`

Creates a dialog listing the keyboard shortcuts of an application.
Every top-level menu of the menu bar becomes a group holding the items
that have an accelerator.

```foundation
fn NewShortcutsDialog(parent Option<Window>, application Application) AppDialog
```

#### `NewSidebarRow`

Creates a sidebar navigation row with an icon and a title.

```foundation
fn NewSidebarRow(icon String, title String) SidebarRow
```

#### `NewSidebarSectionLabel`

Creates an uppercase section heading for a sidebar.

```foundation
fn NewSidebarSectionLabel(title String) Box
```

#### `NewSidebarTabs`

Creates sidebar tabs, bound to a stack when one is given.

```foundation
fn NewSidebarTabs(stack Option<Stack>) SidebarTabs
```

#### `NewSignal`

Creates a signal without a value.

```foundation
fn NewSignal() Signal
```

#### `NewSignalOf`

Creates a signal that carries a value.

```foundation
fn NewSignalOf<T>() SignalOf<T>
```

#### `NewSkeleton`

Creates a placeholder of a shape and size; a negative width fills the
row.

```foundation
fn NewSkeleton(shape SkeletonShape, width i32, height i32) Skeleton
```

#### `NewSkeletonGrid`

Creates a grid of placeholder tiles of a size, each with an optional
caption line.

```foundation
fn NewSkeletonGrid(count u32, tileWidth i32, tileHeight i32, caption bool) FlowBox
```

#### `NewSkeletonList`

Creates a list of placeholder rows, each with an optional avatar and two
lines of different lengths.

```foundation
fn NewSkeletonList(rows u32, avatar bool) Box
```

#### `NewSnapshotCover`

Creates a widget that paints a texture at its own size, takes no room
in layout and lets every event through.

```foundation
fn NewSnapshotCover(texture Texture) CustomWidget
```

#### `NewSourceView`

Makes a source view with a new buffer.

```foundation
fn NewSourceView() SourceView
```

#### `NewSourceViewWithBuffer`

Makes a source view showing a buffer.

```foundation
fn NewSourceViewWithBuffer(buffer TextBuffer) SourceView
```

#### `NewSparkLine`

Creates a sparkline holding size points; an empty colour follows the
system accent colour.

```foundation
fn NewSparkLine(size i32, color String) SparkLine
```

#### `NewSpinRow`

Creates a row with a number field between min and max.

```foundation
fn NewSpinRow(title String, subtitle String, min f64, max f64, step f64, value f64) SpinRow
```

#### `NewSplitView`

Creates a split view of a list and a detail.

```foundation
fn NewSplitView(list IsWidget, detail IsWidget) SplitView
```

#### `NewSpringAnimation`

Creates a spring animation between two values with a Motion spring.
While Reduced Motion is on it plays a short linear change.

```foundation
fn NewSpringAnimation(from f64, to f64, spring Spring) Animation
```

#### `NewSpringAnimationWith`

Creates a spring animation with explicit physics.

```foundation
fn NewSpringAnimationWith(from f64, to f64, damping f64, stiffness f64, mass f64) Animation
```

#### `NewStartupBoot`

Creates the boot of an application whose state implements
StartupBootable. The runner posts code and code + 1, which the loop
hands to Handle.

```foundation
fn NewStartupBoot<A StartupBootable<A>>(app Application, emitter Emitter, code u64) StartupBoot<A>
```

#### `NewStartupPlan`

Creates an empty plan of a kind.

```foundation
fn NewStartupPlan<A>(kind StartupPlanKind) StartupPlan<A>
```

#### `NewStartupRequest`

Creates a request of a kind, with the URIs of files to open and a hint.

```foundation
fn NewStartupRequest(kind StartupRequestKind, files List, hint String) StartupRequest
```

#### `NewStartupRunner`

Creates a runner for a plan, posting its messages through emitter with
code and the code after it.

```foundation
fn NewStartupRunner<A>($plan StartupPlan<A>, app Application, request StartupRequest, emitter Emitter, code u64) StartupRunner<A>
```

#### `NewStateObject`

Creates a plain object to keep state on with SetObjectNumber and the
other object state calls, shared by every callback that captures it.

```foundation
fn NewStateObject() Object
```

#### `NewStatusPage`

Creates a status page with an icon, a title and a description; an
empty value leaves that part hidden.

```foundation
fn NewStatusPage(iconName String, title String, description String) StatusPage
```

#### `NewStepIsland`

Creates the bar of a flow with the titles of its steps.

```foundation
fn NewStepIsland(steps [String]) StepIsland
```

#### `NewStyleChooser`

Creates a paragraph style chooser showing Body.

```foundation
fn NewStyleChooser() StyleChooser
```

#### `NewSuggestedBubble`

Creates the highlighted text bubble that confirms an edit.

```foundation
fn NewSuggestedBubble(label String) Button
```

#### `NewSwipeAction`

Creates a swipe action.

```foundation
fn NewSwipeAction(label String, iconName String, style SwipeStyle) SwipeAction
```

#### `NewSwipeNavigation`

Wraps content with swipe navigation.

```foundation
fn NewSwipeNavigation(content IsWidget) SwipeNavigation
```

#### `NewSwitchRow`

Creates a row with a switch.

```foundation
fn NewSwitchRow(title String, subtitle String, active bool) SwitchRow
```

#### `NewTabBar`

Creates a tab bar bound to a notebook.

```foundation
fn NewTabBar(notebook Notebook) TabBar
```

#### `NewTabButton`

Creates a tab for a page.

```foundation
fn NewTabButton(page IsWidget) TabButton
```

#### `NewTabContainer`

Creates an empty tab container.

```foundation
fn NewTabContainer() TabContainer
```

#### `NewTextBubble`

Creates a text bubble for the floating bar.

```foundation
fn NewTextBubble(label String) Button
```

#### `NewTextItem`

Creates an object carrying a text, to send with a message.

```foundation
fn NewTextItem(value String) Object
```

#### `NewThemePreview`

Creates a preview with the shell and app window dark or light.

```foundation
fn NewThemePreview(shellDark bool, appDark bool) ThemePreview
```

#### `NewTileCache`

Creates an empty cache of tiles of a side in content units.

```foundation
fn NewTileCache(tileSize i32) TileCache
```

#### `NewTileTree`

Makes an empty tree.

```foundation
fn NewTileTree() TileTree
```

#### `NewTimePicker`

Creates a time picker showing an "HH:MM" time.

```foundation
fn NewTimePicker(initial String) TimePicker
```

#### `NewTimedAnimation`

Creates a timed animation between two values.

```foundation
fn NewTimedAnimation(from f64, to f64, milliseconds u32, easing Easing) Animation
```

#### `NewToast`

Makes a toast that says a message for five seconds.

```foundation
fn NewToast(title String) Toast
```

#### `NewToastBar`

Makes a toast bar that posts its messages with codes from base up to
base plus ToastCodeCount.

```foundation
fn NewToastBar(emitter Emitter, base u64) ToastBar
```

#### `NewToastHost`

Creates a toast host; pressing the action of a toast runs the handler
with the code of the toast before the toast goes away.

```foundation
fn NewToastHost($handler fn(u64) void) ToastHost
```

#### `NewToastOverlay`

Creates a toast overlay; toast actions post their code to the emitter.

```foundation
fn NewToastOverlay(emitter Emitter) ToastOverlay
```

#### `NewToastOverlayActing`

Creates a toast overlay; toast actions call the handler with their code.

```foundation
fn NewToastOverlayActing($acted fn(u64) void) ToastOverlay
```

#### `NewToolBar`

Creates a toolbar.

```foundation
fn NewToolBar() ToolBar
```

#### `NewToolPalette`

Creates an empty tool palette.

```foundation
fn NewToolPalette() ToolPalette
```

#### `NewTvTextKeys`

Makes a remote keyboard link for a window.

```foundation
fn NewTvTextKeys() TvTextKeys
```

#### `NewVariantBuilder`

Starts a container of a type such as "as", "a{sv}" or "r" for a tuple.

```foundation
fn NewVariantBuilder(kind String) VariantBuilder
```

#### `NewVelocityTracker`

Creates an empty velocity tracker.

```foundation
fn NewVelocityTracker() VelocityTracker
```

#### `NewWallpaperHelperProvider`

Creates a WallpaperHelperProvider for the given helper executable path.

```foundation
fn NewWallpaperHelperProvider(helper String) WallpaperHelperProvider
```

#### `NewWallpaperItem`

Creates an empty WallpaperItem with default values.

```foundation
fn NewWallpaperItem() WallpaperItem
```

#### `NewWallpaperProvider`

Constructs a WallpaperProvider backed by async handler callbacks.

```foundation
fn NewWallpaperProvider(id String, displayName String, requiresCredentials bool, supportsSearch bool, $onChoices fn(String, Option<Cancellable>, WallpaperChoicesReply) void, $onBrowse fn(String, String, i32, bool, Option<Cancellable>, WallpaperBrowseReply) void, $onImport fn(WallpaperItem, Option<Cancellable>, WallpaperImportReply) void) WallpaperProvider
```

#### `NewWallpaperProviderChoice`

Creates a wallpaper provider choice with the given id and display name.

```foundation
fn NewWallpaperProviderChoice(id String, name String) WallpaperProviderChoice
```

#### `NewWallpaperProviderResult`

Creates an empty WallpaperProviderResult with page count 1.

```foundation
fn NewWallpaperProviderResult() WallpaperProviderResult
```

#### `NewWatchFaceView`

Creates the drawing surface for a face or its preview.

```foundation
fn NewWatchFaceView(face WatchFaceProvider) Widget
```

#### `NewWelcomePage`

Creates a welcome page.

```foundation
fn NewWelcomePage(icon String, title String, subtitle String) WelcomePage
```

#### `NewWidgetDrawingArea`

Creates a drawing area painted by draw with the area itself, so the
painting can follow its style, and its width and height.

```foundation
fn NewWidgetDrawingArea($draw fn(Widget, Canvas, i32, i32) void) Widget
```

#### `NewWindowForm`

Starts following the form factor of a window.

```foundation
fn NewWindowForm(window IsWidget) WindowForm
```

#### `NoteAddedMessage`

Describes where text went, for a toast: the new note or the note title.

```foundation
fn NoteAddedMessage(note NoteRef, what String) String
```

#### `NoteAttachmentName`

Names an attachment with a prefix, the current time and an extension.

```foundation
fn NoteAttachmentName(prefix String, extension String) String
```

#### `NoteExtension`

The extension of the note files.

```foundation
fn NoteExtension() String
```

#### `NoteFrom`

Returns another value for the note kept by an object.

SAFETY: the pointer must be the object of a live note.

```foundation
fn NoteFrom(pointer *void) Note
```

#### `NoteSnippetOf`

Returns the lines after the title joined by spaces, without markdown,
stopping after about 160 bytes.

```foundation
fn NoteSnippetOf(body String) String
```

#### `NoteStoreFrom`

Returns another value for the store kept by an object.

SAFETY: the pointer must be the object of a live store.

```foundation
fn NoteStoreFrom(pointer *void) NoteStore
```

#### `NoteTitleOf`

Returns the first line of a note with text, without markdown.

```foundation
fn NoteTitleOf(body String) String
```

#### `NotesAvailable`

Tells whether an installed app keeps notes.

```foundation
fn NotesAvailable() bool
```

#### `NulSeparated`

Joins entries into one String, each ended by a NUL byte, as programs
take their arguments and environment.

```foundation
fn NulSeparated(entries List) String
```

#### `NullObjectPointer`

Returns an empty handle for an optional native object.

SAFETY: the result denotes absence and must never be dereferenced.

```foundation
fn NullObjectPointer() *void
```

#### `ObjectByteQueue`

Gets or creates a FIFO owned by the object.
SAFETY: instance must be live. The returned queue is borrowed until the
object is destroyed or the key is cleared.

```foundation
fn ObjectByteQueue(instance *void, key String) ByteQueue
```

#### `ObjectBytes`

Reads a snapshot placed on the object by SetObjectBytes.
SAFETY: instance must be a live GObject and key must hold bytes.

```foundation
fn ObjectBytes(instance *void, key String) Option<own Bytes>
```

#### `ObjectHandlerCount`

Returns how many handlers were added to an object under a key; the
next handler gets this number as its index.

SAFETY: the pointer must be a live GObject.

```foundation
fn ObjectHandlerCount(instance *void, key String) i32
```

#### `ObjectHas`

Tells whether a key is stored on an object.

SAFETY: the pointer must be a live GObject.

```foundation
fn ObjectHas(instance *void, key String) bool
```

#### `ObjectInt64`

Reads an integer stored with SetObjectInt64, or a fallback.

SAFETY: the pointer must be a live GObject.

```foundation
fn ObjectInt64(instance *void, key String, fallback i64) i64
```

#### `ObjectNumber`

Reads a number stored with SetObjectNumber, or a fallback.

SAFETY: the pointer must be a live GObject.

```foundation
fn ObjectNumber(instance *void, key String, fallback f64) f64
```

#### `ObjectPointer`

Returns a pointer stored with SetObjectPointer, or null.

SAFETY: the pointer must be a live GObject.

```foundation
fn ObjectPointer(instance *void, key String) *void
```

#### `ObjectPredicate`

Runs the test set with SetObjectPredicate; without one it fails.

SAFETY: the pointer must be a live GObject.

```foundation
fn ObjectPredicate(instance *void, key String, x f64, y f64) bool
```

#### `ObjectPropertiesOf`

Animates the numeric properties of an object that is not a widget.

```foundation
fn ObjectPropertiesOf(object IsObject) ObjectProperties
```

#### `ObjectText`

Reads text stored with SetObjectText, or an empty text.

SAFETY: the pointer must be a live GObject.

```foundation
fn ObjectText(instance *void, key String) String
```

#### `ObjectVariant`

Returns the variant kept on an object under a key, if any.

SAFETY: the pointer must be a live GObject.

```foundation
fn ObjectVariant(instance *void, key String) Option<Variant>
```

#### `ObjectVelocity`

Returns the velocity samples kept on an object under a key, or an empty
tracker.

SAFETY: the pointer must be a live GObject.

```foundation
fn ObjectVelocity(instance *void, key String) VelocityTracker
```

#### `ObserveBackgroundWork`

Tracks whether a bar is in view without changing any priority.

```foundation
fn ObserveBackgroundWork() BackgroundWork
```

#### `OnAccentChanged`

Calls the handler whenever the desktop accent colour changes, for as long
as the widget lives.

```foundation
fn OnAccentChanged(widget Widget, $handler fn() void) void
```

#### `OnGlassTuningChanged`

Runs a handler whenever the glass tuning changes, while the returned
watch lives.

```foundation
fn OnGlassTuningChanged($handler fn() void) GlassTuningWatch
```

#### `OnMotionChanged`

Runs a handler whenever reduced motion, the duration scale or the
paper look change; dropping the watch removes it.

```foundation
fn OnMotionChanged($handler fn() void) MotionWatch
```

#### `OnMotionChangedFor`

Runs a handler whenever the Motion settings change, for as long as a
widget lives.

```foundation
fn OnMotionChangedFor(widget IsWidget, $handler fn() void) void
```

#### `OnNextFrame`

Runs handler once, at the next frame of a widget.

```foundation
fn OnNextFrame(widget IsWidget, $handler fn() void) void
```

#### `OnObjectEvent`

Adds a handler run when EmitObjectEvent runs with the key.

SAFETY: the pointer must be a live GObject.

```foundation
fn OnObjectEvent(instance *void, key String, $handler fn() void) void
```

#### `OnObjectNumber`

Adds a handler that gets a number when EmitObjectNumber runs.

SAFETY: the pointer must be a live GObject.

```foundation
fn OnObjectNumber(instance *void, key String, $handler fn(f64) void) void
```

#### `OnObjectPointer`

Adds a handler that gets a pointer when EmitObjectPointer runs.

SAFETY: the pointer must be a live GObject.

```foundation
fn OnObjectPointer(instance *void, key String, $handler fn(*void) void) void
```

#### `OnObjectText`

Adds a handler that gets text when EmitObjectText runs with the key.

SAFETY: the pointer must be a live GObject.

```foundation
fn OnObjectText(instance *void, key String, $handler fn(String) void) void
```

#### `OnSettingsChanged`

Calls handler with the key each time a setting changes, and returns the
handler id.

```foundation
fn OnSettingsChanged(settings Settings, $handler fn(String) void) u64
```

#### `OnStyleRecolored`

Runs a handler after the shared style changes colours.

```foundation
fn OnStyleRecolored($handler fn() void) void
```

#### `OnThemeModeChanged`

Runs a handler whenever the colour mode may have changed, while the
returned watch lives.

```foundation
fn OnThemeModeChanged($handler fn() void) ThemeModeWatch
```

#### `OneTimeDomainMatches`

Tells whether a host is the domain or one of its subdomains, ignoring
case and a leading www.

```foundation
fn OneTimeDomainMatches(host String, domain String) bool
```

#### `OpenAddressBus`

Connects to the message bus at an explicit address. The returned bus is
borrowed for the duration of the callback.

```foundation
fn OpenAddressBus(address String, $done fn(Result<Bus, String>) void) void
```

#### `OpenAppSettings`

Opens the settings page of an application in the Settings app of the
shell. Returns false when the shell is not reachable.

```foundation
fn OpenAppSettings(identifier String) bool
```

#### `OpenFile`

Opens a file with the app chosen for its kind: the default for folders,
the one picked in mimeapps.list, the only app that declares the kind,
and otherwise asks with ShowOpenWithDialog, offering to remember the
choice.

```foundation
fn OpenFile(file File, parent Option<Window>) void
```

#### `OpenFileWith`

Asks which app opens a file, without offering to remember the choice
by default.

```foundation
fn OpenFileWith(file File, parent Option<Window>) void
```

#### `OrganizationPath`

Returns the device object on the system bus.

```foundation
fn OrganizationPath() String
```

#### `OrganizationService`

Returns the system service used for device management.

```foundation
fn OrganizationService() String
```

#### `OsdOverlayDefault`

Returns the shared overlay of the process.

```foundation
fn OsdOverlayDefault() OsdOverlay
```

#### `OverlaySearchFrom`

Wraps a card made by NewOverlaySearch.

```foundation
fn OverlaySearchFrom(pointer *void) OverlaySearch
```

#### `PageDirectionBetween`

Returns the direction of a move from one page position to another.

```foundation
fn PageDirectionBetween(from i32, to i32) PageDirection
```

#### `PageHeroAbove`

Returns the hero that heads a widget, or nothing.

```foundation
fn PageHeroAbove(widget IsWidget) Option<PageHero>
```

#### `PageHeroFrom`

Returns the page hero whose root box is at a pointer.

SAFETY: the pointer must be a box made by NewPageHero.

```foundation
fn PageHeroFrom(pointer *void) PageHero
```

#### `PageHeroIconSize`

The size of the icon of a page hero, in pixels.

```foundation
fn PageHeroIconSize() i32
```

#### `PageIndex`

Returns the position of a page in a stack, or -1.

```foundation
fn PageIndex(stack Stack, page *void) i32
```

#### `PageSizeBytes`

Returns the size of a memory page in bytes, as the kernel reports it.

```foundation
fn PageSizeBytes() i64
```

#### `PageTransitionDistance`

Returns how far a page slides in, in pixels.

```foundation
fn PageTransitionDistance() f64
```

#### `PageTransitionExcluded`

Tells whether page motion is kept off a stack.

```foundation
fn PageTransitionExcluded(stack Stack) bool
```

#### `ParentDirectory`

Returns the folder part of a path, or nothing when it has none.

```foundation
fn ParentDirectory(path String) String
```

#### `ParseColor`

Parses a CSS colour such as #3584e4 or rgba(0,0,0,0.5).

```foundation
fn ParseColor(spec String) Option<Color>
```

#### `ParseControlLayout`

Reads a button layout such as "close:" or ":minimize,maximize,close".

```foundation
fn ParseControlLayout(layout String) ControlLayout
```

#### `ParseNote`

Reads a note file: the front matter when present, then the markdown text.

```foundation
fn ParseNote(id String, contents String) Note
```

#### `ParseNoteTime`

Reads an ISO 8601 time as seconds since 1970, UTC when it names no
offset; 0 when it is not a time.

```foundation
fn ParseNoteTime(value String) i64
```

#### `ParseVariant`

Parses a value in the GVariant text format; an empty type infers it.

```foundation
fn ParseVariant(kind String, source String) Option<Variant>
```

#### `PasteText`

Reads the text on the clipboard of a widget's display and posts code
with it, read with ItemText. Nothing is posted when the clipboard holds
no text.

```foundation
fn PasteText(widget IsWidget, emitter Emitter, code u64) void
```

#### `PathFromUri`

Converts a file URI to a local path; nothing when it is not one.

```foundation
fn PathFromUri(uri String) String
```

#### `PathSettings`

Opens a relocatable schema at a path, when the schema is installed.

```foundation
fn PathSettings(schema String, path String) Option<Settings>
```

#### `Pi`

Returns pi.

```foundation
fn Pi() f64
```

#### `PickNote`

Opens a menu at a spot of a widget to pick a recent note, or a new one.
The handler gets the note id, or an empty id for a new note.

```foundation
fn PickNote(anchor IsWidget, x i32, y i32, $picked fn(String) void) void
```

#### `PickNoteValue`

Picks one value from two edits made from the same base: the one that
changed it, or the remote one when both did.

```foundation
fn PickNoteValue(base String, local String, remote String) String
```

#### `PlaceInParent`

Lays a transformed child out where its parent placed it, margins
included, as measured now.

```foundation
fn PlaceInParent(transform ChildTransform) void
```

#### `PlainMarkupText`

Returns the text of valid Pango markup without formatting.

```foundation
fn PlainMarkupText(markup String) Option<String>
```

#### `PopoverMotionOrigin`

Returns the point a popover grows from for the side it opens on: the
edge nearest its anchor.

```foundation
fn PopoverMotionOrigin(position PositionType) MotionOrigin
```

#### `PopupAppMenu`

Opens the menu bar of an application in a popover below an anchor,
styled like the App Menu bubble. The popover goes away when closed.

```foundation
fn PopupAppMenu(application Application, anchor IsWidget) bool
```

#### `PopupAppMenuAt`

Opens the menu bar of an application as a popover on a widget; tells
whether there was one.

```foundation
fn PopupAppMenuAt(application Application, anchor IsWidget) bool
```

#### `PortalRequestFrom`

Returns the portal request whose state object is at a pointer.

SAFETY: the pointer must be the state of a live request.

```foundation
fn PortalRequestFrom(pointer *void) PortalRequest
```

#### `Power`

Raises a number to a power.

```foundation
fn Power(base f64, power f64) f64
```

#### `PreferencesGroupFrom`

Returns the group whose root box is at a pointer.

SAFETY: the pointer must be a box made by NewPreferencesGroup.

```foundation
fn PreferencesGroupFrom(pointer *void) PreferencesGroup
```

#### `PreferencesRowOf`

Returns the preferences row behind any list row.

```foundation
fn PreferencesRowOf(row IsWidget) PreferencesRow
```

#### `PrepareBubble`

Gives a widget the look of a bubble in a bubble row.

```foundation
fn PrepareBubble(widget IsWidget) void
```

#### `ProcessCommandName`

Returns the command name of a process, or "" when it is gone.

```foundation
fn ProcessCommandName(pid i32) String
```

#### `ProcessExecutableName`

Returns the file name of the program a process runs, or "" when it
cannot be read.

```foundation
fn ProcessExecutableName(pid i32) String
```

#### `ProcessId`

Returns the id of the running process.

```foundation
fn ProcessId() i32
```

#### `ProfileAllDays`

Returns the day mask of a condition that holds every day.

```foundation
fn ProfileAllDays() i32
```

#### `ProfileAreaAgent`

Returns the id of the agent area.

```foundation
fn ProfileAreaAgent() String
```

#### `ProfileAreaAppPrefix`

Returns the prefix of the areas apps register.

```foundation
fn ProfileAreaAppPrefix() String
```

#### `ProfileAreaAppearance`

Returns the id of the appearance area.

```foundation
fn ProfileAreaAppearance() String
```

#### `ProfileAreaApps`

Returns the id of the apps and windows area.

```foundation
fn ProfileAreaApps() String
```

#### `ProfileAreaAudio`

Returns the id of the sound area.

```foundation
fn ProfileAreaAudio() String
```

#### `ProfileAreaBluetooth`

Returns the id of the Bluetooth area.

```foundation
fn ProfileAreaBluetooth() String
```

#### `ProfileAreaDisplay`

Returns the id of the display area.

```foundation
fn ProfileAreaDisplay() String
```

#### `ProfileAreaDock`

Returns the id of the dock area.

```foundation
fn ProfileAreaDock() String
```

#### `ProfileAreaEnergy`

Returns the id of the energy area.

```foundation
fn ProfileAreaEnergy() String
```

#### `ProfileAreaInfoFromData`

Reads an area from JSON text.

```foundation
fn ProfileAreaInfoFromData(data String) Option<ProfileAreaInfo>
```

#### `ProfileAreaInfoFromJson`

Reads an area from a JSON object, or nothing without an id.

```foundation
fn ProfileAreaInfoFromJson(&object Object) Option<ProfileAreaInfo>
```

#### `ProfileAreaInfosFromData`

Reads a list of areas from a JSON array; unreadable items are skipped.

```foundation
fn ProfileAreaInfosFromData(data String) Vec<ProfileAreaInfo>
```

#### `ProfileAreaInterface`

Returns the D-Bus interface a settings area implements.

```foundation
fn ProfileAreaInterface() String
```

#### `ProfileAreaLabel`

Returns the label of a settings area.

```foundation
fn ProfileAreaLabel(id String) String
```

#### `ProfileAreaLauncher`

Returns the id of the launcher area.

```foundation
fn ProfileAreaLauncher() String
```

#### `ProfileAreaNotifications`

Returns the ids of the setting areas a profile can change.

```foundation
fn ProfileAreaNotifications() String
```

#### `ProfileAreaPathPrefix`

Returns the object path settings areas are exported under.

```foundation
fn ProfileAreaPathPrefix() String
```

#### `ProfileAreaPathSegment`

Returns the object path segment of an area id: letters and digits kept,
everything else turned into underscores.

```foundation
fn ProfileAreaPathSegment(id String) String
```

#### `ProfileAreaPrinter`

Returns the id of the printing area.

```foundation
fn ProfileAreaPrinter() String
```

#### `ProfileAreaState`

Returns the id of the area that keeps state between activations.

```foundation
fn ProfileAreaState() String
```

#### `ProfileAreaSystem`

Returns the id of the system area.

```foundation
fn ProfileAreaSystem() String
```

#### `ProfileAreaVpn`

Returns the id of the VPN area.

```foundation
fn ProfileAreaVpn() String
```

#### `ProfileAreaWidgets`

Returns the id of the widgets area.

```foundation
fn ProfileAreaWidgets() String
```

#### `ProfileBoolValue`

Writes a boolean as a JSON value.

```foundation
fn ProfileBoolValue(value bool) String
```

#### `ProfileConditionFromJson`

Reads a condition from a JSON object, or nothing when its type is
missing or unknown.

```foundation
fn ProfileConditionFromJson(&object Object) Option<ProfileCondition>
```

#### `ProfileConditionKindKnown`

Tells whether an id names a condition kind.

```foundation
fn ProfileConditionKindKnown(id String) bool
```

#### `ProfileConditionKindLabel`

Returns the label of a condition kind.

```foundation
fn ProfileConditionKindLabel(kind String) String
```

#### `ProfileConditionKinds`

Returns the ids of the condition kinds, in the order the editor lists
them.

```foundation
fn ProfileConditionKinds() List
```

#### `ProfileDaysText`

Describes a day mask, such as "on weekdays".

```foundation
fn ProfileDaysText(days i32) String
```

#### `ProfileDescribeCondition`

Describes a condition in a sentence.

```foundation
fn ProfileDescribeCondition(condition ProfileCondition) String
```

#### `ProfileDescribeRule`

Describes a rule as its conditions joined by "and".

```foundation
fn ProfileDescribeRule(rule ProfileRule) String
```

#### `ProfileDisplayName`

Returns the name to show for a profile, translated for built-in ones.

```foundation
fn ProfileDisplayName(profile Profile) String
```

#### `ProfileDoubleValue`

Writes a number as a JSON value.

```foundation
fn ProfileDoubleValue(value f64) String
```

#### `ProfileFormatMinute`

Writes a minute of the day as HH:MM.

```foundation
fn ProfileFormatMinute(minute i32) String
```

#### `ProfileFormatVersion`

Returns the version of the profile file format.

```foundation
fn ProfileFormatVersion() i64
```

#### `ProfileFromData`

Reads a profile from JSON text.

```foundation
fn ProfileFromData(data String) Option<Profile>
```

#### `ProfileFromJson`

Reads a profile from a JSON object, or nothing without an id.

```foundation
fn ProfileFromJson(&object Object) Option<Profile>
```

#### `ProfileIntValue`

Writes an integer as a JSON value.

```foundation
fn ProfileIntValue(value i64) String
```

#### `ProfileListContains`

Tells whether a list holds an item containing the needle, ignoring case;
an empty needle matches any non-empty list.

```foundation
fn ProfileListContains(list List, needle String) bool
```

#### `ProfileNormalizeValue`

Returns a JSON value as compact text; text that is not JSON becomes a
JSON string.

```foundation
fn ProfileNormalizeValue(json String) String
```

#### `ProfileNotificationsRules`

Returns the notification rules value of a built-in profile.

```foundation
fn ProfileNotificationsRules(timeSensitive bool, repeatedCalls bool, badges bool, muteSounds bool) String
```

#### `ProfileOptionFromJson`

Reads an option from a JSON object, or nothing without a key.

```foundation
fn ProfileOptionFromJson(&object Object) Option<ProfileOption>
```

#### `ProfileOptionKind`

Returns the id of an option kind, falling back to structured.

```foundation
fn ProfileOptionKind(id String) String
```

#### `ProfileParseMinute`

Reads HH:MM as a minute of the day, or the fallback when it is not a
valid time.

```foundation
fn ProfileParseMinute(value String, fallback i32) i32
```

#### `ProfileRuleFromJson`

Reads a rule from a JSON object; unreadable conditions are skipped.

```foundation
fn ProfileRuleFromJson(&object Object) ProfileRule
```

#### `ProfileSameValue`

Tells whether two JSON values are equal; nothing equals only nothing.

```foundation
fn ProfileSameValue(first Option<String>, second Option<String>) bool
```

#### `ProfileSetDefaults`

Returns the built-in profiles: Work, Evening, Game, Presentation and
Sleep.

```foundation
fn ProfileSetDefaults() ProfileSet
```

#### `ProfileSetFromData`

Reads a profile set, or nothing when the text is not a profile file of
a version this code reads. Profiles with a repeated id are skipped.

```foundation
fn ProfileSetFromData(data String) Option<ProfileSet>
```

#### `ProfileStringValue`

Writes a string as a JSON value.

```foundation
fn ProfileStringValue(value String) String
```

#### `ProfilesClientDefault`

Returns the profiles client of the process, connected on first use.

```foundation
fn ProfilesClientDefault() ProfilesClient
```

#### `ProfilesServiceInterface`

Returns the D-Bus interface of the profiles service.

```foundation
fn ProfilesServiceInterface() String
```

#### `ProfilesServiceName`

Returns the bus name of the profiles service.

```foundation
fn ProfilesServiceName() String
```

#### `ProfilesServicePath`

Returns the object path of the profiles service.

```foundation
fn ProfilesServicePath() String
```

#### `PushAlphaMask`

Starts an alpha mask: what is drawn until the first Pop is the mask,
what is drawn until the second Pop is the content it reveals.

```foundation
fn PushAlphaMask(snapshot Snapshot) void
```

#### `PushBorderClip`

Clips what follows to a border box with its own corner radii, until Pop.

```foundation
fn PushBorderClip(snapshot Snapshot, box BorderBox) void
```

#### `PushCornerClip`

Clips a snapshot with separate horizontal and vertical radii
for each corner, clockwise from the top left.

```foundation
fn PushCornerClip(snapshot Snapshot, bounds [12]f32) void
```

#### `PushSpark`

Adds a point in the range 0 to 1 and redraws the line.

```foundation
fn PushSpark(line SparkLine, value f64) void
```

#### `QuickNoteId`

The id of the note shown by the quick notes widget.

```foundation
fn QuickNoteId() String
```

#### `QuickSettingTileFrom`

Wraps a button made by NewQuickSettingTile.

```foundation
fn QuickSettingTileFrom(pointer *void) QuickSettingTile
```

#### `RadialGradient`

Paints a circular gradient from the centre to the outer radius.

```foundation
fn RadialGradient(snapshot Snapshot, x f64, y f64, radius f64, stops Vec<ColorStop>) void
```

#### `ReadAloudButtonFrom`

Wraps a button made by NewReadAloudButton.

```foundation
fn ReadAloudButtonFrom(pointer *void) ReadAloudButton
```

#### `ReadBackgroundEffect`

Reads the background effect from settings, Disabled when they lack the
key or ask for the plain look.

```foundation
fn ReadBackgroundEffect(settings Option<Settings>) BackgroundEffectMode
```

#### `ReadBackgroundStrength`

Reads the blur strength from 0 to 100 from settings, or from the
desktop settings when none are given, 60 when the key is missing.

```foundation
fn ReadBackgroundStrength(settings Option<Settings>) i32
```

#### `ReadCommandBlock`

Reads one complete record from a child process. End of stream, cancellation
and short reads yield None.

```foundation
fn ReadCommandBlock(process CommandProcess, length u64, stop Cancellable, $done fn(Option<own Bytes>) void) void
```

#### `ReadOrganization`

Reads enrollment only when the agent is present or activatable.

```foundation
fn ReadOrganization(bus Bus, $done fn(OrganizationDevice) void) void
```

#### `ReadTextFile`

Reads a whole text file; nothing when it cannot be read.

```foundation
fn ReadTextFile(path String) String
```

#### `ReadableAccent`

Returns the accent, lightened on dark surfaces or darkened on light
ones until it reaches a contrast of 3 with the window background.

```foundation
fn ReadableAccent(hex String, dark bool) String
```

#### `RecentDocumentsFor`

Lists the recent documents an app opened, newest first and at most
limit of them. The app is named by its program and its desktop id
without ".desktop"; local files that no longer exist are left out.

```foundation
fn RecentDocumentsFor(executable String, appId String, limit i32) Vec<RecentDocument>
```

#### `RecordStartupProfile`

Folds the times of a finished start-up into a profile and writes it
on a worker thread.

```foundation
fn RecordStartupProfile<A>(&profile StartupProfile, &runner StartupRunner<A>) void
```

#### `RedirectProcessLog`

Sends both output streams to a newly truncated session log.

```foundation
fn RedirectProcessLog(path String) bool
```

#### `RegisterHubCardProvider`

Registers a renderer for Hub items in the current application.
The most recently registered matching provider builds the card.

```foundation
fn RegisterHubCardProvider($handles fn(Variant) bool, $build fn(Variant, HubCardActions) Widget) void
```

#### `RegisterPluginWallpaper`

Keeps the registered provider on its plugin until deactivation.

```foundation
fn RegisterPluginWallpaper(plugin Object, context Object, provider WallpaperProvider) void
```

#### `RegisterProfileArea`

Exports an app's settings area and registers it with the profiles
service, so profiles can change it. The area stays exported while the
returned value is kept, even when the service does not take it; the
handler learns whether it did.

```foundation
fn RegisterProfileArea(area ProfileArea, $read fn(String) Option<String>, $write fn(String, String) void, $done fn(bool) void) Option<own Export>
```

#### `RegisterToolbar`

Records that an app has a toolbar whose style can be chosen.

```foundation
fn RegisterToolbar(appId String) void
```

#### `RelativeLuminance`

Returns the WCAG relative luminance of a colour, from 0 to 1.

```foundation
fn RelativeLuminance(color Color) f64
```

#### `RemoteActionGroup`

Opens the actions associated with a remote menu.

```foundation
fn RemoteActionGroup(bus Bus, name String, path String) Option<ActionGroup>
```

#### `RemoteMenu`

Opens the menu published at the given bus address.

```foundation
fn RemoteMenu(bus Bus, name String, path String) Option<MenuModel>
```

#### `RemoveFile`

Removes a file; tells whether it went away.

```foundation
fn RemoveFile(path String) bool
```

#### `RemoveGlass`

Removes the glass behind a widget.

```foundation
fn RemoveGlass(widget IsWidget) void
```

#### `RemoveObjectHandler`

Removes the handler with an index under a key and releases it.

SAFETY: the pointer must be a live GObject.

```foundation
fn RemoveObjectHandler(instance *void, key String, index i32) void
```

#### `RemoveObjectSource`

Removes the main loop source whose id is stored as a number under key,
if any, and clears the key.

SAFETY: the pointer must be a live GObject.

```foundation
fn RemoveObjectSource(instance *void, key String) void
```

#### `RemovePluginWallpaper`

Removes only the instance registered by this plugin.

```foundation
fn RemovePluginWallpaper(plugin Object, id String) void
```

#### `RenderWindow`

Renders a mapped window into a texture, or none when it cannot draw.

```foundation
fn RenderWindow(window Window) Option<Texture>
```

#### `ReplyIntent`

Answers an intent with a JSON result.

```foundation
fn ReplyIntent(call AgentCall, result String) void
```

#### `ReplySearchCopy`

Answers ActivateResult or ActivateAction by asking the shell to copy
text. A sensitive text is tagged so clipboard managers skip it;
clearAfter is the number of seconds before the shell clears it, or 0
to keep it.

```foundation
fn ReplySearchCopy(call SearchCall, copied String, sensitive bool, clearAfter u32) void
```

#### `ReplySearchDone`

Answers ActivateResult or ActivateAction when the app handled it, and
LaunchSearch.

```foundation
fn ReplySearchDone(call SearchCall) void
```

#### `ReplySearchMetas`

Answers GetResultMetas.

```foundation
fn ReplySearchMetas(call SearchCall, &metas SearchMetas) void
```

#### `ReplySearchResults`

Answers GetInitialResultSet or GetSubsearchResultSet.

```foundation
fn ReplySearchResults(call SearchCall, ids List) void
```

#### `ReserveStartEdge`

Keeps the start edge of a hosted window from the system back gesture,
so a swipe there opens the sidebar drawer.

```foundation
fn ReserveStartEdge(window IsWidget, reserved bool) bool
```

#### `ResetSandboxPermission`

Restores a declared permission or revokes a file picker grant.

```foundation
fn ResetSandboxPermission(app SandboxApp, permission SandboxPermission) bool
```

#### `ResetSandboxPermissions`

Restores app defaults without revoking file picker grants.

```foundation
fn ResetSandboxPermissions(app SandboxApp) bool
```

#### `ResetSettings`

Resets every key of a schema to its default.

```foundation
fn ResetSettings(settings Settings, schema String) void
```

#### `ResolveAppLink`

Returns the application to open a URI with, the URI dropped when it
takes none, or its Store page when it is not installed. An empty URI
just starts the application.

```foundation
fn ResolveAppLink(appId String, uri String) Option<AppLink>
```

#### `ResolveIconThemeFor`

Maps the brand icon pack to its variant for an accent colour, and returns
any other icon theme unchanged.

```foundation
fn ResolveIconThemeFor(theme String, accent String) String
```

#### `RestEpsilon`

Returns the distance below which a spring counts as settled.

```foundation
fn RestEpsilon() f64
```

#### `ResumeAgentCall`

Takes back a call kept with KeepAgentCall.

SAFETY: the pointer must come from KeepAgentCall and not be used again.

```foundation
fn ResumeAgentCall(kept *void) AgentCall
```

#### `Reveal`

Fades a widget in; a motion bin around it also slides or grows it with
the preset.

```foundation
fn Reveal(widget IsWidget, preset Preset, delay u32) AnimationGroup
```

#### `RevealSkeleton`

Fades a placeholder out and the real content in.

```foundation
fn RevealSkeleton(placeholder IsWidget, content IsWidget) AnimationGroup
```

#### `RgbToHsv`

Converts red, green and blue from 0 to 1 into hue, saturation and value.

```foundation
fn RgbToHsv(red f64, green f64, blue f64) Hsv
```

#### `Rgba`

Creates a colour from its components, each from 0 to 1.

```foundation
fn Rgba(red f64, green f64, blue f64, alpha f64) Color
```

#### `RoundToInt`

Rounds a number to the nearest integer, clamped to the i32 range.

```foundation
fn RoundToInt(value f64) i32
```

#### `RoundToUnsigned`

Rounds a number to the nearest unsigned integer, clamped at zero.

```foundation
fn RoundToUnsigned(value f64) u32
```

#### `RoundedRectangle`

Adds a rectangle with rounded corners to the path, the radius kept
within half the shorter side.

```foundation
fn RoundedRectangle(canvas Canvas, x f64, y f64, width f64, height f64, radius f64) void
```

#### `RowHasAction`

Tells whether something happens when an action row is activated.

```foundation
fn RowHasAction(widget IsWidget) bool
```

#### `RowKind`

Returns the kind of a preferences row: switch, expander, spin, entry,
or empty for a plain row.

```foundation
fn RowKind(widget IsWidget) String
```

#### `RowSwipeOf`

Returns the swipe actions of a row, wrapping its content the first time.

```foundation
fn RowSwipeOf(row IsWidget) RowSwipe
```

#### `RowSwitch`

Returns the switch of a row made by NewSwitchRow, or nothing.

```foundation
fn RowSwitch(widget IsWidget) Option<Switch>
```

#### `RunApplication`

Runs the application through GLib, which takes the bus name, hands the
command line to an instance that already runs, or emits startup and the
command line here. The first instance holds itself and calls serve,
which runs the application loop with Runtime.Next and returns the exit
status. The work already due runs while serve still holds what it
captured; then GLib emits shutdown and leaves the bus, and the work that
frees runs before this returns, so nothing the application held
outlives it. Returns the status of serve, or the one the running
instance gave.

```foundation
fn RunApplication($application Application, arguments List, $serve fn(Application) i32) i32
```

#### `RunCancellable`

Keeps a worker cancellation request alive through the blocking call.

```foundation
fn RunCancellable<T>(stop Cancellable, $work transferable fn(Cancellable) T, $done fn(T) void) bool
```

#### `RunCommand`

Runs a program to completion and collects its output. It blocks, so
call it from a worker thread.

```foundation
fn RunCommand(argv List, flags u32) Result<CommandResult, String>
```

#### `RunCommandCancellable`

Runs a command without pipes and terminates the child on cancellation.

```foundation
fn RunCommandCancellable(argv List, flags u32, stop Cancellable) bool
```

#### `RunCommandWithInput`

Feeds a command on a worker thread without collecting its output.
An empty environment inherits the caller's environment.

```foundation
fn RunCommandWithInput(argv List, input String, environment List) Result<CommandResult, String>
```

#### `RunInThread`

Runs work on a worker thread, then done on the thread of the default
main context. Work must only touch values that are safe to share, such
as data it hands to done through a state object. Returns false when the
job could not be queued.

```foundation
fn RunInThread($work fn() void, $done fn() void) bool
```

#### `RunSnapshotCrossfade`

Pictures every visible window, runs a change at once, then fades the
pictures out over the new state. With reduced motion, or without a
display, the change just runs.

```foundation
fn RunSnapshotCrossfade($change fn() void, milliseconds u32) void
```

#### `RunWithResult`

Runs work on a worker thread, then hands what it returns to done on the
thread of the default main context. Work must not touch widgets. Returns
false when the job could not be queued.

```foundation
fn RunWithResult<T>($work transferable fn() T, $done fn(T) void) bool
```

#### `RunningSandboxApps`

Returns the unique origins of running containers.

```foundation
fn RunningSandboxApps() List
```

#### `SafeSetString`

Writes a string key, or warns and does nothing when the schema has no
such key.

```foundation
fn SafeSetString(settings Settings, key String, value String) bool
```

#### `SafeSetStrings`

Writes a string list key, or warns and does nothing when the schema has
no such key.

```foundation
fn SafeSetStrings(settings Settings, key String, values List) bool
```

#### `SafeSetValue`

Writes a key of any type, or warns and does nothing when the schema has
no such key.

```foundation
fn SafeSetValue(settings Settings, key String, value Variant) bool
```

#### `SafeSettings`

Opens a settings schema when it is installed.

```foundation
fn SafeSettings(schema String) Option<Settings>
```

#### `SandboxAppForDesktop`

Resolves portal and desktop aliases, including exported cpak launchers.

```foundation
fn SandboxAppForDesktop(desktopId String) Option<SandboxApp>
```

#### `SandboxAppIdForPid`

Resolves a process to its Flatpak scope or the nearest cpak container.

```foundation
fn SandboxAppIdForPid(pid i32) String
```

#### `SandboxApps`

Returns installed apps in configured backend order.

```foundation
fn SandboxApps() Vec<SandboxApp>
```

#### `SandboxDomains`

Returns the domain allow list for a cpak application.

```foundation
fn SandboxDomains(app SandboxApp) List
```

#### `SandboxFilesystemLabel`

Describes a filesystem token, including read-only and create modes.

```foundation
fn SandboxFilesystemLabel(token String) String
```

#### `SandboxGrantList`

Returns the file picker grants for an app as a cacheable snapshot.

```foundation
fn SandboxGrantList(app SandboxApp) String
```

#### `SandboxGroupTitle`

Returns the heading of a sandbox section.

```foundation
fn SandboxGroupTitle(group String) String
```

#### `SandboxGroups`

Returns the sandbox sections in display order.

```foundation
fn SandboxGroups() List
```

#### `SandboxPermissions`

Reads the permissions currently effective for the app.

```foundation
fn SandboxPermissions(app SandboxApp) Vec<SandboxPermission>
```

#### `SandboxPermissionsWithGrants`

Reads permissions using a previously fetched list of file picker grants.

```foundation
fn SandboxPermissionsWithGrants(app SandboxApp, grants String) Vec<SandboxPermission>
```

#### `SaveClipboardImage`

Saves the clipboard image as a PNG file in folder, then posts code
with a text item "tag\npath"; the path is empty when it failed.

```foundation
fn SaveClipboardImage(widget IsWidget, folder String, tag String, emitter Emitter, code u64) void
```

#### `SchemaKeys`

Returns every key of an installed schema.

```foundation
fn SchemaKeys(schema String) List
```

#### `ScreenshotCarouselFrom`

Wraps a carousel made by NewScreenshotCarousel.

```foundation
fn ScreenshotCarouselFrom(pointer *void) ScreenshotCarousel
```

#### `SearchBubbleOf`

Wraps a search bubble found by walking the tree.

```foundation
fn SearchBubbleOf(widget IsWidget) SearchBubble
```

#### `SearchCallOf`

Reads a desktop search call that came with a message.

```foundation
fn SearchCallOf(item Object) SearchCall
```

#### `SectionedListFrom`

Wraps a list made by NewSectionedList.

```foundation
fn SectionedListFrom(pointer *void) SectionedList
```

#### `SelectRowLabel`

Selects an option by its visible label and notifies the row's handlers.

```foundation
fn SelectRowLabel(row SelectionRow, label String) bool
```

#### `SelectionLabels`

Returns all labels in selection order, including hidden search results.

```foundation
fn SelectionLabels(row SelectionRow) List
```

#### `SelectionRowFrom`

Returns the selection row whose list row is at a pointer.

SAFETY: the pointer must be a list row made by NewDetailedSelectionRow.

```foundation
fn SelectionRowFrom(pointer *void) SelectionRow
```

#### `SessionBus`

Opens the session bus.

```foundation
fn SessionBus() Option<Bus>
```

#### `SetAccessibleLabel`

Gives a widget an accessible label for screen readers.

```foundation
fn SetAccessibleLabel(widget IsWidget, label String) void
```

#### `SetClampMaximum`

Sets the widest a clamp lets its child grow.

```foundation
fn SetClampMaximum(clamp IsWidget, maximum i32) void
```

#### `SetDefaultAppForType`

Makes an application the default for a content type; returns the error,
or empty.

```foundation
fn SetDefaultAppForType(id String, mime String) String
```

#### `SetDragIconFitted`

Sets a drag icon from a paintable held at its centre, scaled down to fit
a square of maxSide when larger.

```foundation
fn SetDragIconFitted(source DragSource, widget IsWidget, paintable Paintable, maxSide f64) void
```

#### `SetDragIconSnapshot`

Uses a still image of a widget, as it looks now, as the drag icon held at
its centre; tells whether the widget had a size to capture.

```foundation
fn SetDragIconSnapshot(source DragSource, widget IsWidget) bool
```

#### `SetEnvironment`

Sets one NAME=value entry in an environment list, replacing an old one.

```foundation
fn SetEnvironment(entries List, name String, value String) List
```

#### `SetFocusRingTarget`

Draws the focus ring of a widget around another widget, such as the
card that holds it.

```foundation
fn SetFocusRingTarget(focus IsWidget, target IsWidget) void
```

#### `SetListKey`

Tags a row so a rebuild recognizes it across new widgets.

```foundation
fn SetListKey(row IsWidget, key String) void
```

#### `SetMediaPlayerCardAlwaysVisible`

Keeps a media player card shown while nothing plays, or lets it hide.

```foundation
fn SetMediaPlayerCardAlwaysVisible(card IsWidget, always bool) void
```

#### `SetMediaStreamControl`

Lets media player cards find and mute the audio streams of a player,
matched by process id or by name hints. The control calls
MediaStreamsChanged when its streams change.

```foundation
fn SetMediaStreamControl($find fn(i32, List) MediaStreams, $mute fn(i32, List, bool) void) void
```

#### `SetMigrationStateful`

Lets a widget move with a state of its own: save returns it, or
nothing when there is nothing to keep, and restore puts it back.

```foundation
fn SetMigrationStateful(widget IsWidget, $save fn() Option<Variant>, $restore fn(Variant) void) void
```

#### `SetMotionDurationScale`

Changes the factor every duration is multiplied by.

```foundation
fn SetMotionDurationScale(scale f64) void
```

#### `SetMotionPaused`

Pauses or resumes every animation.

```foundation
fn SetMotionPaused(paused bool) void
```

#### `SetMotionReduced`

Turns reduced motion on or off for the desktop.

```foundation
fn SetMotionReduced(reduce bool) void
```

#### `SetObjectBytes`

Stores an immutable snapshot for this object's lifetime.
SAFETY: instance must be a live GObject.

```foundation
fn SetObjectBytes(instance *void, key String, data Bytes) bool
```

#### `SetObjectInt64`

Stores a 64-bit integer on an object, kept until the object dies.

SAFETY: the pointer must be a live GObject.

```foundation
fn SetObjectInt64(instance *void, key String, value i64) void
```

#### `SetObjectNumber`

Stores a number on an object, kept until the object dies.

SAFETY: the pointer must be a live GObject.

```foundation
fn SetObjectNumber(instance *void, key String, value f64) void
```

#### `SetObjectPointer`

Stores a pointer on an object under a key, without owning it.

SAFETY: the pointer must be a live GObject.

```foundation
fn SetObjectPointer(instance *void, key String, value *void) void
```

#### `SetObjectPredicate`

Sets the test kept on an object under a key, replacing the previous one.

SAFETY: the pointer must be a live GObject.

```foundation
fn SetObjectPredicate(instance *void, key String, $predicate fn(f64, f64) bool) void
```

#### `SetObjectReference`

Keeps a reference on another object under a key until the object dies.

SAFETY: both pointers must be live GObjects.

```foundation
fn SetObjectReference(instance *void, key String, other *void) void
```

#### `SetObjectText`

Stores text on an object, kept until the object dies.

SAFETY: the pointer must be a live GObject.

```foundation
fn SetObjectText(instance *void, key String, value String) void
```

#### `SetObjectVariant`

Keeps a variant on an object under a key, replacing the one kept before.

SAFETY: the pointer must be a live GObject.

```foundation
fn SetObjectVariant(instance *void, key String, value Variant) void
```

#### `SetObjectVelocity`

Keeps velocity samples on an object under a key until it dies.

SAFETY: the pointer must be a live GObject.

```foundation
fn SetObjectVelocity(instance *void, key String, tracker VelocityTracker) void
```

#### `SetSandboxDomains`

Replaces the cpak network allow list. An empty list allows all domains.

```foundation
fn SetSandboxDomains(app SandboxApp, domains List) bool
```

#### `SetSandboxPermission`

Allows or blocks one editable permission.

```foundation
fn SetSandboxPermission(app SandboxApp, permission SandboxPermission, enabled bool) bool
```

#### `SetScaleFactorOf`

Changes the scale factor of the bin a widget pointer refers to.

```foundation
fn SetScaleFactorOf(owner *void, factor f64) void
```

#### `SetScaleFormat`

Shows the value of a scale as the format function writes it.

```foundation
fn SetScaleFormat(scale IsScale, $format fn(f64) String) void
```

#### `SetSettingsStrings`

Writes a list of strings.

```foundation
fn SetSettingsStrings(settings Settings, key String, values List) void
```

#### `SetSettingsValue`

Writes a key from a variant; false when the value does not fit the key.

```foundation
fn SetSettingsValue(settings Settings, key String, value Variant) bool
```

#### `SetSourceBufferLanguage`

Highlights a text buffer with a language from the definition folders,
such as "c" or "python"; "" stops highlighting. The buffer keeps its
style scheme, or uses the desktop's terminal theme when it has none.

```foundation
fn SetSourceBufferLanguage(buffer TextBuffer, id String) void
```

#### `SetSourceBufferLanguageForFile`

Picks the language of a buffer from a file name, and returns its id,
or "" when no language fits.

```foundation
fn SetSourceBufferLanguageForFile(buffer TextBuffer, fileName String) String
```

#### `SetSourceBufferStyleScheme`

Colours a buffer with a style scheme by id from the scheme folders, or
a "sinty-" scheme made from a terminal theme.

```foundation
fn SetSourceBufferStyleScheme(buffer TextBuffer, id String) void
```

#### `SetSourceBufferStyleSchemeXml`

Colours a buffer with a style scheme given as XML text.

```foundation
fn SetSourceBufferStyleSchemeXml(buffer TextBuffer, source String) void
```

#### `SetSpellLanguage`

Spell checks a field in one language, such as en_US, instead of the
languages of the desktop; an empty language goes back to them.

```foundation
fn SetSpellLanguage(widget IsWidget, language String) void
```

#### `SetSystemThemeName`

Writes gtk-theme-name for a GTK version directory in settings.ini.

```foundation
fn SetSystemThemeName(version String, theme String) void
```

#### `SetThemeOverride`

Forces a colour mode when the desktop schema is missing, as when an
app runs outside Singularity.

```foundation
fn SetThemeOverride(mode ColorMode) void
```

#### `SetWatchFaceValue`

Stores one customization and notifies the provider's views.

```foundation
fn SetWatchFaceValue(face WatchFaceProvider, key String, value String) void
```

#### `SetWidgetCss`

Gives a widget a CSS class and rules of its own, such as a colour read
at run time, at application priority.

```foundation
fn SetWidgetCss(widget IsWidget, className String, css String) void
```

#### `SetWindowBandColor`

Sets the colour a window paints behind the band under its bubbles, or
none when empty.

```foundation
fn SetWindowBandColor(window IsWidget, spec String) void
```

#### `SetWindowBorderWidget`

Hands the frame of a window to the toolkit, so the compositor sees its
rounded card as the window.

```foundation
fn SetWindowBorderWidget(window IsWidget, frame IsWidget) bool
```

#### `SettingsAcceptsString`

Tells whether a string is allowed by the installed settings schema.

```foundation
fn SettingsAcceptsString(settings Settings, key String, value String) bool
```

#### `SettingsStrings`

Reads a list of strings.

```foundation
fn SettingsStrings(settings Settings, key String) List
```

#### `SettingsValue`

Reads a key as a variant; nothing when the key does not exist.

```foundation
fn SettingsValue(settings Settings, key String) Option<Variant>
```

#### `ShareWallpaperRegistry`

Shares the desktop registry with plugins loaded in separate modules.

```foundation
fn ShareWallpaperRegistry(context Object) void
```

#### `SharedClockDefault`

Returns the clock shared by the whole process.

```foundation
fn SharedClockDefault() SharedClock
```

#### `SharedCompute`

Returns the shared computation cache of this process. Call it first on
the main thread; workers then capture the value it returns.

```foundation
fn SharedCompute() Compute
```

#### `SharedStateObject`

Returns the shared state object stored at an address, creating it on
first use and keeping it for the life of the process.

SAFETY: main thread only; the address must be a process-wide variable.

```foundation
fn SharedStateObject(slot *usize) *void
```

#### `ShellConfirmDialogFrom`

Returns the confirmation whose window is at a pointer.

SAFETY: the pointer must be a window made by NewShellConfirmDialog.

```foundation
fn ShellConfirmDialogFrom(pointer *void) ShellConfirmDialog
```

#### `ShellDialogFrom`

Returns the shell dialog whose window is at a pointer.

SAFETY: the pointer must be a window made by a shell dialog constructor.

```foundation
fn ShellDialogFrom(pointer *void) ShellDialog
```

#### `ShellSplit`

Splits a command line the way a shell would; empty when it cannot.

```foundation
fn ShellSplit(command String) List
```

#### `ShowNote`

Shows a note in the notes app.

```foundation
fn ShowNote(noteId String) void
```

#### `ShowOpenWithDialog`

Asks which app opens a file, listing the suggested apps, the others that
declare the kind of file and then every app. The handler gets the chosen
app and whether to make it the default for the kind; it is not run when
the dialog is closed.

```foundation
fn ShowOpenWithDialog(parent Option<Window>, contentType String, fileName String, rememberDefault bool, $chosen fn(AppInfo, bool) void) AppDialog
```

#### `ShrinkTexture`

Shrinks a texture to fit a size in pixels, keeping its aspect ratio; a
texture that already fits comes back unchanged.

```foundation
fn ShrinkTexture(texture Texture, maxWidth i32, maxHeight i32) Texture
```

#### `SidebarRowOf`

Returns the sidebar row a widget is, if it was made by NewSidebarRow.

```foundation
fn SidebarRowOf(widget IsWidget) Option<SidebarRow>
```

#### `Sine`

Returns the sine of an angle in radians.

```foundation
fn Sine(value f64) f64
```

#### `SkeletonFrom`

Wraps a placeholder made by NewSkeleton.

```foundation
fn SkeletonFrom(pointer *void) Skeleton
```

#### `SkeletonSheenPeriodMs`

Returns the length of one sheen sweep in milliseconds.

```foundation
fn SkeletonSheenPeriodMs() u32
```

#### `SkeletonSheenPhase`

Returns where the sheen is in its sweep at a time in microseconds, from
0 to 1; scale stretches the sweep like the Motion duration scale.

```foundation
fn SkeletonSheenPhase(timeUs i64, scale f64) f64
```

#### `SkipAllAnimations`

Jumps every running animation to its end.

```foundation
fn SkipAllAnimations() void
```

#### `SlideDistance`

Returns the distance in pixels of a slide.

```foundation
fn SlideDistance() f64
```

#### `SnapLayoutsAvailable`

Tells whether the compositor shows its snap layout picker when the
pointer rests on a maximize button of this display.

```foundation
fn SnapLayoutsAvailable(widget IsWidget) bool
```

#### `SnapToGrid`

Snaps a coordinate to the nearest cell of a grid that starts at origin,
never before the first cell.

```foundation
fn SnapToGrid(value f64, origin i32, grid i32) i32
```

#### `SnapToPixels`

Rounds a length to the device pixel grid of a scale.

```foundation
fn SnapToPixels(value f64, scale f64) f64
```

#### `SnapshotCrossfadeActiveCount`

Returns how many crossfades are fading now.

```foundation
fn SnapshotCrossfadeActiveCount() u32
```

#### `SnapshotPaintable`

Returns a still image of a widget as it looks now, or none while it has no
size yet.

```foundation
fn SnapshotPaintable(widget IsWidget) Option<Paintable>
```

#### `SourceBufferLanguage`

Returns the language id a buffer is highlighted with, or "".

```foundation
fn SourceBufferLanguage(buffer TextBuffer) String
```

#### `SourceBufferStyleScheme`

Returns the id of the style scheme a buffer uses, or "".

```foundation
fn SourceBufferStyleScheme(buffer TextBuffer) String
```

#### `SourceLanguageFolders`

Lists the folders searched for language definitions, the user's first.

```foundation
fn SourceLanguageFolders() List
```

#### `SourceLanguages`

Reads the language definitions in the search folders; a definition in
an earlier folder hides one with the same id in a later folder.

```foundation
fn SourceLanguages() SourceLanguageCatalog
```

#### `SourceSchemeXml`

Writes the style scheme of a terminal theme by id, or "" for an
unknown id; "auto" follows the desktop accent and light or dark look.

```foundation
fn SourceSchemeXml(themeId String) String
```

#### `SourceSchemeXmlFor`

Writes a GtkSourceView style scheme for a terminal theme, with the id
"sinty-" followed by the theme id.

```foundation
fn SourceSchemeXmlFor(theme TerminalTheme) String
```

#### `SourceStyleSchemeById`

Finds a style scheme by id in the search folders; "sinty-" ids are made
from the terminal theme of the same name.

```foundation
fn SourceStyleSchemeById(id String) Option<SourceStyleScheme>
```

#### `SourceStyleSchemeFolders`

Lists the folders searched for style schemes, the user's first.

```foundation
fn SourceStyleSchemeFolders() List
```

#### `SourceStyleSchemeFromXml`

Reads a style scheme from its XML text.

```foundation
fn SourceStyleSchemeFromXml(source String) Option<SourceStyleScheme>
```

#### `SourceStyleSchemeIds`

Lists the ids of the style schemes in the search folders followed by
one "sinty-" scheme per terminal theme.

```foundation
fn SourceStyleSchemeIds() List
```

#### `SourceViewFrom`

Returns the source view of a text view made by NewSourceView.

SAFETY: the pointer must be a live view made by NewSourceView.

```foundation
fn SourceViewFrom(pointer *void) SourceView
```

#### `SpawnSilenced`

Starts a program with its output silenced and does not wait for it.

```foundation
fn SpawnSilenced(argv List) Result<bool, String>
```

#### `SpeechDefault`

Returns the shared client of the speech service.

```foundation
fn SpeechDefault() Speech
```

#### `SpellCheckerForLanguage`

Returns the checker for one language, such as en_US or it; the tag is
normalised and the checker is shared.

```foundation
fn SpellCheckerForLanguage(language String) SpellChecker
```

#### `SpellCheckingAvailable`

Tells whether spell checking can run: it needs libenchant at run time.

```foundation
fn SpellCheckingAvailable() bool
```

#### `SplitViewFrom`

Wraps a split view found by walking the tree.

```foundation
fn SplitViewFrom(widget IsWidget) SplitView
```

#### `SpringAtRest`

Tells whether a spring is close enough to rest to stop.

```foundation
fn SpringAtRest(displacement f64, velocity f64, epsilon f64) bool
```

#### `SpringDamping`

Returns the damping of a spring.

```foundation
fn SpringDamping(spring Spring) f64
```

#### `SpringDampingRatio`

Returns the damping ratio of a spring; below 1 it bounces.

```foundation
fn SpringDampingRatio(spring Spring) f64
```

#### `SpringEvaluate`

Evaluates a damped spring released with a displacement and a velocity,
after a number of seconds.

```foundation
fn SpringEvaluate(damping f64, stiffness f64, mass f64, displacement f64, velocity f64, seconds f64) SpringState
```

#### `SpringMass`

Returns the mass of a spring.

```foundation
fn SpringMass(spring Spring) f64
```

#### `SpringSettleTime`

Returns the seconds a spring needs to come to rest, at most ten.

```foundation
fn SpringSettleTime(damping f64, stiffness f64, mass f64, displacement f64, velocity f64, epsilon f64) f64
```

#### `SpringStiffness`

Returns the stiffness of a spring.

```foundation
fn SpringStiffness(spring Spring) f64
```

#### `SpringTo`

Sends a property towards a value with a spring, keeping the velocity of
an animation already running on it.

```foundation
fn SpringTo<T Animatable>($target T, property String, to f64, spring Spring, velocity Option<f64>) Animation
```

#### `SquareRoot`

Returns the square root of a number.

```foundation
fn SquareRoot(value f64) f64
```

#### `SrgbLuminance`

Returns the relative luminance of red, green and blue from 0 to 1.

```foundation
fn SrgbLuminance(red f64, green f64, blue f64) f64
```

#### `Stagger`

Gives each animation the delay of its index in a staggered entrance.

```foundation
fn Stagger(items [Animation], step u32, cap u32) void
```

#### `StaggerCap`

Returns the index after which the stagger stops growing.

```foundation
fn StaggerCap() u32
```

#### `StaggerDelay`

Returns the delay of the item at an index of a staggered entrance.

```foundation
fn StaggerDelay(index u32, step u32, cap u32) u32
```

#### `StaggerStep`

Returns the default stagger step in milliseconds.

```foundation
fn StaggerStep() u32
```

#### `Start`

Starts the toolkit for an application and loads the Singularity theme.

```foundation
fn Start(identifier String, name String) Runtime
```

#### `StartCapturedCommand`

Runs one command per owner and delivers its output on the main context.

SAFETY: owner must be a live GObject. It is retained until completion.

```foundation
fn StartCapturedCommand(owner *void, argv List, environment List, $done fn(Result<CommandResult, String>) void) void
```

#### `StartDaemon`

Starts a background program with its output silenced and keeps it on an
object under a key until it exits.

SAFETY: owner must be a live GObject.

```foundation
fn StartDaemon(owner *void, key String, argv List) Result<bool, String>
```

#### `StartDispatch`

Creates the worker queue for a main loop.

```foundation
fn StartDispatch(emitter Emitter, code u64) Async<u8>
```

#### `StartPipeCommand`

Starts a child with stderr silenced. Supply input when the caller will write
to the process or send a block with Collect.

```foundation
fn StartPipeCommand($args own List<String>, input bool) Result<CommandProcess, String>
```

#### `StartupBootReport`

Returns the start-up report of an application as JSON: its plan, its
state, the milestones reached and every task with its times.

```foundation
fn StartupBootReport(app Application) String
```

#### `StartupCancelled`

Returns an error for a task that stopped because start-up was cancelled.

```foundation
fn StartupCancelled(message String) StartupError
```

#### `StartupConditionOf`

Returns the condition a profile is kept for: the request kind, and
whether it opens files.

```foundation
fn StartupConditionOf(request StartupRequest) String
```

#### `StartupFailed`

Returns an error for a task that failed.

```foundation
fn StartupFailed(message String) StartupError
```

#### `StartupLingerMs`

Holds how long a worker keeps running after start-up is cancelled
before it is reported as lingering, in milliseconds.

```foundation
fn StartupLingerMs() u32
```

#### `StartupObserverAttach`

Hands the observer the report of the plan, written with the trace.

```foundation
fn StartupObserverAttach(report String) void
```

#### `StartupObserverElapsedUs`

Returns the time since the process started, or since the launcher
started it when SINGULARITY_STARTUP_T0 says when, in microseconds.

```foundation
fn StartupObserverElapsedUs() i64
```

#### `StartupObserverEnabled`

Tells whether start-up tracing is on, through SINGULARITY_STARTUP_TRACE.

```foundation
fn StartupObserverEnabled() bool
```

#### `StartupObserverExpectPlan`

Tells the observer a start-up plan runs, so it waits for its report.

```foundation
fn StartupObserverExpectPlan() void
```

#### `StartupObserverLayout`

Records the time a frame spent in layout, in microseconds.

```foundation
fn StartupObserverLayout(spentUs i64) void
```

#### `StartupObserverMark`

Records a named event in the trace, with a detail when not empty.

```foundation
fn StartupObserverMark(name String, detail String) void
```

#### `StartupObserverOnFinished`

Calls a handler with the report once the trace is written.

```foundation
fn StartupObserverOnFinished($handler fn(String) void) void
```

#### `StartupObserverPainted`

Records that a window painted a frame. The first paint and frame
counter mark first-paint; presentedUs, when known, marks
first-presented.

```foundation
fn StartupObserverPainted(frame i64, presentedUs i64) void
```

#### `StartupObserverRender`

Records the time a frame spent rendering, in microseconds.

```foundation
fn StartupObserverRender(spentUs i64) void
```

#### `StartupObserverSetApp`

Records the id of the application the trace belongs to.

```foundation
fn StartupObserverSetApp(id String) void
```

#### `StartupObserverSettled`

Tells whether the trace was written and no more events are kept.

```foundation
fn StartupObserverSettled() bool
```

#### `StartupPolicyActive`

Reads the policies from SINGULARITY_STARTUP_POLICIES, a comma list of
compute, scheduler, memory or all. Unset means all.

```foundation
fn StartupPolicyActive() StartupPolicy
```

#### `StartupReuseRegion`

Returns the shared computation region start-up results are kept in.

```foundation
fn StartupReuseRegion() u32
```

#### `StaticBandHeight`

Height of the band left at the top of a page with a classic titlebar.

```foundation
fn StaticBandHeight() i32
```

#### `StatusPageFrom`

Returns the status page whose root box is at a pointer.

SAFETY: the pointer must be a box made by NewStatusPage.

```foundation
fn StatusPageFrom(root *void) StatusPage
```

#### `StepIslandFrom`

Wraps a bar made by NewStepIsland.

```foundation
fn StepIslandFrom(pointer *void) StepIsland
```

#### `StepsTask`

Declares a task that runs on the main thread in slices: the work
returns true while it has more to do.

```foundation
fn StepsTask<A>(id String, category StartupCategory, $work fn(&A, StartupContext) Result<bool, StartupError>) StartupStep<A>
```

#### `StopAttributeWatch`

Stops a watch that may already have ended on device removal.

```foundation
fn StopAttributeWatch(id u32) void
```

#### `StopDaemon`

Asks a program started with StartDaemon to end and forgets it.

SAFETY: owner must be a live GObject.

```foundation
fn StopDaemon(owner *void, key String) void
```

#### `StoreAppId`

The desktop id of the Store.

```foundation
fn StoreAppId() String
```

#### `StorePage`

Returns the Store page of an application; nothing when the Store is
not installed.

```foundation
fn StorePage(appId String) Option<AppLink>
```

#### `StorePageId`

Returns the application id a Store page names; nothing when the URI is
not a Store page or names nothing.

```foundation
fn StorePageId(uri String) Option<String>
```

#### `StorePageUri`

Returns the Store page of an application.

```foundation
fn StorePageUri(appId String) String
```

#### `StoreScheme`

The URI scheme of Store pages, as in appstream://dev.sinty.notes.

```foundation
fn StoreScheme() String
```

#### `StripNoteMarkup`

Returns a markdown line as plain text: no headings, list markers, links,
images, emphasis, callout tags or inline HTML. Comments become empty.

```foundation
fn StripNoteMarkup(line String) String
```

#### `StripRemoteError`

Drops the "GDBus.Error:name: " prefix a remote error message carries.

```foundation
fn StripRemoteError(message String) String
```

#### `SwipeStyleCssClass`

Returns the style class of a swipe style.

```foundation
fn SwipeStyleCssClass(style SwipeStyle) String
```

#### `SwitchLensScale`

Returns how much a switch knob grows while held.

```foundation
fn SwitchLensScale() f64
```

#### `SwitchMaxStretch`

Returns the most a moving switch knob stretches.

```foundation
fn SwitchMaxStretch() f64
```

#### `SwitchRowFrom`

Returns the switch row whose list row is at a pointer.

SAFETY: the pointer must be the row of a SwitchRow.

```foundation
fn SwitchRowFrom(pointer *void) SwitchRow
```

#### `SwitchStretch`

Returns how much a moving switch knob stretches per unit of speed.

```foundation
fn SwitchStretch() f64
```

#### `SwitcherOf`

Wraps a switcher found by walking the tree.

```foundation
fn SwitcherOf(widget IsWidget) Option<Switcher>
```

#### `SwitcherOptionLabel`

Returns the label of an option of a switcher.

```foundation
fn SwitcherOptionLabel(switcher Switcher, name String) String
```

#### `SwitcherOptionNames`

Returns the names of the options of a switcher, in order.

```foundation
fn SwitcherOptionNames(switcher Switcher) List
```

#### `SymbolicIconForMimeType`

Returns the symbolic icon for a MIME type, or the generic text icon.

```foundation
fn SymbolicIconForMimeType(mime String) Icon
```

#### `SyncSystemBars`

Paints the system bars of a hosted window with the window colour.

```foundation
fn SyncSystemBars(window IsWidget) bool
```

#### `SystemBus`

Opens the system bus.

```foundation
fn SystemBus() Option<Bus>
```

#### `SystemDataDirs`

Returns the system data folders, such as /usr/share.

```foundation
fn SystemDataDirs() List
```

#### `SystemThemeFollow`

Follows desktop theme, accent, contrast and glass settings, keeping GTK
themes and settings.ini in sync.

```foundation
fn SystemThemeFollow() void
```

#### `SystemThemeName`

Returns the base name of the generated GTK system theme.

```foundation
fn SystemThemeName() String
```

#### `SystemThemePublish`

Publishes an accent-tinted GTK 3/4 theme variant under the user themes
directory and returns its theme name.

```foundation
fn SystemThemePublish(scheme String, accent String, accentFg String, glass bool) String
```

#### `SystemThemeSync`

Synchronizes GNOME interface settings, the published GTK theme variant,
and GTK 3/4 settings.ini files.

```foundation
fn SystemThemeSync(dark bool, contrast bool, singularityTheme bool, accent String, accentFg String, glass bool) void
```

#### `TerminalThemeById`

Finds a terminal theme by identifier; "auto" is built from the accent
colour, light or dark.

```foundation
fn TerminalThemeById(id String, accent String, dark bool) Option<TerminalTheme>
```

#### `TerminalThemeIds`

Lists the identifiers of the built-in terminal themes, "auto" first.

```foundation
fn TerminalThemeIds() List
```

#### `ThemeAppDark`

Tells whether applications are dark now.

```foundation
fn ThemeAppDark() bool
```

#### `ThemeBaseMode`

Returns the colour mode the user picked, before any schedule.

```foundation
fn ThemeBaseMode() ColorMode
```

#### `ThemeColor`

Reads a named color from the widget's active theme.

```foundation
fn ThemeColor(widget IsWidget, name String) Option<Color>
```

#### `ThemeEffectiveMode`

Returns the colour mode in effect now, after the adaptive and night
light schedules.

```foundation
fn ThemeEffectiveMode() ColorMode
```

#### `ThemePreviewFrom`

Wraps a preview made by NewThemePreview.

```foundation
fn ThemePreviewFrom(pointer *void) ThemePreview
```

#### `ThemeShellDark`

Tells whether the shell is dark now.

```foundation
fn ThemeShellDark() bool
```

#### `TileLeafNode`

Builds a tile node entry for TileTreeFromNodes.

```foundation
fn TileLeafNode(id String) String
```

#### `TileSnapCode`

Returns the number the compositor uses for a snap place.

```foundation
fn TileSnapCode(snap TileSnap) u32
```

#### `TileSnapFor`

Returns where the window at index goes when count windows share an
output: one fills it, two split it, three put the first on the left,
four take the quarters and any further one fills the output.

```foundation
fn TileSnapFor(count i32, index i32) TileSnap
```

#### `TileSplitNode`

Builds a split node entry for TileTreeFromNodes.

```foundation
fn TileSplitNode(horizontal bool, ratio f64) String
```

#### `TileTreeFromNodes`

Rebuilds a tree from a saved node list; nothing when it is damaged.

```foundation
fn TileTreeFromNodes(nodes List) Option<TileTree>
```

#### `TileZoneAt`

Picks the zone under a point of a rectangle: the middle half is the
centre, the rest goes to the nearest edge.

```foundation
fn TileZoneAt(x f64, y f64, width f64, height f64) TileZone
```

#### `TileZoneBefore`

Tells whether a zone puts the new tile first.

```foundation
fn TileZoneBefore(zone TileZone) bool
```

#### `TileZoneCenter`

Tells whether a zone is the centre, which stacks instead of splitting.

```foundation
fn TileZoneCenter(zone TileZone) bool
```

#### `TileZoneHorizontal`

Tells whether a zone splits side by side rather than one above the other.

```foundation
fn TileZoneHorizontal(zone TileZone) bool
```

#### `TimePickerFrom`

Returns the time picker whose root box is at a pointer.

SAFETY: the pointer must be a box made by NewTimePicker.

```foundation
fn TimePickerFrom(pointer *void) TimePicker
```

#### `TitlebarInsetFor`

Returns the top inset a widget needs now: the strip height when its
window is flat with floating bubbles, otherwise none.

```foundation
fn TitlebarInsetFor(widget IsWidget) i32
```

#### `TitlebarInsetHeight`

Returns the height a content surface leaves for the bubble strip of a
flat window.

```foundation
fn TitlebarInsetHeight() i32
```

#### `ToastCodeCount`

How many message codes a toast bar uses, starting at its base code.

```foundation
fn ToastCodeCount() u64
```

#### `ToastOverlayFrom`

Returns the toast overlay whose overlay is at a pointer.

SAFETY: the pointer must be an overlay made by NewToastOverlay.

```foundation
fn ToastOverlayFrom(pointer *void) ToastOverlay
```

#### `ToolbarRegistered`

Tells whether an app has a toolbar whose style can be chosen.

```foundation
fn ToolbarRegistered(appId String) bool
```

#### `ToolbarRegistrySchema`

Returns the schema that lists the apps with a toolbar style.

```foundation
fn ToolbarRegistrySchema() String
```

#### `ToolbarSchema`

Returns the schema of the per-app toolbar settings.

```foundation
fn ToolbarSchema() String
```

#### `ToolbarSettingsFor`

Returns the toolbar settings of an app, or nothing without the schema.

```foundation
fn ToolbarSettingsFor(appId String) Option<Settings>
```

#### `ToolbarSettingsPath`

Returns the settings path of the toolbar of an app.

```foundation
fn ToolbarSettingsPath(appId String) String
```

#### `ToolbarStyleFromKey`

Returns the toolbar style of a settings key, compact when unknown.

```foundation
fn ToolbarStyleFromKey(key String) ToolbarStyle
```

#### `ToolbarStyleKey`

Returns the settings key of a toolbar style.

```foundation
fn ToolbarStyleKey(style ToolbarStyle) String
```

#### `TrackBackgroundEffect`

Keeps the background effect of a window behind the widgets shapes
returns: on every frame, when it maps, and when the desktop effect
setting changes.

```foundation
fn TrackBackgroundEffect(window IsWidget, $shapes fn() Vec<Widget>) void
```

#### `TrackMigrationWindows`

Numbers the windows of an application as they open, so a move keeps
them in the order they were created.

```foundation
fn TrackMigrationWindows(app Application) void
```

#### `TrackPopoverEffect`

Keeps the background effect of a menu popover behind its contents, or
behind the whole popover for the global menu.

```foundation
fn TrackPopoverEffect(popover Popover) void
```

#### `TranslatePoint`

Returns a point of widget in the coordinates of target, or none when
they share no ancestor.

```foundation
fn TranslatePoint(widget IsWidget, target IsWidget, x f64, y f64) Option<[2]f64>
```

#### `TrimProcessHeap`

Returns unused heap pages to the system after an idle period.

```foundation
fn TrimProcessHeap() void
```

#### `TruncateToInt`

Drops the fraction of a number, as a cast to int does, clamped to the
i32 range.

```foundation
fn TruncateToInt(value f64) i32
```

#### `TryReadTextFile`

Reads a whole text file, telling an empty file from one that cannot be
read.

```foundation
fn TryReadTextFile(path String) Option<String>
```

#### `Tween`

Animates a property to a value along a curve, replacing an animation
already running on it. Opacity shortens under reduced motion; other
properties jump.

```foundation
fn Tween<T Animatable>($target T, property String, to f64, milliseconds u32, curve Curve) Animation
```

#### `TweenColor`

Animates between two colours, handing each mixed colour to a closure.

```foundation
fn TweenColor(widget IsWidget, from Color, to Color, $apply fn(Color) void, milliseconds u32, curve Curve) Animation
```

#### `TweenSize`

Animates the size request of a widget; a negative target leaves that
direction free.

```foundation
fn TweenSize(widget IsWidget, width i32, height i32, milliseconds u32, curve Curve) Animation
```

#### `UnexportStartupBoot`

Forgets the bus a start-up export used, once it is dropped.

```foundation
fn UnexportStartupBoot(app Application) void
```

#### `UnownBusName`

Releases an ownership request returned by OwnName or OwnNameWith.

```foundation
fn UnownBusName(id u32) void
```

#### `UnregisterProfileArea`

Tells the profiles service an area is gone.

```foundation
fn UnregisterProfileArea(area ProfileArea) void
```

#### `UpdateBackgroundEffectClasses`

Sets the style classes of a widget for a background effect.

```foundation
fn UpdateBackgroundEffectClasses(widget IsWidget, mode BackgroundEffectMode) void
```

#### `UpdatedServiceAvailable`

Tells whether the update service of the running system is listening.

```foundation
fn UpdatedServiceAvailable() bool
```

#### `UpdatedServiceRequest`

Sends one request to the update service and returns its answer. It
blocks, so call it from a worker thread.

```foundation
fn UpdatedServiceRequest(method String, path String, timeoutSeconds u32) Result<String, String>
```

#### `UpdatedServiceSocket`

The socket of the update service that reports and changes the boot
loader and system slots.

```foundation
fn UpdatedServiceSocket() String
```

#### `UseFrameClock`

Gives animations back to the frame clock.

```foundation
fn UseFrameClock() void
```

#### `UseManualClock`

Freezes animations on a manual clock starting at a time in
microseconds; Advance moves it.

```foundation
fn UseManualClock(start f64) void
```

#### `UserShell`

Returns the login shell of the user: the account entry, then $SHELL,
then /bin/sh.

```foundation
fn UserShell() String
```

#### `ValidNoteId`

Tells whether a text can be a note id: up to 200 ASCII letters, digits,
dashes, underscores and dots, not starting with a dot.

```foundation
fn ValidNoteId(id String) bool
```

#### `ValidSandboxDomain`

Checks each DNS label before it is added to a sandbox allow list.

```foundation
fn ValidSandboxDomain(domain String) bool
```

#### `VariantBool`

Makes a boolean value.

```foundation
fn VariantBool(value bool) Variant
```

#### `VariantBorrowed`

Borrows a native value for the length of a callback.

SAFETY: the pointer must be a live GVariant.

```foundation
fn VariantBorrowed(pointer *void) Variant
```

#### `VariantBoxed`

Boxes a value in a variant value.

```foundation
fn VariantBoxed(value Variant) Variant
```

#### `VariantByte`

Makes a byte value.

```foundation
fn VariantByte(value u8) Variant
```

#### `VariantByteString`

Makes a byte string value holding a copy of the given bytes.

```foundation
fn VariantByteString(data Bytes) Variant
```

#### `VariantBytes`

Keeps a reference to the serialized bytes even after the variant is released.

```foundation
fn VariantBytes(value Variant) NativeBytes
```

#### `VariantDouble`

Makes a floating point value.

```foundation
fn VariantDouble(value f64) Variant
```

#### `VariantFrom`

Adopts a native value, sinking a floating reference.

SAFETY: the pointer must be a live GVariant the caller owns or a
floating one.

```foundation
fn VariantFrom(pointer *void) Variant
```

#### `VariantFromFull`

Adopts a native value the caller owns; null gives nothing.

SAFETY: the pointer must be null or an owned GVariant.

```foundation
fn VariantFromFull(pointer *void) Option<Variant>
```

#### `VariantFromJson`

Reads JSON text as a value of a type, such as "as" or "a{sv}", the way
json-glib's json_gvariant_deserialize does, or nothing when the JSON does
not fit the type.

```foundation
fn VariantFromJson(json String, kind String) Option<Variant>
```

#### `VariantHandle`

Makes a handle value: the index of a file sent with the call.

```foundation
fn VariantHandle(index i32) Variant
```

#### `VariantIcon`

Reads a serialized GIcon from a search result.

```foundation
fn VariantIcon(value Variant) Option<Icon>
```

#### `VariantInt32`

Makes a 32-bit integer value.

```foundation
fn VariantInt32(value i32) Variant
```

#### `VariantInt64`

Makes a 64-bit integer value.

```foundation
fn VariantInt64(value i64) Variant
```

#### `VariantObjectPath`

Makes an object path value.

```foundation
fn VariantObjectPath(value String) Variant
```

#### `VariantStrings`

Makes an "as" value.

```foundation
fn VariantStrings(values List) Variant
```

#### `VariantText`

Makes a string value.

```foundation
fn VariantText(value String) Variant
```

#### `VariantToJson`

Writes a value as JSON the way json-glib's json_gvariant_serialize does:
numbers and booleans as themselves, strings as strings, dictionaries
with string keys as objects, maybes as the value or null, and every
other container as an array.

```foundation
fn VariantToJson(value Variant) String
```

#### `VariantTuple0`

Makes a tuple of the given values.

```foundation
fn VariantTuple0() Variant
```

#### `VariantTuple1`

Makes a tuple of one value.

```foundation
fn VariantTuple1(first Variant) Variant
```

#### `VariantTuple2`

Makes a tuple of two values.

```foundation
fn VariantTuple2(first Variant, second Variant) Variant
```

#### `VariantTuple3`

Makes a tuple of three values.

```foundation
fn VariantTuple3(first Variant, second Variant, third Variant) Variant
```

#### `VariantTypeLength`

Returns the length of the single complete type at the start of a type
string, or zero when it is not one.

```foundation
fn VariantTypeLength(kind String, start u64) u64
```

#### `VariantUint32`

Makes an unsigned 32-bit value.

```foundation
fn VariantUint32(value u32) Variant
```

#### `VariantUint64`

Makes an unsigned 64-bit value.

```foundation
fn VariantUint64(value u64) Variant
```

#### `ViewEdgeInsetHeight`

Returns the height a content surface under the bubble bar leaves free.

```foundation
fn ViewEdgeInsetHeight() i32
```

#### `WallpaperBingCombinedView`

Returns a single-item list holding the consolidated Bing market when
present, or none otherwise.

```foundation
fn WallpaperBingCombinedView(choices Vec<WallpaperProviderChoice>) Option<Vec<WallpaperProviderChoice>>
```

#### `WallpaperBingConsolidatedId`

Pseudo-market id for Bing's de-duplicated combined view.

```foundation
fn WallpaperBingConsolidatedId() String
```

#### `WallpaperBingItems`

Parses the Bing helper's JSON array response into WallpaperItems.

```foundation
fn WallpaperBingItems(data String) Result<Vec<WallpaperItem>, WallpaperOcsError>
```

#### `WallpaperBingMarkets`

Parses the Bing helper's TSV markets listing into sorted choices.

```foundation
fn WallpaperBingMarkets(data String) Result<Vec<WallpaperProviderChoice>, WallpaperOcsError>
```

#### `WallpaperBingProviderId`

Synthetic provider id used by every Bing item.

```foundation
fn WallpaperBingProviderId() String
```

#### `WallpaperOcsArray`

Reads an array member from an OCS JSON object.

```foundation
fn WallpaperOcsArray(&obj Object, field String) Result<own Array, WallpaperOcsError>
```

#### `WallpaperOcsCategories`

Parses the OCS categories JSON response for a provider.

```foundation
fn WallpaperOcsCategories(data String, provider String) Result<Vec<WallpaperProviderChoice>, WallpaperOcsError>
```

#### `WallpaperOcsDocument`

Parses a JSON document and optionally verifies schema == 1.

```foundation
fn WallpaperOcsDocument(data String, checkSchema bool) Result<own Object, WallpaperOcsError>
```

#### `WallpaperOcsItems`

Parses the OCS browse items JSON response.

```foundation
fn WallpaperOcsItems(data String, provider String, category String) Result<Vec<WallpaperItem>, WallpaperOcsError>
```

#### `WallpaperOcsNumericId`

Reports whether an id consists solely of ASCII decimal digits.

```foundation
fn WallpaperOcsNumericId(id String) bool
```

#### `WallpaperOcsObjectNode`

Validates that a JSON value is an object and returns it.

```foundation
fn WallpaperOcsObjectNode($node Value) Result<own Object, WallpaperOcsError>
```

#### `WallpaperOcsOptionalInt`

Reads an optional non-negative 32-bit integer field from an OCS object.

```foundation
fn WallpaperOcsOptionalInt(&obj Object, field String) Result<i32, WallpaperOcsError>
```

#### `WallpaperOcsProviderId`

Reports whether an id is a known OCS provider identifier.

```foundation
fn WallpaperOcsProviderId(id String) bool
```

#### `WallpaperOcsProviders`

Parses the OCS providers JSON response.

```foundation
fn WallpaperOcsProviders(data String) Result<Vec<WallpaperProviderChoice>, WallpaperOcsError>
```

#### `WallpaperOcsTagArray`

Parses and sanitizes an optional OCS tags array.

```foundation
fn WallpaperOcsTagArray(&obj Object, field String) Result<List, WallpaperOcsError>
```

#### `WallpaperOcsText`

Reads a string member from an OCS JSON object, checking type and presence.

```foundation
fn WallpaperOcsText(&obj Object, field String, required bool) Result<String, WallpaperOcsError>
```

#### `WallpaperOpenverseItems`

Parses an Openverse/Unsplash helper JSON response into WallpaperItems.

```foundation
fn WallpaperOpenverseItems(data String, expectedProvider String) Result<Vec<WallpaperItem>, WallpaperOcsError>
```

#### `WallpaperProviderRegistryDefault`

Returns the process-wide default WallpaperProviderRegistry.

```foundation
fn WallpaperProviderRegistryDefault() WallpaperProviderRegistry
```

#### `WatchAttribute`

Watches a sysfs attribute that signals changes with POLLPRI.

```foundation
fn WatchAttribute(path String, $changed fn() bool) u32
```

#### `WatchDecorationLayout`

Runs a handler when the window button layout preference changes.

```foundation
fn WatchDecorationLayout($changed fn() void) void
```

#### `WatchDeviceUse`

Starts watching the devices whose path starts with prefix. The watch
lives until Stop; Complete tells whether it covers every device.

```foundation
fn WatchDeviceUse(prefix String, $changed fn() void) DeviceUseWatch
```

#### `WatchFaceAnimated`

Reports whether a face needs smooth animation between whole seconds.

```foundation
fn WatchFaceAnimated(widget Widget) bool
```

#### `WatchFaceValue`

Reads a setting with the face's default.

```foundation
fn WatchFaceValue(face String, option WatchFaceOption) String
```

#### `WatchFaces`

Returns built-in faces followed by installed providers.

```foundation
fn WatchFaces() Vec<WatchFaceProvider>
```

#### `WatchGlobalMenu`

Starts following the global menu; changes post a message.

```foundation
fn WatchGlobalMenu(emitter Emitter, code u64) GlobalMenu
```

#### `WatchPathOn`

Watches a folder, or a file when folder is false, and keeps the watch on
an object under a key, replacing the one kept before. The handler gets
the name of the file that changed, the other name of a move or rename,
and the event. Returns false when the path cannot be watched.

SAFETY: the instance must be a live GObject.

```foundation
fn WatchPathOn(instance *void, key String, path String, folder bool, $changed fn(String, String, FileEvent) void) bool
```

#### `WatchSetting`

Calls a handler whenever a key changes; returns the handler id.

```foundation
fn WatchSetting(settings Settings, key String, $changed fn() void) u64
```

#### `WatchUnixSignal`

Delivers a Unix signal to the application's main loop until removed.

```foundation
fn WatchUnixSignal(number i32, $received fn() void) u32
```

#### `WatchUnmanagedStartup`

Watches an application that has no start-up plan: the first window it
maps is reported as the observed shell-ready milestone.

```foundation
fn WatchUnmanagedStartup(app Application) void
```

#### `WebAppId`

Returns the desktop id of the web app installed from a catalog entry.

```foundation
fn WebAppId(catalogId String) String
```

#### `WebAppPrefix`

The prefix of the desktop ids of web apps installed by the browser.

```foundation
fn WebAppPrefix() String
```

#### `WebTokenProperty`

Returns the custom property that carries a toolkit colour on the web.

```foundation
fn WebTokenProperty(name String) String
```

#### `WebTokenTranslate`

Turns a toolkit colour expression, with @names, alpha() and mix(), into
the CSS a browser understands.

```foundation
fn WebTokenTranslate(expression String) String
```

#### `WebTokensCss`

Returns the theme of the desktop as CSS custom properties for web
content: light and dark colours, every accent, the motion tokens and a
reduced motion variant. A page picks a theme or an accent with the
data-sinty-theme and data-sinty-accent attributes on its root.

```foundation
fn WebTokensCss() String
```

#### `WelcomeActionKey`

Returns the event key a welcome page emits when an action runs.

```foundation
fn WelcomeActionKey(index i32) String
```

#### `WelcomePageFrom`

Returns the welcome page whose root box is at a pointer.

SAFETY: the pointer must be a box made by NewWelcomePage.

```foundation
fn WelcomePageFrom(pointer *void) WelcomePage
```

#### `WidgetBorderBox`

Returns the border box of a widget with its CSS radii, when the
toolkit can tell.

```foundation
fn WidgetBorderBox(widget IsWidget) Option<BorderBox>
```

#### `WidgetBounds`

Measures where a widget is drawn relative to another widget.

```foundation
fn WidgetBounds(widget IsWidget, relative IsWidget) Option<Bounds>
```

#### `WidgetFont`

Returns a copy of the font a widget draws its text with.

```foundation
fn WidgetFont(widget IsWidget) own FontDescription
```

#### `WidgetName`

Returns the name of a widget that came with a message.

```foundation
fn WidgetName(item Object) String
```

#### `WidgetNotePrefix`

The prefix of the ids of notes kept by desktop note widgets.

```foundation
fn WidgetNotePrefix() String
```

#### `WidgetProperties`

Animates the numeric properties of a widget.

```foundation
fn WidgetProperties(widget IsWidget) ObjectProperties
```

#### `WindowBandColor`

Returns the colour a window paints behind the band under its bubbles.

```foundation
fn WindowBandColor(widget IsWidget) Option<Color>
```

#### `WindowStartEdgeClaimed`

Tells whether a view holds the start edge of a window.

```foundation
fn WindowStartEdgeClaimed(window IsWidget) bool
```

#### `WithAlpha`

Returns the same colour with another opacity.

```foundation
fn WithAlpha(color Color, alpha f64) Color
```

#### `WithFileLock`

Serializes edits to a file shared by multiple applications.

```foundation
fn WithFileLock(path String, work fn() bool) bool
```

#### `WorkerTask`

Declares a task that runs on a worker thread. Its result, which may be
nothing, reaches apply on the main thread once the work is done.

```foundation
fn WorkerTask<A>(id String, category StartupCategory, $work transferable fn(Cancellation) Result<Option<Object>, StartupError>, $apply Option<fn(&A, StartupContext, StartupResult) Result<void, StartupError>>) StartupStep<A>
```

#### `WrapListRow`

Wraps row content in a motion bin so the animator can move it.

```foundation
fn WrapListRow(content IsWidget) MotionBin
```

#### `WrappedStartupPlan`

Wraps a single activate step as a plan, for apps that do not declare
their start-up as tasks.

```foundation
fn WrappedStartupPlan<A>($activate fn(&A, StartupContext) Result<void, StartupError>) StartupPlan<A>
```

#### `WriteCommandBlock`

Writes one complete block and retains its bytes through completion.

```foundation
fn WriteCommandBlock(process CommandProcess, $block NativeBytes, $done fn(bool) void) void
```

#### `WritePrivateFile`

Writes a file only its owner can read, replacing it in one step.

```foundation
fn WritePrivateFile(path String, contents String) bool
```

#### `WriteTextFile`

Writes a file readable by everyone, replacing its contents.

```foundation
fn WriteTextFile(path String, contents String) bool
```
