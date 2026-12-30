# Foundation API Reference

## Package `sit`

### Types

#### `AcceleratorParseResult`

/ The key and modifiers gtk_accelerator_parse reports.

```foundation
struct AcceleratorParseResult
```

Fields:

- `AcceleratorKey u32`
- `AcceleratorMods u32`

#### `AccessibleBounds`

/ A rectangle in the coordinates of the accessible parent (gtk_accessible_get_bounds).

```foundation
struct AccessibleBounds
```

Fields:

- `X i32`
- `Y i32`
- `Width i32`
- `Height i32`

#### `AccessibleSpan`

/ A piece of an accessible text and where it starts and ends, in characters.

```foundation
struct AccessibleSpan
```

Fields:

- `Text String`
- `Start i32`
- `End i32`

#### `AccessibleValue`

/ A GtkAccessibleValue: the value of one accessible state, property or relation.

```foundation
struct AccessibleValue
```

Fields:

- `Kind AccessibleValueKind`
- `Flag bool`
- `Integer i64`
- `Number f64`
- `Text String`

#### `ActionGroup`

/ GSimpleActionGroup, the sit.ActionGroup of the contract.

```foundation
struct ActionGroup
```

Implements: `IsActionGroup`.

##### Methods

###### `GroupHandle`

```foundation
fn GroupHandle(self) WidgetId
```

#### `Adjustment`

/ GtkAdjustment: a value with bounds, steps and a page size, as scrolling widgets share it.

```foundation
struct Adjustment
```

##### Methods

###### `AnimateToValue`

/ gtk_adjustment_animate_to_value.

```foundation
fn AnimateToValue(self, valueValue f64) void
```

###### `ClampPage`

/ gtk_adjustment_clamp_page: moves the value so lower to upper shows within the page.

```foundation
fn ClampPage(self, lower f64, upper f64) void
```

###### `Configure`

```foundation
fn Configure(self, valueValue f64, lower f64, upper f64, stepIncrement f64, pageIncrement f64, pageSize f64) void
```

###### `GetLower`

```foundation
fn GetLower(self) f64
```

###### `GetMinimumIncrement`

/ gtk_adjustment_get_minimum_increment: the smaller nonzero of the step and page increments.

```foundation
fn GetMinimumIncrement(self) f64
```

###### `GetNumericProperty`

/ g_object_get of a GtkAdjustment property as a double.

```foundation
fn GetNumericProperty(self, name String) f64
```

###### `GetPageIncrement`

```foundation
fn GetPageIncrement(self) f64
```

###### `GetPageSize`

```foundation
fn GetPageSize(self) f64
```

###### `GetStepIncrement`

```foundation
fn GetStepIncrement(self) f64
```

###### `GetTargetValue`

/ gtk_adjustment_get_target_value: where an animation ends, else the value.

```foundation
fn GetTargetValue(self) f64
```

###### `GetUpper`

```foundation
fn GetUpper(self) f64
```

###### `GetValue`

```foundation
fn GetValue(self) f64
```

###### `Identity`

/ A value that stays the same for this adjustment and differs from every other live one.

```foundation
fn Identity(self) u64
```

###### `OnChanged`

/ ::changed: a bound, an increment or the page size changed.

```foundation
fn OnChanged(self, $handler fn() void) Subscription
```

###### `OnValueChanged`

/ ::value-changed.

```foundation
fn OnValueChanged(self, $handler fn() void) Subscription
```

###### `SetLower`

```foundation
fn SetLower(self, lower f64) void
```

###### `SetNumericProperty`

/ g_object_set of a GtkAdjustment property from a double.

```foundation
fn SetNumericProperty(self, name String, value f64) void
```

###### `SetPageIncrement`

```foundation
fn SetPageIncrement(self, pageIncrement f64) void
```

###### `SetPageSize`

```foundation
fn SetPageSize(self, pageSize f64) void
```

###### `SetStepIncrement`

```foundation
fn SetStepIncrement(self, stepIncrement f64) void
```

###### `SetUpper`

```foundation
fn SetUpper(self, upper f64) void
```

###### `SetValue`

```foundation
fn SetValue(self, valueValue f64) void
```

#### `Allocation`

```foundation
struct Allocation
```

Fields:

- `Handle u64`
- `Memory u64`
- `Map *void`

#### `Application`

/ The process-wide GtkApplication: owns the main loop, the "app" actions and the toplevels.

```foundation
struct Application
```

Implements: `IsActionGroup`, `IsApplication`.

##### Methods

###### `Activate`

/ g_application_activate.

```foundation
fn Activate(self) void
```

###### `ApplicationIdentifier`

```foundation
fn ApplicationIdentifier(self) String
```

###### `GetApplicationId`

/ g_application_get_application_id.

```foundation
fn GetApplicationId(self) String
```

###### `GetFlags`

/ g_application_get_flags.

```foundation
fn GetFlags(self) u32
```

###### `GetIsRegistered`

/ g_application_get_is_registered.

```foundation
fn GetIsRegistered(self) bool
```

###### `GetIsRemote`

/ g_application_get_is_remote.

```foundation
fn GetIsRemote(self) bool
```

###### `GroupHandle`

```foundation
fn GroupHandle(self) WidgetId
```

###### `Hold`

/ g_application_hold.

```foundation
fn Hold(self) void
```

###### `OnActivate`

/ The activate signal.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `OnCommandLine`

/ The command-line signal; the handler returns the exit status.

```foundation
fn OnCommandLine(self, $handler fn(ApplicationCommandLine) i32) Subscription
```

###### `OnNameLost`

/ The name-lost signal; without a handler that returns true the application quits.

```foundation
fn OnNameLost(self, $handler fn() bool) Subscription
```

###### `OnOpen`

/ The open signal with the files and the hint.

```foundation
fn OnOpen(self, $handler fn(ApplicationCommandLine) void) Subscription
```

###### `OnShutdown`

/ The shutdown signal, before the class handler.

```foundation
fn OnShutdown(self, $handler fn() void) Subscription
```

###### `OnStartup`

/ The startup signal, after the class handler connected the display.

```foundation
fn OnStartup(self, $handler fn() void) Subscription
```

###### `Quit`

/ g_application_quit.

```foundation
fn Quit(self) void
```

###### `Quitting`

/ Tells whether Quit was called, for a loop nested in the application loop.

```foundation
fn Quitting(self) bool
```

###### `Release`

/ g_application_release.

```foundation
fn Release(self) void
```

###### `Run`

/ g_application_run: registers, runs the local command line, then the main loop while held.

```foundation
fn Run(self, args [String]) i32
```

###### `RunServing`

/ Runs like RunWithArguments, with serve called once after startup outside any event: it drives the loop
/ with Iterate and the application goes on until Quit.

```foundation
fn RunServing(self, $arguments own List<String>, $serve fn() void) i32
```

###### `RunWithArguments`

/ g_application_run with the arguments in a list.

```foundation
fn RunWithArguments(self, $arguments own List<String>) i32
```

###### `SetFlags`

/ g_application_set_flags: refused once the application is registered.

```foundation
fn SetFlags(self, flags u32) void
```

###### `UseCount`

/ Counts the holds and windows that keep the application running.

```foundation
fn UseCount(self) u32
```

#### `ApplicationBusEvent`

/ One incoming message of the application's session bus, for libraries sharing the connection.

```foundation
struct ApplicationBusEvent
```

Fields:

- `Kind u8`
- `Serial u32`
- `ReplySerial u32`
- `Path String`
- `Interface String`
- `Member String`
- `ErrorName String`
- `Sender String`
- `Signature String`
- `NoReply bool`
- `Arguments Variant`

#### `ApplicationCommandLine`

/ GApplicationCommandLine, also carrying the files of an open request.

```foundation
struct ApplicationCommandLine
```

##### Methods

###### `GetArguments`

/ g_application_command_line_get_arguments.

```foundation
fn GetArguments(self) own List<String>
```

###### `GetCwd`

/ g_application_command_line_get_cwd.

```foundation
fn GetCwd(self) String
```

###### `GetExitStatus`

/ g_application_command_line_get_exit_status.

```foundation
fn GetExitStatus(self) i32
```

###### `GetFiles`

/ The files of the open signal, as paths or URIs.

```foundation
fn GetFiles(self) own List<String>
```

###### `GetHint`

/ The hint of the open signal.

```foundation
fn GetHint(self) String
```

###### `GetIsRemote`

/ g_application_command_line_get_is_remote.

```foundation
fn GetIsRemote(self) bool
```

###### `Print`

/ g_application_command_line_print_literal.

```foundation
fn Print(self, message String) void
```

###### `PrintErr`

/ g_application_command_line_printerr_literal.

```foundation
fn PrintErr(self, message String) void
```

###### `SetExitStatus`

/ g_application_command_line_set_exit_status.

```foundation
fn SetExitStatus(self, exitStatus i32) void
```

#### `ApplicationWindow`

/ A GtkApplicationWindow: a window with its "win" actions; the frame is drawn by the shell layer, not here.

```foundation
struct ApplicationWindow
```

Implements: `Widget`, `IsWindow`, `IsActionGroup`, `IsApplicationWindow`.

##### Methods

###### `GroupHandle`

```foundation
fn GroupHandle(self) WidgetId
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `AttrIterator`

```foundation
struct AttrIterator
```

Fields:

- `Start u32`
- `End u32`

##### Methods

###### `Get`

```foundation
fn Get(&self, kind String) Option<TextAttr>
```

###### `Next`

```foundation
fn Next(&self, &list AttrList) bool
```

#### `AttrList`

```foundation
struct AttrList
```

##### Methods

###### `At`

```foundation
fn At(&self, index u64) TextAttribute
```

###### `Change`

```foundation
fn Change(&self, item TextAttribute) void
```

###### `Copy`

```foundation
fn Copy(&self) AttrList
```

###### `Count`

```foundation
fn Count(self) u64
```

###### `Insert`

```foundation
fn Insert(&self, $item TextAttribute) void
```

###### `Iterator`

```foundation
fn Iterator(&self) AttrIterator
```

###### `Splice`

/ pango_attr_list_splice.

```foundation
fn Splice(&self, &other AttrList, position u32, length u32) void
```

#### `Bitset`

/ GtkBitset: a set of unsigned positions; dropping the handle releases it, as gtk_bitset_unref.

```foundation
struct Bitset
```

Implements: `IsBitset`.

##### Methods

###### `BitsetHandle`

```foundation
fn BitsetHandle(self) [2]u32
```

#### `Border`

/ The non-scrolling border of a GtkScrollable.

```foundation
struct Border
```

Fields:

- `Left i16`
- `Right i16`
- `Top i16`
- `Bottom i16`

#### `Box`

```foundation
struct Box
```

Implements: `Widget`, `Orientable`.

##### Methods

###### `Append`

```foundation
fn Append(self, child Widget) void
```

###### `GetBaselineChild`

```foundation
fn GetBaselineChild(self) i32
```

###### `GetBaselinePosition`

```foundation
fn GetBaselinePosition(self) BaselinePosition
```

###### `GetHomogeneous`

```foundation
fn GetHomogeneous(self) bool
```

###### `GetSpacing`

```foundation
fn GetSpacing(self) i32
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `InsertChildAfter`

```foundation
fn InsertChildAfter(self, child Widget, sibling Widget) void
```

###### `Prepend`

```foundation
fn Prepend(self, child Widget) void
```

###### `Remove`

```foundation
fn Remove(self, child Widget) void
```

###### `ReorderChildAfter`

```foundation
fn ReorderChildAfter(self, child Widget, sibling Widget) void
```

###### `SetBaselineChild`

```foundation
fn SetBaselineChild(self, child i32) void
```

###### `SetBaselinePosition`

```foundation
fn SetBaselinePosition(self, position BaselinePosition) void
```

###### `SetHomogeneous`

```foundation
fn SetHomogeneous(self, homogeneous bool) void
```

###### `SetSpacing`

```foundation
fn SetSpacing(self, spacing i32) void
```

#### `BoxLayout`

/ GtkBoxLayout: lays out children along its orientation.

```foundation
struct BoxLayout
```

Implements: `IsLayoutManager`.

##### Methods

###### `GetBaselineChild`

```foundation
fn GetBaselineChild(self) i32
```

###### `GetBaselinePosition`

```foundation
fn GetBaselinePosition(self) BaselinePosition
```

###### `LayoutManagerId`

```foundation
fn LayoutManagerId(self) u64
```

###### `SetBaselineChild`

```foundation
fn SetBaselineChild(self, child i32) void
```

###### `SetBaselinePosition`

```foundation
fn SetBaselinePosition(self, position BaselinePosition) void
```

###### `SetHomogeneous`

```foundation
fn SetHomogeneous(self, homogeneous bool) void
```

###### `SetOrientation`

```foundation
fn SetOrientation(self, orientation Orientation) void
```

###### `SetSpacing`

```foundation
fn SetSpacing(self, spacing i32) void
```

#### `BuiltReadback`

/ The frame tables of a snapshot, ready for the render thread.

```foundation
struct BuiltReadback
```

Fields:

- `Width i32`
- `Height i32`
- `Scale f32`
- `RootScale f32`
- `OriginX f32`
- `OriginY f32`
- `Quads own Bytes`
- `Stops own Bytes`
- `Groups own Bytes`
- `Draws own Bytes`
- `Atlas own Bytes`
- `Textures own Bytes`
- `TexturePixels own Bytes`

#### `Button`

```foundation
struct Button
```

Implements: `Widget`, `IsActionable`.

##### Methods

###### `Click`

/ Synchronous ::clicked emission with the class handlers of GtkButton.

```foundation
fn Click(self) void
```

###### `GetCanShrink`

```foundation
fn GetCanShrink(self) bool
```

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetHasFrame`

```foundation
fn GetHasFrame(self) bool
```

###### `GetIconName`

```foundation
fn GetIconName(self) String
```

###### `GetLabel`

```foundation
fn GetLabel(self) String
```

###### `GetUseUnderline`

```foundation
fn GetUseUnderline(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ GtkButton::activate runs after the class begins the keyboard press animation.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `OnClicked`

```foundation
fn OnClicked(self, $handler fn() void) Subscription
```

###### `SetCanShrink`

```foundation
fn SetCanShrink(self, canShrink bool) void
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `SetHasFrame`

```foundation
fn SetHasFrame(self, hasFrame bool) void
```

###### `SetIconName`

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetLabel`

```foundation
fn SetLabel(self, value String) void
```

###### `SetUseUnderline`

```foundation
fn SetUseUnderline(self, useUnderline bool) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

#### `Calendar`

/ GtkCalendar.

```foundation
struct Calendar
```

Implements: `Widget`.

##### Methods

###### `ClearMarks`

/ gtk_calendar_clear_marks.

```foundation
fn ClearMarks(self) void
```

###### `GetDay`

```foundation
fn GetDay(self) i32
```

###### `GetDayIsMarked`

/ gtk_calendar_get_day_is_marked.

```foundation
fn GetDayIsMarked(self, day u32) bool
```

###### `GetMonth`

```foundation
fn GetMonth(self) i32
```

###### `GetShowDayNames`

```foundation
fn GetShowDayNames(self) bool
```

###### `GetShowHeading`

```foundation
fn GetShowHeading(self) bool
```

###### `GetShowWeekNumbers`

```foundation
fn GetShowWeekNumbers(self) bool
```

###### `GetYear`

```foundation
fn GetYear(self) i32
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `MarkDay`

/ gtk_calendar_mark_day.

```foundation
fn MarkDay(self, day u32) void
```

###### `OnDaySelected`

/ ::day-selected.

```foundation
fn OnDaySelected(self, $handler fn() void) Subscription
```

###### `OnNextMonth`

/ ::next-month.

```foundation
fn OnNextMonth(self, $handler fn() void) Subscription
```

###### `OnNextYear`

/ ::next-year.

```foundation
fn OnNextYear(self, $handler fn() void) Subscription
```

###### `OnNotify`

/ notify::property for day, month, year, date, show-heading, show-day-names and show-week-numbers.

```foundation
fn OnNotify(self, property String, $handler fn() void) Subscription
```

###### `OnPrevMonth`

/ ::prev-month.

```foundation
fn OnPrevMonth(self, $handler fn() void) Subscription
```

###### `OnPrevYear`

/ ::prev-year.

```foundation
fn OnPrevYear(self, $handler fn() void) Subscription
```

###### `SelectDay`

/ gtk_calendar_select_day and gtk_calendar_set_date with the year, the month from 1 and the day.

```foundation
fn SelectDay(self, year i32, month i32, day i32) void
```

###### `SetDay`

/ gtk_calendar_set_day.

```foundation
fn SetDay(self, day i32) void
```

###### `SetMonth`

/ gtk_calendar_set_month: month counts from 0.

```foundation
fn SetMonth(self, month i32) void
```

###### `SetShowDayNames`

/ gtk_calendar_set_show_day_names.

```foundation
fn SetShowDayNames(self, valueValue bool) void
```

###### `SetShowHeading`

/ gtk_calendar_set_show_heading.

```foundation
fn SetShowHeading(self, valueValue bool) void
```

###### `SetShowWeekNumbers`

/ gtk_calendar_set_show_week_numbers.

```foundation
fn SetShowWeekNumbers(self, valueValue bool) void
```

###### `SetYear`

/ gtk_calendar_set_year.

```foundation
fn SetYear(self, year i32) void
```

###### `UnmarkDay`

/ gtk_calendar_unmark_day.

```foundation
fn UnmarkDay(self, day u32) void
```

#### `Canvas`

/ cairo_t on an image surface: paths, transforms, sources, strokes, fills and clips drawn as cairo's image
/ backend draws them.

```foundation
struct Canvas
```

##### Methods

###### `AppendPath`

```foundation
fn AppendPath(self, &path CanvasPath) void
```

###### `Arc`

/ cairo_arc: angles in radians, increasing clockwise in device space.

```foundation
fn Arc(self, xc f64, yc f64, radius f64, angle1 f64, angle2 f64) void
```

###### `ArcNegative`

/ cairo_arc_negative.

```foundation
fn ArcNegative(self, xc f64, yc f64, radius f64, angle1 f64, angle2 f64) void
```

###### `Clip`

```foundation
fn Clip(self) void
```

###### `ClipExtents`

```foundation
fn ClipExtents(self) [4]f64
```

###### `ClipPreserve`

```foundation
fn ClipPreserve(self) void
```

###### `ClosePath`

```foundation
fn ClosePath(self) void
```

###### `CopyPath`

/ cairo_copy_path: the current path in user space.

```foundation
fn CopyPath(self) CanvasPath
```

###### `CopyPathFlat`

/ cairo_copy_path_flat: the current path in user space with its curves as lines.

```foundation
fn CopyPathFlat(self) CanvasPath
```

###### `CopyPathFlatWithin`

/ cairo_copy_path_flat under cairo_set_tolerance.

```foundation
fn CopyPathFlatWithin(self, tolerance f64) CanvasPath
```

###### `CurveTo`

```foundation
fn CurveTo(self, x1 f64, y1 f64, x2 f64, y2 f64, x3 f64, y3 f64) void
```

###### `DeviceToUser`

```foundation
fn DeviceToUser(self, x f64, y f64) [2]f64
```

###### `DeviceToUserDistance`

```foundation
fn DeviceToUserDistance(self, dx f64, dy f64) [2]f64
```

###### `Fill`

```foundation
fn Fill(self) void
```

###### `FillExtents`

```foundation
fn FillExtents(self) [4]f64
```

###### `FillPreserve`

```foundation
fn FillPreserve(self) void
```

###### `FontExtents`

```foundation
fn FontExtents(self) CanvasFontExtents
```

###### `GetCurrentPoint`

/ cairo_get_current_point: the origin when there is no current point.

```foundation
fn GetCurrentPoint(self) [2]f64
```

###### `GetLineWidth`

```foundation
fn GetLineWidth(self) f64
```

###### `GetMatrix`

```foundation
fn GetMatrix(self) Matrix
```

###### `GetSource`

/ cairo_get_source: the pattern drawing uses; changes to it apply to this context.

```foundation
fn GetSource(self) Pattern
```

###### `GetTarget`

/ cairo_get_target: the surface the canvas draws on.

```foundation
fn GetTarget(self) own ImageSurface
```

###### `HasCurrentPoint`

```foundation
fn HasCurrentPoint(self) bool
```

###### `IdentityMatrix`

```foundation
fn IdentityMatrix(self) void
```

###### `InClip`

```foundation
fn InClip(self, x f64, y f64) bool
```

###### `InFill`

/ cairo_in_fill: whether filling the path would ink the user space point.

```foundation
fn InFill(self, x f64, y f64) bool
```

###### `InStroke`

```foundation
fn InStroke(self, x f64, y f64) bool
```

###### `LineTo`

```foundation
fn LineTo(self, x f64, y f64) void
```

###### `Mask`

/ cairo_mask: paints the source through the alpha of the pattern.

```foundation
fn Mask(self, pattern Pattern) void
```

###### `MaskSurface`

```foundation
fn MaskSurface(self, surface ImageSurface, x f64, y f64) void
```

###### `MoveTo`

```foundation
fn MoveTo(self, x f64, y f64) void
```

###### `NewPath`

```foundation
fn NewPath(self) void
```

###### `NewSubPath`

```foundation
fn NewSubPath(self) void
```

###### `Paint`

```foundation
fn Paint(self) void
```

###### `PaintWithAlpha`

```foundation
fn PaintWithAlpha(self, alpha f64) void
```

###### `PathExtents`

/ cairo_path_extents: left, top, right and bottom in user space.

```foundation
fn PathExtents(self) [4]f64
```

###### `PopGroup`

/ cairo_pop_group: the layer as a pattern.

```foundation
fn PopGroup(self) own Pattern
```

###### `PopGroupToSource`

```foundation
fn PopGroupToSource(self) void
```

###### `PushGroup`

/ cairo_push_group: what is drawn until the group is popped goes to a transparent layer.

```foundation
fn PushGroup(self) void
```

###### `Rectangle`

/ cairo_rectangle.

```foundation
fn Rectangle(self, x f64, y f64, width f64, height f64) void
```

###### `RelCurveTo`

```foundation
fn RelCurveTo(self, dx1 f64, dy1 f64, dx2 f64, dy2 f64, dx3 f64, dy3 f64) void
```

###### `RelLineTo`

```foundation
fn RelLineTo(self, dx f64, dy f64) void
```

###### `RelMoveTo`

```foundation
fn RelMoveTo(self, dx f64, dy f64) void
```

###### `ResetClip`

```foundation
fn ResetClip(self) void
```

###### `Restore`

```foundation
fn Restore(self) void
```

###### `Rotate`

/ cairo_rotate: radians.

```foundation
fn Rotate(self, angle f64) void
```

###### `Save`

```foundation
fn Save(self) void
```

###### `Scale`

```foundation
fn Scale(self, x f64, y f64) void
```

###### `SelectFontFace`

/ cairo_select_font_face: weight from 100 to 1000.

```foundation
fn SelectFontFace(self, family String, style FontStyle, weight FontWeight) void
```

###### `SetAntialias`

```foundation
fn SetAntialias(self, mode CanvasAntialias) void
```

###### `SetDash`

/ cairo_set_dash: dashes in user units; an empty list draws solid.

```foundation
fn SetDash(self, dashes [f64], offset f64) void
```

###### `SetFillRule`

```foundation
fn SetFillRule(self, rule FillRule) void
```

###### `SetFontSize`

/ cairo_set_font_size: user units.

```foundation
fn SetFontSize(self, size f64) void
```

###### `SetLineCap`

```foundation
fn SetLineCap(self, cap LineCap) void
```

###### `SetLineJoin`

```foundation
fn SetLineJoin(self, join LineJoin) void
```

###### `SetLineWidth`

```foundation
fn SetLineWidth(self, width f64) void
```

###### `SetMatrix`

```foundation
fn SetMatrix(self, matrix Matrix) void
```

###### `SetMiterLimit`

```foundation
fn SetMiterLimit(self, limit f64) void
```

###### `SetOperator`

```foundation
fn SetOperator(self, operator CanvasOperator) void
```

###### `SetSolid`

```foundation
fn SetSolid(self) void
```

###### `SetSource`

/ cairo_set_source: the pattern is locked to the current user space.

```foundation
fn SetSource(self, pattern Pattern) void
```

###### `SetSourceRgb`

```foundation
fn SetSourceRgb(self, red f64, green f64, blue f64) void
```

###### `SetSourceRgba`

```foundation
fn SetSourceRgba(self, red f64, green f64, blue f64, alpha f64) void
```

###### `SetSourceSurface`

/ cairo_set_source_surface: the surface with its origin at x, y in user space.

```foundation
fn SetSourceSurface(self, surface ImageSurface, x f64, y f64) void
```

###### `Share`

/ cairo_reference: another owner of the same canvas.

```foundation
fn Share(self) own Canvas
```

###### `ShowPage`

/ cairo_show_page: closes the current page and starts a new one.

```foundation
fn ShowPage(self) void
```

###### `ShowText`

/ cairo_show_text: the baseline starts at the current point, which moves past the text.

```foundation
fn ShowText(self, value String) void
```

###### `Stroke`

```foundation
fn Stroke(self) void
```

###### `StrokeExtents`

```foundation
fn StrokeExtents(self) [4]f64
```

###### `StrokePreserve`

```foundation
fn StrokePreserve(self) void
```

###### `TagBegin`

/ cairo_tag_begin: starts a link, a destination or a structure element of a tagged document.

```foundation
fn TagBegin(self, name String, attributes String) void
```

###### `TagEnd`

```foundation
fn TagEnd(self, name String) void
```

###### `TextExtents`

```foundation
fn TextExtents(self, value String) CanvasTextExtents
```

###### `TextPath`

```foundation
fn TextPath(self, value String) void
```

###### `Transform`

/ cairo_transform: applies matrix before the current transformation.

```foundation
fn Transform(self, matrix Matrix) void
```

###### `Translate`

```foundation
fn Translate(self, x f64, y f64) void
```

###### `UserToDevice`

```foundation
fn UserToDevice(self, x f64, y f64) [2]f64
```

###### `UserToDeviceDistance`

```foundation
fn UserToDeviceDistance(self, dx f64, dy f64) [2]f64
```

#### `CanvasFontExtents`

/ cairo_font_extents_t.

```foundation
struct CanvasFontExtents
```

Fields:

- `Ascent f64`
- `Descent f64`
- `Height f64`

#### `CanvasPath`

/ cairo_path_t: a path copied in user space.

```foundation
struct CanvasPath
```

##### Methods

###### `Add`

```foundation
fn Add(&self, element PathElement) void
```

###### `At`

```foundation
fn At(&self, index i32) PathElement
```

###### `Count`

```foundation
fn Count(&self) i32
```

#### `CanvasTextExtents`

/ cairo_text_extents_t.

```foundation
struct CanvasTextExtents
```

Fields:

- `XBearing f64`
- `YBearing f64`
- `Width f64`
- `Height f64`
- `XAdvance f64`
- `YAdvance f64`

#### `CenterBox`

/ GtkCenterBox.

```foundation
struct CenterBox
```

Implements: `Widget`, `Orientable`.

##### Methods

###### `GetBaselinePosition`

```foundation
fn GetBaselinePosition(self) BaselinePosition
```

###### `GetCenterWidget`

```foundation
fn GetCenterWidget(self) Option<WidgetRef>
```

###### `GetEndWidget`

```foundation
fn GetEndWidget(self) Option<WidgetRef>
```

###### `GetShrinkCenterLast`

```foundation
fn GetShrinkCenterLast(self) bool
```

###### `GetStartWidget`

```foundation
fn GetStartWidget(self) Option<WidgetRef>
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetBaselinePosition`

/ gtk_center_box_set_baseline_position.

```foundation
fn SetBaselinePosition(self, position BaselinePosition) void
```

###### `SetCenterWidget`

```foundation
fn SetCenterWidget(self, child Widget) void
```

###### `SetEndWidget`

```foundation
fn SetEndWidget(self, child Widget) void
```

###### `SetOrientation`

/ The orientation setter of GtkCenterBox: the layout and the orientation classes follow on change.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

###### `SetShrinkCenterLast`

/ gtk_center_box_set_shrink_center_last.

```foundation
fn SetShrinkCenterLast(self, shrinkCenterLast bool) void
```

###### `SetStartWidget`

```foundation
fn SetStartWidget(self, child Widget) void
```

###### `UnsetCenterWidget`

```foundation
fn UnsetCenterWidget(self) void
```

###### `UnsetEndWidget`

```foundation
fn UnsetEndWidget(self) void
```

###### `UnsetStartWidget`

```foundation
fn UnsetStartWidget(self) void
```

#### `CheckButton`

/ SitCheckButton: a check box or, inside a group, a radio button, with a label or a child.

```foundation
struct CheckButton
```

Implements: `Widget`, `IsActionable`.

##### Methods

###### `GetActive`

```foundation
fn GetActive(self) bool
```

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetInconsistent`

```foundation
fn GetInconsistent(self) bool
```

###### `GetLabel`

```foundation
fn GetLabel(self) String
```

###### `GetUseUnderline`

```foundation
fn GetUseUnderline(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `OnToggled`

```foundation
fn OnToggled(self, $handler fn() void) Subscription
```

###### `SetActive`

```foundation
fn SetActive(self, setting bool) void
```

###### `SetChild`

/ gtk_check_button_set_child.

```foundation
fn SetChild(self, child Widget) void
```

###### `SetGroup`

/ gtk_check_button_set_group: both buttons become radios.

```foundation
fn SetGroup(self, group CheckButton) void
```

###### `SetInconsistent`

```foundation
fn SetInconsistent(self, inconsistent bool) void
```

###### `SetLabel`

/ gtk_check_button_set_label: an empty label removes the child.

```foundation
fn SetLabel(self, label String) void
```

###### `SetUseUnderline`

```foundation
fn SetUseUnderline(self, setting bool) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

###### `UnsetGroup`

```foundation
fn UnsetGroup(self) void
```

#### `Clipboard`

/ A GdkClipboard of the display: the regular clipboard or the primary selection.

```foundation
struct Clipboard
```

##### Methods

###### `GetContent`

/ gdk_clipboard_get_content: the locally held provider, if any.

```foundation
fn GetContent(self) Option<ContentProvider>
```

###### `GetFormats`

/ gdk_clipboard_get_formats.

```foundation
fn GetFormats(self) ContentFormats
```

###### `IsLocal`

/ gdk_clipboard_is_local.

```foundation
fn IsLocal(self) bool
```

###### `IsPrimary`

```foundation
fn IsPrimary(self) bool
```

###### `OnChanged`

/ GdkClipboard::changed.

```foundation
fn OnChanged(self, $handler fn() void) Subscription
```

###### `ReadFilesAsync`

/ gdk_clipboard_read_value_async for a GDK_TYPE_FILE_LIST.

```foundation
fn ReadFilesAsync(self, $cancellation Option<Cancellation>, $ready fn(Clipboard, $ClipboardReadResult) void) void
```

###### `ReadFilesFinish`

/ gdk_clipboard_read_value_finish and gdk_file_list_get_files: the files as paths or URIs.

```foundation
fn ReadFilesFinish(self, $result ClipboardReadResult) Result<own List<String>, ClipboardReadError>
```

###### `ReadMimeTypesAsync`

/ gdk_clipboard_read_async with g_output_stream_splice: the content in the first of the mime types that is offered.

```foundation
fn ReadMimeTypesAsync(self, mimeTypes [String], $cancellation Option<Cancellation>, $ready fn(Clipboard, $ClipboardReadResult) void) void
```

###### `ReadMimeTypesFinish`

/ gdk_clipboard_read_finish.

```foundation
fn ReadMimeTypesFinish(self, $result ClipboardReadResult) Result<ClipboardBytes, ClipboardReadError>
```

###### `ReadText`

/ gdk_clipboard_read_text_async, delivered on the UI thread; the primary selection of a text
/ widget is read from its selection at that moment, as its content provider does.

```foundation
fn ReadText(self, $handler fn(String) void) void
```

###### `ReadTextAsync`

/ gdk_clipboard_read_text_async.

```foundation
fn ReadTextAsync(self, $cancellation Option<Cancellation>, $ready fn(Clipboard, $ClipboardReadResult) void) void
```

###### `ReadTextFinish`

/ gdk_clipboard_read_text_finish.

```foundation
fn ReadTextFinish(self, $result ClipboardReadResult) Result<String, ClipboardReadError>
```

###### `ReadTexture`

/ gdk_clipboard_read_texture_async, delivered on the UI thread.

```foundation
fn ReadTexture(self, $handler fn(Option<Texture>) void) void
```

###### `ReadTextureAsync`

/ gdk_clipboard_read_texture_async.

```foundation
fn ReadTextureAsync(self, $cancellation Option<Cancellation>, $ready fn(Clipboard, $ClipboardReadResult) void) void
```

###### `ReadTextureFinish`

/ gdk_clipboard_read_texture_finish.

```foundation
fn ReadTextureFinish(self, $result ClipboardReadResult) Result<Texture, ClipboardReadError>
```

###### `SetContent`

/ gdk_clipboard_set_content.

```foundation
fn SetContent(self, content ContentProvider) bool
```

###### `SetText`

/ gdk_clipboard_set_text.

```foundation
fn SetText(self, value String) void
```

###### `SetTexture`

/ gdk_clipboard_set_texture.

```foundation
fn SetTexture(self, texture Texture) void
```

###### `UnsetContent`

/ gdk_clipboard_set_content with a null provider.

```foundation
fn UnsetContent(self) bool
```

#### `ClipboardBytes`

/ What a read of several mime types gave: the type that was found and the content in that type.

```foundation
struct ClipboardBytes
```

Fields:

- `MimeType String`
- `Data own Bytes`

#### `ClipboardReadResult`

/ An asynchronous clipboard result, consumed by the corresponding Finish method.

```foundation
struct ClipboardReadResult
```

#### `ColorChooserDialog`

/ GtkColorChooserDialog: a dialog around a GtkColorChooserWidget.

```foundation
struct ColorChooserDialog
```

Implements: `Widget`.

##### Methods

###### `AddPalette`

/ gtk_color_chooser_add_palette.

```foundation
fn AddPalette(self, orientation Orientation, colorsPerLine i32, colors [Rgba]) void
```

###### `GetRgba`

/ gtk_color_chooser_get_rgba.

```foundation
fn GetRgba(self) Rgba
```

###### `GetShowEditor`

/ The show-editor property.

```foundation
fn GetShowEditor(self) bool
```

###### `GetUseAlpha`

/ gtk_color_chooser_get_use_alpha.

```foundation
fn GetUseAlpha(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnResponse`

/ The response signal.

```foundation
fn OnResponse(self, $handler fn(i32) void) Subscription
```

###### `Response`

/ gtk_dialog_response.

```foundation
fn Response(self, response i32) void
```

###### `SetRgba`

/ gtk_color_chooser_set_rgba.

```foundation
fn SetRgba(self, color Rgba) void
```

###### `SetShowEditor`

/ The show-editor property.

```foundation
fn SetShowEditor(self, showEditor bool) void
```

###### `SetUseAlpha`

/ gtk_color_chooser_set_use_alpha.

```foundation
fn SetUseAlpha(self, useAlpha bool) void
```

#### `ColorChooserWidget`

/ GtkColorChooserWidget.

```foundation
struct ColorChooserWidget
```

Implements: `Widget`.

##### Methods

###### `AddPalette`

/ gtk_color_chooser_add_palette.

```foundation
fn AddPalette(self, orientation Orientation, colorsPerLine i32, colors [Rgba]) void
```

###### `GetRgba`

/ gtk_color_chooser_get_rgba.

```foundation
fn GetRgba(self) Rgba
```

###### `GetShowEditor`

/ The show-editor property.

```foundation
fn GetShowEditor(self) bool
```

###### `GetUseAlpha`

/ gtk_color_chooser_get_use_alpha.

```foundation
fn GetUseAlpha(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnColorActivated`

/ The color-activated signal with the activated color.

```foundation
fn OnColorActivated(self, $handler fn(Rgba) void) Subscription
```

###### `SetRgba`

/ gtk_color_chooser_set_rgba.

```foundation
fn SetRgba(self, color Rgba) void
```

###### `SetShowEditor`

/ The show-editor property.

```foundation
fn SetShowEditor(self, showEditor bool) void
```

###### `SetUseAlpha`

/ gtk_color_chooser_set_use_alpha.

```foundation
fn SetUseAlpha(self, useAlpha bool) void
```

#### `ColorDialog`

/ GtkColorDialog: the settings of the color chooser a ColorDialogButton opens.

```foundation
struct ColorDialog
```

##### Methods

###### `ChooseRgba`

/ gtk_color_dialog_choose_rgba with gtk_color_dialog_choose_rgba_finish.

```foundation
fn ChooseRgba(self, parent Option<Window>, initialColor Option<Rgba>, $cancellation Option<Cancellation>) Task<Result<Rgba, DialogError>>
```

###### `ChooseRgbaAsync`

/ gtk_color_dialog_choose_rgba answering through a handler on the thread of the interface.

```foundation
fn ChooseRgbaAsync(self, parent Option<Window>, initialColor Option<Rgba>, $ready fn($Result<Rgba, DialogError>) void) void
```

###### `GetModal`

/ gtk_color_dialog_get_modal.

```foundation
fn GetModal(self) bool
```

###### `GetTitle`

/ gtk_color_dialog_get_title.

```foundation
fn GetTitle(self) String
```

###### `GetWithAlpha`

/ gtk_color_dialog_get_with_alpha.

```foundation
fn GetWithAlpha(self) bool
```

###### `SetModal`

/ gtk_color_dialog_set_modal.

```foundation
fn SetModal(self, modal bool) void
```

###### `SetTitle`

/ gtk_color_dialog_set_title.

```foundation
fn SetTitle(self, title String) void
```

###### `SetWithAlpha`

/ gtk_color_dialog_set_with_alpha.

```foundation
fn SetWithAlpha(self, withAlpha bool) void
```

#### `ColorDialogButton`

/ GtkColorDialogButton: a button showing a color swatch that opens a ColorDialog.

```foundation
struct ColorDialogButton
```

Implements: `Widget`.

##### Methods

###### `GetDialog`

/ gtk_color_dialog_button_get_dialog.

```foundation
fn GetDialog(self) Option<ColorDialog>
```

###### `GetRgba`

/ gtk_color_dialog_button_get_rgba.

```foundation
fn GetRgba(self) Rgba
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ The activate signal.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `SetDialog`

/ gtk_color_dialog_button_set_dialog.

```foundation
fn SetDialog(self, dialog ColorDialog) void
```

###### `SetRgba`

/ gtk_color_dialog_button_set_rgba.

```foundation
fn SetRgba(self, color Rgba) void
```

#### `ColumnView`

/ GtkColumnView: a list view whose rows show one cell per column under a header of titles.

```foundation
struct ColumnView
```

Implements: `Widget`, `IsScrollable`.

##### Methods

###### `AppendColumn`

```foundation
fn AppendColumn(self, column IsColumnViewColumn) void
```

###### `GetColumns`

/ gtk_column_view_get_columns: a list of the columns, each a Key item naming the column.

```foundation
fn GetColumns(self) ListModel
```

###### `GetEnableRubberband`

```foundation
fn GetEnableRubberband(self) bool
```

###### `GetHeaderFactory`

```foundation
fn GetHeaderFactory(self) Option<ListItemFactory>
```

###### `GetModel`

```foundation
fn GetModel(self) Option<SelectionModel>
```

###### `GetReorderable`

```foundation
fn GetReorderable(self) bool
```

###### `GetRowFactory`

```foundation
fn GetRowFactory(self) Option<ListItemFactory>
```

###### `GetShowColumnSeparators`

```foundation
fn GetShowColumnSeparators(self) bool
```

###### `GetShowRowSeparators`

```foundation
fn GetShowRowSeparators(self) bool
```

###### `GetSingleClickActivate`

```foundation
fn GetSingleClickActivate(self) bool
```

###### `GetSorter`

/ gtk_column_view_get_sorter: the GtkColumnViewSorter sorting by the clicked columns.

```foundation
fn GetSorter(self) Option<Sorter>
```

###### `GetTabBehavior`

```foundation
fn GetTabBehavior(self) ListTabBehavior
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `InsertColumn`

```foundation
fn InsertColumn(self, position u32, column IsColumnViewColumn) void
```

###### `OnActivate`

/ GtkColumnView::activate.

```foundation
fn OnActivate(self, $handler fn(u32) void) Subscription
```

###### `RemoveColumn`

```foundation
fn RemoveColumn(self, column IsColumnViewColumn) void
```

###### `ScrollTo`

/ gtk_column_view_scroll_to: the row, then the column cell into view.

```foundation
fn ScrollTo(self, pos u32, column Option<ColumnViewColumn>, flags u32, scroll IsScrollInfo) void
```

###### `SetEnableRubberband`

```foundation
fn SetEnableRubberband(self, enableRubberband bool) void
```

###### `SetHeaderFactory`

```foundation
fn SetHeaderFactory(self, factory IsListItemFactory) void
```

###### `SetModel`

```foundation
fn SetModel(self, model IsSelectionModel) void
```

###### `SetReorderable`

```foundation
fn SetReorderable(self, reorderable bool) void
```

###### `SetRowFactory`

```foundation
fn SetRowFactory(self, factory IsListItemFactory) void
```

###### `SetShowColumnSeparators`

```foundation
fn SetShowColumnSeparators(self, showColumnSeparators bool) void
```

###### `SetShowRowSeparators`

```foundation
fn SetShowRowSeparators(self, showRowSeparators bool) void
```

###### `SetSingleClickActivate`

```foundation
fn SetSingleClickActivate(self, singleClickActivate bool) void
```

###### `SetTabBehavior`

```foundation
fn SetTabBehavior(self, tabBehavior ListTabBehavior) void
```

###### `SortByColumn`

/ gtk_column_view_sort_by_column.

```foundation
fn SortByColumn(self, column IsColumnViewColumn, direction SortType) void
```

###### `UnsetHeaderFactory`

```foundation
fn UnsetHeaderFactory(self) void
```

###### `UnsetModel`

```foundation
fn UnsetModel(self) void
```

###### `UnsetRowFactory`

```foundation
fn UnsetRowFactory(self) void
```

###### `UnsetSortColumn`

/ gtk_column_view_sort_by_column with no column: the sorter is cleared.

```foundation
fn UnsetSortColumn(self) void
```

#### `ColumnViewColumn`

/ A GtkColumnViewColumn.

```foundation
struct ColumnViewColumn
```

Implements: `IsColumnViewColumn`.

##### Methods

###### `ColumnHandle`

```foundation
fn ColumnHandle(self) WidgetId
```

#### `ColumnViewSorter`

/ GtkColumnViewSorter: the sort columns of a column view, primary first.

```foundation
struct ColumnViewSorter
```

Implements: `IsSorter`.

##### Methods

###### `GetNSortColumns`

```foundation
fn GetNSortColumns(self) u32
```

###### `GetNthSortColumn`

/ gtk_column_view_sorter_get_nth_sort_column: the column and its order.

```foundation
fn GetNthSortColumn(self, position u32) Option<ColumnViewSorterGetNthSortColumnResult>
```

###### `GetPrimarySortColumn`

```foundation
fn GetPrimarySortColumn(self) Option<ColumnViewColumn>
```

###### `GetPrimarySortOrder`

```foundation
fn GetPrimarySortOrder(self) SortType
```

###### `SorterHandle`

```foundation
fn SorterHandle(self) WidgetId
```

#### `ColumnViewSorterGetNthSortColumnResult`

/ gtk_column_view_sorter_get_nth_sort_column's column and out order.

```foundation
struct ColumnViewSorterGetNthSortColumnResult
```

Fields:

- `Column ColumnViewColumn`
- `OutSortOrder SortType`

#### `ContentFormats`

/ GdkContentFormats: the GTypes and the mime types, each in order and without repeats.

```foundation
struct ContentFormats
```

##### Methods

###### `ContainGtype`

/ gdk_content_formats_contain_gtype.

```foundation
fn ContainGtype(self, typeName String) bool
```

###### `ContainMimeType`

/ gdk_content_formats_contain_mime_type.

```foundation
fn ContainMimeType(self, mime String) bool
```

###### `GetGtypes`

/ gdk_content_formats_get_gtypes.

```foundation
fn GetGtypes(self) own List<String>
```

###### `GetMimeTypes`

/ gdk_content_formats_get_mime_types.

```foundation
fn GetMimeTypes(self) own List<String>
```

###### `IsEmpty`

/ gdk_content_formats_is_empty.

```foundation
fn IsEmpty(self) bool
```

###### `ToString`

/ gdk_content_formats_to_string.

```foundation
fn ToString(self) String
```

###### `UnionDeserializeGtypes`

/ gdk_content_formats_union_deserialize_gtypes.

```foundation
fn UnionDeserializeGtypes(self) ContentFormats
```

#### `ContentProvider`

/ GdkContentProvider. A provider is taken by what it is given to: a drag source, a union or a
/ drag, as the transfer full arguments of GTK take their reference.

```foundation
struct ContentProvider
```

Fields:

- `Id u64`

##### Methods

###### `GetValue`

/ gdk_content_provider_get_value for a value of typeName.

```foundation
fn GetValue(self, typeName String) Option<ContentValue>
```

###### `RefFormats`

/ gdk_content_provider_ref_formats.

```foundation
fn RefFormats(self) ContentFormats
```

#### `ContentValue`

/ A GValue of content: the name of its type and the field that type keeps. Files are kept as the
/ lines of a text/uri-list; any other type name carries an application handle and stays local.

```foundation
struct ContentValue
```

Fields:

- `Type String`
- `Text String`
- `Uris String`
- `Color Rgba`
- `Image Option<Texture>`
- `Handle u64`

##### Methods

###### `GetFile`

/ g_value_get_object of a GFile, as its path, or its URI when it has none.

```foundation
fn GetFile(self) String
```

###### `GetFiles`

/ gdk_file_list_get_files, as paths or URIs.

```foundation
fn GetFiles(self) own List<String>
```

###### `GetHandle`

/ The handle of an application type.

```foundation
fn GetHandle(self) u64
```

###### `GetRgba`

/ g_value_get_boxed of a GdkRGBA.

```foundation
fn GetRgba(self) Rgba
```

###### `GetString`

/ g_value_get_string.

```foundation
fn GetString(self) String
```

###### `GetTexture`

/ g_value_get_object of a GdkTexture.

```foundation
fn GetTexture(self) Option<Texture>
```

###### `Holds`

/ G_VALUE_HOLDS.

```foundation
fn Holds(self, typeName String) bool
```

#### `ControllerId`

/ Handle of an event controller owned by the UI thread.

```foundation
struct ControllerId
```

Fields:

- `Slot u32`
- `Generation u32`

#### `CrossingData`

/ GtkCrossingData.

```foundation
struct CrossingData
```

Fields:

- `Type CrossingType`
- `Direction CrossingDirection`
- `Mode CrossingMode`
- `OldTarget u32`
- `OldDescendent u32`
- `NewTarget u32`
- `NewDescendent u32`
- `Drop u64`

#### `CssProvider`

/ A stylesheet that can be added to a display's cascade.

```foundation
struct CssProvider
```

##### Methods

###### `LoadFromPath`

```foundation
fn LoadFromPath(self, path String) void
```

###### `LoadFromResource`

```foundation
fn LoadFromResource(self, resourcePath String) void
```

###### `LoadFromString`

```foundation
fn LoadFromString(self, source String) void
```

#### `Cursor`

/ A named GdkCursor supplied by the display.

```foundation
struct Cursor
```

##### Methods

###### `GetName`

```foundation
fn GetName(self) String
```

#### `CustomFilter`

/ GtkCustomFilter.

```foundation
struct CustomFilter
```

Implements: `IsFilter`.

##### Methods

###### `AsFilter`

```foundation
fn AsFilter(self) Filter
```

###### `FilterHandle`

```foundation
fn FilterHandle(self) WidgetId
```

###### `SetFilterFunc`

/ gtk_custom_filter_set_filter_func: none unsets it; ::changed follows as GTK_FILTER_CHANGE_DIFFERENT.

```foundation
fn SetFilterFunc(self, $matchFunc fn(ModelItem) bool) void
```

###### `UnsetFilterFunc`

/ gtk_custom_filter_set_filter_func with NULL.

```foundation
fn UnsetFilterFunc(self) void
```

#### `CustomMeasure`

/ The result of a measure callback: gtk_widget_measure's four outputs.

```foundation
struct CustomMeasure
```

Fields:

- `Minimum i32`
- `Natural i32`
- `MinimumBaseline i32`
- `NaturalBaseline i32`

#### `CustomSorter`

/ GtkCustomSorter.

```foundation
struct CustomSorter
```

Implements: `IsSorter`.

##### Methods

###### `AsSorter`

```foundation
fn AsSorter(self) Sorter
```

###### `SetSortFunc`

/ gtk_custom_sorter_set_sort_func: ::changed follows as GTK_SORTER_CHANGE_DIFFERENT.

```foundation
fn SetSortFunc(self, $sortFunc fn(ModelItem, ModelItem) Ordering) void
```

###### `SorterHandle`

```foundation
fn SorterHandle(self) WidgetId
```

###### `UnsetSortFunc`

/ gtk_custom_sorter_set_sort_func with NULL.

```foundation
fn UnsetSortFunc(self) void
```

#### `CustomText`

/ The GtkAccessibleText implementation of a custom widget. Offsets count characters and an end of -1 stands for the end
/ of the text.

```foundation
struct CustomText
```

Fields:

- `Contents fn(i32, i32) String`
- `ContentsAt fn(i32, AccessibleTextGranularity) AccessibleSpan`
- `Caret fn() i32`
- `Selection fn() Option<[2]i32>`
- `Extents fn(i32, i32) Option<WidgetBounds>`
- `OffsetAt fn(f64, f64) Option<i32>`
- `SetCaret fn(i32) bool`
- `SetSelection fn(i32, i32) bool`

#### `CustomWidget`

/ A widget whose measure, allocation, drawing and picking are callbacks, as a GtkWidget subclass overrides them.

```foundation
struct CustomWidget
```

Implements: `Widget`.

##### Methods

###### `FollowChildRequestMode`

/ The get_request_mode vfunc of a container: height-for-width when a child is, else width-for-height when a
/ child is, else constant.

```foundation
fn FollowChildRequestMode(self) void
```

###### `GetAdjustment`

/ Returns the adjustment a scrolled window gave the widget; OnNotify with "hadjustment" and "vadjustment" tells when it
/ changes.

```foundation
fn GetAdjustment(self, orientation Orientation) Option<Adjustment>
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnAllocate`

/ The size_allocate vfunc: width, height and baseline of the content box. Without it every child is given the
/ whole content box.

```foundation
fn OnAllocate(self, $callback fn(i32, i32, i32) void) void
```

###### `OnContains`

/ The contains vfunc, in content coordinates.

```foundation
fn OnContains(self, $callback fn(f64, f64) bool) void
```

###### `OnDraw`

/ The snapshot vfunc. Without it the children are drawn.

```foundation
fn OnDraw(self, $callback fn(Snapshot, i32, i32) void) void
```

###### `OnMeasure`

/ The measure vfunc. Without it the widget measures as the largest of its visible children.

```foundation
fn OnMeasure(self, $callback fn(Orientation, i32) CustomMeasure) void
```

###### `SetAccessibleText`

/ Makes the widget a GtkAccessibleText. Call it before the widget is shown.

```foundation
fn SetAccessibleText(self, $texts CustomText) void
```

###### `SetRequestMode`

/ The get_request_mode vfunc as a fixed mode.

```foundation
fn SetRequestMode(self, mode SizeRequestMode) void
```

###### `SetScrollable`

/ Makes the widget a GtkScrollable: a scrolled window gives it its adjustments instead of putting it in a viewport.
/ Call it before the widget gets a scrolled window as parent.

```foundation
fn SetScrollable(self) void
```

#### `CutBox`

/ A rounded clip that a rectangle cuts through; both hold.

```foundation
struct CutBox
```

Fields:

- `Shape RoundedBox`
- `Cut RoundedBox`

#### `DecodedPicture`

/ The pixels of a picture file: straight RGBA rows, turned upright.

```foundation
struct DecodedPicture
```

Fields:

- `Width i32`
- `Height i32`
- `Stride u64`
- `Data own Bytes`

#### `Device`

/ GdkDevice: a logical input device of the seat.

```foundation
struct Device
```

##### Methods

###### `GetActiveLayoutIndex`

/ gdk_device_get_active_layout_index: -1 for a pointer.

```foundation
fn GetActiveLayoutIndex(self) i32
```

###### `GetCapsLockState`

/ gdk_device_get_caps_lock_state.

```foundation
fn GetCapsLockState(self) bool
```

###### `GetDeviceTool`

/ gdk_device_get_device_tool: logical devices carry no tablet tool.

```foundation
fn GetDeviceTool(self) Option<DeviceTool>
```

###### `GetDisplay`

/ gdk_device_get_display.

```foundation
fn GetDisplay(self) Display
```

###### `GetHasCursor`

/ gdk_device_get_has_cursor.

```foundation
fn GetHasCursor(self) bool
```

###### `GetLayoutNames`

/ gdk_device_get_layout_names: empty for a pointer.

```foundation
fn GetLayoutNames(self) own List<String>
```

###### `GetModifierState`

/ gdk_device_get_modifier_state.

```foundation
fn GetModifierState(self) u32
```

###### `GetName`

/ gdk_device_get_name.

```foundation
fn GetName(self) String
```

###### `GetNumLockState`

/ gdk_device_get_num_lock_state.

```foundation
fn GetNumLockState(self) bool
```

###### `GetScrollLockState`

/ gdk_device_get_scroll_lock_state.

```foundation
fn GetScrollLockState(self) bool
```

###### `GetSeat`

/ gdk_device_get_seat.

```foundation
fn GetSeat(self) Seat
```

###### `GetSource`

/ gdk_device_get_source.

```foundation
fn GetSource(self) InputSource
```

###### `GetSurfaceAtPosition`

/ gdk_device_get_surface_at_position: the surface under the pointer and the position on it.

```foundation
fn GetSurfaceAtPosition(self) Option<DeviceSurfacePosition>
```

###### `GetTimestamp`

/ gdk_device_get_timestamp: the time of the last event of the device.

```foundation
fn GetTimestamp(self) u32
```

###### `OnChanged`

/ GdkDevice::changed.

```foundation
fn OnChanged(self, $handler fn() void) Subscription
```

###### `OnNotify`

/ notify::property of the device; an empty property follows them all.

```foundation
fn OnNotify(self, property String, $handler fn() void) Subscription
```

#### `DeviceSurfacePosition`

/ The result of gdk_device_get_surface_at_position.

```foundation
struct DeviceSurfacePosition
```

Fields:

- `Surface Surface`
- `X f64`
- `Y f64`

#### `DeviceTool`

/ GdkDeviceTool, identified by its hardware serial and model.

```foundation
struct DeviceTool
```

##### Methods

###### `GetAxes`

```foundation
fn GetAxes(self) u32
```

###### `GetHardwareId`

```foundation
fn GetHardwareId(self) u64
```

###### `GetSerial`

```foundation
fn GetSerial(self) u64
```

###### `GetToolType`

```foundation
fn GetToolType(self) DeviceToolType
```

#### `Display`

/ The display of the UI thread: the Wayland connection the application runs on.

```foundation
struct Display
```

##### Methods

###### `Close`

/ gdk_display_close.

```foundation
fn Close(self) void
```

###### `GetAppLaunchContext`

/ gdk_display_get_app_launch_context.

```foundation
fn GetAppLaunchContext(self) AppLaunchContext
```

###### `GetClipboard`

/ gdk_display_get_clipboard.

```foundation
fn GetClipboard(self) Clipboard
```

###### `GetDefaultSeat`

/ gdk_display_get_default_seat.

```foundation
fn GetDefaultSeat(self) Option<Seat>
```

###### `GetMonitor`

/ g_list_model_get_item on gdk_display_get_monitors.

```foundation
fn GetMonitor(self, position u32) Option<Monitor>
```

###### `GetMonitorAtSurface`

/ gdk_display_get_monitor_at_surface.

```foundation
fn GetMonitorAtSurface(self, surface Surface) Option<Monitor>
```

###### `GetMonitorCount`

/ g_list_model_get_n_items on gdk_display_get_monitors.

```foundation
fn GetMonitorCount(self) u32
```

###### `GetMonitors`

/ gdk_display_get_monitors: the monitors in the order the compositor announced them.

```foundation
fn GetMonitors(self) own List<Monitor>
```

###### `GetName`

/ gdk_wayland_display_get_name.

```foundation
fn GetName(self) String
```

###### `GetPrimaryClipboard`

/ gdk_display_get_primary_clipboard.

```foundation
fn GetPrimaryClipboard(self) Clipboard
```

###### `IsClosed`

/ gdk_display_is_closed.

```foundation
fn IsClosed(self) bool
```

###### `OnClosed`

/ GdkDisplay::closed.

```foundation
fn OnClosed(self, $handler fn(bool) void) Subscription
```

###### `OnMonitorsChanged`

/ items-changed of gdk_display_get_monitors: position, removed, added.

```foundation
fn OnMonitorsChanged(self, $handler fn(u32, u32, u32) void) Subscription
```

#### `DownloadedPixels`

/ The bytes of a texture downloaded in a memory format, with the row stride.

```foundation
struct DownloadedPixels
```

Fields:

- `Data own Bytes`
- `Stride u64`

#### `Drag`

/ GdkDrag.

```foundation
struct Drag
```

Fields:

- `Id u64`

##### Methods

###### `DropDone`

/ gdk_drag_drop_done.

```foundation
fn DropDone(self, success bool) void
```

###### `GetActions`

/ gdk_drag_get_actions.

```foundation
fn GetActions(self) u32
```

###### `GetContent`

/ gdk_drag_get_content.

```foundation
fn GetContent(self) ContentProvider
```

###### `GetFormats`

/ gdk_drag_get_formats.

```foundation
fn GetFormats(self) ContentFormats
```

###### `GetSelectedAction`

/ gdk_drag_get_selected_action.

```foundation
fn GetSelectedAction(self) u32
```

###### `SetHotspot`

/ gdk_drag_set_hotspot.

```foundation
fn SetHotspot(self, x i32, y i32) void
```

#### `DragIcon`

/ GtkDragIcon: the root shown on the drag surface of a drag.

```foundation
struct DragIcon
```

Implements: `Widget`.

##### Methods

###### `GetChild`

/ gtk_drag_icon_get_child.

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetChild`

/ gtk_drag_icon_set_child: a child shows the icon; taking the child away does not hide it.

```foundation
fn SetChild(self, child Widget) void
```

###### `UnsetChild`

/ gtk_drag_icon_set_child (icon, NULL).

```foundation
fn UnsetChild(self) void
```

#### `DragSource`

/ GtkDragSource.

```foundation
struct DragSource
```

Implements: `EventController`, `Gesture`, `GestureSingle`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `DragCancel`

/ gtk_drag_source_drag_cancel.

```foundation
fn DragCancel(self) void
```

###### `GetActions`

/ gtk_drag_source_get_actions.

```foundation
fn GetActions(self) u32
```

###### `GetContent`

/ gtk_drag_source_get_content.

```foundation
fn GetContent(self) Option<ContentProvider>
```

###### `GetDrag`

/ gtk_drag_source_get_drag.

```foundation
fn GetDrag(self) Option<Drag>
```

###### `OnDragBegin`

/ ::drag-begin.

```foundation
fn OnDragBegin(self, $handler fn(Drag) void) SignalHandler
```

###### `OnDragCancel`

/ ::drag-cancel.

```foundation
fn OnDragCancel(self, $handler fn(Drag, u32) bool) SignalHandler
```

###### `OnDragEnd`

/ ::drag-end.

```foundation
fn OnDragEnd(self, $handler fn(Drag, bool) void) SignalHandler
```

###### `OnNotify`

/ notify::content and notify::actions.

```foundation
fn OnNotify(self, property String, $handler fn() void) Subscription
```

###### `OnPrepare`

/ ::prepare.

```foundation
fn OnPrepare(self, $handler fn(f64, f64) Option<ContentProvider>) SignalHandler
```

###### `SetActions`

/ gtk_drag_source_set_actions.

```foundation
fn SetActions(self, actions u32) void
```

###### `SetContent`

/ gtk_drag_source_set_content: the source holds the provider.

```foundation
fn SetContent(self, content Option<ContentProvider>) void
```

###### `SetIcon`

/ gtk_drag_source_set_icon.

```foundation
fn SetIcon(self, paintable Option<Paintable>, hotX i32, hotY i32) void
```

###### `UnsetContent`

/ gtk_drag_source_set_content with a null provider.

```foundation
fn UnsetContent(self) void
```

###### `UnsetIcon`

/ gtk_drag_source_set_icon with a null paintable uses the default drag icon.

```foundation
fn UnsetIcon(self) void
```

#### `DrawingArea`

/ GtkDrawingArea: a widget painted by a function on a canvas the size of its content box.

```foundation
struct DrawingArea
```

Implements: `Widget`.

##### Methods

###### `GetContentHeight`

```foundation
fn GetContentHeight(self) i32
```

###### `GetContentWidth`

```foundation
fn GetContentWidth(self) i32
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnResize`

/ ::resize: handler runs with the content width and height each time the area is given another size.

```foundation
fn OnResize(self, $handler fn(i32, i32) void) void
```

###### `SetContentHeight`

/ gtk_drawing_area_set_content_height: the height the area requests.

```foundation
fn SetContentHeight(self, height i32) void
```

###### `SetContentWidth`

/ gtk_drawing_area_set_content_width: the width the area requests.

```foundation
fn SetContentWidth(self, width i32) void
```

###### `SetDrawFunc`

/ gtk_drawing_area_set_draw_func: draw runs with the area, a canvas and the content width and height whenever
/ the area is drawn again.

```foundation
fn SetDrawFunc(self, $draw fn(DrawingArea, Canvas, i32, i32) void) void
```

#### `Drop`

/ GdkDrop.

```foundation
struct Drop
```

Fields:

- `Id u64`

##### Methods

###### `Finish`

/ gdk_drop_finish.

```foundation
fn Finish(self, chosen u32) void
```

###### `GetActions`

/ gdk_drop_get_actions.

```foundation
fn GetActions(self) u32
```

###### `GetDrag`

/ gdk_drop_get_drag: the local drag this drop comes from.

```foundation
fn GetDrag(self) Option<Drag>
```

###### `GetFormats`

/ gdk_drop_get_formats.

```foundation
fn GetFormats(self) ContentFormats
```

###### `Read`

/ gdk_drop_read_async: the bytes of the first of mimes the drop offers, with that mime type.

```foundation
fn Read(self, mimes [String], $handler fn($Option<own Bytes>, String) void) void
```

###### `ReadValue`

/ gdk_drop_read_value_async for a value of typeName, delivered on the UI thread: None when the
/ drop cannot give one.

```foundation
fn ReadValue(self, typeName String, $handler fn($Option<ContentValue>) void) void
```

###### `Status`

/ gdk_drop_status.

```foundation
fn Status(self, actions u32, preferred u32) void
```

#### `DropControllerMotion`

/ GtkDropControllerMotion.

```foundation
struct DropControllerMotion
```

Implements: `EventController`.

##### Methods

###### `ContainsPointer`

/ gtk_drop_controller_motion_contains_pointer.

```foundation
fn ContainsPointer(self) bool
```

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetDrop`

/ gtk_drop_controller_motion_get_drop.

```foundation
fn GetDrop(self) Option<Drop>
```

###### `IsPointer`

/ gtk_drop_controller_motion_is_pointer.

```foundation
fn IsPointer(self) bool
```

###### `OnEnter`

/ ::enter.

```foundation
fn OnEnter(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnLeave`

/ ::leave.

```foundation
fn OnLeave(self, $handler fn() void) SignalHandler
```

###### `OnMotion`

/ ::motion.

```foundation
fn OnMotion(self, $handler fn(f64, f64) void) SignalHandler
```

#### `DropDown`

```foundation
struct DropDown
```

Implements: `Widget`, `IsDropDown`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `DropTarget`

/ GtkDropTarget.

```foundation
struct DropTarget
```

Implements: `EventController`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetActions`

/ gtk_drop_target_get_actions.

```foundation
fn GetActions(self) u32
```

###### `GetCurrentDrop`

/ gtk_drop_target_get_current_drop.

```foundation
fn GetCurrentDrop(self) Option<Drop>
```

###### `GetFormats`

/ gtk_drop_target_get_formats.

```foundation
fn GetFormats(self) Option<ContentFormats>
```

###### `GetPreload`

/ gtk_drop_target_get_preload.

```foundation
fn GetPreload(self) bool
```

###### `GetValue`

/ gtk_drop_target_get_value.

```foundation
fn GetValue(self) Option<ContentValue>
```

###### `OnAccept`

/ ::accept.

```foundation
fn OnAccept(self, $handler fn(Drop) bool) SignalHandler
```

###### `OnDrop`

/ ::drop.

```foundation
fn OnDrop(self, $handler fn(ContentValue, f64, f64) bool) SignalHandler
```

###### `OnEnter`

/ ::enter.

```foundation
fn OnEnter(self, $handler fn(f64, f64) u32) SignalHandler
```

###### `OnLeave`

/ ::leave.

```foundation
fn OnLeave(self, $handler fn() void) SignalHandler
```

###### `OnMotion`

/ ::motion.

```foundation
fn OnMotion(self, $handler fn(f64, f64) u32) SignalHandler
```

###### `Reject`

/ gtk_drop_target_reject.

```foundation
fn Reject(self) void
```

###### `SetActions`

/ gtk_drop_target_set_actions.

```foundation
fn SetActions(self, actions u32) void
```

###### `SetGtypes`

/ gtk_drop_target_set_gtypes.

```foundation
fn SetGtypes(self, types [String]) void
```

###### `SetPreload`

/ gtk_drop_target_set_preload.

```foundation
fn SetPreload(self, preload bool) void
```

#### `DropTargetAsync`

/ GtkDropTargetAsync.

```foundation
struct DropTargetAsync
```

Implements: `EventController`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetActions`

/ gtk_drop_target_async_get_actions.

```foundation
fn GetActions(self) u32
```

###### `GetFormats`

/ gtk_drop_target_async_get_formats.

```foundation
fn GetFormats(self) Option<ContentFormats>
```

###### `OnAccept`

/ ::accept.

```foundation
fn OnAccept(self, $handler fn(Drop) bool) SignalHandler
```

###### `OnDragEnter`

/ ::drag-enter.

```foundation
fn OnDragEnter(self, $handler fn(Drop, f64, f64) u32) SignalHandler
```

###### `OnDragLeave`

/ ::drag-leave.

```foundation
fn OnDragLeave(self, $handler fn(Drop) void) SignalHandler
```

###### `OnDragMotion`

/ ::drag-motion.

```foundation
fn OnDragMotion(self, $handler fn(Drop, f64, f64) u32) SignalHandler
```

###### `OnDrop`

/ ::drop.

```foundation
fn OnDrop(self, $handler fn(Drop, f64, f64) bool) SignalHandler
```

###### `RejectDrop`

/ gtk_drop_target_async_reject_drop.

```foundation
fn RejectDrop(self, drop Drop) void
```

###### `SetActions`

/ gtk_drop_target_async_set_actions.

```foundation
fn SetActions(self, actions u32) void
```

###### `SetFormats`

/ gtk_drop_target_async_set_formats.

```foundation
fn SetFormats(self, formats Option<ContentFormats>) void
```

#### `EditableGetSelectionBoundsResult`

/ The bounds gtk_editable_get_selection_bounds returns, start before end.

```foundation
struct EditableGetSelectionBoundsResult
```

Fields:

- `StartPos i32`
- `EndPos i32`

#### `EditableLabel`

/ GtkEditableLabel: a label that turns into an entry to change its text.
/ Its CSS nodes are editablelabel[.editing] with a stack of the label and the text.

```foundation
struct EditableLabel
```

Implements: `Widget`.

##### Methods

###### `GetEditable`

```foundation
fn GetEditable(self) bool
```

###### `GetEditing`

/ Whether the text is being edited.

```foundation
fn GetEditing(self) bool
```

###### `GetText`

/ The text, as it stands in the entry.

```foundation
fn GetText(self) String
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnChanged`

/ ::changed of the entry.

```foundation
fn OnChanged(self, $handler fn() void) Subscription
```

###### `SetEditable`

/ Lets the text be changed; turning it off drops an edit that is under way.

```foundation
fn SetEditable(self, editable bool) void
```

###### `SetMaxWidthChars`

```foundation
fn SetMaxWidthChars(self, count i32) void
```

###### `SetText`

```foundation
fn SetText(self, value String) void
```

###### `SetWidthChars`

```foundation
fn SetWidthChars(self, count i32) void
```

###### `SetXalign`

```foundation
fn SetXalign(self, xalign f32) void
```

###### `StartEditing`

/ gtk_editable_label_start_editing.

```foundation
fn StartEditing(self) void
```

###### `StopEditing`

/ gtk_editable_label_stop_editing: commit keeps the typed text, otherwise the old one returns.

```foundation
fn StopEditing(self, commit bool) void
```

#### `EditableRef`

/ Any GtkEditable, as gtk_editable_get_delegate returns it.

```foundation
struct EditableRef
```

Implements: `Widget`, `Editable`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `EmojiChooser`

/ GtkEmojiChooser: a popover that lets the user pick an emoji by section or by name.

```foundation
struct EmojiChooser
```

Implements: `Widget`, `IsPopover`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnEmojiPicked`

/ ::emoji-picked, with the text of the emoji.

```foundation
fn OnEmojiPicked(self, $handler fn(String) void) Subscription
```

#### `Entry`

/ GtkEntry: a single line text entry with optional icons and progress.

```foundation
struct Entry
```

Implements: `Widget`, `Editable`.

##### Methods

###### `ActivateIcon`

/ gtk_entry_activate_icon: an activatable icon with an image emits press then release.

```foundation
fn ActivateIcon(self, iconPos EntryIconPosition) bool
```

###### `EntryGetAlignment`

```foundation
fn EntryGetAlignment(self) f32
```

###### `EntrySetAlignment`

```foundation
fn EntrySetAlignment(self, xalign f32) void
```

###### `GetActivatesDefault`

```foundation
fn GetActivatesDefault(self) bool
```

###### `GetAttributes`

/ gtk_entry_get_attributes.

```foundation
fn GetAttributes(self) Option<AttrList>
```

###### `GetBuffer`

```foundation
fn GetBuffer(self) EntryBuffer
```

###### `GetCurrentIconDragSource`

/ gtk_entry_get_current_icon_drag_source.

```foundation
fn GetCurrentIconDragSource(self) i32
```

###### `GetExtraMenu`

/ gtk_entry_get_extra_menu.

```foundation
fn GetExtraMenu(self) Option<MenuModel>
```

###### `GetHasFrame`

/ gtk_entry_get_has_frame: an entry without the flat class.

```foundation
fn GetHasFrame(self) bool
```

###### `GetIconActivatable`

```foundation
fn GetIconActivatable(self, iconPos EntryIconPosition) bool
```

###### `GetIconArea`

/ gtk_entry_get_icon_area: the icon's bounds in entry coordinates, rounded outwards.

```foundation
fn GetIconArea(self, iconPos EntryIconPosition) Rectangle
```

###### `GetIconAtPos`

/ gtk_entry_get_icon_at_pos.

```foundation
fn GetIconAtPos(self, x i32, y i32) i32
```

###### `GetIconGicon`

/ gtk_entry_get_icon_gicon.

```foundation
fn GetIconGicon(self, iconPos EntryIconPosition) Option<Icon>
```

###### `GetIconName`

```foundation
fn GetIconName(self, iconPos EntryIconPosition) String
```

###### `GetIconPaintable`

```foundation
fn GetIconPaintable(self, iconPos EntryIconPosition) Option<Paintable>
```

###### `GetIconSensitive`

```foundation
fn GetIconSensitive(self, iconPos EntryIconPosition) bool
```

###### `GetIconStorageType`

```foundation
fn GetIconStorageType(self, iconPos EntryIconPosition) ImageType
```

###### `GetIconTooltipMarkup`

/ gtk_entry_get_icon_tooltip_markup.

```foundation
fn GetIconTooltipMarkup(self, iconPos EntryIconPosition) String
```

###### `GetIconTooltipText`

/ gtk_entry_get_icon_tooltip_text: the markup with its tags and entities resolved.

```foundation
fn GetIconTooltipText(self, iconPos EntryIconPosition) String
```

###### `GetInputHints`

```foundation
fn GetInputHints(self) u32
```

###### `GetInputPurpose`

```foundation
fn GetInputPurpose(self) InputPurpose
```

###### `GetInvisibleChar`

```foundation
fn GetInvisibleChar(self) u32
```

###### `GetMaxLength`

```foundation
fn GetMaxLength(self) i32
```

###### `GetMenuEntryIconText`

```foundation
fn GetMenuEntryIconText(self, iconPos EntryIconPosition) String
```

###### `GetOverwriteMode`

```foundation
fn GetOverwriteMode(self) bool
```

###### `GetPlaceholderText`

```foundation
fn GetPlaceholderText(self) String
```

###### `GetProgressFraction`

```foundation
fn GetProgressFraction(self) f64
```

###### `GetProgressPulseStep`

```foundation
fn GetProgressPulseStep(self) f64
```

###### `GetTextLength`

```foundation
fn GetTextLength(self) u16
```

###### `GetVisibility`

```foundation
fn GetVisibility(self) bool
```

###### `GrabFocusWithoutSelecting`

```foundation
fn GrabFocusWithoutSelecting(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `OnIconPress`

/ ::icon-press.

```foundation
fn OnIconPress(self, $handler fn(EntryIconPosition) void) Subscription
```

###### `OnIconRelease`

/ ::icon-release.

```foundation
fn OnIconRelease(self, $handler fn(EntryIconPosition) void) Subscription
```

###### `ProgressPulse`

```foundation
fn ProgressPulse(self) void
```

###### `ResetImContext`

/ gtk_entry_reset_im_context.

```foundation
fn ResetImContext(self) void
```

###### `SetActivatesDefault`

```foundation
fn SetActivatesDefault(self, setting bool) void
```

###### `SetAttributes`

/ gtk_entry_set_attributes.

```foundation
fn SetAttributes(self, &attributes AttrList) void
```

###### `SetBuffer`

```foundation
fn SetBuffer(self, buffer EntryBuffer) void
```

###### `SetExtraMenu`

/ gtk_entry_set_extra_menu.

```foundation
fn SetExtraMenu(self, model IsMenuModel) void
```

###### `SetHasFrame`

/ gtk_entry_set_has_frame.

```foundation
fn SetHasFrame(self, setting bool) void
```

###### `SetIconActivatable`

/ gtk_entry_set_icon_activatable.

```foundation
fn SetIconActivatable(self, iconPos EntryIconPosition, activatable bool) void
```

###### `SetIconDragSource`

/ gtk_entry_set_icon_drag_source: dragging the icon offers provider with actions.

```foundation
fn SetIconDragSource(self, iconPos EntryIconPosition, provider ContentProvider, actions u32) void
```

###### `SetIconFromGicon`

/ gtk_entry_set_icon_from_gicon.

```foundation
fn SetIconFromGicon(self, iconPos EntryIconPosition, $icon Icon) void
```

###### `SetIconFromIconName`

/ gtk_entry_set_icon_from_icon_name.

```foundation
fn SetIconFromIconName(self, iconPos EntryIconPosition, iconName String) void
```

###### `SetIconFromPaintable`

/ gtk_entry_set_icon_from_paintable.

```foundation
fn SetIconFromPaintable(self, iconPos EntryIconPosition, paintable Option<Paintable>) void
```

###### `SetIconSensitive`

/ gtk_entry_set_icon_sensitive.

```foundation
fn SetIconSensitive(self, iconPos EntryIconPosition, sensitive bool) void
```

###### `SetIconTooltipMarkup`

/ gtk_entry_set_icon_tooltip_markup.

```foundation
fn SetIconTooltipMarkup(self, iconPos EntryIconPosition, tooltip String) void
```

###### `SetIconTooltipText`

/ gtk_entry_set_icon_tooltip_text: the text escaped as markup.

```foundation
fn SetIconTooltipText(self, iconPos EntryIconPosition, tooltip String) void
```

###### `SetInputHints`

```foundation
fn SetInputHints(self, hints u32) void
```

###### `SetInputPurpose`

```foundation
fn SetInputPurpose(self, purpose InputPurpose) void
```

###### `SetInvisibleChar`

```foundation
fn SetInvisibleChar(self, ch u32) void
```

###### `SetMaxLength`

```foundation
fn SetMaxLength(self, max i32) void
```

###### `SetMenuEntryIconText`

```foundation
fn SetMenuEntryIconText(self, iconPos EntryIconPosition, textValue String) void
```

###### `SetOverwriteMode`

```foundation
fn SetOverwriteMode(self, overwrite bool) void
```

###### `SetPlaceholderText`

```foundation
fn SetPlaceholderText(self, textValue String) void
```

###### `SetProgressFraction`

/ gtk_entry_set_progress_fraction: the bar shows while the fraction is above zero.

```foundation
fn SetProgressFraction(self, fraction f64) void
```

###### `SetProgressPulseStep`

```foundation
fn SetProgressPulseStep(self, fraction f64) void
```

###### `SetVisibility`

```foundation
fn SetVisibility(self, visible bool) void
```

###### `UnsetAttributes`

/ gtk_entry_set_attributes with a null list.

```foundation
fn UnsetAttributes(self) void
```

###### `UnsetExtraMenu`

/ gtk_entry_set_extra_menu (self.handle(), NULL).

```foundation
fn UnsetExtraMenu(self) void
```

###### `UnsetIconFromGicon`

/ gtk_entry_set_icon_from_gicon with no icon.

```foundation
fn UnsetIconFromGicon(self, iconPos EntryIconPosition) void
```

###### `UnsetIconFromPaintable`

```foundation
fn UnsetIconFromPaintable(self, iconPos EntryIconPosition) void
```

###### `UnsetInvisibleChar`

```foundation
fn UnsetInvisibleChar(self) void
```

#### `EntryBuffer`

/ GtkEntryBuffer: holds the text of an editable; several widgets may share one.

```foundation
struct EntryBuffer
```

##### Methods

###### `DeleteText`

```foundation
fn DeleteText(self, position u32, count i32) u32
```

###### `EmitDeletedText`

/ gtk_entry_buffer_emit_deleted_text.

```foundation
fn EmitDeletedText(self, position u32, count u32) void
```

###### `EmitInsertedText`

/ gtk_entry_buffer_emit_inserted_text.

```foundation
fn EmitInsertedText(self, position u32, chars String, count u32) void
```

###### `GetBytes`

```foundation
fn GetBytes(self) u64
```

###### `GetLength`

```foundation
fn GetLength(self) u32
```

###### `GetMaxLength`

```foundation
fn GetMaxLength(self) i32
```

###### `GetText`

```foundation
fn GetText(self) String
```

###### `InsertText`

```foundation
fn InsertText(self, position u32, chars String, count i32) u32
```

###### `OnDeletedText`

/ ::deleted-text with the position and the count of removed characters.

```foundation
fn OnDeletedText(self, $handler fn(u32, u32) void) Subscription
```

###### `OnInsertedText`

/ ::inserted-text with the position, the inserted characters and their count.

```foundation
fn OnInsertedText(self, $handler fn(u32, String, u32) void) Subscription
```

###### `OnMaxLength`

/ notify::max-length.

```foundation
fn OnMaxLength(self, $handler fn() void) Subscription
```

###### `OnText`

/ notify::text.

```foundation
fn OnText(self, $handler fn() void) Subscription
```

###### `SetMaxLength`

```foundation
fn SetMaxLength(self, maxLength i32) void
```

###### `SetText`

```foundation
fn SetText(self, chars String, count i32) void
```

#### `EventControllerFocus`

/ GtkEventControllerFocus.

```foundation
struct EventControllerFocus
```

Implements: `EventController`.

##### Methods

###### `ContainsFocus`

```foundation
fn ContainsFocus(self) bool
```

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `IsFocus`

```foundation
fn IsFocus(self) bool
```

###### `OnEnter`

```foundation
fn OnEnter(self, $handler fn() void) SignalHandler
```

###### `OnLeave`

```foundation
fn OnLeave(self, $handler fn() void) SignalHandler
```

#### `EventControllerKey`

/ GtkEventControllerKey.

```foundation
struct EventControllerKey
```

Implements: `EventController`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `Forward`

/ gtk_event_controller_key_forward: send the current key event to this widget's controllers.

```foundation
fn Forward(self, widget Widget) bool
```

###### `GetGroup`

/ gtk_event_controller_key_get_group: the layout of the key event being handled.

```foundation
fn GetGroup(self) u32
```

###### `OnKeyPressed`

```foundation
fn OnKeyPressed(self, $handler fn(u32, u32, u32) bool) SignalHandler
```

###### `OnKeyReleased`

```foundation
fn OnKeyReleased(self, $handler fn(u32, u32, u32) void) SignalHandler
```

###### `OnModifiers`

```foundation
fn OnModifiers(self, $handler fn(u32) bool) SignalHandler
```

###### `SetImContext`

/ gtk_event_controller_key_set_im_context: keys go through the context first.

```foundation
fn SetImContext(self, context Option<InputMethodContext>) void
```

#### `EventControllerLegacy`

/ GtkEventControllerLegacy: every event reaches ::event before the other controllers of its phase.

```foundation
struct EventControllerLegacy
```

Implements: `EventController`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `OnEvent`

/ GtkEventControllerLegacy::event: true stops the event.

```foundation
fn OnEvent(self, $handler fn(InputEvent) bool) SignalHandler
```

#### `EventControllerMotion`

/ GtkEventControllerMotion.

```foundation
struct EventControllerMotion
```

Implements: `EventController`.

##### Methods

###### `ContainsPointer`

```foundation
fn ContainsPointer(self) bool
```

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `IsPointer`

```foundation
fn IsPointer(self) bool
```

###### `OnEnter`

```foundation
fn OnEnter(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnLeave`

```foundation
fn OnLeave(self, $handler fn() void) SignalHandler
```

###### `OnMotion`

```foundation
fn OnMotion(self, $handler fn(f64, f64) void) SignalHandler
```

#### `EventControllerRef`

/ A typed handle to an event controller returned by Widget.ObserveControllers.

```foundation
struct EventControllerRef
```

Implements: `EventController`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

#### `EventControllerScroll`

/ GtkEventControllerScroll.

```foundation
struct EventControllerScroll
```

Implements: `EventController`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetFlags`

```foundation
fn GetFlags(self) u32
```

###### `GetUnit`

```foundation
fn GetUnit(self) ScrollUnit
```

###### `OnDecelerate`

```foundation
fn OnDecelerate(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnScroll`

```foundation
fn OnScroll(self, $handler fn(f64, f64) bool) SignalHandler
```

###### `OnScrollBegin`

```foundation
fn OnScrollBegin(self, $handler fn() void) SignalHandler
```

###### `OnScrollEnd`

```foundation
fn OnScrollEnd(self, $handler fn() void) SignalHandler
```

###### `SetFlags`

```foundation
fn SetFlags(self, flags u32) void
```

#### `EventPosition`

/ The surface coordinates gdk_event_get_position returns.

```foundation
struct EventPosition
```

Fields:

- `X f64`
- `Y f64`

#### `EventSequence`

/ GdkEventSequence: the touch point an event belongs to; zero is the pointer.

```foundation
struct EventSequence
```

Fields:

- `Id u64`

#### `Expander`

/ GtkExpander.

```foundation
struct Expander
```

Implements: `Widget`.

##### Methods

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetExpanded`

```foundation
fn GetExpanded(self) bool
```

###### `GetLabel`

/ gtk_expander_get_label: the label text with its markup, empty when the label widget is not a GtkLabel.

```foundation
fn GetLabel(self) String
```

###### `GetLabelWidget`

```foundation
fn GetLabelWidget(self) Option<WidgetRef>
```

###### `GetResizeToplevel`

```foundation
fn GetResizeToplevel(self) bool
```

###### `GetUseMarkup`

```foundation
fn GetUseMarkup(self) bool
```

###### `GetUseUnderline`

```foundation
fn GetUseUnderline(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `SetExpanded`

```foundation
fn SetExpanded(self, expanded bool) void
```

###### `SetLabel`

```foundation
fn SetLabel(self, label String) void
```

###### `SetLabelWidget`

```foundation
fn SetLabelWidget(self, labelWidget Widget) void
```

###### `SetResizeToplevel`

/ gtk_expander_set_resize_toplevel.

```foundation
fn SetResizeToplevel(self, resizeToplevel bool) void
```

###### `SetUseMarkup`

```foundation
fn SetUseMarkup(self, useMarkup bool) void
```

###### `SetUseUnderline`

```foundation
fn SetUseUnderline(self, useUnderline bool) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

###### `UnsetLabelWidget`

```foundation
fn UnsetLabelWidget(self) void
```

#### `Expression`

/ A typed expression and the widget properties that can change its evaluation.

```foundation
struct Expression
```

##### Methods

###### `Bind`

/ Sets the target immediately and whenever evaluation can change.

```foundation
fn Bind(self, target Widget, context Option<WidgetRef>, $setter fn(WidgetRef, ContentValue) void) ExpressionWatch
```

###### `Evaluate`

```foundation
fn Evaluate(self, context Option<WidgetRef>) Option<ContentValue>
```

###### `GetValueType`

/ The registered name of the type used by the evaluated value.

```foundation
fn GetValueType(self) String
```

###### `IsStatic`

```foundation
fn IsStatic(self) bool
```

###### `Ref`

```foundation
fn Ref(self) own Expression
```

###### `Watch`

```foundation
fn Watch(self, context Option<WidgetRef>, $notify fn() void) ExpressionWatch
```

#### `ExpressionDependency`

/ A widget property whose notification can invalidate an expression. A missing widget uses this.

```foundation
struct ExpressionDependency
```

Fields:

- `Widget Option<WidgetRef>`
- `Property String`

#### `ExpressionWatch`

/ A live GtkExpressionWatch. Calling Unwatch also releases the notification closure.

```foundation
struct ExpressionWatch
```

##### Methods

###### `Unwatch`

```foundation
fn Unwatch(self) void
```

#### `FileDialog`

/ GtkFileDialog: asks for files and folders through the xdg-desktop-portal FileChooser.

```foundation
struct FileDialog
```

##### Methods

###### `AddFilter`

/ g_list_store_append on the list of filters of gtk_file_dialog_get_filters.

```foundation
fn AddFilter(self, filter FileFilter) void
```

###### `FilterCount`

/ Returns how many filters the dialog offers.

```foundation
fn FilterCount(self) i32
```

###### `GetAcceptLabel`

/ gtk_file_dialog_get_accept_label.

```foundation
fn GetAcceptLabel(self) String
```

###### `GetDefaultFilter`

/ gtk_file_dialog_get_default_filter.

```foundation
fn GetDefaultFilter(self) Option<FileFilter>
```

###### `GetFilters`

/ gtk_file_dialog_get_filters, as the filters in order; none when never set.

```foundation
fn GetFilters(self) Option<own List<FileFilter>>
```

###### `GetInitialFile`

/ gtk_file_dialog_get_initial_file.

```foundation
fn GetInitialFile(self) Option<String>
```

###### `GetInitialFolder`

/ gtk_file_dialog_get_initial_folder.

```foundation
fn GetInitialFolder(self) Option<String>
```

###### `GetInitialName`

/ gtk_file_dialog_get_initial_name.

```foundation
fn GetInitialName(self) String
```

###### `GetModal`

```foundation
fn GetModal(self) bool
```

###### `GetTitle`

/ gtk_file_dialog_get_title.

```foundation
fn GetTitle(self) String
```

###### `Open`

/ gtk_file_dialog_open with its finish: one existing file.

```foundation
fn Open(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<String, DialogError>>
```

###### `OpenAsync`

```foundation
fn OpenAsync(self, parent Option<Window>, $cancellation Option<Cancellation>, $ready fn(FileDialog, $FileDialogResult) void) void
```

###### `OpenFinish`

```foundation
fn OpenFinish(self, $result FileDialogResult) Result<String, DialogError>
```

###### `OpenMultiple`

/ gtk_file_dialog_open_multiple with its finish.

```foundation
fn OpenMultiple(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<own List<String>, DialogError>>
```

###### `OpenMultipleAsync`

```foundation
fn OpenMultipleAsync(self, parent Option<Window>, $cancellation Option<Cancellation>, $ready fn(FileDialog, $FileDialogResult) void) void
```

###### `OpenMultipleFinish`

```foundation
fn OpenMultipleFinish(self, $result FileDialogResult) Result<own List<String>, DialogError>
```

###### `OpenMultipleTextFiles`

/ gtk_file_dialog_open_multiple_text_files with its finish.

```foundation
fn OpenMultipleTextFiles(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<TextFilesChoice, DialogError>>
```

###### `OpenTextFile`

/ gtk_file_dialog_open_text_file with its finish: the file and the chosen encoding.

```foundation
fn OpenTextFile(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<TextFileChoice, DialogError>>
```

###### `Save`

/ gtk_file_dialog_save with its finish.

```foundation
fn Save(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<String, DialogError>>
```

###### `SaveAsync`

```foundation
fn SaveAsync(self, parent Option<Window>, $cancellation Option<Cancellation>, $ready fn(FileDialog, $FileDialogResult) void) void
```

###### `SaveFinish`

```foundation
fn SaveFinish(self, $result FileDialogResult) Result<String, DialogError>
```

###### `SaveTextFile`

/ gtk_file_dialog_save_text_file with its finish: the file, encoding and line ending.

```foundation
fn SaveTextFile(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<SavedTextFileChoice, DialogError>>
```

###### `SelectFolder`

/ gtk_file_dialog_select_folder with its finish.

```foundation
fn SelectFolder(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<String, DialogError>>
```

###### `SelectFolderAsync`

```foundation
fn SelectFolderAsync(self, parent Option<Window>, $cancellation Option<Cancellation>, $ready fn(FileDialog, $FileDialogResult) void) void
```

###### `SelectFolderFinish`

```foundation
fn SelectFolderFinish(self, $result FileDialogResult) Result<String, DialogError>
```

###### `SelectMultipleFolders`

/ gtk_file_dialog_select_multiple_folders with its finish.

```foundation
fn SelectMultipleFolders(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<own List<String>, DialogError>>
```

###### `SelectMultipleFoldersAsync`

```foundation
fn SelectMultipleFoldersAsync(self, parent Option<Window>, $cancellation Option<Cancellation>, $ready fn(FileDialog, $FileDialogResult) void) void
```

###### `SelectMultipleFoldersFinish`

```foundation
fn SelectMultipleFoldersFinish(self, $result FileDialogResult) Result<own List<String>, DialogError>
```

###### `SetAcceptLabel`

/ gtk_file_dialog_set_accept_label.

```foundation
fn SetAcceptLabel(self, acceptLabel String) void
```

###### `SetDefaultFilter`

/ gtk_file_dialog_set_default_filter.

```foundation
fn SetDefaultFilter(self, filter FileFilter) void
```

###### `SetFilters`

/ gtk_file_dialog_set_filters.

```foundation
fn SetFilters(self, filters [FileFilter]) void
```

###### `SetInitialFile`

/ gtk_file_dialog_set_initial_file: sets the initial folder and name from the path.

```foundation
fn SetInitialFile(self, file String) void
```

###### `SetInitialFolder`

/ gtk_file_dialog_set_initial_folder: with an initial name the initial file follows.

```foundation
fn SetInitialFolder(self, folder String) void
```

###### `SetInitialName`

/ gtk_file_dialog_set_initial_name: with an initial folder the initial file follows.

```foundation
fn SetInitialName(self, name String) void
```

###### `SetModal`

/ gtk_file_dialog_set_modal.

```foundation
fn SetModal(self, modal bool) void
```

###### `SetTitle`

/ gtk_file_dialog_set_title.

```foundation
fn SetTitle(self, title String) void
```

###### `TakeFiltersOf`

/ Offers the filters of another dialog in place of its own.

```foundation
fn TakeFiltersOf(self, other FileDialog) void
```

###### `UnsetDefaultFilter`

```foundation
fn UnsetDefaultFilter(self) void
```

###### `UnsetFilters`

```foundation
fn UnsetFilters(self) void
```

###### `UnsetInitialFile`

```foundation
fn UnsetInitialFile(self) void
```

###### `UnsetInitialFolder`

```foundation
fn UnsetInitialFolder(self) void
```

#### `FileDialogResult`

/ A one-shot GtkFileDialog result, associated with its originating dialog and operation.

```foundation
struct FileDialogResult
```

#### `FileFilter`

/ GtkFileFilter: a set of glob, suffix and content-type rules the file chooser shows files by.

```foundation
struct FileFilter
```

##### Methods

###### `AddImageFormats`

/ gtk_file_filter_add_pixbuf_formats over the formats the toolkit decodes.

```foundation
fn AddImageFormats(self) void
```

###### `AddMimeType`

/ gtk_file_filter_add_mime_type.

```foundation
fn AddMimeType(self, mimeType String) void
```

###### `AddMimeTypes`

/ gtk_file_filter_add_mime_types: one rule matching any of the types, taken as given.

```foundation
fn AddMimeTypes(self, mimeTypes [String]) void
```

###### `AddPattern`

/ gtk_file_filter_add_pattern.

```foundation
fn AddPattern(self, pattern String) void
```

###### `AddSuffix`

/ gtk_file_filter_add_suffix: a case-insensitive "*.suffix" rule.

```foundation
fn AddSuffix(self, suffix String) void
```

###### `GetAttributes`

/ gtk_file_filter_get_attributes.

```foundation
fn GetAttributes(self) own List<String>
```

###### `GetName`

/ gtk_file_filter_get_name.

```foundation
fn GetName(self) String
```

###### `SetName`

/ gtk_file_filter_set_name.

```foundation
fn SetName(self, name String) void
```

#### `FileLauncher`

/ GtkFileLauncher: opens a file or shows it in its folder.

```foundation
struct FileLauncher
```

##### Methods

###### `GetAlwaysAsk`

/ gtk_file_launcher_get_always_ask.

```foundation
fn GetAlwaysAsk(self) bool
```

###### `GetFile`

/ gtk_file_launcher_get_file.

```foundation
fn GetFile(self) Option<String>
```

###### `GetWritable`

/ gtk_file_launcher_get_writable.

```foundation
fn GetWritable(self) bool
```

###### `Launch`

/ gtk_file_launcher_launch with gtk_file_launcher_launch_finish.

```foundation
fn Launch(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<bool, LaunchError>>
```

###### `LaunchAsync`

/ gtk_file_launcher_launch: ready runs on the UI loop with what gtk_file_launcher_launch_finish returns.

```foundation
fn LaunchAsync(self, parent Option<Window>, $cancellation Option<Cancellation>, $ready fn(Result<bool, LaunchError>) void) void
```

###### `OpenContainingFolder`

/ gtk_file_launcher_open_containing_folder with its finish.

```foundation
fn OpenContainingFolder(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<bool, LaunchError>>
```

###### `OpenContainingFolderAsync`

/ gtk_file_launcher_open_containing_folder: ready runs on the UI loop with its result.

```foundation
fn OpenContainingFolderAsync(self, parent Option<Window>, $cancellation Option<Cancellation>, $ready fn(Result<bool, LaunchError>) void) void
```

###### `SetAlwaysAsk`

/ gtk_file_launcher_set_always_ask.

```foundation
fn SetAlwaysAsk(self, alwaysAsk bool) void
```

###### `SetFile`

/ gtk_file_launcher_set_file.

```foundation
fn SetFile(self, file Option<String>) void
```

###### `SetWritable`

/ gtk_file_launcher_set_writable.

```foundation
fn SetWritable(self, writable bool) void
```

#### `Filter`

/ A GtkFilter.

```foundation
struct Filter
```

Implements: `IsFilter`.

##### Methods

###### `FilterHandle`

```foundation
fn FilterHandle(self) WidgetId
```

#### `FilterListModel`

/ GtkFilterListModel.

```foundation
struct FilterListModel
```

Implements: `IsListModel`.

##### Methods

###### `GetFilter`

```foundation
fn GetFilter(self) Option<Filter>
```

###### `GetModel`

```foundation
fn GetModel(self) Option<ListModel>
```

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

###### `SetFilter`

/ gtk_filter_list_model_set_filter.

```foundation
fn SetFilter(self, filter IsFilter) void
```

###### `SetModel`

/ gtk_filter_list_model_set_model.

```foundation
fn SetModel(self, model IsListModel) void
```

###### `UnsetFilter`

```foundation
fn UnsetFilter(self) void
```

#### `Fixed`

/ GtkFixed.

```foundation
struct Fixed
```

Implements: `Widget`.

##### Methods

###### `GetChildPosition`

/ gtk_fixed_get_child_position: where the child's origin lands in the fixed.

```foundation
fn GetChildPosition(self, widget Widget) FixedGetChildPositionResult
```

###### `GetChildTransform`

/ gtk_fixed_get_child_transform.

```foundation
fn GetChildTransform(self, widget Widget) Option<Transform>
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `Move`

/ gtk_fixed_move.

```foundation
fn Move(self, widget Widget, x f64, y f64) void
```

###### `Put`

/ gtk_fixed_put.

```foundation
fn Put(self, widget Widget, x f64, y f64) void
```

###### `Remove`

/ gtk_fixed_remove.

```foundation
fn Remove(self, widget Widget) void
```

###### `SetChildTransform`

/ gtk_fixed_set_child_transform.

```foundation
fn SetChildTransform(self, widget Widget, transform Transform) void
```

###### `UnsetChildTransform`

/ gtk_fixed_set_child_transform with a NULL transform.

```foundation
fn UnsetChildTransform(self, widget Widget) void
```

#### `FixedGetChildPositionResult`

```foundation
struct FixedGetChildPositionResult
```

Fields:

- `X f64`
- `Y f64`

#### `FlowBox`

/ GtkFlowBox: children in reflowing lines, selectable and activatable.

```foundation
struct FlowBox
```

Implements: `Widget`, `Orientable`.

##### Methods

###### `Append`

```foundation
fn Append(self, child Widget) void
```

###### `BindModel`

/ gtk_flow_box_bind_model: createWidget returns the id of the widget made for an item.

```foundation
fn BindModel(self, model IsListModel, $createWidget fn(ModelItem) WidgetId) void
```

###### `GetActivateOnSingleClick`

```foundation
fn GetActivateOnSingleClick(self) bool
```

###### `GetChildAtIndex`

```foundation
fn GetChildAtIndex(self, index i32) Option<FlowBoxChild>
```

###### `GetChildAtPos`

```foundation
fn GetChildAtPos(self, x i32, y i32) Option<FlowBoxChild>
```

###### `GetColumnSpacing`

```foundation
fn GetColumnSpacing(self) u32
```

###### `GetHomogeneous`

```foundation
fn GetHomogeneous(self) bool
```

###### `GetMaxChildrenPerLine`

```foundation
fn GetMaxChildrenPerLine(self) u32
```

###### `GetMinChildrenPerLine`

```foundation
fn GetMinChildrenPerLine(self) u32
```

###### `GetOrientation`

```foundation
fn GetOrientation(self) Orientation
```

###### `GetRowSpacing`

```foundation
fn GetRowSpacing(self) u32
```

###### `GetSelectedChildren`

/ gtk_flow_box_get_selected_children.

```foundation
fn GetSelectedChildren(self) own List<FlowBoxChild>
```

###### `GetSelectionMode`

```foundation
fn GetSelectionMode(self) SelectionMode
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `Insert`

```foundation
fn Insert(self, widget Widget, position i32) void
```

###### `InvalidateFilter`

```foundation
fn InvalidateFilter(self) void
```

###### `InvalidateSort`

```foundation
fn InvalidateSort(self) void
```

###### `OnChildActivated`

/ ::child-activated.

```foundation
fn OnChildActivated(self, $handler fn(FlowBoxChild) void) Subscription
```

###### `OnSelectedChildrenChanged`

/ ::selected-children-changed.

```foundation
fn OnSelectedChildrenChanged(self, $handler fn() void) Subscription
```

###### `Prepend`

```foundation
fn Prepend(self, child Widget) void
```

###### `Remove`

```foundation
fn Remove(self, widget Widget) void
```

###### `RemoveAll`

/ gtk_flow_box_remove_all.

```foundation
fn RemoveAll(self) void
```

###### `SelectAll`

/ gtk_flow_box_select_all: only in multiple selection mode.

```foundation
fn SelectAll(self) void
```

###### `SelectChild`

```foundation
fn SelectChild(self, child FlowBoxChild) void
```

###### `SelectedForeach`

```foundation
fn SelectedForeach(self, $func fn(FlowBox, FlowBoxChild) void) void
```

###### `SetAcceptUnpairedRelease`

```foundation
fn SetAcceptUnpairedRelease(self, accept bool) void
```

###### `SetActivateOnSingleClick`

```foundation
fn SetActivateOnSingleClick(self, single bool) void
```

###### `SetColumnSpacing`

```foundation
fn SetColumnSpacing(self, spacing u32) void
```

###### `SetFilterFunc`

/ gtk_flow_box_set_filter_func.

```foundation
fn SetFilterFunc(self, $filterFunc fn(FlowBoxChild) bool) void
```

###### `SetHadjustment`

```foundation
fn SetHadjustment(self, adjustment Adjustment) void
```

###### `SetHomogeneous`

```foundation
fn SetHomogeneous(self, homogeneous bool) void
```

###### `SetMaxChildrenPerLine`

```foundation
fn SetMaxChildrenPerLine(self, count u32) void
```

###### `SetMinChildrenPerLine`

```foundation
fn SetMinChildrenPerLine(self, count u32) void
```

###### `SetOrientation`

/ GtkOrientable:orientation.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

###### `SetRowSpacing`

```foundation
fn SetRowSpacing(self, spacing u32) void
```

###### `SetSelectionMode`

/ gtk_flow_box_set_selection_mode.

```foundation
fn SetSelectionMode(self, mode SelectionMode) void
```

###### `SetSortFunc`

/ gtk_flow_box_set_sort_func.

```foundation
fn SetSortFunc(self, $sortFunc fn(FlowBoxChild, FlowBoxChild) i32) void
```

###### `SetVadjustment`

```foundation
fn SetVadjustment(self, adjustment Adjustment) void
```

###### `UnbindModel`

/ gtk_flow_box_bind_model with no model.

```foundation
fn UnbindModel(self) void
```

###### `UnselectAll`

/ gtk_flow_box_unselect_all: browse mode keeps its child.

```foundation
fn UnselectAll(self) void
```

###### `UnselectChild`

```foundation
fn UnselectChild(self, child FlowBoxChild) void
```

#### `FlowBoxChild`

/ GtkFlowBoxChild: one child of a flow box.

```foundation
struct FlowBoxChild
```

Implements: `Widget`.

##### Methods

###### `Changed`

/ gtk_flow_box_child_changed.

```foundation
fn Changed(self) void
```

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetIndex`

/ gtk_flow_box_child_get_index.

```foundation
fn GetIndex(self) i32
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `IsSelected`

```foundation
fn IsSelected(self) bool
```

###### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `SetChild`

/ gtk_flow_box_child_set_child.

```foundation
fn SetChild(self, child Widget) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

#### `FontAxisInfo`

/ hb_ot_var_axis_info_t.

```foundation
struct FontAxisInfo
```

Fields:

- `Position u32`
- `Tag u32`
- `Name u32`
- `Flags u32`
- `Least f32`
- `Usual f32`
- `Most f32`
- `Reserved u32`

#### `FontDescription`

/ PangoFontDescription: family list, weight, style, stretch and size in points or, when absolute, in device units,
/ both times PANGO_SCALE.

```foundation
struct FontDescription
```

##### Methods

###### `Copy`

```foundation
fn Copy(self) FontDescription
```

###### `GetFamily`

```foundation
fn GetFamily(self) String
```

###### `GetSize`

```foundation
fn GetSize(self) i32
```

###### `GetSizeIsAbsolute`

```foundation
fn GetSizeIsAbsolute(self) bool
```

###### `GetStyle`

```foundation
fn GetStyle(self) FontStyle
```

###### `GetWeight`

/ The weight as a number from 100 to 1000.

```foundation
fn GetWeight(self) u32
```

###### `SetAbsoluteSize`

/ pango_font_description_set_absolute_size: device units times PANGO_SCALE.

```foundation
fn SetAbsoluteSize(&self, size f64) void
```

###### `SetFamily`

```foundation
fn SetFamily(&self, family String) void
```

###### `SetSize`

/ pango_font_description_set_size: points times PANGO_SCALE.

```foundation
fn SetSize(&self, size i32) void
```

###### `SetSmallCaps`

/ pango_font_description_set_variant with PANGO_VARIANT_SMALL_CAPS or PANGO_VARIANT_NORMAL.

```foundation
fn SetSmallCaps(&self, smallCaps bool) void
```

###### `SetStyle`

```foundation
fn SetStyle(&self, style FontStyle) void
```

###### `SetVariations`

/ pango_font_description_set_variations: axes such as "wght=200,wdth=5".

```foundation
fn SetVariations(&self, variations String) void
```

###### `SetWeight`

```foundation
fn SetWeight(&self, weight FontWeight) void
```

###### `ToString`

/ pango_font_description_to_string.

```foundation
fn ToString(self) String
```

#### `FontDialog`

/ GtkFontDialog: asks for a font in a window of its own.

```foundation
struct FontDialog
```

##### Methods

###### `Choose`

/ gtk_font_dialog_choose_family, choose_face and choose_font: the font is given with the detail of level.

```foundation
fn Choose(self, parent Option<Window>, level FontLevel, initial Option<FontDescription>, $ready fn(Result<FontDescription, DialogError>) void) void
```

###### `GetModal`

/ gtk_font_dialog_get_modal.

```foundation
fn GetModal(self) bool
```

###### `GetTitle`

/ gtk_font_dialog_get_title.

```foundation
fn GetTitle(self) String
```

###### `SetModal`

/ gtk_font_dialog_set_modal.

```foundation
fn SetModal(self, modal bool) void
```

###### `SetTitle`

/ gtk_font_dialog_set_title.

```foundation
fn SetTitle(self, title String) void
```

#### `FontDialogButton`

/ GtkFontDialogButton: a button showing the chosen font that opens a FontDialog.

```foundation
struct FontDialogButton
```

Implements: `Widget`.

##### Methods

###### `GetFontDesc`

/ gtk_font_dialog_button_get_font_desc.

```foundation
fn GetFontDesc(self) Option<FontDescription>
```

###### `GetLevel`

/ gtk_font_dialog_button_get_level.

```foundation
fn GetLevel(self) FontLevel
```

###### `GetUseFont`

/ gtk_font_dialog_button_get_use_font.

```foundation
fn GetUseFont(self) bool
```

###### `GetUseSize`

/ gtk_font_dialog_button_get_use_size.

```foundation
fn GetUseSize(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ The activate signal.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `SetDialog`

/ gtk_font_dialog_button_set_dialog.

```foundation
fn SetDialog(self, dialog FontDialog) void
```

###### `SetFontDesc`

/ gtk_font_dialog_button_set_font_desc.

```foundation
fn SetFontDesc(self, font FontDescription) void
```

###### `SetLevel`

/ gtk_font_dialog_button_set_level: only stored and notified, the labels follow the next font change.

```foundation
fn SetLevel(self, level FontLevel) void
```

###### `SetUseFont`

/ gtk_font_dialog_button_set_use_font: whether the label is written in the chosen font.

```foundation
fn SetUseFont(self, useFont bool) void
```

###### `SetUseSize`

/ gtk_font_dialog_button_set_use_size: whether the label is written in the chosen size.

```foundation
fn SetUseSize(self, useSize bool) void
```

#### `FontFace`

/ One face of a font family, as PangoFontFace describes it.

```foundation
struct FontFace
```

Fields:

- `Family String`
- `Name String`
- `Description FontDescription`

  / The pango_font_face_describe description, without a size.
- `Monospace bool`

  / Whether the family has one width for every character.

#### `FontFile`

/ A local font and the description of its first face.

```foundation
struct FontFile
```

Fields:

- `Face FontDescription`

#### `FontSetHead`

/ The head of an FcFontSet.

```foundation
struct FontSetHead
```

Fields:

- `Count i32`
- `Room i32`
- `Fonts **void`

#### `Frame`

/ GtkFrame.

```foundation
struct Frame
```

Implements: `Widget`.

##### Methods

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetLabel`

/ gtk_frame_get_label: empty when the label widget is not a GtkLabel.

```foundation
fn GetLabel(self) String
```

###### `GetLabelAlign`

```foundation
fn GetLabelAlign(self) f32
```

###### `GetLabelWidget`

```foundation
fn GetLabelWidget(self) Option<WidgetRef>
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `SetLabel`

```foundation
fn SetLabel(self, label String) void
```

###### `SetLabelAlign`

/ gtk_frame_set_label_align.

```foundation
fn SetLabelAlign(self, xalign f32) void
```

###### `SetLabelWidget`

```foundation
fn SetLabelWidget(self, labelWidget Widget) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

###### `UnsetLabelWidget`

```foundation
fn UnsetLabelWidget(self) void
```

#### `FrameClock`

/ GdkFrameClock of a window, reached through any widget the window holds.

```foundation
struct FrameClock
```

##### Methods

###### `BeginUpdating`

/ gdk_frame_clock_begin_updating: keeps the clock running until EndUpdating.

```foundation
fn BeginUpdating(self) void
```

###### `EndUpdating`

/ gdk_frame_clock_end_updating: releases one BeginUpdating hold.

```foundation
fn EndUpdating(self) void
```

###### `GetFps`

/ gdk_frame_clock_get_fps: compare the first and last complete frame timings.

```foundation
fn GetFps(self) f64
```

###### `GetFrameCounter`

/ gdk_frame_clock_get_frame_counter: frames drawn so far by the window.

```foundation
fn GetFrameCounter(self) i64
```

###### `GetFrameTime`

/ gdk_frame_clock_get_frame_time: microseconds of the frame being drawn, or now between frames.

```foundation
fn GetFrameTime(self) i64
```

###### `OnAfterPaint`

/ The end of each frame, once the window was handed to its render thread.

```foundation
fn OnAfterPaint(self, $handler fn() void) Subscription
```

###### `OnLayout`

/ The layout phase of each frame, once the window is laid out and before it is drawn.

```foundation
fn OnLayout(self, $handler fn() void) Subscription
```

###### `OnPaint`

/ The paint phase of each frame: the window is drawn and laid out for good, and what a handler sets on its
/ surface goes out together with that drawing.

```foundation
fn OnPaint(self, $handler fn() void) Subscription
```

#### `FrameStats`

/ Frame timings gathered on the render thread and printed every 300 frames.

```foundation
struct FrameStats
```

#### `FreeTypeBitmap`

```foundation
struct FreeTypeBitmap
```

Fields:

- `Rows u32`
- `Width u32`
- `Pitch i32`
- `Buffer *u8`
- `NumGrays u16`
- `PixelMode u8`
- `PaletteMode u8`
- `Palette *void`

#### `FreeTypeBox`

```foundation
struct FreeTypeBox
```

Fields:

- `MinX i64`
- `MinY i64`
- `MaxX i64`
- `MaxY i64`

#### `FreeTypeFace`

```foundation
struct FreeTypeFace
```

Fields:

- `NumFaces i64`
- `FaceIndex i64`
- `FaceFlags i64`
- `StyleFlags i64`
- `NumGlyphs i64`
- `FamilyName *u8`
- `StyleName *u8`
- `NumFixedSizes i32`
- `AvailableSizes *void`
- `NumCharmaps i32`
- `Charmaps *void`
- `Generic FreeTypeGeneric`
- `Bbox FreeTypeBox`
- `UnitsPerEm u16`
- `Ascender i16`
- `Descender i16`
- `Height i16`
- `MaxAdvanceWidth i16`
- `MaxAdvanceHeight i16`
- `UnderlinePosition i16`
- `UnderlineThickness i16`
- `Glyph *FreeTypeGlyphSlot`

#### `FreeTypeGeneric`

```foundation
struct FreeTypeGeneric
```

Fields:

- `Data *void`
- `Finalizer *void`

#### `FreeTypeGlyphSlot`

```foundation
struct FreeTypeGlyphSlot
```

Fields:

- `Library *void`
- `Face *void`
- `Next *void`
- `GlyphIndex u32`
- `Generic FreeTypeGeneric`
- `Metrics FreeTypeMetrics`
- `LinearHoriAdvance i64`
- `LinearVertAdvance i64`
- `Advance FreeTypeVector`
- `Format u32`
- `Bitmap FreeTypeBitmap`
- `BitmapLeft i32`
- `BitmapTop i32`
- `Outline FreeTypeOutline`

#### `FreeTypeMatrix`

```foundation
struct FreeTypeMatrix
```

Fields:

- `Xx i64`
- `Xy i64`
- `Yx i64`
- `Yy i64`

#### `FreeTypeMetrics`

```foundation
struct FreeTypeMetrics
```

Fields:

- `Width i64`
- `Height i64`
- `HoriBearingX i64`
- `HoriBearingY i64`
- `HoriAdvance i64`
- `VertBearingX i64`
- `VertBearingY i64`
- `VertAdvance i64`

#### `FreeTypeOutline`

```foundation
struct FreeTypeOutline
```

Fields:

- `Contours u16`
- `Points u16`
- `PointArray *FreeTypeVector`
- `Tags *u8`
- `ContourEnds *u16`
- `Flags i32`

#### `FreeTypeStrike`

```foundation
struct FreeTypeStrike
```

Fields:

- `Height i16`
- `Width i16`
- `Size i64`
- `XPpem i64`
- `YPpem i64`

#### `FreeTypeVector`

```foundation
struct FreeTypeVector
```

Fields:

- `X i64`
- `Y i64`

#### `GestureClick`

/ GtkGestureClick.

```foundation
struct GestureClick
```

Implements: `EventController`, `Gesture`, `GestureSingle`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `OnPressed`

```foundation
fn OnPressed(self, $handler fn(i32, f64, f64) void) SignalHandler
```

###### `OnReleased`

```foundation
fn OnReleased(self, $handler fn(i32, f64, f64) void) SignalHandler
```

###### `OnStopped`

```foundation
fn OnStopped(self, $handler fn() void) SignalHandler
```

###### `OnUnpairedRelease`

```foundation
fn OnUnpairedRelease(self, $handler fn(f64, f64, u32, EventSequence) void) SignalHandler
```

#### `GestureDrag`

/ GtkGestureDrag.

```foundation
struct GestureDrag
```

Implements: `EventController`, `Gesture`, `GestureSingle`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetOffset`

```foundation
fn GetOffset(self) Option<[2]f64>
```

###### `GetStartPoint`

```foundation
fn GetStartPoint(self) Option<[2]f64>
```

###### `OnDragBegin`

```foundation
fn OnDragBegin(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnDragEnd`

```foundation
fn OnDragEnd(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnDragUpdate`

```foundation
fn OnDragUpdate(self, $handler fn(f64, f64) void) SignalHandler
```

#### `GestureLongPress`

/ GtkGestureLongPress.

```foundation
struct GestureLongPress
```

Implements: `EventController`, `Gesture`, `GestureSingle`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetDelayFactor`

```foundation
fn GetDelayFactor(self) f64
```

###### `OnCancelled`

```foundation
fn OnCancelled(self, $handler fn() void) SignalHandler
```

###### `OnPressed`

```foundation
fn OnPressed(self, $handler fn(f64, f64) void) SignalHandler
```

###### `SetDelayFactor`

```foundation
fn SetDelayFactor(self, factor f64) void
```

#### `GesturePan`

/ GtkGesturePan.

```foundation
struct GesturePan
```

Implements: `EventController`, `Gesture`, `GestureSingle`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetOrientation`

```foundation
fn GetOrientation(self) Orientation
```

###### `OnDragBegin`

```foundation
fn OnDragBegin(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnDragEnd`

```foundation
fn OnDragEnd(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnDragUpdate`

```foundation
fn OnDragUpdate(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnPan`

```foundation
fn OnPan(self, $handler fn(PanDirection, f64) void) SignalHandler
```

###### `SetOrientation`

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `GestureRotate`

/ GtkGestureRotate: two touch points or a two-finger touchpad pinch that turn.

```foundation
struct GestureRotate
```

Implements: `EventController`, `Gesture`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetAngleDelta`

/ gtk_gesture_rotate_get_angle_delta.

```foundation
fn GetAngleDelta(self) f64
```

###### `OnAngleChanged`

/ GtkGestureRotate::angle-changed: the angle of the points and the turn since begin, in radians.

```foundation
fn OnAngleChanged(self, $handler fn(f64, f64) void) SignalHandler
```

#### `GestureStylus`

/ GtkGestureStylus.

```foundation
struct GestureStylus
```

Implements: `EventController`, `Gesture`, `GestureSingle`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetAxes`

```foundation
fn GetAxes(self, axes [AxisUse]) Option<own arena<f64>>
```

###### `GetAxis`

```foundation
fn GetAxis(self, axis AxisUse) Option<f64>
```

###### `GetDeviceTool`

```foundation
fn GetDeviceTool(self) Option<DeviceTool>
```

###### `GetStylusOnly`

```foundation
fn GetStylusOnly(self) bool
```

###### `OnDown`

```foundation
fn OnDown(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnMotion`

```foundation
fn OnMotion(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnProximity`

```foundation
fn OnProximity(self, $handler fn(f64, f64) void) SignalHandler
```

###### `OnStylusOnlyChanged`

```foundation
fn OnStylusOnlyChanged(self, $handler fn() void) SignalHandler
```

###### `OnUp`

```foundation
fn OnUp(self, $handler fn(f64, f64) void) SignalHandler
```

###### `SetStylusOnly`

```foundation
fn SetStylusOnly(self, only bool) void
```

#### `GestureSwipe`

```foundation
struct GestureSwipe
```

Implements: `EventController`, `Gesture`, `GestureSingle`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetVelocity`

```foundation
fn GetVelocity(self) Option<[2]f64>
```

###### `OnSwipe`

```foundation
fn OnSwipe(self, $handler fn(f64, f64) void) SignalHandler
```

#### `GestureZoom`

/ GtkGestureSwipe.
/ GtkGestureZoom: two touch points or a two-finger touchpad pinch.

```foundation
struct GestureZoom
```

Implements: `EventController`, `Gesture`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

###### `GetScaleDelta`

/ gtk_gesture_zoom_get_scale_delta.

```foundation
fn GetScaleDelta(self) f64
```

###### `OnScaleChanged`

/ GtkGestureZoom::scale-changed: the distance between the points over the distance at begin.

```foundation
fn OnScaleChanged(self, $handler fn(f64) void) SignalHandler
```

#### `Glass`

/ SitGlass: the parameters of native glass.

```foundation
struct Glass
```

Fields:

- `Blur f32`
- `Refraction f32`
- `Bezel f32`
- `Zoom f32`
- `Saturation f32`
- `Opacity f32`

#### `GlyphAtlas`

/ Glyph coverage cache for one window, packed into RGBA shelves the renderer samples.

```foundation
struct GlyphAtlas
```

##### Methods

###### `Cached`

/ The slot already holding the image stored under key, if any.

```foundation
fn Cached(&self, key u64) Option<GlyphSlot>
```

###### `Filling`

/ Tells one filling of the atlas from the next: a slot is good as long as this stays the same.

```foundation
fn Filling(self) u32
```

###### `Glyph`

/ Returns the slot for glyph of face at the quarter-pixel phase, rasterizing it on first use.

```foundation
fn Glyph(&self, &face textFace, faceId u32, glyph u32, phaseX u32, phaseY u32) Option<GlyphSlot>
```

###### `Overflowed`

/ Tells whether a store failed for lack of room since the last reset.

```foundation
fn Overflowed(self) bool
```

###### `Reset`

/ Drops every cached image and clears the pixels, as GskGpuCache drops a full atlas; callers
/ rebuild the frame that overflowed so no node keeps a stale slot.

```foundation
fn Reset(&self) void
```

###### `RowSince`

/ The first row that changed after version.

```foundation
fn RowSince(&self, version u32) i32
```

###### `Size`

```foundation
fn Size(self) i32
```

###### `Snapshot`

/ Copies the rows in use from first on for the render thread.

```foundation
fn Snapshot(self, first i32) own Bytes
```

###### `StoreImage`

/ Stores a premultiplied RGBA image under key and returns its slot.

```foundation
fn StoreImage(&self, key u64, &layer rgbaLayer) Option<GlyphSlot>
```

###### `StoreMask`

/ Stores width * height coverage cells of mask, whose rows are mask.width cells apart, under key.

```foundation
fn StoreMask(&self, key u64, &mask nativeGrid, width i32, height i32) Option<GlyphSlot>
```

###### `Version`

```foundation
fn Version(self) u32
```

#### `GlyphSlot`

/ Where one rasterized glyph sits in the atlas, with its bearing from the pen position.

```foundation
struct GlyphSlot
```

Fields:

- `Color bool`
- `X i32`
- `Y i32`
- `Width i32`
- `Height i32`
- `Left i32`
- `Top i32`

#### `GpuDraw`

/ A run of instances drawn into Pass (a group index, or -1 for the window) sampling Group (-1 for none).

```foundation
struct GpuDraw
```

Fields:

- `First u32`
- `Count u32`
- `Group i32`
- `Pass i32`
- `Blend i32`

#### `GpuGroup`

/ An offscreen the frame renders before the window, in device pixels of the window.

```foundation
struct GpuGroup
```

Fields:

- `X f32`
- `Y f32`
- `Width i32`
- `Height i32`
- `Effect i32`
- `Size i32`
- `Alpha i32`
- `Spare i32`
- `Source i32`
- `Aux i32`
- `Late i32`
- `Params [12]f32`

#### `GpuNode`

/ One instance of the node shader, laid out as the vertex input of the pipeline.

```foundation
struct GpuNode
```

Fields:

- `Bounds [4]f32`
- `Outline [4]f32`
- `CornerWidths [4]f32`
- `CornerHeights [4]f32`
- `Edge [4]f32`
- `Color [4]f32`
- `Uv [4]f32`
- `Params [4]f32`
- `ClipRect [4]f32`
- `ClipWidths [4]f32`
- `ClipHeights [4]f32`
- `Masks [4]f32`
- `ClipCut [4]f32`

#### `GpuStop`

/ One gradient stop as the fragment shader reads it: the unpremultiplied color, then the offset.

```foundation
struct GpuStop
```

Fields:

- `Color [4]f32`
- `Data [4]f32`

#### `GpuTexture`

/ One entry of a frame's texture table: the canvas, its size, and where its pixels start in
/ the frame's pixel run, with a zero length when the render thread already has them.

```foundation
struct GpuTexture
```

Fields:

- `Key u64`
- `Width i32`
- `Height i32`
- `Offset u64`
- `Length u64`
- `Format i32`

#### `GradientPlacement`

/ Where a gradient image sits: its origin, size and, per axis, the tile period (0 for one copy).

```foundation
struct GradientPlacement
```

Fields:

- `X f32`
- `Y f32`
- `Width f32`
- `Height f32`
- `PeriodX f32`
- `PeriodY f32`

#### `GradientStop`

/ A colour stop of a snapshot gradient.

```foundation
struct GradientStop
```

Fields:

- `Offset f64`
- `Color Rgba`

#### `GraphicsOffload`

/ GtkGraphicsOffload.

```foundation
struct GraphicsOffload
```

Implements: `Widget`, `IsGraphicsOffload`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `Grid`

/ SitGrid: children placed in cells of rows and columns, spanning any number of them.

```foundation
struct Grid
```

Implements: `Widget`, `Orientable`.

##### Methods

###### `Attach`

```foundation
fn Attach(self, child Widget, column i32, row i32, width i32, height i32) void
```

###### `AttachNextTo`

```foundation
fn AttachNextTo(self, child Widget, sibling Widget, side PositionType, width i32, height i32) void
```

###### `GetBaselineRow`

```foundation
fn GetBaselineRow(self) i32
```

###### `GetChildAt`

```foundation
fn GetChildAt(self, column i32, row i32) Option<WidgetRef>
```

###### `GetColumnHomogeneous`

```foundation
fn GetColumnHomogeneous(self) bool
```

###### `GetColumnSpacing`

```foundation
fn GetColumnSpacing(self) u32
```

###### `GetRowBaselinePosition`

```foundation
fn GetRowBaselinePosition(self, row i32) BaselinePosition
```

###### `GetRowHomogeneous`

```foundation
fn GetRowHomogeneous(self) bool
```

###### `GetRowSpacing`

```foundation
fn GetRowSpacing(self) u32
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `InsertColumn`

```foundation
fn InsertColumn(self, position i32) void
```

###### `InsertNextTo`

```foundation
fn InsertNextTo(self, sibling Widget, side PositionType) void
```

###### `InsertRow`

```foundation
fn InsertRow(self, position i32) void
```

###### `QueryChild`

```foundation
fn QueryChild(self, child Widget) GridQueryChildResult
```

###### `Remove`

```foundation
fn Remove(self, child Widget) void
```

###### `RemoveColumn`

```foundation
fn RemoveColumn(self, position i32) void
```

###### `RemoveRow`

```foundation
fn RemoveRow(self, position i32) void
```

###### `SetBaselineRow`

```foundation
fn SetBaselineRow(self, row i32) void
```

###### `SetColumnHomogeneous`

```foundation
fn SetColumnHomogeneous(self, homogeneous bool) void
```

###### `SetColumnSpacing`

```foundation
fn SetColumnSpacing(self, spacing u32) void
```

###### `SetRowBaselinePosition`

```foundation
fn SetRowBaselinePosition(self, row i32, position BaselinePosition) void
```

###### `SetRowHomogeneous`

```foundation
fn SetRowHomogeneous(self, homogeneous bool) void
```

###### `SetRowSpacing`

```foundation
fn SetRowSpacing(self, spacing u32) void
```

#### `GridQueryChildResult`

/ The cell, size and span of a grid child, as sit_grid_query_child reports them.

```foundation
struct GridQueryChildResult
```

Fields:

- `Column i32`
- `Row i32`
- `Width i32`
- `Height i32`

#### `GridView`

/ GtkGridView: the items of a selection model in a grid of widgets made by a factory.

```foundation
struct GridView
```

Implements: `Widget`, `IsScrollable`.

##### Methods

###### `GetEnableRubberband`

```foundation
fn GetEnableRubberband(self) bool
```

###### `GetFactory`

```foundation
fn GetFactory(self) Option<ListItemFactory>
```

###### `GetHadjustment`

```foundation
fn GetHadjustment(self) Option<Adjustment>
```

###### `GetHscrollPolicy`

```foundation
fn GetHscrollPolicy(self) ScrollablePolicy
```

###### `GetMaxColumns`

```foundation
fn GetMaxColumns(self) u32
```

###### `GetMinColumns`

```foundation
fn GetMinColumns(self) u32
```

###### `GetModel`

```foundation
fn GetModel(self) Option<SelectionModel>
```

###### `GetSingleClickActivate`

```foundation
fn GetSingleClickActivate(self) bool
```

###### `GetTabBehavior`

```foundation
fn GetTabBehavior(self) ListTabBehavior
```

###### `GetVadjustment`

```foundation
fn GetVadjustment(self) Option<Adjustment>
```

###### `GetVscrollPolicy`

```foundation
fn GetVscrollPolicy(self) ScrollablePolicy
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ GtkGridView::activate.

```foundation
fn OnActivate(self, $handler fn(u32) void) Subscription
```

###### `ScrollTo`

/ gtk_grid_view_scroll_to.

```foundation
fn ScrollTo(self, pos u32, flags u32, scroll IsScrollInfo) void
```

###### `SetEnableRubberband`

```foundation
fn SetEnableRubberband(self, enableRubberband bool) void
```

###### `SetFactory`

```foundation
fn SetFactory(self, factory IsListItemFactory) void
```

###### `SetHadjustment`

```foundation
fn SetHadjustment(self, adjustment Adjustment) void
```

###### `SetHscrollPolicy`

```foundation
fn SetHscrollPolicy(self, policy ScrollablePolicy) void
```

###### `SetMaxColumns`

```foundation
fn SetMaxColumns(self, maxColumns u32) void
```

###### `SetMinColumns`

```foundation
fn SetMinColumns(self, minColumns u32) void
```

###### `SetModel`

```foundation
fn SetModel(self, model IsSelectionModel) void
```

###### `SetSingleClickActivate`

```foundation
fn SetSingleClickActivate(self, singleClickActivate bool) void
```

###### `SetTabBehavior`

```foundation
fn SetTabBehavior(self, tabBehavior ListTabBehavior) void
```

###### `SetVadjustment`

```foundation
fn SetVadjustment(self, adjustment Adjustment) void
```

###### `SetVscrollPolicy`

```foundation
fn SetVscrollPolicy(self, policy ScrollablePolicy) void
```

###### `UnsetFactory`

```foundation
fn UnsetFactory(self) void
```

###### `UnsetHadjustment`

```foundation
fn UnsetHadjustment(self) void
```

###### `UnsetModel`

```foundation
fn UnsetModel(self) void
```

###### `UnsetVadjustment`

```foundation
fn UnsetVadjustment(self) void
```

#### `HarfBuzzFeature`

```foundation
struct HarfBuzzFeature
```

Fields:

- `Tag u32`
- `Value u32`
- `Start u32`
- `End u32`

#### `HarfBuzzFontExtents`

```foundation
struct HarfBuzzFontExtents
```

Fields:

- `Ascender i32`
- `Descender i32`
- `LineGap i32`
- `Reserved9 i32`
- `Reserved8 i32`
- `Reserved7 i32`
- `Reserved6 i32`
- `Reserved5 i32`
- `Reserved4 i32`
- `Reserved3 i32`
- `Reserved2 i32`
- `Reserved1 i32`

#### `HarfBuzzGlyphInfo`

```foundation
struct HarfBuzzGlyphInfo
```

Fields:

- `Codepoint u32`
- `Mask u32`
- `Cluster u32`
- `Var1 u32`
- `Var2 u32`

#### `HarfBuzzGlyphPosition`

```foundation
struct HarfBuzzGlyphPosition
```

Fields:

- `XAdvance i32`
- `YAdvance i32`
- `XOffset i32`
- `YOffset i32`
- `Var u32`

#### `HeaderBar`

/ GtkHeaderBar: a titlebar with the window title, packed children at both ends and the window
/ controls.

```foundation
struct HeaderBar
```

Implements: `Widget`, `IsHeaderBar`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `IconPaintable`

/ GtkIconPaintable.

```foundation
struct IconPaintable
```

Implements: `IsPaintable`, `IsIconPaintable`.

##### Methods

###### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

###### `RenderTexture`

/ The icon drawn on its own at side by side pixels, as gsk_cairo_renderer_render_texture draws its node; it
/ needs no window.

```foundation
fn RenderTexture(self, side i32) Option<Texture>
```

#### `IconTheme`

/ GtkIconTheme.

```foundation
struct IconTheme
```

Implements: `IsIconTheme`.

##### Methods

###### `IconThemeIndex`

```foundation
fn IconThemeIndex(self) u32
```

#### `Image`

```foundation
struct Image
```

Implements: `Widget`, `IsImage`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `ImageAnimation`

/ GdkPixbufAnimation and its iterator: an animated GIF or WebP file played frame by frame.

```foundation
struct ImageAnimation
```

Fields:

- `Width i32`
- `Height i32`

##### Methods

###### `Advance`

/ gdk_pixbuf_animation_iter_advance: moves to the next frame and starts over at the end.

```foundation
fn Advance(&self) void
```

###### `Delay`

/ gdk_pixbuf_animation_iter_get_delay_time: how long the current frame shows, in
/ milliseconds; -1 when it stays.

```foundation
fn Delay(self) i32
```

###### `Frame`

/ gdk_pixbuf_animation_iter_get_pixbuf: the current frame.

```foundation
fn Frame(&self) Texture
```

#### `ImageSize`

/ Dimensions reported by an image header.

```foundation
struct ImageSize
```

Fields:

- `Width i32`
- `Height i32`

#### `ImageSurface`

/ cairo_image_surface_t in CAIRO_FORMAT_ARGB32: premultiplied pixels, blue first in memory.

```foundation
struct ImageSurface
```

##### Methods

###### `AddOutline`

/ cairo_pdf_surface_add_outline: parent zero is the root; answers the number of the new entry. link holds
/ dest='name', page=N or uri='address'; flags are 1 open, 2 bold, 4 italic.

```foundation
fn AddOutline(self, parent i32, title String, link String, flags i32) i32
```

###### `Clone`

/ Another owner of the same surface.

```foundation
fn Clone(self) own ImageSurface
```

###### `EditMemory`

/ Hands the premultiplied BGRA pixels to a function that works on them in place: four bytes a pixel in
/ every format, rows without padding. The function must not reach a canvas or a surface.

```foundation
fn EditMemory(self, change fn(*u8, i32, i32) void) void
```

###### `Finish`

/ cairo_surface_finish: writes the document of a PDF or SVG surface.

```foundation
fn Finish(self) void
```

###### `Flush`

```foundation
fn Flush(self) void
```

###### `Format`

```foundation
fn Format(self) SurfaceFormat
```

###### `Height`

```foundation
fn Height(self) i32
```

###### `Identity`

/ A number that names the surface among those alive.

```foundation
fn Identity(self) u64
```

###### `InkExtents`

/ cairo_recording_surface_ink_extents: left, top, right and bottom of what the recording draws.

```foundation
fn InkExtents(self) [4]f64
```

###### `IsVector`

/ Reports whether drawing is kept as shapes, as in PDF, SVG and recording surfaces, and not as pixels.

```foundation
fn IsVector(self) bool
```

###### `MarkDirty`

```foundation
fn MarkDirty(self) void
```

###### `PixelAt`

/ The premultiplied pixel at x, y as 0xAARRGGBB, 0 outside the surface.

```foundation
fn PixelAt(self, x i32, y i32) u32
```

###### `Pixels`

/ The rows of the surface: BGRA premultiplied, Stride bytes each.

```foundation
fn Pixels(self) own Bytes
```

###### `RestrictToVersion`

```foundation
fn RestrictToVersion(self, version PdfVersion) void
```

###### `Same`

/ Whether both handles name the same surface.

```foundation
fn Same(self, other ImageSurface) bool
```

###### `SetCustomMetadata`

/ cairo_pdf_surface_set_custom_metadata: a name of its own in the document information.

```foundation
fn SetCustomMetadata(self, name String, value String) void
```

###### `SetFallbackResolution`

/ cairo_surface_set_fallback_resolution: dots per inch of what a page can only hold as pixels.

```foundation
fn SetFallbackResolution(self, dpi f64) void
```

###### `SetMetadata`

/ cairo_pdf_surface_set_metadata.

```foundation
fn SetMetadata(self, key PdfMetadata, value String) void
```

###### `SetPageLabel`

/ cairo_pdf_surface_set_page_label: the label of the current page.

```foundation
fn SetPageLabel(self, label String) void
```

###### `SetPixelAt`

/ Replaces the premultiplied pixel at x, y with 0xAARRGGBB; nothing happens outside the surface.

```foundation
fn SetPixelAt(self, x i32, y i32, value u32) void
```

###### `SetPixels`

/ Replaces the pixels with data: BGRA premultiplied rows of stride bytes.

```foundation
fn SetPixels(self, data Bytes, stride u64) void
```

###### `SetSize`

/ cairo_pdf_surface_set_size: the size of the current page and those after it, in points.

```foundation
fn SetSize(self, width f64, height f64) void
```

###### `ShowPage`

```foundation
fn ShowPage(self) void
```

###### `Status`

/ cairo_surface_status: zero for every surface that was created and finished cleanly.

```foundation
fn Status(self) i32
```

###### `Stride`

/ cairo_format_stride_for_width of ARGB32.

```foundation
fn Stride(self) i32
```

###### `SvgText`

/ The SVG document of a finished SVG surface made without a file.

```foundation
fn SvgText(self) String
```

###### `Texture`

/ The surface as an immutable texture.

```foundation
fn Texture(self) Texture
```

###### `Width`

```foundation
fn Width(self) i32
```

###### `WriteEps`

/ Writes what a recording surface holds as an Encapsulated PostScript page of width by height points, like a cairo
/ PostScript surface with cairo_ps_surface_set_eps. Parts PostScript cannot blend become pictures.

```foundation
fn WriteEps(self, path String, width f64, height f64) bool
```

###### `WritePng`

/ cairo_surface_write_to_png.

```foundation
fn WritePng(self, path String) bool
```

#### `InputEvent`

/ GdkEvent: one input event of a surface, positions in surface coordinates.

```foundation
struct InputEvent
```

##### Methods

###### `GetAxis`

/ gdk_event_get_axis.

```foundation
fn GetAxis(self, axis AxisUse) Option<f64>
```

###### `GetButton`

/ gdk_button_event_get_button.

```foundation
fn GetButton(self) u32
```

###### `GetDeltas`

/ gdk_scroll_event_get_deltas and gdk_touchpad_event_get_deltas.

```foundation
fn GetDeltas(self) [2]f64
```

###### `GetDevice`

/ gdk_event_get_device.

```foundation
fn GetDevice(self) Option<Device>
```

###### `GetDeviceTool`

/ gdk_event_get_device_tool.

```foundation
fn GetDeviceTool(self) Option<DeviceTool>
```

###### `GetEventType`

/ gdk_event_get_event_type.

```foundation
fn GetEventType(self) EventType
```

###### `GetFingers`

/ gdk_touchpad_event_get_n_fingers.

```foundation
fn GetFingers(self) u32
```

###### `GetGesturePhase`

/ gdk_touchpad_event_get_gesture_phase.

```foundation
fn GetGesturePhase(self) TouchpadPhase
```

###### `GetKeycode`

/ gdk_key_event_get_keycode.

```foundation
fn GetKeycode(self) u32
```

###### `GetKeyval`

/ gdk_key_event_get_keyval.

```foundation
fn GetKeyval(self) u32
```

###### `GetModifierState`

/ gdk_event_get_modifier_state.

```foundation
fn GetModifierState(self) u32
```

###### `GetPinchScale`

/ gdk_touchpad_event_get_pinch_scale.

```foundation
fn GetPinchScale(self) f64
```

###### `GetPointerEmulated`

/ gdk_event_get_pointer_emulated.

```foundation
fn GetPointerEmulated(self) bool
```

###### `GetPosition`

/ gdk_event_get_position: none for an event that carries no position.

```foundation
fn GetPosition(self) Option<EventPosition>
```

###### `GetScrollDirection`

/ gdk_scroll_event_get_direction.

```foundation
fn GetScrollDirection(self) ScrollDirection
```

###### `GetScrollUnit`

/ gdk_scroll_event_get_unit.

```foundation
fn GetScrollUnit(self) ScrollUnit
```

###### `GetSeat`

/ gdk_event_get_seat.

```foundation
fn GetSeat(self) Option<Seat>
```

###### `GetSequence`

/ gdk_event_get_event_sequence, zero for the pointer.

```foundation
fn GetSequence(self) u64
```

###### `GetSource`

/ gdk_device_get_source of the device of the event.

```foundation
fn GetSource(self) InputSource
```

###### `GetSurface`

/ gdk_event_get_surface: none once the native that took the event is gone.

```foundation
fn GetSurface(self) Option<Surface>
```

###### `GetTime`

/ gdk_event_get_time.

```foundation
fn GetTime(self) u32
```

###### `IsScrollStop`

/ gdk_scroll_event_is_stop.

```foundation
fn IsScrollStop(self) bool
```

#### `InputMethodContext`

/ The input method context of a custom widget: gtk_im_multicontext_new with its client widget.

```foundation
struct InputMethodContext
```

##### Methods

###### `FilterKeypress`

/ gtk_im_context_filter_keypress.

```foundation
fn FilterKeypress(self, event InputEvent) bool
```

###### `FocusIn`

/ gtk_im_context_focus_in.

```foundation
fn FocusIn(self) void
```

###### `FocusOut`

/ gtk_im_context_focus_out.

```foundation
fn FocusOut(self) void
```

###### `GetPreedit`

/ gtk_im_context_get_preedit_string.

```foundation
fn GetPreedit(self) InputPreedit
```

###### `OnCommit`

/ ::commit.

```foundation
fn OnCommit(self, $callback fn(String) void) void
```

###### `OnDeleteSurrounding`

/ ::delete-surrounding: the offset from the cursor and the length, in characters.

```foundation
fn OnDeleteSurrounding(self, $callback fn(i32, i32) void) void
```

###### `OnPreeditChanged`

/ ::preedit-changed.

```foundation
fn OnPreeditChanged(self, $callback fn() void) void
```

###### `OnPreeditStart`

/ ::preedit-start.

```foundation
fn OnPreeditStart(self, $callback fn() void) void
```

###### `Reset`

/ gtk_im_context_reset.

```foundation
fn Reset(self) void
```

###### `SetContentType`

/ The input-purpose and input-hints properties.

```foundation
fn SetContentType(self, purpose InputPurpose, hints u32) void
```

###### `SetCursorLocation`

/ gtk_im_context_set_cursor_location, in widget coordinates.

```foundation
fn SetCursorLocation(self, x i32, y i32, width i32, height i32) void
```

###### `SetSurrounding`

/ gtk_im_context_set_surrounding_with_selection: cursor and anchor in bytes.

```foundation
fn SetSurrounding(self, value String, cursor i32, anchor i32) void
```

#### `InputPreedit`

/ The text being composed and the cursor in characters.

```foundation
struct InputPreedit
```

Fields:

- `Text String`
- `Cursor i32`

#### `KeyEvent`

/ A key press or release as sit_key_event_new builds it from the seat.

```foundation
struct KeyEvent
```

Fields:

- `Press bool`
- `Keycode u32`
- `State u32`
- `IsModifier bool`
- `Translated TranslatedKey`
- `NoLock TranslatedKey`
- `Keymap u64`

#### `KeymapKey`

/ One place a keyval sits in the keymap, as sit_keymap_get_cached_entries_for_keyval lists them.

```foundation
struct KeymapKey
```

Fields:

- `Keycode u32`
- `Group u32`
- `Level u32`

#### `Label`

```foundation
struct Label
```

Implements: `Widget`.

##### Methods

###### `GetAttributes`

```foundation
fn GetAttributes(self) AttrList
```

###### `GetCurrentUri`

/ gtk_label_get_current_uri: the link under the pointer or with the focus.

```foundation
fn GetCurrentUri(self) Option<String>
```

###### `GetEllipsize`

/ gtk_label_get_ellipsize.

```foundation
fn GetEllipsize(self) EllipsizeMode
```

###### `GetExtraMenu`

```foundation
fn GetExtraMenu(self) Option<MenuModel>
```

###### `GetJustify`

/ gtk_label_get_justify.

```foundation
fn GetJustify(self) Justification
```

###### `GetLabel`

```foundation
fn GetLabel(self) String
```

###### `GetLayoutOffsets`

/ gtk_label_get_layout_offsets.

```foundation
fn GetLayoutOffsets(self) [2]i32
```

###### `GetLines`

/ gtk_label_get_lines.

```foundation
fn GetLines(self) i32
```

###### `GetMaxWidthChars`

/ gtk_label_get_max_width_chars.

```foundation
fn GetMaxWidthChars(self) i32
```

###### `GetMnemonicKeyval`

/ gtk_label_get_mnemonic_keyval: GDK_KEY_VoidSymbol without a mnemonic.

```foundation
fn GetMnemonicKeyval(self) u32
```

###### `GetMnemonicWidget`

/ gtk_label_get_mnemonic_widget.

```foundation
fn GetMnemonicWidget(self) Option<WidgetRef>
```

###### `GetNaturalWrapMode`

/ gtk_label_get_natural_wrap_mode.

```foundation
fn GetNaturalWrapMode(self) NaturalWrapMode
```

###### `GetSelectable`

```foundation
fn GetSelectable(self) bool
```

###### `GetSelectionBounds`

```foundation
fn GetSelectionBounds(self) Option<LabelGetSelectionBoundsResult>
```

###### `GetSingleLineMode`

/ gtk_label_get_single_line_mode.

```foundation
fn GetSingleLineMode(self) bool
```

###### `GetText`

```foundation
fn GetText(self) String
```

###### `GetUseMarkup`

```foundation
fn GetUseMarkup(self) bool
```

###### `GetUseUnderline`

/ gtk_label_get_use_underline.

```foundation
fn GetUseUnderline(self) bool
```

###### `GetWidthChars`

/ gtk_label_get_width_chars.

```foundation
fn GetWidthChars(self) i32
```

###### `GetWrap`

```foundation
fn GetWrap(self) bool
```

###### `GetWrapMode`

/ gtk_label_get_wrap_mode.

```foundation
fn GetWrapMode(self) WrapMode
```

###### `GetXalign`

```foundation
fn GetXalign(self) f32
```

###### `GetYalign`

```foundation
fn GetYalign(self) f32
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivateLink`

/ GtkLabel::activate-link: runs with the address of the link; true keeps it from being opened.

```foundation
fn OnActivateLink(self, $handler fn(String) bool) Subscription
```

###### `SelectRegion`

```foundation
fn SelectRegion(self, startOffset i32, endOffset i32) void
```

###### `SetAttributes`

```foundation
fn SetAttributes(self, &attributes AttrList) void
```

###### `SetEllipsize`

```foundation
fn SetEllipsize(self, mode EllipsizeMode) void
```

###### `SetExtraMenu`

```foundation
fn SetExtraMenu(self, model IsMenuModel) void
```

###### `SetJustify`

```foundation
fn SetJustify(self, justify Justification) void
```

###### `SetLabel`

```foundation
fn SetLabel(self, value String) void
```

###### `SetLines`

```foundation
fn SetLines(self, lines i32) void
```

###### `SetMarkup`

```foundation
fn SetMarkup(self, markup String) void
```

###### `SetMarkupWithMnemonic`

```foundation
fn SetMarkupWithMnemonic(self, markup String) void
```

###### `SetMaxWidthChars`

```foundation
fn SetMaxWidthChars(self, chars i32) void
```

###### `SetMnemonicWidget`

/ gtk_label_set_mnemonic_widget.

```foundation
fn SetMnemonicWidget(self, widget Widget) void
```

###### `SetNaturalWrapMode`

```foundation
fn SetNaturalWrapMode(self, mode NaturalWrapMode) void
```

###### `SetSelectable`

```foundation
fn SetSelectable(self, setting bool) void
```

###### `SetSingleLineMode`

```foundation
fn SetSingleLineMode(self, setting bool) void
```

###### `SetText`

```foundation
fn SetText(self, value String) void
```

###### `SetTextWithMnemonic`

/ gtk_label_set_text_with_mnemonic: plain text with an underscore before the mnemonic.

```foundation
fn SetTextWithMnemonic(self, value String) void
```

###### `SetUseMarkup`

```foundation
fn SetUseMarkup(self, setting bool) void
```

###### `SetUseUnderline`

```foundation
fn SetUseUnderline(self, setting bool) void
```

###### `SetWidthChars`

```foundation
fn SetWidthChars(self, chars i32) void
```

###### `SetWrap`

```foundation
fn SetWrap(self, wrap bool) void
```

###### `SetWrapMode`

```foundation
fn SetWrapMode(self, mode WrapMode) void
```

###### `SetXalign`

```foundation
fn SetXalign(self, xalign f32) void
```

###### `SetYalign`

```foundation
fn SetYalign(self, yalign f32) void
```

###### `UnsetExtraMenu`

/ gtk_label_set_extra_menu with NULL.

```foundation
fn UnsetExtraMenu(self) void
```

###### `UnsetMnemonicWidget`

/ gtk_label_set_mnemonic_widget with NULL.

```foundation
fn UnsetMnemonicWidget(self) void
```

#### `LabelGetSelectionBoundsResult`

```foundation
struct LabelGetSelectionBoundsResult
```

Fields:

- `Start i32`
- `End i32`

#### `Layout`

/ PangoLayout on a canvas: text or markup laid out with a font description, as pango_cairo_create_layout makes it.

```foundation
struct Layout
```

##### Methods

###### `Extents`

/ pango_layout_get_extents: the ink and logical rectangles in pango units.

```foundation
fn Extents(&self) LayoutExtents
```

###### `GetBaseline`

/ pango_layout_get_baseline: of the first line, in pango units.

```foundation
fn GetBaseline(&self) i32
```

###### `GetFontDescription`

```foundation
fn GetFontDescription(&self) FontDescription
```

###### `GetHeight`

```foundation
fn GetHeight(&self) i32
```

###### `GetLineCount`

```foundation
fn GetLineCount(&self) i32
```

###### `GetText`

```foundation
fn GetText(&self) String
```

###### `GetUnknownGlyphsCount`

/ pango_layout_get_unknown_glyphs_count: the characters no font can draw.

```foundation
fn GetUnknownGlyphsCount(&self) i32
```

###### `GetWidth`

```foundation
fn GetWidth(&self) i32
```

###### `IndexToPos`

/ pango_layout_index_to_pos.

```foundation
fn IndexToPos(&self, index i32) LayoutCharacterPlace
```

###### `LineCount`

```foundation
fn LineCount(&self) i32
```

###### `LinePixelExtents`

/ pango_layout_line_get_pixel_extents: logical extents relative to this line's baseline.

```foundation
fn LinePixelExtents(&self, index i32) Option<RectangleInt>
```

###### `LinePlace`

/ pango_layout_get_line with pango_layout_iter_get_line_extents: the logical place of a line.

```foundation
fn LinePlace(&self, index i32) Option<LayoutLinePlace>
```

###### `PixelExtents`

/ pango_layout_get_pixel_extents.

```foundation
fn PixelExtents(&self) LayoutExtents
```

###### `PixelSize`

/ pango_layout_get_pixel_size.

```foundation
fn PixelSize(&self) LayoutSize
```

###### `SetAlignment`

```foundation
fn SetAlignment(&self, alignment LayoutAlignment) void
```

###### `SetAttributes`

```foundation
fn SetAttributes(&self, &attributes AttrList) void
```

###### `SetEllipsize`

```foundation
fn SetEllipsize(&self, mode EllipsizeMode) void
```

###### `SetFontDescription`

```foundation
fn SetFontDescription(&self, font FontDescription) void
```

###### `SetFontFile`

/ Lays the text out with a private font file instead of the desktop fonts; the description keeps its size.

```foundation
fn SetFontFile(&self, file FontFile) void
```

###### `SetHeight`

/ pango_layout_set_height: a negative number gives the lines each paragraph may take before it is ellipsized.

```foundation
fn SetHeight(&self, height i32) void
```

###### `SetIndent`

/ pango_layout_set_indent, in pango units: of the first line of a paragraph, or of the others when negative.

```foundation
fn SetIndent(&self, indent i32) void
```

###### `SetJustify`

/ pango_layout_set_justify.

```foundation
fn SetJustify(&self, justify bool) void
```

###### `SetMarkup`

/ pango_layout_set_markup.

```foundation
fn SetMarkup(&self, markup String) void
```

###### `SetSpacing`

/ pango_layout_set_spacing: room between lines, in pango units.

```foundation
fn SetSpacing(&self, spacing i32) void
```

###### `SetText`

```foundation
fn SetText(&self, value String) void
```

###### `SetWidth`

/ pango_layout_set_width: the wrapping width in pango units, -1 for none.

```foundation
fn SetWidth(&self, width i32) void
```

###### `SetWrap`

```foundation
fn SetWrap(&self, wrap WrapMode) void
```

#### `LayoutCharacterPlace`

/ Where a character lies, in pango units; the width is negative in right to left text.

```foundation
struct LayoutCharacterPlace
```

Fields:

- `X i64`
- `Y i64`
- `Width i64`
- `Height i64`

#### `LayoutChild`

/ GtkLayoutChild, tied to the child and its layout manager.

```foundation
struct LayoutChild
```

##### Methods

###### `GetChildWidget`

```foundation
fn GetChildWidget(self) Option<WidgetRef>
```

###### `GetLayoutManager`

```foundation
fn GetLayoutManager(self) LayoutManager
```

#### `LayoutExtents`

/ The ink and logical rectangles of a layout, in pixels.

```foundation
struct LayoutExtents
```

Fields:

- `Ink RectangleInt`
- `Logical RectangleInt`

#### `LayoutLinePlace`

/ Where one line of a layout lies, in pango units from the top left of the layout.

```foundation
struct LayoutLinePlace
```

Fields:

- `Start i32`
- `Length i32`
- `X i64`
- `Y i64`
- `Width i64`
- `Height i64`
- `Baseline i64`

#### `LayoutManager`

/ A GtkLayoutManager associated with a widget.

```foundation
struct LayoutManager
```

Implements: `IsLayoutManager`.

##### Methods

###### `LayoutManagerId`

```foundation
fn LayoutManagerId(self) u64
```

#### `LayoutSize`

/ The pixel size of a layout's logical rectangle.

```foundation
struct LayoutSize
```

Fields:

- `Width i32`
- `Height i32`

#### `LevelBar`

/ GtkLevelBar.

```foundation
struct LevelBar
```

Implements: `Widget`, `Orientable`, `IsLevelBar`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetOrientation`

/ gtk_level_bar_set_orientation.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `LinkButton`

/ GtkLinkButton.

```foundation
struct LinkButton
```

Implements: `Widget`, `IsActionable`.

##### Methods

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetHasFrame`

```foundation
fn GetHasFrame(self) bool
```

###### `GetLabel`

```foundation
fn GetLabel(self) String
```

###### `GetUri`

/ gtk_link_button_get_uri.

```foundation
fn GetUri(self) String
```

###### `GetUseUnderline`

```foundation
fn GetUseUnderline(self) bool
```

###### `GetVisited`

/ gtk_link_button_get_visited.

```foundation
fn GetVisited(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ GtkButton::activate runs after the class begins the keyboard press animation.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `OnActivateLink`

/ ::activate-link: a handler that returns true stops the default launch.

```foundation
fn OnActivateLink(self, $handler fn() bool) Subscription
```

###### `OnClicked`

```foundation
fn OnClicked(self, $handler fn() void) Subscription
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `SetHasFrame`

```foundation
fn SetHasFrame(self, hasFrame bool) void
```

###### `SetLabel`

```foundation
fn SetLabel(self, value String) void
```

###### `SetUri`

/ gtk_link_button_set_uri: a new uri is not visited and drags as the link.

```foundation
fn SetUri(self, uri String) void
```

###### `SetUseUnderline`

```foundation
fn SetUseUnderline(self, useUnderline bool) void
```

###### `SetVisited`

/ gtk_link_button_set_visited: the link or visited state flag follows.

```foundation
fn SetVisited(self, visited bool) void
```

#### `ListBox`

/ GtkListBox: a vertical list of rows that can be selected, activated, sorted, filtered and given headers.

```foundation
struct ListBox
```

Implements: `Widget`.

##### Methods

###### `Append`

```foundation
fn Append(self, child Widget) void
```

###### `BindModel`

/ gtk_list_box_bind_model: createWidget returns the id of the widget made for an item.

```foundation
fn BindModel(self, model IsListModel, $createWidget fn(ModelItem) WidgetId) void
```

###### `DragHighlightRow`

/ gtk_list_box_drag_highlight_row: the row shows :drop(active).

```foundation
fn DragHighlightRow(self, row ListBoxRow) void
```

###### `DragUnhighlightRow`

```foundation
fn DragUnhighlightRow(self) void
```

###### `GetActivateOnSingleClick`

```foundation
fn GetActivateOnSingleClick(self) bool
```

###### `GetAdjustment`

```foundation
fn GetAdjustment(self) Option<Adjustment>
```

###### `GetRowAtIndex`

```foundation
fn GetRowAtIndex(self, index i32) Option<ListBoxRow>
```

###### `GetRowAtY`

```foundation
fn GetRowAtY(self, y i32) Option<ListBoxRow>
```

###### `GetSelectedRow`

```foundation
fn GetSelectedRow(self) Option<ListBoxRow>
```

###### `GetSelectedRows`

/ gtk_list_box_get_selected_rows.

```foundation
fn GetSelectedRows(self) own List<ListBoxRow>
```

###### `GetSelectionMode`

```foundation
fn GetSelectionMode(self) SelectionMode
```

###### `GetShowSeparators`

```foundation
fn GetShowSeparators(self) bool
```

###### `GetTabBehavior`

```foundation
fn GetTabBehavior(self) ListTabBehavior
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `Insert`

```foundation
fn Insert(self, child Widget, position i32) void
```

###### `InvalidateFilter`

```foundation
fn InvalidateFilter(self) void
```

###### `InvalidateHeaders`

```foundation
fn InvalidateHeaders(self) void
```

###### `InvalidateSort`

```foundation
fn InvalidateSort(self) void
```

###### `OnRowActivated`

/ ::row-activated.

```foundation
fn OnRowActivated(self, $handler fn(ListBoxRow) void) Subscription
```

###### `OnRowSelected`

/ ::row-selected: an empty row handle when the selection was cleared.

```foundation
fn OnRowSelected(self, $handler fn(ListBoxRow) void) Subscription
```

###### `OnSelectedRowsChanged`

/ ::selected-rows-changed.

```foundation
fn OnSelectedRowsChanged(self, $handler fn() void) Subscription
```

###### `Prepend`

```foundation
fn Prepend(self, child Widget) void
```

###### `Remove`

```foundation
fn Remove(self, child Widget) void
```

###### `RemoveAll`

/ gtk_list_box_remove_all.

```foundation
fn RemoveAll(self) void
```

###### `SelectAll`

/ gtk_list_box_select_all: only in multiple selection mode.

```foundation
fn SelectAll(self) void
```

###### `SelectRow`

/ gtk_list_box_select_row: none unselects every row.

```foundation
fn SelectRow(self, row ListBoxRow) void
```

###### `SelectedForeach`

```foundation
fn SelectedForeach(self, $func fn(ListBox, ListBoxRow) void) void
```

###### `SetAcceptUnpairedRelease`

/ gtk_list_box_set_accept_unpaired_release.

```foundation
fn SetAcceptUnpairedRelease(self, accept bool) void
```

###### `SetActivateOnSingleClick`

```foundation
fn SetActivateOnSingleClick(self, single bool) void
```

###### `SetAdjustment`

```foundation
fn SetAdjustment(self, adjustment Adjustment) void
```

###### `SetFilterFunc`

/ gtk_list_box_set_filter_func.

```foundation
fn SetFilterFunc(self, $filterFunc fn(ListBoxRow) bool) void
```

###### `SetHeaderFunc`

/ gtk_list_box_set_header_func.

```foundation
fn SetHeaderFunc(self, $updateHeader fn(ListBoxRow, ListBoxRow) void) void
```

###### `SetPlaceholder`

/ gtk_list_box_set_placeholder.

```foundation
fn SetPlaceholder(self, placeholder Widget) void
```

###### `SetSelectionMode`

/ gtk_list_box_set_selection_mode.

```foundation
fn SetSelectionMode(self, mode SelectionMode) void
```

###### `SetShowSeparators`

/ gtk_list_box_set_show_separators: the .separators class.

```foundation
fn SetShowSeparators(self, showSeparators bool) void
```

###### `SetSortFunc`

/ gtk_list_box_set_sort_func.

```foundation
fn SetSortFunc(self, $sortFunc fn(ListBoxRow, ListBoxRow) i32) void
```

###### `SetTabBehavior`

```foundation
fn SetTabBehavior(self, behavior ListTabBehavior) void
```

###### `UnbindModel`

/ gtk_list_box_bind_model with no model.

```foundation
fn UnbindModel(self) void
```

###### `UnselectAll`

/ gtk_list_box_unselect_all: browse mode keeps its row.

```foundation
fn UnselectAll(self) void
```

###### `UnselectRow`

```foundation
fn UnselectRow(self, row ListBoxRow) void
```

###### `UnsetAdjustment`

```foundation
fn UnsetAdjustment(self) void
```

###### `UnsetPlaceholder`

```foundation
fn UnsetPlaceholder(self) void
```

#### `ListBoxRow`

/ GtkListBoxRow: one row of a list box, selectable and activatable, with an optional header.

```foundation
struct ListBoxRow
```

Implements: `Widget`, `IsActionable`.

##### Methods

###### `Changed`

/ gtk_list_box_row_changed: the box sorts, filters and updates headers around the row again.

```foundation
fn Changed(self) void
```

###### `GetActivatable`

```foundation
fn GetActivatable(self) bool
```

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetHeader`

```foundation
fn GetHeader(self) Option<WidgetRef>
```

###### `GetIndex`

/ gtk_list_box_row_get_index: -1 outside a box.

```foundation
fn GetIndex(self) i32
```

###### `GetSelectable`

```foundation
fn GetSelectable(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `IsSelected`

```foundation
fn IsSelected(self) bool
```

###### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `SetActivatable`

```foundation
fn SetActivatable(self, activatable bool) void
```

###### `SetChild`

/ gtk_list_box_row_set_child.

```foundation
fn SetChild(self, child Widget) void
```

###### `SetHeader`

/ gtk_list_box_row_set_header: only stored; the box parents it when it updates the headers.

```foundation
fn SetHeader(self, header Widget) void
```

###### `SetSelectable`

```foundation
fn SetSelectable(self, selectable bool) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

###### `UnsetHeader`

```foundation
fn UnsetHeader(self) void
```

#### `ListItem`

/ GtkListItem: the object a factory fills for one item of a list view.

```foundation
struct ListItem
```

##### Methods

###### `AsWidget`

/ The item widget as a plain widget.

```foundation
fn AsWidget(self) WidgetRef
```

###### `GetAccessibleDescription`

/ gtk_list_item_get_accessible_description.

```foundation
fn GetAccessibleDescription(self) String
```

###### `GetAccessibleLabel`

/ gtk_list_item_get_accessible_label.

```foundation
fn GetAccessibleLabel(self) String
```

###### `GetActivatable`

/ gtk_list_item_get_activatable.

```foundation
fn GetActivatable(self) bool
```

###### `GetChild`

/ gtk_list_item_get_child.

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetFocusable`

/ gtk_list_item_get_focusable.

```foundation
fn GetFocusable(self) bool
```

###### `GetItem`

/ gtk_list_item_get_item.

```foundation
fn GetItem(self) Option<ModelItem>
```

###### `GetPosition`

/ gtk_list_item_get_position.

```foundation
fn GetPosition(self) u32
```

###### `GetSelectable`

/ gtk_list_item_get_selectable.

```foundation
fn GetSelectable(self) bool
```

###### `GetSelected`

/ gtk_list_item_get_selected.

```foundation
fn GetSelected(self) bool
```

###### `SetAccessibleDescription`

/ gtk_list_item_set_accessible_description.

```foundation
fn SetAccessibleDescription(self, description String) void
```

###### `SetAccessibleLabel`

/ gtk_list_item_set_accessible_label.

```foundation
fn SetAccessibleLabel(self, label String) void
```

###### `SetActivatable`

/ gtk_list_item_set_activatable: the activatable style class follows it.

```foundation
fn SetActivatable(self, activatable bool) void
```

###### `SetChild`

/ gtk_list_item_set_child.

```foundation
fn SetChild(self, child Widget) void
```

###### `SetFocusable`

/ gtk_list_item_set_focusable.

```foundation
fn SetFocusable(self, focusable bool) void
```

###### `SetSelectable`

/ gtk_list_item_set_selectable.

```foundation
fn SetSelectable(self, selectable bool) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

#### `ListItemFactory`

/ A GtkListItemFactory.

```foundation
struct ListItemFactory
```

Implements: `IsListItemFactory`.

##### Methods

###### `FactoryHandle`

```foundation
fn FactoryHandle(self) WidgetId
```

#### `ListModel`

/ A GListModel.

```foundation
struct ListModel
```

Implements: `IsListModel`.

##### Methods

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

#### `ListStore`

/ GListStore.

```foundation
struct ListStore
```

Implements: `IsListModel`.

##### Methods

###### `Append`

/ g_list_store_append.

```foundation
fn Append(self, item ModelItem) void
```

###### `Find`

/ g_list_store_find: the first position holding item.

```foundation
fn Find(self, item ModelItem) Option<u32>
```

###### `Insert`

/ g_list_store_insert.

```foundation
fn Insert(self, position u32, item ModelItem) void
```

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

###### `Remove`

/ g_list_store_remove.

```foundation
fn Remove(self, position u32) void
```

###### `RemoveAll`

/ g_list_store_remove_all.

```foundation
fn RemoveAll(self) void
```

###### `Sort`

/ g_list_store_sort: a stable merge sort with compare, then one ::items-changed over every item.

```foundation
fn Sort(self, compare fn(ModelItem, ModelItem) i32) void
```

###### `Splice`

/ g_list_store_splice.

```foundation
fn Splice(self, position u32, nRemovals u32, additions [ModelItem]) void
```

###### `SpliceWith`

/ Splice with count items that make returns, for additions known only at run time.

```foundation
fn SpliceWith(self, position u32, nRemovals u32, count u32, make fn(u32) ModelItem) void
```

#### `ListView`

/ GtkListView: a list of widgets made by a factory for the items of a selection model.

```foundation
struct ListView
```

Implements: `Widget`, `IsScrollable`.

##### Methods

###### `GetEnableRubberband`

```foundation
fn GetEnableRubberband(self) bool
```

###### `GetFactory`

```foundation
fn GetFactory(self) Option<ListItemFactory>
```

###### `GetHadjustment`

```foundation
fn GetHadjustment(self) Option<Adjustment>
```

###### `GetHeaderFactory`

```foundation
fn GetHeaderFactory(self) Option<ListItemFactory>
```

###### `GetHscrollPolicy`

```foundation
fn GetHscrollPolicy(self) ScrollablePolicy
```

###### `GetModel`

```foundation
fn GetModel(self) Option<SelectionModel>
```

###### `GetShowSeparators`

```foundation
fn GetShowSeparators(self) bool
```

###### `GetSingleClickActivate`

```foundation
fn GetSingleClickActivate(self) bool
```

###### `GetTabBehavior`

```foundation
fn GetTabBehavior(self) ListTabBehavior
```

###### `GetVadjustment`

```foundation
fn GetVadjustment(self) Option<Adjustment>
```

###### `GetVscrollPolicy`

```foundation
fn GetVscrollPolicy(self) ScrollablePolicy
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ GtkListView::activate.

```foundation
fn OnActivate(self, $handler fn(u32) void) Subscription
```

###### `ScrollTo`

/ gtk_list_view_scroll_to.

```foundation
fn ScrollTo(self, pos u32, flags u32, scroll IsScrollInfo) void
```

###### `SetEnableRubberband`

```foundation
fn SetEnableRubberband(self, enableRubberband bool) void
```

###### `SetFactory`

/ gtk_list_view_set_factory.

```foundation
fn SetFactory(self, factory IsListItemFactory) void
```

###### `SetHadjustment`

```foundation
fn SetHadjustment(self, adjustment Adjustment) void
```

###### `SetHeaderFactory`

```foundation
fn SetHeaderFactory(self, factory IsListItemFactory) void
```

###### `SetHscrollPolicy`

```foundation
fn SetHscrollPolicy(self, policy ScrollablePolicy) void
```

###### `SetModel`

/ gtk_list_view_set_model.

```foundation
fn SetModel(self, model IsSelectionModel) void
```

###### `SetShowSeparators`

```foundation
fn SetShowSeparators(self, showSeparators bool) void
```

###### `SetSingleClickActivate`

```foundation
fn SetSingleClickActivate(self, singleClickActivate bool) void
```

###### `SetTabBehavior`

```foundation
fn SetTabBehavior(self, tabBehavior ListTabBehavior) void
```

###### `SetVadjustment`

```foundation
fn SetVadjustment(self, adjustment Adjustment) void
```

###### `SetVscrollPolicy`

```foundation
fn SetVscrollPolicy(self, policy ScrollablePolicy) void
```

###### `UnsetFactory`

```foundation
fn UnsetFactory(self) void
```

###### `UnsetHadjustment`

```foundation
fn UnsetHadjustment(self) void
```

###### `UnsetHeaderFactory`

```foundation
fn UnsetHeaderFactory(self) void
```

###### `UnsetModel`

```foundation
fn UnsetModel(self) void
```

###### `UnsetVadjustment`

```foundation
fn UnsetVadjustment(self) void
```

#### `LivePaintable`

/ A paintable whose pixels are replaced frame by frame, such as playing video or a render preview. Each frame
/ takes the place of the one before it, so nothing is kept per frame, and the renderer scales it while drawing.

```foundation
struct LivePaintable
```

Implements: `IsPaintable`.

##### Methods

###### `Clear`

/ Removes the shown frame; the paintable then has no size.

```foundation
fn Clear(self) void
```

###### `HasFrame`

/ Whether a frame is shown.

```foundation
fn HasFrame(self) bool
```

###### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

###### `SetFrame`

/ Shows a frame of rows stride bytes apart; false when data holds fewer rows than the size asks for.

```foundation
fn SetFrame(self, width i32, height i32, format MemoryFormat, data Bytes, stride u64) bool
```

###### `SetFrameFromMemory`

/ Shows a frame of premultiplied RGBA rows, stride bytes apart, copied from native memory at address.
/
/ The memory must hold stride times height bytes and stay readable until the call returns.

```foundation
fn SetFrameFromMemory(self, width i32, height i32, address u64, stride u64) bool
```

#### `LoopPollPair`

/ The pollfd of a task's own descriptor beside the loop stop.

```foundation
struct LoopPollPair
```

Fields:

- `WatchedFd i32`
- `WatchedEvents i16`
- `WatchedRevents i16`
- `StopFd i32`
- `StopEvents i16`
- `StopRevents i16`

#### `Matrix`

/ cairo_matrix_t.

```foundation
struct Matrix
```

Fields:

- `Xx f64`
- `Yx f64`
- `Xy f64`
- `Yy f64`
- `X0 f64`
- `Y0 f64`

##### Methods

###### `Invert`

/ cairo_matrix_invert: false when the matrix has no inverse.

```foundation
fn Invert(&self) bool
```

###### `Rotate`

/ cairo_matrix_rotate: radians.

```foundation
fn Rotate(&self, angle f64) void
```

###### `Scale`

```foundation
fn Scale(&self, x f64, y f64) void
```

###### `Then`

/ cairo_matrix_multiply: this matrix first, then other.

```foundation
fn Then(self, other Matrix) Matrix
```

###### `TransformDistance`

```foundation
fn TransformDistance(self, dx f64, dy f64) [2]f64
```

###### `TransformPoint`

```foundation
fn TransformPoint(self, x f64, y f64) [2]f64
```

###### `Translate`

/ cairo_matrix_translate: moves first, then applies the matrix.

```foundation
fn Translate(&self, x f64, y f64) void
```

#### `MediaControls`

/ GtkMediaControls.

```foundation
struct MediaControls
```

Implements: `Widget`, `IsMediaControls`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `MediaError`

/ The GError a media stream reports: its domain, code and message.

```foundation
struct MediaError
```

Fields:

- `Domain String`
- `Code i32`
- `Message String`

#### `MediaFile`

/ GtkMediaFile.

```foundation
struct MediaFile
```

Implements: `IsPaintable`, `IsMediaStream`, `IsMediaFile`.

##### Methods

###### `MediaStreamId`

```foundation
fn MediaStreamId(self) PaintableId
```

###### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

###### `Stream`

/ The stream this file is.

```foundation
fn Stream(self) MediaStream
```

#### `MediaStream`

/ GtkMediaStream: a stream of any implementation, as GtkVideo hands it out.

```foundation
struct MediaStream
```

Implements: `IsPaintable`, `IsMediaStream`.

##### Methods

###### `MediaStreamId`

```foundation
fn MediaStreamId(self) PaintableId
```

###### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

#### `Menu`

/ A GMenu.

```foundation
struct Menu
```

Implements: `IsMenuModel`.

##### Methods

###### `Append`

/ g_menu_append.

```foundation
fn Append(self, label Option<String>, detailedAction Option<String>) void
```

###### `AppendItem`

/ g_menu_append_item.

```foundation
fn AppendItem(self, item MenuItem) void
```

###### `AppendSection`

/ g_menu_append_section.

```foundation
fn AppendSection(self, label Option<String>, section IsMenuModel) void
```

###### `AppendSubmenu`

/ g_menu_append_submenu.

```foundation
fn AppendSubmenu(self, label Option<String>, submenu IsMenuModel) void
```

###### `AsModel`

/ The menu as a plain GMenuModel.

```foundation
fn AsModel(self) MenuModel
```

###### `Freeze`

/ g_menu_freeze.

```foundation
fn Freeze(self) void
```

###### `Insert`

/ g_menu_insert.

```foundation
fn Insert(self, position i32, label Option<String>, detailedAction Option<String>) void
```

###### `InsertItem`

/ g_menu_insert_item.

```foundation
fn InsertItem(self, position i32, item MenuItem) void
```

###### `InsertSection`

/ g_menu_insert_section.

```foundation
fn InsertSection(self, position i32, label Option<String>, section IsMenuModel) void
```

###### `InsertSubmenu`

/ g_menu_insert_submenu.

```foundation
fn InsertSubmenu(self, position i32, label Option<String>, submenu IsMenuModel) void
```

###### `MenuModelHandle`

```foundation
fn MenuModelHandle(self) WidgetId
```

###### `Prepend`

/ g_menu_prepend.

```foundation
fn Prepend(self, label Option<String>, detailedAction Option<String>) void
```

###### `PrependItem`

/ g_menu_prepend_item.

```foundation
fn PrependItem(self, item MenuItem) void
```

###### `PrependSection`

/ g_menu_prepend_section.

```foundation
fn PrependSection(self, label Option<String>, section IsMenuModel) void
```

###### `PrependSubmenu`

/ g_menu_prepend_submenu.

```foundation
fn PrependSubmenu(self, label Option<String>, submenu IsMenuModel) void
```

###### `Remove`

/ g_menu_remove.

```foundation
fn Remove(self, position i32) void
```

###### `RemoveAll`

/ g_menu_remove_all.

```foundation
fn RemoveAll(self) void
```

###### `Splice`

/ Replaces removed items at position with the items of staged and emits items-changed once.

```foundation
fn Splice(self, position i32, removed i32, staged Menu) void
```

#### `MenuAttribute`

```foundation
struct MenuAttribute
```

Fields:

- `Name String`
- `Value Variant`

#### `MenuAttributeIter`

/ GMenuAttributeIter over the attributes of one menu item.

```foundation
struct MenuAttributeIter
```

##### Methods

###### `GetName`

```foundation
fn GetName(&self) Option<String>
```

###### `GetNext`

```foundation
fn GetNext(&self) Option<MenuAttribute>
```

###### `GetValue`

```foundation
fn GetValue(&self) Option<Variant>
```

###### `Next`

```foundation
fn Next(&self) bool
```

#### `MenuButton`

/ GtkMenuButton.

```foundation
struct MenuButton
```

Implements: `Widget`, `IsMenuButton`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `MenuItem`

/ A GMenuItem.

```foundation
struct MenuItem
```

##### Methods

###### `GetAttribute`

/ g_menu_item_get_attribute with the "s" format.

```foundation
fn GetAttribute(self, attributeName String) Option<String>
```

###### `GetAttributeValue`

/ g_menu_item_get_attribute_value.

```foundation
fn GetAttributeValue(self, attributeName String, expectedType Option<String>) Option<Variant>
```

###### `GetLink`

/ g_menu_item_get_link.

```foundation
fn GetLink(self, link String) Option<MenuModel>
```

###### `SetActionAndTargetValue`

/ g_menu_item_set_action_and_target_value.

```foundation
fn SetActionAndTargetValue(self, actionName Option<String>, target Option<Variant>) void
```

###### `SetAttribute`

/ g_menu_item_set_attribute with a string value.

```foundation
fn SetAttribute(self, attributeName String, value Option<String>) void
```

###### `SetAttributeValue`

/ g_menu_item_set_attribute_value.

```foundation
fn SetAttributeValue(self, attributeName String, value Option<Variant>) void
```

###### `SetDetailedAction`

/ g_menu_item_set_detailed_action.

```foundation
fn SetDetailedAction(self, detailedAction String) void
```

###### `SetIcon`

/ g_menu_item_set_icon with the serialized form of the icon: a themed icon name or a file path or URI.

```foundation
fn SetIcon(self, icon Option<String>) void
```

###### `SetLabel`

/ g_menu_item_set_label.

```foundation
fn SetLabel(self, label Option<String>) void
```

###### `SetLink`

/ g_menu_item_set_link.

```foundation
fn SetLink(self, link String, model Option<MenuModel>) void
```

###### `SetSection`

/ g_menu_item_set_section.

```foundation
fn SetSection(self, section Option<MenuModel>) void
```

###### `SetSubmenu`

/ g_menu_item_set_submenu.

```foundation
fn SetSubmenu(self, submenu Option<MenuModel>) void
```

#### `MenuLink`

```foundation
struct MenuLink
```

Fields:

- `Name String`
- `Value MenuModel`

#### `MenuLinkIter`

/ GMenuLinkIter over the links of one menu item.

```foundation
struct MenuLinkIter
```

##### Methods

###### `GetName`

```foundation
fn GetName(&self) Option<String>
```

###### `GetNext`

```foundation
fn GetNext(&self) Option<MenuLink>
```

###### `GetValue`

```foundation
fn GetValue(&self) Option<MenuModel>
```

###### `Next`

```foundation
fn Next(&self) bool
```

#### `MenuModel`

/ A GMenuModel.

```foundation
struct MenuModel
```

Implements: `IsMenuModel`.

##### Methods

###### `AsMenu`

/ G_IS_MENU and the cast to GMenu.

```foundation
fn AsMenu(self) Option<Menu>
```

###### `MenuModelHandle`

```foundation
fn MenuModelHandle(self) WidgetId
```

#### `MeshPattern`

/ cairo_pattern_create_mesh: patches bounded by curves, their corner colours blended inside.

```foundation
struct MeshPattern
```

##### Methods

###### `BeginPatch`

/ cairo_mesh_pattern_begin_patch.

```foundation
fn BeginPatch(&self) void
```

###### `CurveTo`

/ cairo_mesh_pattern_curve_to: the next side of the patch.

```foundation
fn CurveTo(&self, x1 f64, y1 f64, x2 f64, y2 f64, x3 f64, y3 f64) void
```

###### `EndPatch`

/ cairo_mesh_pattern_end_patch: closes the patch and places the inner points left out.

```foundation
fn EndPatch(&self) void
```

###### `LineTo`

/ cairo_mesh_pattern_line_to: a straight side.

```foundation
fn LineTo(&self, x f64, y f64) void
```

###### `MoveTo`

/ cairo_mesh_pattern_move_to: the first corner of the patch.

```foundation
fn MoveTo(&self, x f64, y f64) void
```

###### `PatchCount`

/ cairo_mesh_pattern_get_patch_count.

```foundation
fn PatchCount(&self) i32
```

###### `Pattern`

/ The pattern of the finished patches.

```foundation
fn Pattern(&self) own Pattern
```

###### `SetControlPoint`

/ cairo_mesh_pattern_set_control_point: one of the four inner points.

```foundation
fn SetControlPoint(&self, number i32, x f64, y f64) void
```

###### `SetCornerColorRgb`

/ cairo_mesh_pattern_set_corner_color_rgb.

```foundation
fn SetCornerColorRgb(&self, corner i32, red f64, green f64, blue f64) void
```

###### `SetCornerColorRgba`

/ cairo_mesh_pattern_set_corner_color_rgba.

```foundation
fn SetCornerColorRgba(&self, corner i32, red f64, green f64, blue f64, alpha f64) void
```

#### `Monitor`

/ GdkMonitor.

```foundation
struct Monitor
```

##### Methods

###### `GetConnector`

/ gdk_monitor_get_connector: the output name, such as eDP-1.

```foundation
fn GetConnector(self) Option<String>
```

###### `GetDescription`

/ gdk_monitor_get_description.

```foundation
fn GetDescription(self) Option<String>
```

###### `GetDisplay`

/ gdk_monitor_get_display.

```foundation
fn GetDisplay(self) Display
```

###### `GetGeometry`

/ gdk_monitor_get_geometry: the area in the logical coordinates of the compositor's layout.

```foundation
fn GetGeometry(self) Rectangle
```

###### `GetHeightMm`

/ gdk_monitor_get_height_mm.

```foundation
fn GetHeightMm(self) i32
```

###### `GetManufacturer`

/ gdk_monitor_get_manufacturer.

```foundation
fn GetManufacturer(self) Option<String>
```

###### `GetModel`

/ gdk_monitor_get_model.

```foundation
fn GetModel(self) Option<String>
```

###### `GetRefreshRate`

/ gdk_monitor_get_refresh_rate: millihertz, zero when unknown.

```foundation
fn GetRefreshRate(self) i32
```

###### `GetScale`

/ gdk_monitor_get_scale: the ratio of the output mode to the logical size, fractional when the compositor scales so.

```foundation
fn GetScale(self) f64
```

###### `GetScaleFactor`

/ gdk_monitor_get_scale_factor: wl_output.scale.

```foundation
fn GetScaleFactor(self) i32
```

###### `GetSubpixelLayout`

/ gdk_monitor_get_subpixel_layout.

```foundation
fn GetSubpixelLayout(self) SubpixelLayout
```

###### `GetWidthMm`

/ gdk_monitor_get_width_mm.

```foundation
fn GetWidthMm(self) i32
```

###### `GetWlOutput`

/ The wl_output of the monitor, for layer surfaces and other protocols that name an output.

```foundation
fn GetWlOutput(self) wlOutput
```

###### `Id`

/ A number that stays the same for this output while it is connected.

```foundation
fn Id(self) u64
```

###### `IsValid`

/ gdk_monitor_is_valid: false once the output went away.

```foundation
fn IsValid(self) bool
```

###### `OnInvalidate`

/ ::invalidate: the output was removed.

```foundation
fn OnInvalidate(self, $handler fn() void) Subscription
```

###### `OnNotify`

/ notify::property for one of geometry, width-mm, height-mm, manufacturer, model, connector, description,
/ scale-factor, scale, refresh-rate, subpixel-layout or valid; an empty property follows them all.

```foundation
fn OnNotify(self, property String, $handler fn() void) Subscription
```

###### `Ref`

/ g_object_ref: another handle to the same monitor.

```foundation
fn Ref(self) Monitor
```

#### `MultiSelection`

/ GtkMultiSelection.

```foundation
struct MultiSelection
```

Implements: `IsSelectionModel`.

##### Methods

###### `GetModel`

```foundation
fn GetModel(self) Option<ListModel>
```

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

###### `SetModel`

/ gtk_multi_selection_set_model.

```foundation
fn SetModel(self, model IsListModel) void
```

###### `UnsetModel`

```foundation
fn UnsetModel(self) void
```

#### `MutablePaintable`

/ A paintable of fixed intrinsic size whose content is swapped by SetPaintable; the widgets showing
/ it redraw on every swap and whenever the current content invalidates its own contents.

```foundation
struct MutablePaintable
```

Implements: `IsPaintable`.

##### Methods

###### `GetPaintable`

/ The paintable drawn now, if any.

```foundation
fn GetPaintable(self) Option<Paintable>
```

###### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

###### `SetPaintable`

/ Draws content from now on, at the intrinsic size given at creation.

```foundation
fn SetPaintable(self, content IsPaintable) void
```

###### `UnsetPaintable`

/ Draws nothing from now on.

```foundation
fn UnsetPaintable(self) void
```

#### `Native`

/ GtkNative: a widget with its own surface.

```foundation
struct Native
```

Implements: `Widget`.

##### Methods

###### `AsWindow`

/ The native as a window, when it is one.

```foundation
fn AsWindow(self) Option<Window>
```

###### `GetMonitor`

/ gdk_display_get_monitor_at_surface for the native's surface.

```foundation
fn GetMonitor(self) Option<Monitor>
```

###### `GetRenderer`

/ gtk_native_get_renderer.

```foundation
fn GetRenderer(self) Option<Renderer>
```

###### `GetSurface`

/ gtk_native_get_surface: the surface while the native is realized.

```foundation
fn GetSurface(self) Option<Surface>
```

###### `GetSurfaceScale`

/ gtk_native_get_surface_scale: the fractional scale of the native surface.

```foundation
fn GetSurfaceScale(self) f64
```

###### `GetSurfaceTransform`

/ gtk_native_get_surface_transform: where the native's own coordinates start on its surface.

```foundation
fn GetSurfaceTransform(self) [2]f64
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetBackgroundEffect`

/ sit_wayland_surface_set_background_effect: the material behind the native's surface, over a surface-local
/ rectangle or the whole surface, with strength clamped to 100; false when the compositor has no materials.

```foundation
fn SetBackgroundEffect(self, mode BackgroundEffect, area Option<RectangleInt>, strength u32) bool
```

###### `SetBackgroundEffectCornerRadius`

/ sit_wayland_surface_set_background_effect_corner_radius: the corner radius of refractive materials, ignored
/ before protocol version 5.

```foundation
fn SetBackgroundEffectCornerRadius(self, radius u32) bool
```

###### `SetBackgroundEffectRegion`

/ sit_wayland_surface_set_background_effect_region: an empty region excludes the whole surface; needs protocol
/ version 2.

```foundation
fn SetBackgroundEffectRegion(self, mode BackgroundEffect, &region Region, strength u32) bool
```

#### `NoSelection`

/ GtkNoSelection.

```foundation
struct NoSelection
```

Implements: `IsSelectionModel`.

##### Methods

###### `GetModel`

```foundation
fn GetModel(self) Option<ListModel>
```

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

###### `SetModel`

/ gtk_no_selection_set_model.

```foundation
fn SetModel(self, model IsListModel) void
```

###### `UnsetModel`

```foundation
fn UnsetModel(self) void
```

#### `Notebook`

/ SitNotebook: a stack of pages with a row of tabs to switch between them.

```foundation
struct Notebook
```

Implements: `Widget`.

##### Methods

###### `AppendPage`

/ gtk_notebook_append_page.

```foundation
fn AppendPage(self, child Widget, tabLabel Widget) i32
```

###### `AppendPageMenu`

/ gtk_notebook_append_page_menu.

```foundation
fn AppendPageMenu(self, child Widget, tabLabel Widget, menuLabel Widget) i32
```

###### `DetachTab`

/ gtk_notebook_detach_tab.

```foundation
fn DetachTab(self, child Widget) void
```

###### `GetActionWidget`

/ gtk_notebook_get_action_widget.

```foundation
fn GetActionWidget(self, packType PackType) Option<WidgetRef>
```

###### `GetCurrentPage`

/ gtk_notebook_get_current_page.

```foundation
fn GetCurrentPage(self) i32
```

###### `GetGroupName`

```foundation
fn GetGroupName(self) String
```

###### `GetMenuLabel`

/ gtk_notebook_get_menu_label: none for a default label.

```foundation
fn GetMenuLabel(self, child Widget) Option<WidgetRef>
```

###### `GetMenuLabelText`

/ gtk_notebook_get_menu_label_text.

```foundation
fn GetMenuLabelText(self, child Widget) String
```

###### `GetNPages`

/ gtk_notebook_get_n_pages.

```foundation
fn GetNPages(self) i32
```

###### `GetNthPage`

/ gtk_notebook_get_nth_page.

```foundation
fn GetNthPage(self, pageNum i32) Option<WidgetRef>
```

###### `GetPage`

/ gtk_notebook_get_page.

```foundation
fn GetPage(self, child Widget) NotebookPage
```

###### `GetPages`

/ gtk_notebook_get_pages, as the pages in their current order.

```foundation
fn GetPages(self) own List<NotebookPage>
```

###### `GetScrollable`

```foundation
fn GetScrollable(self) bool
```

###### `GetShowBorder`

```foundation
fn GetShowBorder(self) bool
```

###### `GetShowTabs`

```foundation
fn GetShowTabs(self) bool
```

###### `GetTabDetachable`

/ gtk_notebook_get_tab_detachable.

```foundation
fn GetTabDetachable(self, child Widget) bool
```

###### `GetTabLabel`

/ gtk_notebook_get_tab_label: none for a default label.

```foundation
fn GetTabLabel(self, child Widget) Option<WidgetRef>
```

###### `GetTabLabelText`

/ gtk_notebook_get_tab_label_text: empty when the label is not a GtkLabel.

```foundation
fn GetTabLabelText(self, child Widget) String
```

###### `GetTabPos`

```foundation
fn GetTabPos(self) PositionType
```

###### `GetTabReorderable`

/ gtk_notebook_get_tab_reorderable.

```foundation
fn GetTabReorderable(self, child Widget) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `InsertPage`

/ gtk_notebook_insert_page.

```foundation
fn InsertPage(self, child Widget, tabLabel Widget, position i32) i32
```

###### `InsertPageMenu`

/ gtk_notebook_insert_page_menu.

```foundation
fn InsertPageMenu(self, child Widget, tabLabel Widget, menuLabel Widget, position i32) i32
```

###### `NextPage`

/ gtk_notebook_next_page.

```foundation
fn NextPage(self) void
```

###### `OnNotify`

```foundation
fn OnNotify(self, property String, $handler fn() void) Subscription
```

###### `OnPageAdded`

```foundation
fn OnPageAdded(self, $handler fn(WidgetRef, u32) void) Subscription
```

###### `OnPageRemoved`

```foundation
fn OnPageRemoved(self, $handler fn(WidgetRef, u32) void) Subscription
```

###### `OnPageReordered`

```foundation
fn OnPageReordered(self, $handler fn(WidgetRef, u32) void) Subscription
```

###### `OnSwitchPage`

/ The switch-page signal: the handler gets the page child and its number.

```foundation
fn OnSwitchPage(self, $handler fn(WidgetRef, u32) void) Subscription
```

###### `PageNum`

/ gtk_notebook_page_num.

```foundation
fn PageNum(self, child Widget) i32
```

###### `PopupDisable`

/ gtk_notebook_popup_disable.

```foundation
fn PopupDisable(self) void
```

###### `PopupEnable`

/ gtk_notebook_popup_enable: a popover menu with one button per page.

```foundation
fn PopupEnable(self) void
```

###### `PrependPage`

/ gtk_notebook_prepend_page.

```foundation
fn PrependPage(self, child Widget, tabLabel Widget) i32
```

###### `PrependPageMenu`

/ gtk_notebook_prepend_page_menu.

```foundation
fn PrependPageMenu(self, child Widget, tabLabel Widget, menuLabel Widget) i32
```

###### `PrevPage`

/ gtk_notebook_prev_page.

```foundation
fn PrevPage(self) void
```

###### `RemovePage`

/ gtk_notebook_remove_page: a negative number removes the last page.

```foundation
fn RemovePage(self, pageNum i32) void
```

###### `ReorderChild`

/ gtk_notebook_reorder_child.

```foundation
fn ReorderChild(self, child Widget, position i32) void
```

###### `SetActionWidget`

/ gtk_notebook_set_action_widget.

```foundation
fn SetActionWidget(self, widget Widget, packType PackType) void
```

###### `SetCurrentPage`

/ gtk_notebook_set_current_page: a negative number selects the last page.

```foundation
fn SetCurrentPage(self, pageNum i32) void
```

###### `SetGroupName`

/ gtk_notebook_set_group_name: notebooks of one group could exchange tabs by drag and drop.

```foundation
fn SetGroupName(self, groupName String) void
```

###### `SetMenuLabel`

```foundation
fn SetMenuLabel(self, child Widget, menuLabel Widget) void
```

###### `SetMenuLabelText`

/ gtk_notebook_set_menu_label_text.

```foundation
fn SetMenuLabelText(self, child Widget, menuText String) void
```

###### `SetScrollable`

/ gtk_notebook_set_scrollable.

```foundation
fn SetScrollable(self, scrollable bool) void
```

###### `SetShowBorder`

/ gtk_notebook_set_show_border.

```foundation
fn SetShowBorder(self, showBorder bool) void
```

###### `SetShowTabs`

/ gtk_notebook_set_show_tabs.

```foundation
fn SetShowTabs(self, showTabs bool) void
```

###### `SetTabDetachable`

/ gtk_notebook_set_tab_detachable.

```foundation
fn SetTabDetachable(self, child Widget, detachable bool) void
```

###### `SetTabLabel`

```foundation
fn SetTabLabel(self, child Widget, tabLabel Widget) void
```

###### `SetTabLabelText`

/ gtk_notebook_set_tab_label_text.

```foundation
fn SetTabLabelText(self, child Widget, tabText String) void
```

###### `SetTabPos`

/ gtk_notebook_set_tab_pos.

```foundation
fn SetTabPos(self, pos PositionType) void
```

###### `SetTabReorderable`

/ gtk_notebook_set_tab_reorderable.

```foundation
fn SetTabReorderable(self, child Widget, reorderable bool) void
```

###### `UnsetMenuLabel`

```foundation
fn UnsetMenuLabel(self, child Widget) void
```

###### `UnsetTabLabel`

```foundation
fn UnsetTabLabel(self, child Widget) void
```

#### `NotebookPage`

/ GtkNotebookPage: the page object of a notebook child, with its packing properties.

```foundation
struct NotebookPage
```

##### Methods

###### `GetChild`

/ gtk_notebook_page_get_child.

```foundation
fn GetChild(self) WidgetRef
```

###### `GetDetachable`

/ The detachable property.

```foundation
fn GetDetachable(self) bool
```

###### `GetPosition`

/ The position property: the index of the page, set through gtk_notebook_reorder_child.

```foundation
fn GetPosition(self) i32
```

###### `GetReorderable`

/ The reorderable property.

```foundation
fn GetReorderable(self) bool
```

###### `GetTabExpand`

/ The tab-expand property.

```foundation
fn GetTabExpand(self) bool
```

###### `GetTabFill`

/ The tab-fill property.

```foundation
fn GetTabFill(self) bool
```

###### `SetDetachable`

```foundation
fn SetDetachable(self, detachable bool) void
```

###### `SetPosition`

```foundation
fn SetPosition(self, position i32) void
```

###### `SetReorderable`

```foundation
fn SetReorderable(self, reorderable bool) void
```

###### `SetTabExpand`

```foundation
fn SetTabExpand(self, expand bool) void
```

###### `SetTabFill`

```foundation
fn SetTabFill(self, fill bool) void
```

#### `Overlay`

/ SitOverlay: a main child with further children drawn over it.

```foundation
struct Overlay
```

Implements: `Widget`.

##### Methods

###### `AddOverlay`

```foundation
fn AddOverlay(self, widget Widget) void
```

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetClipOverlay`

```foundation
fn GetClipOverlay(self, widget Widget) bool
```

###### `GetMeasureOverlay`

```foundation
fn GetMeasureOverlay(self, widget Widget) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnGetChildPosition`

/ Signal get-child-position.

```foundation
fn OnGetChildPosition(self, $handler fn(WidgetRef) Option<Rectangle>) void
```

###### `RemoveOverlay`

```foundation
fn RemoveOverlay(self, widget Widget) void
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `SetClipOverlay`

```foundation
fn SetClipOverlay(self, widget Widget, clipOverlay bool) void
```

###### `SetMeasureOverlay`

```foundation
fn SetMeasureOverlay(self, widget Widget, measure bool) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

#### `Paintable`

/ A paintable of any kind, as gdk hands them out.

```foundation
struct Paintable
```

Implements: `IsPaintable`.

##### Methods

###### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

#### `PaintableId`

/ The handle of a paintable in the paint store.

```foundation
struct PaintableId
```

Fields:

- `Slot u32`
- `Generation u32`

#### `Paned`

/ GtkPaned.

```foundation
struct Paned
```

Implements: `Widget`, `Orientable`.

##### Methods

###### `GetEndChild`

```foundation
fn GetEndChild(self) Option<WidgetRef>
```

###### `GetMaxPosition`

/ The max-position property; watch it with OnNotify.

```foundation
fn GetMaxPosition(self) i32
```

###### `GetMinPosition`

/ The min-position property.

```foundation
fn GetMinPosition(self) i32
```

###### `GetPosition`

```foundation
fn GetPosition(self) i32
```

###### `GetResizeEndChild`

```foundation
fn GetResizeEndChild(self) bool
```

###### `GetResizeStartChild`

```foundation
fn GetResizeStartChild(self) bool
```

###### `GetShrinkEndChild`

```foundation
fn GetShrinkEndChild(self) bool
```

###### `GetShrinkStartChild`

```foundation
fn GetShrinkStartChild(self) bool
```

###### `GetStartChild`

```foundation
fn GetStartChild(self) Option<WidgetRef>
```

###### `GetWideHandle`

```foundation
fn GetWideHandle(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetEndChild`

```foundation
fn SetEndChild(self, child Widget) void
```

###### `SetOrientation`

/ gtk_paned_set_orientation: classes, the handle cursor and the pan gesture follow.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

###### `SetPosition`

```foundation
fn SetPosition(self, position i32) void
```

###### `SetResizeEndChild`

```foundation
fn SetResizeEndChild(self, resize bool) void
```

###### `SetResizeStartChild`

```foundation
fn SetResizeStartChild(self, resize bool) void
```

###### `SetShrinkEndChild`

```foundation
fn SetShrinkEndChild(self, resize bool) void
```

###### `SetShrinkStartChild`

```foundation
fn SetShrinkStartChild(self, resize bool) void
```

###### `SetStartChild`

```foundation
fn SetStartChild(self, child Widget) void
```

###### `SetWideHandle`

/ gtk_paned_set_wide_handle.

```foundation
fn SetWideHandle(self, wide bool) void
```

###### `UnsetEndChild`

```foundation
fn UnsetEndChild(self) void
```

###### `UnsetStartChild`

```foundation
fn UnsetStartChild(self) void
```

#### `ParsedMarkup`

```foundation
struct ParsedMarkup
```

Fields:

- `Text String`
- `Attributes AttrList`
- `Accelerator u32`
- `Error u32`
- `Message String`

#### `PasswordEntry`

/ GtkPasswordEntry: an entry for secrets, with an optional peek icon.

```foundation
struct PasswordEntry
```

Implements: `Widget`, `Editable`.

##### Methods

###### `GetActivatesDefault`

```foundation
fn GetActivatesDefault(self) bool
```

###### `GetExtraMenu`

/ gtk_password_entry_get_extra_menu.

```foundation
fn GetExtraMenu(self) Option<MenuModel>
```

###### `GetPlaceholderText`

```foundation
fn GetPlaceholderText(self) String
```

###### `GetShowPeekIcon`

```foundation
fn GetShowPeekIcon(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `SetActivatesDefault`

```foundation
fn SetActivatesDefault(self, setting bool) void
```

###### `SetExtraMenu`

/ gtk_password_entry_set_extra_menu.

```foundation
fn SetExtraMenu(self, model IsMenuModel) void
```

###### `SetPlaceholderText`

```foundation
fn SetPlaceholderText(self, textValue String) void
```

###### `SetShowPeekIcon`

/ gtk_password_entry_set_show_peek_icon.

```foundation
fn SetShowPeekIcon(self, showPeekIcon bool) void
```

###### `UnsetExtraMenu`

/ gtk_password_entry_set_extra_menu (self.handle(), NULL).

```foundation
fn UnsetExtraMenu(self) void
```

#### `Path`

/ GskPath: the immutable outline a PathBuilder made.

```foundation
struct Path
```

##### Methods

###### `Bounds`

/ gsk_path_get_bounds: the box of every point and control point.

```foundation
fn Bounds(self) Option<WidgetBounds>
```

###### `IsEmpty`

/ gsk_path_is_empty.

```foundation
fn IsEmpty(self) bool
```

###### `ToCanvas`

/ gsk_path_to_cairo: replays the outline on a canvas as a new path.

```foundation
fn ToCanvas(self, canvas Canvas) void
```

#### `PathBuilder`

/ GskPathBuilder.

```foundation
struct PathBuilder
```

##### Methods

###### `Close`

/ gsk_path_builder_close.

```foundation
fn Close(&self) void
```

###### `CubicTo`

/ gsk_path_builder_cubic_to.

```foundation
fn CubicTo(&self, x1 f64, y1 f64, x2 f64, y2 f64, x3 f64, y3 f64) void
```

###### `LineTo`

/ gsk_path_builder_line_to.

```foundation
fn LineTo(&self, x f64, y f64) void
```

###### `MoveTo`

/ gsk_path_builder_move_to.

```foundation
fn MoveTo(&self, x f64, y f64) void
```

###### `SvgArcTo`

/ gsk_path_builder_svg_arc_to: an elliptical arc as SVG draws it, in cubic segments of at most a quarter turn.

```foundation
fn SvgArcTo(&self, rx f64, ry f64, xAxisRotation f64, largeArc bool, positiveSweep bool, x f64, y f64) void
```

###### `ToPath`

/ gsk_path_builder_to_path.

```foundation
fn ToPath(self) Path
```

#### `PathElement`

/ One element of a copied path: one point for a move or a line, three for a curve.

```foundation
struct PathElement
```

Fields:

- `Kind PathElementKind`
- `Points [6]f64`

#### `Pattern`

/ cairo_pattern_t: a solid colour, a gradient or a surface.

```foundation
struct Pattern
```

##### Methods

###### `AddColorStopRgb`

```foundation
fn AddColorStopRgb(self, offset f64, red f64, green f64, blue f64) void
```

###### `AddColorStopRgba`

/ cairo_pattern_add_color_stop_rgba: stops at the same offset keep their order.

```foundation
fn AddColorStopRgba(self, offset f64, red f64, green f64, blue f64, alpha f64) void
```

###### `Clone`

/ Another owner of the same pattern.

```foundation
fn Clone(self) own Pattern
```

###### `ColorStopCount`

```foundation
fn ColorStopCount(self) i32
```

###### `GetExtend`

```foundation
fn GetExtend(self) CanvasExtend
```

###### `GetFilter`

```foundation
fn GetFilter(self) CanvasFilter
```

###### `GetMatrix`

```foundation
fn GetMatrix(self) Matrix
```

###### `GetRgba`

/ The colour of a solid pattern as red, green, blue and alpha; none for any other pattern.

```foundation
fn GetRgba(self) Option<[4]f64>
```

###### `SetExtend`

```foundation
fn SetExtend(self, extend CanvasExtend) void
```

###### `SetFilter`

```foundation
fn SetFilter(self, filter CanvasFilter) void
```

###### `SetMatrix`

/ cairo_pattern_set_matrix: user space to pattern space.

```foundation
fn SetMatrix(self, matrix Matrix) void
```

###### `SolidColor`

/ cairo_pattern_get_rgba: the colour of a solid pattern, nothing for the other kinds.

```foundation
fn SolidColor(self) Option<Rgba>
```

#### `Picture`

/ GtkPicture.

```foundation
struct Picture
```

Implements: `Widget`, `IsPicture`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `PngImage`

/ libpng's simplified read state.

```foundation
struct PngImage
```

Fields:

- `Opaque u64`
- `Version u32`
- `Width u32`
- `Height u32`
- `Format u32`
- `Flags u32`
- `ColormapEntries u32`
- `WarningOrError u32`
- `Message [64]u8`

#### `Popover`

/ GtkPopover.

```foundation
struct Popover
```

Implements: `Widget`, `IsPopover`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `PopoverGetOffsetResult`

/ gtk_popover_get_offset.

```foundation
struct PopoverGetOffsetResult
```

Fields:

- `XOffset i32`
- `YOffset i32`

#### `PopoverMenu`

/ GtkPopoverMenu.

```foundation
struct PopoverMenu
```

Implements: `Widget`, `IsPopover`, `IsPopoverMenu`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `PopoverMenuBar`

/ GtkPopoverMenuBar.

```foundation
struct PopoverMenuBar
```

Implements: `Widget`, `IsPopoverMenuBar`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `PopoverPointingToResult`

/ gtk_popover_set_pointing_to inside a UI borrow; width and height are at least one.

```foundation
struct PopoverPointingToResult
```

Fields:

- `Area Option<Rectangle>`
- `Explicit bool`

#### `PortalIoVec`

```foundation
struct PortalIoVec
```

Fields:

- `Base *const u8`
- `Length usize`

#### `PortalMsgHdr`

```foundation
struct PortalMsgHdr
```

Fields:

- `Name *const void`
- `NameLength u32`
- `Iov *const PortalIoVec`
- `IovLength usize`
- `Control *const void`
- `ControlLength usize`
- `Flags i32`

#### `PortalPollFd`

```foundation
struct PortalPollFd
```

Fields:

- `Fd i32`
- `Events i16`
- `Revents i16`

#### `PostPush`

/ An offscreen a group renders into, kept across frames and grown in steps of 64 pixels.

```foundation
struct PostPush
```

Fields:

- `P0 [4]f32`
- `P1 [4]f32`
- `P2 [4]f32`
- `P3 [4]f32`
- `P4 [4]f32`
- `Mode i32`
- `Size i32`
- `Offset i32`
- `Extent i32`
- `Alpha i32`

#### `ProgressBar`

/ GtkProgressBar.

```foundation
struct ProgressBar
```

Implements: `Widget`, `Orientable`, `IsProgressBar`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetOrientation`

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `Range`

/ GtkRange.

```foundation
struct Range
```

Implements: `Widget`, `Orientable`, `IsRange`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetOrientation`

/ gtk_range_set_orientation.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `RangeGetSliderRangeResult`

/ GtkRangeGetSliderRange: where the slider starts and ends along the range.

```foundation
struct RangeGetSliderRangeResult
```

Fields:

- `SliderStart i32`
- `SliderEnd i32`

#### `ReadbackRequest`

/ A frame rendered offscreen at the device scale of a window renderer.

```foundation
struct ReadbackRequest
```

Fields:

- `Width i32`
- `Height i32`
- `Scale f32`
- `RootScale f32`
- `OriginX f32`
- `OriginY f32`
- `Quads own Bytes`
- `Stops own Bytes`
- `Groups own Bytes`
- `Draws own Bytes`
- `Atlas own Bytes`
- `Textures own Bytes`
- `TexturePixels own Bytes`
- `Reply Sender<ReadbackResult>`

#### `ReadbackResult`

/ The premultiplied pixels of an offscreen frame in the renderer's image format.

```foundation
struct ReadbackResult
```

Fields:

- `Pixels own Bytes`
- `Width i32`
- `Height i32`
- `Format u32`
- `Ok bool`

#### `RecentApplicationInfo`

/ One application that registered a recent item, with its expanded command line.

```foundation
struct RecentApplicationInfo
```

Fields:

- `Name String`
- `Executable String`
- `Count u32`
- `ModifiedUnix i64`

#### `RecentData`

/ GtkRecentData: what an application stores about a resource it used.

```foundation
struct RecentData
```

Fields:

- `DisplayName Option<String>`
- `Description Option<String>`
- `MimeType String`
- `AppName String`
- `AppExec String`

  / The command line that opens the resource, with %f or %u for it.
- `Groups Vec<String>`
- `IsPrivate bool`

#### `RecentInfo`

/ One entry of the recently used resources list.

```foundation
struct RecentInfo
```

Fields:

- `Uri String`
- `Title Option<String>`
- `Description Option<String>`
- `MimeType Option<String>`
- `Modified i64`
- `Applications Vec<RecentApplicationInfo>`

##### Methods

###### `Copy`

```foundation
fn Copy(self) RecentInfo
```

###### `Exists`

/ gtk_recent_info_exists: a local resource whose path a stat call finds.

```foundation
fn Exists(self) bool
```

###### `GetApplicationInfo`

/ gtk_recent_info_get_application_info.

```foundation
fn GetApplicationInfo(self, name String) Option<RecentApplicationInfo>
```

###### `GetApplications`

/ gtk_recent_info_get_applications: the names of the applications that registered the item.

```foundation
fn GetApplications(self) List
```

###### `GetDescription`

/ gtk_recent_info_get_description.

```foundation
fn GetDescription(self) String
```

###### `GetDisplayName`

/ gtk_recent_info_get_display_name: the title, or the short name of the URI when none is stored.

```foundation
fn GetDisplayName(self) String
```

###### `GetMimeType`

/ gtk_recent_info_get_mime_type: application/octet-stream when none is stored.

```foundation
fn GetMimeType(self) String
```

###### `GetModifiedUnix`

/ The modification time of the item metadata in Unix seconds, or zero when the file had none.

```foundation
fn GetModifiedUnix(self) i64
```

###### `GetUri`

/ gtk_recent_info_get_uri.

```foundation
fn GetUri(self) String
```

###### `IsLocal`

/ gtk_recent_info_is_local: the URI starts with file:/ regardless of case.

```foundation
fn IsLocal(self) bool
```

#### `RecentManager`

/ The shared recent manager; items come from $XDG_DATA_HOME/recently-used.xbel and follow file changes.

```foundation
struct RecentManager
```

##### Methods

###### `AddFull`

/ gtk_recent_manager_add_full: adds or updates a resource; false when the data misses the type, the name or the command.

```foundation
fn AddFull(self, uri String, data RecentData) bool
```

###### `AddItem`

/ gtk_recent_manager_add_item: adds a resource opened by this program, guessing its type.

```foundation
fn AddItem(self, uri String) bool
```

###### `GetItems`

/ gtk_recent_manager_get_items, most recently stored entry first as GtkRecentManager returns them.

```foundation
fn GetItems(self) Vec<RecentInfo>
```

###### `HasItem`

/ gtk_recent_manager_has_item.

```foundation
fn HasItem(self, uri String) bool
```

###### `PurgeItems`

/ gtk_recent_manager_purge_items: empties the list and returns how many resources it held.

```foundation
fn PurgeItems(self) i32
```

###### `RemoveItem`

/ gtk_recent_manager_remove_item: false when the resource is not in the list.

```foundation
fn RemoveItem(self, uri String) bool
```

#### `Rectangle`

/ The rectangle of gtk_range_get_range_rect.

```foundation
struct Rectangle
```

Fields:

- `X i32`
- `Y i32`
- `Width i32`
- `Height i32`

#### `RectangleInt`

/ cairo_rectangle_int_t.

```foundation
struct RectangleInt
```

Fields:

- `X i32`
- `Y i32`
- `Width i32`
- `Height i32`

#### `Region`

/ cairo_region_t: a set of pixel rectangles.

```foundation
struct Region
```

#### `RemoteAccessible`

/ A remote org.a11y.atspi.Accessible reference.

```foundation
struct RemoteAccessible
```

##### Methods

###### `Activate`

```foundation
fn Activate(self) bool
```

###### `Child`

```foundation
fn Child(self, index i32) Option<RemoteAccessible>
```

###### `Count`

```foundation
fn Count(self) i32
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Retain`

```foundation
fn Retain(self) RemoteAccessible
```

###### `Role`

```foundation
fn Role(self) String
```

#### `RenderFrame`

/ Everything the render thread needs to draw one frame.

```foundation
struct RenderFrame
```

Fields:

- `Width i32`
- `Height i32`
- `Count i32`
- `Scale f32`
- `Quads own Bytes`
- `Stops own Bytes`
- `Groups own Bytes`
- `Draws own Bytes`
- `AtlasVersion u32`
- `AtlasRow i32`
- `Atlas own Bytes`
- `BuiltAt u64`
- `Sequence u64`
- `Opaque [4]i32`
- `Textures own Bytes`
- `TexturePixels own Bytes`

#### `RenderNode`

/ An immutable GskRenderNode and the texture canvases it references.

```foundation
struct RenderNode
```

##### Methods

###### `GetBounds`

```foundation
fn GetBounds(self) RenderViewport
```

#### `RenderViewport`

/ The texture render area in render-node coordinates.

```foundation
struct RenderViewport
```

Fields:

- `X f64`
- `Y f64`
- `Width f64`
- `Height f64`

#### `Renderer`

/ The realized GskRenderer of a native surface.

```foundation
struct Renderer
```

##### Methods

###### `RenderTexture`

/ gsk_renderer_render_texture.

```foundation
fn RenderTexture(self, node RenderNode, viewport Option<RenderViewport>) Option<Texture>
```

#### `Requisition`

/ GtkRequisition.

```foundation
struct Requisition
```

Fields:

- `Width i32`
- `Height i32`

#### `Revealer`

/ SitRevealer: shows or hides its child with an animated transition.

```foundation
struct Revealer
```

Implements: `Widget`.

##### Methods

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetChildRevealed`

```foundation
fn GetChildRevealed(self) bool
```

###### `GetRevealChild`

```foundation
fn GetRevealChild(self) bool
```

###### `GetTransitionDuration`

```foundation
fn GetTransitionDuration(self) u32
```

###### `GetTransitionType`

```foundation
fn GetTransitionType(self) RevealerTransitionType
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnChildRevealed`

/ notify::child-revealed.

```foundation
fn OnChildRevealed(self, $handler fn() void) Subscription
```

###### `OnRevealChild`

/ notify::reveal-child.

```foundation
fn OnRevealChild(self, $handler fn() void) Subscription
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `SetRevealChild`

```foundation
fn SetRevealChild(self, revealChild bool) void
```

###### `SetTransitionDuration`

```foundation
fn SetTransitionDuration(self, duration u32) void
```

###### `SetTransitionType`

```foundation
fn SetTransitionType(self, transition RevealerTransitionType) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

#### `Rgba`

/ Holds a color with straight alpha, each channel from 0 to 1.

```foundation
struct Rgba
```

Fields:

- `Red f64`
- `Green f64`
- `Blue f64`
- `Alpha f64`

#### `Root`

/ GtkRoot: the widget at the top of a widget tree.

```foundation
struct Root
```

Implements: `Widget`.

##### Methods

###### `AsWindow`

/ The root as a window, when it is one.

```foundation
fn AsWindow(self) Option<Window>
```

###### `GetFocus`

/ gtk_root_get_focus.

```foundation
fn GetFocus(self) Option<WidgetRef>
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `RootGetDisplay`

```foundation
fn RootGetDisplay(self) Display
```

###### `RootGetFocus`

```foundation
fn RootGetFocus(self) Option<WidgetRef>
```

###### `RootSetFocus`

```foundation
fn RootSetFocus(self, focus Widget) void
```

###### `SetFocus`

/ gtk_root_set_focus.

```foundation
fn SetFocus(self, focus Widget) void
```

###### `UnsetFocus`

/ gtk_root_set_focus with no focus widget.

```foundation
fn UnsetFocus(self) void
```

###### `UnsetRootFocus`

```foundation
fn UnsetRootFocus(self) void
```

#### `RoundedBox`

/ A rectangle with elliptic corners in the order top-left, top-right, bottom-right, bottom-left.

```foundation
struct RoundedBox
```

Fields:

- `X f32`
- `Y f32`
- `Width f32`
- `Height f32`
- `Widths [4]f32`
- `Heights [4]f32`

#### `SavedTextFileChoice`

/ The file, encoding and line ending of gtk_file_dialog_save_text_file_finish.

```foundation
struct SavedTextFileChoice
```

Fields:

- `Path String`
- `Encoding Option<String>`
- `LineEnding Option<String>`

#### `Scale`

/ GtkScale.

```foundation
struct Scale
```

Implements: `Widget`, `Orientable`, `IsRange`, `IsScale`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetOrientation`

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `ScaleButton`

/ GtkScaleButton: a toggle button whose popover holds a scale between plus and minus buttons.

```foundation
struct ScaleButton
```

Implements: `Widget`, `Orientable`, `IsScaleButton`.

##### Methods

###### `GetOrientation`

```foundation
fn GetOrientation(self) Orientation
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetOrientation`

/ The orientation of the popup; the button itself takes no orientation class.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `ScaleGetLayoutOffsetsResult`

/ GtkScaleGetLayoutOffsets: where the value label sits in the scale.

```foundation
struct ScaleGetLayoutOffsetsResult
```

Fields:

- `X i32`
- `Y i32`

#### `ScrollInfo`

/ GtkScrollInfo.

```foundation
struct ScrollInfo
```

Implements: `IsScrollInfo`.

##### Methods

###### `ScrollInfoAxes`

```foundation
fn ScrollInfoAxes(self) [2]bool
```

###### `SetEnableHorizontal`

/ gtk_scroll_info_set_enable_horizontal.

```foundation
fn SetEnableHorizontal(&self, horizontal bool) void
```

###### `SetEnableVertical`

/ gtk_scroll_info_set_enable_vertical.

```foundation
fn SetEnableVertical(&self, vertical bool) void
```

#### `Scrollable`

/ A handle to a widget implementing GtkScrollable.

```foundation
struct Scrollable
```

Implements: `Widget`, `IsScrollable`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `Scrollbar`

/ GtkScrollbar: a box holding a GtkRange.

```foundation
struct Scrollbar
```

Implements: `Widget`, `Orientable`.

##### Methods

###### `GetAdjustment`

/ gtk_scrollbar_get_adjustment.

```foundation
fn GetAdjustment(self) Adjustment
```

###### `GetOrientation`

```foundation
fn GetOrientation(self) Orientation
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetAdjustment`

/ gtk_scrollbar_set_adjustment.

```foundation
fn SetAdjustment(self, adjustment Adjustment) void
```

###### `SetOrientation`

/ The orientation property setter of GtkScrollbar.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `ScrolledWindow`

/ GtkScrolledWindow.

```foundation
struct ScrolledWindow
```

Implements: `Widget`.

##### Methods

###### `GetChild`

/ gtk_scrolled_window_get_child: the auto-added viewport when the child was wrapped.

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetHadjustment`

```foundation
fn GetHadjustment(self) Adjustment
```

###### `GetHasFrame`

```foundation
fn GetHasFrame(self) bool
```

###### `GetHscrollbar`

```foundation
fn GetHscrollbar(self) WidgetRef
```

###### `GetKineticScrolling`

```foundation
fn GetKineticScrolling(self) bool
```

###### `GetMaxContentHeight`

```foundation
fn GetMaxContentHeight(self) i32
```

###### `GetMaxContentWidth`

```foundation
fn GetMaxContentWidth(self) i32
```

###### `GetMinContentHeight`

```foundation
fn GetMinContentHeight(self) i32
```

###### `GetMinContentWidth`

```foundation
fn GetMinContentWidth(self) i32
```

###### `GetOverlayScrolling`

```foundation
fn GetOverlayScrolling(self) bool
```

###### `GetPlacement`

```foundation
fn GetPlacement(self) CornerType
```

###### `GetPolicy`

```foundation
fn GetPolicy(self) ScrolledWindowGetPolicyResult
```

###### `GetPropagateNaturalHeight`

```foundation
fn GetPropagateNaturalHeight(self) bool
```

###### `GetPropagateNaturalWidth`

```foundation
fn GetPropagateNaturalWidth(self) bool
```

###### `GetVadjustment`

```foundation
fn GetVadjustment(self) Adjustment
```

###### `GetVscrollbar`

```foundation
fn GetVscrollbar(self) WidgetRef
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnEdgeOvershot`

/ ::edge-overshot.

```foundation
fn OnEdgeOvershot(self, $handler fn(PositionType) void) Subscription
```

###### `OnEdgeReached`

/ ::edge-reached.

```foundation
fn OnEdgeReached(self, $handler fn(PositionType) void) Subscription
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `SetHadjustment`

```foundation
fn SetHadjustment(self, hadjustment Adjustment) void
```

###### `SetHasFrame`

/ gtk_scrolled_window_set_has_frame.

```foundation
fn SetHasFrame(self, hasFrame bool) void
```

###### `SetKineticScrolling`

```foundation
fn SetKineticScrolling(self, kineticScrolling bool) void
```

###### `SetMaxContentHeight`

```foundation
fn SetMaxContentHeight(self, height i32) void
```

###### `SetMaxContentWidth`

```foundation
fn SetMaxContentWidth(self, width i32) void
```

###### `SetMinContentHeight`

```foundation
fn SetMinContentHeight(self, height i32) void
```

###### `SetMinContentWidth`

```foundation
fn SetMinContentWidth(self, width i32) void
```

###### `SetOverlayScrolling`

/ gtk_scrolled_window_set_overlay_scrolling.

```foundation
fn SetOverlayScrolling(self, overlayScrolling bool) void
```

###### `SetPlacement`

/ gtk_scrolled_window_set_placement.

```foundation
fn SetPlacement(self, windowPlacement CornerType) void
```

###### `SetPolicy`

```foundation
fn SetPolicy(self, hscrollbarPolicy PolicyType, vscrollbarPolicy PolicyType) void
```

###### `SetPropagateNaturalHeight`

```foundation
fn SetPropagateNaturalHeight(self, propagate bool) void
```

###### `SetPropagateNaturalWidth`

```foundation
fn SetPropagateNaturalWidth(self, propagate bool) void
```

###### `SetVadjustment`

```foundation
fn SetVadjustment(self, vadjustment Adjustment) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

###### `UnsetHadjustment`

```foundation
fn UnsetHadjustment(self) void
```

###### `UnsetPlacement`

```foundation
fn UnsetPlacement(self) void
```

###### `UnsetVadjustment`

```foundation
fn UnsetVadjustment(self) void
```

#### `ScrolledWindowGetPolicyResult`

```foundation
struct ScrolledWindowGetPolicyResult
```

Fields:

- `HscrollbarPolicy PolicyType`
- `VscrollbarPolicy PolicyType`

#### `SearchBar`

/ GtkSearchBar.

```foundation
struct SearchBar
```

Implements: `Widget`.

##### Methods

###### `ConnectEntry`

/ gtk_search_bar_connect_entry.

```foundation
fn ConnectEntry(self, entry Editable) void
```

###### `DisconnectEntry`

```foundation
fn DisconnectEntry(self) void
```

###### `GetChild`

/ gtk_search_bar_get_child.

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetKeyCaptureWidget`

/ gtk_search_bar_get_key_capture_widget.

```foundation
fn GetKeyCaptureWidget(self) Option<WidgetRef>
```

###### `GetSearchMode`

/ gtk_search_bar_get_search_mode.

```foundation
fn GetSearchMode(self) bool
```

###### `GetShowCloseButton`

/ gtk_search_bar_get_show_close_button.

```foundation
fn GetShowCloseButton(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnSearchModeChanged`

/ notify::search-mode-enabled.

```foundation
fn OnSearchModeChanged(self, $handler fn() void) Subscription
```

###### `SetChild`

/ gtk_search_bar_set_child.

```foundation
fn SetChild(self, child Widget) void
```

###### `SetKeyCaptureWidget`

/ gtk_search_bar_set_key_capture_widget.

```foundation
fn SetKeyCaptureWidget(self, widget Widget) void
```

###### `SetSearchMode`

/ gtk_search_bar_set_search_mode.

```foundation
fn SetSearchMode(self, searchMode bool) void
```

###### `SetShowCloseButton`

/ gtk_search_bar_set_show_close_button.

```foundation
fn SetShowCloseButton(self, visible bool) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

###### `UnsetKeyCaptureWidget`

```foundation
fn UnsetKeyCaptureWidget(self) void
```

#### `SearchEntry`

/ GtkSearchEntry: an entry for search terms, with a delayed search-changed signal.

```foundation
struct SearchEntry
```

Implements: `Widget`, `Editable`.

##### Methods

###### `GetActivatesDefault`

```foundation
fn GetActivatesDefault(self) bool
```

###### `GetInputHints`

```foundation
fn GetInputHints(self) u32
```

###### `GetInputPurpose`

```foundation
fn GetInputPurpose(self) InputPurpose
```

###### `GetKeyCaptureWidget`

```foundation
fn GetKeyCaptureWidget(self) Option<WidgetRef>
```

###### `GetPlaceholderText`

```foundation
fn GetPlaceholderText(self) String
```

###### `GetSearchDelay`

```foundation
fn GetSearchDelay(self) u32
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `OnNextMatch`

/ ::next-match.

```foundation
fn OnNextMatch(self, $handler fn() void) Subscription
```

###### `OnPreviousMatch`

/ ::previous-match.

```foundation
fn OnPreviousMatch(self, $handler fn() void) Subscription
```

###### `OnSearchChanged`

/ ::search-changed.

```foundation
fn OnSearchChanged(self, $handler fn() void) Subscription
```

###### `OnSearchStarted`

/ ::search-started.

```foundation
fn OnSearchStarted(self, $handler fn() void) Subscription
```

###### `OnStopSearch`

/ ::stop-search.

```foundation
fn OnStopSearch(self, $handler fn() void) Subscription
```

###### `SetActivatesDefault`

```foundation
fn SetActivatesDefault(self, setting bool) void
```

###### `SetInputHints`

```foundation
fn SetInputHints(self, hints u32) void
```

###### `SetInputPurpose`

```foundation
fn SetInputPurpose(self, purpose InputPurpose) void
```

###### `SetKeyCaptureWidget`

/ gtk_search_entry_set_key_capture_widget: a bubble key controller on widget forwards typing here.

```foundation
fn SetKeyCaptureWidget(self, widget Widget) void
```

###### `SetPlaceholderText`

```foundation
fn SetPlaceholderText(self, textValue String) void
```

###### `SetSearchDelay`

/ gtk_search_entry_set_search_delay.

```foundation
fn SetSearchDelay(self, delay u32) void
```

###### `UnsetKeyCaptureWidget`

```foundation
fn UnsetKeyCaptureWidget(self) void
```

#### `Seat`

/ GdkSeat: the display's seat with its logical pointer and keyboard.

```foundation
struct Seat
```

##### Methods

###### `GetCapabilities`

/ gdk_seat_get_capabilities: GdkSeatCapabilities of the logical devices.

```foundation
fn GetCapabilities(self) u32
```

###### `GetDisplay`

/ gdk_seat_get_display.

```foundation
fn GetDisplay(self) Display
```

###### `GetKeyboard`

/ gdk_seat_get_keyboard.

```foundation
fn GetKeyboard(self) Option<Device>
```

###### `GetPointer`

/ gdk_seat_get_pointer.

```foundation
fn GetPointer(self) Option<Device>
```

#### `SectionModelGetSectionResult`

/ gtk_section_model_get_section's two out positions.

```foundation
struct SectionModelGetSectionResult
```

Fields:

- `OutStart u32`
- `OutEnd u32`

#### `SelectionModel`

/ A GtkSelectionModel.

```foundation
struct SelectionModel
```

Implements: `IsSelectionModel`.

##### Methods

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

#### `Separator`

/ SitSeparator: a line drawn by the theme, horizontal or vertical.

```foundation
struct Separator
```

Implements: `Widget`, `Orientable`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetOrientation`

/ gtk_separator_set_orientation.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `Settings`

/ The toolkit settings of the UI thread's display.

```foundation
struct Settings
```

##### Methods

###### `GetBool`

```foundation
fn GetBool(self, name String) bool
```

###### `GetDouble`

```foundation
fn GetDouble(self, name String) f64
```

###### `GetInt`

```foundation
fn GetInt(self, name String) i32
```

###### `GetString`

```foundation
fn GetString(self, name String) String
```

###### `OnNotify`

/ Calls handler after the value of the property name changes.

```foundation
fn OnNotify(self, name String, $handler fn() void) Subscription
```

###### `ResetProperty`

/ sit_settings_reset_property: drops the application value and follows the display again.

```foundation
fn ResetProperty(self, name String) void
```

###### `SetBool`

```foundation
fn SetBool(self, name String, value bool) void
```

###### `SetDouble`

```foundation
fn SetDouble(self, name String, value f64) void
```

###### `SetInt`

```foundation
fn SetInt(self, name String, value i32) void
```

###### `SetString`

/ Installs an application value, which the display no longer overrides.

```foundation
fn SetString(self, name String, value String) void
```

#### `SettingsBindGuard`

/ The re-entrancy guard of one binding, as the binding's running flag in gsettings.c.

```foundation
struct SettingsBindGuard
```

##### Methods

###### `Busy`

```foundation
fn Busy(self) bool
```

###### `Drop`

```foundation
fn Drop(self) void
```

###### `Enter`

```foundation
fn Enter(self) void
```

###### `Leave`

```foundation
fn Leave(self) void
```

###### `Share`

```foundation
fn Share(self) SettingsBindGuard
```

#### `Shortcut`

/ A GtkShortcut.

```foundation
struct Shortcut
```

Implements: `IsShortcut`.

##### Methods

###### `GetArguments`

/ gtk_shortcut_get_arguments.

```foundation
fn GetArguments(self) Option<Variant>
```

###### `SetArguments`

/ gtk_shortcut_set_arguments.

```foundation
fn SetArguments(self, args Option<Variant>) void
```

###### `ShortcutHandle`

```foundation
fn ShortcutHandle(self) u32
```

#### `ShortcutAction`

/ A GtkShortcutAction.

```foundation
struct ShortcutAction
```

Implements: `IsShortcutAction`.

##### Methods

###### `ShortcutActionHandle`

```foundation
fn ShortcutActionHandle(self) u32
```

#### `ShortcutController`

/ A GtkShortcutController.

```foundation
struct ShortcutController
```

Implements: `EventController`, `IsShortcutController`.

##### Methods

###### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

#### `ShortcutLabel`

/ Shows an accelerator as a row of key caps.

```foundation
struct ShortcutLabel
```

Fields:

- `Root Box`

##### Methods

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

###### `SetAccelerator`

/ Replaces the accelerator; an empty one shows the disabled text.

```foundation
fn SetAccelerator(self, accelerator String) void
```

#### `ShortcutTrigger`

/ A GtkShortcutTrigger.

```foundation
struct ShortcutTrigger
```

Implements: `IsShortcutTrigger`.

##### Methods

###### `TriggerHandle`

```foundation
fn TriggerHandle(self) u32
```

#### `SignalHandler`

/ A connected signal handler; Disconnect detaches it, also from inside the handler itself.

```foundation
struct SignalHandler
```

##### Methods

###### `Disconnect`

```foundation
fn Disconnect(self) void
```

#### `SignalListItemFactory`

/ GtkSignalListItemFactory: setup, bind, unbind and teardown run the connected handlers.

```foundation
struct SignalListItemFactory
```

Implements: `IsListItemFactory`.

##### Methods

###### `FactoryHandle`

```foundation
fn FactoryHandle(self) WidgetId
```

###### `OnBind`

/ GtkSignalListItemFactory::bind.

```foundation
fn OnBind(self, $handler fn(ListItem) void) Subscription
```

###### `OnSetup`

/ GtkSignalListItemFactory::setup.

```foundation
fn OnSetup(self, $handler fn(ListItem) void) Subscription
```

###### `OnTeardown`

/ GtkSignalListItemFactory::teardown.

```foundation
fn OnTeardown(self, $handler fn(ListItem) void) Subscription
```

###### `OnUnbind`

/ GtkSignalListItemFactory::unbind.

```foundation
fn OnUnbind(self, $handler fn(ListItem) void) Subscription
```

#### `SimpleAction`

/ GSimpleAction.

```foundation
struct SimpleAction
```

##### Methods

###### `Activate`

/ g_action_activate.

```foundation
fn Activate(self, parameter Option<Variant>) void
```

###### `ChangeState`

/ g_action_change_state.

```foundation
fn ChangeState(self, value Variant) void
```

###### `GetEnabled`

/ g_action_get_enabled.

```foundation
fn GetEnabled(self) bool
```

###### `GetName`

/ g_action_get_name.

```foundation
fn GetName(self) String
```

###### `GetParameterType`

/ g_action_get_parameter_type.

```foundation
fn GetParameterType(self) Option<String>
```

###### `GetState`

/ g_action_get_state.

```foundation
fn GetState(self) Option<Variant>
```

###### `GetStateHint`

/ g_action_get_state_hint.

```foundation
fn GetStateHint(self) Option<Variant>
```

###### `GetStateType`

/ g_action_get_state_type.

```foundation
fn GetStateType(self) Option<String>
```

###### `Handle`

```foundation
fn Handle(self) WidgetId
```

###### `OnActivate`

/ GSimpleAction::activate.

```foundation
fn OnActivate(self, $handler fn(Option<Variant>) void) Subscription
```

###### `OnChangeState`

/ GSimpleAction::change-state, with the requested state.

```foundation
fn OnChangeState(self, $handler fn(Option<Variant>) void) Subscription
```

###### `OnEnabledNotify`

/ notify::enabled.

```foundation
fn OnEnabledNotify(self, $handler fn() void) Subscription
```

###### `OnStateNotify`

/ notify::state.

```foundation
fn OnStateNotify(self, $handler fn() void) Subscription
```

###### `SetEnabled`

/ g_simple_action_set_enabled.

```foundation
fn SetEnabled(self, enabled bool) void
```

###### `SetState`

/ g_simple_action_set_state.

```foundation
fn SetState(self, value Variant) void
```

###### `SetStateHint`

/ g_simple_action_set_state_hint.

```foundation
fn SetStateHint(self, hint Option<Variant>) void
```

#### `SingleSelection`

/ GtkSingleSelection.

```foundation
struct SingleSelection
```

Implements: `IsSelectionModel`.

##### Methods

###### `GetAutoselect`

```foundation
fn GetAutoselect(self) bool
```

###### `GetCanUnselect`

```foundation
fn GetCanUnselect(self) bool
```

###### `GetModel`

```foundation
fn GetModel(self) Option<ListModel>
```

###### `GetSelected`

```foundation
fn GetSelected(self) u32
```

###### `GetSelectedItem`

/ gtk_single_selection_get_selected_item.

```foundation
fn GetSelectedItem(self) Option<ModelItem>
```

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

###### `OnSelectedNotify`

/ notify::selected and notify::selected-item.

```foundation
fn OnSelectedNotify(self, $handler fn() void) Subscription
```

###### `SetAutoselect`

/ gtk_single_selection_set_autoselect.

```foundation
fn SetAutoselect(self, autoselect bool) void
```

###### `SetCanUnselect`

/ gtk_single_selection_set_can_unselect.

```foundation
fn SetCanUnselect(self, canUnselect bool) void
```

###### `SetModel`

/ gtk_single_selection_set_model.

```foundation
fn SetModel(self, model IsListModel) void
```

###### `SetSelected`

/ gtk_single_selection_set_selected.

```foundation
fn SetSelected(self, position u32) void
```

###### `UnsetModel`

```foundation
fn UnsetModel(self) void
```

#### `SizeGroup`

/ GtkSizeGroup: widgets that ask for the same size. Copies name the same group.

```foundation
struct SizeGroup
```

##### Methods

###### `AddWidget`

/ gtk_size_group_add_widget.

```foundation
fn AddWidget(self, widget Widget) void
```

###### `Release`

/ Gives the group back and lets go of the widgets still in it.

```foundation
fn Release(self) void
```

###### `RemoveWidget`

/ gtk_size_group_remove_widget.

```foundation
fn RemoveWidget(self, widget Widget) void
```

#### `Snapshot`

/ A GtkSnapshot handed to a custom widget's draw callback. Coordinates are in the widget's content box; the calls
/ are recorded and become render nodes when the window's frame is built.

```foundation
struct Snapshot
```

##### Methods

###### `AppendBorder`

/ gtk_snapshot_append_border with one radius: widths and colors top, right, bottom, left.

```foundation
fn AppendBorder(self, x f64, y f64, width f64, height f64, radius f64, widths [4]f64, colors [4]Rgba) void
```

###### `AppendCairo`

/ gtk_snapshot_append_cairo: draw paints, in snapshot coordinates, a surface covering x, y, width, height
/ at the window's scale; the node keeps the result as its texture.

```foundation
fn AppendCairo(self, x f64, y f64, width f64, height f64, draw fn(Canvas) void) void
```

###### `AppendChild`

/ gtk_widget_snapshot_child.

```foundation
fn AppendChild(self, child Widget) void
```

###### `AppendChildren`

/ gtk_widget_snapshot_child for every child, in order.

```foundation
fn AppendChildren(self) void
```

###### `AppendColor`

/ gtk_snapshot_append_color.

```foundation
fn AppendColor(self, color Rgba, x f64, y f64, width f64, height f64) void
```

###### `AppendConicGradient`

/ gtk_snapshot_append_conic_gradient: rotation in degrees clockwise from the top.

```foundation
fn AppendConicGradient(self, x f64, y f64, width f64, height f64, centerX f64, centerY f64, angle f64, stops Vec<GradientStop>) void
```

###### `AppendFill`

/ gtk_snapshot_append_fill: the path filled with color, rasterized over its bounds.

```foundation
fn AppendFill(self, path Path, rule FillRule, color Rgba) void
```

###### `AppendGlass`

/ sit_snapshot_append_glass inside the custom widget snapshot.

```foundation
fn AppendGlass(self, x f64, y f64, width f64, height f64, radius f64, glass Glass) void
```

###### `AppendInsetShadow`

/ gtk_snapshot_append_inset_shadow.

```foundation
fn AppendInsetShadow(self, x f64, y f64, width f64, height f64, radius f64, color Rgba, dx f64, dy f64, spread f64, blur f64) void
```

###### `AppendLinearGradient`

/ gtk_snapshot_append_linear_gradient.

```foundation
fn AppendLinearGradient(self, x f64, y f64, width f64, height f64, fromX f64, fromY f64, toX f64, toY f64, stops Vec<GradientStop>) void
```

###### `AppendOutsetShadow`

/ gtk_snapshot_append_outset_shadow.

```foundation
fn AppendOutsetShadow(self, x f64, y f64, width f64, height f64, radius f64, color Rgba, dx f64, dy f64, spread f64, blur f64) void
```

###### `AppendPaintable`

/ gdk_paintable_snapshot at the origin.

```foundation
fn AppendPaintable(self, paintable IsPaintable, width f64, height f64) void
```

###### `AppendRadialGradient`

/ gtk_snapshot_append_radial_gradient.

```foundation
fn AppendRadialGradient(self, x f64, y f64, width f64, height f64, centerX f64, centerY f64, radiusX f64, radiusY f64, start f64, end f64, stops Vec<GradientStop>) void
```

###### `AppendRepeatingLinearGradient`

/ gtk_snapshot_append_repeating_linear_gradient.

```foundation
fn AppendRepeatingLinearGradient(self, x f64, y f64, width f64, height f64, fromX f64, fromY f64, toX f64, toY f64, stops Vec<GradientStop>) void
```

###### `AppendRepeatingRadialGradient`

/ gtk_snapshot_append_repeating_radial_gradient.

```foundation
fn AppendRepeatingRadialGradient(self, x f64, y f64, width f64, height f64, centerX f64, centerY f64, radiusX f64, radiusY f64, start f64, end f64, stops Vec<GradientStop>) void
```

###### `AppendScaledTexture`

/ gtk_snapshot_append_scaled_texture.

```foundation
fn AppendScaledTexture(self, texture Texture, filter CanvasFilter, x f64, y f64, width f64, height f64) void
```

###### `AppendStroke`

/ gtk_snapshot_append_stroke: the path stroked with color, rasterized over its stroke bounds.

```foundation
fn AppendStroke(self, path Path, stroke Stroke, color Rgba) void
```

###### `AppendTextGrid`

/ Draws one line of text with every character advance pixels after the one before, as terminals and tables of
/ codes do; an advance of zero keeps the advances of the font. The text starts at x and stands on baseline.

```foundation
fn AppendTextGrid(self, value String, font FontDescription, advance f64, color Rgba, x f64, baseline f64) void
```

###### `Pop`

/ gtk_snapshot_pop.

```foundation
fn Pop(self) void
```

###### `PushBlur`

/ gtk_snapshot_push_blur.

```foundation
fn PushBlur(self, radius f64) void
```

###### `PushClip`

/ gtk_snapshot_push_clip.

```foundation
fn PushClip(self, x f64, y f64, width f64, height f64) void
```

###### `PushColorMatrix`

/ gtk_snapshot_push_color_matrix: matrix in graphene's row order, offset added after it.

```foundation
fn PushColorMatrix(self, matrix [16]f64, offset [4]f64) void
```

###### `PushMask`

/ gtk_snapshot_push_mask: the first Pop ends the mask, the second ends the source.

```foundation
fn PushMask(self, mode MaskMode) void
```

###### `PushOpacity`

/ gtk_snapshot_push_opacity.

```foundation
fn PushOpacity(self, opacity f64) void
```

###### `PushRoundedClip`

/ gtk_snapshot_push_rounded_clip with one radius on every corner.

```foundation
fn PushRoundedClip(self, x f64, y f64, width f64, height f64, radius f64) void
```

###### `PushRoundedClipCorners`

/ gtk_snapshot_push_rounded_clip: corner radii top-left, top-right, bottom-right, bottom-left.

```foundation
fn PushRoundedClipCorners(self, x f64, y f64, width f64, height f64, widths [4]f64, heights [4]f64) void
```

###### `Restore`

/ gtk_snapshot_restore.

```foundation
fn Restore(self) void
```

###### `Rotate`

/ gtk_snapshot_rotate: degrees clockwise.

```foundation
fn Rotate(self, degrees f64) void
```

###### `Save`

/ gtk_snapshot_save.

```foundation
fn Save(self) void
```

###### `Scale`

/ gtk_snapshot_scale.

```foundation
fn Scale(self, x f64, y f64) void
```

###### `ToNode`

/ gtk_snapshot_to_node; seals a standalone snapshot.

```foundation
fn ToNode(self) Option<own RenderNode>
```

###### `ToPaintable`

/ gtk_snapshot_to_paintable; seals a standalone snapshot into a paintable of the given intrinsic size,
/ or of the size of what was drawn when a side is not positive.

```foundation
fn ToPaintable(self, width f64, height f64) Paintable
```

###### `Translate`

/ gtk_snapshot_translate.

```foundation
fn Translate(self, x f64, y f64) void
```

###### `Unowned`

/ A handle to the same snapshot that does not own its recording, for wrappers that keep it past one call.

```foundation
fn Unowned(self) Snapshot
```

#### `SortListModel`

/ GtkSortListModel.

```foundation
struct SortListModel
```

Implements: `IsListModel`.

##### Methods

###### `GetModel`

```foundation
fn GetModel(self) Option<ListModel>
```

###### `GetSorter`

```foundation
fn GetSorter(self) Option<Sorter>
```

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

###### `SetModel`

/ gtk_sort_list_model_set_model.

```foundation
fn SetModel(self, model IsListModel) void
```

###### `SetSorter`

/ gtk_sort_list_model_set_sorter.

```foundation
fn SetSorter(self, sorter IsSorter) void
```

###### `UnsetSorter`

```foundation
fn UnsetSorter(self) void
```

#### `Sorter`

/ A GtkSorter.

```foundation
struct Sorter
```

Implements: `IsSorter`.

##### Methods

###### `SorterHandle`

```foundation
fn SorterHandle(self) WidgetId
```

#### `SpinButton`

/ GtkSpinButton: a numeric entry with step buttons, driven by an adjustment.

```foundation
struct SpinButton
```

Implements: `Widget`, `Editable`.

##### Methods

###### `Configure`

/ gtk_spin_button_configure.

```foundation
fn Configure(self, adjustment Adjustment, climbRate f64, digits u32) void
```

###### `GetActivatesDefault`

```foundation
fn GetActivatesDefault(self) bool
```

###### `GetAdjustment`

```foundation
fn GetAdjustment(self) Adjustment
```

###### `GetClimbRate`

```foundation
fn GetClimbRate(self) f64
```

###### `GetDigits`

```foundation
fn GetDigits(self) u32
```

###### `GetIncrements`

```foundation
fn GetIncrements(self) SpinButtonGetIncrementsResult
```

###### `GetNumeric`

```foundation
fn GetNumeric(self) bool
```

###### `GetOrientation`

```foundation
fn GetOrientation(self) Orientation
```

###### `GetRange`

```foundation
fn GetRange(self) SpinButtonGetRangeResult
```

###### `GetSnapToTicks`

```foundation
fn GetSnapToTicks(self) bool
```

###### `GetTextWidget`

/ gtk_spin_button_get_text_widget.

```foundation
fn GetTextWidget(self) Text
```

###### `GetUpdatePolicy`

```foundation
fn GetUpdatePolicy(self) SpinButtonUpdatePolicy
```

###### `GetValue`

```foundation
fn GetValue(self) f64
```

###### `GetValueAsInt`

/ gtk_spin_button_get_value_as_int.

```foundation
fn GetValueAsInt(self) i32
```

###### `GetWrap`

```foundation
fn GetWrap(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `OnChangeValue`

/ ::change-value: a keybinding asks to move the value.

```foundation
fn OnChangeValue(self, $handler fn(ScrollType) void) Subscription
```

###### `OnOutput`

/ ::output: a handler that shows the value itself returns true.

```foundation
fn OnOutput(self, $handler fn() bool) Subscription
```

###### `OnValueChanged`

/ ::value-changed.

```foundation
fn OnValueChanged(self, $handler fn() void) Subscription
```

###### `OnWrapped`

/ ::wrapped.

```foundation
fn OnWrapped(self, $handler fn() void) Subscription
```

###### `SetActivatesDefault`

```foundation
fn SetActivatesDefault(self, activatesDefault bool) void
```

###### `SetAdjustment`

```foundation
fn SetAdjustment(self, adjustment Adjustment) void
```

###### `SetClimbRate`

```foundation
fn SetClimbRate(self, climbRate f64) void
```

###### `SetDigits`

```foundation
fn SetDigits(self, digits u32) void
```

###### `SetIncrements`

/ gtk_spin_button_set_increments.

```foundation
fn SetIncrements(self, step f64, page f64) void
```

###### `SetNumeric`

```foundation
fn SetNumeric(self, numeric bool) void
```

###### `SetOrientation`

```foundation
fn SetOrientation(self, orientation Orientation) void
```

###### `SetRange`

/ gtk_spin_button_set_range.

```foundation
fn SetRange(self, min f64, max f64) void
```

###### `SetSnapToTicks`

/ gtk_spin_button_set_snap_to_ticks.

```foundation
fn SetSnapToTicks(self, snapToTicks bool) void
```

###### `SetUpdatePolicy`

```foundation
fn SetUpdatePolicy(self, policy SpinButtonUpdatePolicy) void
```

###### `SetValue`

```foundation
fn SetValue(self, valueValue f64) void
```

###### `SetWrap`

/ gtk_spin_button_set_wrap.

```foundation
fn SetWrap(self, wrap bool) void
```

###### `Spin`

```foundation
fn Spin(self, direction SpinType, increment f64) void
```

###### `Update`

```foundation
fn Update(self) void
```

#### `SpinButtonGetIncrementsResult`

/ The increments gtk_spin_button_get_increments returns.

```foundation
struct SpinButtonGetIncrementsResult
```

Fields:

- `Step f64`
- `Page f64`

#### `SpinButtonGetRangeResult`

/ The bounds gtk_spin_button_get_range returns.

```foundation
struct SpinButtonGetRangeResult
```

Fields:

- `Min f64`
- `Max f64`

#### `Spinner`

/ GtkSpinner.

```foundation
struct Spinner
```

Implements: `Widget`, `IsSpinner`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `Stack`

/ SitStack: shows one of its children at a time, with an animated transition between them.

```foundation
struct Stack
```

Implements: `Widget`.

##### Methods

###### `AddChild`

```foundation
fn AddChild(self, child Widget) StackPage
```

###### `AddNamed`

```foundation
fn AddNamed(self, child Widget, name String) StackPage
```

###### `AddTitled`

```foundation
fn AddTitled(self, child Widget, name String, title String) StackPage
```

###### `GetChildByName`

```foundation
fn GetChildByName(self, name String) Option<WidgetRef>
```

###### `GetHhomogeneous`

```foundation
fn GetHhomogeneous(self) bool
```

###### `GetInterpolateSize`

```foundation
fn GetInterpolateSize(self) bool
```

###### `GetPage`

```foundation
fn GetPage(self, child Widget) StackPage
```

###### `GetPageAt`

```foundation
fn GetPageAt(self, index u32) Option<StackPage>
```

###### `GetPageCount`

```foundation
fn GetPageCount(self) u32
```

###### `GetPages`

/ gtk_stack_get_pages: the live page list and its visible-child selection.

```foundation
fn GetPages(self) StackPagesModel
```

###### `GetTransitionDuration`

```foundation
fn GetTransitionDuration(self) u32
```

###### `GetTransitionRunning`

```foundation
fn GetTransitionRunning(self) bool
```

###### `GetTransitionType`

```foundation
fn GetTransitionType(self) StackTransitionType
```

###### `GetVhomogeneous`

```foundation
fn GetVhomogeneous(self) bool
```

###### `GetVisibleChild`

```foundation
fn GetVisibleChild(self) Option<WidgetRef>
```

###### `GetVisibleChildName`

```foundation
fn GetVisibleChildName(self) String
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnPagesChanged`

/ The pages model changed: a page was added or removed.

```foundation
fn OnPagesChanged(self, $handler fn() void) Subscription
```

###### `OnTransitionRunning`

/ notify::transition-running.

```foundation
fn OnTransitionRunning(self, $handler fn() void) Subscription
```

###### `OnVisibleChild`

/ notify::visible-child.

```foundation
fn OnVisibleChild(self, $handler fn() void) Subscription
```

###### `OnVisibleChildName`

/ notify::visible-child-name.

```foundation
fn OnVisibleChildName(self, $handler fn() void) Subscription
```

###### `Remove`

/ gtk_stack_remove.

```foundation
fn Remove(self, child Widget) void
```

###### `SetHhomogeneous`

```foundation
fn SetHhomogeneous(self, hhomogeneous bool) void
```

###### `SetInterpolateSize`

/ gtk_stack_set_interpolate_size; on by default, so a stack sized by its page moves smoothly between sizes.

```foundation
fn SetInterpolateSize(self, interpolateSize bool) void
```

###### `SetTransitionDuration`

```foundation
fn SetTransitionDuration(self, duration u32) void
```

###### `SetTransitionType`

```foundation
fn SetTransitionType(self, transition StackTransitionType) void
```

###### `SetVhomogeneous`

```foundation
fn SetVhomogeneous(self, vhomogeneous bool) void
```

###### `SetVisibleChild`

/ gtk_stack_set_visible_child: a hidden child is not shown.

```foundation
fn SetVisibleChild(self, child Widget) void
```

###### `SetVisibleChildFull`

/ gtk_stack_set_visible_child_full.

```foundation
fn SetVisibleChildFull(self, name String, transition StackTransitionType) void
```

###### `SetVisibleChildName`

```foundation
fn SetVisibleChildName(self, name String) void
```

#### `StackPage`

/ SitStackPage: the page a child of a stack has, with the name and title switchers show.

```foundation
struct StackPage
```

##### Methods

###### `GetChild`

```foundation
fn GetChild(self) WidgetRef
```

###### `GetIconName`

```foundation
fn GetIconName(self) String
```

###### `GetName`

```foundation
fn GetName(self) String
```

###### `GetNeedsAttention`

```foundation
fn GetNeedsAttention(self) bool
```

###### `GetTitle`

```foundation
fn GetTitle(self) String
```

###### `GetUseUnderline`

```foundation
fn GetUseUnderline(self) bool
```

###### `GetVisible`

```foundation
fn GetVisible(self) bool
```

###### `OnChanged`

/ Any property of the page changed.

```foundation
fn OnChanged(self, $handler fn() void) Subscription
```

###### `SetIconName`

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetName`

```foundation
fn SetName(self, name String) void
```

###### `SetNeedsAttention`

```foundation
fn SetNeedsAttention(self, needsAttention bool) void
```

###### `SetTitle`

/ gtk_stack_page_set_title: the title is also the accessible label of the page.

```foundation
fn SetTitle(self, title String) void
```

###### `SetUseUnderline`

```foundation
fn SetUseUnderline(self, useUnderline bool) void
```

###### `SetVisible`

/ gtk_stack_page_set_visible.

```foundation
fn SetVisible(self, visible bool) void
```

#### `StackPagesModel`

/ The live GtkStackPages list and selection model.

```foundation
struct StackPagesModel
```

Implements: `IsSelectionModel`.

##### Methods

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

#### `StackSwitcher`

/ GtkStackSwitcher: one toggle button per page of a stack, selecting the visible child.

```foundation
struct StackSwitcher
```

Implements: `Widget`, `Orientable`, `IsStackSwitcher`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `StringFilter`

/ GtkStringFilter.

```foundation
struct StringFilter
```

Implements: `IsFilter`.

##### Methods

###### `AsFilter`

```foundation
fn AsFilter(self) Filter
```

###### `FilterHandle`

```foundation
fn FilterHandle(self) WidgetId
```

###### `GetIgnoreCase`

```foundation
fn GetIgnoreCase(self) bool
```

###### `GetMatchMode`

```foundation
fn GetMatchMode(self) StringFilterMatchMode
```

###### `GetSearch`

```foundation
fn GetSearch(self) String
```

###### `SetExpression`

/ gtk_string_filter_set_expression with a closure expression.

```foundation
fn SetExpression(self, $expression fn(ModelItem) String) void
```

###### `SetIgnoreCase`

/ gtk_string_filter_set_ignore_case.

```foundation
fn SetIgnoreCase(self, ignoreCase bool) void
```

###### `SetItemStringExpression`

/ gtk_string_filter_set_expression with the string of a GtkStringObject item.

```foundation
fn SetItemStringExpression(self) void
```

###### `SetMatchMode`

/ gtk_string_filter_set_match_mode.

```foundation
fn SetMatchMode(self, mode StringFilterMatchMode) void
```

###### `SetSearch`

/ gtk_string_filter_set_search.

```foundation
fn SetSearch(self, search String) void
```

###### `UnsetExpression`

/ gtk_string_filter_set_expression with NULL.

```foundation
fn UnsetExpression(self) void
```

#### `StringList`

/ GtkStringList: a list model of strings.

```foundation
struct StringList
```

Implements: `IsListModel`.

##### Methods

###### `Append`

/ gtk_string_list_append.

```foundation
fn Append(self, string String) void
```

###### `Find`

/ gtk_string_list_find: GTK_INVALID_LIST_POSITION when absent.

```foundation
fn Find(self, string String) u32
```

###### `GetString`

/ gtk_string_list_get_string: empty past the end, where GTK returns NULL.

```foundation
fn GetString(self, position u32) String
```

###### `GetStringObject`

/ The GtkStringObject at position.

```foundation
fn GetStringObject(self, position u32) Option<StringObject>
```

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

###### `Remove`

/ gtk_string_list_remove.

```foundation
fn Remove(self, position u32) void
```

###### `Splice`

/ gtk_string_list_splice.

```foundation
fn Splice(self, position u32, nRemovals u32, additions [String]) void
```

###### `Take`

/ gtk_string_list_take.

```foundation
fn Take(self, string String) void
```

#### `StringObject`

/ GtkStringObject: the item a GtkStringList holds.

```foundation
struct StringObject
```

##### Methods

###### `GetString`

/ gtk_string_object_get_string.

```foundation
fn GetString(self) String
```

#### `Stroke`

/ GskStroke.

```foundation
struct Stroke
```

Fields:

- `LineWidth f64`
- `LineCap LineCap`
- `LineJoin LineJoin`
- `MiterLimit f64`

##### Methods

###### `SetDash`

/ gsk_stroke_set_dash: the lengths of the dashes and of the gaps between them, in turn; none draws a plain line.

```foundation
fn SetDash(&self, dashes [f64]) void
```

###### `SetDashOffset`

/ gsk_stroke_set_dash_offset.

```foundation
fn SetDashOffset(&self, offset f64) void
```

###### `SetLineCap`

/ gsk_stroke_set_line_cap.

```foundation
fn SetLineCap(&self, cap LineCap) void
```

###### `SetLineJoin`

/ gsk_stroke_set_line_join.

```foundation
fn SetLineJoin(&self, join LineJoin) void
```

###### `SetMiterLimit`

/ gsk_stroke_set_miter_limit.

```foundation
fn SetMiterLimit(&self, limit f64) void
```

#### `Subscription`

/ Detaches an event handler before its widget is destroyed.

```foundation
struct Subscription
```

##### Methods

###### `Cancel`

```foundation
fn Cancel(self) void
```

#### `Surface`

/ GdkSurface: the surface of a realized native widget.

```foundation
struct Surface
```

##### Methods

###### `AsToplevel`

/ GDK_IS_TOPLEVEL: the surface of a window is a toplevel, the one of a popover is a popup.

```foundation
fn AsToplevel(self) Option<Toplevel>
```

###### `GetDevicePosition`

/ gdk_surface_get_device_position: where the pointer is over the surface and the modifier and
/ button mask; None while it is over another surface.

```foundation
fn GetDevicePosition(self, device Device) Option<SurfaceDevicePosition>
```

###### `GetDisplay`

/ gdk_surface_get_display.

```foundation
fn GetDisplay(self) Display
```

###### `GetFrameClock`

/ gdk_surface_get_frame_clock.

```foundation
fn GetFrameClock(self) Option<FrameClock>
```

###### `GetHeight`

/ gdk_surface_get_height.

```foundation
fn GetHeight(self) i32
```

###### `GetMapped`

/ gdk_surface_get_mapped.

```foundation
fn GetMapped(self) bool
```

###### `GetScale`

/ gdk_surface_get_scale.

```foundation
fn GetScale(self) f64
```

###### `GetScaleFactor`

/ gdk_surface_get_scale_factor: the scale rounded up to a whole number.

```foundation
fn GetScaleFactor(self) i32
```

###### `GetWidth`

/ gdk_surface_get_width: the surface, shadow included, in application pixels.

```foundation
fn GetWidth(self) i32
```

###### `OnEnterMonitor`

/ GdkSurface::enter-monitor.

```foundation
fn OnEnterMonitor(self, $handler fn(Monitor) void) Subscription
```

###### `OnLeaveMonitor`

/ GdkSurface::leave-monitor.

```foundation
fn OnLeaveMonitor(self, $handler fn(Monitor) void) Subscription
```

###### `Same`

/ Whether two handles are the same surface.

```foundation
fn Same(self, other Surface) bool
```

###### `SetInputRegion`

/ gdk_surface_set_input_region: only the region, in surface coordinates, takes pointer and
/ touch input; an empty region lets every event through to the surfaces below.

```foundation
fn SetInputRegion(self, &region Region) void
```

###### `UnsetInputRegion`

/ gdk_surface_set_input_region with NULL: the whole surface takes input again.

```foundation
fn UnsetInputRegion(self) void
```

#### `SurfaceDevicePosition`

/ The result of gdk_surface_get_device_position.

```foundation
struct SurfaceDevicePosition
```

Fields:

- `X f64`
- `Y f64`
- `Mask u32`

#### `SvgDimensions`

/ What rsvg_handle_get_intrinsic_dimensions tells about the size of a document.

```foundation
struct SvgDimensions
```

Fields:

- `Width Option<SvgLength>`
- `Height Option<SvgLength>`
- `ViewBox Option<[4]f64>`

#### `SvgLength`

/ A length of an SVG document: a number and its unit, "" for user units and "%" for a share.

```foundation
struct SvgLength
```

Fields:

- `Value f64`
- `Unit String`

#### `SvgPicture`

/ A parsed SVG document that is drawn on canvases as paths, text and images.

```foundation
struct SvgPicture
```

##### Methods

###### `Dimensions`

/ The size attributes of the root as they are written.

```foundation
fn Dimensions(&self) SvgDimensions
```

###### `DrawTo`

/ rsvg_handle_render_document: draws the whole document fitted into a rectangle.

```foundation
fn DrawTo(&self, canvas Canvas, x f64, y f64, width f64, height f64) void
```

#### `Switch`

/ SitSwitch: a two-state control with a handle that slides or is clicked across.

```foundation
struct Switch
```

Implements: `Widget`, `IsActionable`.

##### Methods

###### `GetActive`

```foundation
fn GetActive(self) bool
```

###### `GetState`

```foundation
fn GetState(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `OnActive`

/ notify::active.

```foundation
fn OnActive(self, $handler fn() void) Subscription
```

###### `OnState`

/ notify::state.

```foundation
fn OnState(self, $handler fn() void) Subscription
```

###### `OnStateSet`

/ ::state-set: a handler returning true keeps the default handler from setting the state.

```foundation
fn OnStateSet(self, $handler fn(bool) bool) Subscription
```

###### `SetActive`

```foundation
fn SetActive(self, isActive bool) void
```

###### `SetHandleSlides`

/ Whether a click slides the handle across before the switch flips. Turn it off when something else moves the handle.

```foundation
fn SetHandleSlides(self, slides bool) void
```

###### `SetState`

```foundation
fn SetState(self, value bool) void
```

#### `Text`

/ GtkText: a single line of editable text, the delegate of GtkEntry, GtkSearchEntry, GtkPasswordEntry and GtkSpinButton.

```foundation
struct Text
```

Implements: `Widget`, `Editable`.

##### Methods

###### `GetActivatesDefault`

```foundation
fn GetActivatesDefault(self) bool
```

###### `GetAttributes`

/ gtk_text_get_attributes.

```foundation
fn GetAttributes(self) Option<AttrList>
```

###### `GetAttributesIdentity`

```foundation
fn GetAttributesIdentity(self) u64
```

###### `GetBuffer`

```foundation
fn GetBuffer(self) EntryBuffer
```

###### `GetEnableEmojiCompletion`

```foundation
fn GetEnableEmojiCompletion(self) bool
```

###### `GetExtraMenu`

/ gtk_text_get_extra_menu.

```foundation
fn GetExtraMenu(self) Option<MenuModel>
```

###### `GetInputHints`

```foundation
fn GetInputHints(self) u32
```

###### `GetInputPurpose`

```foundation
fn GetInputPurpose(self) InputPurpose
```

###### `GetInvisibleChar`

```foundation
fn GetInvisibleChar(self) u32
```

###### `GetMaxLength`

```foundation
fn GetMaxLength(self) i32
```

###### `GetOverwriteMode`

```foundation
fn GetOverwriteMode(self) bool
```

###### `GetPlaceholderText`

```foundation
fn GetPlaceholderText(self) String
```

###### `GetPropagateTextWidth`

```foundation
fn GetPropagateTextWidth(self) bool
```

###### `GetTextLength`

```foundation
fn GetTextLength(self) u16
```

###### `GetTruncateMultiline`

```foundation
fn GetTruncateMultiline(self) bool
```

###### `GetVisibility`

```foundation
fn GetVisibility(self) bool
```

###### `GrabFocusWithoutSelecting`

```foundation
fn GrabFocusWithoutSelecting(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `OnPreeditChanged`

/ ::preedit-changed.

```foundation
fn OnPreeditChanged(self, $handler fn(String) void) Subscription
```

###### `RestoreHistory`

```foundation
fn RestoreHistory(self, history Variant) bool
```

###### `SaveHistory`

```foundation
fn SaveHistory(self) Option<Variant>
```

###### `SetActivatesDefault`

```foundation
fn SetActivatesDefault(self, activates bool) void
```

###### `SetAttributes`

/ gtk_text_set_attributes.

```foundation
fn SetAttributes(self, &attributes AttrList) void
```

###### `SetBuffer`

```foundation
fn SetBuffer(self, buffer EntryBuffer) void
```

###### `SetEnableEmojiCompletion`

```foundation
fn SetEnableEmojiCompletion(self, enableEmojiCompletion bool) void
```

###### `SetExtraMenu`

/ gtk_text_set_extra_menu.

```foundation
fn SetExtraMenu(self, model IsMenuModel) void
```

###### `SetInputHints`

```foundation
fn SetInputHints(self, hints u32) void
```

###### `SetInputPurpose`

```foundation
fn SetInputPurpose(self, purpose InputPurpose) void
```

###### `SetInvisibleChar`

```foundation
fn SetInvisibleChar(self, ch u32) void
```

###### `SetMaxLength`

```foundation
fn SetMaxLength(self, length i32) void
```

###### `SetOverwriteMode`

```foundation
fn SetOverwriteMode(self, overwrite bool) void
```

###### `SetPlaceholderText`

```foundation
fn SetPlaceholderText(self, textValue String) void
```

###### `SetPropagateTextWidth`

```foundation
fn SetPropagateTextWidth(self, propagateTextWidth bool) void
```

###### `SetTruncateMultiline`

```foundation
fn SetTruncateMultiline(self, truncateMultiline bool) void
```

###### `SetVisibility`

```foundation
fn SetVisibility(self, visible bool) void
```

###### `UnsetAttributes`

/ gtk_text_set_attributes with a null list.

```foundation
fn UnsetAttributes(self) void
```

###### `UnsetExtraMenu`

/ gtk_text_set_extra_menu (self.handle(), NULL).

```foundation
fn UnsetExtraMenu(self) void
```

###### `UnsetInvisibleChar`

```foundation
fn UnsetInvisibleChar(self) void
```

#### `TextAttribute`

/ A half-open UTF-8 byte range.

```foundation
struct TextAttribute
```

Fields:

- `Start u32`
- `End u32`
- `Value TextAttr`

##### Methods

###### `Copy`

/ pango_attribute_copy.

```foundation
fn Copy(self) TextAttribute
```

###### `CopyValue`

/ The value alone, for an attribute over another range.

```foundation
fn CopyValue(self) TextAttr
```

###### `Kind`

```foundation
fn Kind(self) String
```

#### `TextBuffer`

/ GtkTextBuffer.

```foundation
struct TextBuffer
```

##### Methods

###### `AddCommitNotify`

/ gtk_text_buffer_add_commit_notify.

```foundation
fn AddCommitNotify(self, flags u32, $commitNotify fn(TextBuffer, u32, u32, u32) void) u32
```

###### `AddSelectionClipboard`

```foundation
fn AddSelectionClipboard(self, clipboard Clipboard) void
```

###### `BeginIrreversibleAction`

```foundation
fn BeginIrreversibleAction(self) void
```

###### `BeginUserAction`

```foundation
fn BeginUserAction(self) void
```

###### `CopyClipboard`

```foundation
fn CopyClipboard(self, clipboard Clipboard) void
```

###### `CreateTag`

/ gtk_text_buffer_create_tag: a tag added to the buffer's table, without a name when it is empty.

```foundation
fn CreateTag(self, name String) TextTag
```

###### `CutClipboard`

/ gtk_text_buffer_cut_clipboard.

```foundation
fn CutClipboard(self, clipboard Clipboard, defaultEditable bool) void
```

###### `DeleteMark`

```foundation
fn DeleteMark(self, mark TextMark) void
```

###### `DeleteMarkByName`

```foundation
fn DeleteMarkByName(self, name String) void
```

###### `DeleteSelection`

```foundation
fn DeleteSelection(self, interactive bool, defaultEditable bool) bool
```

###### `EndIrreversibleAction`

```foundation
fn EndIrreversibleAction(self) void
```

###### `EndUserAction`

```foundation
fn EndUserAction(self) void
```

###### `GetCanRedo`

```foundation
fn GetCanRedo(self) bool
```

###### `GetCanUndo`

```foundation
fn GetCanUndo(self) bool
```

###### `GetCharCount`

```foundation
fn GetCharCount(self) i32
```

###### `GetEnableUndo`

```foundation
fn GetEnableUndo(self) bool
```

###### `GetHasSelection`

```foundation
fn GetHasSelection(self) bool
```

###### `GetInsert`

```foundation
fn GetInsert(self) TextMark
```

###### `GetLineCount`

```foundation
fn GetLineCount(self) i32
```

###### `GetMark`

```foundation
fn GetMark(self, name String) Option<TextMark>
```

###### `GetMaxUndoLevels`

```foundation
fn GetMaxUndoLevels(self) u32
```

###### `GetModified`

```foundation
fn GetModified(self) bool
```

###### `GetSelectionBound`

```foundation
fn GetSelectionBound(self) TextMark
```

###### `GetSelectionBounds`

```foundation
fn GetSelectionBounds(self) Option<TextBufferGetSelectionBoundsResult>
```

###### `GetSelectionContent`

/ gtk_text_buffer_get_selection_content: the selected text at this moment.

```foundation
fn GetSelectionContent(self) String
```

###### `GetTagTable`

```foundation
fn GetTagTable(self) TextTagTable
```

###### `Identity`

```foundation
fn Identity(self) u64
```

###### `InsertAtCursor`

```foundation
fn InsertAtCursor(self, textValue String, len i32) void
```

###### `InsertInteractiveAtCursor`

```foundation
fn InsertInteractiveAtCursor(self, textValue String, len i32, defaultEditable bool) bool
```

###### `OnBeginUserAction`

/ ::begin-user-action.

```foundation
fn OnBeginUserAction(self, $handler fn() void) Subscription
```

###### `OnChanged`

/ ::changed.

```foundation
fn OnChanged(self, $handler fn() void) Subscription
```

###### `OnCursorPosition`

/ notify::cursor-position: the insert mark moved or the text changed.

```foundation
fn OnCursorPosition(self, $handler fn() void) Subscription
```

###### `OnDestroy`

/ When the last reference to the buffer goes: the buffer finalizes.

```foundation
fn OnDestroy(self, $handler fn() void) Subscription
```

###### `OnEndUserAction`

/ ::end-user-action.

```foundation
fn OnEndUserAction(self, $handler fn() void) Subscription
```

###### `OnHasSelectionChanged`

/ notify::has-selection: a selection was made or is gone.

```foundation
fn OnHasSelectionChanged(self, $handler fn() void) Subscription
```

###### `OnMarkSet`

/ ::mark-set: the location and the mark.

```foundation
fn OnMarkSet(self, $handler fn(TextIter, TextMark) void) Subscription
```

###### `OnModifiedChanged`

/ ::modified-changed.

```foundation
fn OnModifiedChanged(self, $handler fn() void) Subscription
```

###### `OnPasteDone`

/ ::paste-done.

```foundation
fn OnPasteDone(self, $handler fn() void) Subscription
```

###### `OnUndoStateChanged`

/ notify::can-undo and notify::can-redo.

```foundation
fn OnUndoStateChanged(self, $handler fn() void) Subscription
```

###### `PasteClipboard`

```foundation
fn PasteClipboard(self, clipboard Clipboard, overrideLocation Option<TextIter>, defaultEditable bool) void
```

###### `Redo`

/ gtk_text_buffer_redo with the default ::redo handler.

```foundation
fn Redo(self) void
```

###### `Ref`

/ g_object_ref: the buffer stays until every holder let it go.

```foundation
fn Ref(self) TextBuffer
```

###### `RemoveCommitNotify`

```foundation
fn RemoveCommitNotify(self, commitNotifyHandler u32) void
```

###### `RemoveSelectionClipboard`

```foundation
fn RemoveSelectionClipboard(self, clipboard Clipboard) void
```

###### `RestoreHistory`

```foundation
fn RestoreHistory(self, history Variant) bool
```

###### `SaveHistory`

```foundation
fn SaveHistory(self) Option<Variant>
```

###### `SetEnableUndo`

```foundation
fn SetEnableUndo(self, enableUndo bool) void
```

###### `SetMaxUndoLevels`

```foundation
fn SetMaxUndoLevels(self, maxUndoLevels u32) void
```

###### `SetModified`

```foundation
fn SetModified(self, setting bool) void
```

###### `SetText`

```foundation
fn SetText(self, textValue String, len i32) void
```

###### `Undo`

/ gtk_text_buffer_undo with the default ::undo handler.

```foundation
fn Undo(self) void
```

###### `Unref`

/ g_object_unref: the last reference finalizes the buffer.

```foundation
fn Unref(self) void
```

#### `TextBufferGetSelectionBoundsResult`

/ The selection a buffer has: start before end.

```foundation
struct TextBufferGetSelectionBoundsResult
```

Fields:

- `Start TextIter`
- `End TextIter`

#### `TextChildAnchor`

/ A GtkTextChildAnchor: the place in a buffer where text views show child widgets.

```foundation
struct TextChildAnchor
```

Implements: `IsTextChildAnchor`.

##### Methods

###### `Anchor`

```foundation
fn Anchor(self) TextChildAnchor
```

###### `Identity`

/ Returns the number that tells this anchor from every other one.

```foundation
fn Identity(self) u64
```

#### `TextFileChoice`

/ The file and encoding of gtk_file_dialog_open_text_file_finish.

```foundation
struct TextFileChoice
```

Fields:

- `Path String`
- `Encoding Option<String>`

#### `TextFilesChoice`

/ The files and encoding of gtk_file_dialog_open_multiple_text_files_finish.

```foundation
struct TextFilesChoice
```

Fields:

- `Paths own List<String>`
- `Encoding Option<String>`

#### `TextIter`

/ GtkTextIter: a character position in a buffer.

```foundation
struct TextIter
```

#### `TextIterStep`

/ The position a move reached and whether the move succeeded.

```foundation
struct TextIterStep
```

Fields:

- `At TextIter`
- `Done bool`

#### `TextLineAt`

/ The line found at a height of a text view, with its top in buffer coordinates.

```foundation
struct TextLineAt
```

Fields:

- `At TextIter`
- `Top i32`

#### `TextLineSpan`

/ The vertical span of a line in buffer coordinates.

```foundation
struct TextLineSpan
```

Fields:

- `Y i32`
- `Height i32`

#### `TextMark`

/ GtkTextMark.

```foundation
struct TextMark
```

##### Methods

###### `GetBuffer`

```foundation
fn GetBuffer(self) Option<TextBuffer>
```

###### `GetDeleted`

```foundation
fn GetDeleted(self) bool
```

###### `GetLeftGravity`

```foundation
fn GetLeftGravity(self) bool
```

###### `GetName`

```foundation
fn GetName(self) String
```

###### `GetVisible`

```foundation
fn GetVisible(self) bool
```

###### `Identity`

/ Returns the number that tells this mark from every other one.

```foundation
fn Identity(self) u64
```

###### `SetVisible`

/ gtk_text_mark_set_visible: a visible mark draws as a cursor in the views of its buffer.

```foundation
fn SetVisible(self, setting bool) void
```

#### `TextTag`

/ GtkTextTag.

```foundation
struct TextTag
```

##### Methods

###### `Changed`

/ gtk_text_tag_changed: the table and every buffer showing the tag learn of it.

```foundation
fn Changed(self, sizeChanged bool) void
```

###### `GetBoolProperty`

/ g_object_get on a boolean property of GtkTextTag, by its GObject name.

```foundation
fn GetBoolProperty(self, name String) bool
```

###### `GetName`

```foundation
fn GetName(self) String
```

###### `GetPriority`

```foundation
fn GetPriority(self) i32
```

###### `Identity`

```foundation
fn Identity(self) u64
```

###### `SetBackground`

```foundation
fn SetBackground(self, color String) void
```

###### `SetBoolProperty`

/ g_object_set on a boolean property of GtkTextTag, by its GObject name.

```foundation
fn SetBoolProperty(self, name String, value bool) void
```

###### `SetEditable`

```foundation
fn SetEditable(self, editable bool) void
```

###### `SetFamily`

```foundation
fn SetFamily(self, family String) void
```

###### `SetForeground`

```foundation
fn SetForeground(self, color String) void
```

###### `SetInvisible`

```foundation
fn SetInvisible(self, invisible bool) void
```

###### `SetNumberProperty`

/ g_object_set on a number property of GtkTextTag, by its GObject name.

```foundation
fn SetNumberProperty(self, name String, value f64) void
```

###### `SetParagraphBackground`

```foundation
fn SetParagraphBackground(self, color String) void
```

###### `SetPriority`

/ gtk_text_tag_set_priority: the other tags of the table shift to keep priorities dense.

```foundation
fn SetPriority(self, priority i32) void
```

###### `SetRgbaProperty`

/ g_object_set on a colour property of GtkTextTag, by its GObject name with or without -rgba.

```foundation
fn SetRgbaProperty(self, name String, color Rgba) void
```

###### `SetScale`

```foundation
fn SetScale(self, scale f64) void
```

###### `SetStringProperty`

/ g_object_set on a string property of GtkTextTag, by its GObject name.

```foundation
fn SetStringProperty(self, name String, value String) void
```

###### `SetWeight`

```foundation
fn SetWeight(self, weight i32) void
```

###### `Style`

/ The properties the tag sets, as g_object_get reads them with their "-set" companions.

```foundation
fn Style(self) TextTagStyle
```

#### `TextTagStyle`

/ What a text tag changes; what it leaves alone is nothing. Sizes are in points, distances in pixels.

```foundation
struct TextTagStyle
```

Fields:

- `Foreground Option<Rgba>`
- `Background Option<Rgba>`
- `Family Option<String>`
- `Size Option<f64>`
- `Scale Option<f64>`
- `Weight Option<i32>`
- `Style Option<FontStyle>`
- `Underline Option<String>`

  / "none", "single", "double", "low" or "error".
- `Strikethrough Option<bool>`
- `Justification Option<Justification>`
- `LeftMargin Option<i32>`
- `Indent Option<i32>`
- `PixelsAboveLines Option<i32>`
- `PixelsBelowLines Option<i32>`

#### `TextTagTable`

/ GtkTextTagTable.

```foundation
struct TextTagTable
```

##### Methods

###### `Add`

/ gtk_text_tag_table_add: a named tag must be unique; the new tag gets the highest priority.

```foundation
fn Add(self, tag TextTag) bool
```

###### `Foreach`

/ gtk_text_tag_table_foreach: the named tags, then the anonymous ones.

```foundation
fn Foreach(self, $func fn(TextTag) void) void
```

###### `GetSize`

```foundation
fn GetSize(self) i32
```

###### `Lookup`

```foundation
fn Lookup(self, name String) Option<TextTag>
```

###### `OnTagAdded`

```foundation
fn OnTagAdded(self, $handler fn(TextTag) void) Subscription
```

###### `OnTagChanged`

```foundation
fn OnTagChanged(self, $handler fn(TextTag, bool) void) Subscription
```

###### `OnTagRemoved`

```foundation
fn OnTagRemoved(self, $handler fn(TextTag) void) Subscription
```

###### `Remove`

/ gtk_text_tag_table_remove: the tag leaves every buffer, the others keep dense priorities.

```foundation
fn Remove(self, tag TextTag) void
```

#### `TextView`

/ A GtkTextView.

```foundation
struct TextView
```

Implements: `Widget`, `IsTextView`.

##### Methods

###### `AddChildAtAnchor`

/ gtk_text_view_add_child_at_anchor.

```foundation
fn AddChildAtAnchor(self, child Widget, anchor IsTextChildAnchor) void
```

###### `AddOverlay`

/ gtk_text_view_add_overlay.

```foundation
fn AddOverlay(self, child Widget, xpos i32, ypos i32) void
```

###### `BufferToWindowCoords`

/ gtk_text_view_buffer_to_window_coords.

```foundation
fn BufferToWindowCoords(self, win TextWindowType, bufferX i32, bufferY i32) TextViewBufferToWindowCoordsResult
```

###### `GetAcceptsTab`

/ gtk_text_view_get_accepts_tab.

```foundation
fn GetAcceptsTab(self) bool
```

###### `GetBottomMargin`

/ gtk_text_view_get_bottom_margin.

```foundation
fn GetBottomMargin(self) i32
```

###### `GetBuffer`

/ gtk_text_view_get_buffer.

```foundation
fn GetBuffer(self) TextBuffer
```

###### `GetCursorVisible`

/ gtk_text_view_get_cursor_visible.

```foundation
fn GetCursorVisible(self) bool
```

###### `GetEditable`

/ gtk_text_view_get_editable.

```foundation
fn GetEditable(self) bool
```

###### `GetExtraMenu`

/ gtk_text_view_get_extra_menu.

```foundation
fn GetExtraMenu(self) Option<MenuModel>
```

###### `GetGutter`

/ gtk_text_view_get_gutter: the widget the gutter of win holds.

```foundation
fn GetGutter(self, win TextWindowType) Option<WidgetRef>
```

###### `GetIndent`

/ gtk_text_view_get_indent.

```foundation
fn GetIndent(self) i32
```

###### `GetInputHints`

/ gtk_text_view_get_input_hints.

```foundation
fn GetInputHints(self) u32
```

###### `GetInputPurpose`

/ gtk_text_view_get_input_purpose.

```foundation
fn GetInputPurpose(self) InputPurpose
```

###### `GetJustification`

/ gtk_text_view_get_justification.

```foundation
fn GetJustification(self) Justification
```

###### `GetLeftMargin`

/ gtk_text_view_get_left_margin.

```foundation
fn GetLeftMargin(self) i32
```

###### `GetMonospace`

/ gtk_text_view_get_monospace: whether the view has the monospace style class.

```foundation
fn GetMonospace(self) bool
```

###### `GetOverwrite`

/ gtk_text_view_get_overwrite.

```foundation
fn GetOverwrite(self) bool
```

###### `GetPixelsAboveLines`

/ gtk_text_view_get_pixels_above_lines.

```foundation
fn GetPixelsAboveLines(self) i32
```

###### `GetPixelsBelowLines`

/ gtk_text_view_get_pixels_below_lines.

```foundation
fn GetPixelsBelowLines(self) i32
```

###### `GetPixelsInsideWrap`

/ gtk_text_view_get_pixels_inside_wrap.

```foundation
fn GetPixelsInsideWrap(self) i32
```

###### `GetRightMargin`

/ gtk_text_view_get_right_margin.

```foundation
fn GetRightMargin(self) i32
```

###### `GetTopMargin`

/ gtk_text_view_get_top_margin.

```foundation
fn GetTopMargin(self) i32
```

###### `GetVisibleOffset`

/ gtk_text_view_get_visible_offset.

```foundation
fn GetVisibleOffset(self) TextViewGetVisibleOffsetResult
```

###### `GetVisibleRect`

/ gtk_text_view_get_visible_rect.

```foundation
fn GetVisibleRect(self) Rectangle
```

###### `GetWrapMode`

/ gtk_text_view_get_wrap_mode.

```foundation
fn GetWrapMode(self) WrapMode
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `ImContextFilterKeypress`

/ gtk_text_view_im_context_filter_keypress.

```foundation
fn ImContextFilterKeypress(self, event InputEvent) bool
```

###### `MoveMarkOnscreen`

/ gtk_text_view_move_mark_onscreen.

```foundation
fn MoveMarkOnscreen(self, mark TextMark) bool
```

###### `MoveOverlay`

/ gtk_text_view_move_overlay.

```foundation
fn MoveOverlay(self, child Widget, xpos i32, ypos i32) void
```

###### `OnCopyClipboard`

/ ::copy-clipboard, before the selection is copied; a handler that returns true stops the copy.

```foundation
fn OnCopyClipboard(self, $handler fn() bool) Subscription
```

###### `OnCutClipboard`

/ ::cut-clipboard, before the selection is cut; a handler that returns true stops the cut.

```foundation
fn OnCutClipboard(self, $handler fn() bool) Subscription
```

###### `OnPasteClipboard`

/ ::paste-clipboard, before the text is pasted; a handler that returns true stops the paste.

```foundation
fn OnPasteClipboard(self, $handler fn() bool) Subscription
```

###### `OnPreeditChanged`

/ GtkTextView::preedit-changed.

```foundation
fn OnPreeditChanged(self, $handler fn(String) void) Subscription
```

###### `OnSelectAll`

/ ::select-all with its select argument; a handler that returns true stops it.

```foundation
fn OnSelectAll(self, $handler fn(bool) bool) Subscription
```

###### `PlaceCursorOnscreen`

/ gtk_text_view_place_cursor_onscreen.

```foundation
fn PlaceCursorOnscreen(self) bool
```

###### `Remove`

/ gtk_text_view_remove.

```foundation
fn Remove(self, child Widget) void
```

###### `ResetCursorBlink`

/ gtk_text_view_reset_cursor_blink.

```foundation
fn ResetCursorBlink(self) void
```

###### `ResetImContext`

/ gtk_text_view_reset_im_context.

```foundation
fn ResetImContext(self) void
```

###### `ScrollMarkOnscreen`

/ gtk_text_view_scroll_mark_onscreen.

```foundation
fn ScrollMarkOnscreen(self, mark TextMark) void
```

###### `ScrollToMark`

/ gtk_text_view_scroll_to_mark.

```foundation
fn ScrollToMark(self, mark TextMark, withinMargin f64, useAlign bool, xalign f64, yalign f64) void
```

###### `SetAcceptsTab`

/ gtk_text_view_set_accepts_tab.

```foundation
fn SetAcceptsTab(self, acceptsTab bool) void
```

###### `SetBottomMargin`

/ gtk_text_view_set_bottom_margin.

```foundation
fn SetBottomMargin(self, bottomMargin i32) void
```

###### `SetBuffer`

/ gtk_text_view_set_buffer.

```foundation
fn SetBuffer(self, buffer TextBuffer) void
```

###### `SetCursorVisible`

/ gtk_text_view_set_cursor_visible.

```foundation
fn SetCursorVisible(self, setting bool) void
```

###### `SetEditable`

/ gtk_text_view_set_editable.

```foundation
fn SetEditable(self, setting bool) void
```

###### `SetExtraMenu`

/ gtk_text_view_set_extra_menu.

```foundation
fn SetExtraMenu(self, model IsMenuModel) void
```

###### `SetGutter`

/ gtk_text_view_set_gutter.

```foundation
fn SetGutter(self, win TextWindowType, widget Widget) void
```

###### `SetIndent`

/ gtk_text_view_set_indent.

```foundation
fn SetIndent(self, indent i32) void
```

###### `SetInputHints`

/ gtk_text_view_set_input_hints.

```foundation
fn SetInputHints(self, hints u32) void
```

###### `SetInputPurpose`

/ gtk_text_view_set_input_purpose.

```foundation
fn SetInputPurpose(self, purpose InputPurpose) void
```

###### `SetJustification`

/ gtk_text_view_set_justification.

```foundation
fn SetJustification(self, justification Justification) void
```

###### `SetLeftMargin`

/ gtk_text_view_set_left_margin.

```foundation
fn SetLeftMargin(self, leftMargin i32) void
```

###### `SetMonospace`

/ gtk_text_view_set_monospace.

```foundation
fn SetMonospace(self, monospace bool) void
```

###### `SetOverwrite`

/ gtk_text_view_set_overwrite.

```foundation
fn SetOverwrite(self, overwrite bool) void
```

###### `SetPixelsAboveLines`

/ gtk_text_view_set_pixels_above_lines.

```foundation
fn SetPixelsAboveLines(self, pixelsAboveLines i32) void
```

###### `SetPixelsBelowLines`

/ gtk_text_view_set_pixels_below_lines.

```foundation
fn SetPixelsBelowLines(self, pixelsBelowLines i32) void
```

###### `SetPixelsInsideWrap`

/ gtk_text_view_set_pixels_inside_wrap.

```foundation
fn SetPixelsInsideWrap(self, pixelsInsideWrap i32) void
```

###### `SetRightMargin`

/ gtk_text_view_set_right_margin.

```foundation
fn SetRightMargin(self, rightMargin i32) void
```

###### `SetTopMargin`

/ gtk_text_view_set_top_margin.

```foundation
fn SetTopMargin(self, topMargin i32) void
```

###### `SetWrapMode`

/ gtk_text_view_set_wrap_mode.

```foundation
fn SetWrapMode(self, wrapMode WrapMode) void
```

###### `UnsetBuffer`

/ gtk_text_view_set_buffer (text_view, NULL).

```foundation
fn UnsetBuffer(self) void
```

###### `UnsetExtraMenu`

/ gtk_text_view_set_extra_menu (text_view, NULL).

```foundation
fn UnsetExtraMenu(self) void
```

###### `UnsetGutter`

/ gtk_text_view_set_gutter (text_view, win, NULL).

```foundation
fn UnsetGutter(self, win TextWindowType) void
```

###### `WindowToBufferCoords`

/ gtk_text_view_window_to_buffer_coords.

```foundation
fn WindowToBufferCoords(self, win TextWindowType, windowX i32, windowY i32) TextViewWindowToBufferCoordsResult
```

#### `TextViewBufferToWindowCoordsResult`

/ The window coordinates gtk_text_view_buffer_to_window_coords returns.

```foundation
struct TextViewBufferToWindowCoordsResult
```

Fields:

- `WindowX i32`
- `WindowY i32`

#### `TextViewGetVisibleOffsetResult`

/ The scroll offsets gtk_text_view_get_visible_offset returns.

```foundation
struct TextViewGetVisibleOffsetResult
```

Fields:

- `XOffset f64`
- `YOffset f64`

#### `TextViewWindowToBufferCoordsResult`

/ The buffer coordinates gtk_text_view_window_to_buffer_coords returns.

```foundation
struct TextViewWindowToBufferCoordsResult
```

Fields:

- `BufferX i32`
- `BufferY i32`

#### `Texture`

/ GdkTexture: immutable pixels of a fixed size.

```foundation
struct Texture
```

Implements: `IsPaintable`.

##### Methods

###### `Download`

/ gdk_texture_downloader downloaded in a memory format.

```foundation
fn Download(self, format MemoryFormat) Result<DownloadedPixels, TextureError>
```

###### `GetHeight`

```foundation
fn GetHeight(self) i32
```

###### `GetWidth`

```foundation
fn GetWidth(self) i32
```

###### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

###### `SaveToPng`

/ gdk_texture_save_to_png.

```foundation
fn SaveToPng(self, filename String) bool
```

###### `SaveToPngBytes`

/ gdk_texture_save_to_png_bytes.

```foundation
fn SaveToPngBytes(self) Result<own Bytes, TextureError>
```

###### `SaveToTiff`

/ gdk_texture_save_to_tiff: no TIFF encoder is linked, so it fails as a failed write does.

```foundation
fn SaveToTiff(self, filename String) bool
```

###### `Scaled`

/ The texture drawn at another size as an 8-bit texture, as cairo paints a scaled surface; None when it
/ has no pixels or the size is empty.

```foundation
fn Scaled(self, width i32, height i32) Option<Texture>
```

###### `ToImageSurface`

/ Copies the immutable texture to a premultiplied BGRA image surface.

```foundation
fn ToImageSurface(self) Result<own ImageSurface, TextureError>
```

#### `TextureError`

/ The error a texture constructor reports.

```foundation
struct TextureError
```

Fields:

- `Message String`

#### `ToggleButton`

/ SitToggleButton: a button that stays pressed in until clicked again, alone or one of a group.

```foundation
struct ToggleButton
```

Implements: `Widget`, `IsActionable`.

##### Methods

###### `GetActive`

```foundation
fn GetActive(self) bool
```

###### `GetCanShrink`

```foundation
fn GetCanShrink(self) bool
```

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetHasFrame`

```foundation
fn GetHasFrame(self) bool
```

###### `GetIconName`

```foundation
fn GetIconName(self) String
```

###### `GetLabel`

```foundation
fn GetLabel(self) String
```

###### `GetUseUnderline`

```foundation
fn GetUseUnderline(self) bool
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `OnActivate`

/ GtkButton::activate runs after the class begins the keyboard press animation.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

###### `OnClicked`

```foundation
fn OnClicked(self, $handler fn() void) Subscription
```

###### `OnToggled`

```foundation
fn OnToggled(self, $handler fn() void) Subscription
```

###### `SetActive`

```foundation
fn SetActive(self, isActive bool) void
```

###### `SetCanShrink`

```foundation
fn SetCanShrink(self, canShrink bool) void
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `SetGroup`

```foundation
fn SetGroup(self, group ToggleButton) void
```

###### `SetHasFrame`

```foundation
fn SetHasFrame(self, hasFrame bool) void
```

###### `SetIconName`

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetLabel`

```foundation
fn SetLabel(self, value String) void
```

###### `SetUseUnderline`

```foundation
fn SetUseUnderline(self, useUnderline bool) void
```

###### `Toggled`

/ gtk_toggle_button_toggled.

```foundation
fn Toggled(self) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

###### `UnsetGroup`

```foundation
fn UnsetGroup(self) void
```

#### `Tooltip`

/ GtkTooltip as query-tooltip handlers see it.

```foundation
struct Tooltip
```

##### Methods

###### `SetCustom`

/ gtk_tooltip_set_custom: the widget replaces the image and the label; none removes it.

```foundation
fn SetCustom(self, custom Option<WidgetRef>) void
```

###### `SetIcon`

/ gtk_tooltip_set_icon; no paintable hides the image.

```foundation
fn SetIcon(self, paintable Option<Paintable>) void
```

###### `SetIconFromGicon`

/ gtk_tooltip_set_icon_from_gicon.

```foundation
fn SetIconFromGicon(self, $icon Icon) void
```

###### `SetIconFromIconName`

/ gtk_tooltip_set_icon_from_icon_name; no name hides the image.

```foundation
fn SetIconFromIconName(self, iconName Option<String>) void
```

###### `SetMarkup`

/ gtk_tooltip_set_markup; no markup hides the label.

```foundation
fn SetMarkup(self, markup Option<String>) void
```

###### `SetText`

/ gtk_tooltip_set_text; no text hides the label.

```foundation
fn SetText(self, value Option<String>) void
```

###### `SetTipArea`

/ gtk_tooltip_set_tip_area: the area of the widget the tooltip belongs to; none clears it.

```foundation
fn SetTipArea(self, rect Option<Rectangle>) void
```

###### `UnsetCustom`

```foundation
fn UnsetCustom(self) void
```

###### `UnsetIcon`

```foundation
fn UnsetIcon(self) void
```

###### `UnsetIconFromGicon`

/ gtk_tooltip_set_icon_from_gicon with no icon.

```foundation
fn UnsetIconFromGicon(self) void
```

#### `Toplevel`

/ GdkToplevel: the surface of a window.

```foundation
struct Toplevel
```

##### Methods

###### `BeginMove`

/ gdk_toplevel_begin_move.

```foundation
fn BeginMove(self, seat Seat, button u32, x f64, y f64, timestamp u32) void
```

###### `GetState`

/ gdk_toplevel_get_state: the GdkToplevelState flags.

```foundation
fn GetState(self) u32
```

###### `InhibitSystemShortcuts`

/ gdk_toplevel_inhibit_system_shortcuts: the compositor's own shortcuts reach the window.

```foundation
fn InhibitSystemShortcuts(self) void
```

###### `Minimize`

/ gdk_toplevel_minimize.

```foundation
fn Minimize(self) bool
```

###### `OnNotifyShortcutsInhibited`

/ notify::shortcuts-inhibited of the toplevel.

```foundation
fn OnNotifyShortcutsInhibited(self, $handler fn() void) Subscription
```

###### `OnNotifyState`

/ notify::state of the toplevel.

```foundation
fn OnNotifyState(self, $handler fn() void) Subscription
```

###### `RestoreSystemShortcuts`

/ gdk_toplevel_restore_system_shortcuts.

```foundation
fn RestoreSystemShortcuts(self) void
```

###### `SetApplicationId`

/ gdk_wayland_toplevel_set_application_id.

```foundation
fn SetApplicationId(self, identifier String) void
```

###### `SetTitle`

/ gdk_toplevel_set_title.

```foundation
fn SetTitle(self, title String) void
```

###### `SetTransientForExported`

/ gdk_wayland_toplevel_set_transient_for_exported: a window of another client becomes the parent.

```foundation
fn SetTransientForExported(self, handle String) bool
```

###### `ShortcutsInhibited`

/ GdkToplevel:shortcuts-inhibited: the compositor honours the request right now.

```foundation
fn ShortcutsInhibited(self) bool
```

#### `Transform`

/ GskTransform as a value: a 4x4 matrix in graphene's row-vector convention, the newest step applied first.

```foundation
struct Transform
```

##### Methods

###### `Rotate`

/ gsk_transform_rotate: degrees clockwise around the z axis.

```foundation
fn Rotate(self, degrees f64) Transform
```

###### `Scale`

/ gsk_transform_scale.

```foundation
fn Scale(self, x f64, y f64) Transform
```

###### `Translate`

/ gsk_transform_translate.

```foundation
fn Translate(self, x f64, y f64) Transform
```

###### `TranslationOf`

/ The x and y of a translation-only transform.

```foundation
fn TranslationOf(self) Option<[2]f64>
```

#### `TranslatedKey`

/ A key translated with one modifier state: keyval, consumed sit modifiers, layout and level.

```foundation
struct TranslatedKey
```

Fields:

- `Keyval u32`
- `Consumed u32`
- `Layout u32`
- `Level u32`

#### `TreeExpander`

/ GtkTreeExpander.

```foundation
struct TreeExpander
```

Implements: `Widget`.

##### Methods

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetHideExpander`

```foundation
fn GetHideExpander(self) bool
```

###### `GetIndentForDepth`

```foundation
fn GetIndentForDepth(self) bool
```

###### `GetIndentForIcon`

```foundation
fn GetIndentForIcon(self) bool
```

###### `GetItem`

```foundation
fn GetItem(self) Option<ModelItem>
```

###### `GetListRow`

```foundation
fn GetListRow(self) Option<TreeListRow>
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `SetHideExpander`

```foundation
fn SetHideExpander(self, hidden bool) void
```

###### `SetIndentForDepth`

```foundation
fn SetIndentForDepth(self, enabled bool) void
```

###### `SetIndentForIcon`

```foundation
fn SetIndentForIcon(self, enabled bool) void
```

###### `SetListRow`

```foundation
fn SetListRow(self, row Option<TreeListRow>) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

#### `TreeListModel`

/ GtkTreeListModel: the live pre-order projection of the root model and expanded children.

```foundation
struct TreeListModel
```

Implements: `IsListModel`.

##### Methods

###### `GetAutoexpand`

```foundation
fn GetAutoexpand(self) bool
```

###### `GetChildRow`

```foundation
fn GetChildRow(self, position u32) Option<TreeListRow>
```

###### `GetModel`

```foundation
fn GetModel(self) ListModel
```

###### `GetPassthrough`

```foundation
fn GetPassthrough(self) bool
```

###### `GetRow`

```foundation
fn GetRow(self, position u32) Option<TreeListRow>
```

###### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

###### `OnNotify`

```foundation
fn OnNotify(self, property String, $handler fn() void) Subscription
```

###### `SetAutoexpand`

```foundation
fn SetAutoexpand(self, enabled bool) void
```

#### `TreeListRow`

/ GtkTreeListRow: a persistent handle to an item in a tree model.

```foundation
struct TreeListRow
```

##### Methods

###### `GetChildRow`

```foundation
fn GetChildRow(self, position u32) Option<TreeListRow>
```

###### `GetChildren`

```foundation
fn GetChildren(self) Option<ListModel>
```

###### `GetDepth`

```foundation
fn GetDepth(self) u32
```

###### `GetExpanded`

```foundation
fn GetExpanded(self) bool
```

###### `GetItem`

```foundation
fn GetItem(self) ModelItem
```

###### `GetParent`

```foundation
fn GetParent(self) Option<TreeListRow>
```

###### `GetPosition`

```foundation
fn GetPosition(self) u32
```

###### `IsExpandable`

```foundation
fn IsExpandable(self) bool
```

###### `OnNotify`

```foundation
fn OnNotify(self, property String, $handler fn() void) Subscription
```

###### `SetExpanded`

```foundation
fn SetExpanded(self, enabled bool) void
```

#### `TypesetBox`

/ A rectangle in pango units.

```foundation
struct TypesetBox
```

Fields:

- `X i32`
- `Y i32`
- `Width i32`
- `Height i32`

#### `TypesetBreak`

/ PangoLogAttr as far as line breaking needs it.

```foundation
struct TypesetBreak
```

Fields:

- `LineBreak bool`
- `MandatoryBreak bool`
- `CharBreak bool`
- `CursorPosition bool`
- `White bool`
- `WordStart bool`
- `WordEnd bool`

#### `TypesetBreaks`

```foundation
struct TypesetBreaks
```

##### Methods

###### `At`

```foundation
fn At(&self, index i32) TypesetBreak
```

###### `Count`

```foundation
fn Count(&self) i32
```

#### `TypesetExtents`

/ The ink and logical rectangles of a line or of the whole text, in pango units.

```foundation
struct TypesetExtents
```

Fields:

- `Ink TypesetBox`
- `Logical TypesetBox`

#### `TypesetGlyph`

/ One glyph of a run; Cluster is the byte of the run its text starts at.

```foundation
struct TypesetGlyph
```

Fields:

- `Glyph u32`
- `Cluster i32`
- `Advance f64`
- `OffsetX f64`
- `OffsetY f64`

#### `TypesetHit`

/ The byte under a position and how many characters to add when it falls on the far side of the cluster.

```foundation
struct TypesetHit
```

Fields:

- `Index i32`
- `Trailing i32`
- `Inside bool`

#### `TypesetLayout`

/ A PangoLayout for documents: 72 dots per inch, no hinting, positions to the unit, tab stops and full justification.

```foundation
struct TypesetLayout
```

##### Methods

###### `AddTab`

/ Adds a tab stop at a position in pango units; decimal is the character a decimal stop aligns.

```foundation
fn AddTab(&self, alignment TabStopAlignment, position i32, decimal u32) void
```

###### `Breaks`

/ pango_layout_get_log_attrs_readonly: one entry per character and one for the end.

```foundation
fn Breaks(&self) TypesetBreaks
```

###### `ClearTabs`

```foundation
fn ClearTabs(&self) void
```

###### `Extents`

/ pango_layout_get_extents.

```foundation
fn Extents(&self) TypesetExtents
```

###### `FollowText`

/ pango_layout_set_auto_dir: every paragraph takes the direction of its first strong letter.

```foundation
fn FollowText(&self) void
```

###### `GetFontDescription`

```foundation
fn GetFontDescription(&self) FontDescription
```

###### `GetText`

```foundation
fn GetText(&self) String
```

###### `IndexToX`

/ pango_layout_line_index_to_x.

```foundation
fn IndexToX(&self, line i32, index i32, trailing bool) i32
```

###### `LineBaseline`

/ The baseline of a line from the top of the layout.

```foundation
fn LineBaseline(&self, line i32) i32
```

###### `LineCount`

```foundation
fn LineCount(&self) i32
```

###### `LineExtents`

/ pango_layout_line_get_extents: from the left end of the line and its baseline.

```foundation
fn LineExtents(&self, line i32) TypesetExtents
```

###### `LineRange`

/ The first byte of a line and its length.

```foundation
fn LineRange(&self, line i32) [2]i32
```

###### `PlacedLineExtents`

/ pango_layout_iter_get_line_extents: from the top left of the layout.

```foundation
fn PlacedLineExtents(&self, line i32) TypesetExtents
```

###### `Runs`

/ The runs of a line from left to right.

```foundation
fn Runs(&self, line i32) TypesetRuns
```

###### `SetAlignment`

```foundation
fn SetAlignment(&self, alignment LayoutAlignment) void
```

###### `SetAttributes`

```foundation
fn SetAttributes(&self, &attributes AttrList) void
```

###### `SetFontDescription`

```foundation
fn SetFontDescription(&self, font FontDescription) void
```

###### `SetIndent`

/ In pango units: a positive indent moves the first line of a paragraph, a negative one the other lines.

```foundation
fn SetIndent(&self, indent i32) void
```

###### `SetJustify`

```foundation
fn SetJustify(&self, justify bool) void
```

###### `SetJustifyLastLine`

```foundation
fn SetJustifyLastLine(&self, justify bool) void
```

###### `SetLineSpacing`

/ pango_layout_set_line_spacing: the distance of baselines as a factor of the font height, 0 for the natural one.

```foundation
fn SetLineSpacing(&self, factor f64) void
```

###### `SetSpacing`

/ In pango units: room between lines, unused while a line spacing factor is set.

```foundation
fn SetSpacing(&self, spacing i32) void
```

###### `SetText`

```foundation
fn SetText(&self, value String) void
```

###### `SetWidth`

/ In pango units, -1 for one line per paragraph.

```foundation
fn SetWidth(&self, width i32) void
```

###### `SetWrap`

```foundation
fn SetWrap(&self, wrap WrapMode) void
```

###### `UnknownGlyphs`

```foundation
fn UnknownGlyphs(&self) i32
```

###### `XToIndex`

/ pango_layout_line_x_to_index.

```foundation
fn XToIndex(&self, line i32, x i32) TypesetHit
```

###### `XyToIndex`

/ pango_layout_xy_to_index.

```foundation
fn XyToIndex(&self, x i32, y i32) TypesetHit
```

#### `TypesetRun`

/ A run of one font on a line, with what a document writer needs to embed it.

```foundation
struct TypesetRun
```

Fields:

- `Offset i32`

  / The bytes of the text the run covers.
- `Length i32`
- `Level i32`
- `FontFile String`
- `FontIndex i32`
- `Embolden bool`
- `Size f64`
- `X f64`
- `Width f64`
- `Foreground Option<[3]f64>`
- `ForegroundAlpha Option<f64>`
- `Underline i32`

  / 0 none, 1 single, 2 double.
- `Strikethrough bool`
- `UnderlinePosition f64`
- `UnderlineThickness f64`
- `StrikethroughPosition f64`
- `StrikethroughThickness f64`

##### Methods

###### `GlyphAt`

```foundation
fn GlyphAt(&self, index i32) TypesetGlyph
```

###### `GlyphCount`

```foundation
fn GlyphCount(&self) i32
```

#### `TypesetRuns`

```foundation
struct TypesetRuns
```

##### Methods

###### `Count`

```foundation
fn Count(&self) i32
```

###### `Visit`

/ Lends a run; nothing happens when there is none at index.

```foundation
fn Visit(&self, index i32, visit fn(&TypesetRun) void) void
```

#### `UiDispatcher`

/ A handle on the UI thread's loop that any thread can hold: functions posted through it run on the UI
/ thread in the order they were posted, as g_main_context_invoke on the default context does.

```foundation
struct UiDispatcher
```

##### Methods

###### `Clone`

/ Another handle on the same UI loop.

```foundation
fn Clone(self) UiDispatcher
```

###### `Post`

/ Queues callback and wakes the UI loop; the loop runs it between two iterations.

```foundation
fn Post(self, $callback transferable fn() void) void
```

###### `Posting`

/ Post for a task: the caller suspends on the returned task instead of running others meanwhile.

```foundation
fn Posting(self, $callback transferable fn() void) Task<void>
```

#### `UiState`

/ Everything the widgets of one UI thread share: the widget tree, its CSS tree and the theme.

```foundation
struct UiState
```

#### `UiThread`

/ Ties a handle to the thread that created it; the raw marker keeps handles off other threads.

```foundation
struct UiThread
```

#### `UriLaunchResult`

/ The result of gtk_uri_launcher_launch, tied to the launcher that started it.

```foundation
struct UriLaunchResult
```

#### `UriLauncher`

/ GtkUriLauncher: opens a URI with the default handler.

```foundation
struct UriLauncher
```

##### Methods

###### `CanLaunch`

/ gtk_uri_launcher_can_launch.

```foundation
fn CanLaunch(self, parent Option<Window>) bool
```

###### `GetUri`

/ gtk_uri_launcher_get_uri.

```foundation
fn GetUri(self) Option<String>
```

###### `Launch`

/ gtk_uri_launcher_launch with gtk_uri_launcher_launch_finish.

```foundation
fn Launch(self, parent Option<Window>, $cancellation Option<Cancellation>) Task<Result<bool, LaunchError>>
```

###### `LaunchAsync`

```foundation
fn LaunchAsync(self, parent Option<Window>, $cancellation Option<Cancellation>, $ready fn(UriLauncher, $UriLaunchResult) void) void
```

###### `LaunchFinish`

```foundation
fn LaunchFinish(self, $result UriLaunchResult) Result<bool, LaunchError>
```

###### `SetUri`

/ gtk_uri_launcher_set_uri.

```foundation
fn SetUri(self, uri Option<String>) void
```

#### `Video`

/ GtkVideo.

```foundation
struct Video
```

Implements: `Widget`, `IsVideo`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `Viewport`

/ GtkViewport.

```foundation
struct Viewport
```

Implements: `Widget`.

##### Methods

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `GetHadjustment`

```foundation
fn GetHadjustment(self) Adjustment
```

###### `GetHscrollPolicy`

```foundation
fn GetHscrollPolicy(self) ScrollablePolicy
```

###### `GetScrollToFocus`

```foundation
fn GetScrollToFocus(self) bool
```

###### `GetVadjustment`

```foundation
fn GetVadjustment(self) Adjustment
```

###### `GetVscrollPolicy`

```foundation
fn GetVscrollPolicy(self) ScrollablePolicy
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `ScrollTo`

```foundation
fn ScrollTo(self, descendant Widget) void
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `SetHadjustment`

```foundation
fn SetHadjustment(self, adjustment Adjustment) void
```

###### `SetHscrollPolicy`

```foundation
fn SetHscrollPolicy(self, policy ScrollablePolicy) void
```

###### `SetScrollToFocus`

/ gtk_viewport_set_scroll_to_focus.

```foundation
fn SetScrollToFocus(self, scrollToFocus bool) void
```

###### `SetVadjustment`

```foundation
fn SetVadjustment(self, adjustment Adjustment) void
```

###### `SetVscrollPolicy`

```foundation
fn SetVscrollPolicy(self, policy ScrollablePolicy) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

#### `VkAllocationCallbacks`

```foundation
struct VkAllocationCallbacks
```

Fields:

- `PUserData *void`
- `PfnAllocation *void`
- `PfnReallocation *void`
- `PfnFree *void`
- `PfnInternalAllocation *void`
- `PfnInternalFree *void`

#### `VkApplicationInfo`

```foundation
struct VkApplicationInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `PApplicationName *const u8`
- `ApplicationVersion u32`
- `PEngineName *const u8`
- `EngineVersion u32`
- `ApiVersion u32`

#### `VkBufferCreateInfo`

```foundation
struct VkBufferCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `Size u64`
- `Usage u32`
- `SharingMode u32`
- `QueueFamilyIndexCount u32`
- `PQueueFamilyIndices *const u32`

#### `VkBufferImageCopy`

```foundation
struct VkBufferImageCopy
```

Fields:

- `BufferOffset u64`
- `BufferRowLength u32`
- `BufferImageHeight u32`
- `ImageSubresource VkImageSubresourceLayers`
- `ImageOffset VkOffset3D`
- `ImageExtent VkExtent3D`

#### `VkBufferMemoryBarrier`

```foundation
struct VkBufferMemoryBarrier
```

Fields:

- `SType u32`
- `PNext *const void`
- `SrcAccessMask u32`
- `DstAccessMask u32`
- `SrcQueueFamilyIndex u32`
- `DstQueueFamilyIndex u32`
- `Buffer u64`
- `Offset u64`
- `Size u64`

#### `VkClearColorValue`

```foundation
struct VkClearColorValue
```

Fields:

- `Float32 [4]f32`
- `Int32 [4]i32`
- `Uint32 [4]u32`

#### `VkClearDepthStencilValue`

```foundation
struct VkClearDepthStencilValue
```

Fields:

- `Depth f32`
- `Stencil u32`

#### `VkClearValue`

```foundation
struct VkClearValue
```

Fields:

- `Color VkClearColorValue`
- `DepthStencil VkClearDepthStencilValue`

#### `VkCommandBufferAllocateInfo`

```foundation
struct VkCommandBufferAllocateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `CommandPool u64`
- `Level u32`
- `CommandBufferCount u32`

#### `VkCommandBufferBeginInfo`

```foundation
struct VkCommandBufferBeginInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `PInheritanceInfo *const VkCommandBufferInheritanceInfo`

#### `VkCommandBufferInheritanceInfo`

```foundation
struct VkCommandBufferInheritanceInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `RenderPass u64`
- `Subpass u32`
- `Framebuffer u64`
- `OcclusionQueryEnable u32`
- `QueryFlags u32`
- `PipelineStatistics u32`

#### `VkCommandPoolCreateInfo`

```foundation
struct VkCommandPoolCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `QueueFamilyIndex u32`

#### `VkComponentMapping`

```foundation
struct VkComponentMapping
```

Fields:

- `R u32`
- `G u32`
- `B u32`
- `A u32`

#### `VkCopyDescriptorSet`

```foundation
struct VkCopyDescriptorSet
```

Fields:

- `SType u32`
- `PNext *const void`
- `SrcSet u64`
- `SrcBinding u32`
- `SrcArrayElement u32`
- `DstSet u64`
- `DstBinding u32`
- `DstArrayElement u32`
- `DescriptorCount u32`

#### `VkDescriptorBufferInfo`

```foundation
struct VkDescriptorBufferInfo
```

Fields:

- `Buffer u64`
- `Offset u64`
- `Range u64`

#### `VkDescriptorImageInfo`

```foundation
struct VkDescriptorImageInfo
```

Fields:

- `Sampler u64`
- `ImageView u64`
- `ImageLayout u32`

#### `VkDescriptorPoolCreateInfo`

```foundation
struct VkDescriptorPoolCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `MaxSets u32`
- `PoolSizeCount u32`
- `PPoolSizes *const VkDescriptorPoolSize`

#### `VkDescriptorPoolSize`

```foundation
struct VkDescriptorPoolSize
```

Fields:

- `Type u32`
- `DescriptorCount u32`

#### `VkDescriptorSetAllocateInfo`

```foundation
struct VkDescriptorSetAllocateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `DescriptorPool u64`
- `DescriptorSetCount u32`
- `PSetLayouts *const u64`

#### `VkDescriptorSetLayoutBinding`

```foundation
struct VkDescriptorSetLayoutBinding
```

Fields:

- `Binding u32`
- `DescriptorType u32`
- `DescriptorCount u32`
- `StageFlags u32`
- `PImmutableSamplers *const u64`

#### `VkDescriptorSetLayoutCreateInfo`

```foundation
struct VkDescriptorSetLayoutCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `BindingCount u32`
- `PBindings *const VkDescriptorSetLayoutBinding`

#### `VkDeviceCreateInfo`

```foundation
struct VkDeviceCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `QueueCreateInfoCount u32`
- `PQueueCreateInfos *const VkDeviceQueueCreateInfo`
- `EnabledLayerCount u32`
- `PpEnabledLayerNames *const *const u8`
- `EnabledExtensionCount u32`
- `PpEnabledExtensionNames *const *const u8`
- `PEnabledFeatures *const VkPhysicalDeviceFeatures`

#### `VkDeviceQueueCreateInfo`

```foundation
struct VkDeviceQueueCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `QueueFamilyIndex u32`
- `QueueCount u32`
- `PQueuePriorities *const f32`

#### `VkExtent2D`

```foundation
struct VkExtent2D
```

Fields:

- `Width u32`
- `Height u32`

#### `VkExtent3D`

```foundation
struct VkExtent3D
```

Fields:

- `Width u32`
- `Height u32`
- `Depth u32`

#### `VkFenceCreateInfo`

```foundation
struct VkFenceCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`

#### `VkGraphicsPipelineCreateInfo`

```foundation
struct VkGraphicsPipelineCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `StageCount u32`
- `PStages *const VkPipelineShaderStageCreateInfo`
- `PVertexInputState *const VkPipelineVertexInputStateCreateInfo`
- `PInputAssemblyState *const VkPipelineInputAssemblyStateCreateInfo`
- `PTessellationState *const VkPipelineTessellationStateCreateInfo`
- `PViewportState *const VkPipelineViewportStateCreateInfo`
- `PRasterizationState *const VkPipelineRasterizationStateCreateInfo`
- `PMultisampleState *const VkPipelineMultisampleStateCreateInfo`
- `PDepthStencilState *const VkPipelineDepthStencilStateCreateInfo`
- `PColorBlendState *const VkPipelineColorBlendStateCreateInfo`
- `PDynamicState *const VkPipelineDynamicStateCreateInfo`
- `Layout u64`
- `RenderPass u64`
- `Subpass u32`
- `BasePipelineHandle u64`
- `BasePipelineIndex i32`

#### `VkImageCopy`

```foundation
struct VkImageCopy
```

Fields:

- `SrcSubresource VkImageSubresourceLayers`
- `SrcOffset VkOffset3D`
- `DstSubresource VkImageSubresourceLayers`
- `DstOffset VkOffset3D`
- `Extent VkExtent3D`

#### `VkImageCreateInfo`

```foundation
struct VkImageCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `ImageType u32`
- `Format u32`
- `Extent VkExtent3D`
- `MipLevels u32`
- `ArrayLayers u32`
- `Samples u32`
- `Tiling u32`
- `Usage u32`
- `SharingMode u32`
- `QueueFamilyIndexCount u32`
- `PQueueFamilyIndices *const u32`
- `InitialLayout u32`

#### `VkImageMemoryBarrier`

```foundation
struct VkImageMemoryBarrier
```

Fields:

- `SType u32`
- `PNext *const void`
- `SrcAccessMask u32`
- `DstAccessMask u32`
- `OldLayout u32`
- `NewLayout u32`
- `SrcQueueFamilyIndex u32`
- `DstQueueFamilyIndex u32`
- `Image u64`
- `SubresourceRange VkImageSubresourceRange`

#### `VkImageSubresourceLayers`

```foundation
struct VkImageSubresourceLayers
```

Fields:

- `AspectMask u32`
- `MipLevel u32`
- `BaseArrayLayer u32`
- `LayerCount u32`

#### `VkImageSubresourceRange`

```foundation
struct VkImageSubresourceRange
```

Fields:

- `AspectMask u32`
- `BaseMipLevel u32`
- `LevelCount u32`
- `BaseArrayLayer u32`
- `LayerCount u32`

#### `VkImageViewCreateInfo`

```foundation
struct VkImageViewCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `Image u64`
- `ViewType u32`
- `Format u32`
- `Components VkComponentMapping`
- `SubresourceRange VkImageSubresourceRange`

#### `VkInstanceCreateInfo`

```foundation
struct VkInstanceCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `PApplicationInfo *const VkApplicationInfo`
- `EnabledLayerCount u32`
- `PpEnabledLayerNames *const *const u8`
- `EnabledExtensionCount u32`
- `PpEnabledExtensionNames *const *const u8`

#### `VkMemoryAllocateInfo`

```foundation
struct VkMemoryAllocateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `AllocationSize u64`
- `MemoryTypeIndex u32`

#### `VkMemoryBarrier`

```foundation
struct VkMemoryBarrier
```

Fields:

- `SType u32`
- `PNext *const void`
- `SrcAccessMask u32`
- `DstAccessMask u32`

#### `VkMemoryHeap`

```foundation
struct VkMemoryHeap
```

Fields:

- `Size u64`
- `Flags u32`

#### `VkMemoryRequirements`

```foundation
struct VkMemoryRequirements
```

Fields:

- `Size u64`
- `Alignment u64`
- `MemoryTypeBits u32`

#### `VkMemoryType`

```foundation
struct VkMemoryType
```

Fields:

- `PropertyFlags u32`
- `HeapIndex u32`

#### `VkOffset2D`

```foundation
struct VkOffset2D
```

Fields:

- `X i32`
- `Y i32`

#### `VkOffset3D`

```foundation
struct VkOffset3D
```

Fields:

- `X i32`
- `Y i32`
- `Z i32`

#### `VkPhysicalDeviceDynamicRenderingFeatures`

```foundation
struct VkPhysicalDeviceDynamicRenderingFeatures
```

Fields:

- `SType u32`
- `PNext *void`
- `DynamicRendering u32`

#### `VkPhysicalDeviceFeatures`

```foundation
struct VkPhysicalDeviceFeatures
```

Fields:

- `RobustBufferAccess u32`
- `FullDrawIndexUint32 u32`
- `ImageCubeArray u32`
- `IndependentBlend u32`
- `GeometryShader u32`
- `TessellationShader u32`
- `SampleRateShading u32`
- `DualSrcBlend u32`
- `LogicOp u32`
- `MultiDrawIndirect u32`
- `DrawIndirectFirstInstance u32`
- `DepthClamp u32`
- `DepthBiasClamp u32`
- `FillModeNonSolid u32`
- `DepthBounds u32`
- `WideLines u32`
- `LargePoints u32`
- `AlphaToOne u32`
- `MultiViewport u32`
- `SamplerAnisotropy u32`
- `TextureCompressionETC2 u32`
- `TextureCompressionASTC_LDR u32`
- `TextureCompressionBC u32`
- `OcclusionQueryPrecise u32`
- `PipelineStatisticsQuery u32`
- `VertexPipelineStoresAndAtomics u32`
- `FragmentStoresAndAtomics u32`
- `ShaderTessellationAndGeometryPointSize u32`
- `ShaderImageGatherExtended u32`
- `ShaderStorageImageExtendedFormats u32`
- `ShaderStorageImageMultisample u32`
- `ShaderStorageImageReadWithoutFormat u32`
- `ShaderStorageImageWriteWithoutFormat u32`
- `ShaderUniformBufferArrayDynamicIndexing u32`
- `ShaderSampledImageArrayDynamicIndexing u32`
- `ShaderStorageBufferArrayDynamicIndexing u32`
- `ShaderStorageImageArrayDynamicIndexing u32`
- `ShaderClipDistance u32`
- `ShaderCullDistance u32`
- `ShaderFloat64 u32`
- `ShaderInt64 u32`
- `ShaderInt16 u32`
- `ShaderResourceResidency u32`
- `ShaderResourceMinLod u32`
- `SparseBinding u32`
- `SparseResidencyBuffer u32`
- `SparseResidencyImage2D u32`
- `SparseResidencyImage3D u32`
- `SparseResidency2Samples u32`
- `SparseResidency4Samples u32`
- `SparseResidency8Samples u32`
- `SparseResidency16Samples u32`
- `SparseResidencyAliased u32`
- `VariableMultisampleRate u32`
- `InheritedQueries u32`

#### `VkPhysicalDeviceLimits`

```foundation
struct VkPhysicalDeviceLimits
```

Fields:

- `MaxImageDimension1D u32`
- `MaxImageDimension2D u32`
- `MaxImageDimension3D u32`
- `MaxImageDimensionCube u32`
- `MaxImageArrayLayers u32`
- `MaxTexelBufferElements u32`
- `MaxUniformBufferRange u32`
- `MaxStorageBufferRange u32`
- `MaxPushConstantsSize u32`
- `MaxMemoryAllocationCount u32`
- `MaxSamplerAllocationCount u32`
- `BufferImageGranularity u64`
- `SparseAddressSpaceSize u64`
- `MaxBoundDescriptorSets u32`
- `MaxPerStageDescriptorSamplers u32`
- `MaxPerStageDescriptorUniformBuffers u32`
- `MaxPerStageDescriptorStorageBuffers u32`
- `MaxPerStageDescriptorSampledImages u32`
- `MaxPerStageDescriptorStorageImages u32`
- `MaxPerStageDescriptorInputAttachments u32`
- `MaxPerStageResources u32`
- `MaxDescriptorSetSamplers u32`
- `MaxDescriptorSetUniformBuffers u32`
- `MaxDescriptorSetUniformBuffersDynamic u32`
- `MaxDescriptorSetStorageBuffers u32`
- `MaxDescriptorSetStorageBuffersDynamic u32`
- `MaxDescriptorSetSampledImages u32`
- `MaxDescriptorSetStorageImages u32`
- `MaxDescriptorSetInputAttachments u32`
- `MaxVertexInputAttributes u32`
- `MaxVertexInputBindings u32`
- `MaxVertexInputAttributeOffset u32`
- `MaxVertexInputBindingStride u32`
- `MaxVertexOutputComponents u32`
- `MaxTessellationGenerationLevel u32`
- `MaxTessellationPatchSize u32`
- `MaxTessellationControlPerVertexInputComponents u32`
- `MaxTessellationControlPerVertexOutputComponents u32`
- `MaxTessellationControlPerPatchOutputComponents u32`
- `MaxTessellationControlTotalOutputComponents u32`
- `MaxTessellationEvaluationInputComponents u32`
- `MaxTessellationEvaluationOutputComponents u32`
- `MaxGeometryShaderInvocations u32`
- `MaxGeometryInputComponents u32`
- `MaxGeometryOutputComponents u32`
- `MaxGeometryOutputVertices u32`
- `MaxGeometryTotalOutputComponents u32`
- `MaxFragmentInputComponents u32`
- `MaxFragmentOutputAttachments u32`
- `MaxFragmentDualSrcAttachments u32`
- `MaxFragmentCombinedOutputResources u32`
- `MaxComputeSharedMemorySize u32`
- `MaxComputeWorkGroupCount [3]u32`
- `MaxComputeWorkGroupInvocations u32`
- `MaxComputeWorkGroupSize [3]u32`
- `SubPixelPrecisionBits u32`
- `SubTexelPrecisionBits u32`
- `MipmapPrecisionBits u32`
- `MaxDrawIndexedIndexValue u32`
- `MaxDrawIndirectCount u32`
- `MaxSamplerLodBias f32`
- `MaxSamplerAnisotropy f32`
- `MaxViewports u32`
- `MaxViewportDimensions [2]u32`
- `ViewportBoundsRange [2]f32`
- `ViewportSubPixelBits u32`
- `MinMemoryMapAlignment usize`
- `MinTexelBufferOffsetAlignment u64`
- `MinUniformBufferOffsetAlignment u64`
- `MinStorageBufferOffsetAlignment u64`
- `MinTexelOffset i32`
- `MaxTexelOffset u32`
- `MinTexelGatherOffset i32`
- `MaxTexelGatherOffset u32`
- `MinInterpolationOffset f32`
- `MaxInterpolationOffset f32`
- `SubPixelInterpolationOffsetBits u32`
- `MaxFramebufferWidth u32`
- `MaxFramebufferHeight u32`
- `MaxFramebufferLayers u32`
- `FramebufferColorSampleCounts u32`
- `FramebufferDepthSampleCounts u32`
- `FramebufferStencilSampleCounts u32`
- `FramebufferNoAttachmentsSampleCounts u32`
- `MaxColorAttachments u32`
- `SampledImageColorSampleCounts u32`
- `SampledImageIntegerSampleCounts u32`
- `SampledImageDepthSampleCounts u32`
- `SampledImageStencilSampleCounts u32`
- `StorageImageSampleCounts u32`
- `MaxSampleMaskWords u32`
- `TimestampComputeAndGraphics u32`
- `TimestampPeriod f32`
- `MaxClipDistances u32`
- `MaxCullDistances u32`
- `MaxCombinedClipAndCullDistances u32`
- `DiscreteQueuePriorities u32`
- `PointSizeRange [2]f32`
- `LineWidthRange [2]f32`
- `PointSizeGranularity f32`
- `LineWidthGranularity f32`
- `StrictLines u32`
- `StandardSampleLocations u32`
- `OptimalBufferCopyOffsetAlignment u64`
- `OptimalBufferCopyRowPitchAlignment u64`
- `NonCoherentAtomSize u64`

#### `VkPhysicalDeviceMemoryProperties`

```foundation
struct VkPhysicalDeviceMemoryProperties
```

Fields:

- `MemoryTypeCount u32`
- `MemoryTypes [32]VkMemoryType`
- `MemoryHeapCount u32`
- `MemoryHeaps [16]VkMemoryHeap`

#### `VkPhysicalDeviceProperties`

```foundation
struct VkPhysicalDeviceProperties
```

Fields:

- `ApiVersion u32`
- `DriverVersion u32`
- `VendorID u32`
- `DeviceID u32`
- `DeviceType u32`
- `DeviceName [256]u8`
- `PipelineCacheUUID [16]u8`
- `Limits VkPhysicalDeviceLimits`
- `SparseProperties VkPhysicalDeviceSparseProperties`

#### `VkPhysicalDeviceSparseProperties`

```foundation
struct VkPhysicalDeviceSparseProperties
```

Fields:

- `ResidencyStandard2DBlockShape u32`
- `ResidencyStandard2DMultisampleBlockShape u32`
- `ResidencyStandard3DBlockShape u32`
- `ResidencyAlignedMipSize u32`
- `ResidencyNonResidentStrict u32`

#### `VkPipelineColorBlendAttachmentState`

```foundation
struct VkPipelineColorBlendAttachmentState
```

Fields:

- `BlendEnable u32`
- `SrcColorBlendFactor u32`
- `DstColorBlendFactor u32`
- `ColorBlendOp u32`
- `SrcAlphaBlendFactor u32`
- `DstAlphaBlendFactor u32`
- `AlphaBlendOp u32`
- `ColorWriteMask u32`

#### `VkPipelineColorBlendStateCreateInfo`

```foundation
struct VkPipelineColorBlendStateCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `LogicOpEnable u32`
- `LogicOp u32`
- `AttachmentCount u32`
- `PAttachments *const VkPipelineColorBlendAttachmentState`
- `BlendConstants [4]f32`

#### `VkPipelineDepthStencilStateCreateInfo`

```foundation
struct VkPipelineDepthStencilStateCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `DepthTestEnable u32`
- `DepthWriteEnable u32`
- `DepthCompareOp u32`
- `DepthBoundsTestEnable u32`
- `StencilTestEnable u32`
- `Front VkStencilOpState`
- `Back VkStencilOpState`
- `MinDepthBounds f32`
- `MaxDepthBounds f32`

#### `VkPipelineDynamicStateCreateInfo`

```foundation
struct VkPipelineDynamicStateCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `DynamicStateCount u32`
- `PDynamicStates *const u32`

#### `VkPipelineInputAssemblyStateCreateInfo`

```foundation
struct VkPipelineInputAssemblyStateCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `Topology u32`
- `PrimitiveRestartEnable u32`

#### `VkPipelineLayoutCreateInfo`

```foundation
struct VkPipelineLayoutCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `SetLayoutCount u32`
- `PSetLayouts *const u64`
- `PushConstantRangeCount u32`
- `PPushConstantRanges *const VkPushConstantRange`

#### `VkPipelineMultisampleStateCreateInfo`

```foundation
struct VkPipelineMultisampleStateCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `RasterizationSamples u32`
- `SampleShadingEnable u32`
- `MinSampleShading f32`
- `PSampleMask *const u32`
- `AlphaToCoverageEnable u32`
- `AlphaToOneEnable u32`

#### `VkPipelineRasterizationStateCreateInfo`

```foundation
struct VkPipelineRasterizationStateCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `DepthClampEnable u32`
- `RasterizerDiscardEnable u32`
- `PolygonMode u32`
- `CullMode u32`
- `FrontFace u32`
- `DepthBiasEnable u32`
- `DepthBiasConstantFactor f32`
- `DepthBiasClamp f32`
- `DepthBiasSlopeFactor f32`
- `LineWidth f32`

#### `VkPipelineRenderingCreateInfo`

```foundation
struct VkPipelineRenderingCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `ViewMask u32`
- `ColorAttachmentCount u32`
- `PColorAttachmentFormats *const u32`
- `DepthAttachmentFormat u32`
- `StencilAttachmentFormat u32`

#### `VkPipelineShaderStageCreateInfo`

```foundation
struct VkPipelineShaderStageCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `Stage u32`
- `Module u64`
- `PName *const u8`
- `PSpecializationInfo *const VkSpecializationInfo`

#### `VkPipelineTessellationStateCreateInfo`

```foundation
struct VkPipelineTessellationStateCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `PatchControlPoints u32`

#### `VkPipelineVertexInputStateCreateInfo`

```foundation
struct VkPipelineVertexInputStateCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `VertexBindingDescriptionCount u32`
- `PVertexBindingDescriptions *const VkVertexInputBindingDescription`
- `VertexAttributeDescriptionCount u32`
- `PVertexAttributeDescriptions *const VkVertexInputAttributeDescription`

#### `VkPipelineViewportStateCreateInfo`

```foundation
struct VkPipelineViewportStateCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `ViewportCount u32`
- `PViewports *const VkViewport`
- `ScissorCount u32`
- `PScissors *const VkRect2D`

#### `VkPresentInfoKHR`

```foundation
struct VkPresentInfoKHR
```

Fields:

- `SType u32`
- `PNext *const void`
- `WaitSemaphoreCount u32`
- `PWaitSemaphores *const u64`
- `SwapchainCount u32`
- `PSwapchains *const u64`
- `PImageIndices *const u32`
- `PResults *u32`

#### `VkPresentRegionKHR`

```foundation
struct VkPresentRegionKHR
```

Fields:

- `RectangleCount u32`
- `PRectangles *const VkRectLayerKHR`

#### `VkPresentRegionsKHR`

```foundation
struct VkPresentRegionsKHR
```

Fields:

- `SType u32`
- `PNext *const void`
- `SwapchainCount u32`
- `PRegions *const VkPresentRegionKHR`

#### `VkPushConstantRange`

```foundation
struct VkPushConstantRange
```

Fields:

- `StageFlags u32`
- `Offset u32`
- `Size u32`

#### `VkQueueFamilyProperties`

```foundation
struct VkQueueFamilyProperties
```

Fields:

- `QueueFlags u32`
- `QueueCount u32`
- `TimestampValidBits u32`
- `MinImageTransferGranularity VkExtent3D`

#### `VkRect2D`

```foundation
struct VkRect2D
```

Fields:

- `Offset VkOffset2D`
- `Extent VkExtent2D`

#### `VkRectLayerKHR`

```foundation
struct VkRectLayerKHR
```

Fields:

- `Offset VkOffset2D`
- `Extent VkExtent2D`
- `Layer u32`

#### `VkRenderingAttachmentInfo`

```foundation
struct VkRenderingAttachmentInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `ImageView u64`
- `ImageLayout u32`
- `ResolveMode u32`
- `ResolveImageView u64`
- `ResolveImageLayout u32`
- `LoadOp u32`
- `StoreOp u32`
- `ClearValue VkClearValue`

#### `VkRenderingInfo`

```foundation
struct VkRenderingInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `RenderArea VkRect2D`
- `LayerCount u32`
- `ViewMask u32`
- `ColorAttachmentCount u32`
- `PColorAttachments *const VkRenderingAttachmentInfo`
- `PDepthAttachment *const VkRenderingAttachmentInfo`
- `PStencilAttachment *const VkRenderingAttachmentInfo`

#### `VkSamplerCreateInfo`

```foundation
struct VkSamplerCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `MagFilter u32`
- `MinFilter u32`
- `MipmapMode u32`
- `AddressModeU u32`
- `AddressModeV u32`
- `AddressModeW u32`
- `MipLodBias f32`
- `AnisotropyEnable u32`
- `MaxAnisotropy f32`
- `CompareEnable u32`
- `CompareOp u32`
- `MinLod f32`
- `MaxLod f32`
- `BorderColor u32`
- `UnnormalizedCoordinates u32`

#### `VkSemaphoreCreateInfo`

```foundation
struct VkSemaphoreCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`

#### `VkShaderModuleCreateInfo`

```foundation
struct VkShaderModuleCreateInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `CodeSize usize`
- `PCode *const u32`

#### `VkSpecializationInfo`

```foundation
struct VkSpecializationInfo
```

Fields:

- `MapEntryCount u32`
- `PMapEntries *const VkSpecializationMapEntry`
- `DataSize usize`
- `PData *const void`

#### `VkSpecializationMapEntry`

```foundation
struct VkSpecializationMapEntry
```

Fields:

- `ConstantID u32`
- `Offset u32`
- `Size usize`

#### `VkStencilOpState`

```foundation
struct VkStencilOpState
```

Fields:

- `FailOp u32`
- `PassOp u32`
- `DepthFailOp u32`
- `CompareOp u32`
- `CompareMask u32`
- `WriteMask u32`
- `Reference u32`

#### `VkSubmitInfo`

```foundation
struct VkSubmitInfo
```

Fields:

- `SType u32`
- `PNext *const void`
- `WaitSemaphoreCount u32`
- `PWaitSemaphores *const u64`
- `PWaitDstStageMask *const u32`
- `CommandBufferCount u32`
- `PCommandBuffers *const *void`
- `SignalSemaphoreCount u32`
- `PSignalSemaphores *const u64`

#### `VkSurfaceCapabilitiesKHR`

```foundation
struct VkSurfaceCapabilitiesKHR
```

Fields:

- `MinImageCount u32`
- `MaxImageCount u32`
- `CurrentExtent VkExtent2D`
- `MinImageExtent VkExtent2D`
- `MaxImageExtent VkExtent2D`
- `MaxImageArrayLayers u32`
- `SupportedTransforms u32`
- `CurrentTransform u32`
- `SupportedCompositeAlpha u32`
- `SupportedUsageFlags u32`

#### `VkSurfaceFormatKHR`

```foundation
struct VkSurfaceFormatKHR
```

Fields:

- `Format u32`
- `ColorSpace u32`

#### `VkSwapchainCreateInfoKHR`

```foundation
struct VkSwapchainCreateInfoKHR
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `Surface u64`
- `MinImageCount u32`
- `ImageFormat u32`
- `ImageColorSpace u32`
- `ImageExtent VkExtent2D`
- `ImageArrayLayers u32`
- `ImageUsage u32`
- `ImageSharingMode u32`
- `QueueFamilyIndexCount u32`
- `PQueueFamilyIndices *const u32`
- `PreTransform u32`
- `CompositeAlpha u32`
- `PresentMode u32`
- `Clipped u32`
- `OldSwapchain u64`

#### `VkVertexInputAttributeDescription`

```foundation
struct VkVertexInputAttributeDescription
```

Fields:

- `Location u32`
- `Binding u32`
- `Format u32`
- `Offset u32`

#### `VkVertexInputBindingDescription`

```foundation
struct VkVertexInputBindingDescription
```

Fields:

- `Binding u32`
- `Stride u32`
- `InputRate u32`

#### `VkViewport`

```foundation
struct VkViewport
```

Fields:

- `X f32`
- `Y f32`
- `Width f32`
- `Height f32`
- `MinDepth f32`
- `MaxDepth f32`

#### `VkWaylandSurfaceCreateInfoKHR`

```foundation
struct VkWaylandSurfaceCreateInfoKHR
```

Fields:

- `SType u32`
- `PNext *const void`
- `Flags u32`
- `Display *void`
- `Surface *void`

#### `VkWriteDescriptorSet`

```foundation
struct VkWriteDescriptorSet
```

Fields:

- `SType u32`
- `PNext *const void`
- `DstSet u64`
- `DstBinding u32`
- `DstArrayElement u32`
- `DescriptorCount u32`
- `DescriptorType u32`
- `PImageInfo *const VkDescriptorImageInfo`
- `PBufferInfo *const VkDescriptorBufferInfo`
- `PTexelBufferView *const u64`

#### `VulkanRenderer`

/ Every Vulkan object one panel window needs; it lives on the render thread only.

```foundation
struct VulkanRenderer
```

#### `VulkanShared`

/ The Vulkan device of the process with the pipelines every surface draws with, as GDK keeps one
/ device for a display. Render threads reach it through its lock.

```foundation
struct VulkanShared
```

Fields:

- `Lock [8]u64`
- `Instance *void`
- `Physical *void`
- `Device *void`
- `Queue *void`
- `Family u32`
- `Accelerated u32`
- `Lost u32`
- `Format u32`
- `SetLayout u64`
- `PipelineLayout u64`
- `Graphics u64`
- `Additive u64`
- `PostLayout u64`
- `Post u64`

#### `WaylandArgument`

```foundation
struct WaylandArgument
```

Fields:

- `I i32`
- `U u32`
- `S *const u8`
- `O *void`
- `A *WaylandArray`

#### `WaylandArray`

```foundation
struct WaylandArray
```

Fields:

- `Size usize`
- `Alloc usize`
- `Data *void`

#### `WaylandInterface`

```foundation
struct WaylandInterface
```

Fields:

- `Name *const u8`
- `Version i32`
- `MethodCount i32`
- `Methods *const WaylandMessage`
- `EventCount i32`
- `Events *const WaylandMessage`

#### `WaylandMessage`

```foundation
struct WaylandMessage
```

Fields:

- `Name *const u8`
- `Signature *const u8`
- `Types *const *const WaylandInterface`

#### `WaylandPollFd`

```foundation
struct WaylandPollFd
```

Fields:

- `Fd i32`
- `Events i16`
- `Revents i16`

#### `WebpAnimDecoderOptions`

```foundation
struct WebpAnimDecoderOptions
```

Fields:

- `ColorMode i32`
- `UseThreads i32`
- `Padding [7]u32`

#### `WebpAnimInfo`

```foundation
struct WebpAnimInfo
```

Fields:

- `CanvasWidth u32`
- `CanvasHeight u32`
- `LoopCount u32`
- `BackgroundColor u32`
- `FrameCount u32`
- `Padding [4]u32`

#### `WebpData`

```foundation
struct WebpData
```

Fields:

- `Bytes *const u8`
- `Size usize`

#### `WidgetBorderBox`

/ The CSS border box of a widget in its own coordinates, with normalized corner radii.

```foundation
struct WidgetBorderBox
```

Fields:

- `X f64`
- `Y f64`
- `Width f64`
- `Height f64`
- `CornerWidths [4]f64`
- `CornerHeights [4]f64`

#### `WidgetBounds`

/ The border box of a widget in another widget's coordinate space.

```foundation
struct WidgetBounds
```

Fields:

- `X f64`
- `Y f64`
- `Width f64`
- `Height f64`

#### `WidgetGetPreferredSizeResult`

/ gtk_widget_get_preferred_size results.

```foundation
struct WidgetGetPreferredSizeResult
```

Fields:

- `MinimumSize Requisition`
- `NaturalSize Requisition`

#### `WidgetId`

/ Identifies one widget slot in the UI thread's tree; a stale generation names a destroyed widget.

```foundation
struct WidgetId
```

Fields:

- `Slot u32`
- `Generation u32`

#### `WidgetPaintable`

/ GtkWidgetPaintable.

```foundation
struct WidgetPaintable
```

Implements: `IsPaintable`, `IsWidgetPaintable`.

##### Methods

###### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

#### `WidgetPoint`

```foundation
struct WidgetPoint
```

Fields:

- `X f64`
- `Y f64`

#### `WidgetRef`

/ A handle to any widget, as returned by GetParent and the sibling accessors.

```foundation
struct WidgetRef
```

Implements: `Widget`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `Window`

```foundation
struct Window
```

Implements: `Widget`, `IsWindow`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `WindowControls`

/ GtkWindowControls: the minimize, maximize, close buttons and window icon of one side of a
/ titlebar, following the decoration layout.

```foundation
struct WindowControls
```

Implements: `Widget`, `IsWindowControls`.

##### Methods

###### `Id`

```foundation
fn Id(self) WidgetId
```

#### `WindowGetDefaultSizeResult`

```foundation
struct WindowGetDefaultSizeResult
```

Fields:

- `Width i32`
- `Height i32`

#### `WindowGroup`

/ GtkWindowGroup: windows share a modal grab domain.

```foundation
struct WindowGroup
```

##### Methods

###### `AddWindow`

```foundation
fn AddWindow(self, window IsWindow) void
```

###### `ListWindows`

```foundation
fn ListWindows(self) own List<Window>
```

###### `RemoveWindow`

```foundation
fn RemoveWindow(self, window IsWindow) void
```

#### `WindowHandle`

/ SitWindowHandle: dragging it moves the window, and the titlebar gestures act on the window.

```foundation
struct WindowHandle
```

Implements: `Widget`.

##### Methods

###### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `Id`

```foundation
fn Id(self) WidgetId
```

###### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

###### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

### Enums

#### `AccessibleAnnouncementPriority`

```foundation
enum AccessibleAnnouncementPriority
```

Variants:

- `Low`
- `Medium`
- `High`

#### `AccessibleAutocomplete`

```foundation
enum AccessibleAutocomplete
```

Variants:

- `None`
- `Inline`
- `List`
- `Both`

#### `AccessibleInvalidState`

```foundation
enum AccessibleInvalidState
```

Variants:

- `False`
- `True`
- `Grammar`
- `Spelling`

#### `AccessibleNaming`

/ GtkAccessibleNaming.

```foundation
enum AccessibleNaming
```

Variants:

- `Allowed`
- `Prohibited`
- `Required`
- `Recommended`
- `NotRecommended`

#### `AccessiblePlatformState`

/ GtkAccessiblePlatformState.

```foundation
enum AccessiblePlatformState
```

Variants:

- `Focusable`
- `Focused`
- `Active`

#### `AccessibleProperty`

```foundation
enum AccessibleProperty
```

Variants:

- `Autocomplete`
- `Description`
- `HasPopup`
- `KeyShortcuts`
- `Label`
- `Level`
- `Modal`
- `MultiLine`
- `MultiSelectable`
- `Orientation`
- `Placeholder`
- `ReadOnly`
- `Required`
- `RoleDescription`
- `Sort`
- `ValueMax`
- `ValueMin`
- `ValueNow`
- `ValueText`
- `HelpText`

#### `AccessibleRelation`

```foundation
enum AccessibleRelation
```

Variants:

- `ActiveDescendant`
- `ColCount`
- `ColIndex`
- `ColIndexText`
- `ColSpan`
- `Controls`
- `DescribedBy`
- `Details`
- `ErrorMessage`
- `FlowTo`
- `LabelledBy`
- `Owns`
- `PosInSet`
- `RowCount`
- `RowIndex`
- `RowIndexText`
- `RowSpan`
- `SetSize`
- `LabelFor`
- `DescriptionFor`
- `ControlledBy`
- `DetailsFor`
- `ErrorMessageFor`
- `FlowFrom`

#### `AccessibleRole`

```foundation
enum AccessibleRole
```

Variants:

- `Alert`
- `AlertDialog`
- `Banner`
- `Button`
- `Caption`
- `Cell`
- `Checkbox`
- `ColumnHeader`
- `ComboBox`
- `Command`
- `Composite`
- `Dialog`
- `Document`
- `Feed`
- `Form`
- `Generic`
- `Grid`
- `GridCell`
- `Group`
- `Heading`
- `Img`
- `Input`
- `Label`
- `Landmark`
- `Legend`
- `Link`
- `List`
- `ListBox`
- `ListItem`
- `Log`
- `Main`
- `Marquee`
- `Math`
- `Meter`
- `Menu`
- `MenuBar`
- `MenuItem`
- `MenuItemCheckbox`
- `MenuItemRadio`
- `Navigation`
- `None`
- `Note`
- `Option`
- `Presentation`
- `ProgressBar`
- `Radio`
- `RadioGroup`
- `Range`
- `Region`
- `Row`
- `RowGroup`
- `RowHeader`
- `Scrollbar`
- `Search`
- `SearchBox`
- `Section`
- `SectionHead`
- `Select`
- `Separator`
- `Slider`
- `SpinButton`
- `Status`
- `Structure`
- `Switch`
- `Tab`
- `Table`
- `TabList`
- `TabPanel`
- `TextBox`
- `Time`
- `Timer`
- `Toolbar`
- `Tooltip`
- `Tree`
- `TreeGrid`
- `TreeItem`
- `Widget`
- `Window`
- `ToggleButton`
- `Application`
- `Paragraph`
- `BlockQuote`
- `Article`
- `Comment`
- `Terminal`

#### `AccessibleSort`

```foundation
enum AccessibleSort
```

Variants:

- `None`
- `Ascending`
- `Descending`
- `Other`

#### `AccessibleState`

```foundation
enum AccessibleState
```

Variants:

- `Busy`
- `Checked`
- `Disabled`
- `Expanded`
- `Hidden`
- `Invalid`
- `Pressed`
- `Selected`
- `Visited`

#### `AccessibleTextContentChange`

```foundation
enum AccessibleTextContentChange
```

Variants:

- `Insert`
- `Remove`

#### `AccessibleTextGranularity`

```foundation
enum AccessibleTextGranularity
```

Variants:

- `Character`
- `Word`
- `Sentence`
- `Line`
- `Paragraph`

#### `AccessibleTristate`

```foundation
enum AccessibleTristate
```

Variants:

- `False`
- `True`
- `Mixed`

#### `AccessibleValueKind`

```foundation
enum AccessibleValueKind
```

Variants:

- `Undefined`
- `Boolean`
- `Tristate`
- `Token`
- `Integer`
- `Number`
- `String`
- `References`

#### `Align`

```foundation
enum Align
```

Variants:

- `Fill`
- `Start`
- `End`
- `Center`
- `BaselineFill`
- `Baseline`
- `BaselineCenter`

#### `ArrowType`

/ GtkArrowType.

```foundation
enum ArrowType
```

Variants:

- `Up`
- `Down`
- `Left`
- `Right`
- `None`

#### `AtspiComponentLayer`

/ AtspiComponentLayer.

```foundation
enum AtspiComponentLayer
```

Variants:

- `Invalid`
- `Background`
- `Canvas`
- `Widget`
- `Mdi`
- `Popup`
- `Overlay`
- `Window`

#### `AtspiCoordType`

/ AtspiCoordType.

```foundation
enum AtspiCoordType
```

Variants:

- `Screen`
- `Window`
- `Parent`

#### `AtspiLive`

/ AtspiLive.

```foundation
enum AtspiLive
```

Variants:

- `Polite`
- `Assertive`

#### `AtspiRelation`

/ AtspiRelationType.

```foundation
enum AtspiRelation
```

Variants:

- `Null`
- `LabelFor`
- `LabelledBy`
- `ControllerFor`
- `ControlledBy`
- `MemberOf`
- `TooltipFor`
- `NodeChildOf`
- `NodeParentOf`
- `Extended`
- `FlowsTo`
- `FlowsFrom`
- `SubwindowOf`
- `Embeds`
- `EmbeddedBy`
- `PopupFor`
- `ParentWindowOf`
- `DescriptionFor`
- `DescribedBy`
- `Details`
- `DetailsFor`
- `ErrorMessage`
- `ErrorFor`

#### `AtspiRole`

/ AtspiRole.

```foundation
enum AtspiRole
```

Variants:

- `Invalid`
- `AcceleratorLabel`
- `Alert`
- `Animation`
- `Arrow`
- `Calendar`
- `Canvas`
- `CheckBox`
- `CheckMenuItem`
- `ColorChooser`
- `ColumnHeader`
- `ComboBox`
- `DateEditor`
- `DesktopIcon`
- `DesktopFrame`
- `Dial`
- `Dialog`
- `DirectoryPane`
- `DrawingArea`
- `FileChooser`
- `Filler`
- `FocusTraversable`
- `FontChooser`
- `Frame`
- `GlassPane`
- `HtmlContainer`
- `Icon`
- `Image`
- `InternalFrame`
- `Label`
- `LayeredPane`
- `List`
- `ListItem`
- `Menu`
- `MenuBar`
- `MenuItem`
- `OptionPane`
- `PageTab`
- `PageTabList`
- `Panel`
- `PasswordText`
- `PopupMenu`
- `ProgressBar`
- `PushButton`
- `RadioButton`
- `RadioMenuItem`
- `RootPane`
- `RowHeader`
- `ScrollBar`
- `ScrollPane`
- `Separator`
- `Slider`
- `SpinButton`
- `SplitPane`
- `StatusBar`
- `Table`
- `TableCell`
- `TableColumnHeader`
- `TableRowHeader`
- `TearoffMenuItem`
- `Terminal`
- `Text`
- `ToggleButton`
- `ToolBar`
- `ToolTip`
- `Tree`
- `TreeTable`
- `Unknown`
- `Viewport`
- `Window`
- `Extended`
- `Header`
- `Footer`
- `Paragraph`
- `Ruler`
- `Application`
- `Autocomplete`
- `Editbar`
- `Embedded`
- `Entry`
- `Chart`
- `Caption`
- `DocumentFrame`
- `Heading`
- `Page`
- `Section`
- `RedundantObject`
- `Form`
- `Link`
- `InputMethodWindow`
- `TableRow`
- `TreeItem`
- `DocumentSpreadsheet`
- `DocumentPresentation`
- `DocumentText`
- `DocumentWeb`
- `DocumentEmail`
- `Comment`
- `ListBox`
- `Grouping`
- `ImageMap`
- `Notification`
- `InfoBar`
- `LevelBar`
- `TitleBar`
- `BlockQuote`
- `Audio`
- `Video`
- `Definition`
- `Article`
- `Landmark`
- `Log`
- `Marquee`
- `Math`
- `Rating`
- `Timer`
- `Static`
- `MathFraction`
- `MathRoot`
- `Subscript`
- `Superscript`
- `DescriptionList`
- `DescriptionTerm`
- `DescriptionValue`
- `Footnote`
- `ContentDeletion`
- `ContentInsertion`
- `Mark`
- `Suggestion`
- `PushButtonMenu`
- `Switch`

#### `AtspiScrollType`

/ AtspiScrollType.

```foundation
enum AtspiScrollType
```

Variants:

- `TopLeft`
- `BottomRight`
- `TopEdge`
- `BottomEdge`
- `LeftEdge`
- `RightEdge`
- `Anywhere`

#### `AtspiState`

/ AtspiStateType.

```foundation
enum AtspiState
```

Variants:

- `Invalid`
- `Active`
- `Armed`
- `Busy`
- `Checked`
- `Collapsed`
- `Defunct`
- `Editable`
- `Enabled`
- `Expandable`
- `Expanded`
- `Focusable`
- `Focused`
- `HasTooltip`
- `Horizontal`
- `Iconified`
- `Modal`
- `MultiLine`
- `Multiselectable`
- `Opaque`
- `Pressed`
- `Resizable`
- `Selectable`
- `Selected`
- `Sensitive`
- `Showing`
- `SingleLine`
- `Stale`
- `Transient`
- `Vertical`
- `Visible`
- `ManagesDescendants`
- `Indeterminate`
- `Required`
- `Truncated`
- `Animated`
- `InvalidEntry`
- `SupportsAutocompletion`
- `SelectableText`
- `IsDefault`
- `Visited`
- `Checkable`
- `HasPopup`
- `ReadOnly`

#### `AtspiTextBoundary`

/ AtspiTextBoundaryType.

```foundation
enum AtspiTextBoundary
```

Variants:

- `Char`
- `WordStart`
- `WordEnd`
- `SentenceStart`
- `SentenceEnd`
- `LineStart`
- `LineEnd`

#### `AtspiTextGranularity`

/ AtspiTextGranularity.

```foundation
enum AtspiTextGranularity
```

Variants:

- `Char`
- `Word`
- `Sentence`
- `Line`
- `Paragraph`

#### `AxisUse`

/ GdkAxisUse, in GDK order.

```foundation
enum AxisUse
```

Variants:

- `Ignore`
- `X`
- `Y`
- `DeltaX`
- `DeltaY`
- `Pressure`
- `XTilt`
- `YTilt`
- `Wheel`
- `Distance`
- `Rotation`
- `Slider`
- `Last`

#### `BackgroundEffect`

/ SitBackgroundEffect: the material a compositor draws behind a surface.

```foundation
enum BackgroundEffect
```

Variants:

- `Disabled`
- `Glass`
- `Blur`
- `Liquid`

#### `BaselinePosition`

```foundation
enum BaselinePosition
```

Variants:

- `Top`
- `Center`
- `Bottom`

#### `CanvasAntialias`

/ cairo_antialias_t.

```foundation
enum CanvasAntialias
```

Variants:

- `Default`
- `None`
- `Gray`
- `Subpixel`
- `Fast`
- `Good`
- `Best`

#### `CanvasExtend`

/ cairo_extend_t.

```foundation
enum CanvasExtend
```

Variants:

- `None`
- `Repeat`
- `Reflect`
- `Pad`

#### `CanvasFilter`

/ cairo_filter_t.

```foundation
enum CanvasFilter
```

Variants:

- `Fast`
- `Good`
- `Best`
- `Nearest`
- `Bilinear`
- `Gaussian`

#### `CanvasOperator`

/ cairo_operator_t: the operators a canvas composites with.

```foundation
enum CanvasOperator
```

Variants:

- `Clear`
- `Source`
- `Over`
- `Screen`
- `In`
- `Out`
- `Atop`
- `Dest`
- `DestOver`
- `DestIn`
- `DestOut`
- `DestAtop`
- `Xor`
- `Add`
- `Saturate`
- `Multiply`
- `Overlay`
- `Darken`
- `Lighten`
- `ColorDodge`
- `ColorBurn`
- `HardLight`
- `SoftLight`
- `Difference`
- `Exclusion`
- `HslHue`
- `HslSaturation`
- `HslColor`
- `HslLuminosity`

#### `ClipboardReadError`

/ The failure of an asynchronous clipboard operation.

```foundation
enum ClipboardReadError
```

Variants:

- `Cancelled`
- `Unsupported`
- `TransferFailed`
- `InvalidData`
- `WrongResult`

#### `ContentFit`

/ GtkContentFit.

```foundation
enum ContentFit
```

Variants:

- `Fill`
- `Contain`
- `Cover`
- `ScaleDown`

#### `CornerType`

/ GtkCornerType.

```foundation
enum CornerType
```

Variants:

- `TopLeft`
- `BottomLeft`
- `TopRight`
- `BottomRight`

#### `CrossingDirection`

/ GtkCrossingDirection.

```foundation
enum CrossingDirection
```

Variants:

- `In`
- `Out`

#### `CrossingMode`

/ GdkCrossingMode.

```foundation
enum CrossingMode
```

Variants:

- `Normal`
- `Grab`
- `Ungrab`
- `GtkGrab`
- `GtkUngrab`
- `StateChanged`
- `TouchBegin`
- `TouchEnd`
- `DeviceSwitch`

#### `CrossingType`

/ GtkCrossingType.

```foundation
enum CrossingType
```

Variants:

- `Pointer`
- `Focus`
- `Active`
- `Drop`

#### `DeviceToolType`

/ GdkDeviceToolType.

```foundation
enum DeviceToolType
```

Variants:

- `Unknown`
- `Pen`
- `Eraser`
- `Brush`
- `Pencil`
- `Airbrush`
- `Mouse`
- `Lens`

#### `DialogError`

/ GtkDialogError: the ways an asynchronous dialog operation ends without a result.

```foundation
enum DialogError
```

Variants:

- `Failed(String)`
- `Cancelled`
- `Dismissed`

#### `DirectionType`

/ The directions keyboard focus moves in.

```foundation
enum DirectionType
```

Variants:

- `TabForward`
- `TabBackward`
- `Up`
- `Down`
- `Left`
- `Right`

#### `EllipsizeMode`

```foundation
enum EllipsizeMode
```

Variants:

- `None`
- `Start`
- `Middle`
- `End`

#### `EntryIconPosition`

/ GtkEntryIconPosition.

```foundation
enum EntryIconPosition
```

Variants:

- `Primary`
- `Secondary`

#### `EventSequenceState`

/ GtkEventSequenceState.

```foundation
enum EventSequenceState
```

Variants:

- `None`
- `Claimed`
- `Denied`

#### `EventType`

/ GdkEventType, in GDK order.

```foundation
enum EventType
```

Variants:

- `Delete`
- `MotionNotify`
- `ButtonPress`
- `ButtonRelease`
- `KeyPress`
- `KeyRelease`
- `EnterNotify`
- `LeaveNotify`
- `FocusChange`
- `ProximityIn`
- `ProximityOut`
- `DragEnter`
- `DragLeave`
- `DragMotion`
- `DropStart`
- `Scroll`
- `GrabBroken`
- `TouchBegin`
- `TouchUpdate`
- `TouchEnd`
- `TouchCancel`
- `TouchpadSwipe`
- `TouchpadPinch`
- `PadButtonPress`
- `PadButtonRelease`
- `PadRing`
- `PadStrip`
- `PadGroupMode`
- `TouchpadHold`
- `PadDial`

#### `FillRule`

/ cairo_fill_rule_t.

```foundation
enum FillRule
```

Variants:

- `Winding`
- `EvenOdd`

#### `FilterChange`

/ GtkFilterChange.

```foundation
enum FilterChange
```

Variants:

- `Different`
- `LessStrict`
- `MoreStrict`
- `DifferentRewatch`
- `LessStrictRewatch`
- `MoreStrictRewatch`

#### `FilterMatch`

/ GtkFilterMatch.

```foundation
enum FilterMatch
```

Variants:

- `Some`
- `None`
- `All`

#### `FontLevel`

/ GtkFontLevel: how much of a font the dialog button chooses.

```foundation
enum FontLevel
```

Variants:

- `Family`
- `Face`
- `Font`
- `Features`

#### `FontStyle`

/ PangoStyle.

```foundation
enum FontStyle
```

Variants:

- `Normal`
- `Oblique`
- `Italic`

#### `FontWeight`

/ PangoWeight.

```foundation
enum FontWeight
```

Variants:

- `Thin`
- `Ultralight`
- `Light`
- `Semilight`
- `Book`
- `Normal`
- `Medium`
- `Semibold`
- `Bold`
- `Ultrabold`
- `Heavy`
- `Ultraheavy`

#### `GraphicsOffloadEnabled`

/ GtkGraphicsOffloadEnabled.

```foundation
enum GraphicsOffloadEnabled
```

Variants:

- `Enabled`
- `Disabled`

#### `IconSize`

/ GtkIconSize.

```foundation
enum IconSize
```

Variants:

- `Inherit`
- `Normal`
- `Large`

#### `ImageType`

/ GtkImageType.

```foundation
enum ImageType
```

Variants:

- `Empty`
- `IconName`
- `Gicon`
- `Paintable`

#### `InputPurpose`

/ GtkInputPurpose.

```foundation
enum InputPurpose
```

Variants:

- `FreeForm`
- `Alpha`
- `Digits`
- `Number`
- `Phone`
- `Url`
- `Email`
- `Name`
- `Password`
- `Pin`
- `Terminal`

#### `InputSource`

/ GdkInputSource.

```foundation
enum InputSource
```

Variants:

- `Mouse`
- `Pen`
- `Keyboard`
- `Touchscreen`
- `Touchpad`
- `Trackpoint`
- `TabletPad`

#### `Justification`

```foundation
enum Justification
```

Variants:

- `Left`
- `Right`
- `Center`
- `Fill`

#### `KeyMatch`

/ GdkKeyMatch.

```foundation
enum KeyMatch
```

Variants:

- `None`
- `Partial`
- `Exact`

#### `LaunchError`

```foundation
enum LaunchError
```

Variants:

- `Failed(String)`
- `Cancelled(String)`
- `Dismissed(String)`
- `Io(launchIoFailure)`

#### `LayerShellEdge`

/ The edge of a layer surface an anchor or margin applies to.

```foundation
enum LayerShellEdge
```

Variants:

- `Left`
- `Right`
- `Top`
- `Bottom`
- `EntryNumber`

#### `LayerShellKeyboardMode`

/ How a layer surface takes keyboard focus.

```foundation
enum LayerShellKeyboardMode
```

Variants:

- `None`
- `Exclusive`
- `OnDemand`
- `EntryNumber`

#### `LayerShellLayer`

/ The layer of a layer surface.

```foundation
enum LayerShellLayer
```

Variants:

- `Background`
- `Bottom`
- `Top`
- `Overlay`
- `EntryNumber`

#### `LayoutAlignment`

/ PangoAlignment.

```foundation
enum LayoutAlignment
```

Variants:

- `Left`
- `Center`
- `Right`

#### `LevelBarMode`

/ GtkLevelBarMode: one continuous block or one block per unit.

```foundation
enum LevelBarMode
```

Variants:

- `Continuous`
- `Discrete`

#### `LineCap`

/ cairo_line_cap_t.

```foundation
enum LineCap
```

Variants:

- `Butt`
- `Round`
- `Square`

#### `LineJoin`

/ cairo_line_join_t.

```foundation
enum LineJoin
```

Variants:

- `Miter`
- `Round`
- `Bevel`

#### `ListTabBehavior`

/ GtkListTabBehavior.

```foundation
enum ListTabBehavior
```

Variants:

- `All`
- `Item`
- `Cell`

#### `MaskMode`

/ GskMaskMode.

```foundation
enum MaskMode
```

Variants:

- `Alpha`
- `InvertedAlpha`
- `Luminance`
- `InvertedLuminance`

#### `MemoryFormat`

/ GdkMemoryFormat: the layouts NewMemoryTexture reads.

```foundation
enum MemoryFormat
```

Variants:

- `B8G8R8A8_PREMULTIPLIED`
- `A8R8G8B8_PREMULTIPLIED`
- `R8G8B8A8_PREMULTIPLIED`
- `B8G8R8A8`
- `A8R8G8B8`
- `R8G8B8A8`
- `A8B8G8R8`
- `R8G8B8`
- `B8G8R8`
- `R16G16B16`
- `R16G16B16A16_PREMULTIPLIED`
- `R16G16B16A16`
- `R16G16B16_FLOAT`
- `R16G16B16A16_FLOAT_PREMULTIPLIED`
- `R16G16B16A16_FLOAT`
- `R32G32B32_FLOAT`
- `R32G32B32A32_FLOAT_PREMULTIPLIED`
- `R32G32B32A32_FLOAT`
- `G8A8_PREMULTIPLIED`
- `G8A8`
- `G8`
- `G16A16_PREMULTIPLIED`
- `G16A16`
- `G16`
- `A8`
- `A16`
- `A16_FLOAT`
- `A32_FLOAT`
- `A8B8G8R8_PREMULTIPLIED`
- `B8G8R8X8`
- `X8R8G8B8`
- `R8G8B8X8`
- `X8B8G8R8`

#### `ModelItem`

/ One item of a list model; the item types the consumers keep in GListModel.

```foundation
enum ModelItem
```

Variants:

- `None`
- `Text(String)`
- `Widget(WidgetId)`
- `StackPage(WidgetId)`
- `TreeRow(u64)`
- `Controller(ControllerId)`
- `Number(i64)`
- `Key(u64)`

#### `MovementStep`

/ GtkMovementStep, the steps the list and flow box move-cursor signals use.

```foundation
enum MovementStep
```

Variants:

- `LogicalPositions`
- `VisualPositions`
- `Words`
- `DisplayLines`
- `DisplayLineEnds`
- `Paragraphs`
- `ParagraphEnds`
- `Pages`
- `BufferEnds`
- `HorizontalPages`

#### `NaturalWrapMode`

```foundation
enum NaturalWrapMode
```

Variants:

- `Inherit`
- `None`
- `Word`

#### `NodeClip`

```foundation
enum NodeClip
```

Variants:

- `Unclipped`
- `Rect(RoundedBox)`
- `Rounded(RoundedBox)`
- `RoundedCut(CutBox)`

#### `Ordering`

/ GtkOrdering.

```foundation
enum Ordering
```

Variants:

- `Smaller`
- `Equal`
- `Larger`

#### `Orientation`

```foundation
enum Orientation
```

Variants:

- `Horizontal`
- `Vertical`

#### `Overflow`

```foundation
enum Overflow
```

Variants:

- `Visible`
- `Hidden`

#### `PackType`

/ GtkPackType: the end of a box or header a widget is packed at.

```foundation
enum PackType
```

Variants:

- `Start`
- `End`

#### `PanDirection`

/ GtkPanDirection.

```foundation
enum PanDirection
```

Variants:

- `Left`
- `Right`
- `Up`
- `Down`

#### `PathElementKind`

/ cairo_path_data_type_t.

```foundation
enum PathElementKind
```

Variants:

- `MoveTo`
- `LineTo`
- `CurveTo`
- `ClosePath`

#### `PdfMetadata`

/ cairo_pdf_metadata_t.

```foundation
enum PdfMetadata
```

Variants:

- `Title`
- `Author`
- `Subject`
- `Keywords`
- `Creator`
- `CreateDate`
- `ModDate`

#### `PdfVersion`

/ cairo_pdf_version_t.

```foundation
enum PdfVersion
```

Variants:

- `Version14`
- `Version15`
- `Version16`
- `Version17`

#### `PolicyType`

/ GtkPolicyType.

```foundation
enum PolicyType
```

Variants:

- `Always`
- `Automatic`
- `Never`
- `External`

#### `PositionType`

```foundation
enum PositionType
```

Variants:

- `Left`
- `Right`
- `Top`
- `Bottom`

#### `ProgressState`

```foundation
enum ProgressState
```

Variants:

- `Before`
- `During`
- `After`

#### `PropagationLimit`

/ GtkPropagationLimit.

```foundation
enum PropagationLimit
```

Variants:

- `None`
- `SameNative`

#### `PropagationPhase`

/ GtkPropagationPhase.

```foundation
enum PropagationPhase
```

Variants:

- `None`
- `Capture`
- `Bubble`
- `Target`

#### `RevealerTransitionType`

```foundation
enum RevealerTransitionType
```

Variants:

- `None`
- `Crossfade`
- `SlideRight`
- `SlideLeft`
- `SlideUp`
- `SlideDown`
- `SwingRight`
- `SwingLeft`
- `SwingUp`
- `SwingDown`
- `FadeSlideRight`
- `FadeSlideLeft`
- `FadeSlideUp`
- `FadeSlideDown`

#### `ScrollDirection`

/ GdkScrollDirection.

```foundation
enum ScrollDirection
```

Variants:

- `Up`
- `Down`
- `Left`
- `Right`
- `Smooth`

#### `ScrollType`

/ GtkScrollType.

```foundation
enum ScrollType
```

Variants:

- `None`
- `Jump`
- `StepBackward`
- `StepForward`
- `PageBackward`
- `PageForward`
- `StepUp`
- `StepDown`
- `PageUp`
- `PageDown`
- `StepLeft`
- `StepRight`
- `PageLeft`
- `PageRight`
- `Start`
- `End`

#### `ScrollUnit`

/ GdkScrollUnit.

```foundation
enum ScrollUnit
```

Variants:

- `Wheel`
- `Surface`

#### `ScrollablePolicy`

/ GtkScrollablePolicy.

```foundation
enum ScrollablePolicy
```

Variants:

- `Minimum`
- `Natural`

#### `SelectionMode`

/ GtkSelectionMode.

```foundation
enum SelectionMode
```

Variants:

- `None`
- `Single`
- `Browse`
- `Multiple`

#### `ShortcutScope`

/ GtkShortcutScope.

```foundation
enum ShortcutScope
```

Variants:

- `Local`
- `Managed`
- `Global`

#### `SizeGroupMode`

/ GtkSizeGroupMode without the unused none.

```foundation
enum SizeGroupMode
```

Variants:

- `Horizontal`
- `Vertical`
- `Both`

#### `SizeRequestMode`

```foundation
enum SizeRequestMode
```

Variants:

- `HeightForWidth`
- `WidthForHeight`
- `ConstantSize`

#### `SortType`

/ GtkSortType.

```foundation
enum SortType
```

Variants:

- `Ascending`
- `Descending`

#### `SorterChange`

/ GtkSorterChange.

```foundation
enum SorterChange
```

Variants:

- `Different`
- `Inverted`
- `LessStrict`
- `MoreStrict`

#### `SorterOrder`

/ GtkSorterOrder.

```foundation
enum SorterOrder
```

Variants:

- `Partial`
- `None`
- `Total`

#### `SpinButtonUpdatePolicy`

/ GtkSpinButtonUpdatePolicy.

```foundation
enum SpinButtonUpdatePolicy
```

Variants:

- `Always`
- `IfValid`

#### `SpinType`

/ GtkSpinType.

```foundation
enum SpinType
```

Variants:

- `StepForward`
- `StepBackward`
- `PageForward`
- `PageBackward`
- `Home`
- `End`
- `UserDefined`

#### `StackTransitionType`

```foundation
enum StackTransitionType
```

Variants:

- `None`
- `Crossfade`
- `SlideRight`
- `SlideLeft`
- `SlideUp`
- `SlideDown`
- `SlideLeftRight`
- `SlideUpDown`
- `OverUp`
- `OverDown`
- `OverLeft`
- `OverRight`
- `UnderUp`
- `UnderDown`
- `UnderLeft`
- `UnderRight`
- `OverUpDown`
- `OverDownUp`
- `OverLeftRight`
- `OverRightLeft`
- `RotateLeft`
- `RotateRight`
- `RotateLeftRight`

#### `StringFilterMatchMode`

/ GtkStringFilterMatchMode.

```foundation
enum StringFilterMatchMode
```

Variants:

- `Exact`
- `Substring`
- `Prefix`

#### `SubpixelLayout`

/ wl_output.subpixel, as GdkSubpixelLayout.

```foundation
enum SubpixelLayout
```

Variants:

- `Unknown`
- `None`
- `HorizontalRgb`
- `HorizontalBgr`
- `VerticalRgb`
- `VerticalBgr`

#### `SurfaceFormat`

/ cairo_format_t.

```foundation
enum SurfaceFormat
```

Variants:

- `Argb32`
- `Rgb24`
- `A8`

#### `TabStopAlignment`

/ PangoTabAlign.

```foundation
enum TabStopAlignment
```

Variants:

- `Left`
- `Center`
- `Right`
- `Decimal`

#### `TextAttr`

```foundation
enum TextAttr
```

Variants:

- `FontDesc(String)`
- `Family(String)`
- `Style(String)`
- `Variant(String)`
- `Stretch(String)`
- `Underline(String)`
- `Overline(String)`
- `Gravity(String)`
- `GravityHint(String)`
- `TextTransform(String)`
- `FontScale(String)`
- `Language(String)`
- `FontFeatures(String)`
- `Weight(u32)`
- `ForegroundAlpha(u32)`
- `BackgroundAlpha(u32)`
- `Show(u32)`
- `Size(i64)`
- `AbsoluteSize(i64)`
- `Rise(i64)`
- `BaselineShift(i64)`
- `LetterSpacing(i64)`
- `AbsoluteLineHeight(i64)`
- `Scale(f64)`
- `LineHeight(f64)`
- `Strikethrough(bool)`
- `Fallback(bool)`
- `AllowBreaks(bool)`
- `InsertHyphens(bool)`
- `Word(bool)`
- `Sentence(bool)`
- `Foreground([3]u32)`
- `Background([3]u32)`
- `UnderlineColor([3]u32)`
- `OverlineColor([3]u32)`
- `StrikethroughColor([3]u32)`
- `Shape([8]i64)`

  / The ink and logical rectangles of a shape: x, y, width and height in pango units, from the baseline.

#### `TextDirection`

```foundation
enum TextDirection
```

Variants:

- `None`
- `Ltr`
- `Rtl`

#### `TextViewLayer`

/ GtkTextViewLayer: what is drawn under the text and what is drawn over it.

```foundation
enum TextViewLayer
```

Variants:

- `BelowText`
- `AboveText`

#### `TextWindowType`

/ GtkTextWindowType.

```foundation
enum TextWindowType
```

Variants:

- `Widget`
- `Text`
- `Left`
- `Right`
- `Top`
- `Bottom`

#### `ThemeColorMode`

/ How an application picks between the light and dark look.

```foundation
enum ThemeColorMode
```

Variants:

- `Dual`
- `Light`
- `Dark`

#### `TouchpadPhase`

/ GdkTouchpadGesturePhase.

```foundation
enum TouchpadPhase
```

Variants:

- `Begin`
- `Update`
- `End`
- `Cancel`

#### `WindowGravity`

/ GtkWindowGravity, including the anchors that follow the widget's text direction.

```foundation
enum WindowGravity
```

Variants:

- `TopLeft`
- `Top`
- `TopRight`
- `Left`
- `Center`
- `Right`
- `BottomLeft`
- `Bottom`
- `BottomRight`
- `TopStart`
- `TopEnd`
- `Start`
- `End`
- `BottomStart`
- `BottomEnd`

#### `WrapMode`

/ GtkWrapMode.

```foundation
enum WrapMode
```

Variants:

- `None`
- `Char`
- `Word`
- `WordChar`

### Contracts

#### `Editable`

/ GtkEditable: the interface of the widgets that edit one line of text; the wrappers delegate to their GtkText.

```foundation
contract Editable
```

Methods:

##### `DelegateGetAccessiblePlatformState`

/ gtk_editable_delegate_get_accessible_platform_state.

```foundation
fn DelegateGetAccessiblePlatformState(self, platformState AccessiblePlatformState) bool
```

##### `DeleteSelection`

/ gtk_editable_delete_selection.

```foundation
fn DeleteSelection(self) void
```

##### `DeleteText`

/ gtk_editable_delete_text.

```foundation
fn DeleteText(self, startPos i32, endPos i32) void
```

##### `EditableGetAlignment`

```foundation
fn EditableGetAlignment(self) f32
```

##### `EditableSetAlignment`

```foundation
fn EditableSetAlignment(self, xalign f32) void
```

##### `FinishDelegate`

/ gtk_editable_finish_delegate: the text stops forwarding its changes to this editable.

```foundation
fn FinishDelegate(self) void
```

##### `GetChars`

/ gtk_editable_get_chars.

```foundation
fn GetChars(self, startPos i32, endPos i32) String
```

##### `GetDelegate`

/ gtk_editable_get_delegate: the GtkText of a wrapper; a GtkText has none.

```foundation
fn GetDelegate(self) Option<EditableRef>
```

##### `GetEditable`

```foundation
fn GetEditable(self) bool
```

##### `GetEnableUndo`

```foundation
fn GetEnableUndo(self) bool
```

##### `GetMaxWidthChars`

```foundation
fn GetMaxWidthChars(self) i32
```

##### `GetPosition`

/ gtk_editable_get_position: the cursor end of the selection bounds.

```foundation
fn GetPosition(self) i32
```

##### `GetSelectionBounds`

/ gtk_editable_get_selection_bounds: none when nothing is selected.

```foundation
fn GetSelectionBounds(self) Option<EditableGetSelectionBoundsResult>
```

##### `GetText`

```foundation
fn GetText(self) String
```

##### `GetWidthChars`

```foundation
fn GetWidthChars(self) i32
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `InitDelegate`

/ gtk_editable_init_delegate: the text forwards its changed signal to this editable.

```foundation
fn InitDelegate(self) void
```

##### `InsertText`

/ gtk_editable_insert_text: the text goes in at position; the position after it comes back.

```foundation
fn InsertText(self, textValue String, length i32, position i32) i32
```

##### `OnChanged`

/ ::changed.

```foundation
fn OnChanged(self, $handler fn() void) Subscription
```

##### `SelectRegion`

/ gtk_editable_select_region.

```foundation
fn SelectRegion(self, startPos i32, endPos i32) void
```

##### `SetEditable`

```foundation
fn SetEditable(self, isEditable bool) void
```

##### `SetEnableUndo`

/ gtk_text_set_enable_undo.

```foundation
fn SetEnableUndo(self, enableUndo bool) void
```

##### `SetMaxWidthChars`

/ gtk_text_set_max_width_chars.

```foundation
fn SetMaxWidthChars(self, nChars i32) void
```

##### `SetPosition`

/ gtk_editable_set_position: an empty selection at position.

```foundation
fn SetPosition(self, position i32) void
```

##### `SetText`

/ gtk_editable_set_text on the text: gtk_text_set_text.

```foundation
fn SetText(self, textValue String) void
```

##### `SetWidthChars`

/ gtk_text_set_width_chars.

```foundation
fn SetWidthChars(self, nChars i32) void
```

#### `EventController`

/ GtkEventController.

```foundation
contract EventController
```

Methods:

##### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

##### `GetCurrentEvent`

/ gtk_event_controller_get_current_event.

```foundation
fn GetCurrentEvent(self) Option<InputEvent>
```

##### `GetCurrentEventDevice`

/ gtk_event_controller_get_current_event_device.

```foundation
fn GetCurrentEventDevice(self) Option<Device>
```

##### `GetCurrentEventState`

```foundation
fn GetCurrentEventState(self) u32
```

##### `GetCurrentEventTime`

```foundation
fn GetCurrentEventTime(self) u32
```

##### `GetName`

```foundation
fn GetName(self) String
```

##### `GetPropagationLimit`

```foundation
fn GetPropagationLimit(self) PropagationLimit
```

##### `GetPropagationPhase`

```foundation
fn GetPropagationPhase(self) PropagationPhase
```

##### `GetWidget`

```foundation
fn GetWidget(self) Option<WidgetRef>
```

##### `Reset`

```foundation
fn Reset(self) void
```

##### `SetName`

```foundation
fn SetName(self, name String) void
```

##### `SetPropagationLimit`

```foundation
fn SetPropagationLimit(self, limit PropagationLimit) void
```

##### `SetPropagationPhase`

```foundation
fn SetPropagationPhase(self, phase PropagationPhase) void
```

##### `SetStaticName`

/ gtk_event_controller_set_static_name.

```foundation
fn SetStaticName(self, name String) void
```

#### `Gesture`

/ GtkGesture.

```foundation
contract Gesture
```

Extends: `EventController`.

Methods:

##### `GetBoundingBox`

/ gtk_gesture_get_bounding_box: x, y, width and height around the points still down.

```foundation
fn GetBoundingBox(self) Option<[4]f64>
```

##### `GetBoundingBoxCenter`

/ gtk_gesture_get_bounding_box_center: the touchpad point of a touchpad gesture, else the centre of the box.

```foundation
fn GetBoundingBoxCenter(self) Option<EventPosition>
```

##### `GetDevice`

/ gtk_gesture_get_device.

```foundation
fn GetDevice(self) Option<Device>
```

##### `GetLastUpdatedSequence`

```foundation
fn GetLastUpdatedSequence(self) EventSequence
```

##### `GetPoint`

```foundation
fn GetPoint(self, sequence EventSequence) Option<[2]f64>
```

##### `GetSequenceState`

```foundation
fn GetSequenceState(self, sequence EventSequence) EventSequenceState
```

##### `GetSequences`

```foundation
fn GetSequences(self) own List<EventSequence>
```

##### `Group`

```foundation
fn Group(self, other ControllerId) void
```

##### `HandlesSequence`

```foundation
fn HandlesSequence(self, sequence EventSequence) bool
```

##### `IsActive`

```foundation
fn IsActive(self) bool
```

##### `IsGroupedWith`

```foundation
fn IsGroupedWith(self, other ControllerId) bool
```

##### `IsRecognized`

```foundation
fn IsRecognized(self) bool
```

##### `OnBegin`

```foundation
fn OnBegin(self, $handler fn(EventSequence) void) SignalHandler
```

##### `OnCancel`

```foundation
fn OnCancel(self, $handler fn(EventSequence) void) SignalHandler
```

##### `OnEnd`

```foundation
fn OnEnd(self, $handler fn(EventSequence) void) SignalHandler
```

##### `OnSequenceStateChanged`

```foundation
fn OnSequenceStateChanged(self, $handler fn(EventSequence, EventSequenceState) void) SignalHandler
```

##### `OnUpdate`

```foundation
fn OnUpdate(self, $handler fn(EventSequence) void) SignalHandler
```

##### `SetSequenceState`

```foundation
fn SetSequenceState(self, sequence EventSequence, value EventSequenceState) bool
```

##### `SetState`

```foundation
fn SetState(self, value EventSequenceState) bool
```

##### `Ungroup`

```foundation
fn Ungroup(self) void
```

#### `GestureSingle`

/ GtkGestureSingle.

```foundation
contract GestureSingle
```

Methods:

##### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

##### `GetButton`

```foundation
fn GetButton(self) u32
```

##### `GetCurrentButton`

```foundation
fn GetCurrentButton(self) u32
```

##### `GetCurrentSequence`

```foundation
fn GetCurrentSequence(self) EventSequence
```

##### `GetExclusive`

```foundation
fn GetExclusive(self) bool
```

##### `GetTouchOnly`

```foundation
fn GetTouchOnly(self) bool
```

##### `SetButton`

```foundation
fn SetButton(self, button u32) void
```

##### `SetExclusive`

```foundation
fn SetExclusive(self, exclusive bool) void
```

##### `SetTouchOnly`

```foundation
fn SetTouchOnly(self, touchOnly bool) void
```

#### `IsActionGroup`

/ The GActionGroup and GActionMap methods, shared by ActionGroup, Application and ApplicationWindow.

```foundation
contract IsActionGroup
```

Methods:

##### `ActivateAction`

/ g_action_group_activate_action.

```foundation
fn ActivateAction(self, name String, parameter Option<Variant>) void
```

##### `AddAction`

/ g_action_map_add_action.

```foundation
fn AddAction(self, item SimpleAction) void
```

##### `ChangeActionState`

/ g_action_group_change_action_state.

```foundation
fn ChangeActionState(self, name String, value Variant) void
```

##### `GetActionEnabled`

/ g_action_group_get_action_enabled.

```foundation
fn GetActionEnabled(self, name String) bool
```

##### `GetActionParameterType`

/ g_action_group_get_action_parameter_type.

```foundation
fn GetActionParameterType(self, name String) Option<String>
```

##### `GetActionState`

/ g_action_group_get_action_state.

```foundation
fn GetActionState(self, name String) Option<Variant>
```

##### `GetActionStateHint`

/ g_action_group_get_action_state_hint.

```foundation
fn GetActionStateHint(self, name String) Option<Variant>
```

##### `GetActionStateType`

/ g_action_group_get_action_state_type.

```foundation
fn GetActionStateType(self, name String) Option<String>
```

##### `GroupHandle`

```foundation
fn GroupHandle(self) WidgetId
```

##### `HasAction`

/ g_action_group_has_action.

```foundation
fn HasAction(self, name String) bool
```

##### `ListActions`

/ g_action_group_list_actions.

```foundation
fn ListActions(self) own List<String>
```

##### `LookupAction`

/ g_action_map_lookup_action.

```foundation
fn LookupAction(self, name String) Option<SimpleAction>
```

##### `OnActionAdded`

/ GActionGroup::action-added.

```foundation
fn OnActionAdded(self, $handler fn(String) void) Subscription
```

##### `OnActionEnabledChanged`

/ GActionGroup::action-enabled-changed.

```foundation
fn OnActionEnabledChanged(self, $handler fn(String, bool) void) Subscription
```

##### `OnActionRemoved`

/ GActionGroup::action-removed.

```foundation
fn OnActionRemoved(self, $handler fn(String) void) Subscription
```

##### `OnActionStateChanged`

/ GActionGroup::action-state-changed.

```foundation
fn OnActionStateChanged(self, $handler fn(String, Variant) void) Subscription
```

##### `RemoveAction`

/ g_action_map_remove_action.

```foundation
fn RemoveAction(self, name String) void
```

#### `IsActionable`

/ The GtkActionable methods.

```foundation
contract IsActionable
```

Methods:

##### `GetActionName`

/ gtk_actionable_get_action_name.

```foundation
fn GetActionName(self) String
```

##### `GetActionTargetValue`

/ gtk_actionable_get_action_target_value.

```foundation
fn GetActionTargetValue(self) Option<Variant>
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `SetActionName`

/ gtk_actionable_set_action_name; an empty name unsets it.

```foundation
fn SetActionName(self, actionName String) void
```

##### `SetActionTargetValue`

/ gtk_actionable_set_action_target_value.

```foundation
fn SetActionTargetValue(self, target Option<Variant>) void
```

##### `SetDetailedActionName`

/ gtk_actionable_set_detailed_action_name.

```foundation
fn SetDetailedActionName(self, detailedActionName String) void
```

#### `IsApplication`

/ The GtkApplication methods.

```foundation
contract IsApplication
```

Methods:

##### `AddWindow`

/ gtk_application_add_window.

```foundation
fn AddWindow(self, window IsWindow) void
```

##### `ApplicationIdentifier`

```foundation
fn ApplicationIdentifier(self) String
```

##### `GetAccelsForAction`

/ gtk_application_get_accels_for_action.

```foundation
fn GetAccelsForAction(self, detailedActionName String) own List<String>
```

##### `GetActionsForAccel`

/ gtk_application_get_actions_for_accel.

```foundation
fn GetActionsForAccel(self, accel String) own List<String>
```

##### `GetActiveWindow`

/ gtk_application_get_active_window.

```foundation
fn GetActiveWindow(self) Option<Window>
```

##### `GetDBusObjectPath`

/ g_application_get_dbus_object_path: empty unless the application is registered on the session bus.

```foundation
fn GetDBusObjectPath(self) String
```

##### `GetMenubar`

/ gtk_application_get_menubar.

```foundation
fn GetMenubar(self) Option<MenuModel>
```

##### `GetWindowById`

/ gtk_application_get_window_by_id.

```foundation
fn GetWindowById(self, id u32) Option<Window>
```

##### `GetWindows`

/ gtk_application_get_windows, most recently focused first.

```foundation
fn GetWindows(self) own List<Window>
```

##### `Inhibit`

/ gtk_application_inhibit.

```foundation
fn Inhibit(self, window IsWindow, flags u32, reason String) u32
```

##### `ListActionDescriptions`

/ gtk_application_list_action_descriptions.

```foundation
fn ListActionDescriptions(self) own List<String>
```

##### `OnActiveWindowChanged`

/ notify::active-window: the most recently focused window changed.

```foundation
fn OnActiveWindowChanged(self, $handler fn() void) Subscription
```

##### `OnMenubarChanged`

/ notify::menubar.

```foundation
fn OnMenubarChanged(self, $handler fn() void) Subscription
```

##### `OnWindowAdded`

/ The window-added signal.

```foundation
fn OnWindowAdded(self, $handler fn(Window) void) Subscription
```

##### `OnWindowRemoved`

/ The window-removed signal.

```foundation
fn OnWindowRemoved(self, $handler fn(Window) void) Subscription
```

##### `RemoveWindow`

/ gtk_application_remove_window.

```foundation
fn RemoveWindow(self, window IsWindow) void
```

##### `SetAccelsForAction`

/ gtk_application_set_accels_for_action.

```foundation
fn SetAccelsForAction(self, detailedActionName String, accels [String]) void
```

##### `SetMenubar`

/ gtk_application_set_menubar: the menu bar of the application's windows, exported for the shell's global menu.

```foundation
fn SetMenubar(self, menubar IsMenuModel) void
```

##### `Uninhibit`

/ gtk_application_uninhibit.

```foundation
fn Uninhibit(self, cookie u32) void
```

##### `UnsetMenubar`

/ gtk_application_set_menubar with no menu: the application has no menubar.

```foundation
fn UnsetMenubar(self) void
```

#### `IsApplicationWindow`

/ The ApplicationWindow methods.

```foundation
contract IsApplicationWindow
```

Methods:

##### `GetId`

/ gtk_application_window_get_id: 0 until the window joins an application.

```foundation
fn GetId(self) u32
```

##### `GetShowMenubar`

/ gtk_application_window_get_show_menubar.

```foundation
fn GetShowMenubar(self) bool
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `SetShowMenubar`

/ gtk_application_window_set_show_menubar.

```foundation
fn SetShowMenubar(self, showMenubar bool) void
```

#### `IsBitset`

/ The GtkBitset methods.

```foundation
contract IsBitset
```

Methods:

##### `Add`

/ gtk_bitset_add.

```foundation
fn Add(self, valueValue u32) bool
```

##### `AddRange`

/ gtk_bitset_add_range.

```foundation
fn AddRange(self, start u32, nItems u32) void
```

##### `AddRangeClosed`

/ gtk_bitset_add_range_closed.

```foundation
fn AddRangeClosed(self, first u32, last u32) void
```

##### `AddRectangle`

/ gtk_bitset_add_rectangle.

```foundation
fn AddRectangle(self, start u32, width u32, height u32, stride u32) void
```

##### `BitsetHandle`

```foundation
fn BitsetHandle(self) [2]u32
```

##### `Contains`

/ gtk_bitset_contains.

```foundation
fn Contains(self, valueValue u32) bool
```

##### `Copy`

/ gtk_bitset_copy.

```foundation
fn Copy(self) Bitset
```

##### `Difference`

/ gtk_bitset_difference: the symmetric difference.

```foundation
fn Difference(self, other IsBitset) void
```

##### `Equals`

/ gtk_bitset_equals.

```foundation
fn Equals(self, other IsBitset) bool
```

##### `GetMaximum`

/ gtk_bitset_get_maximum.

```foundation
fn GetMaximum(self) u32
```

##### `GetMinimum`

/ gtk_bitset_get_minimum.

```foundation
fn GetMinimum(self) u32
```

##### `GetNth`

/ gtk_bitset_get_nth: 0 past the end.

```foundation
fn GetNth(self, nth u32) u32
```

##### `GetSize`

/ gtk_bitset_get_size.

```foundation
fn GetSize(self) u64
```

##### `GetSizeInRange`

/ gtk_bitset_get_size_in_range.

```foundation
fn GetSizeInRange(self, first u32, last u32) u64
```

##### `Intersect`

/ gtk_bitset_intersect.

```foundation
fn Intersect(self, other IsBitset) void
```

##### `IsEmpty`

/ gtk_bitset_is_empty.

```foundation
fn IsEmpty(self) bool
```

##### `Remove`

/ gtk_bitset_remove.

```foundation
fn Remove(self, valueValue u32) bool
```

##### `RemoveAll`

/ gtk_bitset_remove_all.

```foundation
fn RemoveAll(self) void
```

##### `RemoveRange`

/ gtk_bitset_remove_range.

```foundation
fn RemoveRange(self, start u32, nItems u32) void
```

##### `RemoveRangeClosed`

/ gtk_bitset_remove_range_closed.

```foundation
fn RemoveRangeClosed(self, first u32, last u32) void
```

##### `RemoveRectangle`

/ gtk_bitset_remove_rectangle.

```foundation
fn RemoveRectangle(self, start u32, width u32, height u32, stride u32) void
```

##### `ShiftLeft`

/ gtk_bitset_shift_left.

```foundation
fn ShiftLeft(self, amount u32) void
```

##### `ShiftRight`

/ gtk_bitset_shift_right.

```foundation
fn ShiftRight(self, amount u32) void
```

##### `Splice`

/ gtk_bitset_splice.

```foundation
fn Splice(self, position u32, removed u32, added u32) void
```

##### `Subtract`

/ gtk_bitset_subtract.

```foundation
fn Subtract(self, other IsBitset) void
```

##### `Union`

/ gtk_bitset_union.

```foundation
fn Union(self, other IsBitset) void
```

#### `IsColumnViewColumn`

/ GtkColumnViewColumn: the title, factory, width and sorter of one column.

```foundation
contract IsColumnViewColumn
```

Methods:

##### `ColumnHandle`

```foundation
fn ColumnHandle(self) WidgetId
```

##### `GetColumnView`

```foundation
fn GetColumnView(self) Option<ColumnView>
```

##### `GetExpand`

```foundation
fn GetExpand(self) bool
```

##### `GetFactory`

```foundation
fn GetFactory(self) Option<ListItemFactory>
```

##### `GetFixedWidth`

```foundation
fn GetFixedWidth(self) i32
```

##### `GetHeaderMenu`

/ gtk_column_view_column_get_header_menu.

```foundation
fn GetHeaderMenu(self) Option<MenuModel>
```

##### `GetId`

```foundation
fn GetId(self) String
```

##### `GetResizable`

```foundation
fn GetResizable(self) bool
```

##### `GetSorter`

```foundation
fn GetSorter(self) Option<Sorter>
```

##### `GetTitle`

```foundation
fn GetTitle(self) String
```

##### `GetVisible`

```foundation
fn GetVisible(self) bool
```

##### `OnHeaderMenu`

/ notify::header-menu.

```foundation
fn OnHeaderMenu(self, $handler fn() void) Subscription
```

##### `SetExpand`

```foundation
fn SetExpand(self, expand bool) void
```

##### `SetFactory`

/ gtk_column_view_column_set_factory: the cells made later use it.

```foundation
fn SetFactory(self, factory IsListItemFactory) void
```

##### `SetFixedWidth`

```foundation
fn SetFixedWidth(self, fixedWidth i32) void
```

##### `SetHeaderMenu`

/ gtk_column_view_column_set_header_menu.

```foundation
fn SetHeaderMenu(self, menu IsMenuModel) void
```

##### `SetId`

```foundation
fn SetId(self, id String) void
```

##### `SetResizable`

```foundation
fn SetResizable(self, resizable bool) void
```

##### `SetSorter`

/ gtk_column_view_column_set_sorter: the title shows the sort indicator.

```foundation
fn SetSorter(self, sorter IsSorter) void
```

##### `SetTitle`

/ gtk_column_view_column_set_title: the title label follows.

```foundation
fn SetTitle(self, title String) void
```

##### `SetVisible`

/ gtk_column_view_column_set_visible: the title and every cell follow.

```foundation
fn SetVisible(self, visible bool) void
```

##### `UnsetFactory`

```foundation
fn UnsetFactory(self) void
```

##### `UnsetHeaderMenu`

```foundation
fn UnsetHeaderMenu(self) void
```

##### `UnsetSorter`

```foundation
fn UnsetSorter(self) void
```

#### `IsDropDown`

/ GtkDropDown.

```foundation
contract IsDropDown
```

Methods:

##### `GetEnableSearch`

/ gtk_drop_down_get_enable_search.

```foundation
fn GetEnableSearch(self) bool
```

##### `GetFactory`

/ gtk_drop_down_get_factory.

```foundation
fn GetFactory(self) Option<ListItemFactory>
```

##### `GetHeaderFactory`

/ gtk_drop_down_get_header_factory.

```foundation
fn GetHeaderFactory(self) Option<ListItemFactory>
```

##### `GetListFactory`

/ gtk_drop_down_get_list_factory.

```foundation
fn GetListFactory(self) Option<ListItemFactory>
```

##### `GetModel`

/ gtk_drop_down_get_model.

```foundation
fn GetModel(self) Option<ListModel>
```

##### `GetSearchMatchMode`

/ gtk_drop_down_get_search_match_mode.

```foundation
fn GetSearchMatchMode(self) StringFilterMatchMode
```

##### `GetSelected`

/ gtk_drop_down_get_selected.

```foundation
fn GetSelected(self) u32
```

##### `GetSelectedItem`

/ gtk_drop_down_get_selected_item.

```foundation
fn GetSelectedItem(self) Option<ModelItem>
```

##### `GetShowArrow`

/ gtk_drop_down_get_show_arrow.

```foundation
fn GetShowArrow(self) bool
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

##### `OnModelNotify`

/ notify::model.

```foundation
fn OnModelNotify(self, $handler fn() void) Subscription
```

##### `OnSelectedNotify`

/ notify::selected and notify::selected-item.

```foundation
fn OnSelectedNotify(self, $handler fn() void) Subscription
```

##### `SetEnableSearch`

/ gtk_drop_down_set_enable_search.

```foundation
fn SetEnableSearch(self, enableSearch bool) void
```

##### `SetExpression`

/ gtk_drop_down_set_expression.

```foundation
fn SetExpression(self, $expression fn(ModelItem) String) void
```

##### `SetFactory`

/ gtk_drop_down_set_factory.

```foundation
fn SetFactory(self, factory IsListItemFactory) void
```

##### `SetHeaderFactory`

/ gtk_drop_down_set_header_factory.

```foundation
fn SetHeaderFactory(self, factory IsListItemFactory) void
```

##### `SetListFactory`

/ gtk_drop_down_set_list_factory.

```foundation
fn SetListFactory(self, factory IsListItemFactory) void
```

##### `SetModel`

/ gtk_drop_down_set_model.

```foundation
fn SetModel(self, model IsListModel) void
```

##### `SetSearchMatchMode`

/ gtk_drop_down_set_search_match_mode.

```foundation
fn SetSearchMatchMode(self, searchMatchMode StringFilterMatchMode) void
```

##### `SetSelected`

/ gtk_drop_down_set_selected.

```foundation
fn SetSelected(self, position u32) void
```

##### `SetShowArrow`

/ gtk_drop_down_set_show_arrow.

```foundation
fn SetShowArrow(self, showArrow bool) void
```

##### `UnsetExpression`

/ gtk_drop_down_set_expression with no expression.

```foundation
fn UnsetExpression(self) void
```

##### `UnsetFactory`

/ gtk_drop_down_set_factory with no factory.

```foundation
fn UnsetFactory(self) void
```

##### `UnsetHeaderFactory`

/ gtk_drop_down_set_header_factory with no factory.

```foundation
fn UnsetHeaderFactory(self) void
```

##### `UnsetListFactory`

/ gtk_drop_down_set_list_factory with no factory.

```foundation
fn UnsetListFactory(self) void
```

##### `UnsetModel`

/ gtk_drop_down_set_model with no model.

```foundation
fn UnsetModel(self) void
```

#### `IsFilter`

/ The GtkFilter methods.

```foundation
contract IsFilter
```

Methods:

##### `Changed`

/ gtk_filter_changed.

```foundation
fn Changed(self, change FilterChange) void
```

##### `FilterHandle`

```foundation
fn FilterHandle(self) WidgetId
```

##### `GetStrictness`

/ gtk_filter_get_strictness.

```foundation
fn GetStrictness(self) FilterMatch
```

##### `Match`

/ gtk_filter_match.

```foundation
fn Match(self, item ModelItem) bool
```

##### `OnChanged`

/ GtkFilter::changed.

```foundation
fn OnChanged(self, $handler fn(FilterChange) void) Subscription
```

#### `IsGraphicsOffload`

/ The public GtkGraphicsOffload methods.

```foundation
contract IsGraphicsOffload
```

Methods:

##### `GetBlackBackground`

/ gtk_graphics_offload_get_black_background.

```foundation
fn GetBlackBackground(self) bool
```

##### `GetChild`

/ gtk_graphics_offload_get_child.

```foundation
fn GetChild(self) Option<WidgetRef>
```

##### `GetEnabled`

/ gtk_graphics_offload_get_enabled.

```foundation
fn GetEnabled(self) GraphicsOffloadEnabled
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `SetBlackBackground`

/ gtk_graphics_offload_set_black_background.

```foundation
fn SetBlackBackground(self, value bool) void
```

##### `SetChild`

/ gtk_graphics_offload_set_child.

```foundation
fn SetChild(self, child Widget) void
```

##### `SetEnabled`

/ gtk_graphics_offload_set_enabled.

```foundation
fn SetEnabled(self, enabled GraphicsOffloadEnabled) void
```

#### `IsHeaderBar`

```foundation
contract IsHeaderBar
```

Methods:

##### `GetDecorationLayout`

/ gtk_header_bar_get_decoration_layout.

```foundation
fn GetDecorationLayout(self) Option<String>
```

##### `GetShowTitleButtons`

/ gtk_header_bar_get_show_title_buttons.

```foundation
fn GetShowTitleButtons(self) bool
```

##### `GetTitleWidget`

/ gtk_header_bar_get_title_widget.

```foundation
fn GetTitleWidget(self) Option<WidgetRef>
```

##### `GetUseNativeControls`

/ gtk_header_bar_get_use_native_controls.

```foundation
fn GetUseNativeControls(self) bool
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `PackEnd`

/ gtk_header_bar_pack_end.

```foundation
fn PackEnd(self, child Widget) void
```

##### `PackStart`

/ gtk_header_bar_pack_start.

```foundation
fn PackStart(self, child Widget) void
```

##### `Remove`

/ gtk_header_bar_remove: a packed child or the title widget leaves the bar.

```foundation
fn Remove(self, child Widget) void
```

##### `SetDecorationLayout`

/ gtk_header_bar_set_decoration_layout, bound to both window controls.

```foundation
fn SetDecorationLayout(self, layout Option<String>) void
```

##### `SetShowTitleButtons`

/ gtk_header_bar_set_show_title_buttons.

```foundation
fn SetShowTitleButtons(self, setting bool) void
```

##### `SetTitleWidget`

/ gtk_header_bar_set_title_widget: none brings back the title label.

```foundation
fn SetTitleWidget(self, titleWidget Option<WidgetRef>) void
```

##### `SetUseNativeControls`

/ gtk_header_bar_set_use_native_controls: only macOS draws native controls.

```foundation
fn SetUseNativeControls(self, setting bool) void
```

#### `IsIconPaintable`

/ GtkIconPaintable.

```foundation
contract IsIconPaintable
```

Methods:

##### `GetFile`

/ gtk_icon_paintable_get_file.

```foundation
fn GetFile(self) Option<String>
```

##### `IsSymbolic`

/ gtk_icon_paintable_is_symbolic.

```foundation
fn IsSymbolic(self) bool
```

##### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

#### `IsIconTheme`

/ GtkIconTheme.

```foundation
contract IsIconTheme
```

Methods:

##### `AddResourcePath`

/ gtk_icon_theme_add_resource_path: path goes last.

```foundation
fn AddResourcePath(self, path String) void
```

##### `AddSearchPath`

/ gtk_icon_theme_add_search_path: path goes last.

```foundation
fn AddSearchPath(self, path String) void
```

##### `GetDisplay`

/ gtk_icon_theme_get_display: the display theme belongs to the display, a new theme to none.

```foundation
fn GetDisplay(self) Option<Display>
```

##### `GetIconNames`

/ gtk_icon_theme_get_icon_names: every name in the loaded themes and the unthemed icons.

```foundation
fn GetIconNames(self) own List<String>
```

##### `GetResourcePath`

/ gtk_icon_theme_get_resource_path.

```foundation
fn GetResourcePath(self) own List<String>
```

##### `GetSearchPath`

/ gtk_icon_theme_get_search_path.

```foundation
fn GetSearchPath(self) own List<String>
```

##### `GetThemeName`

/ gtk_icon_theme_get_theme_name: the custom name, the settings name for the display theme,
/ otherwise none.

```foundation
fn GetThemeName(self) String
```

##### `HasGicon`

/ gtk_icon_theme_has_gicon: any icon but a themed one counts as present.

```foundation
fn HasGicon(self, &gicon Icon) bool
```

##### `HasIcon`

/ gtk_icon_theme_has_icon. An absent name is looked for again when a directory of the
/ theme changed, so an application installed a moment ago has its icon.

```foundation
fn HasIcon(self, iconName String) bool
```

##### `IconThemeIndex`

```foundation
fn IconThemeIndex(self) u32
```

##### `LookupByGicon`

/ gtk_icon_theme_lookup_by_gicon: a file icon loads its file, a themed icon looks up its names,
/ anything else is image-missing.

```foundation
fn LookupByGicon(self, &gicon Icon, size i32, scale i32, direction TextDirection, flags u32) IconPaintable
```

##### `LookupIcon`

/ gtk_icon_theme_lookup_icon: the first of iconName and fallbacks the themes have, else
/ image-missing.

```foundation
fn LookupIcon(self, iconName String, fallbacks [String], size i32, scale i32, direction TextDirection, flags u32) IconPaintable
```

##### `OnChanged`

/ ::changed: the theme or one of its directories changed.

```foundation
fn OnChanged(self, $handler fn() void) Subscription
```

##### `SetResourcePath`

/ gtk_icon_theme_set_resource_path.

```foundation
fn SetResourcePath(self, path [String]) void
```

##### `SetSearchPath`

/ gtk_icon_theme_set_search_path.

```foundation
fn SetSearchPath(self, path [String]) void
```

##### `SetThemeName`

/ gtk_icon_theme_set_theme_name: a custom name stops following the settings; an empty name
/ follows them again. The display theme takes its name from the settings only.

```foundation
fn SetThemeName(self, themeName String) void
```

#### `IsImage`

/ The icon-size surface of GtkImage.

```foundation
contract IsImage
```

Methods:

##### `Clear`

/ gtk_image_clear.

```foundation
fn Clear(self) void
```

##### `GetGicon`

/ gtk_image_get_gicon: a copy of the GIcon of a GICON image.

```foundation
fn GetGicon(self) Option<Icon>
```

##### `GetIconName`

/ gtk_image_get_icon_name: the name of an ICON_NAME image, empty otherwise.

```foundation
fn GetIconName(self) String
```

##### `GetIconSize`

/ gtk_image_get_icon_size.

```foundation
fn GetIconSize(self) IconSize
```

##### `GetPaintable`

/ gtk_image_get_paintable.

```foundation
fn GetPaintable(self) Option<Paintable>
```

##### `GetPixelSize`

/ gtk_image_get_pixel_size.

```foundation
fn GetPixelSize(self) i32
```

##### `GetStorageType`

/ gtk_image_get_storage_type.

```foundation
fn GetStorageType(self) ImageType
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `OnNotifyIconSize`

/ notify::icon-size.

```foundation
fn OnNotifyIconSize(self, $handler fn() void) Subscription
```

##### `SetFromFile`

/ gtk_image_set_from_file.

```foundation
fn SetFromFile(self, filename String) void
```

##### `SetFromGicon`

/ gtk_image_set_from_gicon.

```foundation
fn SetFromGicon(self, $icon Icon) void
```

##### `SetFromIconName`

/ gtk_image_set_from_icon_name.

```foundation
fn SetFromIconName(self, iconName String) void
```

##### `SetFromPaintable`

/ gtk_image_set_from_paintable.

```foundation
fn SetFromPaintable(self, paintable IsPaintable) void
```

##### `SetFromResource`

/ gtk_image_set_from_resource.

```foundation
fn SetFromResource(self, resourcePath String) void
```

##### `SetIconSize`

/ gtk_image_set_icon_size.

```foundation
fn SetIconSize(self, iconSize IconSize) void
```

##### `SetPixelSize`

/ gtk_image_set_pixel_size.

```foundation
fn SetPixelSize(self, pixelSize i32) void
```

##### `UnsetFromGicon`

/ gtk_image_set_from_gicon with no icon.

```foundation
fn UnsetFromGicon(self) void
```

##### `UnsetFromPaintable`

/ gtk_image_set_from_paintable (image, NULL).

```foundation
fn UnsetFromPaintable(self) void
```

#### `IsLayoutManager`

/ GtkLayoutManager.

```foundation
contract IsLayoutManager
```

Methods:

##### `Allocate`

/ gtk_layout_manager_allocate allocates the contents with the supplied width, height and baseline.

```foundation
fn Allocate(self, widget Widget, width i32, height i32, baseline i32) void
```

##### `GetLayoutChild`

/ gtk_layout_manager_get_layout_child.

```foundation
fn GetLayoutChild(self, child Widget) Option<LayoutChild>
```

##### `GetRequestMode`

/ gtk_layout_manager_get_request_mode.

```foundation
fn GetRequestMode(self) SizeRequestMode
```

##### `GetWidget`

/ gtk_layout_manager_get_widget.

```foundation
fn GetWidget(self) Option<WidgetRef>
```

##### `LayoutChanged`

/ gtk_layout_manager_layout_changed.

```foundation
fn LayoutChanged(self) void
```

##### `LayoutManagerId`

```foundation
fn LayoutManagerId(self) u64
```

##### `Measure`

/ gtk_layout_manager_measure measures the widget's contents, before CSS box adjustments.

```foundation
fn Measure(self, widget Widget, orientation Orientation, forSize i32) CustomMeasure
```

#### `IsLevelBar`

/ The GtkLevelBar methods.

```foundation
contract IsLevelBar
```

Methods:

##### `AddOffsetValue`

/ gtk_level_bar_add_offset_value.

```foundation
fn AddOffsetValue(self, name String, valueValue f64) void
```

##### `GetInverted`

```foundation
fn GetInverted(self) bool
```

##### `GetMaxValue`

```foundation
fn GetMaxValue(self) f64
```

##### `GetMinValue`

```foundation
fn GetMinValue(self) f64
```

##### `GetMode`

```foundation
fn GetMode(self) LevelBarMode
```

##### `GetOffsetValue`

/ gtk_level_bar_get_offset_value.

```foundation
fn GetOffsetValue(self, name String) Option<f64>
```

##### `GetValue`

```foundation
fn GetValue(self) f64
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `OnOffsetChanged`

/ The offset-changed signal, with the name of the offset that changed.

```foundation
fn OnOffsetChanged(self, $handler fn(String) void) Subscription
```

##### `RemoveOffsetValue`

/ gtk_level_bar_remove_offset_value.

```foundation
fn RemoveOffsetValue(self, name String) void
```

##### `SetInverted`

/ gtk_level_bar_set_inverted.

```foundation
fn SetInverted(self, inverted bool) void
```

##### `SetMaxValue`

/ gtk_level_bar_set_max_value.

```foundation
fn SetMaxValue(self, valueValue f64) void
```

##### `SetMinValue`

/ gtk_level_bar_set_min_value.

```foundation
fn SetMinValue(self, valueValue f64) void
```

##### `SetMode`

/ gtk_level_bar_set_mode.

```foundation
fn SetMode(self, mode LevelBarMode) void
```

##### `SetValue`

/ gtk_level_bar_set_value.

```foundation
fn SetValue(self, valueValue f64) void
```

#### `IsListItemFactory`

/ GtkListItemFactory: makes and updates the widgets of list items.

```foundation
contract IsListItemFactory
```

Methods:

##### `AsListItemFactory`

/ The factory as a plain GtkListItemFactory handle.

```foundation
fn AsListItemFactory(self) ListItemFactory
```

##### `FactoryHandle`

```foundation
fn FactoryHandle(self) WidgetId
```

#### `IsListModel`

/ The GListModel methods every list model shares.

```foundation
contract IsListModel
```

Methods:

##### `AsListModel`

/ The model as a plain GListModel handle.

```foundation
fn AsListModel(self) ListModel
```

##### `GetItem`

/ g_list_model_get_item.

```foundation
fn GetItem(self, position u32) Option<ModelItem>
```

##### `GetNItems`

/ g_list_model_get_n_items.

```foundation
fn GetNItems(self) u32
```

##### `GetObject`

/ g_list_model_get_object.

```foundation
fn GetObject(self, position u32) Option<ModelItem>
```

##### `GetSection`

/ gtk_section_model_get_section: models without sections are one section.

```foundation
fn GetSection(self, position u32) SectionModelGetSectionResult
```

##### `ItemsChanged`

/ g_list_model_items_changed.

```foundation
fn ItemsChanged(self, position u32, removed u32, added u32) void
```

##### `ModelHandle`

```foundation
fn ModelHandle(self) WidgetId
```

##### `OnItemsChanged`

/ GListModel::items-changed.

```foundation
fn OnItemsChanged(self, $handler fn(u32, u32, u32) void) Subscription
```

##### `OnSectionsChanged`

/ GtkSectionModel::sections-changed.

```foundation
fn OnSectionsChanged(self, $handler fn(u32, u32) void) Subscription
```

##### `SectionsChanged`

/ gtk_section_model_sections_changed.

```foundation
fn SectionsChanged(self, position u32, nItems u32) void
```

#### `IsMediaControls`

/ The public GtkMediaControls methods.

```foundation
contract IsMediaControls
```

Methods:

##### `GetMediaStream`

/ gtk_media_controls_get_media_stream.

```foundation
fn GetMediaStream(self) Option<MediaStream>
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `SetMediaStream`

/ gtk_media_controls_set_media_stream.

```foundation
fn SetMediaStream(self, stream IsMediaStream) void
```

##### `UnsetMediaStream`

/ gtk_media_controls_set_media_stream (self, NULL).

```foundation
fn UnsetMediaStream(self) void
```

#### `IsMediaFile`

/ GtkMediaFile: a media stream that plays a file or resource through the chosen extension.

```foundation
contract IsMediaFile
```

Methods:

##### `Clear`

/ gtk_media_file_clear.

```foundation
fn Clear(self) void
```

##### `GetFile`

/ gtk_media_file_get_file.

```foundation
fn GetFile(self) Option<String>
```

##### `MediaStreamId`

```foundation
fn MediaStreamId(self) PaintableId
```

##### `OnNotifyFile`

/ notify::file.

```foundation
fn OnNotifyFile(self, $handler fn() void) Subscription
```

##### `SetFile`

/ gtk_media_file_set_file: the file is a path or a resource:// location.

```foundation
fn SetFile(self, file String) void
```

##### `SetFilename`

/ gtk_media_file_set_filename.

```foundation
fn SetFilename(self, filename String) void
```

##### `SetResource`

/ gtk_media_file_set_resource.

```foundation
fn SetResource(self, resourcePath String) void
```

##### `UnsetFile`

/ gtk_media_file_set_file (self, NULL).

```foundation
fn UnsetFile(self) void
```

#### `IsMediaStream`

/ GtkMediaStream: the state machine shared by every media stream.

```foundation
contract IsMediaStream
```

Methods:

##### `Ended`

/ gtk_media_stream_ended.

```foundation
fn Ended(self) void
```

##### `Error`

/ gtk_media_stream_error.

```foundation
fn Error(self, domain String, code i32, message String) void
```

##### `Gerror`

/ gtk_media_stream_gerror: the first error sticks, playback pauses and a seek fails.

```foundation
fn Gerror(self, error MediaError) void
```

##### `GetDuration`

/ gtk_media_stream_get_duration.

```foundation
fn GetDuration(self) i64
```

##### `GetEnded`

/ gtk_media_stream_get_ended.

```foundation
fn GetEnded(self) bool
```

##### `GetError`

/ gtk_media_stream_get_error.

```foundation
fn GetError(self) Option<MediaError>
```

##### `GetLoop`

/ gtk_media_stream_get_loop.

```foundation
fn GetLoop(self) bool
```

##### `GetMuted`

/ gtk_media_stream_get_muted.

```foundation
fn GetMuted(self) bool
```

##### `GetPlaying`

/ gtk_media_stream_get_playing.

```foundation
fn GetPlaying(self) bool
```

##### `GetTimestamp`

/ gtk_media_stream_get_timestamp.

```foundation
fn GetTimestamp(self) i64
```

##### `GetVolume`

/ gtk_media_stream_get_volume.

```foundation
fn GetVolume(self) f64
```

##### `HasAudio`

/ gtk_media_stream_has_audio.

```foundation
fn HasAudio(self) bool
```

##### `HasVideo`

/ gtk_media_stream_has_video.

```foundation
fn HasVideo(self) bool
```

##### `IsPrepared`

/ gtk_media_stream_is_prepared.

```foundation
fn IsPrepared(self) bool
```

##### `IsSeekable`

/ gtk_media_stream_is_seekable.

```foundation
fn IsSeekable(self) bool
```

##### `IsSeeking`

/ gtk_media_stream_is_seeking.

```foundation
fn IsSeeking(self) bool
```

##### `MediaStreamId`

```foundation
fn MediaStreamId(self) PaintableId
```

##### `OnNotifyDuration`

/ notify::duration.

```foundation
fn OnNotifyDuration(self, $handler fn() void) Subscription
```

##### `OnNotifyEnded`

/ notify::ended.

```foundation
fn OnNotifyEnded(self, $handler fn() void) Subscription
```

##### `OnNotifyError`

/ notify::error.

```foundation
fn OnNotifyError(self, $handler fn() void) Subscription
```

##### `OnNotifyHasAudio`

/ notify::has-audio.

```foundation
fn OnNotifyHasAudio(self, $handler fn() void) Subscription
```

##### `OnNotifyHasVideo`

/ notify::has-video.

```foundation
fn OnNotifyHasVideo(self, $handler fn() void) Subscription
```

##### `OnNotifyLoop`

/ notify::loop.

```foundation
fn OnNotifyLoop(self, $handler fn() void) Subscription
```

##### `OnNotifyMuted`

/ notify::muted.

```foundation
fn OnNotifyMuted(self, $handler fn() void) Subscription
```

##### `OnNotifyPlaying`

/ notify::playing.

```foundation
fn OnNotifyPlaying(self, $handler fn() void) Subscription
```

##### `OnNotifyPrepared`

/ notify::prepared.

```foundation
fn OnNotifyPrepared(self, $handler fn() void) Subscription
```

##### `OnNotifySeekable`

/ notify::seekable.

```foundation
fn OnNotifySeekable(self, $handler fn() void) Subscription
```

##### `OnNotifySeeking`

/ notify::seeking.

```foundation
fn OnNotifySeeking(self, $handler fn() void) Subscription
```

##### `OnNotifyTimestamp`

/ notify::timestamp.

```foundation
fn OnNotifyTimestamp(self, $handler fn() void) Subscription
```

##### `OnNotifyVolume`

/ notify::volume.

```foundation
fn OnNotifyVolume(self, $handler fn() void) Subscription
```

##### `Pause`

/ gtk_media_stream_pause.

```foundation
fn Pause(self) void
```

##### `Play`

/ gtk_media_stream_play.

```foundation
fn Play(self) void
```

##### `Prepared`

/ gtk_media_stream_prepared.

```foundation
fn Prepared(self, hasAudio bool, hasVideo bool, seekable bool, duration i64) void
```

##### `Realize`

/ gtk_media_stream_realize: the stream stays alive until the matching unrealize.

```foundation
fn Realize(self, surface Widget) void
```

##### `Seek`

/ gtk_media_stream_seek.

```foundation
fn Seek(self, timestamp i64) void
```

##### `SeekFailed`

/ gtk_media_stream_seek_failed.

```foundation
fn SeekFailed(self) void
```

##### `SeekSuccess`

/ gtk_media_stream_seek_success.

```foundation
fn SeekSuccess(self) void
```

##### `SetFramePaintable`

/ The paintable that shows the stream's current frame; implementations call it per frame.

```foundation
fn SetFramePaintable(self, frame IsPaintable) void
```

##### `SetLoop`

/ gtk_media_stream_set_loop.

```foundation
fn SetLoop(self, loop bool) void
```

##### `SetMuted`

/ gtk_media_stream_set_muted.

```foundation
fn SetMuted(self, muted bool) void
```

##### `SetPlaying`

/ gtk_media_stream_set_playing.

```foundation
fn SetPlaying(self, playing bool) void
```

##### `SetVolume`

/ gtk_media_stream_set_volume.

```foundation
fn SetVolume(self, volume f64) void
```

##### `StreamEnded`

/ gtk_media_stream_stream_ended.

```foundation
fn StreamEnded(self) void
```

##### `StreamPrepared`

/ gtk_media_stream_stream_prepared.

```foundation
fn StreamPrepared(self, hasAudio bool, hasVideo bool, seekable bool, duration i64) void
```

##### `StreamUnprepared`

/ gtk_media_stream_stream_unprepared.

```foundation
fn StreamUnprepared(self) void
```

##### `TypeName`

/ G_OBJECT_TYPE_NAME of the stream.

```foundation
fn TypeName(self) String
```

##### `Unprepared`

/ gtk_media_stream_unprepared.

```foundation
fn Unprepared(self) void
```

##### `Unrealize`

/ gtk_media_stream_unrealize.

```foundation
fn Unrealize(self, surface Widget) void
```

##### `Update`

/ gtk_media_stream_update.

```foundation
fn Update(self, timestamp i64) void
```

#### `IsMenuButton`

/ GtkMenuButton.

```foundation
contract IsMenuButton
```

Methods:

##### `GetActive`

/ gtk_menu_button_get_active.

```foundation
fn GetActive(self) bool
```

##### `GetAlwaysShowArrow`

/ gtk_menu_button_get_always_show_arrow.

```foundation
fn GetAlwaysShowArrow(self) bool
```

##### `GetCanShrink`

/ gtk_menu_button_get_can_shrink.

```foundation
fn GetCanShrink(self) bool
```

##### `GetChild`

/ gtk_menu_button_get_child.

```foundation
fn GetChild(self) Option<WidgetRef>
```

##### `GetHasFrame`

/ gtk_menu_button_get_has_frame.

```foundation
fn GetHasFrame(self) bool
```

##### `GetIconName`

/ gtk_menu_button_get_icon_name.

```foundation
fn GetIconName(self) String
```

##### `GetLabel`

/ gtk_menu_button_get_label.

```foundation
fn GetLabel(self) String
```

##### `GetMenuModel`

/ gtk_menu_button_get_menu_model.

```foundation
fn GetMenuModel(self) Option<MenuModel>
```

##### `GetPopover`

/ gtk_menu_button_get_popover.

```foundation
fn GetPopover(self) Option<Popover>
```

##### `GetPrimary`

/ gtk_menu_button_get_primary.

```foundation
fn GetPrimary(self) bool
```

##### `GetUseUnderline`

/ gtk_menu_button_get_use_underline.

```foundation
fn GetUseUnderline(self) bool
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `MenuButtonGetDirection`

/ gtk_menu_button_get_direction.

```foundation
fn MenuButtonGetDirection(self) ArrowType
```

##### `MenuButtonSetDirection`

/ gtk_menu_button_set_direction.

```foundation
fn MenuButtonSetDirection(self, direction ArrowType) void
```

##### `OnActivate`

/ ::activate.

```foundation
fn OnActivate(self, $handler fn() void) Subscription
```

##### `Popdown`

/ gtk_menu_button_popdown.

```foundation
fn Popdown(self) void
```

##### `Popup`

/ gtk_menu_button_popup.

```foundation
fn Popup(self) void
```

##### `SetActive`

/ gtk_menu_button_set_active.

```foundation
fn SetActive(self, active bool) void
```

##### `SetAlwaysShowArrow`

/ gtk_menu_button_set_always_show_arrow.

```foundation
fn SetAlwaysShowArrow(self, alwaysShowArrow bool) void
```

##### `SetCanShrink`

/ gtk_menu_button_set_can_shrink.

```foundation
fn SetCanShrink(self, canShrink bool) void
```

##### `SetChild`

/ gtk_menu_button_set_child.

```foundation
fn SetChild(self, child Widget) void
```

##### `SetCreatePopupFunc`

/ gtk_menu_button_set_create_popup_func.

```foundation
fn SetCreatePopupFunc(self, $func fn(MenuButton) void) void
```

##### `SetHasFrame`

/ gtk_menu_button_set_has_frame.

```foundation
fn SetHasFrame(self, hasFrame bool) void
```

##### `SetIconName`

/ gtk_menu_button_set_icon_name.

```foundation
fn SetIconName(self, iconName String) void
```

##### `SetLabel`

/ gtk_menu_button_set_label.

```foundation
fn SetLabel(self, label String) void
```

##### `SetMenuModel`

/ gtk_menu_button_set_menu_model.

```foundation
fn SetMenuModel(self, menuModel IsMenuModel) void
```

##### `SetPopover`

/ gtk_menu_button_set_popover.

```foundation
fn SetPopover(self, popover IsPopover) void
```

##### `SetPrimary`

/ gtk_menu_button_set_primary.

```foundation
fn SetPrimary(self, primary bool) void
```

##### `SetUseUnderline`

/ gtk_menu_button_set_use_underline.

```foundation
fn SetUseUnderline(self, useUnderline bool) void
```

##### `UnsetChild`

/ gtk_menu_button_set_child with no child.

```foundation
fn UnsetChild(self) void
```

##### `UnsetMenuModel`

/ gtk_menu_button_set_menu_model with no model.

```foundation
fn UnsetMenuModel(self) void
```

##### `UnsetPopover`

/ gtk_menu_button_set_popover with no popover.

```foundation
fn UnsetPopover(self) void
```

#### `IsMenuModel`

/ The GMenuModel methods.

```foundation
contract IsMenuModel
```

Methods:

##### `GetItemAttribute`

/ g_menu_model_get_item_attribute with the "s" format.

```foundation
fn GetItemAttribute(self, itemIndex i32, attributeName String) Option<String>
```

##### `GetItemAttributeValue`

/ g_menu_model_get_item_attribute_value.

```foundation
fn GetItemAttributeValue(self, itemIndex i32, attributeName String, expectedType Option<String>) Option<Variant>
```

##### `GetItemLink`

/ g_menu_model_get_item_link.

```foundation
fn GetItemLink(self, itemIndex i32, link String) Option<MenuModel>
```

##### `GetNItems`

/ g_menu_model_get_n_items.

```foundation
fn GetNItems(self) i32
```

##### `IsMutable`

/ g_menu_model_is_mutable.

```foundation
fn IsMutable(self) bool
```

##### `ItemsChanged`

/ g_menu_model_items_changed.

```foundation
fn ItemsChanged(self, position i32, removed i32, added i32) void
```

##### `IterateItemAttributes`

/ g_menu_model_iterate_item_attributes.

```foundation
fn IterateItemAttributes(self, itemIndex i32) MenuAttributeIter
```

##### `IterateItemLinks`

/ g_menu_model_iterate_item_links.

```foundation
fn IterateItemLinks(self, itemIndex i32) MenuLinkIter
```

##### `MenuModelHandle`

```foundation
fn MenuModelHandle(self) WidgetId
```

##### `OnItemsChanged`

/ GMenuModel::items-changed.

```foundation
fn OnItemsChanged(self, $handler fn(i32, i32, i32) void) Subscription
```

#### `IsPaintable`

/ GdkPaintable: an object that draws itself at any size and tells its users when it changes.

```foundation
contract IsPaintable
```

Methods:

##### `AsPaintable`

/ GDK_PAINTABLE: the same live paintable as a plain GdkPaintable.

```foundation
fn AsPaintable(self) Paintable
```

##### `ComputeConcreteSize`

/ gdk_paintable_compute_concrete_size: width then height.

```foundation
fn ComputeConcreteSize(self, specifiedWidth f64, specifiedHeight f64, defaultWidth f64, defaultHeight f64) [2]f64
```

##### `GetCurrentImage`

```foundation
fn GetCurrentImage(self) Paintable
```

##### `GetFlags`

```foundation
fn GetFlags(self) u32
```

##### `GetIntrinsicAspectRatio`

```foundation
fn GetIntrinsicAspectRatio(self) f64
```

##### `GetIntrinsicHeight`

```foundation
fn GetIntrinsicHeight(self) i32
```

##### `GetIntrinsicWidth`

```foundation
fn GetIntrinsicWidth(self) i32
```

##### `InvalidateContents`

```foundation
fn InvalidateContents(self) void
```

##### `InvalidateSize`

```foundation
fn InvalidateSize(self) void
```

##### `OnInvalidateContents`

/ ::invalidate-contents.

```foundation
fn OnInvalidateContents(self, $handler fn() void) Subscription
```

##### `OnInvalidateSize`

/ ::invalidate-size.

```foundation
fn OnInvalidateSize(self, $handler fn() void) Subscription
```

##### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

#### `IsPicture`

/ The public GtkPicture methods.

```foundation
contract IsPicture
```

Methods:

##### `GetAlternativeText`

/ gtk_picture_get_alternative_text.

```foundation
fn GetAlternativeText(self) String
```

##### `GetCanShrink`

/ gtk_picture_get_can_shrink.

```foundation
fn GetCanShrink(self) bool
```

##### `GetContentFit`

/ gtk_picture_get_content_fit.

```foundation
fn GetContentFit(self) ContentFit
```

##### `GetFile`

/ gtk_picture_get_file.

```foundation
fn GetFile(self) Option<String>
```

##### `GetIsolateContents`

/ gtk_picture_get_isolate_contents.

```foundation
fn GetIsolateContents(self) bool
```

##### `GetKeepAspectRatio`

/ gtk_picture_get_keep_aspect_ratio.

```foundation
fn GetKeepAspectRatio(self) bool
```

##### `GetPaintable`

/ gtk_picture_get_paintable.

```foundation
fn GetPaintable(self) Option<Paintable>
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `OnNotifyContentFit`

/ notify::content-fit.

```foundation
fn OnNotifyContentFit(self, $handler fn() void) Subscription
```

##### `OnNotifyFile`

/ notify::file.

```foundation
fn OnNotifyFile(self, $handler fn() void) Subscription
```

##### `OnNotifyPaintable`

/ notify::paintable.

```foundation
fn OnNotifyPaintable(self, $handler fn() void) Subscription
```

##### `SetAlternativeText`

/ gtk_picture_set_alternative_text.

```foundation
fn SetAlternativeText(self, alternativeText String) void
```

##### `SetCanShrink`

/ gtk_picture_set_can_shrink.

```foundation
fn SetCanShrink(self, canShrink bool) void
```

##### `SetContentFit`

/ gtk_picture_set_content_fit.

```foundation
fn SetContentFit(self, contentFit ContentFit) void
```

##### `SetFile`

/ gtk_picture_set_file: a path or a resource:// location.

```foundation
fn SetFile(self, file String) void
```

##### `SetFilename`

/ gtk_picture_set_filename.

```foundation
fn SetFilename(self, filename String) void
```

##### `SetIsolateContents`

/ gtk_picture_set_isolate_contents.

```foundation
fn SetIsolateContents(self, isolateContents bool) void
```

##### `SetKeepAspectRatio`

/ gtk_picture_set_keep_aspect_ratio.

```foundation
fn SetKeepAspectRatio(self, keepAspectRatio bool) void
```

##### `SetPaintable`

/ gtk_picture_set_paintable.

```foundation
fn SetPaintable(self, paintable IsPaintable) void
```

##### `SetResource`

/ gtk_picture_set_resource.

```foundation
fn SetResource(self, resourcePath String) void
```

##### `UnsetAlternativeText`

/ gtk_picture_set_alternative_text (self, NULL).

```foundation
fn UnsetAlternativeText(self) void
```

##### `UnsetFile`

/ gtk_picture_set_file (self, NULL).

```foundation
fn UnsetFile(self) void
```

##### `UnsetPaintable`

/ gtk_picture_set_paintable (self, NULL).

```foundation
fn UnsetPaintable(self) void
```

#### `IsPopover`

/ The GtkPopover methods; PopoverMenu shares them.

```foundation
contract IsPopover
```

Methods:

##### `GetAutohide`

```foundation
fn GetAutohide(self) bool
```

##### `GetCascadePopdown`

```foundation
fn GetCascadePopdown(self) bool
```

##### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

##### `GetHasArrow`

```foundation
fn GetHasArrow(self) bool
```

##### `GetMnemonicsVisible`

```foundation
fn GetMnemonicsVisible(self) bool
```

##### `GetOffset`

```foundation
fn GetOffset(self) PopoverGetOffsetResult
```

##### `GetPointingTo`

/ The pointing rectangle, falling back to the parent's bounds when none was set.

```foundation
fn GetPointingTo(self) Option<Rectangle>
```

##### `GetPosition`

```foundation
fn GetPosition(self) PositionType
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `OnClosed`

```foundation
fn OnClosed(self, $handler fn() void) Subscription
```

##### `Popdown`

```foundation
fn Popdown(self) void
```

##### `Popup`

```foundation
fn Popup(self) void
```

##### `Present`

```foundation
fn Present(self) void
```

##### `SetAutohide`

```foundation
fn SetAutohide(self, autohide bool) void
```

##### `SetCascadePopdown`

```foundation
fn SetCascadePopdown(self, cascadePopdown bool) void
```

##### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

##### `SetDefaultWidget`

```foundation
fn SetDefaultWidget(self, widget Widget) void
```

##### `SetHasArrow`

```foundation
fn SetHasArrow(self, hasArrow bool) void
```

##### `SetMnemonicsVisible`

```foundation
fn SetMnemonicsVisible(self, mnemonicsVisible bool) void
```

##### `SetOffset`

```foundation
fn SetOffset(self, xOffset i32, yOffset i32) void
```

##### `SetPointingTo`

```foundation
fn SetPointingTo(self, rect Option<Rectangle>) void
```

##### `SetPosition`

```foundation
fn SetPosition(self, position PositionType) void
```

##### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

##### `UnsetDefaultWidget`

```foundation
fn UnsetDefaultWidget(self) void
```

#### `IsPopoverMenu`

/ GtkPopoverMenu.

```foundation
contract IsPopoverMenu
```

Methods:

##### `AddChild`

/ gtk_popover_menu_add_child.

```foundation
fn AddChild(self, child Widget, id String) bool
```

##### `GetFlags`

/ gtk_popover_menu_get_flags.

```foundation
fn GetFlags(self) u32
```

##### `GetMenuModel`

/ gtk_popover_menu_get_menu_model.

```foundation
fn GetMenuModel(self) Option<MenuModel>
```

##### `GetVisibleSubmenu`

/ The "visible-submenu" property.

```foundation
fn GetVisibleSubmenu(self) String
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `OnNotifyVisibleSubmenu`

/ notify::visible-submenu.

```foundation
fn OnNotifyVisibleSubmenu(self, $handler fn() void) Subscription
```

##### `RemoveChild`

/ gtk_popover_menu_remove_child.

```foundation
fn RemoveChild(self, child Widget) bool
```

##### `SetFlags`

/ gtk_popover_menu_set_flags.

```foundation
fn SetFlags(self, flags u32) void
```

##### `SetMenuModel`

/ gtk_popover_menu_set_menu_model.

```foundation
fn SetMenuModel(self, model IsMenuModel) void
```

##### `SetVisibleSubmenu`

/ The "visible-submenu" property.

```foundation
fn SetVisibleSubmenu(self, name String) void
```

##### `UnsetMenuModel`

/ gtk_popover_menu_set_menu_model with no model.

```foundation
fn UnsetMenuModel(self) void
```

#### `IsPopoverMenuBar`

/ GtkPopoverMenuBar.

```foundation
contract IsPopoverMenuBar
```

Methods:

##### `AddChild`

/ gtk_popover_menu_bar_add_child.

```foundation
fn AddChild(self, child Widget, id String) bool
```

##### `GetMenuModel`

/ gtk_popover_menu_bar_get_menu_model.

```foundation
fn GetMenuModel(self) Option<MenuModel>
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `RemoveChild`

/ gtk_popover_menu_bar_remove_child.

```foundation
fn RemoveChild(self, child Widget) bool
```

##### `SetMenuModel`

/ gtk_popover_menu_bar_set_menu_model.

```foundation
fn SetMenuModel(self, model IsMenuModel) void
```

##### `UnsetMenuModel`

/ gtk_popover_menu_bar_set_menu_model with no model.

```foundation
fn UnsetMenuModel(self) void
```

#### `IsProgressBar`

/ The GtkProgressBar methods.

```foundation
contract IsProgressBar
```

Methods:

##### `GetEllipsize`

```foundation
fn GetEllipsize(self) EllipsizeMode
```

##### `GetFraction`

```foundation
fn GetFraction(self) f64
```

##### `GetInverted`

```foundation
fn GetInverted(self) bool
```

##### `GetPulseStep`

```foundation
fn GetPulseStep(self) f64
```

##### `GetShowText`

```foundation
fn GetShowText(self) bool
```

##### `GetText`

```foundation
fn GetText(self) String
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `Pulse`

/ gtk_progress_bar_pulse: activity mode, and the pulse time recorded.

```foundation
fn Pulse(self) void
```

##### `SetEllipsize`

/ gtk_progress_bar_set_ellipsize: kept on the bar and given to its text label.

```foundation
fn SetEllipsize(self, mode EllipsizeMode) void
```

##### `SetFraction`

/ gtk_progress_bar_set_fraction: the bar leaves activity mode.

```foundation
fn SetFraction(self, fraction f64) void
```

##### `SetInverted`

/ gtk_progress_bar_set_inverted.

```foundation
fn SetInverted(self, inverted bool) void
```

##### `SetPulseStep`

```foundation
fn SetPulseStep(self, fraction f64) void
```

##### `SetShowText`

/ gtk_progress_bar_set_show_text: a "text" label goes first in the bar.

```foundation
fn SetShowText(self, showText bool) void
```

##### `SetText`

/ gtk_progress_bar_set_text.

```foundation
fn SetText(self, textValue String) void
```

#### `IsRange`

/ The GtkRange methods; Scale, and every widget built on a range, share them.

```foundation
contract IsRange
```

Methods:

##### `GetAdjustment`

/ gtk_range_get_adjustment.

```foundation
fn GetAdjustment(self) Adjustment
```

##### `GetFillLevel`

```foundation
fn GetFillLevel(self) f64
```

##### `GetFlippable`

```foundation
fn GetFlippable(self) bool
```

##### `GetInverted`

```foundation
fn GetInverted(self) bool
```

##### `GetRangeRect`

/ gtk_range_get_range_rect: the trough's bounds in the range.

```foundation
fn GetRangeRect(self) Rectangle
```

##### `GetRestrictToFillLevel`

```foundation
fn GetRestrictToFillLevel(self) bool
```

##### `GetRoundDigits`

```foundation
fn GetRoundDigits(self) i32
```

##### `GetShowFillLevel`

```foundation
fn GetShowFillLevel(self) bool
```

##### `GetSliderRange`

/ gtk_range_get_slider_range.

```foundation
fn GetSliderRange(self) RangeGetSliderRangeResult
```

##### `GetSliderSizeFixed`

```foundation
fn GetSliderSizeFixed(self) bool
```

##### `GetValue`

```foundation
fn GetValue(self) f64
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `OnChangeValue`

/ ::change-value: a handler returning true stops the value from changing.

```foundation
fn OnChangeValue(self, $handler fn(ScrollType, f64) bool) Subscription
```

##### `OnValueChanged`

/ ::value-changed.

```foundation
fn OnValueChanged(self, $handler fn() void) Subscription
```

##### `SetAdjustment`

/ gtk_range_set_adjustment.

```foundation
fn SetAdjustment(self, adjustment Adjustment) void
```

##### `SetFillLevel`

/ gtk_range_set_fill_level: a restricted value follows the new level.

```foundation
fn SetFillLevel(self, fillLevel f64) void
```

##### `SetFlippable`

/ gtk_range_set_flippable.

```foundation
fn SetFlippable(self, flippable bool) void
```

##### `SetIncrements`

/ gtk_range_set_increments.

```foundation
fn SetIncrements(self, step f64, page f64) void
```

##### `SetInverted`

/ gtk_range_set_inverted, with GtkScale's resort of its marks on notify::inverted.

```foundation
fn SetInverted(self, setting bool) void
```

##### `SetRange`

/ gtk_range_set_range: the value is first held to the fill level.

```foundation
fn SetRange(self, min f64, max f64) void
```

##### `SetRestrictToFillLevel`

/ gtk_range_set_restrict_to_fill_level.

```foundation
fn SetRestrictToFillLevel(self, restrictToFillLevel bool) void
```

##### `SetRoundDigits`

/ gtk_range_set_round_digits.

```foundation
fn SetRoundDigits(self, roundDigits i32) void
```

##### `SetShowFillLevel`

/ gtk_range_set_show_fill_level: the fill gizmo comes first in the trough.

```foundation
fn SetShowFillLevel(self, showFillLevel bool) void
```

##### `SetSliderSizeFixed`

/ gtk_range_set_slider_size_fixed.

```foundation
fn SetSliderSizeFixed(self, sizeFixed bool) void
```

##### `SetValue`

```foundation
fn SetValue(self, valueValue f64) void
```

#### `IsScale`

/ The GtkScale methods.

```foundation
contract IsScale
```

Methods:

##### `AddMark`

/ gtk_scale_add_mark.

```foundation
fn AddMark(self, value f64, position PositionType, markup Option<String>) void
```

##### `ClearMarks`

/ gtk_scale_clear_marks.

```foundation
fn ClearMarks(self) void
```

##### `GetDigits`

```foundation
fn GetDigits(self) i32
```

##### `GetDrawValue`

```foundation
fn GetDrawValue(self) bool
```

##### `GetHasOrigin`

```foundation
fn GetHasOrigin(self) bool
```

##### `GetLayoutOffsets`

/ gtk_scale_get_layout_offsets: the value label's position in the scale.

```foundation
fn GetLayoutOffsets(self) ScaleGetLayoutOffsetsResult
```

##### `GetValuePos`

```foundation
fn GetValuePos(self) PositionType
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `SetDigits`

/ gtk_scale_set_digits.

```foundation
fn SetDigits(self, digits i32) void
```

##### `SetDrawValue`

/ gtk_scale_set_draw_value: a "value" label goes first in the scale.

```foundation
fn SetDrawValue(self, drawValue bool) void
```

##### `SetFormatValueFunc`

/ gtk_scale_set_format_value_func: a function formats the drawn value.

```foundation
fn SetFormatValueFunc(self, $format fn(f64) String) void
```

##### `SetHasOrigin`

/ gtk_scale_set_has_origin.

```foundation
fn SetHasOrigin(self, hasOrigin bool) void
```

##### `SetValuePos`

/ gtk_scale_set_value_pos.

```foundation
fn SetValuePos(self, pos PositionType) void
```

#### `IsScaleButton`

/ The GtkScaleButton methods.

```foundation
contract IsScaleButton
```

Methods:

##### `GetActive`

/ gtk_scale_button_get_active.

```foundation
fn GetActive(self) bool
```

##### `GetAdjustment`

/ gtk_scale_button_get_adjustment.

```foundation
fn GetAdjustment(self) Adjustment
```

##### `GetHasFrame`

/ gtk_scale_button_get_has_frame.

```foundation
fn GetHasFrame(self) bool
```

##### `GetMinusButton`

/ gtk_scale_button_get_minus_button.

```foundation
fn GetMinusButton(self) Button
```

##### `GetPlusButton`

/ gtk_scale_button_get_plus_button.

```foundation
fn GetPlusButton(self) Button
```

##### `GetPopup`

/ gtk_scale_button_get_popup.

```foundation
fn GetPopup(self) Popover
```

##### `GetValue`

/ gtk_scale_button_get_value.

```foundation
fn GetValue(self) f64
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `OnPopdown`

/ ::popdown, before the class handler hides the dock.

```foundation
fn OnPopdown(self, $handler fn() void) Subscription
```

##### `OnPopup`

/ ::popup, before the class handler shows the dock.

```foundation
fn OnPopup(self, $handler fn() void) Subscription
```

##### `OnValueChanged`

/ ::value-changed with the new value.

```foundation
fn OnValueChanged(self, $handler fn(f64) void) Subscription
```

##### `Popdown`

/ Emits ::popdown.

```foundation
fn Popdown(self) void
```

##### `Popup`

/ Emits ::popup.

```foundation
fn Popup(self) void
```

##### `SetAdjustment`

/ gtk_scale_button_set_adjustment.

```foundation
fn SetAdjustment(self, adjustment Option<Adjustment>) void
```

##### `SetHasFrame`

/ gtk_scale_button_set_has_frame.

```foundation
fn SetHasFrame(self, hasFrame bool) void
```

##### `SetIcons`

/ gtk_scale_button_set_icons.

```foundation
fn SetIcons(self, icons [String]) void
```

##### `SetValue`

/ gtk_scale_button_set_value.

```foundation
fn SetValue(self, valueValue f64) void
```

#### `IsScrollInfo`

/ gtk_scroll_info_compute_for_orientation's two switches.

```foundation
contract IsScrollInfo
```

Methods:

##### `GetEnableHorizontal`

/ gtk_scroll_info_get_enable_horizontal.

```foundation
fn GetEnableHorizontal(self) bool
```

##### `GetEnableVertical`

/ gtk_scroll_info_get_enable_vertical.

```foundation
fn GetEnableVertical(self) bool
```

##### `ScrollInfoAxes`

```foundation
fn ScrollInfoAxes(self) [2]bool
```

#### `IsScrollable`

/ GtkScrollable.

```foundation
contract IsScrollable
```

Methods:

##### `GetBorder`

```foundation
fn GetBorder(self) Option<Border>
```

##### `GetHadjustment`

```foundation
fn GetHadjustment(self) Option<Adjustment>
```

##### `GetHscrollPolicy`

```foundation
fn GetHscrollPolicy(self) ScrollablePolicy
```

##### `GetVadjustment`

```foundation
fn GetVadjustment(self) Option<Adjustment>
```

##### `GetVscrollPolicy`

```foundation
fn GetVscrollPolicy(self) ScrollablePolicy
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `SetHadjustment`

```foundation
fn SetHadjustment(self, adjustment Adjustment) void
```

##### `SetHscrollPolicy`

```foundation
fn SetHscrollPolicy(self, policy ScrollablePolicy) void
```

##### `SetVadjustment`

```foundation
fn SetVadjustment(self, adjustment Adjustment) void
```

##### `SetVscrollPolicy`

```foundation
fn SetVscrollPolicy(self, policy ScrollablePolicy) void
```

##### `UnsetHadjustment`

```foundation
fn UnsetHadjustment(self) void
```

##### `UnsetVadjustment`

```foundation
fn UnsetVadjustment(self) void
```

#### `IsSelectionModel`

```foundation
contract IsSelectionModel
```

Extends: `IsListModel`.

Methods:

##### `AsSelectionModel`

/ The model as a plain GtkSelectionModel handle.

```foundation
fn AsSelectionModel(self) SelectionModel
```

##### `GetSelection`

/ gtk_selection_model_get_selection.

```foundation
fn GetSelection(self) Bitset
```

##### `GetSelectionInRange`

/ gtk_selection_model_get_selection_in_range.

```foundation
fn GetSelectionInRange(self, position u32, nItems u32) Bitset
```

##### `IsSelected`

/ gtk_selection_model_is_selected.

```foundation
fn IsSelected(self, position u32) bool
```

##### `OnSelectionChanged`

/ GtkSelectionModel::selection-changed.

```foundation
fn OnSelectionChanged(self, $handler fn(u32, u32) void) Subscription
```

##### `SelectAll`

/ gtk_selection_model_select_all.

```foundation
fn SelectAll(self) bool
```

##### `SelectItem`

/ gtk_selection_model_select_item.

```foundation
fn SelectItem(self, position u32, unselectRest bool) bool
```

##### `SelectRange`

/ gtk_selection_model_select_range.

```foundation
fn SelectRange(self, position u32, nItems u32, unselectRest bool) bool
```

##### `SelectionChanged`

/ gtk_selection_model_selection_changed.

```foundation
fn SelectionChanged(self, position u32, nItems u32) void
```

##### `SetSelection`

/ gtk_selection_model_set_selection.

```foundation
fn SetSelection(self, selected IsBitset, mask IsBitset) bool
```

##### `UnselectAll`

/ gtk_selection_model_unselect_all.

```foundation
fn UnselectAll(self) bool
```

##### `UnselectItem`

/ gtk_selection_model_unselect_item.

```foundation
fn UnselectItem(self, position u32) bool
```

##### `UnselectRange`

/ gtk_selection_model_unselect_range.

```foundation
fn UnselectRange(self, position u32, nItems u32) bool
```

#### `IsShortcut`

/ The GtkShortcut methods.

```foundation
contract IsShortcut
```

Methods:

##### `GetAction`

/ gtk_shortcut_get_action.

```foundation
fn GetAction(self) Option<ShortcutAction>
```

##### `GetTrigger`

/ gtk_shortcut_get_trigger.

```foundation
fn GetTrigger(self) Option<ShortcutTrigger>
```

##### `SetAction`

/ gtk_shortcut_set_action.

```foundation
fn SetAction(self, actionValue IsShortcutAction) void
```

##### `SetTrigger`

/ gtk_shortcut_set_trigger.

```foundation
fn SetTrigger(self, trigger IsShortcutTrigger) void
```

##### `ShortcutHandle`

```foundation
fn ShortcutHandle(self) u32
```

##### `UnsetAction`

/ gtk_shortcut_set_action with NULL: the nothing action.

```foundation
fn UnsetAction(self) void
```

##### `UnsetTrigger`

/ gtk_shortcut_set_trigger with NULL: the never trigger.

```foundation
fn UnsetTrigger(self) void
```

#### `IsShortcutAction`

/ The GtkShortcutAction methods.

```foundation
contract IsShortcutAction
```

Methods:

##### `ShortcutActionHandle`

```foundation
fn ShortcutActionHandle(self) u32
```

##### `ToString`

/ gtk_shortcut_action_to_string.

```foundation
fn ToString(self) String
```

#### `IsShortcutController`

/ The GtkShortcutController methods.

```foundation
contract IsShortcutController
```

Methods:

##### `AddShortcut`

/ gtk_shortcut_controller_add_shortcut.

```foundation
fn AddShortcut(self, shortcut IsShortcut) void
```

##### `ControllerId`

```foundation
fn ControllerId(self) ControllerId
```

##### `GetMnemonicsModifiers`

/ gtk_shortcut_controller_get_mnemonics_modifiers.

```foundation
fn GetMnemonicsModifiers(self) u32
```

##### `GetScope`

/ gtk_shortcut_controller_get_scope.

```foundation
fn GetScope(self) ShortcutScope
```

##### `RemoveShortcut`

/ gtk_shortcut_controller_remove_shortcut.

```foundation
fn RemoveShortcut(self, shortcut IsShortcut) void
```

##### `SetMnemonicsModifiers`

/ gtk_shortcut_controller_set_mnemonics_modifiers.

```foundation
fn SetMnemonicsModifiers(self, modifiers u32) void
```

##### `SetScope`

/ gtk_shortcut_controller_set_scope: a rooted controller moves between managers.

```foundation
fn SetScope(self, scope ShortcutScope) void
```

#### `IsShortcutTrigger`

/ The GtkShortcutTrigger methods.

```foundation
contract IsShortcutTrigger
```

Methods:

##### `Compare`

/ gtk_shortcut_trigger_compare.

```foundation
fn Compare(self, trigger2 IsShortcutTrigger) i32
```

##### `Equal`

/ gtk_shortcut_trigger_equal.

```foundation
fn Equal(self, trigger2 IsShortcutTrigger) bool
```

##### `Hash`

/ gtk_shortcut_trigger_hash.

```foundation
fn Hash(self) u32
```

##### `ToLabel`

/ gtk_shortcut_trigger_to_label.

```foundation
fn ToLabel(self, displayValue Display) String
```

##### `ToString`

/ gtk_shortcut_trigger_to_string.

```foundation
fn ToString(self) String
```

##### `Trigger`

/ gtk_shortcut_trigger_trigger.

```foundation
fn Trigger(self, event KeyEvent, enableMnemonics bool) KeyMatch
```

##### `TriggerHandle`

```foundation
fn TriggerHandle(self) u32
```

#### `IsSorter`

/ The GtkSorter methods.

```foundation
contract IsSorter
```

Methods:

##### `Changed`

/ gtk_sorter_changed.

```foundation
fn Changed(self, change SorterChange) void
```

##### `Compare`

/ gtk_sorter_compare.

```foundation
fn Compare(self, item1 ModelItem, item2 ModelItem) Ordering
```

##### `GetOrder`

/ gtk_sorter_get_order.

```foundation
fn GetOrder(self) SorterOrder
```

##### `OnChanged`

/ GtkSorter::changed.

```foundation
fn OnChanged(self, $handler fn(SorterChange) void) Subscription
```

##### `SorterHandle`

```foundation
fn SorterHandle(self) WidgetId
```

#### `IsSpinner`

/ The GtkSpinner methods.

```foundation
contract IsSpinner
```

Methods:

##### `GetSpinning`

```foundation
fn GetSpinning(self) bool
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `SetSpinning`

/ gtk_spinner_set_spinning.

```foundation
fn SetSpinning(self, spinning bool) void
```

##### `Start`

/ gtk_spinner_start.

```foundation
fn Start(self) void
```

##### `Stop`

/ gtk_spinner_stop.

```foundation
fn Stop(self) void
```

#### `IsStackSwitcher`

```foundation
contract IsStackSwitcher
```

Methods:

##### `GetStack`

/ gtk_stack_switcher_get_stack.

```foundation
fn GetStack(self) Option<Stack>
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `OnNotifyStack`

/ notify::stack.

```foundation
fn OnNotifyStack(self, $handler fn() void) Subscription
```

##### `SetStack`

/ gtk_stack_switcher_set_stack.

```foundation
fn SetStack(self, stack Option<Stack>) void
```

#### `IsTextChildAnchor`

/ GtkTextChildAnchor as a contract.

```foundation
contract IsTextChildAnchor
```

Methods:

##### `Anchor`

```foundation
fn Anchor(self) TextChildAnchor
```

##### `GetDeleted`

/ gtk_text_child_anchor_get_deleted.

```foundation
fn GetDeleted(self) bool
```

##### `GetWidgets`

/ gtk_text_child_anchor_get_widgets.

```foundation
fn GetWidgets(self) own List<WidgetRef>
```

#### `IsTextView`

/ GtkTextView as a contract.

```foundation
contract IsTextView
```

Extends: `IsScrollable`.

#### `IsVideo`

/ The public GtkVideo methods.

```foundation
contract IsVideo
```

Methods:

##### `GetAutoplay`

/ gtk_video_get_autoplay.

```foundation
fn GetAutoplay(self) bool
```

##### `GetFile`

/ gtk_video_get_file.

```foundation
fn GetFile(self) Option<String>
```

##### `GetGraphicsOffload`

/ gtk_video_get_graphics_offload.

```foundation
fn GetGraphicsOffload(self) GraphicsOffloadEnabled
```

##### `GetLoop`

/ gtk_video_get_loop.

```foundation
fn GetLoop(self) bool
```

##### `GetMediaStream`

/ gtk_video_get_media_stream.

```foundation
fn GetMediaStream(self) Option<MediaStream>
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `OnNotifyMediaStream`

/ notify::media-stream.

```foundation
fn OnNotifyMediaStream(self, $handler fn() void) Subscription
```

##### `SetAutoplay`

/ gtk_video_set_autoplay.

```foundation
fn SetAutoplay(self, autoplay bool) void
```

##### `SetFile`

/ gtk_video_set_file: a path or a resource:// location.

```foundation
fn SetFile(self, file String) void
```

##### `SetFilename`

/ gtk_video_set_filename.

```foundation
fn SetFilename(self, filename String) void
```

##### `SetGraphicsOffload`

/ gtk_video_set_graphics_offload.

```foundation
fn SetGraphicsOffload(self, enabled GraphicsOffloadEnabled) void
```

##### `SetLoop`

/ gtk_video_set_loop.

```foundation
fn SetLoop(self, loop bool) void
```

##### `SetMediaStream`

/ gtk_video_set_media_stream.

```foundation
fn SetMediaStream(self, stream IsMediaStream) void
```

##### `SetResource`

/ gtk_video_set_resource.

```foundation
fn SetResource(self, resourcePath String) void
```

##### `UnsetFile`

/ gtk_video_set_file (self, NULL).

```foundation
fn UnsetFile(self) void
```

##### `UnsetMediaStream`

/ gtk_video_set_media_stream (self, NULL).

```foundation
fn UnsetMediaStream(self) void
```

#### `IsWidgetPaintable`

/ GtkWidgetPaintable.

```foundation
contract IsWidgetPaintable
```

Methods:

##### `GetWidget`

/ gtk_widget_paintable_get_widget.

```foundation
fn GetWidget(self) Option<WidgetRef>
```

##### `OnNotifyWidget`

/ notify::widget.

```foundation
fn OnNotifyWidget(self, $handler fn() void) Subscription
```

##### `PaintableId`

```foundation
fn PaintableId(self) PaintableId
```

##### `SetWidget`

/ gtk_widget_paintable_set_widget.

```foundation
fn SetWidget(self, widget Widget) void
```

##### `UnsetWidget`

/ gtk_widget_paintable_set_widget (self, NULL).

```foundation
fn UnsetWidget(self) void
```

#### `IsWindow`

/ The GtkWindow methods, shared by every toplevel.

```foundation
contract IsWindow
```

Extends: `Widget`.

Methods:

##### `AsApplicationWindow`

/ GTK_APPLICATION_WINDOW: the window as an application window, when it is one.

```foundation
fn AsApplicationWindow(self) Option<ApplicationWindow>
```

##### `BeginMove`

/ gtk_window_begin_move_drag: the toplevel moves with the serial of the last press.

```foundation
fn BeginMove(self, seat Seat, button u32, x f64, y f64, timestamp u32) void
```

##### `Close`

/ gtk_window_close.

```foundation
fn Close(self) void
```

##### `Destroy`

/ gtk_window_destroy.

```foundation
fn Destroy(self) void
```

##### `Fullscreen`

```foundation
fn Fullscreen(self) void
```

##### `FullscreenOnMonitor`

/ gtk_window_fullscreen_on_monitor.

```foundation
fn FullscreenOnMonitor(self, monitor Monitor) void
```

##### `GetApplication`

/ gtk_window_get_application.

```foundation
fn GetApplication(self) Option<Application>
```

##### `GetChild`

```foundation
fn GetChild(self) Option<WidgetRef>
```

##### `GetDecorated`

```foundation
fn GetDecorated(self) bool
```

##### `GetDefaultHeight`

```foundation
fn GetDefaultHeight(self) i32
```

##### `GetDefaultSize`

/ gtk_window_get_default_size: the default size set on the window, 0 when unset.

```foundation
fn GetDefaultSize(self) WindowGetDefaultSizeResult
```

##### `GetDefaultWidget`

/ gtk_window_get_default_widget.

```foundation
fn GetDefaultWidget(self) Option<WidgetRef>
```

##### `GetDefaultWidth`

```foundation
fn GetDefaultWidth(self) i32
```

##### `GetDeletable`

/ gtk_window_get_deletable.

```foundation
fn GetDeletable(self) bool
```

##### `GetDestroyWithParent`

/ gtk_window_get_destroy_with_parent.

```foundation
fn GetDestroyWithParent(self) bool
```

##### `GetFocus`

/ The widget that has the window's focus.

```foundation
fn GetFocus(self) Option<WidgetRef>
```

##### `GetFocusVisible`

```foundation
fn GetFocusVisible(self) bool
```

##### `GetGravity`

/ gtk_window_get_gravity.

```foundation
fn GetGravity(self) WindowGravity
```

##### `GetGroup`

/ gtk_window_get_group.

```foundation
fn GetGroup(self) WindowGroup
```

##### `GetHandleMenubarAccel`

/ gtk_window_get_handle_menubar_accel.

```foundation
fn GetHandleMenubarAccel(self) bool
```

##### `GetHideOnClose`

```foundation
fn GetHideOnClose(self) bool
```

##### `GetIconName`

/ gtk_window_get_icon_name.

```foundation
fn GetIconName(self) String
```

##### `GetMnemonicsVisible`

/ gtk_window_get_mnemonics_visible.

```foundation
fn GetMnemonicsVisible(self) bool
```

##### `GetModal`

```foundation
fn GetModal(self) bool
```

##### `GetMonitor`

/ The monitor the window's surface is on: the last output it entered, else the first monitor.

```foundation
fn GetMonitor(self) Option<Monitor>
```

##### `GetRenderer`

/ gtk_native_get_renderer.

```foundation
fn GetRenderer(self) Option<Renderer>
```

##### `GetResizable`

```foundation
fn GetResizable(self) bool
```

##### `GetTitle`

```foundation
fn GetTitle(self) String
```

##### `GetTitlebar`

```foundation
fn GetTitlebar(self) Option<WidgetRef>
```

##### `GetTransientFor`

/ gtk_window_get_transient_for.

```foundation
fn GetTransientFor(self) Option<Window>
```

##### `HasGroup`

/ gtk_window_has_group.

```foundation
fn HasGroup(self) bool
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `IsActive`

/ gtk_window_is_active: whether the window has the keyboard, as the handlers of is-active see it.

```foundation
fn IsActive(self) bool
```

##### `IsFullscreen`

```foundation
fn IsFullscreen(self) bool
```

##### `IsMaximized`

```foundation
fn IsMaximized(self) bool
```

##### `IsSuspended`

```foundation
fn IsSuspended(self) bool
```

##### `Maximize`

```foundation
fn Maximize(self) void
```

##### `Minimize`

```foundation
fn Minimize(self) void
```

##### `OnCloseRequest`

/ ::close-request: a handler returning true keeps the window open.

```foundation
fn OnCloseRequest(self, $handler fn() bool) Subscription
```

##### `OnEnterMonitor`

/ GdkSurface::enter-monitor.

```foundation
fn OnEnterMonitor(self, $handler fn(Monitor) void) Subscription
```

##### `OnLeaveMonitor`

/ GdkSurface::leave-monitor.

```foundation
fn OnLeaveMonitor(self, $handler fn(Monitor) void) Subscription
```

##### `Present`

```foundation
fn Present(self) void
```

##### `RenderTexture`

```foundation
fn RenderTexture(self) Option<Texture>
```

##### `ReserveStartEdge`

/ singularity_window_reserve_start_edge: reserves the start edge of an Android toplevel; false on Wayland.

```foundation
fn ReserveStartEdge(self, reserved bool) bool
```

##### `RootGetFocus`

```foundation
fn RootGetFocus(self) Option<WidgetRef>
```

##### `RootSetFocus`

```foundation
fn RootSetFocus(self, focus Widget) void
```

##### `SetApplication`

/ gtk_window_set_application.

```foundation
fn SetApplication(self, application IsApplication) void
```

##### `SetBorderWidget`

/ _sit_window_set_border_widget: the widget whose border box is the visible frame, for the
/ resize edges and the input region.

```foundation
fn SetBorderWidget(self, widget Widget) bool
```

##### `SetChild`

```foundation
fn SetChild(self, child Widget) void
```

##### `SetDecorated`

```foundation
fn SetDecorated(self, setting bool) void
```

##### `SetDefaultSize`

```foundation
fn SetDefaultSize(self, width i32, height i32) void
```

##### `SetDefaultWidget`

/ gtk_window_set_default_widget.

```foundation
fn SetDefaultWidget(self, widget Widget) void
```

##### `SetDeletable`

/ gtk_window_set_deletable.

```foundation
fn SetDeletable(self, setting bool) void
```

##### `SetDestroyWithParent`

/ gtk_window_set_destroy_with_parent.

```foundation
fn SetDestroyWithParent(self, setting bool) void
```

##### `SetDisplay`

/ gtk_window_set_display.

```foundation
fn SetDisplay(self, display Display) void
```

##### `SetFocus`

/ Gives focus to focus, as GrabFocus does.

```foundation
fn SetFocus(self, focus Widget) void
```

##### `SetFocusVisible`

```foundation
fn SetFocusVisible(self, setting bool) void
```

##### `SetGravity`

/ gtk_window_set_gravity.

```foundation
fn SetGravity(self, gravity WindowGravity) void
```

##### `SetHandleMenubarAccel`

/ gtk_window_set_handle_menubar_accel.

```foundation
fn SetHandleMenubarAccel(self, enabled bool) void
```

##### `SetHideOnClose`

```foundation
fn SetHideOnClose(self, setting bool) void
```

##### `SetIconName`

/ gtk_window_set_icon_name.

```foundation
fn SetIconName(self, name String) void
```

##### `SetMnemonicsVisible`

/ gtk_window_set_mnemonics_visible.

```foundation
fn SetMnemonicsVisible(self, visible bool) void
```

##### `SetModal`

```foundation
fn SetModal(self, setting bool) void
```

##### `SetResizable`

```foundation
fn SetResizable(self, setting bool) void
```

##### `SetStartupId`

/ gtk_window_set_startup_id.

```foundation
fn SetStartupId(self, startupId String) void
```

##### `SetTitle`

```foundation
fn SetTitle(self, title String) void
```

##### `SetTitlebar`

```foundation
fn SetTitlebar(self, titlebar Widget) void
```

##### `SetTransientFor`

/ gtk_window_set_transient_for.

```foundation
fn SetTransientFor(self, parent IsWindow) void
```

##### `SyncSystemBars`

/ singularity_window_sync_system_bars: tints the system bars of an Android toplevel; false on Wayland, which has
/ none.

```foundation
fn SyncSystemBars(self) bool
```

##### `Unfullscreen`

```foundation
fn Unfullscreen(self) void
```

##### `Unmaximize`

```foundation
fn Unmaximize(self) void
```

##### `Unminimize`

/ gtk_window_unminimize.

```foundation
fn Unminimize(self) void
```

##### `UnsetApplication`

/ gtk_window_set_application with NULL.

```foundation
fn UnsetApplication(self) void
```

##### `UnsetBorderWidget`

```foundation
fn UnsetBorderWidget(self) bool
```

##### `UnsetChild`

```foundation
fn UnsetChild(self) void
```

##### `UnsetDefaultWidget`

/ gtk_window_set_default_widget with no widget.

```foundation
fn UnsetDefaultWidget(self) void
```

##### `UnsetFocus`

```foundation
fn UnsetFocus(self) void
```

##### `UnsetRootFocus`

```foundation
fn UnsetRootFocus(self) void
```

##### `UnsetStartupId`

/ gtk_window_set_startup_id with no ID.

```foundation
fn UnsetStartupId(self) void
```

##### `UnsetTitlebar`

```foundation
fn UnsetTitlebar(self) void
```

##### `UnsetTransientFor`

/ gtk_window_set_transient_for with no parent.

```foundation
fn UnsetTransientFor(self) void
```

##### `UnsetWindowFocus`

```foundation
fn UnsetWindowFocus(self) void
```

##### `WindowGetFocus`

```foundation
fn WindowGetFocus(self) Option<WidgetRef>
```

##### `WindowSetFocus`

```foundation
fn WindowSetFocus(self, focus Widget) void
```

#### `IsWindowControls`

```foundation
contract IsWindowControls
```

Methods:

##### `GetDecorationLayout`

/ gtk_window_controls_get_decoration_layout.

```foundation
fn GetDecorationLayout(self) Option<String>
```

##### `GetEmpty`

/ gtk_window_controls_get_empty.

```foundation
fn GetEmpty(self) bool
```

##### `GetSide`

/ gtk_window_controls_get_side.

```foundation
fn GetSide(self) PackType
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `SetDecorationLayout`

/ gtk_window_controls_set_decoration_layout; none follows gtk-decoration-layout.

```foundation
fn SetDecorationLayout(self, layout Option<String>) void
```

##### `SetSide`

/ gtk_window_controls_set_side.

```foundation
fn SetSide(self, side PackType) void
```

#### `MediaStreamImplementation`

/ The class vfuncs of GtkMediaStream and GtkMediaFile a stream implementation overrides; the
/ defaults are the ones the base classes install.

```foundation
contract MediaStreamImplementation
```

Methods:

##### `Close`

/ GtkMediaFileClass.close.

```foundation
fn Close(&self, stream MediaStream) void
```

##### `Open`

/ GtkMediaFileClass.open.

```foundation
fn Open(&self, stream MediaStream) void
```

##### `Pause`

/ GtkMediaStreamClass.pause.

```foundation
fn Pause(&self, stream MediaStream) void
```

##### `Play`

/ GtkMediaStreamClass.play.

```foundation
fn Play(&self, stream MediaStream) bool
```

##### `Realize`

/ GtkMediaStreamClass.realize.

```foundation
fn Realize(&self, stream MediaStream, surface WidgetRef) void
```

##### `Seek`

/ GtkMediaStreamClass.seek.

```foundation
fn Seek(&self, stream MediaStream, timestamp i64) void
```

##### `Timeout`

/ A timer the implementation armed through ScheduleBackendTimeout ran out.

```foundation
fn Timeout(&self, stream MediaStream) bool
```

##### `Unrealize`

/ GtkMediaStreamClass.unrealize.

```foundation
fn Unrealize(&self, stream MediaStream, surface WidgetRef) void
```

##### `UpdateAudio`

/ GtkMediaStreamClass.update_audio.

```foundation
fn UpdateAudio(&self, stream MediaStream, muted bool, volume f64) void
```

#### `Orientable`

```foundation
contract Orientable
```

Methods:

##### `GetOrientation`

```foundation
fn GetOrientation(self) Orientation
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `SetOrientation`

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `Widget`

```foundation
contract Widget
```

Methods:

##### `ActionSetEnabled`

/ gtk_widget_action_set_enabled.

```foundation
fn ActionSetEnabled(self, actionName String, enabled bool) void
```

##### `Activate`

/ gtk_widget_activate.

```foundation
fn Activate(self) bool
```

##### `ActivateActionVariant`

/ gtk_widget_activate_action_variant.

```foundation
fn ActivateActionVariant(self, name String, parameter Option<Variant>) bool
```

##### `ActivateDefault`

/ gtk_widget_activate_default.

```foundation
fn ActivateDefault(self) void
```

##### `AddController`

```foundation
fn AddController(self, controller EventController) void
```

##### `AddCssClass`

```foundation
fn AddCssClass(self, cssClass String) void
```

##### `AddMnemonicLabel`

/ gtk_widget_add_mnemonic_label.

```foundation
fn AddMnemonicLabel(self, label Widget) void
```

##### `AddStyleProvider`

/ gtk_style_context_add_provider: provider styles this widget and its own CSS subnodes, over the display's
/ providers.

```foundation
fn AddStyleProvider(self, provider CssProvider, priority u32) void
```

##### `AddTickCallback`

```foundation
fn AddTickCallback(self, $callback fn(FrameClock) bool) u32
```

##### `Allocate`

/ gtk_widget_allocate: transform places the widget in its parent's content box.

```foundation
fn Allocate(self, width i32, height i32, baseline i32, transform Transform) void
```

##### `Announce`

/ gtk_accessible_announce.

```foundation
fn Announce(self, message String, priority AccessibleAnnouncementPriority) void
```

##### `AsBox`

```foundation
fn AsBox(self) Option<Box>
```

##### `AsButton`

```foundation
fn AsButton(self) Option<Button>
```

##### `AsCustomWidget`

```foundation
fn AsCustomWidget(self) Option<CustomWidget>
```

##### `AsEditable`

```foundation
fn AsEditable(self) Option<EditableRef>
```

##### `AsEntry`

```foundation
fn AsEntry(self) Option<Entry>
```

##### `AsFixed`

```foundation
fn AsFixed(self) Option<Fixed>
```

##### `AsImage`

```foundation
fn AsImage(self) Option<Image>
```

##### `AsLabel`

```foundation
fn AsLabel(self) Option<Label>
```

##### `AsListBox`

```foundation
fn AsListBox(self) Option<ListBox>
```

##### `AsMenuButton`

```foundation
fn AsMenuButton(self) Option<MenuButton>
```

##### `AsOverlay`

```foundation
fn AsOverlay(self) Option<Overlay>
```

##### `AsPopover`

```foundation
fn AsPopover(self) Option<Popover>
```

##### `AsScrollable`

```foundation
fn AsScrollable(self) Option<Scrollable>
```

##### `AsScrolledWindow`

```foundation
fn AsScrolledWindow(self) Option<ScrolledWindow>
```

##### `AsSearchEntry`

```foundation
fn AsSearchEntry(self) Option<SearchEntry>
```

##### `AsText`

```foundation
fn AsText(self) Option<Text>
```

##### `AsTextView`

```foundation
fn AsTextView(self) Option<TextView>
```

##### `AsWidget`

/ GTK_WIDGET: the widget as a plain handle.

```foundation
fn AsWidget(self) WidgetRef
```

##### `AsWindow`

```foundation
fn AsWindow(self) Option<Window>
```

##### `ChildFocus`

/ Moves focus into or within the widget in direction; false when it stays out.

```foundation
fn ChildFocus(self, direction DirectionType) bool
```

##### `ComputeBounds`

/ gtk_widget_compute_bounds.

```foundation
fn ComputeBounds(self, target Widget) Option<WidgetBounds>
```

##### `ComputeExpand`

```foundation
fn ComputeExpand(self, orientation Orientation) bool
```

##### `ComputePoint`

/ gtk_widget_compute_point.

```foundation
fn ComputePoint(self, target Widget, x f64, y f64) Option<[2]f64>
```

##### `Contains`

/ gtk_widget_contains: whether the point, in widget coordinates, is inside the widget's shape.

```foundation
fn Contains(self, x f64, y f64) bool
```

##### `CreateBorderRegion`

/ gtk_widget_create_border_region.

```foundation
fn CreateBorderRegion(self, transform Transform) Option<own Region>
```

##### `CreatePangoLayout`

/ gtk_widget_create_pango_layout.

```foundation
fn CreatePangoLayout(self, value String) Layout
```

##### `DragCheckThreshold`

/ gtk_drag_check_threshold.

```foundation
fn DragCheckThreshold(self, startX i32, startY i32, currentX i32, currentY i32) bool
```

##### `ErrorBell`

/ gtk_widget_error_bell.

```foundation
fn ErrorBell(self) void
```

##### `FrameClock`

```foundation
fn FrameClock(self) Option<FrameClock>
```

##### `GetAccessibleId`

/ gtk_accessible_get_accessible_id: the buildable id.

```foundation
fn GetAccessibleId(self) String
```

##### `GetAccessibleParent`

/ gtk_accessible_get_accessible_parent.

```foundation
fn GetAccessibleParent(self) Option<WidgetRef>
```

##### `GetAccessibleRole`

/ gtk_accessible_get_accessible_role.

```foundation
fn GetAccessibleRole(self) AccessibleRole
```

##### `GetAllocatedWidth`

```foundation
fn GetAllocatedWidth(self) i32
```

##### `GetAncestor`

/ gtk_widget_get_ancestor.

```foundation
fn GetAncestor(self, tipo usize) Option<WidgetRef>
```

##### `GetBaseline`

```foundation
fn GetBaseline(self) i32
```

##### `GetBorderBox`

/ gtk_widget_get_border_box: the CSS border box and corner radii in widget coordinates.

```foundation
fn GetBorderBox(self) WidgetBorderBox
```

##### `GetBounds`

/ gtk_accessible_get_bounds.

```foundation
fn GetBounds(self) Option<AccessibleBounds>
```

##### `GetBuildableId`

/ gtk_buildable_get_buildable_id.

```foundation
fn GetBuildableId(self) String
```

##### `GetCanFocus`

```foundation
fn GetCanFocus(self) bool
```

##### `GetCanTarget`

```foundation
fn GetCanTarget(self) bool
```

##### `GetChildVisible`

/ gtk_widget_get_child_visible.

```foundation
fn GetChildVisible(self) bool
```

##### `GetClipboard`

/ gtk_widget_get_clipboard.

```foundation
fn GetClipboard(self) Clipboard
```

##### `GetColor`

/ gtk_widget_get_color.

```foundation
fn GetColor(self) Rgba
```

##### `GetCssClasses`

/ gtk_widget_get_css_classes.

```foundation
fn GetCssClasses(self) own List<String>
```

##### `GetCssName`

```foundation
fn GetCssName(self) String
```

##### `GetCursor`

/ gtk_widget_get_cursor.

```foundation
fn GetCursor(self) Option<Cursor>
```

##### `GetDirection`

```foundation
fn GetDirection(self) TextDirection
```

##### `GetDisplay`

/ gtk_widget_get_display.

```foundation
fn GetDisplay(self) Display
```

##### `GetFirstAccessibleChild`

/ gtk_accessible_get_first_accessible_child.

```foundation
fn GetFirstAccessibleChild(self) Option<WidgetRef>
```

##### `GetFirstChild`

```foundation
fn GetFirstChild(self) Option<WidgetRef>
```

##### `GetFocusChild`

```foundation
fn GetFocusChild(self) Option<WidgetRef>
```

##### `GetFocusOnClick`

```foundation
fn GetFocusOnClick(self) bool
```

##### `GetFocusable`

```foundation
fn GetFocusable(self) bool
```

##### `GetFontDescription`

/ pango_context_get_font_description (gtk_widget_get_pango_context): the font of the widget's style.

```foundation
fn GetFontDescription(self) FontDescription
```

##### `GetFrameClock`

/ gtk_widget_get_frame_clock.

```foundation
fn GetFrameClock(self) Option<FrameClock>
```

##### `GetGlassAccelerated`

```foundation
fn GetGlassAccelerated(self) bool
```

##### `GetHalign`

```foundation
fn GetHalign(self) Align
```

##### `GetHasTooltip`

```foundation
fn GetHasTooltip(self) bool
```

##### `GetHeight`

```foundation
fn GetHeight(self) i32
```

##### `GetHexpand`

```foundation
fn GetHexpand(self) bool
```

##### `GetHexpandSet`

```foundation
fn GetHexpandSet(self) bool
```

##### `GetLastChild`

```foundation
fn GetLastChild(self) Option<WidgetRef>
```

##### `GetLayoutManager`

/ gtk_widget_get_layout_manager.

```foundation
fn GetLayoutManager(self) Option<LayoutManager>
```

##### `GetLimitEvents`

/ gtk_widget_get_limit_events.

```foundation
fn GetLimitEvents(self) bool
```

##### `GetMapped`

```foundation
fn GetMapped(self) bool
```

##### `GetMarginBottom`

```foundation
fn GetMarginBottom(self) i32
```

##### `GetMarginEnd`

```foundation
fn GetMarginEnd(self) i32
```

##### `GetMarginStart`

```foundation
fn GetMarginStart(self) i32
```

##### `GetMarginTop`

```foundation
fn GetMarginTop(self) i32
```

##### `GetName`

```foundation
fn GetName(self) String
```

##### `GetNative`

/ gtk_widget_get_native: the nearest window, popover, drag icon or tooltip window, the widget
/ itself included.

```foundation
fn GetNative(self) Option<Native>
```

##### `GetNextAccessibleSibling`

/ gtk_accessible_get_next_accessible_sibling.

```foundation
fn GetNextAccessibleSibling(self) Option<WidgetRef>
```

##### `GetNextSibling`

```foundation
fn GetNextSibling(self) Option<WidgetRef>
```

##### `GetNumericProperty`

/ g_object_get of a numeric property, as a double.

```foundation
fn GetNumericProperty(self, name String) f64
```

##### `GetOpacity`

```foundation
fn GetOpacity(self) f64
```

##### `GetOverflow`

```foundation
fn GetOverflow(self) Overflow
```

##### `GetParent`

```foundation
fn GetParent(self) Option<WidgetRef>
```

##### `GetPassThrough`

```foundation
fn GetPassThrough(self) bool
```

##### `GetPlatformState`

/ gtk_accessible_get_platform_state.

```foundation
fn GetPlatformState(self, platform AccessiblePlatformState) bool
```

##### `GetPreferredSize`

/ gtk_widget_get_preferred_size.

```foundation
fn GetPreferredSize(self) WidgetGetPreferredSizeResult
```

##### `GetPrevSibling`

```foundation
fn GetPrevSibling(self) Option<WidgetRef>
```

##### `GetPrimaryClipboard`

/ gtk_widget_get_primary_clipboard.

```foundation
fn GetPrimaryClipboard(self) Clipboard
```

##### `GetRealized`

```foundation
fn GetRealized(self) bool
```

##### `GetReceivesDefault`

/ gtk_widget_get_receives_default.

```foundation
fn GetReceivesDefault(self) bool
```

##### `GetRequestMode`

```foundation
fn GetRequestMode(self) SizeRequestMode
```

##### `GetRoot`

/ gtk_widget_get_root: the window or drag icon at the top of the widget's tree.

```foundation
fn GetRoot(self) Option<Root>
```

##### `GetScaleFactor`

/ gtk_widget_get_scale_factor.

```foundation
fn GetScaleFactor(self) i32
```

##### `GetSensitive`

```foundation
fn GetSensitive(self) bool
```

##### `GetSettings`

/ gtk_widget_get_settings.

```foundation
fn GetSettings(self) Settings
```

##### `GetSize`

```foundation
fn GetSize(self, orientation Orientation) i32
```

##### `GetSizeRequest`

/ gtk_widget_get_size_request: width and height, -1 where unset.

```foundation
fn GetSizeRequest(self) [2]i32
```

##### `GetStateFlags`

```foundation
fn GetStateFlags(self) u32
```

##### `GetTooltipMarkup`

```foundation
fn GetTooltipMarkup(self) String
```

##### `GetTooltipText`

```foundation
fn GetTooltipText(self) String
```

##### `GetTypeName`

/ G_OBJECT_TYPE_NAME.

```foundation
fn GetTypeName(self) String
```

##### `GetValign`

```foundation
fn GetValign(self) Align
```

##### `GetVexpand`

```foundation
fn GetVexpand(self) bool
```

##### `GetVexpandSet`

```foundation
fn GetVexpandSet(self) bool
```

##### `GetVisible`

```foundation
fn GetVisible(self) bool
```

##### `GetVisualTransform`

/ sit_widget_get_visual_transform.

```foundation
fn GetVisualTransform(self) Option<Transform>
```

##### `GetWidth`

```foundation
fn GetWidth(self) i32
```

##### `GlassAccelerated`

/ sit_widget_get_glass_accelerated.

```foundation
fn GlassAccelerated(self) bool
```

##### `GrabFocus`

/ Makes the widget the focus of its window; false when it cannot take focus.

```foundation
fn GrabFocus(self) bool
```

##### `HasCssClass`

```foundation
fn HasCssClass(self, cssClass String) bool
```

##### `HasDefault`

/ gtk_widget_has_default.

```foundation
fn HasDefault(self) bool
```

##### `HasFocus`

/ Whether the widget is the focus of an active window.

```foundation
fn HasFocus(self) bool
```

##### `HasVisibleFocus`

```foundation
fn HasVisibleFocus(self) bool
```

##### `Id`

```foundation
fn Id(self) WidgetId
```

##### `InDestruction`

```foundation
fn InDestruction(self) bool
```

##### `InsertActionGroup`

/ gtk_widget_insert_action_group.

```foundation
fn InsertActionGroup(self, name String, group IsActionGroup) void
```

##### `InsertAfter`

```foundation
fn InsertAfter(self, parent Widget, previousSibling Widget) void
```

##### `InsertBefore`

/ gtk_widget_insert_before: before nextSibling, or last when nextSibling is no widget.

```foundation
fn InsertBefore(self, parent Widget, nextSibling Widget) void
```

##### `IsA`

/ gtk_widget_is_a.

```foundation
fn IsA(self, tipo usize) bool
```

##### `IsAlive`

/ Whether the handle still names a live widget: false once the widget was destroyed and its
/ slot reused.

```foundation
fn IsAlive(self) bool
```

##### `IsAncestor`

```foundation
fn IsAncestor(self, ancestor Widget) bool
```

##### `IsDrawable`

/ gtk_widget_is_drawable: visible and mapped.

```foundation
fn IsDrawable(self) bool
```

##### `IsFocus`

```foundation
fn IsFocus(self) bool
```

##### `IsSensitive`

```foundation
fn IsSensitive(self) bool
```

##### `IsVisible`

```foundation
fn IsVisible(self) bool
```

##### `KeynavFailed`

/ gtk_widget_keynav_failed.

```foundation
fn KeynavFailed(self, direction DirectionType) bool
```

##### `ListMnemonicLabels`

/ gtk_widget_list_mnemonic_labels.

```foundation
fn ListMnemonicLabels(self) own List<WidgetRef>
```

##### `LookupColor`

/ gtk_style_context_lookup_color: resolves a named color of the widget's CSS context.

```foundation
fn LookupColor(self, name String) Option<Rgba>
```

##### `Map`

/ gtk_widget_map.

```foundation
fn Map(self) void
```

##### `Measure`

/ gtk_widget_measure.

```foundation
fn Measure(self, orientation Orientation, forSize i32) CustomMeasure
```

##### `MnemonicActivate`

/ gtk_widget_mnemonic_activate.

```foundation
fn MnemonicActivate(self, groupCycling bool) bool
```

##### `Notify`

/ g_object_notify: runs the OnNotify handlers of a property that is kept outside the toolkit.

```foundation
fn Notify(self, property String) void
```

##### `ObserveChildren`

/ gtk_widget_observe_children.

```foundation
fn ObserveChildren(self) ListModel
```

##### `ObserveControllers`

/ gtk_widget_observe_controllers.

```foundation
fn ObserveControllers(self) ListModel
```

##### `OnAllocated`

/ The size_allocate of a window: runs once the window and everything in it have their new places,
/ before the frame that shows them is sent.

```foundation
fn OnAllocated(self, $handler fn() void) Subscription
```

##### `OnDestroy`

/ ::destroy.

```foundation
fn OnDestroy(self, $handler fn() void) Subscription
```

##### `OnMap`

```foundation
fn OnMap(self, $handler fn() void) Subscription
```

##### `OnMonitorChanged`

/ Called with the new monitor whenever the window holding the widget moves to another monitor.

```foundation
fn OnMonitorChanged(self, $handler fn(Monitor) void) Subscription
```

##### `OnNotify`

/ ::notify: the handler runs after the named property changed; an empty name follows every
/ property.

```foundation
fn OnNotify(self, property String, $handler fn() void) Subscription
```

##### `OnQueryTooltip`

/ ::query-tooltip: a handler that fills in the tooltip and returns true shows it.

```foundation
fn OnQueryTooltip(self, $handler fn(i32, i32, bool, Tooltip) bool) Subscription
```

##### `OnRealize`

/ ::realize.

```foundation
fn OnRealize(self, $handler fn() void) Subscription
```

##### `OnUnmap`

```foundation
fn OnUnmap(self, $handler fn() void) Subscription
```

##### `OnUnrealize`

/ ::unrealize.

```foundation
fn OnUnrealize(self, $handler fn() void) Subscription
```

##### `Pick`

/ gtk_widget_pick.

```foundation
fn Pick(self, x f64, y f64, flags u32) Option<WidgetRef>
```

##### `QueueAllocate`

/ gtk_widget_queue_allocate.

```foundation
fn QueueAllocate(self) void
```

##### `QueueDraw`

```foundation
fn QueueDraw(self) void
```

##### `QueueResize`

```foundation
fn QueueResize(self) void
```

##### `Realize`

/ gtk_widget_realize.

```foundation
fn Realize(self) void
```

##### `RemoveActionGroup`

/ gtk_widget_insert_action_group with a NULL group.

```foundation
fn RemoveActionGroup(self, name String) void
```

##### `RemoveController`

```foundation
fn RemoveController(self, controller EventController) void
```

##### `RemoveCssClass`

```foundation
fn RemoveCssClass(self, cssClass String) void
```

##### `RemoveMnemonicLabel`

/ gtk_widget_remove_mnemonic_label.

```foundation
fn RemoveMnemonicLabel(self, label Widget) void
```

##### `RemoveStyleProvider`

/ gtk_style_context_remove_provider.

```foundation
fn RemoveStyleProvider(self, provider CssProvider) void
```

##### `RemoveTickCallback`

```foundation
fn RemoveTickCallback(self, id u32) void
```

##### `RenderPaintableTexture`

```foundation
fn RenderPaintableTexture(self, paintable IsPaintable, width i32, height i32) Option<Texture>
```

##### `ResetProperty`

/ gtk_accessible_reset_property.

```foundation
fn ResetProperty(self, which AccessibleProperty) void
```

##### `ResetRelation`

/ gtk_accessible_reset_relation.

```foundation
fn ResetRelation(self, which AccessibleRelation) void
```

##### `ResetState`

/ gtk_accessible_reset_state.

```foundation
fn ResetState(self, which AccessibleState) void
```

##### `SetAccessibleParent`

/ gtk_accessible_set_accessible_parent.

```foundation
fn SetAccessibleParent(self, parent Widget, nextSibling Option<WidgetRef>) void
```

##### `SetAccessibleRole`

/ gtk_widget_set_accessible_role, the accessible-role property.

```foundation
fn SetAccessibleRole(self, role AccessibleRole) void
```

##### `SetBuildableId`

/ gtk_buildable_set_buildable_id: the id a widget built from a description carries.

```foundation
fn SetBuildableId(self, id String) void
```

##### `SetCanFocus`

```foundation
fn SetCanFocus(self, canFocus bool) void
```

##### `SetCanTarget`

```foundation
fn SetCanTarget(self, canTarget bool) void
```

##### `SetChildVisible`

/ gtk_widget_set_child_visible: the widget maps or unmaps with its parent's mapped state.

```foundation
fn SetChildVisible(self, childVisible bool) void
```

##### `SetCssClasses`

```foundation
fn SetCssClasses(self, classes [String]) void
```

##### `SetCursor`

/ gtk_widget_set_cursor.

```foundation
fn SetCursor(self, cursor Cursor) void
```

##### `SetCursorFromName`

/ gtk_widget_set_cursor_from_name.

```foundation
fn SetCursorFromName(self, name String) void
```

##### `SetDirection`

```foundation
fn SetDirection(self, dir TextDirection) void
```

##### `SetFocusChild`

```foundation
fn SetFocusChild(self, child Widget) void
```

##### `SetFocusDelegate`

/ Overrides grab_focus: the focus this widget is asked to take goes to target, a widget inside it; no widget ends it.

```foundation
fn SetFocusDelegate(self, target Widget) void
```

##### `SetFocusOnClick`

```foundation
fn SetFocusOnClick(self, focusOnClick bool) void
```

##### `SetFocusable`

```foundation
fn SetFocusable(self, focusable bool) void
```

##### `SetGlass`

/ sit_widget_set_glass: draws the border box as glass below its background; None removes it.

```foundation
fn SetGlass(self, glass Option<Glass>) bool
```

##### `SetHalign`

```foundation
fn SetHalign(self, align Align) void
```

##### `SetHasTooltip`

```foundation
fn SetHasTooltip(self, hasTooltip bool) void
```

##### `SetHexpand`

```foundation
fn SetHexpand(self, expand bool) void
```

##### `SetHexpandSet`

```foundation
fn SetHexpandSet(self, set bool) void
```

##### `SetKeynavFailedHandled`

/ Handles ::keynav-failed for direction: the focus stays and the error bell is not rung.

```foundation
fn SetKeynavFailedHandled(self, direction DirectionType) void
```

##### `SetLayoutManager`

/ gtk_widget_set_layout_manager.

```foundation
fn SetLayoutManager(self, manager IsLayoutManager) void
```

##### `SetLimitEvents`

/ gtk_widget_set_limit_events.

```foundation
fn SetLimitEvents(self, enabled bool) void
```

##### `SetMarginBottom`

```foundation
fn SetMarginBottom(self, margin i32) void
```

##### `SetMarginEnd`

```foundation
fn SetMarginEnd(self, margin i32) void
```

##### `SetMarginStart`

```foundation
fn SetMarginStart(self, margin i32) void
```

##### `SetMarginTop`

```foundation
fn SetMarginTop(self, margin i32) void
```

##### `SetName`

```foundation
fn SetName(self, name String) void
```

##### `SetNumericProperty`

/ g_object_set of a numeric property from a double, truncated for integer properties.

```foundation
fn SetNumericProperty(self, name String, value f64) void
```

##### `SetOpacity`

```foundation
fn SetOpacity(self, opacity f64) void
```

##### `SetOverflow`

```foundation
fn SetOverflow(self, overflow Overflow) void
```

##### `SetParent`

/ gtk_widget_set_parent: appends the widget as the last child of parent.

```foundation
fn SetParent(self, parent Widget) void
```

##### `SetPassThrough`

/ Lets the pointer reach what lies under the empty parts of the widget; its children keep taking it.

```foundation
fn SetPassThrough(self, passThrough bool) void
```

##### `SetReceivesDefault`

/ gtk_widget_set_receives_default.

```foundation
fn SetReceivesDefault(self, setting bool) void
```

##### `SetSensitive`

```foundation
fn SetSensitive(self, sensitive bool) void
```

##### `SetSizeRequest`

```foundation
fn SetSizeRequest(self, width i32, height i32) void
```

##### `SetStateFlags`

```foundation
fn SetStateFlags(self, flags u32, clear bool) void
```

##### `SetTooltipMarkup`

/ gtk_widget_set_tooltip_markup.

```foundation
fn SetTooltipMarkup(self, markup String) void
```

##### `SetTooltipText`

/ gtk_widget_set_tooltip_text.

```foundation
fn SetTooltipText(self, textValue String) void
```

##### `SetValign`

```foundation
fn SetValign(self, align Align) void
```

##### `SetVexpand`

```foundation
fn SetVexpand(self, expand bool) void
```

##### `SetVexpandSet`

```foundation
fn SetVexpandSet(self, set bool) void
```

##### `SetVisible`

```foundation
fn SetVisible(self, visible bool) void
```

##### `SetVisualClip`

/ sit_widget_set_visual_clip with gsk_rounded_rect_init_from_rect: clips drawing and picking to the rectangle in
/ content coordinates with every corner of radius, without a new layout.

```foundation
fn SetVisualClip(self, x f64, y f64, width f64, height f64, radius f64) bool
```

##### `SetVisualOpacity`

/ sit_widget_set_visual_opacity: sets the opacity and keeps the content for later fades.

```foundation
fn SetVisualOpacity(self, opacity f64) bool
```

##### `SetVisualTransform`

/ sit_widget_set_visual_transform: composes transform, in content coordinates, with the allocation and CSS
/ transform for rendering, picking and coordinate conversion, without a new layout; None restores the allocation
/ transform. Natives and non-finite transforms are refused.

```foundation
fn SetVisualTransform(self, transform Option<Transform>) bool
```

##### `ShouldLayout`

/ gtk_widget_should_layout: visible and not a native.

```foundation
fn ShouldLayout(self) bool
```

##### `SizeAllocate`

/ gtk_widget_size_allocate: the box x, y, width, height in the parent's content box.

```foundation
fn SizeAllocate(self, x i32, y i32, width i32, height i32, baseline i32) void
```

##### `SnapLayoutEnter`

/ singularity_snap_button_enter: opens the compositor's snap layouts over this widget's box.

```foundation
fn SnapLayoutEnter(self) void
```

##### `SnapLayoutLeave`

/ singularity_snap_button_leave: closes the snap layouts this widget opened.

```foundation
fn SnapLayoutLeave(self) void
```

##### `SnapLayoutsAvailable`

/ singularity_snap_button_available: whether the compositor offers snap layouts.

```foundation
fn SnapLayoutsAvailable(self) bool
```

##### `SnapshotTexture`

```foundation
fn SnapshotTexture(self, includeRoot bool) Option<Texture>
```

##### `TriggerTooltipQuery`

/ gtk_widget_trigger_tooltip_query.

```foundation
fn TriggerTooltipQuery(self) void
```

##### `Unmap`

/ gtk_widget_unmap.

```foundation
fn Unmap(self) void
```

##### `Unparent`

```foundation
fn Unparent(self) void
```

##### `Unrealize`

/ gtk_widget_unrealize.

```foundation
fn Unrealize(self) void
```

##### `UnsetAccessibleParent`

/ gtk_accessible_set_accessible_parent with a NULL parent.

```foundation
fn UnsetAccessibleParent(self) void
```

##### `UnsetCursor`

```foundation
fn UnsetCursor(self) void
```

##### `UnsetFocusChild`

```foundation
fn UnsetFocusChild(self) void
```

##### `UnsetLayoutManager`

```foundation
fn UnsetLayoutManager(self) void
```

##### `UnsetStateFlags`

```foundation
fn UnsetStateFlags(self, flags u32) void
```

##### `UnsetVisualClip`

/ sit_widget_set_visual_clip with NULL.

```foundation
fn UnsetVisualClip(self) bool
```

##### `UnsetVisualTransform`

/ sit_widget_set_visual_transform with no transform.

```foundation
fn UnsetVisualTransform(self) bool
```

##### `UpdateNextAccessibleSibling`

/ gtk_accessible_update_next_accessible_sibling.

```foundation
fn UpdateNextAccessibleSibling(self, nextSibling Option<WidgetRef>) void
```

##### `UpdatePlatformState`

/ gtk_accessible_update_platform_state.

```foundation
fn UpdatePlatformState(self, platform AccessiblePlatformState) void
```

##### `UpdateProperty`

/ gtk_accessible_update_property for one property.

```foundation
fn UpdateProperty(self, which AccessibleProperty, value AccessibleValue) void
```

##### `UpdateRelation`

/ gtk_accessible_update_relation for a single-valued relation.

```foundation
fn UpdateRelation(self, which AccessibleRelation, value AccessibleValue) void
```

##### `UpdateRelationTargets`

/ gtk_accessible_update_relation for a reference relation: the widgets it points at.

```foundation
fn UpdateRelationTargets(self, which AccessibleRelation, &targets arena<WidgetRef>) void
```

##### `UpdateState`

/ gtk_accessible_update_state for one state.

```foundation
fn UpdateState(self, which AccessibleState, value AccessibleValue) void
```

### Functions

#### `AcceleratorGetDefaultModMask`

/ gtk_accelerator_get_default_mod_mask.

```foundation
fn AcceleratorGetDefaultModMask() u32
```

#### `AcceleratorGetLabel`

/ gtk_accelerator_get_label.

```foundation
fn AcceleratorGetLabel(acceleratorKey u32, acceleratorMods u32) String
```

#### `AcceleratorName`

/ gtk_accelerator_name.

```foundation
fn AcceleratorName(acceleratorKey u32, acceleratorMods u32) String
```

#### `AcceleratorParse`

/ gtk_accelerator_parse.

```foundation
fn AcceleratorParse(accelerator String) Option<AcceleratorParseResult>
```

#### `AcceleratorValid`

/ gtk_accelerator_valid.

```foundation
fn AcceleratorValid(keyval u32, modifiers u32) bool
```

#### `AccessibleAnnouncementPriorityFrom`

```foundation
fn AccessibleAnnouncementPriorityFrom(value i32) AccessibleAnnouncementPriority
```

#### `AccessibleAnnouncementPriorityValue`

```foundation
fn AccessibleAnnouncementPriorityValue(value AccessibleAnnouncementPriority) i32
```

#### `AccessibleAutocompleteFrom`

```foundation
fn AccessibleAutocompleteFrom(value i32) AccessibleAutocomplete
```

#### `AccessibleAutocompleteValue`

```foundation
fn AccessibleAutocompleteValue(value AccessibleAutocomplete) i32
```

#### `AccessibleBoolean`

/ gtk_boolean_accessible_value_new.

```foundation
fn AccessibleBoolean(value bool) AccessibleValue
```

#### `AccessibleDesktop`

/ atspi_get_desktop(0) on the accessibility bus.

```foundation
fn AccessibleDesktop(callTimeoutMs i32, startupTimeoutMs i32) Option<RemoteAccessible>
```

#### `AccessibleInteger`

/ gtk_int_accessible_value_new.

```foundation
fn AccessibleInteger(value i32) AccessibleValue
```

#### `AccessibleInvalidStateFrom`

```foundation
fn AccessibleInvalidStateFrom(value i32) AccessibleInvalidState
```

#### `AccessibleInvalidStateValue`

```foundation
fn AccessibleInvalidStateValue(value AccessibleInvalidState) i32
```

#### `AccessibleNumber`

/ gtk_number_accessible_value_new.

```foundation
fn AccessibleNumber(value f64) AccessibleValue
```

#### `AccessiblePropertyFrom`

```foundation
fn AccessiblePropertyFrom(value i32) AccessibleProperty
```

#### `AccessiblePropertyValue`

```foundation
fn AccessiblePropertyValue(value AccessibleProperty) i32
```

#### `AccessibleRelationFrom`

```foundation
fn AccessibleRelationFrom(value i32) AccessibleRelation
```

#### `AccessibleRelationValue`

```foundation
fn AccessibleRelationValue(value AccessibleRelation) i32
```

#### `AccessibleRoleFrom`

```foundation
fn AccessibleRoleFrom(value i32) AccessibleRole
```

#### `AccessibleRoleValue`

```foundation
fn AccessibleRoleValue(value AccessibleRole) i32
```

#### `AccessibleSortFrom`

```foundation
fn AccessibleSortFrom(value i32) AccessibleSort
```

#### `AccessibleSortValue`

```foundation
fn AccessibleSortValue(value AccessibleSort) i32
```

#### `AccessibleStateFrom`

```foundation
fn AccessibleStateFrom(value i32) AccessibleState
```

#### `AccessibleStateValue`

```foundation
fn AccessibleStateValue(value AccessibleState) i32
```

#### `AccessibleString`

/ gtk_string_accessible_value_new.

```foundation
fn AccessibleString(value String) AccessibleValue
```

#### `AccessibleTextContentChangeFrom`

```foundation
fn AccessibleTextContentChangeFrom(value i32) AccessibleTextContentChange
```

#### `AccessibleTextContentChangeValue`

```foundation
fn AccessibleTextContentChangeValue(value AccessibleTextContentChange) i32
```

#### `AccessibleTextGranularityFrom`

```foundation
fn AccessibleTextGranularityFrom(value i32) AccessibleTextGranularity
```

#### `AccessibleTextGranularityValue`

```foundation
fn AccessibleTextGranularityValue(value AccessibleTextGranularity) i32
```

#### `AccessibleToken`

/ A token value: the enum value of invalid, autocomplete, orientation or sort.

```foundation
fn AccessibleToken(value i32) AccessibleValue
```

#### `AccessibleTristateFrom`

```foundation
fn AccessibleTristateFrom(value i32) AccessibleTristate
```

#### `AccessibleTristateOf`

/ gtk_tristate_accessible_value_new.

```foundation
fn AccessibleTristateOf(value AccessibleTristate) AccessibleValue
```

#### `AccessibleTristateValue`

```foundation
fn AccessibleTristateValue(value AccessibleTristate) i32
```

#### `AccessibleUndefined`

/ gtk_undefined_accessible_value_new.

```foundation
fn AccessibleUndefined() AccessibleValue
```

#### `ActionPrintDetailedName`

/ g_action_print_detailed_name: name, name::target for a valid string target, or name(target) in GVariant text.

```foundation
fn ActionPrintDetailedName(name String, target Option<Variant>) String
```

#### `ActivateActionGet`

/ gtk_activate_action_get.

```foundation
fn ActivateActionGet() ShortcutAction
```

#### `AddChildWatch`

/ g_child_watch_add_full: callback runs once with the pid and its wait status after the child ends.

```foundation
fn AddChildWatch(priority i32, pid i32, $callback fn(i32, i32) void) u32
```

#### `AddFd`

/ g_unix_fd_add_full: callback runs with the ready conditions (the GIOCondition bits, as poll reports them) each time
/ fd is ready for one of events, until it returns false or the source is removed.

```foundation
fn AddFd(priority i32, fd i32, events u32, $callback fn(u32) bool) u32
```

#### `AddFontFile`

/ pango_font_map_add_font_file on the default font map: from now on the program finds the fonts of a file by
/ their family, as if they were installed; false when the file has none.

```foundation
fn AddFontFile(path String) bool
```

#### `AddIdle`

/ g_idle_add_full: callback runs on each iteration in which no source of a more urgent priority is ready.

```foundation
fn AddIdle(priority i32, $callback fn() bool) u32
```

#### `AddTickCallback`

```foundation
fn AddTickCallback(widget Widget, $callback fn(FrameClock) bool) u32
```

#### `AddTimeout`

/ g_timeout_add_full.

```foundation
fn AddTimeout(priority i32, milliseconds u32, $callback fn() bool) u32
```

#### `AddTimeoutSeconds`

/ g_timeout_add_seconds_full: whole seconds, due on a second boundary so that the wakeups of several
/ sources coalesce.

```foundation
fn AddTimeoutSeconds(priority i32, seconds u32, $callback fn() bool) u32
```

#### `AlignValue`

```foundation
fn AlignValue(alignment Align) i32
```

#### `Allocate`

```foundation
fn Allocate(widget Widget, width i32, height i32, baseline i32, transform Transform) void
```

#### `AppendBorder`

/ Appends a border whose sides may differ in color; corners split along their diagonal as GSK does.

```foundation
fn AppendBorder(&nodes nodeStore, box RoundedBox, widths [4]f32, colors [4]Rgba, clip NodeClip) void
```

#### `AppendCssBackground`

/ gtk_css_style_snapshot_background: outset shadows, the color under the image layers drawn last to first, inset shadows.

```foundation
fn AppendCssBackground(&state UiState, &nodes nodeStore, &scene snapshotScene, &style cssStyle, &boxes cssBoxes, clip NodeClip) void
```

#### `AppendCssBorder`

/ The border of a node, in the style of each side.

```foundation
fn AppendCssBorder(&state UiState, &nodes nodeStore, &scene snapshotScene, &style cssStyle, &boxes cssBoxes, clip NodeClip) void
```

#### `AppendCssOutline`

/ The outline drawn outside the border box at outline-offset.

```foundation
fn AppendCssOutline(&state UiState, &nodes nodeStore, &scene snapshotScene, &style cssStyle, &boxes cssBoxes, clip NodeClip) void
```

#### `ApplicationBusAvailable`

/ Whether the UI's application session bus can be shared by libraries.

```foundation
fn ApplicationBusAvailable() bool
```

#### `ApplicationBusChildNodes`

/ Adds to nodes the child nodes the application itself exports below path: its windows and its menus, each once.

```foundation
fn ApplicationBusChildNodes(path String, nodes String) String
```

#### `ApplicationBusClaimPath`

/ Routes method calls on path to the library inbox; claims nest, one release per claim.

```foundation
fn ApplicationBusClaimPath(path String) void
```

#### `ApplicationBusEventCall`

/ The event kind of a method call.

```foundation
fn ApplicationBusEventCall() u8
```

#### `ApplicationBusEventError`

/ The event kind of an error reply.

```foundation
fn ApplicationBusEventError() u8
```

#### `ApplicationBusEventReturn`

/ The event kind of a successful reply.

```foundation
fn ApplicationBusEventReturn() u8
```

#### `ApplicationBusEventSignal`

/ The event kind of a signal.

```foundation
fn ApplicationBusEventSignal() u8
```

#### `ApplicationBusInterfaces`

/ The description of the interfaces the application itself exports on path, for a library that answers Introspect there.

```foundation
fn ApplicationBusInterfaces(path String) String
```

#### `ApplicationBusReleasePath`

/ Gives back one claim of path.

```foundation
fn ApplicationBusReleasePath(path String) void
```

#### `ApplicationBusSend`

/ Sends one message a library built on the application's session connection.

```foundation
fn ApplicationBusSend($message own Message) Result<u32, String>
```

#### `ApplicationBusSetInbox`

/ Hands the library sharing the connection every reply and signal, and the calls on its paths.

```foundation
fn ApplicationBusSetInbox($inbox Sender<ApplicationBusEvent>) void
```

#### `ApplicationBusUniqueName`

/ The unique name of the application's session connection.

```foundation
fn ApplicationBusUniqueName() String
```

#### `ApplicationFlagsAllowReplacement`

/ G_APPLICATION_ALLOW_REPLACEMENT.

```foundation
fn ApplicationFlagsAllowReplacement() u32
```

#### `ApplicationFlagsCanOverrideAppId`

/ G_APPLICATION_CAN_OVERRIDE_APP_ID.

```foundation
fn ApplicationFlagsCanOverrideAppId() u32
```

#### `ApplicationFlagsDefaultFlags`

/ G_APPLICATION_DEFAULT_FLAGS.

```foundation
fn ApplicationFlagsDefaultFlags() u32
```

#### `ApplicationFlagsHandlesCommandLine`

/ G_APPLICATION_HANDLES_COMMAND_LINE.

```foundation
fn ApplicationFlagsHandlesCommandLine() u32
```

#### `ApplicationFlagsHandlesOpen`

/ G_APPLICATION_HANDLES_OPEN.

```foundation
fn ApplicationFlagsHandlesOpen() u32
```

#### `ApplicationFlagsIsLauncher`

/ G_APPLICATION_IS_LAUNCHER.

```foundation
fn ApplicationFlagsIsLauncher() u32
```

#### `ApplicationFlagsIsService`

/ G_APPLICATION_IS_SERVICE.

```foundation
fn ApplicationFlagsIsService() u32
```

#### `ApplicationFlagsNonUnique`

/ G_APPLICATION_NON_UNIQUE.

```foundation
fn ApplicationFlagsNonUnique() u32
```

#### `ApplicationFlagsReplace`

/ G_APPLICATION_REPLACE.

```foundation
fn ApplicationFlagsReplace() u32
```

#### `ApplicationFlagsSendEnvironment`

/ G_APPLICATION_SEND_ENVIRONMENT.

```foundation
fn ApplicationFlagsSendEnvironment() u32
```

#### `ApplicationGetDefault`

/ gtk_application_new: an invalid id is treated as none.
/ g_application_get_default: the application of this UI thread once created.

```foundation
fn ApplicationGetDefault() Option<Application>
```

#### `ApplicationIdIsValid`

/ g_application_id_is_valid.

```foundation
fn ApplicationIdIsValid(identifier String) bool
```

#### `ApplicationInhibitFlagsIdle`

/ GTK_APPLICATION_INHIBIT_IDLE.

```foundation
fn ApplicationInhibitFlagsIdle() u32
```

#### `ApplicationInhibitFlagsLogout`

/ GTK_APPLICATION_INHIBIT_LOGOUT.

```foundation
fn ApplicationInhibitFlagsLogout() u32
```

#### `ApplicationInhibitFlagsSuspend`

/ GTK_APPLICATION_INHIBIT_SUSPEND.

```foundation
fn ApplicationInhibitFlagsSuspend() u32
```

#### `ApplicationInhibitFlagsSwitch`

/ GTK_APPLICATION_INHIBIT_SWITCH.

```foundation
fn ApplicationInhibitFlagsSwitch() u32
```

#### `ApplicationWindowType`

/ The type of ApplicationWindow.

```foundation
fn ApplicationWindowType() usize
```

#### `AsPicture`

/ Returns a widget as a picture when it is one.

```foundation
fn AsPicture(widget Widget) Option<Picture>
```

#### `AtlasBytes`

```foundation
fn AtlasBytes() i32
```

#### `AtlasSize`

```foundation
fn AtlasSize() i32
```

#### `BeforeEnd`

/ Keeps a call that EndProcess makes on this thread before the program ends, such as waiting for a file that
/ another thread still writes.

```foundation
fn BeforeEnd($call fn() void) void
```

#### `BorderBox`

```foundation
fn BorderBox(widget Widget) WidgetBorderBox
```

#### `BorderNode`

/ A border node of one color; widths are top, right, bottom, left.

```foundation
fn BorderNode(box RoundedBox, widths [4]f32, color Rgba, clip NodeClip) GpuNode
```

#### `BoxType`

```foundation
fn BoxType() usize
```

#### `ButtonType`

```foundation
fn ButtonType() usize
```

#### `CalendarOf`

/ GTK_CALENDAR: the calendar behind a widget handle, when it is one.

```foundation
fn CalendarOf(widget Widget) Option<Calendar>
```

#### `CalendarType`

```foundation
fn CalendarType() usize
```

#### `CancelBackendTimeout`

/ g_source_remove for a timer armed by ScheduleBackendTimeout.

```foundation
fn CancelBackendTimeout(source u32) void
```

#### `CanvasStatusText`

/ cairo_status_to_string for the states a surface can be in.

```foundation
fn CanvasStatusText(status i32) String
```

#### `CenterBoxType`

```foundation
fn CenterBoxType() usize
```

#### `CheckButtonOf`

/ The check button behind a widget handle, when it is one.

```foundation
fn CheckButtonOf(widget Widget) Option<CheckButton>
```

#### `CheckButtonType`

```foundation
fn CheckButtonType() usize
```

#### `ChooseApplication`

/ Opens the modal GtkAppChooserDialog and delivers the selected application on acceptance.

```foundation
fn ChooseApplication(parent IsWindow, kind String, $chosen fn(Option<AppInfo>) void) void
```

#### `CloseLoop`

/ Closes the display and the session bus that Init opened and an application left open; a program calls it
/ as its last use of the UI, while the values of the UI thread are still there.

```foundation
fn CloseLoop() void
```

#### `CloseVulkan`

/ gdk_vulkan_context_dispose with the display's device: a closed surface gives back everything its
/ renderer made; the device and the pipelines of the process stay.

```foundation
fn CloseVulkan(&renderer VulkanRenderer) void
```

#### `ColorChooserDialogType`

```foundation
fn ColorChooserDialogType() usize
```

#### `ColorChooserWidgetType`

```foundation
fn ColorChooserWidgetType() usize
```

#### `ColorDialogButtonOf`

/ GTK_COLOR_DIALOG_BUTTON: the color dialog button behind a widget handle, when it is one.

```foundation
fn ColorDialogButtonOf(widget Widget) Option<ColorDialogButton>
```

#### `ColorDialogButtonType`

```foundation
fn ColorDialogButtonType() usize
```

#### `ColorDialogType`

```foundation
fn ColorDialogType() usize
```

#### `ColorMatrixGroupNode`

/ An offscreen group drawn through a color matrix as gsk_color_matrix_node_draw applies it with cairo: rows are
/ graphene's row-vector matrix, offset is added after, each pixel unpremultiplied first and quantized to 8 bits after.

```foundation
fn ColorMatrixGroupNode(x f32, y f32, width f32, height f32, pixelWidth f32, pixelHeight f32, rows [16]f32, offset [4]f32, group u64) GpuNode
```

#### `ColorNode`

/ A rounded color node: background-color under border-radius.

```foundation
fn ColorNode(box RoundedBox, color Rgba, clip NodeClip) GpuNode
```

#### `ColumnViewColumnOf`

/ The column behind an item of a column view's GetColumns list, when it is a live column.

```foundation
fn ColumnViewColumnOf(item ModelItem) Option<ColumnViewColumn>
```

#### `ColumnViewColumnType`

```foundation
fn ColumnViewColumnType() usize
```

#### `ColumnViewOf`

/ The columnview behind a widget handle, when it is one.

```foundation
fn ColumnViewOf(widget Widget) Option<ColumnView>
```

#### `ColumnViewSorterOf`

/ The column view sorter handle for a sorter when it is one.

```foundation
fn ColumnViewSorterOf(sorter IsSorter) Option<ColumnViewSorter>
```

#### `ColumnViewSorterType`

```foundation
fn ColumnViewSorterType() usize
```

#### `ColumnViewType`

```foundation
fn ColumnViewType() usize
```

#### `ComputeBounds`

```foundation
fn ComputeBounds(widget Widget, target Widget) Option<WidgetBounds>
```

#### `ConnectGestureCancel`

/ Connects the sequence cancellation handler without retaining the sequence.

```foundation
fn ConnectGestureCancel(gesture Gesture, $handler fn() void) SignalHandler
```

#### `ContentFormatsForGtype`

/ gdk_content_formats_new_for_gtype.

```foundation
fn ContentFormatsForGtype(typeName String) ContentFormats
```

#### `ContentFormatsForMimeTypes`

/ gdk_content_formats_new of mime types.

```foundation
fn ContentFormatsForMimeTypes(mimes [String]) ContentFormats
```

#### `ContentTypeFile`

/ The g_type_name of G_TYPE_FILE.

```foundation
fn ContentTypeFile() String
```

#### `ContentTypeFileList`

/ The g_type_name of GDK_TYPE_FILE_LIST.

```foundation
fn ContentTypeFileList() String
```

#### `ContentTypeRgba`

```foundation
fn ContentTypeRgba() String
```

#### `ContentTypeString`

/ The g_type_name of G_TYPE_STRING.

```foundation
fn ContentTypeString() String
```

#### `ContentTypeTextBuffer`

/ The g_type_name of GDK_TYPE_RGBA.
/ The g_type_name of GTK_TYPE_TEXT_BUFFER.

```foundation
fn ContentTypeTextBuffer() String
```

#### `ContentTypeTexture`

/ The g_type_name of GDK_TYPE_TEXTURE.

```foundation
fn ContentTypeTexture() String
```

#### `ContentValueOfFile`

/ A G_TYPE_FILE value of a path or URI.

```foundation
fn ContentValueOfFile(file String) ContentValue
```

#### `ContentValueOfFiles`

/ gdk_file_list_new_from_array of paths or URIs.

```foundation
fn ContentValueOfFiles(files [String]) ContentValue
```

#### `ContentValueOfObject`

/ A value of an application type, known by its name and carried by handle; it has no serializer,
/ so it only travels inside the application, as a GObject of an application GType does.

```foundation
fn ContentValueOfObject(typeName String, handle u64) ContentValue
```

#### `ContentValueOfRgba`

/ A GDK_TYPE_RGBA value.

```foundation
fn ContentValueOfRgba(color Rgba) ContentValue
```

#### `ContentValueOfString`

/ g_value_set_string on a G_TYPE_STRING value.

```foundation
fn ContentValueOfString(value String) ContentValue
```

#### `ContentValueOfTexture`

/ A GDK_TYPE_TEXTURE value.

```foundation
fn ContentValueOfTexture(texture Texture) ContentValue
```

#### `ControllerOf`

```foundation
fn ControllerOf(item ModelItem) Option<EventControllerRef>
```

#### `CreateLayout`

/ pango_cairo_create_layout: a layout in the context's default font, serif at 12 points.

```foundation
fn CreateLayout(canvas Canvas) Layout
```

#### `Critical`

/ g_critical in a caller's log domain.

```foundation
fn Critical(domain String, message String) void
```

#### `Debug`

/ g_debug in a caller's log domain, shown only when G_MESSAGES_DEBUG names the domain or "all".

```foundation
fn Debug(domain String, message String) void
```

#### `DecodePicture`

/ Decodes a picture file held in memory, upright as its EXIF orientation asks. It may run on any thread.

```foundation
fn DecodePicture(data Bytes) Option<DecodedPicture>
```

#### `DefaultSettings`

```foundation
fn DefaultSettings() Option<Settings>
```

#### `DeferTask`

/ Keeps a task a handler spawned so that the handler can return at once: the UI loop joins it after the
/ handlers of the iteration ran, before it waits for the next event.

```foundation
fn DeferTask($work Task<void>) void
```

#### `DialogDismissed`

/ Reports whether the user dismissed a dialog.

```foundation
fn DialogDismissed(problem DialogError) bool
```

#### `DialogErrorMessage`

/ The GError message GTK attaches to each dialog error.

```foundation
fn DialogErrorMessage(problem DialogError) String
```

#### `DisplayGetDefault`

```foundation
fn DisplayGetDefault() Option<Display>
```

#### `DragActionAsk`

```foundation
fn DragActionAsk() u32
```

#### `DragActionCopy`

```foundation
fn DragActionCopy() u32
```

#### `DragActionLink`

```foundation
fn DragActionLink() u32
```

#### `DragActionMove`

```foundation
fn DragActionMove() u32
```

#### `DragActionNone`

/ GdkDragAction.

```foundation
fn DragActionNone() u32
```

#### `DragCancelError`

```foundation
fn DragCancelError() u32
```

#### `DragCancelNoTarget`

/ GdkDragCancelReason.

```foundation
fn DragCancelNoTarget() u32
```

#### `DragCancelUserCancelled`

```foundation
fn DragCancelUserCancelled() u32
```

#### `DragIconCreateWidgetForValue`

/ gtk_drag_icon_create_widget_for_value: a label for a string and a swatch for a color. Files,
/ paintables, text buffers and render nodes give no widget until the image takes those sources.

```foundation
fn DragIconCreateWidgetForValue(value ContentValue) Option<WidgetRef>
```

#### `DragIconForDrag`

/ gtk_drag_icon_get_for_drag: the icon of a drag, made the first time it is asked for.

```foundation
fn DragIconForDrag(drag Drag) DragIcon
```

#### `DragIconSetFromPaintable`

/ gtk_drag_icon_set_from_paintable.

```foundation
fn DragIconSetFromPaintable(drag Drag, paintable Paintable, hotX i32, hotY i32) void
```

#### `DrawVulkan`

/ Draws one frame and presents it; returns microseconds spent waiting for the swapchain.

```foundation
fn DrawVulkan(&renderer VulkanRenderer, frame RenderFrame) u64
```

#### `DropDownOf`

/ GTK_DROP_DOWN: the drop down behind a widget handle, when it is one.

```foundation
fn DropDownOf(widget Widget) Option<DropDown>
```

#### `DropDownType`

```foundation
fn DropDownType() usize
```

#### `EditableInsertText`

/ gtk_editable_insert_text with the whole text; the position after the inserted text.

```foundation
fn EditableInsertText(editable Editable, value String, position i32) i32
```

#### `EditableType`

```foundation
fn EditableType() usize
```

#### `EndProcess`

/ Ends the program as returning from main does in C: what was written is flushed, the status is kept and the
/ memory is left to the system. A kept call that never returns holds the end for ten seconds at most.

```foundation
fn EndProcess(status i32) void
```

#### `EntryType`

```foundation
fn EntryType() usize
```

#### `ErrorBell`

/ gtk_widget_error_bell.

```foundation
fn ErrorBell(widget Widget) void
```

#### `EventControllerScrollFlagsBothAxes`

```foundation
fn EventControllerScrollFlagsBothAxes() u32
```

#### `EventControllerScrollFlagsDiscrete`

```foundation
fn EventControllerScrollFlagsDiscrete() u32
```

#### `EventControllerScrollFlagsHorizontal`

```foundation
fn EventControllerScrollFlagsHorizontal() u32
```

#### `EventControllerScrollFlagsKinetic`

```foundation
fn EventControllerScrollFlagsKinetic() u32
```

#### `EventControllerScrollFlagsVertical`

```foundation
fn EventControllerScrollFlagsVertical() u32
```

#### `ExpanderOf`

/ The expander behind a widget handle, when it is one.

```foundation
fn ExpanderOf(widget Widget) Option<Expander>
```

#### `ExpanderType`

```foundation
fn ExpanderType() usize
```

#### `FileDialogType`

```foundation
fn FileDialogType() usize
```

#### `FileFilterType`

```foundation
fn FileFilterType() usize
```

#### `FirstChild`

```foundation
fn FirstChild(widget Widget) Option<WidgetRef>
```

#### `FixedType`

```foundation
fn FixedType() usize
```

#### `FlowBoxChildOf`

/ A flow box child handle for widget when it is one.

```foundation
fn FlowBoxChildOf(widget Widget) Option<FlowBoxChild>
```

#### `FlowBoxChildType`

```foundation
fn FlowBoxChildType() usize
```

#### `FlowBoxOf`

/ A flow box handle for widget when it is one.

```foundation
fn FlowBoxOf(widget Widget) Option<FlowBox>
```

#### `FlowBoxType`

```foundation
fn FlowBoxType() usize
```

#### `FontCharacters`

/ The characters between first and last, both included, that the best matching font of a family can draw; nothing when
/ no font is installed: pango_context_load_font with pango_font_has_char.

```foundation
fn FontCharacters(family String, first u32, last u32) Option<own List<u32>>
```

#### `FontDialogButtonOf`

/ GTK_FONT_DIALOG_BUTTON: the font dialog button behind a widget handle, when it is one.

```foundation
fn FontDialogButtonOf(widget Widget) Option<FontDialogButton>
```

#### `FontDialogButtonType`

```foundation
fn FontDialogButtonType() usize
```

#### `FrameType`

```foundation
fn FrameType() usize
```

#### `GetApplicationName`

/ g_get_application_name: the name set, else the program name.

```foundation
fn GetApplicationName() String
```

#### `GetProgramName`

/ g_get_prgname.

```foundation
fn GetProgramName() String
```

#### `GetUiDispatcher`

/ The dispatcher of the calling thread's UI loop, usable from other threads once moved there.

```foundation
fn GetUiDispatcher() UiDispatcher
```

#### `GlassAccelerated`

```foundation
fn GlassAccelerated(widget Widget) bool
```

#### `GlassSupported`

/ sit_glass_supported.

```foundation
fn GlassSupported() bool
```

#### `GlyphNode`

/ A glyph coverage mask from the atlas tinted with color.

```foundation
fn GlyphNode(x f32, y f32, width f32, height f32, uv [4]f32, color Rgba, clip NodeClip) GpuNode
```

#### `GradientNode`

/ A gradient image cut to area: geometry is start and end points for linear, center and radii for radial, in image space.

```foundation
fn GradientNode(kind f32, bounds [4]f32, area RoundedBox, place GradientPlacement, geometry [4]f32, repeating bool, aspect f32, first u64, count u64, clip NodeClip) GpuNode
```

#### `GraphicsAccelerated`

/ Whether a graphics card draws the windows of this program. False until the first window is drawn, and when the
/ processor draws them because no Vulkan driver was found for the card.

```foundation
fn GraphicsAccelerated() bool
```

#### `GridOf`

/ The grid behind a widget handle, when it is one.

```foundation
fn GridOf(widget Widget) Option<Grid>
```

#### `GridViewOf`

/ A grid view handle for widget when it is one.

```foundation
fn GridViewOf(widget Widget) Option<GridView>
```

#### `GridViewType`

```foundation
fn GridViewType() usize
```

#### `GroupNode`

/ An offscreen group drawn at opacity; uv spans its pixels, as the group sampler is unnormalized.

```foundation
fn GroupNode(x f32, y f32, width f32, height f32, pixelWidth f32, pixelHeight f32, opacity f32, group u64, additive bool) GpuNode
```

#### `HeaderBarType`

```foundation
fn HeaderBarType() usize
```

#### `HoldPaintable`

/ Keeps a paintable, such as the one of a snapshot, while the application may show it again; ReleasePaintable gives it back.

```foundation
fn HoldPaintable(paintable IsPaintable) void
```

#### `IconPaintableOf`

/ The icon paintable behind a paintable, when it is one.

```foundation
fn IconPaintableOf(paintable IsPaintable) Option<IconPaintable>
```

#### `IconPaintableType`

/ The type id of GtkIconPaintable.

```foundation
fn IconPaintableType() usize
```

#### `IconThemeGetForDisplay`

/ gtk_icon_theme_get_for_display: the theme the display shares, named by its settings.

```foundation
fn IconThemeGetForDisplay(display Display) IconTheme
```

#### `IdentityMatrix`

```foundation
fn IdentityMatrix() Matrix
```

#### `ImContextSimpleAddComposeFile`

/ gtk_im_context_simple_add_compose_file.

```foundation
fn ImContextSimpleAddComposeFile(composeFile String) void
```

#### `ImContextSimpleAddTable`

/ gtk_im_context_simple_add_table: rows of maxSeqLen keysyms then the high and low words of the
/ character.

```foundation
fn ImContextSimpleAddTable(&rows arena<u16>, maxSeqLen i32, sequences i32) void
```

#### `ImageType`

```foundation
fn ImageType() usize
```

#### `InInputDispatch`

/ True while the display's event source is dispatching: the code running was reached from a compositor event,
/ such as user input, rather than from a timeout, an idle or a posted callback.

```foundation
fn InInputDispatch() bool
```

#### `Init`

/ gtk_init: opens the display and starts the UI thread's main context without an application, so that
/ windows can be shown and the loop driven with Iterate; a later Application.Run adopts this display.

```foundation
fn Init() void
```

#### `InitCheck`

/ gtk_init_check reports whether the display could be opened.

```foundation
fn InitCheck() bool
```

#### `InputHintsEmoji`

```foundation
fn InputHintsEmoji() u32
```

#### `InputHintsInhibitOsk`

```foundation
fn InputHintsInhibitOsk() u32
```

#### `InputHintsLowercase`

```foundation
fn InputHintsLowercase() u32
```

#### `InputHintsNoEmoji`

```foundation
fn InputHintsNoEmoji() u32
```

#### `InputHintsNoSpellcheck`

```foundation
fn InputHintsNoSpellcheck() u32
```

#### `InputHintsNone`

```foundation
fn InputHintsNone() u32
```

#### `InputHintsPrivate`

```foundation
fn InputHintsPrivate() u32
```

#### `InputHintsSpellcheck`

```foundation
fn InputHintsSpellcheck() u32
```

#### `InputHintsUppercaseChars`

```foundation
fn InputHintsUppercaseChars() u32
```

#### `InputHintsUppercaseSentences`

```foundation
fn InputHintsUppercaseSentences() u32
```

#### `InputHintsUppercaseWords`

```foundation
fn InputHintsUppercaseWords() u32
```

#### `InputHintsVerticalWriting`

```foundation
fn InputHintsVerticalWriting() u32
```

#### `InputHintsWordCompletion`

```foundation
fn InputHintsWordCompletion() u32
```

#### `InsertBefore`

```foundation
fn InsertBefore(widget Widget, parent Widget, nextSibling Widget) void
```

#### `InsetShadowNode`

/ An inset box-shadow drawn inside box.

```foundation
fn InsetShadowNode(box RoundedBox, offsetX f32, offsetY f32, spread f32, blur f32, color Rgba, clip NodeClip) GpuNode
```

#### `InvalidListPosition`

/ GTK_INVALID_LIST_POSITION.

```foundation
fn InvalidListPosition() u32
```

#### `Iterate`

/ g_main_context_iteration on the UI thread's context: dispatches what is ready (input, the frame, the
/ bus, timeouts and idles by priority), waiting for something when block is set. Called from a handler
/ that the loop is dispatching, it runs the timeouts and idles only, since the display is in use.
/ Without Init or an application it needs no display: bus messages, descriptors, signals, timeouts and
/ idles are served, as a service without windows needs.

```foundation
fn Iterate(block bool) bool
```

#### `Key0`

```foundation
fn Key0() u32
```

#### `Key1`

```foundation
fn Key1() u32
```

#### `Key10ChannelsDown`

```foundation
fn Key10ChannelsDown() u32
```

#### `Key10ChannelsUp`

```foundation
fn Key10ChannelsUp() u32
```

#### `Key2`

```foundation
fn Key2() u32
```

#### `Key3`

```foundation
fn Key3() u32
```

#### `Key3270_AltCursor`

```foundation
fn Key3270_AltCursor() u32
```

#### `Key3270_Attn`

```foundation
fn Key3270_Attn() u32
```

#### `Key3270_BackTab`

```foundation
fn Key3270_BackTab() u32
```

#### `Key3270_ChangeScreen`

```foundation
fn Key3270_ChangeScreen() u32
```

#### `Key3270_Copy`

```foundation
fn Key3270_Copy() u32
```

#### `Key3270_CursorBlink`

```foundation
fn Key3270_CursorBlink() u32
```

#### `Key3270_CursorSelect`

```foundation
fn Key3270_CursorSelect() u32
```

#### `Key3270_DeleteWord`

```foundation
fn Key3270_DeleteWord() u32
```

#### `Key3270_Duplicate`

```foundation
fn Key3270_Duplicate() u32
```

#### `Key3270_Enter`

```foundation
fn Key3270_Enter() u32
```

#### `Key3270_EraseEOF`

```foundation
fn Key3270_EraseEOF() u32
```

#### `Key3270_EraseInput`

```foundation
fn Key3270_EraseInput() u32
```

#### `Key3270_ExSelect`

```foundation
fn Key3270_ExSelect() u32
```

#### `Key3270_FieldMark`

```foundation
fn Key3270_FieldMark() u32
```

#### `Key3270_Ident`

```foundation
fn Key3270_Ident() u32
```

#### `Key3270_Jump`

```foundation
fn Key3270_Jump() u32
```

#### `Key3270_KeyClick`

```foundation
fn Key3270_KeyClick() u32
```

#### `Key3270_Left2`

```foundation
fn Key3270_Left2() u32
```

#### `Key3270_PA1`

```foundation
fn Key3270_PA1() u32
```

#### `Key3270_PA2`

```foundation
fn Key3270_PA2() u32
```

#### `Key3270_PA3`

```foundation
fn Key3270_PA3() u32
```

#### `Key3270_Play`

```foundation
fn Key3270_Play() u32
```

#### `Key3270_PrintScreen`

```foundation
fn Key3270_PrintScreen() u32
```

#### `Key3270_Quit`

```foundation
fn Key3270_Quit() u32
```

#### `Key3270_Record`

```foundation
fn Key3270_Record() u32
```

#### `Key3270_Reset`

```foundation
fn Key3270_Reset() u32
```

#### `Key3270_Right2`

```foundation
fn Key3270_Right2() u32
```

#### `Key3270_Rule`

```foundation
fn Key3270_Rule() u32
```

#### `Key3270_Setup`

```foundation
fn Key3270_Setup() u32
```

#### `Key3270_Test`

```foundation
fn Key3270_Test() u32
```

#### `Key3DMode`

```foundation
fn Key3DMode() u32
```

#### `Key4`

```foundation
fn Key4() u32
```

#### `Key5`

```foundation
fn Key5() u32
```

#### `Key6`

```foundation
fn Key6() u32
```

#### `Key7`

```foundation
fn Key7() u32
```

#### `Key8`

```foundation
fn Key8() u32
```

#### `Key9`

```foundation
fn Key9() u32
```

#### `KeyA`

```foundation
fn KeyA() u32
```

#### `KeyAE`

```foundation
fn KeyAE() u32
```

#### `KeyALSToggle`

```foundation
fn KeyALSToggle() u32
```

#### `KeyAacute`

```foundation
fn KeyAacute() u32
```

#### `KeyAbelowdot`

```foundation
fn KeyAbelowdot() u32
```

#### `KeyAbreve`

```foundation
fn KeyAbreve() u32
```

#### `KeyAbreveacute`

```foundation
fn KeyAbreveacute() u32
```

#### `KeyAbrevebelowdot`

```foundation
fn KeyAbrevebelowdot() u32
```

#### `KeyAbrevegrave`

```foundation
fn KeyAbrevegrave() u32
```

#### `KeyAbrevehook`

```foundation
fn KeyAbrevehook() u32
```

#### `KeyAbrevetilde`

```foundation
fn KeyAbrevetilde() u32
```

#### `KeyAccessX_Enable`

```foundation
fn KeyAccessX_Enable() u32
```

#### `KeyAccessX_Feedback_Enable`

```foundation
fn KeyAccessX_Feedback_Enable() u32
```

#### `KeyAccessibility`

```foundation
fn KeyAccessibility() u32
```

#### `KeyAcircumflex`

```foundation
fn KeyAcircumflex() u32
```

#### `KeyAcircumflexacute`

```foundation
fn KeyAcircumflexacute() u32
```

#### `KeyAcircumflexbelowdot`

```foundation
fn KeyAcircumflexbelowdot() u32
```

#### `KeyAcircumflexgrave`

```foundation
fn KeyAcircumflexgrave() u32
```

#### `KeyAcircumflexhook`

```foundation
fn KeyAcircumflexhook() u32
```

#### `KeyAcircumflextilde`

```foundation
fn KeyAcircumflextilde() u32
```

#### `KeyAddFavorite`

```foundation
fn KeyAddFavorite() u32
```

#### `KeyAddressbook`

```foundation
fn KeyAddressbook() u32
```

#### `KeyAdiaeresis`

```foundation
fn KeyAdiaeresis() u32
```

#### `KeyAgrave`

```foundation
fn KeyAgrave() u32
```

#### `KeyAhook`

```foundation
fn KeyAhook() u32
```

#### `KeyAlt_L`

```foundation
fn KeyAlt_L() u32
```

#### `KeyAlt_R`

```foundation
fn KeyAlt_R() u32
```

#### `KeyAmacron`

```foundation
fn KeyAmacron() u32
```

#### `KeyAogonek`

```foundation
fn KeyAogonek() u32
```

#### `KeyAppSelect`

```foundation
fn KeyAppSelect() u32
```

#### `KeyApplicationLeft`

```foundation
fn KeyApplicationLeft() u32
```

#### `KeyApplicationRight`

```foundation
fn KeyApplicationRight() u32
```

#### `KeyArabic_0`

```foundation
fn KeyArabic_0() u32
```

#### `KeyArabic_1`

```foundation
fn KeyArabic_1() u32
```

#### `KeyArabic_2`

```foundation
fn KeyArabic_2() u32
```

#### `KeyArabic_3`

```foundation
fn KeyArabic_3() u32
```

#### `KeyArabic_4`

```foundation
fn KeyArabic_4() u32
```

#### `KeyArabic_5`

```foundation
fn KeyArabic_5() u32
```

#### `KeyArabic_6`

```foundation
fn KeyArabic_6() u32
```

#### `KeyArabic_7`

```foundation
fn KeyArabic_7() u32
```

#### `KeyArabic_8`

```foundation
fn KeyArabic_8() u32
```

#### `KeyArabic_9`

```foundation
fn KeyArabic_9() u32
```

#### `KeyArabic_ain`

```foundation
fn KeyArabic_ain() u32
```

#### `KeyArabic_alef`

```foundation
fn KeyArabic_alef() u32
```

#### `KeyArabic_alefmaksura`

```foundation
fn KeyArabic_alefmaksura() u32
```

#### `KeyArabic_beh`

```foundation
fn KeyArabic_beh() u32
```

#### `KeyArabic_comma`

```foundation
fn KeyArabic_comma() u32
```

#### `KeyArabic_dad`

```foundation
fn KeyArabic_dad() u32
```

#### `KeyArabic_dal`

```foundation
fn KeyArabic_dal() u32
```

#### `KeyArabic_damma`

```foundation
fn KeyArabic_damma() u32
```

#### `KeyArabic_dammatan`

```foundation
fn KeyArabic_dammatan() u32
```

#### `KeyArabic_ddal`

```foundation
fn KeyArabic_ddal() u32
```

#### `KeyArabic_farsi_yeh`

```foundation
fn KeyArabic_farsi_yeh() u32
```

#### `KeyArabic_fatha`

```foundation
fn KeyArabic_fatha() u32
```

#### `KeyArabic_fathatan`

```foundation
fn KeyArabic_fathatan() u32
```

#### `KeyArabic_feh`

```foundation
fn KeyArabic_feh() u32
```

#### `KeyArabic_fullstop`

```foundation
fn KeyArabic_fullstop() u32
```

#### `KeyArabic_gaf`

```foundation
fn KeyArabic_gaf() u32
```

#### `KeyArabic_ghain`

```foundation
fn KeyArabic_ghain() u32
```

#### `KeyArabic_ha`

```foundation
fn KeyArabic_ha() u32
```

#### `KeyArabic_hah`

```foundation
fn KeyArabic_hah() u32
```

#### `KeyArabic_hamza`

```foundation
fn KeyArabic_hamza() u32
```

#### `KeyArabic_hamza_above`

```foundation
fn KeyArabic_hamza_above() u32
```

#### `KeyArabic_hamza_below`

```foundation
fn KeyArabic_hamza_below() u32
```

#### `KeyArabic_hamzaonalef`

```foundation
fn KeyArabic_hamzaonalef() u32
```

#### `KeyArabic_hamzaonwaw`

```foundation
fn KeyArabic_hamzaonwaw() u32
```

#### `KeyArabic_hamzaonyeh`

```foundation
fn KeyArabic_hamzaonyeh() u32
```

#### `KeyArabic_hamzaunderalef`

```foundation
fn KeyArabic_hamzaunderalef() u32
```

#### `KeyArabic_heh`

```foundation
fn KeyArabic_heh() u32
```

#### `KeyArabic_heh_doachashmee`

```foundation
fn KeyArabic_heh_doachashmee() u32
```

#### `KeyArabic_heh_goal`

```foundation
fn KeyArabic_heh_goal() u32
```

#### `KeyArabic_jeem`

```foundation
fn KeyArabic_jeem() u32
```

#### `KeyArabic_jeh`

```foundation
fn KeyArabic_jeh() u32
```

#### `KeyArabic_kaf`

```foundation
fn KeyArabic_kaf() u32
```

#### `KeyArabic_kasra`

```foundation
fn KeyArabic_kasra() u32
```

#### `KeyArabic_kasratan`

```foundation
fn KeyArabic_kasratan() u32
```

#### `KeyArabic_keheh`

```foundation
fn KeyArabic_keheh() u32
```

#### `KeyArabic_khah`

```foundation
fn KeyArabic_khah() u32
```

#### `KeyArabic_lam`

```foundation
fn KeyArabic_lam() u32
```

#### `KeyArabic_madda_above`

```foundation
fn KeyArabic_madda_above() u32
```

#### `KeyArabic_maddaonalef`

```foundation
fn KeyArabic_maddaonalef() u32
```

#### `KeyArabic_meem`

```foundation
fn KeyArabic_meem() u32
```

#### `KeyArabic_noon`

```foundation
fn KeyArabic_noon() u32
```

#### `KeyArabic_noon_ghunna`

```foundation
fn KeyArabic_noon_ghunna() u32
```

#### `KeyArabic_peh`

```foundation
fn KeyArabic_peh() u32
```

#### `KeyArabic_percent`

```foundation
fn KeyArabic_percent() u32
```

#### `KeyArabic_qaf`

```foundation
fn KeyArabic_qaf() u32
```

#### `KeyArabic_question_mark`

```foundation
fn KeyArabic_question_mark() u32
```

#### `KeyArabic_ra`

```foundation
fn KeyArabic_ra() u32
```

#### `KeyArabic_rreh`

```foundation
fn KeyArabic_rreh() u32
```

#### `KeyArabic_sad`

```foundation
fn KeyArabic_sad() u32
```

#### `KeyArabic_seen`

```foundation
fn KeyArabic_seen() u32
```

#### `KeyArabic_semicolon`

```foundation
fn KeyArabic_semicolon() u32
```

#### `KeyArabic_shadda`

```foundation
fn KeyArabic_shadda() u32
```

#### `KeyArabic_sheen`

```foundation
fn KeyArabic_sheen() u32
```

#### `KeyArabic_sukun`

```foundation
fn KeyArabic_sukun() u32
```

#### `KeyArabic_superscript_alef`

```foundation
fn KeyArabic_superscript_alef() u32
```

#### `KeyArabic_switch`

```foundation
fn KeyArabic_switch() u32
```

#### `KeyArabic_tah`

```foundation
fn KeyArabic_tah() u32
```

#### `KeyArabic_tatweel`

```foundation
fn KeyArabic_tatweel() u32
```

#### `KeyArabic_tcheh`

```foundation
fn KeyArabic_tcheh() u32
```

#### `KeyArabic_teh`

```foundation
fn KeyArabic_teh() u32
```

#### `KeyArabic_tehmarbuta`

```foundation
fn KeyArabic_tehmarbuta() u32
```

#### `KeyArabic_thal`

```foundation
fn KeyArabic_thal() u32
```

#### `KeyArabic_theh`

```foundation
fn KeyArabic_theh() u32
```

#### `KeyArabic_tteh`

```foundation
fn KeyArabic_tteh() u32
```

#### `KeyArabic_veh`

```foundation
fn KeyArabic_veh() u32
```

#### `KeyArabic_waw`

```foundation
fn KeyArabic_waw() u32
```

#### `KeyArabic_yeh`

```foundation
fn KeyArabic_yeh() u32
```

#### `KeyArabic_yeh_baree`

```foundation
fn KeyArabic_yeh_baree() u32
```

#### `KeyArabic_zah`

```foundation
fn KeyArabic_zah() u32
```

#### `KeyArabic_zain`

```foundation
fn KeyArabic_zain() u32
```

#### `KeyAring`

```foundation
fn KeyAring() u32
```

#### `KeyArmenian_AT`

```foundation
fn KeyArmenian_AT() u32
```

#### `KeyArmenian_AYB`

```foundation
fn KeyArmenian_AYB() u32
```

#### `KeyArmenian_BEN`

```foundation
fn KeyArmenian_BEN() u32
```

#### `KeyArmenian_CHA`

```foundation
fn KeyArmenian_CHA() u32
```

#### `KeyArmenian_DA`

```foundation
fn KeyArmenian_DA() u32
```

#### `KeyArmenian_DZA`

```foundation
fn KeyArmenian_DZA() u32
```

#### `KeyArmenian_E`

```foundation
fn KeyArmenian_E() u32
```

#### `KeyArmenian_FE`

```foundation
fn KeyArmenian_FE() u32
```

#### `KeyArmenian_GHAT`

```foundation
fn KeyArmenian_GHAT() u32
```

#### `KeyArmenian_GIM`

```foundation
fn KeyArmenian_GIM() u32
```

#### `KeyArmenian_HI`

```foundation
fn KeyArmenian_HI() u32
```

#### `KeyArmenian_HO`

```foundation
fn KeyArmenian_HO() u32
```

#### `KeyArmenian_INI`

```foundation
fn KeyArmenian_INI() u32
```

#### `KeyArmenian_JE`

```foundation
fn KeyArmenian_JE() u32
```

#### `KeyArmenian_KE`

```foundation
fn KeyArmenian_KE() u32
```

#### `KeyArmenian_KEN`

```foundation
fn KeyArmenian_KEN() u32
```

#### `KeyArmenian_KHE`

```foundation
fn KeyArmenian_KHE() u32
```

#### `KeyArmenian_LYUN`

```foundation
fn KeyArmenian_LYUN() u32
```

#### `KeyArmenian_MEN`

```foundation
fn KeyArmenian_MEN() u32
```

#### `KeyArmenian_NU`

```foundation
fn KeyArmenian_NU() u32
```

#### `KeyArmenian_O`

```foundation
fn KeyArmenian_O() u32
```

#### `KeyArmenian_PE`

```foundation
fn KeyArmenian_PE() u32
```

#### `KeyArmenian_PYUR`

```foundation
fn KeyArmenian_PYUR() u32
```

#### `KeyArmenian_RA`

```foundation
fn KeyArmenian_RA() u32
```

#### `KeyArmenian_RE`

```foundation
fn KeyArmenian_RE() u32
```

#### `KeyArmenian_SE`

```foundation
fn KeyArmenian_SE() u32
```

#### `KeyArmenian_SHA`

```foundation
fn KeyArmenian_SHA() u32
```

#### `KeyArmenian_TCHE`

```foundation
fn KeyArmenian_TCHE() u32
```

#### `KeyArmenian_TO`

```foundation
fn KeyArmenian_TO() u32
```

#### `KeyArmenian_TSA`

```foundation
fn KeyArmenian_TSA() u32
```

#### `KeyArmenian_TSO`

```foundation
fn KeyArmenian_TSO() u32
```

#### `KeyArmenian_TYUN`

```foundation
fn KeyArmenian_TYUN() u32
```

#### `KeyArmenian_VEV`

```foundation
fn KeyArmenian_VEV() u32
```

#### `KeyArmenian_VO`

```foundation
fn KeyArmenian_VO() u32
```

#### `KeyArmenian_VYUN`

```foundation
fn KeyArmenian_VYUN() u32
```

#### `KeyArmenian_YECH`

```foundation
fn KeyArmenian_YECH() u32
```

#### `KeyArmenian_ZA`

```foundation
fn KeyArmenian_ZA() u32
```

#### `KeyArmenian_ZHE`

```foundation
fn KeyArmenian_ZHE() u32
```

#### `KeyArmenian_accent`

```foundation
fn KeyArmenian_accent() u32
```

#### `KeyArmenian_amanak`

```foundation
fn KeyArmenian_amanak() u32
```

#### `KeyArmenian_apostrophe`

```foundation
fn KeyArmenian_apostrophe() u32
```

#### `KeyArmenian_at`

```foundation
fn KeyArmenian_at() u32
```

#### `KeyArmenian_ayb`

```foundation
fn KeyArmenian_ayb() u32
```

#### `KeyArmenian_ben`

```foundation
fn KeyArmenian_ben() u32
```

#### `KeyArmenian_but`

```foundation
fn KeyArmenian_but() u32
```

#### `KeyArmenian_cha`

```foundation
fn KeyArmenian_cha() u32
```

#### `KeyArmenian_da`

```foundation
fn KeyArmenian_da() u32
```

#### `KeyArmenian_dza`

```foundation
fn KeyArmenian_dza() u32
```

#### `KeyArmenian_e`

```foundation
fn KeyArmenian_e() u32
```

#### `KeyArmenian_exclam`

```foundation
fn KeyArmenian_exclam() u32
```

#### `KeyArmenian_fe`

```foundation
fn KeyArmenian_fe() u32
```

#### `KeyArmenian_full_stop`

```foundation
fn KeyArmenian_full_stop() u32
```

#### `KeyArmenian_ghat`

```foundation
fn KeyArmenian_ghat() u32
```

#### `KeyArmenian_gim`

```foundation
fn KeyArmenian_gim() u32
```

#### `KeyArmenian_hi`

```foundation
fn KeyArmenian_hi() u32
```

#### `KeyArmenian_ho`

```foundation
fn KeyArmenian_ho() u32
```

#### `KeyArmenian_hyphen`

```foundation
fn KeyArmenian_hyphen() u32
```

#### `KeyArmenian_ini`

```foundation
fn KeyArmenian_ini() u32
```

#### `KeyArmenian_je`

```foundation
fn KeyArmenian_je() u32
```

#### `KeyArmenian_ke`

```foundation
fn KeyArmenian_ke() u32
```

#### `KeyArmenian_ken`

```foundation
fn KeyArmenian_ken() u32
```

#### `KeyArmenian_khe`

```foundation
fn KeyArmenian_khe() u32
```

#### `KeyArmenian_ligature_ew`

```foundation
fn KeyArmenian_ligature_ew() u32
```

#### `KeyArmenian_lyun`

```foundation
fn KeyArmenian_lyun() u32
```

#### `KeyArmenian_men`

```foundation
fn KeyArmenian_men() u32
```

#### `KeyArmenian_nu`

```foundation
fn KeyArmenian_nu() u32
```

#### `KeyArmenian_o`

```foundation
fn KeyArmenian_o() u32
```

#### `KeyArmenian_paruyk`

```foundation
fn KeyArmenian_paruyk() u32
```

#### `KeyArmenian_pe`

```foundation
fn KeyArmenian_pe() u32
```

#### `KeyArmenian_pyur`

```foundation
fn KeyArmenian_pyur() u32
```

#### `KeyArmenian_question`

```foundation
fn KeyArmenian_question() u32
```

#### `KeyArmenian_ra`

```foundation
fn KeyArmenian_ra() u32
```

#### `KeyArmenian_re`

```foundation
fn KeyArmenian_re() u32
```

#### `KeyArmenian_se`

```foundation
fn KeyArmenian_se() u32
```

#### `KeyArmenian_separation_mark`

```foundation
fn KeyArmenian_separation_mark() u32
```

#### `KeyArmenian_sha`

```foundation
fn KeyArmenian_sha() u32
```

#### `KeyArmenian_shesht`

```foundation
fn KeyArmenian_shesht() u32
```

#### `KeyArmenian_tche`

```foundation
fn KeyArmenian_tche() u32
```

#### `KeyArmenian_to`

```foundation
fn KeyArmenian_to() u32
```

#### `KeyArmenian_tsa`

```foundation
fn KeyArmenian_tsa() u32
```

#### `KeyArmenian_tso`

```foundation
fn KeyArmenian_tso() u32
```

#### `KeyArmenian_tyun`

```foundation
fn KeyArmenian_tyun() u32
```

#### `KeyArmenian_verjaket`

```foundation
fn KeyArmenian_verjaket() u32
```

#### `KeyArmenian_vev`

```foundation
fn KeyArmenian_vev() u32
```

#### `KeyArmenian_vo`

```foundation
fn KeyArmenian_vo() u32
```

#### `KeyArmenian_vyun`

```foundation
fn KeyArmenian_vyun() u32
```

#### `KeyArmenian_yech`

```foundation
fn KeyArmenian_yech() u32
```

#### `KeyArmenian_yentamna`

```foundation
fn KeyArmenian_yentamna() u32
```

#### `KeyArmenian_za`

```foundation
fn KeyArmenian_za() u32
```

#### `KeyArmenian_zhe`

```foundation
fn KeyArmenian_zhe() u32
```

#### `KeyAspectRatio`

```foundation
fn KeyAspectRatio() u32
```

#### `KeyAssistant`

```foundation
fn KeyAssistant() u32
```

#### `KeyAtilde`

```foundation
fn KeyAtilde() u32
```

#### `KeyAttendantOff`

```foundation
fn KeyAttendantOff() u32
```

#### `KeyAttendantOn`

```foundation
fn KeyAttendantOn() u32
```

#### `KeyAttendantToggle`

```foundation
fn KeyAttendantToggle() u32
```

#### `KeyAudibleBell_Enable`

```foundation
fn KeyAudibleBell_Enable() u32
```

#### `KeyAudio`

```foundation
fn KeyAudio() u32
```

#### `KeyAudioCycleTrack`

```foundation
fn KeyAudioCycleTrack() u32
```

#### `KeyAudioDesc`

```foundation
fn KeyAudioDesc() u32
```

#### `KeyAudioForward`

```foundation
fn KeyAudioForward() u32
```

#### `KeyAudioLowerVolume`

```foundation
fn KeyAudioLowerVolume() u32
```

#### `KeyAudioMedia`

```foundation
fn KeyAudioMedia() u32
```

#### `KeyAudioMicMute`

```foundation
fn KeyAudioMicMute() u32
```

#### `KeyAudioMute`

```foundation
fn KeyAudioMute() u32
```

#### `KeyAudioNext`

```foundation
fn KeyAudioNext() u32
```

#### `KeyAudioPause`

```foundation
fn KeyAudioPause() u32
```

#### `KeyAudioPlay`

```foundation
fn KeyAudioPlay() u32
```

#### `KeyAudioPreset`

```foundation
fn KeyAudioPreset() u32
```

#### `KeyAudioPrev`

```foundation
fn KeyAudioPrev() u32
```

#### `KeyAudioRaiseVolume`

```foundation
fn KeyAudioRaiseVolume() u32
```

#### `KeyAudioRandomPlay`

```foundation
fn KeyAudioRandomPlay() u32
```

#### `KeyAudioRecord`

```foundation
fn KeyAudioRecord() u32
```

#### `KeyAudioRepeat`

```foundation
fn KeyAudioRepeat() u32
```

#### `KeyAudioRewind`

```foundation
fn KeyAudioRewind() u32
```

#### `KeyAudioStop`

```foundation
fn KeyAudioStop() u32
```

#### `KeyAutopilotEngageToggle`

```foundation
fn KeyAutopilotEngageToggle() u32
```

#### `KeyAway`

```foundation
fn KeyAway() u32
```

#### `KeyB`

```foundation
fn KeyB() u32
```

#### `KeyBabovedot`

```foundation
fn KeyBabovedot() u32
```

#### `KeyBack`

```foundation
fn KeyBack() u32
```

#### `KeyBackForward`

```foundation
fn KeyBackForward() u32
```

#### `KeyBackSpace`

```foundation
fn KeyBackSpace() u32
```

#### `KeyBattery`

```foundation
fn KeyBattery() u32
```

#### `KeyBegin`

```foundation
fn KeyBegin() u32
```

#### `KeyBlue`

```foundation
fn KeyBlue() u32
```

#### `KeyBluetooth`

```foundation
fn KeyBluetooth() u32
```

#### `KeyBook`

```foundation
fn KeyBook() u32
```

#### `KeyBounceKeys_Enable`

```foundation
fn KeyBounceKeys_Enable() u32
```

#### `KeyBreak`

```foundation
fn KeyBreak() u32
```

#### `KeyBrightnessAdjust`

```foundation
fn KeyBrightnessAdjust() u32
```

#### `KeyBrightnessAuto`

```foundation
fn KeyBrightnessAuto() u32
```

#### `KeyBrightnessMax`

```foundation
fn KeyBrightnessMax() u32
```

#### `KeyBrightnessMin`

```foundation
fn KeyBrightnessMin() u32
```

#### `KeyButtonconfig`

```foundation
fn KeyButtonconfig() u32
```

#### `KeyByelorussian_SHORTU`

```foundation
fn KeyByelorussian_SHORTU() u32
```

#### `KeyByelorussian_shortu`

```foundation
fn KeyByelorussian_shortu() u32
```

#### `KeyC`

```foundation
fn KeyC() u32
```

#### `KeyCD`

```foundation
fn KeyCD() u32
```

#### `KeyCH`

```foundation
fn KeyCH() u32
```

#### `KeyC_H`

```foundation
fn KeyC_H() u32
```

#### `KeyC_h`

```foundation
fn KeyC_h() u32
```

#### `KeyCabovedot`

```foundation
fn KeyCabovedot() u32
```

#### `KeyCacute`

```foundation
fn KeyCacute() u32
```

#### `KeyCalculator`

```foundation
fn KeyCalculator() u32
```

#### `KeyCalendar`

```foundation
fn KeyCalendar() u32
```

#### `KeyCameraAccessDisable`

```foundation
fn KeyCameraAccessDisable() u32
```

#### `KeyCameraAccessEnable`

```foundation
fn KeyCameraAccessEnable() u32
```

#### `KeyCameraAccessToggle`

```foundation
fn KeyCameraAccessToggle() u32
```

#### `KeyCameraDown`

```foundation
fn KeyCameraDown() u32
```

#### `KeyCameraFocus`

```foundation
fn KeyCameraFocus() u32
```

#### `KeyCameraLeft`

```foundation
fn KeyCameraLeft() u32
```

#### `KeyCameraRight`

```foundation
fn KeyCameraRight() u32
```

#### `KeyCameraUp`

```foundation
fn KeyCameraUp() u32
```

#### `KeyCameraZoomIn`

```foundation
fn KeyCameraZoomIn() u32
```

#### `KeyCameraZoomOut`

```foundation
fn KeyCameraZoomOut() u32
```

#### `KeyCancel`

```foundation
fn KeyCancel() u32
```

#### `KeyCaps_Lock`

```foundation
fn KeyCaps_Lock() u32
```

#### `KeyCcaron`

```foundation
fn KeyCcaron() u32
```

#### `KeyCcedilla`

```foundation
fn KeyCcedilla() u32
```

#### `KeyCcircumflex`

```foundation
fn KeyCcircumflex() u32
```

#### `KeyCh`

```foundation
fn KeyCh() u32
```

#### `KeyChannelDown`

```foundation
fn KeyChannelDown() u32
```

#### `KeyChannelUp`

```foundation
fn KeyChannelUp() u32
```

#### `KeyClear`

```foundation
fn KeyClear() u32
```

#### `KeyClearGrab`

```foundation
fn KeyClearGrab() u32
```

#### `KeyClearvuSonar`

```foundation
fn KeyClearvuSonar() u32
```

#### `KeyClose`

```foundation
fn KeyClose() u32
```

#### `KeyCodeinput`

```foundation
fn KeyCodeinput() u32
```

#### `KeyColonSign`

```foundation
fn KeyColonSign() u32
```

#### `KeyCommunity`

```foundation
fn KeyCommunity() u32
```

#### `KeyContextMenu`

```foundation
fn KeyContextMenu() u32
```

#### `KeyContrastAdjust`

```foundation
fn KeyContrastAdjust() u32
```

#### `KeyControlPanel`

```foundation
fn KeyControlPanel() u32
```

#### `KeyControl_L`

```foundation
fn KeyControl_L() u32
```

#### `KeyControl_R`

```foundation
fn KeyControl_R() u32
```

#### `KeyCopy`

```foundation
fn KeyCopy() u32
```

#### `KeyCruzeiroSign`

```foundation
fn KeyCruzeiroSign() u32
```

#### `KeyCut`

```foundation
fn KeyCut() u32
```

#### `KeyCycleAngle`

```foundation
fn KeyCycleAngle() u32
```

#### `KeyCyrillic_A`

```foundation
fn KeyCyrillic_A() u32
```

#### `KeyCyrillic_BE`

```foundation
fn KeyCyrillic_BE() u32
```

#### `KeyCyrillic_CHE`

```foundation
fn KeyCyrillic_CHE() u32
```

#### `KeyCyrillic_CHE_descender`

```foundation
fn KeyCyrillic_CHE_descender() u32
```

#### `KeyCyrillic_CHE_vertstroke`

```foundation
fn KeyCyrillic_CHE_vertstroke() u32
```

#### `KeyCyrillic_DE`

```foundation
fn KeyCyrillic_DE() u32
```

#### `KeyCyrillic_DZHE`

```foundation
fn KeyCyrillic_DZHE() u32
```

#### `KeyCyrillic_E`

```foundation
fn KeyCyrillic_E() u32
```

#### `KeyCyrillic_EF`

```foundation
fn KeyCyrillic_EF() u32
```

#### `KeyCyrillic_EL`

```foundation
fn KeyCyrillic_EL() u32
```

#### `KeyCyrillic_EM`

```foundation
fn KeyCyrillic_EM() u32
```

#### `KeyCyrillic_EN`

```foundation
fn KeyCyrillic_EN() u32
```

#### `KeyCyrillic_EN_descender`

```foundation
fn KeyCyrillic_EN_descender() u32
```

#### `KeyCyrillic_ER`

```foundation
fn KeyCyrillic_ER() u32
```

#### `KeyCyrillic_ES`

```foundation
fn KeyCyrillic_ES() u32
```

#### `KeyCyrillic_GHE`

```foundation
fn KeyCyrillic_GHE() u32
```

#### `KeyCyrillic_GHE_bar`

```foundation
fn KeyCyrillic_GHE_bar() u32
```

#### `KeyCyrillic_HA`

```foundation
fn KeyCyrillic_HA() u32
```

#### `KeyCyrillic_HARDSIGN`

```foundation
fn KeyCyrillic_HARDSIGN() u32
```

#### `KeyCyrillic_HA_descender`

```foundation
fn KeyCyrillic_HA_descender() u32
```

#### `KeyCyrillic_I`

```foundation
fn KeyCyrillic_I() u32
```

#### `KeyCyrillic_IE`

```foundation
fn KeyCyrillic_IE() u32
```

#### `KeyCyrillic_IO`

```foundation
fn KeyCyrillic_IO() u32
```

#### `KeyCyrillic_I_macron`

```foundation
fn KeyCyrillic_I_macron() u32
```

#### `KeyCyrillic_JE`

```foundation
fn KeyCyrillic_JE() u32
```

#### `KeyCyrillic_KA`

```foundation
fn KeyCyrillic_KA() u32
```

#### `KeyCyrillic_KA_descender`

```foundation
fn KeyCyrillic_KA_descender() u32
```

#### `KeyCyrillic_KA_vertstroke`

```foundation
fn KeyCyrillic_KA_vertstroke() u32
```

#### `KeyCyrillic_LJE`

```foundation
fn KeyCyrillic_LJE() u32
```

#### `KeyCyrillic_NJE`

```foundation
fn KeyCyrillic_NJE() u32
```

#### `KeyCyrillic_O`

```foundation
fn KeyCyrillic_O() u32
```

#### `KeyCyrillic_O_bar`

```foundation
fn KeyCyrillic_O_bar() u32
```

#### `KeyCyrillic_PE`

```foundation
fn KeyCyrillic_PE() u32
```

#### `KeyCyrillic_SCHWA`

```foundation
fn KeyCyrillic_SCHWA() u32
```

#### `KeyCyrillic_SHA`

```foundation
fn KeyCyrillic_SHA() u32
```

#### `KeyCyrillic_SHCHA`

```foundation
fn KeyCyrillic_SHCHA() u32
```

#### `KeyCyrillic_SHHA`

```foundation
fn KeyCyrillic_SHHA() u32
```

#### `KeyCyrillic_SHORTI`

```foundation
fn KeyCyrillic_SHORTI() u32
```

#### `KeyCyrillic_SOFTSIGN`

```foundation
fn KeyCyrillic_SOFTSIGN() u32
```

#### `KeyCyrillic_TE`

```foundation
fn KeyCyrillic_TE() u32
```

#### `KeyCyrillic_TSE`

```foundation
fn KeyCyrillic_TSE() u32
```

#### `KeyCyrillic_U`

```foundation
fn KeyCyrillic_U() u32
```

#### `KeyCyrillic_U_macron`

```foundation
fn KeyCyrillic_U_macron() u32
```

#### `KeyCyrillic_U_straight`

```foundation
fn KeyCyrillic_U_straight() u32
```

#### `KeyCyrillic_U_straight_bar`

```foundation
fn KeyCyrillic_U_straight_bar() u32
```

#### `KeyCyrillic_VE`

```foundation
fn KeyCyrillic_VE() u32
```

#### `KeyCyrillic_YA`

```foundation
fn KeyCyrillic_YA() u32
```

#### `KeyCyrillic_YERU`

```foundation
fn KeyCyrillic_YERU() u32
```

#### `KeyCyrillic_YU`

```foundation
fn KeyCyrillic_YU() u32
```

#### `KeyCyrillic_ZE`

```foundation
fn KeyCyrillic_ZE() u32
```

#### `KeyCyrillic_ZHE`

```foundation
fn KeyCyrillic_ZHE() u32
```

#### `KeyCyrillic_ZHE_descender`

```foundation
fn KeyCyrillic_ZHE_descender() u32
```

#### `KeyCyrillic_a`

```foundation
fn KeyCyrillic_a() u32
```

#### `KeyCyrillic_be`

```foundation
fn KeyCyrillic_be() u32
```

#### `KeyCyrillic_che`

```foundation
fn KeyCyrillic_che() u32
```

#### `KeyCyrillic_che_descender`

```foundation
fn KeyCyrillic_che_descender() u32
```

#### `KeyCyrillic_che_vertstroke`

```foundation
fn KeyCyrillic_che_vertstroke() u32
```

#### `KeyCyrillic_de`

```foundation
fn KeyCyrillic_de() u32
```

#### `KeyCyrillic_dzhe`

```foundation
fn KeyCyrillic_dzhe() u32
```

#### `KeyCyrillic_e`

```foundation
fn KeyCyrillic_e() u32
```

#### `KeyCyrillic_ef`

```foundation
fn KeyCyrillic_ef() u32
```

#### `KeyCyrillic_el`

```foundation
fn KeyCyrillic_el() u32
```

#### `KeyCyrillic_em`

```foundation
fn KeyCyrillic_em() u32
```

#### `KeyCyrillic_en`

```foundation
fn KeyCyrillic_en() u32
```

#### `KeyCyrillic_en_descender`

```foundation
fn KeyCyrillic_en_descender() u32
```

#### `KeyCyrillic_er`

```foundation
fn KeyCyrillic_er() u32
```

#### `KeyCyrillic_es`

```foundation
fn KeyCyrillic_es() u32
```

#### `KeyCyrillic_ghe`

```foundation
fn KeyCyrillic_ghe() u32
```

#### `KeyCyrillic_ghe_bar`

```foundation
fn KeyCyrillic_ghe_bar() u32
```

#### `KeyCyrillic_ha`

```foundation
fn KeyCyrillic_ha() u32
```

#### `KeyCyrillic_ha_descender`

```foundation
fn KeyCyrillic_ha_descender() u32
```

#### `KeyCyrillic_hardsign`

```foundation
fn KeyCyrillic_hardsign() u32
```

#### `KeyCyrillic_i`

```foundation
fn KeyCyrillic_i() u32
```

#### `KeyCyrillic_i_macron`

```foundation
fn KeyCyrillic_i_macron() u32
```

#### `KeyCyrillic_ie`

```foundation
fn KeyCyrillic_ie() u32
```

#### `KeyCyrillic_io`

```foundation
fn KeyCyrillic_io() u32
```

#### `KeyCyrillic_je`

```foundation
fn KeyCyrillic_je() u32
```

#### `KeyCyrillic_ka`

```foundation
fn KeyCyrillic_ka() u32
```

#### `KeyCyrillic_ka_descender`

```foundation
fn KeyCyrillic_ka_descender() u32
```

#### `KeyCyrillic_ka_vertstroke`

```foundation
fn KeyCyrillic_ka_vertstroke() u32
```

#### `KeyCyrillic_lje`

```foundation
fn KeyCyrillic_lje() u32
```

#### `KeyCyrillic_nje`

```foundation
fn KeyCyrillic_nje() u32
```

#### `KeyCyrillic_o`

```foundation
fn KeyCyrillic_o() u32
```

#### `KeyCyrillic_o_bar`

```foundation
fn KeyCyrillic_o_bar() u32
```

#### `KeyCyrillic_pe`

```foundation
fn KeyCyrillic_pe() u32
```

#### `KeyCyrillic_schwa`

```foundation
fn KeyCyrillic_schwa() u32
```

#### `KeyCyrillic_sha`

```foundation
fn KeyCyrillic_sha() u32
```

#### `KeyCyrillic_shcha`

```foundation
fn KeyCyrillic_shcha() u32
```

#### `KeyCyrillic_shha`

```foundation
fn KeyCyrillic_shha() u32
```

#### `KeyCyrillic_shorti`

```foundation
fn KeyCyrillic_shorti() u32
```

#### `KeyCyrillic_softsign`

```foundation
fn KeyCyrillic_softsign() u32
```

#### `KeyCyrillic_te`

```foundation
fn KeyCyrillic_te() u32
```

#### `KeyCyrillic_tse`

```foundation
fn KeyCyrillic_tse() u32
```

#### `KeyCyrillic_u`

```foundation
fn KeyCyrillic_u() u32
```

#### `KeyCyrillic_u_macron`

```foundation
fn KeyCyrillic_u_macron() u32
```

#### `KeyCyrillic_u_straight`

```foundation
fn KeyCyrillic_u_straight() u32
```

#### `KeyCyrillic_u_straight_bar`

```foundation
fn KeyCyrillic_u_straight_bar() u32
```

#### `KeyCyrillic_ve`

```foundation
fn KeyCyrillic_ve() u32
```

#### `KeyCyrillic_ya`

```foundation
fn KeyCyrillic_ya() u32
```

#### `KeyCyrillic_yeru`

```foundation
fn KeyCyrillic_yeru() u32
```

#### `KeyCyrillic_yu`

```foundation
fn KeyCyrillic_yu() u32
```

#### `KeyCyrillic_ze`

```foundation
fn KeyCyrillic_ze() u32
```

#### `KeyCyrillic_zhe`

```foundation
fn KeyCyrillic_zhe() u32
```

#### `KeyCyrillic_zhe_descender`

```foundation
fn KeyCyrillic_zhe_descender() u32
```

#### `KeyD`

```foundation
fn KeyD() u32
```

#### `KeyDOS`

```foundation
fn KeyDOS() u32
```

#### `KeyDVD`

```foundation
fn KeyDVD() u32
```

#### `KeyDabovedot`

```foundation
fn KeyDabovedot() u32
```

#### `KeyData`

```foundation
fn KeyData() u32
```

#### `KeyDatabase`

```foundation
fn KeyDatabase() u32
```

#### `KeyDcaron`

```foundation
fn KeyDcaron() u32
```

#### `KeyDelete`

```foundation
fn KeyDelete() u32
```

#### `KeyDictate`

```foundation
fn KeyDictate() u32
```

#### `KeyDisplay`

```foundation
fn KeyDisplay() u32
```

#### `KeyDisplayOff`

```foundation
fn KeyDisplayOff() u32
```

#### `KeyDisplayToggle`

```foundation
fn KeyDisplayToggle() u32
```

#### `KeyDoNotDisturb`

```foundation
fn KeyDoNotDisturb() u32
```

#### `KeyDocuments`

```foundation
fn KeyDocuments() u32
```

#### `KeyDongSign`

```foundation
fn KeyDongSign() u32
```

#### `KeyDown`

```foundation
fn KeyDown() u32
```

#### `KeyDstroke`

```foundation
fn KeyDstroke() u32
```

#### `KeyDualRangeRadar`

```foundation
fn KeyDualRangeRadar() u32
```

#### `KeyE`

```foundation
fn KeyE() u32
```

#### `KeyENG`

```foundation
fn KeyENG() u32
```

#### `KeyETH`

```foundation
fn KeyETH() u32
```

#### `KeyEZH`

```foundation
fn KeyEZH() u32
```

#### `KeyEabovedot`

```foundation
fn KeyEabovedot() u32
```

#### `KeyEacute`

```foundation
fn KeyEacute() u32
```

#### `KeyEbelowdot`

```foundation
fn KeyEbelowdot() u32
```

#### `KeyEcaron`

```foundation
fn KeyEcaron() u32
```

#### `KeyEcircumflex`

```foundation
fn KeyEcircumflex() u32
```

#### `KeyEcircumflexacute`

```foundation
fn KeyEcircumflexacute() u32
```

#### `KeyEcircumflexbelowdot`

```foundation
fn KeyEcircumflexbelowdot() u32
```

#### `KeyEcircumflexgrave`

```foundation
fn KeyEcircumflexgrave() u32
```

#### `KeyEcircumflexhook`

```foundation
fn KeyEcircumflexhook() u32
```

#### `KeyEcircumflextilde`

```foundation
fn KeyEcircumflextilde() u32
```

#### `KeyEcuSign`

```foundation
fn KeyEcuSign() u32
```

#### `KeyEdiaeresis`

```foundation
fn KeyEdiaeresis() u32
```

#### `KeyEditor`

```foundation
fn KeyEditor() u32
```

#### `KeyEgrave`

```foundation
fn KeyEgrave() u32
```

#### `KeyEhook`

```foundation
fn KeyEhook() u32
```

#### `KeyEisu_Shift`

```foundation
fn KeyEisu_Shift() u32
```

#### `KeyEisu_toggle`

```foundation
fn KeyEisu_toggle() u32
```

#### `KeyEject`

```foundation
fn KeyEject() u32
```

#### `KeyEmacron`

```foundation
fn KeyEmacron() u32
```

#### `KeyEmojiPicker`

```foundation
fn KeyEmojiPicker() u32
```

#### `KeyEnd`

```foundation
fn KeyEnd() u32
```

#### `KeyEogonek`

```foundation
fn KeyEogonek() u32
```

#### `KeyEscape`

```foundation
fn KeyEscape() u32
```

#### `KeyEth`

```foundation
fn KeyEth() u32
```

#### `KeyEtilde`

```foundation
fn KeyEtilde() u32
```

#### `KeyEuroSign`

```foundation
fn KeyEuroSign() u32
```

#### `KeyExcel`

```foundation
fn KeyExcel() u32
```

#### `KeyExecute`

```foundation
fn KeyExecute() u32
```

#### `KeyExplorer`

```foundation
fn KeyExplorer() u32
```

#### `KeyF`

```foundation
fn KeyF() u32
```

#### `KeyF1`

```foundation
fn KeyF1() u32
```

#### `KeyF10`

```foundation
fn KeyF10() u32
```

#### `KeyF11`

```foundation
fn KeyF11() u32
```

#### `KeyF12`

```foundation
fn KeyF12() u32
```

#### `KeyF13`

```foundation
fn KeyF13() u32
```

#### `KeyF14`

```foundation
fn KeyF14() u32
```

#### `KeyF15`

```foundation
fn KeyF15() u32
```

#### `KeyF16`

```foundation
fn KeyF16() u32
```

#### `KeyF17`

```foundation
fn KeyF17() u32
```

#### `KeyF18`

```foundation
fn KeyF18() u32
```

#### `KeyF19`

```foundation
fn KeyF19() u32
```

#### `KeyF2`

```foundation
fn KeyF2() u32
```

#### `KeyF20`

```foundation
fn KeyF20() u32
```

#### `KeyF21`

```foundation
fn KeyF21() u32
```

#### `KeyF22`

```foundation
fn KeyF22() u32
```

#### `KeyF23`

```foundation
fn KeyF23() u32
```

#### `KeyF24`

```foundation
fn KeyF24() u32
```

#### `KeyF25`

```foundation
fn KeyF25() u32
```

#### `KeyF26`

```foundation
fn KeyF26() u32
```

#### `KeyF27`

```foundation
fn KeyF27() u32
```

#### `KeyF28`

```foundation
fn KeyF28() u32
```

#### `KeyF29`

```foundation
fn KeyF29() u32
```

#### `KeyF3`

```foundation
fn KeyF3() u32
```

#### `KeyF30`

```foundation
fn KeyF30() u32
```

#### `KeyF31`

```foundation
fn KeyF31() u32
```

#### `KeyF32`

```foundation
fn KeyF32() u32
```

#### `KeyF33`

```foundation
fn KeyF33() u32
```

#### `KeyF34`

```foundation
fn KeyF34() u32
```

#### `KeyF35`

```foundation
fn KeyF35() u32
```

#### `KeyF4`

```foundation
fn KeyF4() u32
```

#### `KeyF5`

```foundation
fn KeyF5() u32
```

#### `KeyF6`

```foundation
fn KeyF6() u32
```

#### `KeyF7`

```foundation
fn KeyF7() u32
```

#### `KeyF8`

```foundation
fn KeyF8() u32
```

#### `KeyF9`

```foundation
fn KeyF9() u32
```

#### `KeyFFrancSign`

```foundation
fn KeyFFrancSign() u32
```

#### `KeyFabovedot`

```foundation
fn KeyFabovedot() u32
```

#### `KeyFarsi_0`

```foundation
fn KeyFarsi_0() u32
```

#### `KeyFarsi_1`

```foundation
fn KeyFarsi_1() u32
```

#### `KeyFarsi_2`

```foundation
fn KeyFarsi_2() u32
```

#### `KeyFarsi_3`

```foundation
fn KeyFarsi_3() u32
```

#### `KeyFarsi_4`

```foundation
fn KeyFarsi_4() u32
```

#### `KeyFarsi_5`

```foundation
fn KeyFarsi_5() u32
```

#### `KeyFarsi_6`

```foundation
fn KeyFarsi_6() u32
```

#### `KeyFarsi_7`

```foundation
fn KeyFarsi_7() u32
```

#### `KeyFarsi_8`

```foundation
fn KeyFarsi_8() u32
```

#### `KeyFarsi_9`

```foundation
fn KeyFarsi_9() u32
```

#### `KeyFarsi_yeh`

```foundation
fn KeyFarsi_yeh() u32
```

#### `KeyFastReverse`

```foundation
fn KeyFastReverse() u32
```

#### `KeyFavorites`

```foundation
fn KeyFavorites() u32
```

#### `KeyFinance`

```foundation
fn KeyFinance() u32
```

#### `KeyFind`

```foundation
fn KeyFind() u32
```

#### `KeyFirst_Virtual_Screen`

```foundation
fn KeyFirst_Virtual_Screen() u32
```

#### `KeyFishingChart`

```foundation
fn KeyFishingChart() u32
```

#### `KeyFn`

```foundation
fn KeyFn() u32
```

#### `KeyFnRightShift`

```foundation
fn KeyFnRightShift() u32
```

#### `KeyFn_Esc`

```foundation
fn KeyFn_Esc() u32
```

#### `KeyForward`

```foundation
fn KeyForward() u32
```

#### `KeyFrameBack`

```foundation
fn KeyFrameBack() u32
```

#### `KeyFrameForward`

```foundation
fn KeyFrameForward() u32
```

#### `KeyFullScreen`

```foundation
fn KeyFullScreen() u32
```

#### `KeyG`

```foundation
fn KeyG() u32
```

#### `KeyGabovedot`

```foundation
fn KeyGabovedot() u32
```

#### `KeyGame`

```foundation
fn KeyGame() u32
```

#### `KeyGbreve`

```foundation
fn KeyGbreve() u32
```

#### `KeyGcaron`

```foundation
fn KeyGcaron() u32
```

#### `KeyGcedilla`

```foundation
fn KeyGcedilla() u32
```

#### `KeyGcircumflex`

```foundation
fn KeyGcircumflex() u32
```

#### `KeyGeorgian_an`

```foundation
fn KeyGeorgian_an() u32
```

#### `KeyGeorgian_ban`

```foundation
fn KeyGeorgian_ban() u32
```

#### `KeyGeorgian_can`

```foundation
fn KeyGeorgian_can() u32
```

#### `KeyGeorgian_char`

```foundation
fn KeyGeorgian_char() u32
```

#### `KeyGeorgian_chin`

```foundation
fn KeyGeorgian_chin() u32
```

#### `KeyGeorgian_cil`

```foundation
fn KeyGeorgian_cil() u32
```

#### `KeyGeorgian_don`

```foundation
fn KeyGeorgian_don() u32
```

#### `KeyGeorgian_en`

```foundation
fn KeyGeorgian_en() u32
```

#### `KeyGeorgian_fi`

```foundation
fn KeyGeorgian_fi() u32
```

#### `KeyGeorgian_gan`

```foundation
fn KeyGeorgian_gan() u32
```

#### `KeyGeorgian_ghan`

```foundation
fn KeyGeorgian_ghan() u32
```

#### `KeyGeorgian_hae`

```foundation
fn KeyGeorgian_hae() u32
```

#### `KeyGeorgian_har`

```foundation
fn KeyGeorgian_har() u32
```

#### `KeyGeorgian_he`

```foundation
fn KeyGeorgian_he() u32
```

#### `KeyGeorgian_hie`

```foundation
fn KeyGeorgian_hie() u32
```

#### `KeyGeorgian_hoe`

```foundation
fn KeyGeorgian_hoe() u32
```

#### `KeyGeorgian_in`

```foundation
fn KeyGeorgian_in() u32
```

#### `KeyGeorgian_jhan`

```foundation
fn KeyGeorgian_jhan() u32
```

#### `KeyGeorgian_jil`

```foundation
fn KeyGeorgian_jil() u32
```

#### `KeyGeorgian_kan`

```foundation
fn KeyGeorgian_kan() u32
```

#### `KeyGeorgian_khar`

```foundation
fn KeyGeorgian_khar() u32
```

#### `KeyGeorgian_las`

```foundation
fn KeyGeorgian_las() u32
```

#### `KeyGeorgian_man`

```foundation
fn KeyGeorgian_man() u32
```

#### `KeyGeorgian_nar`

```foundation
fn KeyGeorgian_nar() u32
```

#### `KeyGeorgian_on`

```foundation
fn KeyGeorgian_on() u32
```

#### `KeyGeorgian_par`

```foundation
fn KeyGeorgian_par() u32
```

#### `KeyGeorgian_phar`

```foundation
fn KeyGeorgian_phar() u32
```

#### `KeyGeorgian_qar`

```foundation
fn KeyGeorgian_qar() u32
```

#### `KeyGeorgian_rae`

```foundation
fn KeyGeorgian_rae() u32
```

#### `KeyGeorgian_san`

```foundation
fn KeyGeorgian_san() u32
```

#### `KeyGeorgian_shin`

```foundation
fn KeyGeorgian_shin() u32
```

#### `KeyGeorgian_tan`

```foundation
fn KeyGeorgian_tan() u32
```

#### `KeyGeorgian_tar`

```foundation
fn KeyGeorgian_tar() u32
```

#### `KeyGeorgian_un`

```foundation
fn KeyGeorgian_un() u32
```

#### `KeyGeorgian_vin`

```foundation
fn KeyGeorgian_vin() u32
```

#### `KeyGeorgian_we`

```foundation
fn KeyGeorgian_we() u32
```

#### `KeyGeorgian_xan`

```foundation
fn KeyGeorgian_xan() u32
```

#### `KeyGeorgian_zen`

```foundation
fn KeyGeorgian_zen() u32
```

#### `KeyGeorgian_zhar`

```foundation
fn KeyGeorgian_zhar() u32
```

#### `KeyGo`

```foundation
fn KeyGo() u32
```

#### `KeyGraphicsEditor`

```foundation
fn KeyGraphicsEditor() u32
```

#### `KeyGreek_ALPHA`

```foundation
fn KeyGreek_ALPHA() u32
```

#### `KeyGreek_ALPHAaccent`

```foundation
fn KeyGreek_ALPHAaccent() u32
```

#### `KeyGreek_BETA`

```foundation
fn KeyGreek_BETA() u32
```

#### `KeyGreek_CHI`

```foundation
fn KeyGreek_CHI() u32
```

#### `KeyGreek_DELTA`

```foundation
fn KeyGreek_DELTA() u32
```

#### `KeyGreek_EPSILON`

```foundation
fn KeyGreek_EPSILON() u32
```

#### `KeyGreek_EPSILONaccent`

```foundation
fn KeyGreek_EPSILONaccent() u32
```

#### `KeyGreek_ETA`

```foundation
fn KeyGreek_ETA() u32
```

#### `KeyGreek_ETAaccent`

```foundation
fn KeyGreek_ETAaccent() u32
```

#### `KeyGreek_GAMMA`

```foundation
fn KeyGreek_GAMMA() u32
```

#### `KeyGreek_IOTA`

```foundation
fn KeyGreek_IOTA() u32
```

#### `KeyGreek_IOTAaccent`

```foundation
fn KeyGreek_IOTAaccent() u32
```

#### `KeyGreek_IOTAdiaeresis`

```foundation
fn KeyGreek_IOTAdiaeresis() u32
```

#### `KeyGreek_IOTAdieresis`

```foundation
fn KeyGreek_IOTAdieresis() u32
```

#### `KeyGreek_KAPPA`

```foundation
fn KeyGreek_KAPPA() u32
```

#### `KeyGreek_LAMBDA`

```foundation
fn KeyGreek_LAMBDA() u32
```

#### `KeyGreek_LAMDA`

```foundation
fn KeyGreek_LAMDA() u32
```

#### `KeyGreek_MU`

```foundation
fn KeyGreek_MU() u32
```

#### `KeyGreek_NU`

```foundation
fn KeyGreek_NU() u32
```

#### `KeyGreek_OMEGA`

```foundation
fn KeyGreek_OMEGA() u32
```

#### `KeyGreek_OMEGAaccent`

```foundation
fn KeyGreek_OMEGAaccent() u32
```

#### `KeyGreek_OMICRON`

```foundation
fn KeyGreek_OMICRON() u32
```

#### `KeyGreek_OMICRONaccent`

```foundation
fn KeyGreek_OMICRONaccent() u32
```

#### `KeyGreek_PHI`

```foundation
fn KeyGreek_PHI() u32
```

#### `KeyGreek_PI`

```foundation
fn KeyGreek_PI() u32
```

#### `KeyGreek_PSI`

```foundation
fn KeyGreek_PSI() u32
```

#### `KeyGreek_RHO`

```foundation
fn KeyGreek_RHO() u32
```

#### `KeyGreek_SIGMA`

```foundation
fn KeyGreek_SIGMA() u32
```

#### `KeyGreek_TAU`

```foundation
fn KeyGreek_TAU() u32
```

#### `KeyGreek_THETA`

```foundation
fn KeyGreek_THETA() u32
```

#### `KeyGreek_UPSILON`

```foundation
fn KeyGreek_UPSILON() u32
```

#### `KeyGreek_UPSILONaccent`

```foundation
fn KeyGreek_UPSILONaccent() u32
```

#### `KeyGreek_UPSILONdieresis`

```foundation
fn KeyGreek_UPSILONdieresis() u32
```

#### `KeyGreek_XI`

```foundation
fn KeyGreek_XI() u32
```

#### `KeyGreek_ZETA`

```foundation
fn KeyGreek_ZETA() u32
```

#### `KeyGreek_accentdieresis`

```foundation
fn KeyGreek_accentdieresis() u32
```

#### `KeyGreek_alpha`

```foundation
fn KeyGreek_alpha() u32
```

#### `KeyGreek_alphaaccent`

```foundation
fn KeyGreek_alphaaccent() u32
```

#### `KeyGreek_beta`

```foundation
fn KeyGreek_beta() u32
```

#### `KeyGreek_chi`

```foundation
fn KeyGreek_chi() u32
```

#### `KeyGreek_delta`

```foundation
fn KeyGreek_delta() u32
```

#### `KeyGreek_epsilon`

```foundation
fn KeyGreek_epsilon() u32
```

#### `KeyGreek_epsilonaccent`

```foundation
fn KeyGreek_epsilonaccent() u32
```

#### `KeyGreek_eta`

```foundation
fn KeyGreek_eta() u32
```

#### `KeyGreek_etaaccent`

```foundation
fn KeyGreek_etaaccent() u32
```

#### `KeyGreek_finalsmallsigma`

```foundation
fn KeyGreek_finalsmallsigma() u32
```

#### `KeyGreek_gamma`

```foundation
fn KeyGreek_gamma() u32
```

#### `KeyGreek_horizbar`

```foundation
fn KeyGreek_horizbar() u32
```

#### `KeyGreek_iota`

```foundation
fn KeyGreek_iota() u32
```

#### `KeyGreek_iotaaccent`

```foundation
fn KeyGreek_iotaaccent() u32
```

#### `KeyGreek_iotaaccentdieresis`

```foundation
fn KeyGreek_iotaaccentdieresis() u32
```

#### `KeyGreek_iotadieresis`

```foundation
fn KeyGreek_iotadieresis() u32
```

#### `KeyGreek_kappa`

```foundation
fn KeyGreek_kappa() u32
```

#### `KeyGreek_lambda`

```foundation
fn KeyGreek_lambda() u32
```

#### `KeyGreek_lamda`

```foundation
fn KeyGreek_lamda() u32
```

#### `KeyGreek_mu`

```foundation
fn KeyGreek_mu() u32
```

#### `KeyGreek_nu`

```foundation
fn KeyGreek_nu() u32
```

#### `KeyGreek_omega`

```foundation
fn KeyGreek_omega() u32
```

#### `KeyGreek_omegaaccent`

```foundation
fn KeyGreek_omegaaccent() u32
```

#### `KeyGreek_omicron`

```foundation
fn KeyGreek_omicron() u32
```

#### `KeyGreek_omicronaccent`

```foundation
fn KeyGreek_omicronaccent() u32
```

#### `KeyGreek_phi`

```foundation
fn KeyGreek_phi() u32
```

#### `KeyGreek_pi`

```foundation
fn KeyGreek_pi() u32
```

#### `KeyGreek_psi`

```foundation
fn KeyGreek_psi() u32
```

#### `KeyGreek_rho`

```foundation
fn KeyGreek_rho() u32
```

#### `KeyGreek_sigma`

```foundation
fn KeyGreek_sigma() u32
```

#### `KeyGreek_switch`

```foundation
fn KeyGreek_switch() u32
```

#### `KeyGreek_tau`

```foundation
fn KeyGreek_tau() u32
```

#### `KeyGreek_theta`

```foundation
fn KeyGreek_theta() u32
```

#### `KeyGreek_upsilon`

```foundation
fn KeyGreek_upsilon() u32
```

#### `KeyGreek_upsilonaccent`

```foundation
fn KeyGreek_upsilonaccent() u32
```

#### `KeyGreek_upsilonaccentdieresis`

```foundation
fn KeyGreek_upsilonaccentdieresis() u32
```

#### `KeyGreek_upsilondieresis`

```foundation
fn KeyGreek_upsilondieresis() u32
```

#### `KeyGreek_xi`

```foundation
fn KeyGreek_xi() u32
```

#### `KeyGreek_zeta`

```foundation
fn KeyGreek_zeta() u32
```

#### `KeyGreen`

```foundation
fn KeyGreen() u32
```

#### `KeyH`

```foundation
fn KeyH() u32
```

#### `KeyHangul`

```foundation
fn KeyHangul() u32
```

#### `KeyHangul_A`

```foundation
fn KeyHangul_A() u32
```

#### `KeyHangul_AE`

```foundation
fn KeyHangul_AE() u32
```

#### `KeyHangul_AraeA`

```foundation
fn KeyHangul_AraeA() u32
```

#### `KeyHangul_AraeAE`

```foundation
fn KeyHangul_AraeAE() u32
```

#### `KeyHangul_Banja`

```foundation
fn KeyHangul_Banja() u32
```

#### `KeyHangul_Cieuc`

```foundation
fn KeyHangul_Cieuc() u32
```

#### `KeyHangul_Codeinput`

```foundation
fn KeyHangul_Codeinput() u32
```

#### `KeyHangul_Dikeud`

```foundation
fn KeyHangul_Dikeud() u32
```

#### `KeyHangul_E`

```foundation
fn KeyHangul_E() u32
```

#### `KeyHangul_EO`

```foundation
fn KeyHangul_EO() u32
```

#### `KeyHangul_EU`

```foundation
fn KeyHangul_EU() u32
```

#### `KeyHangul_End`

```foundation
fn KeyHangul_End() u32
```

#### `KeyHangul_Hanja`

```foundation
fn KeyHangul_Hanja() u32
```

#### `KeyHangul_Hieuh`

```foundation
fn KeyHangul_Hieuh() u32
```

#### `KeyHangul_I`

```foundation
fn KeyHangul_I() u32
```

#### `KeyHangul_Ieung`

```foundation
fn KeyHangul_Ieung() u32
```

#### `KeyHangul_J_Cieuc`

```foundation
fn KeyHangul_J_Cieuc() u32
```

#### `KeyHangul_J_Dikeud`

```foundation
fn KeyHangul_J_Dikeud() u32
```

#### `KeyHangul_J_Hieuh`

```foundation
fn KeyHangul_J_Hieuh() u32
```

#### `KeyHangul_J_Ieung`

```foundation
fn KeyHangul_J_Ieung() u32
```

#### `KeyHangul_J_Jieuj`

```foundation
fn KeyHangul_J_Jieuj() u32
```

#### `KeyHangul_J_Khieuq`

```foundation
fn KeyHangul_J_Khieuq() u32
```

#### `KeyHangul_J_Kiyeog`

```foundation
fn KeyHangul_J_Kiyeog() u32
```

#### `KeyHangul_J_KiyeogSios`

```foundation
fn KeyHangul_J_KiyeogSios() u32
```

#### `KeyHangul_J_KkogjiDalrinIeung`

```foundation
fn KeyHangul_J_KkogjiDalrinIeung() u32
```

#### `KeyHangul_J_Mieum`

```foundation
fn KeyHangul_J_Mieum() u32
```

#### `KeyHangul_J_Nieun`

```foundation
fn KeyHangul_J_Nieun() u32
```

#### `KeyHangul_J_NieunHieuh`

```foundation
fn KeyHangul_J_NieunHieuh() u32
```

#### `KeyHangul_J_NieunJieuj`

```foundation
fn KeyHangul_J_NieunJieuj() u32
```

#### `KeyHangul_J_PanSios`

```foundation
fn KeyHangul_J_PanSios() u32
```

#### `KeyHangul_J_Phieuf`

```foundation
fn KeyHangul_J_Phieuf() u32
```

#### `KeyHangul_J_Pieub`

```foundation
fn KeyHangul_J_Pieub() u32
```

#### `KeyHangul_J_PieubSios`

```foundation
fn KeyHangul_J_PieubSios() u32
```

#### `KeyHangul_J_Rieul`

```foundation
fn KeyHangul_J_Rieul() u32
```

#### `KeyHangul_J_RieulHieuh`

```foundation
fn KeyHangul_J_RieulHieuh() u32
```

#### `KeyHangul_J_RieulKiyeog`

```foundation
fn KeyHangul_J_RieulKiyeog() u32
```

#### `KeyHangul_J_RieulMieum`

```foundation
fn KeyHangul_J_RieulMieum() u32
```

#### `KeyHangul_J_RieulPhieuf`

```foundation
fn KeyHangul_J_RieulPhieuf() u32
```

#### `KeyHangul_J_RieulPieub`

```foundation
fn KeyHangul_J_RieulPieub() u32
```

#### `KeyHangul_J_RieulSios`

```foundation
fn KeyHangul_J_RieulSios() u32
```

#### `KeyHangul_J_RieulTieut`

```foundation
fn KeyHangul_J_RieulTieut() u32
```

#### `KeyHangul_J_Sios`

```foundation
fn KeyHangul_J_Sios() u32
```

#### `KeyHangul_J_SsangKiyeog`

```foundation
fn KeyHangul_J_SsangKiyeog() u32
```

#### `KeyHangul_J_SsangSios`

```foundation
fn KeyHangul_J_SsangSios() u32
```

#### `KeyHangul_J_Tieut`

```foundation
fn KeyHangul_J_Tieut() u32
```

#### `KeyHangul_J_YeorinHieuh`

```foundation
fn KeyHangul_J_YeorinHieuh() u32
```

#### `KeyHangul_Jamo`

```foundation
fn KeyHangul_Jamo() u32
```

#### `KeyHangul_Jeonja`

```foundation
fn KeyHangul_Jeonja() u32
```

#### `KeyHangul_Jieuj`

```foundation
fn KeyHangul_Jieuj() u32
```

#### `KeyHangul_Khieuq`

```foundation
fn KeyHangul_Khieuq() u32
```

#### `KeyHangul_Kiyeog`

```foundation
fn KeyHangul_Kiyeog() u32
```

#### `KeyHangul_KiyeogSios`

```foundation
fn KeyHangul_KiyeogSios() u32
```

#### `KeyHangul_KkogjiDalrinIeung`

```foundation
fn KeyHangul_KkogjiDalrinIeung() u32
```

#### `KeyHangul_Mieum`

```foundation
fn KeyHangul_Mieum() u32
```

#### `KeyHangul_MultipleCandidate`

```foundation
fn KeyHangul_MultipleCandidate() u32
```

#### `KeyHangul_Nieun`

```foundation
fn KeyHangul_Nieun() u32
```

#### `KeyHangul_NieunHieuh`

```foundation
fn KeyHangul_NieunHieuh() u32
```

#### `KeyHangul_NieunJieuj`

```foundation
fn KeyHangul_NieunJieuj() u32
```

#### `KeyHangul_O`

```foundation
fn KeyHangul_O() u32
```

#### `KeyHangul_OE`

```foundation
fn KeyHangul_OE() u32
```

#### `KeyHangul_PanSios`

```foundation
fn KeyHangul_PanSios() u32
```

#### `KeyHangul_Phieuf`

```foundation
fn KeyHangul_Phieuf() u32
```

#### `KeyHangul_Pieub`

```foundation
fn KeyHangul_Pieub() u32
```

#### `KeyHangul_PieubSios`

```foundation
fn KeyHangul_PieubSios() u32
```

#### `KeyHangul_PostHanja`

```foundation
fn KeyHangul_PostHanja() u32
```

#### `KeyHangul_PreHanja`

```foundation
fn KeyHangul_PreHanja() u32
```

#### `KeyHangul_PreviousCandidate`

```foundation
fn KeyHangul_PreviousCandidate() u32
```

#### `KeyHangul_Rieul`

```foundation
fn KeyHangul_Rieul() u32
```

#### `KeyHangul_RieulHieuh`

```foundation
fn KeyHangul_RieulHieuh() u32
```

#### `KeyHangul_RieulKiyeog`

```foundation
fn KeyHangul_RieulKiyeog() u32
```

#### `KeyHangul_RieulMieum`

```foundation
fn KeyHangul_RieulMieum() u32
```

#### `KeyHangul_RieulPhieuf`

```foundation
fn KeyHangul_RieulPhieuf() u32
```

#### `KeyHangul_RieulPieub`

```foundation
fn KeyHangul_RieulPieub() u32
```

#### `KeyHangul_RieulSios`

```foundation
fn KeyHangul_RieulSios() u32
```

#### `KeyHangul_RieulTieut`

```foundation
fn KeyHangul_RieulTieut() u32
```

#### `KeyHangul_RieulYeorinHieuh`

```foundation
fn KeyHangul_RieulYeorinHieuh() u32
```

#### `KeyHangul_Romaja`

```foundation
fn KeyHangul_Romaja() u32
```

#### `KeyHangul_SingleCandidate`

```foundation
fn KeyHangul_SingleCandidate() u32
```

#### `KeyHangul_Sios`

```foundation
fn KeyHangul_Sios() u32
```

#### `KeyHangul_Special`

```foundation
fn KeyHangul_Special() u32
```

#### `KeyHangul_SsangDikeud`

```foundation
fn KeyHangul_SsangDikeud() u32
```

#### `KeyHangul_SsangJieuj`

```foundation
fn KeyHangul_SsangJieuj() u32
```

#### `KeyHangul_SsangKiyeog`

```foundation
fn KeyHangul_SsangKiyeog() u32
```

#### `KeyHangul_SsangPieub`

```foundation
fn KeyHangul_SsangPieub() u32
```

#### `KeyHangul_SsangSios`

```foundation
fn KeyHangul_SsangSios() u32
```

#### `KeyHangul_Start`

```foundation
fn KeyHangul_Start() u32
```

#### `KeyHangul_SunkyeongeumMieum`

```foundation
fn KeyHangul_SunkyeongeumMieum() u32
```

#### `KeyHangul_SunkyeongeumPhieuf`

```foundation
fn KeyHangul_SunkyeongeumPhieuf() u32
```

#### `KeyHangul_SunkyeongeumPieub`

```foundation
fn KeyHangul_SunkyeongeumPieub() u32
```

#### `KeyHangul_Tieut`

```foundation
fn KeyHangul_Tieut() u32
```

#### `KeyHangul_U`

```foundation
fn KeyHangul_U() u32
```

#### `KeyHangul_WA`

```foundation
fn KeyHangul_WA() u32
```

#### `KeyHangul_WAE`

```foundation
fn KeyHangul_WAE() u32
```

#### `KeyHangul_WE`

```foundation
fn KeyHangul_WE() u32
```

#### `KeyHangul_WEO`

```foundation
fn KeyHangul_WEO() u32
```

#### `KeyHangul_WI`

```foundation
fn KeyHangul_WI() u32
```

#### `KeyHangul_YA`

```foundation
fn KeyHangul_YA() u32
```

#### `KeyHangul_YAE`

```foundation
fn KeyHangul_YAE() u32
```

#### `KeyHangul_YE`

```foundation
fn KeyHangul_YE() u32
```

#### `KeyHangul_YEO`

```foundation
fn KeyHangul_YEO() u32
```

#### `KeyHangul_YI`

```foundation
fn KeyHangul_YI() u32
```

#### `KeyHangul_YO`

```foundation
fn KeyHangul_YO() u32
```

#### `KeyHangul_YU`

```foundation
fn KeyHangul_YU() u32
```

#### `KeyHangul_YeorinHieuh`

```foundation
fn KeyHangul_YeorinHieuh() u32
```

#### `KeyHangul_switch`

```foundation
fn KeyHangul_switch() u32
```

#### `KeyHangupPhone`

```foundation
fn KeyHangupPhone() u32
```

#### `KeyHankaku`

```foundation
fn KeyHankaku() u32
```

#### `KeyHcircumflex`

```foundation
fn KeyHcircumflex() u32
```

#### `KeyHebrew_switch`

```foundation
fn KeyHebrew_switch() u32
```

#### `KeyHelp`

```foundation
fn KeyHelp() u32
```

#### `KeyHenkan`

```foundation
fn KeyHenkan() u32
```

#### `KeyHenkan_Mode`

```foundation
fn KeyHenkan_Mode() u32
```

#### `KeyHibernate`

```foundation
fn KeyHibernate() u32
```

#### `KeyHiragana`

```foundation
fn KeyHiragana() u32
```

#### `KeyHiragana_Katakana`

```foundation
fn KeyHiragana_Katakana() u32
```

#### `KeyHistory`

```foundation
fn KeyHistory() u32
```

#### `KeyHome`

```foundation
fn KeyHome() u32
```

#### `KeyHomePage`

```foundation
fn KeyHomePage() u32
```

#### `KeyHotLinks`

```foundation
fn KeyHotLinks() u32
```

#### `KeyHstroke`

```foundation
fn KeyHstroke() u32
```

#### `KeyHyper_L`

```foundation
fn KeyHyper_L() u32
```

#### `KeyHyper_R`

```foundation
fn KeyHyper_R() u32
```

#### `KeyI`

```foundation
fn KeyI() u32
```

#### `KeyISO_Center_Object`

```foundation
fn KeyISO_Center_Object() u32
```

#### `KeyISO_Continuous_Underline`

```foundation
fn KeyISO_Continuous_Underline() u32
```

#### `KeyISO_Discontinuous_Underline`

```foundation
fn KeyISO_Discontinuous_Underline() u32
```

#### `KeyISO_Emphasize`

```foundation
fn KeyISO_Emphasize() u32
```

#### `KeyISO_Enter`

```foundation
fn KeyISO_Enter() u32
```

#### `KeyISO_Fast_Cursor_Down`

```foundation
fn KeyISO_Fast_Cursor_Down() u32
```

#### `KeyISO_Fast_Cursor_Left`

```foundation
fn KeyISO_Fast_Cursor_Left() u32
```

#### `KeyISO_Fast_Cursor_Right`

```foundation
fn KeyISO_Fast_Cursor_Right() u32
```

#### `KeyISO_Fast_Cursor_Up`

```foundation
fn KeyISO_Fast_Cursor_Up() u32
```

#### `KeyISO_First_Group`

```foundation
fn KeyISO_First_Group() u32
```

#### `KeyISO_First_Group_Lock`

```foundation
fn KeyISO_First_Group_Lock() u32
```

#### `KeyISO_Group_Latch`

```foundation
fn KeyISO_Group_Latch() u32
```

#### `KeyISO_Group_Lock`

```foundation
fn KeyISO_Group_Lock() u32
```

#### `KeyISO_Group_Shift`

```foundation
fn KeyISO_Group_Shift() u32
```

#### `KeyISO_Last_Group`

```foundation
fn KeyISO_Last_Group() u32
```

#### `KeyISO_Last_Group_Lock`

```foundation
fn KeyISO_Last_Group_Lock() u32
```

#### `KeyISO_Left_Tab`

```foundation
fn KeyISO_Left_Tab() u32
```

#### `KeyISO_Level2_Latch`

```foundation
fn KeyISO_Level2_Latch() u32
```

#### `KeyISO_Level3_Latch`

```foundation
fn KeyISO_Level3_Latch() u32
```

#### `KeyISO_Level3_Lock`

```foundation
fn KeyISO_Level3_Lock() u32
```

#### `KeyISO_Level3_Shift`

```foundation
fn KeyISO_Level3_Shift() u32
```

#### `KeyISO_Level5_Latch`

```foundation
fn KeyISO_Level5_Latch() u32
```

#### `KeyISO_Level5_Lock`

```foundation
fn KeyISO_Level5_Lock() u32
```

#### `KeyISO_Level5_Shift`

```foundation
fn KeyISO_Level5_Shift() u32
```

#### `KeyISO_Lock`

```foundation
fn KeyISO_Lock() u32
```

#### `KeyISO_Move_Line_Down`

```foundation
fn KeyISO_Move_Line_Down() u32
```

#### `KeyISO_Move_Line_Up`

```foundation
fn KeyISO_Move_Line_Up() u32
```

#### `KeyISO_Next_Group`

```foundation
fn KeyISO_Next_Group() u32
```

#### `KeyISO_Next_Group_Lock`

```foundation
fn KeyISO_Next_Group_Lock() u32
```

#### `KeyISO_Partial_Line_Down`

```foundation
fn KeyISO_Partial_Line_Down() u32
```

#### `KeyISO_Partial_Line_Up`

```foundation
fn KeyISO_Partial_Line_Up() u32
```

#### `KeyISO_Partial_Space_Left`

```foundation
fn KeyISO_Partial_Space_Left() u32
```

#### `KeyISO_Partial_Space_Right`

```foundation
fn KeyISO_Partial_Space_Right() u32
```

#### `KeyISO_Prev_Group`

```foundation
fn KeyISO_Prev_Group() u32
```

#### `KeyISO_Prev_Group_Lock`

```foundation
fn KeyISO_Prev_Group_Lock() u32
```

#### `KeyISO_Release_Both_Margins`

```foundation
fn KeyISO_Release_Both_Margins() u32
```

#### `KeyISO_Release_Margin_Left`

```foundation
fn KeyISO_Release_Margin_Left() u32
```

#### `KeyISO_Release_Margin_Right`

```foundation
fn KeyISO_Release_Margin_Right() u32
```

#### `KeyISO_Set_Margin_Left`

```foundation
fn KeyISO_Set_Margin_Left() u32
```

#### `KeyISO_Set_Margin_Right`

```foundation
fn KeyISO_Set_Margin_Right() u32
```

#### `KeyIabovedot`

```foundation
fn KeyIabovedot() u32
```

#### `KeyIacute`

```foundation
fn KeyIacute() u32
```

#### `KeyIbelowdot`

```foundation
fn KeyIbelowdot() u32
```

#### `KeyIbreve`

```foundation
fn KeyIbreve() u32
```

#### `KeyIcircumflex`

```foundation
fn KeyIcircumflex() u32
```

#### `KeyIdiaeresis`

```foundation
fn KeyIdiaeresis() u32
```

#### `KeyIgrave`

```foundation
fn KeyIgrave() u32
```

#### `KeyIhook`

```foundation
fn KeyIhook() u32
```

#### `KeyImacron`

```foundation
fn KeyImacron() u32
```

#### `KeyImages`

```foundation
fn KeyImages() u32
```

#### `KeyInfo`

```foundation
fn KeyInfo() u32
```

#### `KeyInsert`

```foundation
fn KeyInsert() u32
```

#### `KeyIogonek`

```foundation
fn KeyIogonek() u32
```

#### `KeyItilde`

```foundation
fn KeyItilde() u32
```

#### `KeyJ`

```foundation
fn KeyJ() u32
```

#### `KeyJcircumflex`

```foundation
fn KeyJcircumflex() u32
```

#### `KeyJournal`

```foundation
fn KeyJournal() u32
```

#### `KeyK`

```foundation
fn KeyK() u32
```

#### `KeyKP_0`

```foundation
fn KeyKP_0() u32
```

#### `KeyKP_1`

```foundation
fn KeyKP_1() u32
```

#### `KeyKP_2`

```foundation
fn KeyKP_2() u32
```

#### `KeyKP_3`

```foundation
fn KeyKP_3() u32
```

#### `KeyKP_4`

```foundation
fn KeyKP_4() u32
```

#### `KeyKP_5`

```foundation
fn KeyKP_5() u32
```

#### `KeyKP_6`

```foundation
fn KeyKP_6() u32
```

#### `KeyKP_7`

```foundation
fn KeyKP_7() u32
```

#### `KeyKP_8`

```foundation
fn KeyKP_8() u32
```

#### `KeyKP_9`

```foundation
fn KeyKP_9() u32
```

#### `KeyKP_Add`

```foundation
fn KeyKP_Add() u32
```

#### `KeyKP_Begin`

```foundation
fn KeyKP_Begin() u32
```

#### `KeyKP_Decimal`

```foundation
fn KeyKP_Decimal() u32
```

#### `KeyKP_Delete`

```foundation
fn KeyKP_Delete() u32
```

#### `KeyKP_Divide`

```foundation
fn KeyKP_Divide() u32
```

#### `KeyKP_Down`

```foundation
fn KeyKP_Down() u32
```

#### `KeyKP_End`

```foundation
fn KeyKP_End() u32
```

#### `KeyKP_Enter`

```foundation
fn KeyKP_Enter() u32
```

#### `KeyKP_Equal`

```foundation
fn KeyKP_Equal() u32
```

#### `KeyKP_F1`

```foundation
fn KeyKP_F1() u32
```

#### `KeyKP_F2`

```foundation
fn KeyKP_F2() u32
```

#### `KeyKP_F3`

```foundation
fn KeyKP_F3() u32
```

#### `KeyKP_F4`

```foundation
fn KeyKP_F4() u32
```

#### `KeyKP_Home`

```foundation
fn KeyKP_Home() u32
```

#### `KeyKP_Insert`

```foundation
fn KeyKP_Insert() u32
```

#### `KeyKP_Left`

```foundation
fn KeyKP_Left() u32
```

#### `KeyKP_Multiply`

```foundation
fn KeyKP_Multiply() u32
```

#### `KeyKP_Next`

```foundation
fn KeyKP_Next() u32
```

#### `KeyKP_Page_Down`

```foundation
fn KeyKP_Page_Down() u32
```

#### `KeyKP_Page_Up`

```foundation
fn KeyKP_Page_Up() u32
```

#### `KeyKP_Prior`

```foundation
fn KeyKP_Prior() u32
```

#### `KeyKP_Right`

```foundation
fn KeyKP_Right() u32
```

#### `KeyKP_Separator`

```foundation
fn KeyKP_Separator() u32
```

#### `KeyKP_Space`

```foundation
fn KeyKP_Space() u32
```

#### `KeyKP_Subtract`

```foundation
fn KeyKP_Subtract() u32
```

#### `KeyKP_Tab`

```foundation
fn KeyKP_Tab() u32
```

#### `KeyKP_Up`

```foundation
fn KeyKP_Up() u32
```

#### `KeyKana_Lock`

```foundation
fn KeyKana_Lock() u32
```

#### `KeyKana_Shift`

```foundation
fn KeyKana_Shift() u32
```

#### `KeyKanji`

```foundation
fn KeyKanji() u32
```

#### `KeyKanji_Bangou`

```foundation
fn KeyKanji_Bangou() u32
```

#### `KeyKatakana`

```foundation
fn KeyKatakana() u32
```

#### `KeyKbdBrightnessDown`

```foundation
fn KeyKbdBrightnessDown() u32
```

#### `KeyKbdBrightnessUp`

```foundation
fn KeyKbdBrightnessUp() u32
```

#### `KeyKbdInputAssistAccept`

```foundation
fn KeyKbdInputAssistAccept() u32
```

#### `KeyKbdInputAssistCancel`

```foundation
fn KeyKbdInputAssistCancel() u32
```

#### `KeyKbdInputAssistNext`

```foundation
fn KeyKbdInputAssistNext() u32
```

#### `KeyKbdInputAssistNextgroup`

```foundation
fn KeyKbdInputAssistNextgroup() u32
```

#### `KeyKbdInputAssistPrev`

```foundation
fn KeyKbdInputAssistPrev() u32
```

#### `KeyKbdInputAssistPrevgroup`

```foundation
fn KeyKbdInputAssistPrevgroup() u32
```

#### `KeyKbdLcdMenu1`

```foundation
fn KeyKbdLcdMenu1() u32
```

#### `KeyKbdLcdMenu2`

```foundation
fn KeyKbdLcdMenu2() u32
```

#### `KeyKbdLcdMenu3`

```foundation
fn KeyKbdLcdMenu3() u32
```

#### `KeyKbdLcdMenu4`

```foundation
fn KeyKbdLcdMenu4() u32
```

#### `KeyKbdLcdMenu5`

```foundation
fn KeyKbdLcdMenu5() u32
```

#### `KeyKbdLightOnOff`

```foundation
fn KeyKbdLightOnOff() u32
```

#### `KeyKcedilla`

```foundation
fn KeyKcedilla() u32
```

#### `KeyKeyboard`

```foundation
fn KeyKeyboard() u32
```

#### `KeyKorean_Won`

```foundation
fn KeyKorean_Won() u32
```

#### `KeyL`

```foundation
fn KeyL() u32
```

#### `KeyL1`

```foundation
fn KeyL1() u32
```

#### `KeyL10`

```foundation
fn KeyL10() u32
```

#### `KeyL2`

```foundation
fn KeyL2() u32
```

#### `KeyL3`

```foundation
fn KeyL3() u32
```

#### `KeyL4`

```foundation
fn KeyL4() u32
```

#### `KeyL5`

```foundation
fn KeyL5() u32
```

#### `KeyL6`

```foundation
fn KeyL6() u32
```

#### `KeyL7`

```foundation
fn KeyL7() u32
```

#### `KeyL8`

```foundation
fn KeyL8() u32
```

#### `KeyL9`

```foundation
fn KeyL9() u32
```

#### `KeyLacute`

```foundation
fn KeyLacute() u32
```

#### `KeyLast_Virtual_Screen`

```foundation
fn KeyLast_Virtual_Screen() u32
```

#### `KeyLaunch0`

```foundation
fn KeyLaunch0() u32
```

#### `KeyLaunch1`

```foundation
fn KeyLaunch1() u32
```

#### `KeyLaunch2`

```foundation
fn KeyLaunch2() u32
```

#### `KeyLaunch3`

```foundation
fn KeyLaunch3() u32
```

#### `KeyLaunch4`

```foundation
fn KeyLaunch4() u32
```

#### `KeyLaunch5`

```foundation
fn KeyLaunch5() u32
```

#### `KeyLaunch6`

```foundation
fn KeyLaunch6() u32
```

#### `KeyLaunch7`

```foundation
fn KeyLaunch7() u32
```

#### `KeyLaunch8`

```foundation
fn KeyLaunch8() u32
```

#### `KeyLaunch9`

```foundation
fn KeyLaunch9() u32
```

#### `KeyLaunchA`

```foundation
fn KeyLaunchA() u32
```

#### `KeyLaunchB`

```foundation
fn KeyLaunchB() u32
```

#### `KeyLaunchC`

```foundation
fn KeyLaunchC() u32
```

#### `KeyLaunchD`

```foundation
fn KeyLaunchD() u32
```

#### `KeyLaunchE`

```foundation
fn KeyLaunchE() u32
```

#### `KeyLaunchF`

```foundation
fn KeyLaunchF() u32
```

#### `KeyLbelowdot`

```foundation
fn KeyLbelowdot() u32
```

#### `KeyLcaron`

```foundation
fn KeyLcaron() u32
```

#### `KeyLcedilla`

```foundation
fn KeyLcedilla() u32
```

#### `KeyLeft`

```foundation
fn KeyLeft() u32
```

#### `KeyLeftDown`

```foundation
fn KeyLeftDown() u32
```

#### `KeyLeftUp`

```foundation
fn KeyLeftUp() u32
```

#### `KeyLightBulb`

```foundation
fn KeyLightBulb() u32
```

#### `KeyLightsToggle`

```foundation
fn KeyLightsToggle() u32
```

#### `KeyLinefeed`

```foundation
fn KeyLinefeed() u32
```

#### `KeyLiraSign`

```foundation
fn KeyLiraSign() u32
```

#### `KeyLogGrabInfo`

```foundation
fn KeyLogGrabInfo() u32
```

#### `KeyLogOff`

```foundation
fn KeyLogOff() u32
```

#### `KeyLogWindowTree`

```foundation
fn KeyLogWindowTree() u32
```

#### `KeyLstroke`

```foundation
fn KeyLstroke() u32
```

#### `KeyM`

```foundation
fn KeyM() u32
```

#### `KeyMabovedot`

```foundation
fn KeyMabovedot() u32
```

#### `KeyMacedonia_DSE`

```foundation
fn KeyMacedonia_DSE() u32
```

#### `KeyMacedonia_GJE`

```foundation
fn KeyMacedonia_GJE() u32
```

#### `KeyMacedonia_KJE`

```foundation
fn KeyMacedonia_KJE() u32
```

#### `KeyMacedonia_dse`

```foundation
fn KeyMacedonia_dse() u32
```

#### `KeyMacedonia_gje`

```foundation
fn KeyMacedonia_gje() u32
```

#### `KeyMacedonia_kje`

```foundation
fn KeyMacedonia_kje() u32
```

#### `KeyMacro1`

```foundation
fn KeyMacro1() u32
```

#### `KeyMacro10`

```foundation
fn KeyMacro10() u32
```

#### `KeyMacro11`

```foundation
fn KeyMacro11() u32
```

#### `KeyMacro12`

```foundation
fn KeyMacro12() u32
```

#### `KeyMacro13`

```foundation
fn KeyMacro13() u32
```

#### `KeyMacro14`

```foundation
fn KeyMacro14() u32
```

#### `KeyMacro15`

```foundation
fn KeyMacro15() u32
```

#### `KeyMacro16`

```foundation
fn KeyMacro16() u32
```

#### `KeyMacro17`

```foundation
fn KeyMacro17() u32
```

#### `KeyMacro18`

```foundation
fn KeyMacro18() u32
```

#### `KeyMacro19`

```foundation
fn KeyMacro19() u32
```

#### `KeyMacro2`

```foundation
fn KeyMacro2() u32
```

#### `KeyMacro20`

```foundation
fn KeyMacro20() u32
```

#### `KeyMacro21`

```foundation
fn KeyMacro21() u32
```

#### `KeyMacro22`

```foundation
fn KeyMacro22() u32
```

#### `KeyMacro23`

```foundation
fn KeyMacro23() u32
```

#### `KeyMacro24`

```foundation
fn KeyMacro24() u32
```

#### `KeyMacro25`

```foundation
fn KeyMacro25() u32
```

#### `KeyMacro26`

```foundation
fn KeyMacro26() u32
```

#### `KeyMacro27`

```foundation
fn KeyMacro27() u32
```

#### `KeyMacro28`

```foundation
fn KeyMacro28() u32
```

#### `KeyMacro29`

```foundation
fn KeyMacro29() u32
```

#### `KeyMacro3`

```foundation
fn KeyMacro3() u32
```

#### `KeyMacro30`

```foundation
fn KeyMacro30() u32
```

#### `KeyMacro4`

```foundation
fn KeyMacro4() u32
```

#### `KeyMacro5`

```foundation
fn KeyMacro5() u32
```

#### `KeyMacro6`

```foundation
fn KeyMacro6() u32
```

#### `KeyMacro7`

```foundation
fn KeyMacro7() u32
```

#### `KeyMacro8`

```foundation
fn KeyMacro8() u32
```

#### `KeyMacro9`

```foundation
fn KeyMacro9() u32
```

#### `KeyMacroPreset1`

```foundation
fn KeyMacroPreset1() u32
```

#### `KeyMacroPreset2`

```foundation
fn KeyMacroPreset2() u32
```

#### `KeyMacroPreset3`

```foundation
fn KeyMacroPreset3() u32
```

#### `KeyMacroPresetCycle`

```foundation
fn KeyMacroPresetCycle() u32
```

#### `KeyMacroRecordStart`

```foundation
fn KeyMacroRecordStart() u32
```

#### `KeyMacroRecordStop`

```foundation
fn KeyMacroRecordStop() u32
```

#### `KeyMae_Koho`

```foundation
fn KeyMae_Koho() u32
```

#### `KeyMail`

```foundation
fn KeyMail() u32
```

#### `KeyMailForward`

```foundation
fn KeyMailForward() u32
```

#### `KeyMarkWaypoint`

```foundation
fn KeyMarkWaypoint() u32
```

#### `KeyMarket`

```foundation
fn KeyMarket() u32
```

#### `KeyMassyo`

```foundation
fn KeyMassyo() u32
```

#### `KeyMediaRepeat`

```foundation
fn KeyMediaRepeat() u32
```

#### `KeyMediaTopMenu`

```foundation
fn KeyMediaTopMenu() u32
```

#### `KeyMeeting`

```foundation
fn KeyMeeting() u32
```

#### `KeyMemo`

```foundation
fn KeyMemo() u32
```

#### `KeyMenu`

```foundation
fn KeyMenu() u32
```

#### `KeyMenuKB`

```foundation
fn KeyMenuKB() u32
```

#### `KeyMenuPB`

```foundation
fn KeyMenuPB() u32
```

#### `KeyMessenger`

```foundation
fn KeyMessenger() u32
```

#### `KeyMeta_L`

```foundation
fn KeyMeta_L() u32
```

#### `KeyMeta_R`

```foundation
fn KeyMeta_R() u32
```

#### `KeyMillSign`

```foundation
fn KeyMillSign() u32
```

#### `KeyModeLock`

```foundation
fn KeyModeLock() u32
```

#### `KeyMode_switch`

```foundation
fn KeyMode_switch() u32
```

#### `KeyMonBrightnessCycle`

```foundation
fn KeyMonBrightnessCycle() u32
```

#### `KeyMonBrightnessDown`

```foundation
fn KeyMonBrightnessDown() u32
```

#### `KeyMonBrightnessUp`

```foundation
fn KeyMonBrightnessUp() u32
```

#### `KeyMouseKeys_Accel_Enable`

```foundation
fn KeyMouseKeys_Accel_Enable() u32
```

#### `KeyMouseKeys_Enable`

```foundation
fn KeyMouseKeys_Enable() u32
```

#### `KeyMuhenkan`

```foundation
fn KeyMuhenkan() u32
```

#### `KeyMulti_key`

```foundation
fn KeyMulti_key() u32
```

#### `KeyMultipleCandidate`

```foundation
fn KeyMultipleCandidate() u32
```

#### `KeyMusic`

```foundation
fn KeyMusic() u32
```

#### `KeyMyComputer`

```foundation
fn KeyMyComputer() u32
```

#### `KeyMySites`

```foundation
fn KeyMySites() u32
```

#### `KeyN`

```foundation
fn KeyN() u32
```

#### `KeyNacute`

```foundation
fn KeyNacute() u32
```

#### `KeyNairaSign`

```foundation
fn KeyNairaSign() u32
```

#### `KeyNavChart`

```foundation
fn KeyNavChart() u32
```

#### `KeyNavInfo`

```foundation
fn KeyNavInfo() u32
```

#### `KeyNcaron`

```foundation
fn KeyNcaron() u32
```

#### `KeyNcedilla`

```foundation
fn KeyNcedilla() u32
```

#### `KeyNew`

```foundation
fn KeyNew() u32
```

#### `KeyNewSheqelSign`

```foundation
fn KeyNewSheqelSign() u32
```

#### `KeyNews`

```foundation
fn KeyNews() u32
```

#### `KeyNext`

```foundation
fn KeyNext() u32
```

#### `KeyNextElement`

```foundation
fn KeyNextElement() u32
```

#### `KeyNextFavorite`

```foundation
fn KeyNextFavorite() u32
```

#### `KeyNext_VMode`

```foundation
fn KeyNext_VMode() u32
```

#### `KeyNext_Virtual_Screen`

```foundation
fn KeyNext_Virtual_Screen() u32
```

#### `KeyNotificationCenter`

```foundation
fn KeyNotificationCenter() u32
```

#### `KeyNtilde`

```foundation
fn KeyNtilde() u32
```

#### `KeyNum_Lock`

```foundation
fn KeyNum_Lock() u32
```

#### `KeyNumeric0`

```foundation
fn KeyNumeric0() u32
```

#### `KeyNumeric1`

```foundation
fn KeyNumeric1() u32
```

#### `KeyNumeric11`

```foundation
fn KeyNumeric11() u32
```

#### `KeyNumeric12`

```foundation
fn KeyNumeric12() u32
```

#### `KeyNumeric2`

```foundation
fn KeyNumeric2() u32
```

#### `KeyNumeric3`

```foundation
fn KeyNumeric3() u32
```

#### `KeyNumeric4`

```foundation
fn KeyNumeric4() u32
```

#### `KeyNumeric5`

```foundation
fn KeyNumeric5() u32
```

#### `KeyNumeric6`

```foundation
fn KeyNumeric6() u32
```

#### `KeyNumeric7`

```foundation
fn KeyNumeric7() u32
```

#### `KeyNumeric8`

```foundation
fn KeyNumeric8() u32
```

#### `KeyNumeric9`

```foundation
fn KeyNumeric9() u32
```

#### `KeyNumericA`

```foundation
fn KeyNumericA() u32
```

#### `KeyNumericB`

```foundation
fn KeyNumericB() u32
```

#### `KeyNumericC`

```foundation
fn KeyNumericC() u32
```

#### `KeyNumericD`

```foundation
fn KeyNumericD() u32
```

#### `KeyNumericPound`

```foundation
fn KeyNumericPound() u32
```

#### `KeyNumericStar`

```foundation
fn KeyNumericStar() u32
```

#### `KeyO`

```foundation
fn KeyO() u32
```

#### `KeyOE`

```foundation
fn KeyOE() u32
```

#### `KeyOacute`

```foundation
fn KeyOacute() u32
```

#### `KeyObarred`

```foundation
fn KeyObarred() u32
```

#### `KeyObelowdot`

```foundation
fn KeyObelowdot() u32
```

#### `KeyOcaron`

```foundation
fn KeyOcaron() u32
```

#### `KeyOcircumflex`

```foundation
fn KeyOcircumflex() u32
```

#### `KeyOcircumflexacute`

```foundation
fn KeyOcircumflexacute() u32
```

#### `KeyOcircumflexbelowdot`

```foundation
fn KeyOcircumflexbelowdot() u32
```

#### `KeyOcircumflexgrave`

```foundation
fn KeyOcircumflexgrave() u32
```

#### `KeyOcircumflexhook`

```foundation
fn KeyOcircumflexhook() u32
```

#### `KeyOcircumflextilde`

```foundation
fn KeyOcircumflextilde() u32
```

#### `KeyOdiaeresis`

```foundation
fn KeyOdiaeresis() u32
```

#### `KeyOdoubleacute`

```foundation
fn KeyOdoubleacute() u32
```

#### `KeyOfficeHome`

```foundation
fn KeyOfficeHome() u32
```

#### `KeyOgrave`

```foundation
fn KeyOgrave() u32
```

#### `KeyOhook`

```foundation
fn KeyOhook() u32
```

#### `KeyOhorn`

```foundation
fn KeyOhorn() u32
```

#### `KeyOhornacute`

```foundation
fn KeyOhornacute() u32
```

#### `KeyOhornbelowdot`

```foundation
fn KeyOhornbelowdot() u32
```

#### `KeyOhorngrave`

```foundation
fn KeyOhorngrave() u32
```

#### `KeyOhornhook`

```foundation
fn KeyOhornhook() u32
```

#### `KeyOhorntilde`

```foundation
fn KeyOhorntilde() u32
```

#### `KeyOmacron`

```foundation
fn KeyOmacron() u32
```

#### `KeyOnScreenKeyboard`

```foundation
fn KeyOnScreenKeyboard() u32
```

#### `KeyOoblique`

```foundation
fn KeyOoblique() u32
```

#### `KeyOpen`

```foundation
fn KeyOpen() u32
```

#### `KeyOpenURL`

```foundation
fn KeyOpenURL() u32
```

#### `KeyOption`

```foundation
fn KeyOption() u32
```

#### `KeyOslash`

```foundation
fn KeyOslash() u32
```

#### `KeyOtilde`

```foundation
fn KeyOtilde() u32
```

#### `KeyOverlay1_Enable`

```foundation
fn KeyOverlay1_Enable() u32
```

#### `KeyOverlay2_Enable`

```foundation
fn KeyOverlay2_Enable() u32
```

#### `KeyP`

```foundation
fn KeyP() u32
```

#### `KeyPabovedot`

```foundation
fn KeyPabovedot() u32
```

#### `KeyPage_Down`

```foundation
fn KeyPage_Down() u32
```

#### `KeyPage_Up`

```foundation
fn KeyPage_Up() u32
```

#### `KeyPaste`

```foundation
fn KeyPaste() u32
```

#### `KeyPause`

```foundation
fn KeyPause() u32
```

#### `KeyPauseRecord`

```foundation
fn KeyPauseRecord() u32
```

#### `KeyPesetaSign`

```foundation
fn KeyPesetaSign() u32
```

#### `KeyPhone`

```foundation
fn KeyPhone() u32
```

#### `KeyPickupPhone`

```foundation
fn KeyPickupPhone() u32
```

#### `KeyPictures`

```foundation
fn KeyPictures() u32
```

#### `KeyPointer_Accelerate`

```foundation
fn KeyPointer_Accelerate() u32
```

#### `KeyPointer_Button1`

```foundation
fn KeyPointer_Button1() u32
```

#### `KeyPointer_Button2`

```foundation
fn KeyPointer_Button2() u32
```

#### `KeyPointer_Button3`

```foundation
fn KeyPointer_Button3() u32
```

#### `KeyPointer_Button4`

```foundation
fn KeyPointer_Button4() u32
```

#### `KeyPointer_Button5`

```foundation
fn KeyPointer_Button5() u32
```

#### `KeyPointer_Button_Dflt`

```foundation
fn KeyPointer_Button_Dflt() u32
```

#### `KeyPointer_DblClick1`

```foundation
fn KeyPointer_DblClick1() u32
```

#### `KeyPointer_DblClick2`

```foundation
fn KeyPointer_DblClick2() u32
```

#### `KeyPointer_DblClick3`

```foundation
fn KeyPointer_DblClick3() u32
```

#### `KeyPointer_DblClick4`

```foundation
fn KeyPointer_DblClick4() u32
```

#### `KeyPointer_DblClick5`

```foundation
fn KeyPointer_DblClick5() u32
```

#### `KeyPointer_DblClick_Dflt`

```foundation
fn KeyPointer_DblClick_Dflt() u32
```

#### `KeyPointer_DfltBtnNext`

```foundation
fn KeyPointer_DfltBtnNext() u32
```

#### `KeyPointer_DfltBtnPrev`

```foundation
fn KeyPointer_DfltBtnPrev() u32
```

#### `KeyPointer_Down`

```foundation
fn KeyPointer_Down() u32
```

#### `KeyPointer_DownLeft`

```foundation
fn KeyPointer_DownLeft() u32
```

#### `KeyPointer_DownRight`

```foundation
fn KeyPointer_DownRight() u32
```

#### `KeyPointer_Drag1`

```foundation
fn KeyPointer_Drag1() u32
```

#### `KeyPointer_Drag2`

```foundation
fn KeyPointer_Drag2() u32
```

#### `KeyPointer_Drag3`

```foundation
fn KeyPointer_Drag3() u32
```

#### `KeyPointer_Drag4`

```foundation
fn KeyPointer_Drag4() u32
```

#### `KeyPointer_Drag5`

```foundation
fn KeyPointer_Drag5() u32
```

#### `KeyPointer_Drag_Dflt`

```foundation
fn KeyPointer_Drag_Dflt() u32
```

#### `KeyPointer_EnableKeys`

```foundation
fn KeyPointer_EnableKeys() u32
```

#### `KeyPointer_Left`

```foundation
fn KeyPointer_Left() u32
```

#### `KeyPointer_Right`

```foundation
fn KeyPointer_Right() u32
```

#### `KeyPointer_Up`

```foundation
fn KeyPointer_Up() u32
```

#### `KeyPointer_UpLeft`

```foundation
fn KeyPointer_UpLeft() u32
```

#### `KeyPointer_UpRight`

```foundation
fn KeyPointer_UpRight() u32
```

#### `KeyPowerDown`

```foundation
fn KeyPowerDown() u32
```

#### `KeyPowerOff`

```foundation
fn KeyPowerOff() u32
```

#### `KeyPresentation`

```foundation
fn KeyPresentation() u32
```

#### `KeyPrev_VMode`

```foundation
fn KeyPrev_VMode() u32
```

#### `KeyPrev_Virtual_Screen`

```foundation
fn KeyPrev_Virtual_Screen() u32
```

#### `KeyPreviousCandidate`

```foundation
fn KeyPreviousCandidate() u32
```

#### `KeyPreviousElement`

```foundation
fn KeyPreviousElement() u32
```

#### `KeyPrint`

```foundation
fn KeyPrint() u32
```

#### `KeyPrior`

```foundation
fn KeyPrior() u32
```

#### `KeyPrivacyScreenToggle`

```foundation
fn KeyPrivacyScreenToggle() u32
```

#### `KeyQ`

```foundation
fn KeyQ() u32
```

#### `KeyR`

```foundation
fn KeyR() u32
```

#### `KeyR1`

```foundation
fn KeyR1() u32
```

#### `KeyR10`

```foundation
fn KeyR10() u32
```

#### `KeyR11`

```foundation
fn KeyR11() u32
```

#### `KeyR12`

```foundation
fn KeyR12() u32
```

#### `KeyR13`

```foundation
fn KeyR13() u32
```

#### `KeyR14`

```foundation
fn KeyR14() u32
```

#### `KeyR15`

```foundation
fn KeyR15() u32
```

#### `KeyR2`

```foundation
fn KeyR2() u32
```

#### `KeyR3`

```foundation
fn KeyR3() u32
```

#### `KeyR4`

```foundation
fn KeyR4() u32
```

#### `KeyR5`

```foundation
fn KeyR5() u32
```

#### `KeyR6`

```foundation
fn KeyR6() u32
```

#### `KeyR7`

```foundation
fn KeyR7() u32
```

#### `KeyR8`

```foundation
fn KeyR8() u32
```

#### `KeyR9`

```foundation
fn KeyR9() u32
```

#### `KeyRFKill`

```foundation
fn KeyRFKill() u32
```

#### `KeyRacute`

```foundation
fn KeyRacute() u32
```

#### `KeyRadarOverlay`

```foundation
fn KeyRadarOverlay() u32
```

#### `KeyRcaron`

```foundation
fn KeyRcaron() u32
```

#### `KeyRcedilla`

```foundation
fn KeyRcedilla() u32
```

#### `KeyRed`

```foundation
fn KeyRed() u32
```

#### `KeyRedo`

```foundation
fn KeyRedo() u32
```

#### `KeyRefresh`

```foundation
fn KeyRefresh() u32
```

#### `KeyRefreshRateToggle`

```foundation
fn KeyRefreshRateToggle() u32
```

#### `KeyReload`

```foundation
fn KeyReload() u32
```

#### `KeyRepeatKeys_Enable`

```foundation
fn KeyRepeatKeys_Enable() u32
```

#### `KeyReply`

```foundation
fn KeyReply() u32
```

#### `KeyReturn`

```foundation
fn KeyReturn() u32
```

#### `KeyRight`

```foundation
fn KeyRight() u32
```

#### `KeyRightDown`

```foundation
fn KeyRightDown() u32
```

#### `KeyRightUp`

```foundation
fn KeyRightUp() u32
```

#### `KeyRockerDown`

```foundation
fn KeyRockerDown() u32
```

#### `KeyRockerEnter`

```foundation
fn KeyRockerEnter() u32
```

#### `KeyRockerUp`

```foundation
fn KeyRockerUp() u32
```

#### `KeyRomaji`

```foundation
fn KeyRomaji() u32
```

#### `KeyRootMenu`

```foundation
fn KeyRootMenu() u32
```

#### `KeyRotateWindows`

```foundation
fn KeyRotateWindows() u32
```

#### `KeyRotationKB`

```foundation
fn KeyRotationKB() u32
```

#### `KeyRotationLockToggle`

```foundation
fn KeyRotationLockToggle() u32
```

#### `KeyRotationPB`

```foundation
fn KeyRotationPB() u32
```

#### `KeyRupeeSign`

```foundation
fn KeyRupeeSign() u32
```

#### `KeyS`

```foundation
fn KeyS() u32
```

#### `KeySCHWA`

```foundation
fn KeySCHWA() u32
```

#### `KeySabovedot`

```foundation
fn KeySabovedot() u32
```

#### `KeySacute`

```foundation
fn KeySacute() u32
```

#### `KeySave`

```foundation
fn KeySave() u32
```

#### `KeyScaron`

```foundation
fn KeyScaron() u32
```

#### `KeyScedilla`

```foundation
fn KeyScedilla() u32
```

#### `KeyScircumflex`

```foundation
fn KeyScircumflex() u32
```

#### `KeyScreenSaver`

```foundation
fn KeyScreenSaver() u32
```

#### `KeyScreensaver`

```foundation
fn KeyScreensaver() u32
```

#### `KeyScrollClick`

```foundation
fn KeyScrollClick() u32
```

#### `KeyScrollDown`

```foundation
fn KeyScrollDown() u32
```

#### `KeyScrollUp`

```foundation
fn KeyScrollUp() u32
```

#### `KeyScroll_Lock`

```foundation
fn KeyScroll_Lock() u32
```

#### `KeySearch`

```foundation
fn KeySearch() u32
```

#### `KeySelect`

```foundation
fn KeySelect() u32
```

#### `KeySelectButton`

```foundation
fn KeySelectButton() u32
```

#### `KeySelectiveScreenshot`

```foundation
fn KeySelectiveScreenshot() u32
```

#### `KeySend`

```foundation
fn KeySend() u32
```

#### `KeySerbian_DJE`

```foundation
fn KeySerbian_DJE() u32
```

#### `KeySerbian_DZE`

```foundation
fn KeySerbian_DZE() u32
```

#### `KeySerbian_JE`

```foundation
fn KeySerbian_JE() u32
```

#### `KeySerbian_LJE`

```foundation
fn KeySerbian_LJE() u32
```

#### `KeySerbian_NJE`

```foundation
fn KeySerbian_NJE() u32
```

#### `KeySerbian_TSHE`

```foundation
fn KeySerbian_TSHE() u32
```

#### `KeySerbian_dje`

```foundation
fn KeySerbian_dje() u32
```

#### `KeySerbian_dze`

```foundation
fn KeySerbian_dze() u32
```

#### `KeySerbian_je`

```foundation
fn KeySerbian_je() u32
```

#### `KeySerbian_lje`

```foundation
fn KeySerbian_lje() u32
```

#### `KeySerbian_nje`

```foundation
fn KeySerbian_nje() u32
```

#### `KeySerbian_tshe`

```foundation
fn KeySerbian_tshe() u32
```

#### `KeyShift_L`

```foundation
fn KeyShift_L() u32
```

#### `KeyShift_Lock`

```foundation
fn KeyShift_Lock() u32
```

#### `KeyShift_R`

```foundation
fn KeyShift_R() u32
```

#### `KeyShop`

```foundation
fn KeyShop() u32
```

#### `KeySidevuSonar`

```foundation
fn KeySidevuSonar() u32
```

#### `KeySingleCandidate`

```foundation
fn KeySingleCandidate() u32
```

#### `KeySingleRangeRadar`

```foundation
fn KeySingleRangeRadar() u32
```

#### `KeySinh_a`

```foundation
fn KeySinh_a() u32
```

#### `KeySinh_aa`

```foundation
fn KeySinh_aa() u32
```

#### `KeySinh_aa2`

```foundation
fn KeySinh_aa2() u32
```

#### `KeySinh_ae`

```foundation
fn KeySinh_ae() u32
```

#### `KeySinh_ae2`

```foundation
fn KeySinh_ae2() u32
```

#### `KeySinh_aee`

```foundation
fn KeySinh_aee() u32
```

#### `KeySinh_aee2`

```foundation
fn KeySinh_aee2() u32
```

#### `KeySinh_ai`

```foundation
fn KeySinh_ai() u32
```

#### `KeySinh_ai2`

```foundation
fn KeySinh_ai2() u32
```

#### `KeySinh_al`

```foundation
fn KeySinh_al() u32
```

#### `KeySinh_au`

```foundation
fn KeySinh_au() u32
```

#### `KeySinh_au2`

```foundation
fn KeySinh_au2() u32
```

#### `KeySinh_ba`

```foundation
fn KeySinh_ba() u32
```

#### `KeySinh_bha`

```foundation
fn KeySinh_bha() u32
```

#### `KeySinh_ca`

```foundation
fn KeySinh_ca() u32
```

#### `KeySinh_cha`

```foundation
fn KeySinh_cha() u32
```

#### `KeySinh_dda`

```foundation
fn KeySinh_dda() u32
```

#### `KeySinh_ddha`

```foundation
fn KeySinh_ddha() u32
```

#### `KeySinh_dha`

```foundation
fn KeySinh_dha() u32
```

#### `KeySinh_dhha`

```foundation
fn KeySinh_dhha() u32
```

#### `KeySinh_e`

```foundation
fn KeySinh_e() u32
```

#### `KeySinh_e2`

```foundation
fn KeySinh_e2() u32
```

#### `KeySinh_ee`

```foundation
fn KeySinh_ee() u32
```

#### `KeySinh_ee2`

```foundation
fn KeySinh_ee2() u32
```

#### `KeySinh_fa`

```foundation
fn KeySinh_fa() u32
```

#### `KeySinh_ga`

```foundation
fn KeySinh_ga() u32
```

#### `KeySinh_gha`

```foundation
fn KeySinh_gha() u32
```

#### `KeySinh_h2`

```foundation
fn KeySinh_h2() u32
```

#### `KeySinh_ha`

```foundation
fn KeySinh_ha() u32
```

#### `KeySinh_i`

```foundation
fn KeySinh_i() u32
```

#### `KeySinh_i2`

```foundation
fn KeySinh_i2() u32
```

#### `KeySinh_ii`

```foundation
fn KeySinh_ii() u32
```

#### `KeySinh_ii2`

```foundation
fn KeySinh_ii2() u32
```

#### `KeySinh_ja`

```foundation
fn KeySinh_ja() u32
```

#### `KeySinh_jha`

```foundation
fn KeySinh_jha() u32
```

#### `KeySinh_jnya`

```foundation
fn KeySinh_jnya() u32
```

#### `KeySinh_ka`

```foundation
fn KeySinh_ka() u32
```

#### `KeySinh_kha`

```foundation
fn KeySinh_kha() u32
```

#### `KeySinh_kunddaliya`

```foundation
fn KeySinh_kunddaliya() u32
```

#### `KeySinh_la`

```foundation
fn KeySinh_la() u32
```

#### `KeySinh_lla`

```foundation
fn KeySinh_lla() u32
```

#### `KeySinh_lu`

```foundation
fn KeySinh_lu() u32
```

#### `KeySinh_lu2`

```foundation
fn KeySinh_lu2() u32
```

#### `KeySinh_luu`

```foundation
fn KeySinh_luu() u32
```

#### `KeySinh_luu2`

```foundation
fn KeySinh_luu2() u32
```

#### `KeySinh_ma`

```foundation
fn KeySinh_ma() u32
```

#### `KeySinh_mba`

```foundation
fn KeySinh_mba() u32
```

#### `KeySinh_na`

```foundation
fn KeySinh_na() u32
```

#### `KeySinh_ndda`

```foundation
fn KeySinh_ndda() u32
```

#### `KeySinh_ndha`

```foundation
fn KeySinh_ndha() u32
```

#### `KeySinh_ng`

```foundation
fn KeySinh_ng() u32
```

#### `KeySinh_ng2`

```foundation
fn KeySinh_ng2() u32
```

#### `KeySinh_nga`

```foundation
fn KeySinh_nga() u32
```

#### `KeySinh_nja`

```foundation
fn KeySinh_nja() u32
```

#### `KeySinh_nna`

```foundation
fn KeySinh_nna() u32
```

#### `KeySinh_nya`

```foundation
fn KeySinh_nya() u32
```

#### `KeySinh_o`

```foundation
fn KeySinh_o() u32
```

#### `KeySinh_o2`

```foundation
fn KeySinh_o2() u32
```

#### `KeySinh_oo`

```foundation
fn KeySinh_oo() u32
```

#### `KeySinh_oo2`

```foundation
fn KeySinh_oo2() u32
```

#### `KeySinh_pa`

```foundation
fn KeySinh_pa() u32
```

#### `KeySinh_pha`

```foundation
fn KeySinh_pha() u32
```

#### `KeySinh_ra`

```foundation
fn KeySinh_ra() u32
```

#### `KeySinh_ri`

```foundation
fn KeySinh_ri() u32
```

#### `KeySinh_rii`

```foundation
fn KeySinh_rii() u32
```

#### `KeySinh_ru2`

```foundation
fn KeySinh_ru2() u32
```

#### `KeySinh_ruu2`

```foundation
fn KeySinh_ruu2() u32
```

#### `KeySinh_sa`

```foundation
fn KeySinh_sa() u32
```

#### `KeySinh_sha`

```foundation
fn KeySinh_sha() u32
```

#### `KeySinh_ssha`

```foundation
fn KeySinh_ssha() u32
```

#### `KeySinh_tha`

```foundation
fn KeySinh_tha() u32
```

#### `KeySinh_thha`

```foundation
fn KeySinh_thha() u32
```

#### `KeySinh_tta`

```foundation
fn KeySinh_tta() u32
```

#### `KeySinh_ttha`

```foundation
fn KeySinh_ttha() u32
```

#### `KeySinh_u`

```foundation
fn KeySinh_u() u32
```

#### `KeySinh_u2`

```foundation
fn KeySinh_u2() u32
```

#### `KeySinh_uu`

```foundation
fn KeySinh_uu() u32
```

#### `KeySinh_uu2`

```foundation
fn KeySinh_uu2() u32
```

#### `KeySinh_va`

```foundation
fn KeySinh_va() u32
```

#### `KeySinh_ya`

```foundation
fn KeySinh_ya() u32
```

#### `KeySleep`

```foundation
fn KeySleep() u32
```

#### `KeySlowKeys_Enable`

```foundation
fn KeySlowKeys_Enable() u32
```

#### `KeySlowReverse`

```foundation
fn KeySlowReverse() u32
```

#### `KeySos`

```foundation
fn KeySos() u32
```

#### `KeySpell`

```foundation
fn KeySpell() u32
```

#### `KeySpellCheck`

```foundation
fn KeySpellCheck() u32
```

#### `KeySplitScreen`

```foundation
fn KeySplitScreen() u32
```

#### `KeyStandby`

```foundation
fn KeyStandby() u32
```

#### `KeyStart`

```foundation
fn KeyStart() u32
```

#### `KeyStickyKeys_Enable`

```foundation
fn KeyStickyKeys_Enable() u32
```

#### `KeyStop`

```foundation
fn KeyStop() u32
```

#### `KeyStopRecord`

```foundation
fn KeyStopRecord() u32
```

#### `KeySubtitle`

```foundation
fn KeySubtitle() u32
```

#### `KeySuper_L`

```foundation
fn KeySuper_L() u32
```

#### `KeySuper_R`

```foundation
fn KeySuper_R() u32
```

#### `KeySupport`

```foundation
fn KeySupport() u32
```

#### `KeySuspend`

```foundation
fn KeySuspend() u32
```

#### `KeySwitch_VT_1`

```foundation
fn KeySwitch_VT_1() u32
```

#### `KeySwitch_VT_10`

```foundation
fn KeySwitch_VT_10() u32
```

#### `KeySwitch_VT_11`

```foundation
fn KeySwitch_VT_11() u32
```

#### `KeySwitch_VT_12`

```foundation
fn KeySwitch_VT_12() u32
```

#### `KeySwitch_VT_2`

```foundation
fn KeySwitch_VT_2() u32
```

#### `KeySwitch_VT_3`

```foundation
fn KeySwitch_VT_3() u32
```

#### `KeySwitch_VT_4`

```foundation
fn KeySwitch_VT_4() u32
```

#### `KeySwitch_VT_5`

```foundation
fn KeySwitch_VT_5() u32
```

#### `KeySwitch_VT_6`

```foundation
fn KeySwitch_VT_6() u32
```

#### `KeySwitch_VT_7`

```foundation
fn KeySwitch_VT_7() u32
```

#### `KeySwitch_VT_8`

```foundation
fn KeySwitch_VT_8() u32
```

#### `KeySwitch_VT_9`

```foundation
fn KeySwitch_VT_9() u32
```

#### `KeySys_Req`

```foundation
fn KeySys_Req() u32
```

#### `KeyT`

```foundation
fn KeyT() u32
```

#### `KeyTHORN`

```foundation
fn KeyTHORN() u32
```

#### `KeyTab`

```foundation
fn KeyTab() u32
```

#### `KeyTabovedot`

```foundation
fn KeyTabovedot() u32
```

#### `KeyTaskPane`

```foundation
fn KeyTaskPane() u32
```

#### `KeyTaskmanager`

```foundation
fn KeyTaskmanager() u32
```

#### `KeyTcaron`

```foundation
fn KeyTcaron() u32
```

#### `KeyTcedilla`

```foundation
fn KeyTcedilla() u32
```

#### `KeyTerminal`

```foundation
fn KeyTerminal() u32
```

#### `KeyTerminate_Server`

```foundation
fn KeyTerminate_Server() u32
```

#### `KeyThai_baht`

```foundation
fn KeyThai_baht() u32
```

#### `KeyThai_bobaimai`

```foundation
fn KeyThai_bobaimai() u32
```

#### `KeyThai_chochan`

```foundation
fn KeyThai_chochan() u32
```

#### `KeyThai_chochang`

```foundation
fn KeyThai_chochang() u32
```

#### `KeyThai_choching`

```foundation
fn KeyThai_choching() u32
```

#### `KeyThai_chochoe`

```foundation
fn KeyThai_chochoe() u32
```

#### `KeyThai_dochada`

```foundation
fn KeyThai_dochada() u32
```

#### `KeyThai_dodek`

```foundation
fn KeyThai_dodek() u32
```

#### `KeyThai_fofa`

```foundation
fn KeyThai_fofa() u32
```

#### `KeyThai_fofan`

```foundation
fn KeyThai_fofan() u32
```

#### `KeyThai_hohip`

```foundation
fn KeyThai_hohip() u32
```

#### `KeyThai_honokhuk`

```foundation
fn KeyThai_honokhuk() u32
```

#### `KeyThai_khokhai`

```foundation
fn KeyThai_khokhai() u32
```

#### `KeyThai_khokhon`

```foundation
fn KeyThai_khokhon() u32
```

#### `KeyThai_khokhuat`

```foundation
fn KeyThai_khokhuat() u32
```

#### `KeyThai_khokhwai`

```foundation
fn KeyThai_khokhwai() u32
```

#### `KeyThai_khorakhang`

```foundation
fn KeyThai_khorakhang() u32
```

#### `KeyThai_kokai`

```foundation
fn KeyThai_kokai() u32
```

#### `KeyThai_lakkhangyao`

```foundation
fn KeyThai_lakkhangyao() u32
```

#### `KeyThai_lekchet`

```foundation
fn KeyThai_lekchet() u32
```

#### `KeyThai_lekha`

```foundation
fn KeyThai_lekha() u32
```

#### `KeyThai_lekhok`

```foundation
fn KeyThai_lekhok() u32
```

#### `KeyThai_lekkao`

```foundation
fn KeyThai_lekkao() u32
```

#### `KeyThai_leknung`

```foundation
fn KeyThai_leknung() u32
```

#### `KeyThai_lekpaet`

```foundation
fn KeyThai_lekpaet() u32
```

#### `KeyThai_leksam`

```foundation
fn KeyThai_leksam() u32
```

#### `KeyThai_leksi`

```foundation
fn KeyThai_leksi() u32
```

#### `KeyThai_leksong`

```foundation
fn KeyThai_leksong() u32
```

#### `KeyThai_leksun`

```foundation
fn KeyThai_leksun() u32
```

#### `KeyThai_lochula`

```foundation
fn KeyThai_lochula() u32
```

#### `KeyThai_loling`

```foundation
fn KeyThai_loling() u32
```

#### `KeyThai_lu`

```foundation
fn KeyThai_lu() u32
```

#### `KeyThai_maichattawa`

```foundation
fn KeyThai_maichattawa() u32
```

#### `KeyThai_maiek`

```foundation
fn KeyThai_maiek() u32
```

#### `KeyThai_maihanakat`

```foundation
fn KeyThai_maihanakat() u32
```

#### `KeyThai_maihanakat_maitho`

```foundation
fn KeyThai_maihanakat_maitho() u32
```

#### `KeyThai_maitaikhu`

```foundation
fn KeyThai_maitaikhu() u32
```

#### `KeyThai_maitho`

```foundation
fn KeyThai_maitho() u32
```

#### `KeyThai_maitri`

```foundation
fn KeyThai_maitri() u32
```

#### `KeyThai_maiyamok`

```foundation
fn KeyThai_maiyamok() u32
```

#### `KeyThai_moma`

```foundation
fn KeyThai_moma() u32
```

#### `KeyThai_ngongu`

```foundation
fn KeyThai_ngongu() u32
```

#### `KeyThai_nikhahit`

```foundation
fn KeyThai_nikhahit() u32
```

#### `KeyThai_nonen`

```foundation
fn KeyThai_nonen() u32
```

#### `KeyThai_nonu`

```foundation
fn KeyThai_nonu() u32
```

#### `KeyThai_oang`

```foundation
fn KeyThai_oang() u32
```

#### `KeyThai_paiyannoi`

```foundation
fn KeyThai_paiyannoi() u32
```

#### `KeyThai_phinthu`

```foundation
fn KeyThai_phinthu() u32
```

#### `KeyThai_phophan`

```foundation
fn KeyThai_phophan() u32
```

#### `KeyThai_phophung`

```foundation
fn KeyThai_phophung() u32
```

#### `KeyThai_phosamphao`

```foundation
fn KeyThai_phosamphao() u32
```

#### `KeyThai_popla`

```foundation
fn KeyThai_popla() u32
```

#### `KeyThai_rorua`

```foundation
fn KeyThai_rorua() u32
```

#### `KeyThai_ru`

```foundation
fn KeyThai_ru() u32
```

#### `KeyThai_saraa`

```foundation
fn KeyThai_saraa() u32
```

#### `KeyThai_saraaa`

```foundation
fn KeyThai_saraaa() u32
```

#### `KeyThai_saraae`

```foundation
fn KeyThai_saraae() u32
```

#### `KeyThai_saraaimaimalai`

```foundation
fn KeyThai_saraaimaimalai() u32
```

#### `KeyThai_saraaimaimuan`

```foundation
fn KeyThai_saraaimaimuan() u32
```

#### `KeyThai_saraam`

```foundation
fn KeyThai_saraam() u32
```

#### `KeyThai_sarae`

```foundation
fn KeyThai_sarae() u32
```

#### `KeyThai_sarai`

```foundation
fn KeyThai_sarai() u32
```

#### `KeyThai_saraii`

```foundation
fn KeyThai_saraii() u32
```

#### `KeyThai_sarao`

```foundation
fn KeyThai_sarao() u32
```

#### `KeyThai_sarau`

```foundation
fn KeyThai_sarau() u32
```

#### `KeyThai_saraue`

```foundation
fn KeyThai_saraue() u32
```

#### `KeyThai_sarauee`

```foundation
fn KeyThai_sarauee() u32
```

#### `KeyThai_sarauu`

```foundation
fn KeyThai_sarauu() u32
```

#### `KeyThai_sorusi`

```foundation
fn KeyThai_sorusi() u32
```

#### `KeyThai_sosala`

```foundation
fn KeyThai_sosala() u32
```

#### `KeyThai_soso`

```foundation
fn KeyThai_soso() u32
```

#### `KeyThai_sosua`

```foundation
fn KeyThai_sosua() u32
```

#### `KeyThai_thanthakhat`

```foundation
fn KeyThai_thanthakhat() u32
```

#### `KeyThai_thonangmontho`

```foundation
fn KeyThai_thonangmontho() u32
```

#### `KeyThai_thophuthao`

```foundation
fn KeyThai_thophuthao() u32
```

#### `KeyThai_thothahan`

```foundation
fn KeyThai_thothahan() u32
```

#### `KeyThai_thothan`

```foundation
fn KeyThai_thothan() u32
```

#### `KeyThai_thothong`

```foundation
fn KeyThai_thothong() u32
```

#### `KeyThai_thothung`

```foundation
fn KeyThai_thothung() u32
```

#### `KeyThai_topatak`

```foundation
fn KeyThai_topatak() u32
```

#### `KeyThai_totao`

```foundation
fn KeyThai_totao() u32
```

#### `KeyThai_wowaen`

```foundation
fn KeyThai_wowaen() u32
```

#### `KeyThai_yoyak`

```foundation
fn KeyThai_yoyak() u32
```

#### `KeyThai_yoying`

```foundation
fn KeyThai_yoying() u32
```

#### `KeyThorn`

```foundation
fn KeyThorn() u32
```

#### `KeyTime`

```foundation
fn KeyTime() u32
```

#### `KeyToDoList`

```foundation
fn KeyToDoList() u32
```

#### `KeyTools`

```foundation
fn KeyTools() u32
```

#### `KeyTopMenu`

```foundation
fn KeyTopMenu() u32
```

#### `KeyTouchpadOff`

```foundation
fn KeyTouchpadOff() u32
```

#### `KeyTouchpadOn`

```foundation
fn KeyTouchpadOn() u32
```

#### `KeyTouchpadToggle`

```foundation
fn KeyTouchpadToggle() u32
```

#### `KeyTouroku`

```foundation
fn KeyTouroku() u32
```

#### `KeyTraditionalSonar`

```foundation
fn KeyTraditionalSonar() u32
```

#### `KeyTravel`

```foundation
fn KeyTravel() u32
```

#### `KeyTslash`

```foundation
fn KeyTslash() u32
```

#### `KeyU`

```foundation
fn KeyU() u32
```

#### `KeyUWB`

```foundation
fn KeyUWB() u32
```

#### `KeyUacute`

```foundation
fn KeyUacute() u32
```

#### `KeyUbelowdot`

```foundation
fn KeyUbelowdot() u32
```

#### `KeyUbreve`

```foundation
fn KeyUbreve() u32
```

#### `KeyUcircumflex`

```foundation
fn KeyUcircumflex() u32
```

#### `KeyUdiaeresis`

```foundation
fn KeyUdiaeresis() u32
```

#### `KeyUdoubleacute`

```foundation
fn KeyUdoubleacute() u32
```

#### `KeyUgrave`

```foundation
fn KeyUgrave() u32
```

#### `KeyUhook`

```foundation
fn KeyUhook() u32
```

#### `KeyUhorn`

```foundation
fn KeyUhorn() u32
```

#### `KeyUhornacute`

```foundation
fn KeyUhornacute() u32
```

#### `KeyUhornbelowdot`

```foundation
fn KeyUhornbelowdot() u32
```

#### `KeyUhorngrave`

```foundation
fn KeyUhorngrave() u32
```

#### `KeyUhornhook`

```foundation
fn KeyUhornhook() u32
```

#### `KeyUhorntilde`

```foundation
fn KeyUhorntilde() u32
```

#### `KeyUkrainian_GHE_WITH_UPTURN`

```foundation
fn KeyUkrainian_GHE_WITH_UPTURN() u32
```

#### `KeyUkrainian_I`

```foundation
fn KeyUkrainian_I() u32
```

#### `KeyUkrainian_IE`

```foundation
fn KeyUkrainian_IE() u32
```

#### `KeyUkrainian_YI`

```foundation
fn KeyUkrainian_YI() u32
```

#### `KeyUkrainian_ghe_with_upturn`

```foundation
fn KeyUkrainian_ghe_with_upturn() u32
```

#### `KeyUkrainian_i`

```foundation
fn KeyUkrainian_i() u32
```

#### `KeyUkrainian_ie`

```foundation
fn KeyUkrainian_ie() u32
```

#### `KeyUkrainian_yi`

```foundation
fn KeyUkrainian_yi() u32
```

#### `KeyUkranian_I`

```foundation
fn KeyUkranian_I() u32
```

#### `KeyUkranian_JE`

```foundation
fn KeyUkranian_JE() u32
```

#### `KeyUkranian_YI`

```foundation
fn KeyUkranian_YI() u32
```

#### `KeyUkranian_i`

```foundation
fn KeyUkranian_i() u32
```

#### `KeyUkranian_je`

```foundation
fn KeyUkranian_je() u32
```

#### `KeyUkranian_yi`

```foundation
fn KeyUkranian_yi() u32
```

#### `KeyUmacron`

```foundation
fn KeyUmacron() u32
```

#### `KeyUndo`

```foundation
fn KeyUndo() u32
```

#### `KeyUngrab`

```foundation
fn KeyUngrab() u32
```

#### `KeyUnmute`

```foundation
fn KeyUnmute() u32
```

#### `KeyUogonek`

```foundation
fn KeyUogonek() u32
```

#### `KeyUp`

```foundation
fn KeyUp() u32
```

#### `KeyUring`

```foundation
fn KeyUring() u32
```

#### `KeyUser1KB`

```foundation
fn KeyUser1KB() u32
```

#### `KeyUser2KB`

```foundation
fn KeyUser2KB() u32
```

#### `KeyUserPB`

```foundation
fn KeyUserPB() u32
```

#### `KeyUtilde`

```foundation
fn KeyUtilde() u32
```

#### `KeyV`

```foundation
fn KeyV() u32
```

#### `KeyVOD`

```foundation
fn KeyVOD() u32
```

#### `KeyVendorHome`

```foundation
fn KeyVendorHome() u32
```

#### `KeyVideo`

```foundation
fn KeyVideo() u32
```

#### `KeyVideoPhone`

```foundation
fn KeyVideoPhone() u32
```

#### `KeyView`

```foundation
fn KeyView() u32
```

#### `KeyVoiceCommand`

```foundation
fn KeyVoiceCommand() u32
```

#### `KeyVoicemail`

```foundation
fn KeyVoicemail() u32
```

#### `KeyVoidSymbol`

```foundation
fn KeyVoidSymbol() u32
```

#### `KeyW`

```foundation
fn KeyW() u32
```

#### `KeyWLAN`

```foundation
fn KeyWLAN() u32
```

#### `KeyWPSButton`

```foundation
fn KeyWPSButton() u32
```

#### `KeyWWAN`

```foundation
fn KeyWWAN() u32
```

#### `KeyWWW`

```foundation
fn KeyWWW() u32
```

#### `KeyWacute`

```foundation
fn KeyWacute() u32
```

#### `KeyWakeUp`

```foundation
fn KeyWakeUp() u32
```

#### `KeyWcircumflex`

```foundation
fn KeyWcircumflex() u32
```

#### `KeyWdiaeresis`

```foundation
fn KeyWdiaeresis() u32
```

#### `KeyWebCam`

```foundation
fn KeyWebCam() u32
```

#### `KeyWgrave`

```foundation
fn KeyWgrave() u32
```

#### `KeyWheelButton`

```foundation
fn KeyWheelButton() u32
```

#### `KeyWindowClear`

```foundation
fn KeyWindowClear() u32
```

#### `KeyWonSign`

```foundation
fn KeyWonSign() u32
```

#### `KeyWord`

```foundation
fn KeyWord() u32
```

#### `KeyX`

```foundation
fn KeyX() u32
```

#### `KeyXabovedot`

```foundation
fn KeyXabovedot() u32
```

#### `KeyXfer`

```foundation
fn KeyXfer() u32
```

#### `KeyY`

```foundation
fn KeyY() u32
```

#### `KeyYacute`

```foundation
fn KeyYacute() u32
```

#### `KeyYbelowdot`

```foundation
fn KeyYbelowdot() u32
```

#### `KeyYcircumflex`

```foundation
fn KeyYcircumflex() u32
```

#### `KeyYdiaeresis`

```foundation
fn KeyYdiaeresis() u32
```

#### `KeyYellow`

```foundation
fn KeyYellow() u32
```

#### `KeyYgrave`

```foundation
fn KeyYgrave() u32
```

#### `KeyYhook`

```foundation
fn KeyYhook() u32
```

#### `KeyYtilde`

```foundation
fn KeyYtilde() u32
```

#### `KeyZ`

```foundation
fn KeyZ() u32
```

#### `KeyZabovedot`

```foundation
fn KeyZabovedot() u32
```

#### `KeyZacute`

```foundation
fn KeyZacute() u32
```

#### `KeyZcaron`

```foundation
fn KeyZcaron() u32
```

#### `KeyZen_Koho`

```foundation
fn KeyZen_Koho() u32
```

#### `KeyZenkaku`

```foundation
fn KeyZenkaku() u32
```

#### `KeyZenkaku_Hankaku`

```foundation
fn KeyZenkaku_Hankaku() u32
```

#### `KeyZoomIn`

```foundation
fn KeyZoomIn() u32
```

#### `KeyZoomOut`

```foundation
fn KeyZoomOut() u32
```

#### `KeyZoomReset`

```foundation
fn KeyZoomReset() u32
```

#### `KeyZstroke`

```foundation
fn KeyZstroke() u32
```

#### `Keya`

```foundation
fn Keya() u32
```

#### `Keyaacute`

```foundation
fn Keyaacute() u32
```

#### `Keyabelowdot`

```foundation
fn Keyabelowdot() u32
```

#### `Keyabovedot`

```foundation
fn Keyabovedot() u32
```

#### `Keyabreve`

```foundation
fn Keyabreve() u32
```

#### `Keyabreveacute`

```foundation
fn Keyabreveacute() u32
```

#### `Keyabrevebelowdot`

```foundation
fn Keyabrevebelowdot() u32
```

#### `Keyabrevegrave`

```foundation
fn Keyabrevegrave() u32
```

#### `Keyabrevehook`

```foundation
fn Keyabrevehook() u32
```

#### `Keyabrevetilde`

```foundation
fn Keyabrevetilde() u32
```

#### `Keyacircumflex`

```foundation
fn Keyacircumflex() u32
```

#### `Keyacircumflexacute`

```foundation
fn Keyacircumflexacute() u32
```

#### `Keyacircumflexbelowdot`

```foundation
fn Keyacircumflexbelowdot() u32
```

#### `Keyacircumflexgrave`

```foundation
fn Keyacircumflexgrave() u32
```

#### `Keyacircumflexhook`

```foundation
fn Keyacircumflexhook() u32
```

#### `Keyacircumflextilde`

```foundation
fn Keyacircumflextilde() u32
```

#### `Keyacute`

```foundation
fn Keyacute() u32
```

#### `Keyadiaeresis`

```foundation
fn Keyadiaeresis() u32
```

#### `Keyae`

```foundation
fn Keyae() u32
```

#### `Keyagrave`

```foundation
fn Keyagrave() u32
```

#### `Keyahook`

```foundation
fn Keyahook() u32
```

#### `Keyamacron`

```foundation
fn Keyamacron() u32
```

#### `Keyampersand`

```foundation
fn Keyampersand() u32
```

#### `Keyaogonek`

```foundation
fn Keyaogonek() u32
```

#### `Keyapostrophe`

```foundation
fn Keyapostrophe() u32
```

#### `Keyapproxeq`

```foundation
fn Keyapproxeq() u32
```

#### `Keyapproximate`

```foundation
fn Keyapproximate() u32
```

#### `Keyaring`

```foundation
fn Keyaring() u32
```

#### `Keyasciicircum`

```foundation
fn Keyasciicircum() u32
```

#### `Keyasciitilde`

```foundation
fn Keyasciitilde() u32
```

#### `Keyasterisk`

```foundation
fn Keyasterisk() u32
```

#### `Keyat`

```foundation
fn Keyat() u32
```

#### `Keyatilde`

```foundation
fn Keyatilde() u32
```

#### `Keyb`

```foundation
fn Keyb() u32
```

#### `Keybabovedot`

```foundation
fn Keybabovedot() u32
```

#### `Keybackslash`

```foundation
fn Keybackslash() u32
```

#### `Keyballotcross`

```foundation
fn Keyballotcross() u32
```

#### `Keybar`

```foundation
fn Keybar() u32
```

#### `Keybecause`

```foundation
fn Keybecause() u32
```

#### `Keyblank`

```foundation
fn Keyblank() u32
```

#### `Keybotintegral`

```foundation
fn Keybotintegral() u32
```

#### `Keybotleftparens`

```foundation
fn Keybotleftparens() u32
```

#### `Keybotleftsqbracket`

```foundation
fn Keybotleftsqbracket() u32
```

#### `Keybotleftsummation`

```foundation
fn Keybotleftsummation() u32
```

#### `Keybotrightparens`

```foundation
fn Keybotrightparens() u32
```

#### `Keybotrightsqbracket`

```foundation
fn Keybotrightsqbracket() u32
```

#### `Keybotrightsummation`

```foundation
fn Keybotrightsummation() u32
```

#### `Keybott`

```foundation
fn Keybott() u32
```

#### `Keybotvertsummationconnector`

```foundation
fn Keybotvertsummationconnector() u32
```

#### `Keybraceleft`

```foundation
fn Keybraceleft() u32
```

#### `Keybraceright`

```foundation
fn Keybraceright() u32
```

#### `Keybracketleft`

```foundation
fn Keybracketleft() u32
```

#### `Keybracketright`

```foundation
fn Keybracketright() u32
```

#### `Keybraille_blank`

```foundation
fn Keybraille_blank() u32
```

#### `Keybraille_dot_1`

```foundation
fn Keybraille_dot_1() u32
```

#### `Keybraille_dot_10`

```foundation
fn Keybraille_dot_10() u32
```

#### `Keybraille_dot_2`

```foundation
fn Keybraille_dot_2() u32
```

#### `Keybraille_dot_3`

```foundation
fn Keybraille_dot_3() u32
```

#### `Keybraille_dot_4`

```foundation
fn Keybraille_dot_4() u32
```

#### `Keybraille_dot_5`

```foundation
fn Keybraille_dot_5() u32
```

#### `Keybraille_dot_6`

```foundation
fn Keybraille_dot_6() u32
```

#### `Keybraille_dot_7`

```foundation
fn Keybraille_dot_7() u32
```

#### `Keybraille_dot_8`

```foundation
fn Keybraille_dot_8() u32
```

#### `Keybraille_dot_9`

```foundation
fn Keybraille_dot_9() u32
```

#### `Keybraille_dots_1`

```foundation
fn Keybraille_dots_1() u32
```

#### `Keybraille_dots_12`

```foundation
fn Keybraille_dots_12() u32
```

#### `Keybraille_dots_123`

```foundation
fn Keybraille_dots_123() u32
```

#### `Keybraille_dots_1234`

```foundation
fn Keybraille_dots_1234() u32
```

#### `Keybraille_dots_12345`

```foundation
fn Keybraille_dots_12345() u32
```

#### `Keybraille_dots_123456`

```foundation
fn Keybraille_dots_123456() u32
```

#### `Keybraille_dots_1234567`

```foundation
fn Keybraille_dots_1234567() u32
```

#### `Keybraille_dots_12345678`

```foundation
fn Keybraille_dots_12345678() u32
```

#### `Keybraille_dots_1234568`

```foundation
fn Keybraille_dots_1234568() u32
```

#### `Keybraille_dots_123457`

```foundation
fn Keybraille_dots_123457() u32
```

#### `Keybraille_dots_1234578`

```foundation
fn Keybraille_dots_1234578() u32
```

#### `Keybraille_dots_123458`

```foundation
fn Keybraille_dots_123458() u32
```

#### `Keybraille_dots_12346`

```foundation
fn Keybraille_dots_12346() u32
```

#### `Keybraille_dots_123467`

```foundation
fn Keybraille_dots_123467() u32
```

#### `Keybraille_dots_1234678`

```foundation
fn Keybraille_dots_1234678() u32
```

#### `Keybraille_dots_123468`

```foundation
fn Keybraille_dots_123468() u32
```

#### `Keybraille_dots_12347`

```foundation
fn Keybraille_dots_12347() u32
```

#### `Keybraille_dots_123478`

```foundation
fn Keybraille_dots_123478() u32
```

#### `Keybraille_dots_12348`

```foundation
fn Keybraille_dots_12348() u32
```

#### `Keybraille_dots_1235`

```foundation
fn Keybraille_dots_1235() u32
```

#### `Keybraille_dots_12356`

```foundation
fn Keybraille_dots_12356() u32
```

#### `Keybraille_dots_123567`

```foundation
fn Keybraille_dots_123567() u32
```

#### `Keybraille_dots_1235678`

```foundation
fn Keybraille_dots_1235678() u32
```

#### `Keybraille_dots_123568`

```foundation
fn Keybraille_dots_123568() u32
```

#### `Keybraille_dots_12357`

```foundation
fn Keybraille_dots_12357() u32
```

#### `Keybraille_dots_123578`

```foundation
fn Keybraille_dots_123578() u32
```

#### `Keybraille_dots_12358`

```foundation
fn Keybraille_dots_12358() u32
```

#### `Keybraille_dots_1236`

```foundation
fn Keybraille_dots_1236() u32
```

#### `Keybraille_dots_12367`

```foundation
fn Keybraille_dots_12367() u32
```

#### `Keybraille_dots_123678`

```foundation
fn Keybraille_dots_123678() u32
```

#### `Keybraille_dots_12368`

```foundation
fn Keybraille_dots_12368() u32
```

#### `Keybraille_dots_1237`

```foundation
fn Keybraille_dots_1237() u32
```

#### `Keybraille_dots_12378`

```foundation
fn Keybraille_dots_12378() u32
```

#### `Keybraille_dots_1238`

```foundation
fn Keybraille_dots_1238() u32
```

#### `Keybraille_dots_124`

```foundation
fn Keybraille_dots_124() u32
```

#### `Keybraille_dots_1245`

```foundation
fn Keybraille_dots_1245() u32
```

#### `Keybraille_dots_12456`

```foundation
fn Keybraille_dots_12456() u32
```

#### `Keybraille_dots_124567`

```foundation
fn Keybraille_dots_124567() u32
```

#### `Keybraille_dots_1245678`

```foundation
fn Keybraille_dots_1245678() u32
```

#### `Keybraille_dots_124568`

```foundation
fn Keybraille_dots_124568() u32
```

#### `Keybraille_dots_12457`

```foundation
fn Keybraille_dots_12457() u32
```

#### `Keybraille_dots_124578`

```foundation
fn Keybraille_dots_124578() u32
```

#### `Keybraille_dots_12458`

```foundation
fn Keybraille_dots_12458() u32
```

#### `Keybraille_dots_1246`

```foundation
fn Keybraille_dots_1246() u32
```

#### `Keybraille_dots_12467`

```foundation
fn Keybraille_dots_12467() u32
```

#### `Keybraille_dots_124678`

```foundation
fn Keybraille_dots_124678() u32
```

#### `Keybraille_dots_12468`

```foundation
fn Keybraille_dots_12468() u32
```

#### `Keybraille_dots_1247`

```foundation
fn Keybraille_dots_1247() u32
```

#### `Keybraille_dots_12478`

```foundation
fn Keybraille_dots_12478() u32
```

#### `Keybraille_dots_1248`

```foundation
fn Keybraille_dots_1248() u32
```

#### `Keybraille_dots_125`

```foundation
fn Keybraille_dots_125() u32
```

#### `Keybraille_dots_1256`

```foundation
fn Keybraille_dots_1256() u32
```

#### `Keybraille_dots_12567`

```foundation
fn Keybraille_dots_12567() u32
```

#### `Keybraille_dots_125678`

```foundation
fn Keybraille_dots_125678() u32
```

#### `Keybraille_dots_12568`

```foundation
fn Keybraille_dots_12568() u32
```

#### `Keybraille_dots_1257`

```foundation
fn Keybraille_dots_1257() u32
```

#### `Keybraille_dots_12578`

```foundation
fn Keybraille_dots_12578() u32
```

#### `Keybraille_dots_1258`

```foundation
fn Keybraille_dots_1258() u32
```

#### `Keybraille_dots_126`

```foundation
fn Keybraille_dots_126() u32
```

#### `Keybraille_dots_1267`

```foundation
fn Keybraille_dots_1267() u32
```

#### `Keybraille_dots_12678`

```foundation
fn Keybraille_dots_12678() u32
```

#### `Keybraille_dots_1268`

```foundation
fn Keybraille_dots_1268() u32
```

#### `Keybraille_dots_127`

```foundation
fn Keybraille_dots_127() u32
```

#### `Keybraille_dots_1278`

```foundation
fn Keybraille_dots_1278() u32
```

#### `Keybraille_dots_128`

```foundation
fn Keybraille_dots_128() u32
```

#### `Keybraille_dots_13`

```foundation
fn Keybraille_dots_13() u32
```

#### `Keybraille_dots_134`

```foundation
fn Keybraille_dots_134() u32
```

#### `Keybraille_dots_1345`

```foundation
fn Keybraille_dots_1345() u32
```

#### `Keybraille_dots_13456`

```foundation
fn Keybraille_dots_13456() u32
```

#### `Keybraille_dots_134567`

```foundation
fn Keybraille_dots_134567() u32
```

#### `Keybraille_dots_1345678`

```foundation
fn Keybraille_dots_1345678() u32
```

#### `Keybraille_dots_134568`

```foundation
fn Keybraille_dots_134568() u32
```

#### `Keybraille_dots_13457`

```foundation
fn Keybraille_dots_13457() u32
```

#### `Keybraille_dots_134578`

```foundation
fn Keybraille_dots_134578() u32
```

#### `Keybraille_dots_13458`

```foundation
fn Keybraille_dots_13458() u32
```

#### `Keybraille_dots_1346`

```foundation
fn Keybraille_dots_1346() u32
```

#### `Keybraille_dots_13467`

```foundation
fn Keybraille_dots_13467() u32
```

#### `Keybraille_dots_134678`

```foundation
fn Keybraille_dots_134678() u32
```

#### `Keybraille_dots_13468`

```foundation
fn Keybraille_dots_13468() u32
```

#### `Keybraille_dots_1347`

```foundation
fn Keybraille_dots_1347() u32
```

#### `Keybraille_dots_13478`

```foundation
fn Keybraille_dots_13478() u32
```

#### `Keybraille_dots_1348`

```foundation
fn Keybraille_dots_1348() u32
```

#### `Keybraille_dots_135`

```foundation
fn Keybraille_dots_135() u32
```

#### `Keybraille_dots_1356`

```foundation
fn Keybraille_dots_1356() u32
```

#### `Keybraille_dots_13567`

```foundation
fn Keybraille_dots_13567() u32
```

#### `Keybraille_dots_135678`

```foundation
fn Keybraille_dots_135678() u32
```

#### `Keybraille_dots_13568`

```foundation
fn Keybraille_dots_13568() u32
```

#### `Keybraille_dots_1357`

```foundation
fn Keybraille_dots_1357() u32
```

#### `Keybraille_dots_13578`

```foundation
fn Keybraille_dots_13578() u32
```

#### `Keybraille_dots_1358`

```foundation
fn Keybraille_dots_1358() u32
```

#### `Keybraille_dots_136`

```foundation
fn Keybraille_dots_136() u32
```

#### `Keybraille_dots_1367`

```foundation
fn Keybraille_dots_1367() u32
```

#### `Keybraille_dots_13678`

```foundation
fn Keybraille_dots_13678() u32
```

#### `Keybraille_dots_1368`

```foundation
fn Keybraille_dots_1368() u32
```

#### `Keybraille_dots_137`

```foundation
fn Keybraille_dots_137() u32
```

#### `Keybraille_dots_1378`

```foundation
fn Keybraille_dots_1378() u32
```

#### `Keybraille_dots_138`

```foundation
fn Keybraille_dots_138() u32
```

#### `Keybraille_dots_14`

```foundation
fn Keybraille_dots_14() u32
```

#### `Keybraille_dots_145`

```foundation
fn Keybraille_dots_145() u32
```

#### `Keybraille_dots_1456`

```foundation
fn Keybraille_dots_1456() u32
```

#### `Keybraille_dots_14567`

```foundation
fn Keybraille_dots_14567() u32
```

#### `Keybraille_dots_145678`

```foundation
fn Keybraille_dots_145678() u32
```

#### `Keybraille_dots_14568`

```foundation
fn Keybraille_dots_14568() u32
```

#### `Keybraille_dots_1457`

```foundation
fn Keybraille_dots_1457() u32
```

#### `Keybraille_dots_14578`

```foundation
fn Keybraille_dots_14578() u32
```

#### `Keybraille_dots_1458`

```foundation
fn Keybraille_dots_1458() u32
```

#### `Keybraille_dots_146`

```foundation
fn Keybraille_dots_146() u32
```

#### `Keybraille_dots_1467`

```foundation
fn Keybraille_dots_1467() u32
```

#### `Keybraille_dots_14678`

```foundation
fn Keybraille_dots_14678() u32
```

#### `Keybraille_dots_1468`

```foundation
fn Keybraille_dots_1468() u32
```

#### `Keybraille_dots_147`

```foundation
fn Keybraille_dots_147() u32
```

#### `Keybraille_dots_1478`

```foundation
fn Keybraille_dots_1478() u32
```

#### `Keybraille_dots_148`

```foundation
fn Keybraille_dots_148() u32
```

#### `Keybraille_dots_15`

```foundation
fn Keybraille_dots_15() u32
```

#### `Keybraille_dots_156`

```foundation
fn Keybraille_dots_156() u32
```

#### `Keybraille_dots_1567`

```foundation
fn Keybraille_dots_1567() u32
```

#### `Keybraille_dots_15678`

```foundation
fn Keybraille_dots_15678() u32
```

#### `Keybraille_dots_1568`

```foundation
fn Keybraille_dots_1568() u32
```

#### `Keybraille_dots_157`

```foundation
fn Keybraille_dots_157() u32
```

#### `Keybraille_dots_1578`

```foundation
fn Keybraille_dots_1578() u32
```

#### `Keybraille_dots_158`

```foundation
fn Keybraille_dots_158() u32
```

#### `Keybraille_dots_16`

```foundation
fn Keybraille_dots_16() u32
```

#### `Keybraille_dots_167`

```foundation
fn Keybraille_dots_167() u32
```

#### `Keybraille_dots_1678`

```foundation
fn Keybraille_dots_1678() u32
```

#### `Keybraille_dots_168`

```foundation
fn Keybraille_dots_168() u32
```

#### `Keybraille_dots_17`

```foundation
fn Keybraille_dots_17() u32
```

#### `Keybraille_dots_178`

```foundation
fn Keybraille_dots_178() u32
```

#### `Keybraille_dots_18`

```foundation
fn Keybraille_dots_18() u32
```

#### `Keybraille_dots_2`

```foundation
fn Keybraille_dots_2() u32
```

#### `Keybraille_dots_23`

```foundation
fn Keybraille_dots_23() u32
```

#### `Keybraille_dots_234`

```foundation
fn Keybraille_dots_234() u32
```

#### `Keybraille_dots_2345`

```foundation
fn Keybraille_dots_2345() u32
```

#### `Keybraille_dots_23456`

```foundation
fn Keybraille_dots_23456() u32
```

#### `Keybraille_dots_234567`

```foundation
fn Keybraille_dots_234567() u32
```

#### `Keybraille_dots_2345678`

```foundation
fn Keybraille_dots_2345678() u32
```

#### `Keybraille_dots_234568`

```foundation
fn Keybraille_dots_234568() u32
```

#### `Keybraille_dots_23457`

```foundation
fn Keybraille_dots_23457() u32
```

#### `Keybraille_dots_234578`

```foundation
fn Keybraille_dots_234578() u32
```

#### `Keybraille_dots_23458`

```foundation
fn Keybraille_dots_23458() u32
```

#### `Keybraille_dots_2346`

```foundation
fn Keybraille_dots_2346() u32
```

#### `Keybraille_dots_23467`

```foundation
fn Keybraille_dots_23467() u32
```

#### `Keybraille_dots_234678`

```foundation
fn Keybraille_dots_234678() u32
```

#### `Keybraille_dots_23468`

```foundation
fn Keybraille_dots_23468() u32
```

#### `Keybraille_dots_2347`

```foundation
fn Keybraille_dots_2347() u32
```

#### `Keybraille_dots_23478`

```foundation
fn Keybraille_dots_23478() u32
```

#### `Keybraille_dots_2348`

```foundation
fn Keybraille_dots_2348() u32
```

#### `Keybraille_dots_235`

```foundation
fn Keybraille_dots_235() u32
```

#### `Keybraille_dots_2356`

```foundation
fn Keybraille_dots_2356() u32
```

#### `Keybraille_dots_23567`

```foundation
fn Keybraille_dots_23567() u32
```

#### `Keybraille_dots_235678`

```foundation
fn Keybraille_dots_235678() u32
```

#### `Keybraille_dots_23568`

```foundation
fn Keybraille_dots_23568() u32
```

#### `Keybraille_dots_2357`

```foundation
fn Keybraille_dots_2357() u32
```

#### `Keybraille_dots_23578`

```foundation
fn Keybraille_dots_23578() u32
```

#### `Keybraille_dots_2358`

```foundation
fn Keybraille_dots_2358() u32
```

#### `Keybraille_dots_236`

```foundation
fn Keybraille_dots_236() u32
```

#### `Keybraille_dots_2367`

```foundation
fn Keybraille_dots_2367() u32
```

#### `Keybraille_dots_23678`

```foundation
fn Keybraille_dots_23678() u32
```

#### `Keybraille_dots_2368`

```foundation
fn Keybraille_dots_2368() u32
```

#### `Keybraille_dots_237`

```foundation
fn Keybraille_dots_237() u32
```

#### `Keybraille_dots_2378`

```foundation
fn Keybraille_dots_2378() u32
```

#### `Keybraille_dots_238`

```foundation
fn Keybraille_dots_238() u32
```

#### `Keybraille_dots_24`

```foundation
fn Keybraille_dots_24() u32
```

#### `Keybraille_dots_245`

```foundation
fn Keybraille_dots_245() u32
```

#### `Keybraille_dots_2456`

```foundation
fn Keybraille_dots_2456() u32
```

#### `Keybraille_dots_24567`

```foundation
fn Keybraille_dots_24567() u32
```

#### `Keybraille_dots_245678`

```foundation
fn Keybraille_dots_245678() u32
```

#### `Keybraille_dots_24568`

```foundation
fn Keybraille_dots_24568() u32
```

#### `Keybraille_dots_2457`

```foundation
fn Keybraille_dots_2457() u32
```

#### `Keybraille_dots_24578`

```foundation
fn Keybraille_dots_24578() u32
```

#### `Keybraille_dots_2458`

```foundation
fn Keybraille_dots_2458() u32
```

#### `Keybraille_dots_246`

```foundation
fn Keybraille_dots_246() u32
```

#### `Keybraille_dots_2467`

```foundation
fn Keybraille_dots_2467() u32
```

#### `Keybraille_dots_24678`

```foundation
fn Keybraille_dots_24678() u32
```

#### `Keybraille_dots_2468`

```foundation
fn Keybraille_dots_2468() u32
```

#### `Keybraille_dots_247`

```foundation
fn Keybraille_dots_247() u32
```

#### `Keybraille_dots_2478`

```foundation
fn Keybraille_dots_2478() u32
```

#### `Keybraille_dots_248`

```foundation
fn Keybraille_dots_248() u32
```

#### `Keybraille_dots_25`

```foundation
fn Keybraille_dots_25() u32
```

#### `Keybraille_dots_256`

```foundation
fn Keybraille_dots_256() u32
```

#### `Keybraille_dots_2567`

```foundation
fn Keybraille_dots_2567() u32
```

#### `Keybraille_dots_25678`

```foundation
fn Keybraille_dots_25678() u32
```

#### `Keybraille_dots_2568`

```foundation
fn Keybraille_dots_2568() u32
```

#### `Keybraille_dots_257`

```foundation
fn Keybraille_dots_257() u32
```

#### `Keybraille_dots_2578`

```foundation
fn Keybraille_dots_2578() u32
```

#### `Keybraille_dots_258`

```foundation
fn Keybraille_dots_258() u32
```

#### `Keybraille_dots_26`

```foundation
fn Keybraille_dots_26() u32
```

#### `Keybraille_dots_267`

```foundation
fn Keybraille_dots_267() u32
```

#### `Keybraille_dots_2678`

```foundation
fn Keybraille_dots_2678() u32
```

#### `Keybraille_dots_268`

```foundation
fn Keybraille_dots_268() u32
```

#### `Keybraille_dots_27`

```foundation
fn Keybraille_dots_27() u32
```

#### `Keybraille_dots_278`

```foundation
fn Keybraille_dots_278() u32
```

#### `Keybraille_dots_28`

```foundation
fn Keybraille_dots_28() u32
```

#### `Keybraille_dots_3`

```foundation
fn Keybraille_dots_3() u32
```

#### `Keybraille_dots_34`

```foundation
fn Keybraille_dots_34() u32
```

#### `Keybraille_dots_345`

```foundation
fn Keybraille_dots_345() u32
```

#### `Keybraille_dots_3456`

```foundation
fn Keybraille_dots_3456() u32
```

#### `Keybraille_dots_34567`

```foundation
fn Keybraille_dots_34567() u32
```

#### `Keybraille_dots_345678`

```foundation
fn Keybraille_dots_345678() u32
```

#### `Keybraille_dots_34568`

```foundation
fn Keybraille_dots_34568() u32
```

#### `Keybraille_dots_3457`

```foundation
fn Keybraille_dots_3457() u32
```

#### `Keybraille_dots_34578`

```foundation
fn Keybraille_dots_34578() u32
```

#### `Keybraille_dots_3458`

```foundation
fn Keybraille_dots_3458() u32
```

#### `Keybraille_dots_346`

```foundation
fn Keybraille_dots_346() u32
```

#### `Keybraille_dots_3467`

```foundation
fn Keybraille_dots_3467() u32
```

#### `Keybraille_dots_34678`

```foundation
fn Keybraille_dots_34678() u32
```

#### `Keybraille_dots_3468`

```foundation
fn Keybraille_dots_3468() u32
```

#### `Keybraille_dots_347`

```foundation
fn Keybraille_dots_347() u32
```

#### `Keybraille_dots_3478`

```foundation
fn Keybraille_dots_3478() u32
```

#### `Keybraille_dots_348`

```foundation
fn Keybraille_dots_348() u32
```

#### `Keybraille_dots_35`

```foundation
fn Keybraille_dots_35() u32
```

#### `Keybraille_dots_356`

```foundation
fn Keybraille_dots_356() u32
```

#### `Keybraille_dots_3567`

```foundation
fn Keybraille_dots_3567() u32
```

#### `Keybraille_dots_35678`

```foundation
fn Keybraille_dots_35678() u32
```

#### `Keybraille_dots_3568`

```foundation
fn Keybraille_dots_3568() u32
```

#### `Keybraille_dots_357`

```foundation
fn Keybraille_dots_357() u32
```

#### `Keybraille_dots_3578`

```foundation
fn Keybraille_dots_3578() u32
```

#### `Keybraille_dots_358`

```foundation
fn Keybraille_dots_358() u32
```

#### `Keybraille_dots_36`

```foundation
fn Keybraille_dots_36() u32
```

#### `Keybraille_dots_367`

```foundation
fn Keybraille_dots_367() u32
```

#### `Keybraille_dots_3678`

```foundation
fn Keybraille_dots_3678() u32
```

#### `Keybraille_dots_368`

```foundation
fn Keybraille_dots_368() u32
```

#### `Keybraille_dots_37`

```foundation
fn Keybraille_dots_37() u32
```

#### `Keybraille_dots_378`

```foundation
fn Keybraille_dots_378() u32
```

#### `Keybraille_dots_38`

```foundation
fn Keybraille_dots_38() u32
```

#### `Keybraille_dots_4`

```foundation
fn Keybraille_dots_4() u32
```

#### `Keybraille_dots_45`

```foundation
fn Keybraille_dots_45() u32
```

#### `Keybraille_dots_456`

```foundation
fn Keybraille_dots_456() u32
```

#### `Keybraille_dots_4567`

```foundation
fn Keybraille_dots_4567() u32
```

#### `Keybraille_dots_45678`

```foundation
fn Keybraille_dots_45678() u32
```

#### `Keybraille_dots_4568`

```foundation
fn Keybraille_dots_4568() u32
```

#### `Keybraille_dots_457`

```foundation
fn Keybraille_dots_457() u32
```

#### `Keybraille_dots_4578`

```foundation
fn Keybraille_dots_4578() u32
```

#### `Keybraille_dots_458`

```foundation
fn Keybraille_dots_458() u32
```

#### `Keybraille_dots_46`

```foundation
fn Keybraille_dots_46() u32
```

#### `Keybraille_dots_467`

```foundation
fn Keybraille_dots_467() u32
```

#### `Keybraille_dots_4678`

```foundation
fn Keybraille_dots_4678() u32
```

#### `Keybraille_dots_468`

```foundation
fn Keybraille_dots_468() u32
```

#### `Keybraille_dots_47`

```foundation
fn Keybraille_dots_47() u32
```

#### `Keybraille_dots_478`

```foundation
fn Keybraille_dots_478() u32
```

#### `Keybraille_dots_48`

```foundation
fn Keybraille_dots_48() u32
```

#### `Keybraille_dots_5`

```foundation
fn Keybraille_dots_5() u32
```

#### `Keybraille_dots_56`

```foundation
fn Keybraille_dots_56() u32
```

#### `Keybraille_dots_567`

```foundation
fn Keybraille_dots_567() u32
```

#### `Keybraille_dots_5678`

```foundation
fn Keybraille_dots_5678() u32
```

#### `Keybraille_dots_568`

```foundation
fn Keybraille_dots_568() u32
```

#### `Keybraille_dots_57`

```foundation
fn Keybraille_dots_57() u32
```

#### `Keybraille_dots_578`

```foundation
fn Keybraille_dots_578() u32
```

#### `Keybraille_dots_58`

```foundation
fn Keybraille_dots_58() u32
```

#### `Keybraille_dots_6`

```foundation
fn Keybraille_dots_6() u32
```

#### `Keybraille_dots_67`

```foundation
fn Keybraille_dots_67() u32
```

#### `Keybraille_dots_678`

```foundation
fn Keybraille_dots_678() u32
```

#### `Keybraille_dots_68`

```foundation
fn Keybraille_dots_68() u32
```

#### `Keybraille_dots_7`

```foundation
fn Keybraille_dots_7() u32
```

#### `Keybraille_dots_78`

```foundation
fn Keybraille_dots_78() u32
```

#### `Keybraille_dots_8`

```foundation
fn Keybraille_dots_8() u32
```

#### `Keybreve`

```foundation
fn Keybreve() u32
```

#### `Keybrokenbar`

```foundation
fn Keybrokenbar() u32
```

#### `Keyc`

```foundation
fn Keyc() u32
```

#### `Keyc_h`

```foundation
fn Keyc_h() u32
```

#### `Keycabovedot`

```foundation
fn Keycabovedot() u32
```

#### `Keycacute`

```foundation
fn Keycacute() u32
```

#### `Keycareof`

```foundation
fn Keycareof() u32
```

#### `Keycaret`

```foundation
fn Keycaret() u32
```

#### `Keycaron`

```foundation
fn Keycaron() u32
```

#### `Keyccaron`

```foundation
fn Keyccaron() u32
```

#### `Keyccedilla`

```foundation
fn Keyccedilla() u32
```

#### `Keyccircumflex`

```foundation
fn Keyccircumflex() u32
```

#### `Keycedilla`

```foundation
fn Keycedilla() u32
```

#### `Keycent`

```foundation
fn Keycent() u32
```

#### `Keych`

```foundation
fn Keych() u32
```

#### `Keycheckerboard`

```foundation
fn Keycheckerboard() u32
```

#### `Keycheckmark`

```foundation
fn Keycheckmark() u32
```

#### `Keycircle`

```foundation
fn Keycircle() u32
```

#### `Keyclub`

```foundation
fn Keyclub() u32
```

#### `Keycolon`

```foundation
fn Keycolon() u32
```

#### `Keycombining_acute`

```foundation
fn Keycombining_acute() u32
```

#### `Keycombining_belowdot`

```foundation
fn Keycombining_belowdot() u32
```

#### `Keycombining_grave`

```foundation
fn Keycombining_grave() u32
```

#### `Keycombining_hook`

```foundation
fn Keycombining_hook() u32
```

#### `Keycombining_tilde`

```foundation
fn Keycombining_tilde() u32
```

#### `Keycomma`

```foundation
fn Keycomma() u32
```

#### `Keycontainsas`

```foundation
fn Keycontainsas() u32
```

#### `Keycopyright`

```foundation
fn Keycopyright() u32
```

#### `Keycr`

```foundation
fn Keycr() u32
```

#### `Keycrossinglines`

```foundation
fn Keycrossinglines() u32
```

#### `Keycuberoot`

```foundation
fn Keycuberoot() u32
```

#### `Keycurrency`

```foundation
fn Keycurrency() u32
```

#### `Keycursor`

```foundation
fn Keycursor() u32
```

#### `Keyd`

```foundation
fn Keyd() u32
```

#### `Keydabovedot`

```foundation
fn Keydabovedot() u32
```

#### `Keydagger`

```foundation
fn Keydagger() u32
```

#### `Keydcaron`

```foundation
fn Keydcaron() u32
```

#### `Keydead_A`

```foundation
fn Keydead_A() u32
```

#### `Keydead_E`

```foundation
fn Keydead_E() u32
```

#### `Keydead_I`

```foundation
fn Keydead_I() u32
```

#### `Keydead_O`

```foundation
fn Keydead_O() u32
```

#### `Keydead_SCHWA`

```foundation
fn Keydead_SCHWA() u32
```

#### `Keydead_U`

```foundation
fn Keydead_U() u32
```

#### `Keydead_a`

```foundation
fn Keydead_a() u32
```

#### `Keydead_abovecomma`

```foundation
fn Keydead_abovecomma() u32
```

#### `Keydead_abovedot`

```foundation
fn Keydead_abovedot() u32
```

#### `Keydead_abovereversedcomma`

```foundation
fn Keydead_abovereversedcomma() u32
```

#### `Keydead_abovering`

```foundation
fn Keydead_abovering() u32
```

#### `Keydead_aboveverticalline`

```foundation
fn Keydead_aboveverticalline() u32
```

#### `Keydead_acute`

```foundation
fn Keydead_acute() u32
```

#### `Keydead_belowbreve`

```foundation
fn Keydead_belowbreve() u32
```

#### `Keydead_belowcircumflex`

```foundation
fn Keydead_belowcircumflex() u32
```

#### `Keydead_belowcomma`

```foundation
fn Keydead_belowcomma() u32
```

#### `Keydead_belowdiaeresis`

```foundation
fn Keydead_belowdiaeresis() u32
```

#### `Keydead_belowdot`

```foundation
fn Keydead_belowdot() u32
```

#### `Keydead_belowmacron`

```foundation
fn Keydead_belowmacron() u32
```

#### `Keydead_belowring`

```foundation
fn Keydead_belowring() u32
```

#### `Keydead_belowtilde`

```foundation
fn Keydead_belowtilde() u32
```

#### `Keydead_belowverticalline`

```foundation
fn Keydead_belowverticalline() u32
```

#### `Keydead_breve`

```foundation
fn Keydead_breve() u32
```

#### `Keydead_capital_schwa`

```foundation
fn Keydead_capital_schwa() u32
```

#### `Keydead_caron`

```foundation
fn Keydead_caron() u32
```

#### `Keydead_cedilla`

```foundation
fn Keydead_cedilla() u32
```

#### `Keydead_circumflex`

```foundation
fn Keydead_circumflex() u32
```

#### `Keydead_currency`

```foundation
fn Keydead_currency() u32
```

#### `Keydead_dasia`

```foundation
fn Keydead_dasia() u32
```

#### `Keydead_diaeresis`

```foundation
fn Keydead_diaeresis() u32
```

#### `Keydead_doubleacute`

```foundation
fn Keydead_doubleacute() u32
```

#### `Keydead_doublegrave`

```foundation
fn Keydead_doublegrave() u32
```

#### `Keydead_e`

```foundation
fn Keydead_e() u32
```

#### `Keydead_grave`

```foundation
fn Keydead_grave() u32
```

#### `Keydead_greek`

```foundation
fn Keydead_greek() u32
```

#### `Keydead_hamza`

```foundation
fn Keydead_hamza() u32
```

#### `Keydead_hook`

```foundation
fn Keydead_hook() u32
```

#### `Keydead_horn`

```foundation
fn Keydead_horn() u32
```

#### `Keydead_i`

```foundation
fn Keydead_i() u32
```

#### `Keydead_invertedbreve`

```foundation
fn Keydead_invertedbreve() u32
```

#### `Keydead_iota`

```foundation
fn Keydead_iota() u32
```

#### `Keydead_longsolidusoverlay`

```foundation
fn Keydead_longsolidusoverlay() u32
```

#### `Keydead_lowline`

```foundation
fn Keydead_lowline() u32
```

#### `Keydead_macron`

```foundation
fn Keydead_macron() u32
```

#### `Keydead_o`

```foundation
fn Keydead_o() u32
```

#### `Keydead_ogonek`

```foundation
fn Keydead_ogonek() u32
```

#### `Keydead_perispomeni`

```foundation
fn Keydead_perispomeni() u32
```

#### `Keydead_psili`

```foundation
fn Keydead_psili() u32
```

#### `Keydead_schwa`

```foundation
fn Keydead_schwa() u32
```

#### `Keydead_semivoiced_sound`

```foundation
fn Keydead_semivoiced_sound() u32
```

#### `Keydead_small_schwa`

```foundation
fn Keydead_small_schwa() u32
```

#### `Keydead_stroke`

```foundation
fn Keydead_stroke() u32
```

#### `Keydead_tilde`

```foundation
fn Keydead_tilde() u32
```

#### `Keydead_u`

```foundation
fn Keydead_u() u32
```

#### `Keydead_voiced_sound`

```foundation
fn Keydead_voiced_sound() u32
```

#### `Keydecimalpoint`

```foundation
fn Keydecimalpoint() u32
```

#### `Keydegree`

```foundation
fn Keydegree() u32
```

#### `Keydiaeresis`

```foundation
fn Keydiaeresis() u32
```

#### `Keydiamond`

```foundation
fn Keydiamond() u32
```

#### `Keydigitspace`

```foundation
fn Keydigitspace() u32
```

#### `Keydintegral`

```foundation
fn Keydintegral() u32
```

#### `Keydivision`

```foundation
fn Keydivision() u32
```

#### `Keydollar`

```foundation
fn Keydollar() u32
```

#### `Keydoubbaselinedot`

```foundation
fn Keydoubbaselinedot() u32
```

#### `Keydoubleacute`

```foundation
fn Keydoubleacute() u32
```

#### `Keydoubledagger`

```foundation
fn Keydoubledagger() u32
```

#### `Keydoublelowquotemark`

```foundation
fn Keydoublelowquotemark() u32
```

#### `Keydownarrow`

```foundation
fn Keydownarrow() u32
```

#### `Keydowncaret`

```foundation
fn Keydowncaret() u32
```

#### `Keydownshoe`

```foundation
fn Keydownshoe() u32
```

#### `Keydownstile`

```foundation
fn Keydownstile() u32
```

#### `Keydowntack`

```foundation
fn Keydowntack() u32
```

#### `Keydstroke`

```foundation
fn Keydstroke() u32
```

#### `Keye`

```foundation
fn Keye() u32
```

#### `Keyeabovedot`

```foundation
fn Keyeabovedot() u32
```

#### `Keyeacute`

```foundation
fn Keyeacute() u32
```

#### `Keyebelowdot`

```foundation
fn Keyebelowdot() u32
```

#### `Keyecaron`

```foundation
fn Keyecaron() u32
```

#### `Keyecircumflex`

```foundation
fn Keyecircumflex() u32
```

#### `Keyecircumflexacute`

```foundation
fn Keyecircumflexacute() u32
```

#### `Keyecircumflexbelowdot`

```foundation
fn Keyecircumflexbelowdot() u32
```

#### `Keyecircumflexgrave`

```foundation
fn Keyecircumflexgrave() u32
```

#### `Keyecircumflexhook`

```foundation
fn Keyecircumflexhook() u32
```

#### `Keyecircumflextilde`

```foundation
fn Keyecircumflextilde() u32
```

#### `Keyediaeresis`

```foundation
fn Keyediaeresis() u32
```

#### `Keyegrave`

```foundation
fn Keyegrave() u32
```

#### `Keyehook`

```foundation
fn Keyehook() u32
```

#### `Keyeightsubscript`

```foundation
fn Keyeightsubscript() u32
```

#### `Keyeightsuperior`

```foundation
fn Keyeightsuperior() u32
```

#### `Keyelementof`

```foundation
fn Keyelementof() u32
```

#### `Keyellipsis`

```foundation
fn Keyellipsis() u32
```

#### `Keyem3space`

```foundation
fn Keyem3space() u32
```

#### `Keyem4space`

```foundation
fn Keyem4space() u32
```

#### `Keyemacron`

```foundation
fn Keyemacron() u32
```

#### `Keyemdash`

```foundation
fn Keyemdash() u32
```

#### `Keyemfilledcircle`

```foundation
fn Keyemfilledcircle() u32
```

#### `Keyemfilledrect`

```foundation
fn Keyemfilledrect() u32
```

#### `Keyemopencircle`

```foundation
fn Keyemopencircle() u32
```

#### `Keyemopenrectangle`

```foundation
fn Keyemopenrectangle() u32
```

#### `Keyemptyset`

```foundation
fn Keyemptyset() u32
```

#### `Keyemspace`

```foundation
fn Keyemspace() u32
```

#### `Keyendash`

```foundation
fn Keyendash() u32
```

#### `Keyenfilledcircbullet`

```foundation
fn Keyenfilledcircbullet() u32
```

#### `Keyenfilledsqbullet`

```foundation
fn Keyenfilledsqbullet() u32
```

#### `Keyeng`

```foundation
fn Keyeng() u32
```

#### `Keyenopencircbullet`

```foundation
fn Keyenopencircbullet() u32
```

#### `Keyenopensquarebullet`

```foundation
fn Keyenopensquarebullet() u32
```

#### `Keyenspace`

```foundation
fn Keyenspace() u32
```

#### `Keyeogonek`

```foundation
fn Keyeogonek() u32
```

#### `Keyequal`

```foundation
fn Keyequal() u32
```

#### `Keyeth`

```foundation
fn Keyeth() u32
```

#### `Keyetilde`

```foundation
fn Keyetilde() u32
```

#### `Keyexclam`

```foundation
fn Keyexclam() u32
```

#### `Keyexclamdown`

```foundation
fn Keyexclamdown() u32
```

#### `Keyezh`

```foundation
fn Keyezh() u32
```

#### `Keyf`

```foundation
fn Keyf() u32
```

#### `Keyfabovedot`

```foundation
fn Keyfabovedot() u32
```

#### `Keyfemalesymbol`

```foundation
fn Keyfemalesymbol() u32
```

#### `Keyff`

```foundation
fn Keyff() u32
```

#### `Keyfigdash`

```foundation
fn Keyfigdash() u32
```

#### `Keyfilledlefttribullet`

```foundation
fn Keyfilledlefttribullet() u32
```

#### `Keyfilledrectbullet`

```foundation
fn Keyfilledrectbullet() u32
```

#### `Keyfilledrighttribullet`

```foundation
fn Keyfilledrighttribullet() u32
```

#### `Keyfilledtribulletdown`

```foundation
fn Keyfilledtribulletdown() u32
```

#### `Keyfilledtribulletup`

```foundation
fn Keyfilledtribulletup() u32
```

#### `Keyfiveeighths`

```foundation
fn Keyfiveeighths() u32
```

#### `Keyfivesixths`

```foundation
fn Keyfivesixths() u32
```

#### `Keyfivesubscript`

```foundation
fn Keyfivesubscript() u32
```

#### `Keyfivesuperior`

```foundation
fn Keyfivesuperior() u32
```

#### `Keyfourfifths`

```foundation
fn Keyfourfifths() u32
```

#### `Keyfoursubscript`

```foundation
fn Keyfoursubscript() u32
```

#### `Keyfoursuperior`

```foundation
fn Keyfoursuperior() u32
```

#### `Keyfourthroot`

```foundation
fn Keyfourthroot() u32
```

#### `Keyfunction`

```foundation
fn Keyfunction() u32
```

#### `Keyg`

```foundation
fn Keyg() u32
```

#### `Keygabovedot`

```foundation
fn Keygabovedot() u32
```

#### `Keygbreve`

```foundation
fn Keygbreve() u32
```

#### `Keygcaron`

```foundation
fn Keygcaron() u32
```

#### `Keygcedilla`

```foundation
fn Keygcedilla() u32
```

#### `Keygcircumflex`

```foundation
fn Keygcircumflex() u32
```

#### `Keygrave`

```foundation
fn Keygrave() u32
```

#### `Keygreater`

```foundation
fn Keygreater() u32
```

#### `Keygreaterthanequal`

```foundation
fn Keygreaterthanequal() u32
```

#### `Keyguillemetleft`

```foundation
fn Keyguillemetleft() u32
```

#### `Keyguillemetright`

```foundation
fn Keyguillemetright() u32
```

#### `Keyguillemotleft`

```foundation
fn Keyguillemotleft() u32
```

#### `Keyguillemotright`

```foundation
fn Keyguillemotright() u32
```

#### `Keyh`

```foundation
fn Keyh() u32
```

#### `Keyhairspace`

```foundation
fn Keyhairspace() u32
```

#### `Keyhcircumflex`

```foundation
fn Keyhcircumflex() u32
```

#### `Keyheart`

```foundation
fn Keyheart() u32
```

#### `Keyhebrew_aleph`

```foundation
fn Keyhebrew_aleph() u32
```

#### `Keyhebrew_ayin`

```foundation
fn Keyhebrew_ayin() u32
```

#### `Keyhebrew_bet`

```foundation
fn Keyhebrew_bet() u32
```

#### `Keyhebrew_beth`

```foundation
fn Keyhebrew_beth() u32
```

#### `Keyhebrew_chet`

```foundation
fn Keyhebrew_chet() u32
```

#### `Keyhebrew_dalet`

```foundation
fn Keyhebrew_dalet() u32
```

#### `Keyhebrew_daleth`

```foundation
fn Keyhebrew_daleth() u32
```

#### `Keyhebrew_doublelowline`

```foundation
fn Keyhebrew_doublelowline() u32
```

#### `Keyhebrew_finalkaph`

```foundation
fn Keyhebrew_finalkaph() u32
```

#### `Keyhebrew_finalmem`

```foundation
fn Keyhebrew_finalmem() u32
```

#### `Keyhebrew_finalnun`

```foundation
fn Keyhebrew_finalnun() u32
```

#### `Keyhebrew_finalpe`

```foundation
fn Keyhebrew_finalpe() u32
```

#### `Keyhebrew_finalzade`

```foundation
fn Keyhebrew_finalzade() u32
```

#### `Keyhebrew_finalzadi`

```foundation
fn Keyhebrew_finalzadi() u32
```

#### `Keyhebrew_gimel`

```foundation
fn Keyhebrew_gimel() u32
```

#### `Keyhebrew_gimmel`

```foundation
fn Keyhebrew_gimmel() u32
```

#### `Keyhebrew_he`

```foundation
fn Keyhebrew_he() u32
```

#### `Keyhebrew_het`

```foundation
fn Keyhebrew_het() u32
```

#### `Keyhebrew_kaph`

```foundation
fn Keyhebrew_kaph() u32
```

#### `Keyhebrew_kuf`

```foundation
fn Keyhebrew_kuf() u32
```

#### `Keyhebrew_lamed`

```foundation
fn Keyhebrew_lamed() u32
```

#### `Keyhebrew_mem`

```foundation
fn Keyhebrew_mem() u32
```

#### `Keyhebrew_nun`

```foundation
fn Keyhebrew_nun() u32
```

#### `Keyhebrew_pe`

```foundation
fn Keyhebrew_pe() u32
```

#### `Keyhebrew_qoph`

```foundation
fn Keyhebrew_qoph() u32
```

#### `Keyhebrew_resh`

```foundation
fn Keyhebrew_resh() u32
```

#### `Keyhebrew_samech`

```foundation
fn Keyhebrew_samech() u32
```

#### `Keyhebrew_samekh`

```foundation
fn Keyhebrew_samekh() u32
```

#### `Keyhebrew_shin`

```foundation
fn Keyhebrew_shin() u32
```

#### `Keyhebrew_taf`

```foundation
fn Keyhebrew_taf() u32
```

#### `Keyhebrew_taw`

```foundation
fn Keyhebrew_taw() u32
```

#### `Keyhebrew_tet`

```foundation
fn Keyhebrew_tet() u32
```

#### `Keyhebrew_teth`

```foundation
fn Keyhebrew_teth() u32
```

#### `Keyhebrew_waw`

```foundation
fn Keyhebrew_waw() u32
```

#### `Keyhebrew_yod`

```foundation
fn Keyhebrew_yod() u32
```

#### `Keyhebrew_zade`

```foundation
fn Keyhebrew_zade() u32
```

#### `Keyhebrew_zadi`

```foundation
fn Keyhebrew_zadi() u32
```

#### `Keyhebrew_zain`

```foundation
fn Keyhebrew_zain() u32
```

#### `Keyhebrew_zayin`

```foundation
fn Keyhebrew_zayin() u32
```

#### `Keyhexagram`

```foundation
fn Keyhexagram() u32
```

#### `Keyhorizconnector`

```foundation
fn Keyhorizconnector() u32
```

#### `Keyhorizlinescan1`

```foundation
fn Keyhorizlinescan1() u32
```

#### `Keyhorizlinescan3`

```foundation
fn Keyhorizlinescan3() u32
```

#### `Keyhorizlinescan5`

```foundation
fn Keyhorizlinescan5() u32
```

#### `Keyhorizlinescan7`

```foundation
fn Keyhorizlinescan7() u32
```

#### `Keyhorizlinescan9`

```foundation
fn Keyhorizlinescan9() u32
```

#### `Keyhstroke`

```foundation
fn Keyhstroke() u32
```

#### `Keyht`

```foundation
fn Keyht() u32
```

#### `Keyhyphen`

```foundation
fn Keyhyphen() u32
```

#### `Keyi`

```foundation
fn Keyi() u32
```

#### `KeyiTouch`

```foundation
fn KeyiTouch() u32
```

#### `Keyiacute`

```foundation
fn Keyiacute() u32
```

#### `Keyibelowdot`

```foundation
fn Keyibelowdot() u32
```

#### `Keyibreve`

```foundation
fn Keyibreve() u32
```

#### `Keyicircumflex`

```foundation
fn Keyicircumflex() u32
```

#### `Keyidentical`

```foundation
fn Keyidentical() u32
```

#### `Keyidiaeresis`

```foundation
fn Keyidiaeresis() u32
```

#### `Keyidotless`

```foundation
fn Keyidotless() u32
```

#### `Keyifonlyif`

```foundation
fn Keyifonlyif() u32
```

#### `Keyigrave`

```foundation
fn Keyigrave() u32
```

#### `Keyihook`

```foundation
fn Keyihook() u32
```

#### `Keyimacron`

```foundation
fn Keyimacron() u32
```

#### `Keyimplies`

```foundation
fn Keyimplies() u32
```

#### `Keyincludedin`

```foundation
fn Keyincludedin() u32
```

#### `Keyincludes`

```foundation
fn Keyincludes() u32
```

#### `Keyinfinity`

```foundation
fn Keyinfinity() u32
```

#### `Keyintegral`

```foundation
fn Keyintegral() u32
```

#### `Keyintersection`

```foundation
fn Keyintersection() u32
```

#### `Keyiogonek`

```foundation
fn Keyiogonek() u32
```

#### `Keyitilde`

```foundation
fn Keyitilde() u32
```

#### `Keyj`

```foundation
fn Keyj() u32
```

#### `Keyjcircumflex`

```foundation
fn Keyjcircumflex() u32
```

#### `Keyjot`

```foundation
fn Keyjot() u32
```

#### `Keyk`

```foundation
fn Keyk() u32
```

#### `Keykana_A`

```foundation
fn Keykana_A() u32
```

#### `Keykana_CHI`

```foundation
fn Keykana_CHI() u32
```

#### `Keykana_E`

```foundation
fn Keykana_E() u32
```

#### `Keykana_FU`

```foundation
fn Keykana_FU() u32
```

#### `Keykana_HA`

```foundation
fn Keykana_HA() u32
```

#### `Keykana_HE`

```foundation
fn Keykana_HE() u32
```

#### `Keykana_HI`

```foundation
fn Keykana_HI() u32
```

#### `Keykana_HO`

```foundation
fn Keykana_HO() u32
```

#### `Keykana_HU`

```foundation
fn Keykana_HU() u32
```

#### `Keykana_I`

```foundation
fn Keykana_I() u32
```

#### `Keykana_KA`

```foundation
fn Keykana_KA() u32
```

#### `Keykana_KE`

```foundation
fn Keykana_KE() u32
```

#### `Keykana_KI`

```foundation
fn Keykana_KI() u32
```

#### `Keykana_KO`

```foundation
fn Keykana_KO() u32
```

#### `Keykana_KU`

```foundation
fn Keykana_KU() u32
```

#### `Keykana_MA`

```foundation
fn Keykana_MA() u32
```

#### `Keykana_ME`

```foundation
fn Keykana_ME() u32
```

#### `Keykana_MI`

```foundation
fn Keykana_MI() u32
```

#### `Keykana_MO`

```foundation
fn Keykana_MO() u32
```

#### `Keykana_MU`

```foundation
fn Keykana_MU() u32
```

#### `Keykana_N`

```foundation
fn Keykana_N() u32
```

#### `Keykana_NA`

```foundation
fn Keykana_NA() u32
```

#### `Keykana_NE`

```foundation
fn Keykana_NE() u32
```

#### `Keykana_NI`

```foundation
fn Keykana_NI() u32
```

#### `Keykana_NO`

```foundation
fn Keykana_NO() u32
```

#### `Keykana_NU`

```foundation
fn Keykana_NU() u32
```

#### `Keykana_O`

```foundation
fn Keykana_O() u32
```

#### `Keykana_RA`

```foundation
fn Keykana_RA() u32
```

#### `Keykana_RE`

```foundation
fn Keykana_RE() u32
```

#### `Keykana_RI`

```foundation
fn Keykana_RI() u32
```

#### `Keykana_RO`

```foundation
fn Keykana_RO() u32
```

#### `Keykana_RU`

```foundation
fn Keykana_RU() u32
```

#### `Keykana_SA`

```foundation
fn Keykana_SA() u32
```

#### `Keykana_SE`

```foundation
fn Keykana_SE() u32
```

#### `Keykana_SHI`

```foundation
fn Keykana_SHI() u32
```

#### `Keykana_SO`

```foundation
fn Keykana_SO() u32
```

#### `Keykana_SU`

```foundation
fn Keykana_SU() u32
```

#### `Keykana_TA`

```foundation
fn Keykana_TA() u32
```

#### `Keykana_TE`

```foundation
fn Keykana_TE() u32
```

#### `Keykana_TI`

```foundation
fn Keykana_TI() u32
```

#### `Keykana_TO`

```foundation
fn Keykana_TO() u32
```

#### `Keykana_TSU`

```foundation
fn Keykana_TSU() u32
```

#### `Keykana_TU`

```foundation
fn Keykana_TU() u32
```

#### `Keykana_U`

```foundation
fn Keykana_U() u32
```

#### `Keykana_WA`

```foundation
fn Keykana_WA() u32
```

#### `Keykana_WO`

```foundation
fn Keykana_WO() u32
```

#### `Keykana_YA`

```foundation
fn Keykana_YA() u32
```

#### `Keykana_YO`

```foundation
fn Keykana_YO() u32
```

#### `Keykana_YU`

```foundation
fn Keykana_YU() u32
```

#### `Keykana_a`

```foundation
fn Keykana_a() u32
```

#### `Keykana_closingbracket`

```foundation
fn Keykana_closingbracket() u32
```

#### `Keykana_comma`

```foundation
fn Keykana_comma() u32
```

#### `Keykana_conjunctive`

```foundation
fn Keykana_conjunctive() u32
```

#### `Keykana_e`

```foundation
fn Keykana_e() u32
```

#### `Keykana_fullstop`

```foundation
fn Keykana_fullstop() u32
```

#### `Keykana_i`

```foundation
fn Keykana_i() u32
```

#### `Keykana_middledot`

```foundation
fn Keykana_middledot() u32
```

#### `Keykana_o`

```foundation
fn Keykana_o() u32
```

#### `Keykana_openingbracket`

```foundation
fn Keykana_openingbracket() u32
```

#### `Keykana_switch`

```foundation
fn Keykana_switch() u32
```

#### `Keykana_tsu`

```foundation
fn Keykana_tsu() u32
```

#### `Keykana_tu`

```foundation
fn Keykana_tu() u32
```

#### `Keykana_u`

```foundation
fn Keykana_u() u32
```

#### `Keykana_ya`

```foundation
fn Keykana_ya() u32
```

#### `Keykana_yo`

```foundation
fn Keykana_yo() u32
```

#### `Keykana_yu`

```foundation
fn Keykana_yu() u32
```

#### `Keykappa`

```foundation
fn Keykappa() u32
```

#### `Keykcedilla`

```foundation
fn Keykcedilla() u32
```

#### `Keykra`

```foundation
fn Keykra() u32
```

#### `Keyl`

```foundation
fn Keyl() u32
```

#### `Keylacute`

```foundation
fn Keylacute() u32
```

#### `Keylatincross`

```foundation
fn Keylatincross() u32
```

#### `Keylbelowdot`

```foundation
fn Keylbelowdot() u32
```

#### `Keylcaron`

```foundation
fn Keylcaron() u32
```

#### `Keylcedilla`

```foundation
fn Keylcedilla() u32
```

#### `Keyleftanglebracket`

```foundation
fn Keyleftanglebracket() u32
```

#### `Keyleftarrow`

```foundation
fn Keyleftarrow() u32
```

#### `Keyleftcaret`

```foundation
fn Keyleftcaret() u32
```

#### `Keyleftdoublequotemark`

```foundation
fn Keyleftdoublequotemark() u32
```

#### `Keyleftmiddlecurlybrace`

```foundation
fn Keyleftmiddlecurlybrace() u32
```

#### `Keyleftopentriangle`

```foundation
fn Keyleftopentriangle() u32
```

#### `Keyleftpointer`

```foundation
fn Keyleftpointer() u32
```

#### `Keyleftradical`

```foundation
fn Keyleftradical() u32
```

#### `Keyleftshoe`

```foundation
fn Keyleftshoe() u32
```

#### `Keyleftsinglequotemark`

```foundation
fn Keyleftsinglequotemark() u32
```

#### `Keyleftt`

```foundation
fn Keyleftt() u32
```

#### `Keylefttack`

```foundation
fn Keylefttack() u32
```

#### `Keyless`

```foundation
fn Keyless() u32
```

#### `Keylessthanequal`

```foundation
fn Keylessthanequal() u32
```

#### `Keylf`

```foundation
fn Keylf() u32
```

#### `Keylogicaland`

```foundation
fn Keylogicaland() u32
```

#### `Keylogicalor`

```foundation
fn Keylogicalor() u32
```

#### `Keylowleftcorner`

```foundation
fn Keylowleftcorner() u32
```

#### `Keylowrightcorner`

```foundation
fn Keylowrightcorner() u32
```

#### `Keylstroke`

```foundation
fn Keylstroke() u32
```

#### `Keym`

```foundation
fn Keym() u32
```

#### `Keymabovedot`

```foundation
fn Keymabovedot() u32
```

#### `Keymacron`

```foundation
fn Keymacron() u32
```

#### `Keymalesymbol`

```foundation
fn Keymalesymbol() u32
```

#### `Keymaltesecross`

```foundation
fn Keymaltesecross() u32
```

#### `Keymarker`

```foundation
fn Keymarker() u32
```

#### `Keymasculine`

```foundation
fn Keymasculine() u32
```

#### `Keyminus`

```foundation
fn Keyminus() u32
```

#### `Keyminutes`

```foundation
fn Keyminutes() u32
```

#### `Keymu`

```foundation
fn Keymu() u32
```

#### `Keymultiply`

```foundation
fn Keymultiply() u32
```

#### `Keymusicalflat`

```foundation
fn Keymusicalflat() u32
```

#### `Keymusicalsharp`

```foundation
fn Keymusicalsharp() u32
```

#### `Keyn`

```foundation
fn Keyn() u32
```

#### `Keynabla`

```foundation
fn Keynabla() u32
```

#### `Keynacute`

```foundation
fn Keynacute() u32
```

#### `Keyncaron`

```foundation
fn Keyncaron() u32
```

#### `Keyncedilla`

```foundation
fn Keyncedilla() u32
```

#### `Keyninesubscript`

```foundation
fn Keyninesubscript() u32
```

#### `Keyninesuperior`

```foundation
fn Keyninesuperior() u32
```

#### `Keynl`

```foundation
fn Keynl() u32
```

#### `Keynobreakspace`

```foundation
fn Keynobreakspace() u32
```

#### `Keynotapproxeq`

```foundation
fn Keynotapproxeq() u32
```

#### `Keynotelementof`

```foundation
fn Keynotelementof() u32
```

#### `Keynotequal`

```foundation
fn Keynotequal() u32
```

#### `Keynotidentical`

```foundation
fn Keynotidentical() u32
```

#### `Keynotsign`

```foundation
fn Keynotsign() u32
```

#### `Keyntilde`

```foundation
fn Keyntilde() u32
```

#### `Keynumbersign`

```foundation
fn Keynumbersign() u32
```

#### `Keynumerosign`

```foundation
fn Keynumerosign() u32
```

#### `Keyo`

```foundation
fn Keyo() u32
```

#### `Keyoacute`

```foundation
fn Keyoacute() u32
```

#### `Keyobarred`

```foundation
fn Keyobarred() u32
```

#### `Keyobelowdot`

```foundation
fn Keyobelowdot() u32
```

#### `Keyocaron`

```foundation
fn Keyocaron() u32
```

#### `Keyocircumflex`

```foundation
fn Keyocircumflex() u32
```

#### `Keyocircumflexacute`

```foundation
fn Keyocircumflexacute() u32
```

#### `Keyocircumflexbelowdot`

```foundation
fn Keyocircumflexbelowdot() u32
```

#### `Keyocircumflexgrave`

```foundation
fn Keyocircumflexgrave() u32
```

#### `Keyocircumflexhook`

```foundation
fn Keyocircumflexhook() u32
```

#### `Keyocircumflextilde`

```foundation
fn Keyocircumflextilde() u32
```

#### `Keyodiaeresis`

```foundation
fn Keyodiaeresis() u32
```

#### `Keyodoubleacute`

```foundation
fn Keyodoubleacute() u32
```

#### `Keyoe`

```foundation
fn Keyoe() u32
```

#### `Keyogonek`

```foundation
fn Keyogonek() u32
```

#### `Keyograve`

```foundation
fn Keyograve() u32
```

#### `Keyohook`

```foundation
fn Keyohook() u32
```

#### `Keyohorn`

```foundation
fn Keyohorn() u32
```

#### `Keyohornacute`

```foundation
fn Keyohornacute() u32
```

#### `Keyohornbelowdot`

```foundation
fn Keyohornbelowdot() u32
```

#### `Keyohorngrave`

```foundation
fn Keyohorngrave() u32
```

#### `Keyohornhook`

```foundation
fn Keyohornhook() u32
```

#### `Keyohorntilde`

```foundation
fn Keyohorntilde() u32
```

#### `Keyomacron`

```foundation
fn Keyomacron() u32
```

#### `Keyoneeighth`

```foundation
fn Keyoneeighth() u32
```

#### `Keyonefifth`

```foundation
fn Keyonefifth() u32
```

#### `Keyonehalf`

```foundation
fn Keyonehalf() u32
```

#### `Keyonequarter`

```foundation
fn Keyonequarter() u32
```

#### `Keyonesixth`

```foundation
fn Keyonesixth() u32
```

#### `Keyonesubscript`

```foundation
fn Keyonesubscript() u32
```

#### `Keyonesuperior`

```foundation
fn Keyonesuperior() u32
```

#### `Keyonethird`

```foundation
fn Keyonethird() u32
```

#### `Keyooblique`

```foundation
fn Keyooblique() u32
```

#### `Keyopenrectbullet`

```foundation
fn Keyopenrectbullet() u32
```

#### `Keyopenstar`

```foundation
fn Keyopenstar() u32
```

#### `Keyopentribulletdown`

```foundation
fn Keyopentribulletdown() u32
```

#### `Keyopentribulletup`

```foundation
fn Keyopentribulletup() u32
```

#### `Keyordfeminine`

```foundation
fn Keyordfeminine() u32
```

#### `Keyordmasculine`

```foundation
fn Keyordmasculine() u32
```

#### `Keyoslash`

```foundation
fn Keyoslash() u32
```

#### `Keyotilde`

```foundation
fn Keyotilde() u32
```

#### `Keyoverbar`

```foundation
fn Keyoverbar() u32
```

#### `Keyoverline`

```foundation
fn Keyoverline() u32
```

#### `Keyp`

```foundation
fn Keyp() u32
```

#### `Keypabovedot`

```foundation
fn Keypabovedot() u32
```

#### `Keyparagraph`

```foundation
fn Keyparagraph() u32
```

#### `Keyparenleft`

```foundation
fn Keyparenleft() u32
```

#### `Keyparenright`

```foundation
fn Keyparenright() u32
```

#### `Keypartdifferential`

```foundation
fn Keypartdifferential() u32
```

#### `Keypartialderivative`

```foundation
fn Keypartialderivative() u32
```

#### `Keypercent`

```foundation
fn Keypercent() u32
```

#### `Keyperiod`

```foundation
fn Keyperiod() u32
```

#### `Keyperiodcentered`

```foundation
fn Keyperiodcentered() u32
```

#### `Keypermille`

```foundation
fn Keypermille() u32
```

#### `Keyphonographcopyright`

```foundation
fn Keyphonographcopyright() u32
```

#### `Keyplus`

```foundation
fn Keyplus() u32
```

#### `Keyplusminus`

```foundation
fn Keyplusminus() u32
```

#### `Keyprescription`

```foundation
fn Keyprescription() u32
```

#### `Keyprolongedsound`

```foundation
fn Keyprolongedsound() u32
```

#### `Keypunctspace`

```foundation
fn Keypunctspace() u32
```

#### `Keyq`

```foundation
fn Keyq() u32
```

#### `Keyquad`

```foundation
fn Keyquad() u32
```

#### `Keyquestion`

```foundation
fn Keyquestion() u32
```

#### `Keyquestiondown`

```foundation
fn Keyquestiondown() u32
```

#### `Keyquotedbl`

```foundation
fn Keyquotedbl() u32
```

#### `Keyquoteleft`

```foundation
fn Keyquoteleft() u32
```

#### `Keyquoteright`

```foundation
fn Keyquoteright() u32
```

#### `Keyr`

```foundation
fn Keyr() u32
```

#### `Keyracute`

```foundation
fn Keyracute() u32
```

#### `Keyradical`

```foundation
fn Keyradical() u32
```

#### `Keyrcaron`

```foundation
fn Keyrcaron() u32
```

#### `Keyrcedilla`

```foundation
fn Keyrcedilla() u32
```

#### `Keyregistered`

```foundation
fn Keyregistered() u32
```

#### `Keyrightanglebracket`

```foundation
fn Keyrightanglebracket() u32
```

#### `Keyrightarrow`

```foundation
fn Keyrightarrow() u32
```

#### `Keyrightcaret`

```foundation
fn Keyrightcaret() u32
```

#### `Keyrightdoublequotemark`

```foundation
fn Keyrightdoublequotemark() u32
```

#### `Keyrightmiddlecurlybrace`

```foundation
fn Keyrightmiddlecurlybrace() u32
```

#### `Keyrightmiddlesummation`

```foundation
fn Keyrightmiddlesummation() u32
```

#### `Keyrightopentriangle`

```foundation
fn Keyrightopentriangle() u32
```

#### `Keyrightpointer`

```foundation
fn Keyrightpointer() u32
```

#### `Keyrightshoe`

```foundation
fn Keyrightshoe() u32
```

#### `Keyrightsinglequotemark`

```foundation
fn Keyrightsinglequotemark() u32
```

#### `Keyrightt`

```foundation
fn Keyrightt() u32
```

#### `Keyrighttack`

```foundation
fn Keyrighttack() u32
```

#### `Keys`

```foundation
fn Keys() u32
```

#### `Keysabovedot`

```foundation
fn Keysabovedot() u32
```

#### `Keysacute`

```foundation
fn Keysacute() u32
```

#### `Keyscaron`

```foundation
fn Keyscaron() u32
```

#### `Keyscedilla`

```foundation
fn Keyscedilla() u32
```

#### `Keyschwa`

```foundation
fn Keyschwa() u32
```

#### `Keyscircumflex`

```foundation
fn Keyscircumflex() u32
```

#### `Keyscript_switch`

```foundation
fn Keyscript_switch() u32
```

#### `Keyseconds`

```foundation
fn Keyseconds() u32
```

#### `Keysection`

```foundation
fn Keysection() u32
```

#### `Keysemicolon`

```foundation
fn Keysemicolon() u32
```

#### `Keysemivoicedsound`

```foundation
fn Keysemivoicedsound() u32
```

#### `Keyseveneighths`

```foundation
fn Keyseveneighths() u32
```

#### `Keysevensubscript`

```foundation
fn Keysevensubscript() u32
```

#### `Keysevensuperior`

```foundation
fn Keysevensuperior() u32
```

#### `Keysignaturemark`

```foundation
fn Keysignaturemark() u32
```

#### `Keysignifblank`

```foundation
fn Keysignifblank() u32
```

#### `Keysimilarequal`

```foundation
fn Keysimilarequal() u32
```

#### `Keysinglelowquotemark`

```foundation
fn Keysinglelowquotemark() u32
```

#### `Keysixsubscript`

```foundation
fn Keysixsubscript() u32
```

#### `Keysixsuperior`

```foundation
fn Keysixsuperior() u32
```

#### `Keyslash`

```foundation
fn Keyslash() u32
```

#### `Keysoliddiamond`

```foundation
fn Keysoliddiamond() u32
```

#### `Keyspace`

```foundation
fn Keyspace() u32
```

#### `Keysquareroot`

```foundation
fn Keysquareroot() u32
```

#### `Keyssharp`

```foundation
fn Keyssharp() u32
```

#### `Keysterling`

```foundation
fn Keysterling() u32
```

#### `Keystricteq`

```foundation
fn Keystricteq() u32
```

#### `Keyt`

```foundation
fn Keyt() u32
```

#### `Keytabovedot`

```foundation
fn Keytabovedot() u32
```

#### `Keytcaron`

```foundation
fn Keytcaron() u32
```

#### `Keytcedilla`

```foundation
fn Keytcedilla() u32
```

#### `Keytelephone`

```foundation
fn Keytelephone() u32
```

#### `Keytelephonerecorder`

```foundation
fn Keytelephonerecorder() u32
```

#### `Keytherefore`

```foundation
fn Keytherefore() u32
```

#### `Keythinspace`

```foundation
fn Keythinspace() u32
```

#### `Keythorn`

```foundation
fn Keythorn() u32
```

#### `Keythreeeighths`

```foundation
fn Keythreeeighths() u32
```

#### `Keythreefifths`

```foundation
fn Keythreefifths() u32
```

#### `Keythreequarters`

```foundation
fn Keythreequarters() u32
```

#### `Keythreesubscript`

```foundation
fn Keythreesubscript() u32
```

#### `Keythreesuperior`

```foundation
fn Keythreesuperior() u32
```

#### `Keytintegral`

```foundation
fn Keytintegral() u32
```

#### `Keytopintegral`

```foundation
fn Keytopintegral() u32
```

#### `Keytopleftparens`

```foundation
fn Keytopleftparens() u32
```

#### `Keytopleftradical`

```foundation
fn Keytopleftradical() u32
```

#### `Keytopleftsqbracket`

```foundation
fn Keytopleftsqbracket() u32
```

#### `Keytopleftsummation`

```foundation
fn Keytopleftsummation() u32
```

#### `Keytoprightparens`

```foundation
fn Keytoprightparens() u32
```

#### `Keytoprightsqbracket`

```foundation
fn Keytoprightsqbracket() u32
```

#### `Keytoprightsummation`

```foundation
fn Keytoprightsummation() u32
```

#### `Keytopt`

```foundation
fn Keytopt() u32
```

#### `Keytopvertsummationconnector`

```foundation
fn Keytopvertsummationconnector() u32
```

#### `Keytrademark`

```foundation
fn Keytrademark() u32
```

#### `Keytrademarkincircle`

```foundation
fn Keytrademarkincircle() u32
```

#### `Keytslash`

```foundation
fn Keytslash() u32
```

#### `Keytwofifths`

```foundation
fn Keytwofifths() u32
```

#### `Keytwosubscript`

```foundation
fn Keytwosubscript() u32
```

#### `Keytwosuperior`

```foundation
fn Keytwosuperior() u32
```

#### `Keytwothirds`

```foundation
fn Keytwothirds() u32
```

#### `Keyu`

```foundation
fn Keyu() u32
```

#### `Keyuacute`

```foundation
fn Keyuacute() u32
```

#### `Keyubelowdot`

```foundation
fn Keyubelowdot() u32
```

#### `Keyubreve`

```foundation
fn Keyubreve() u32
```

#### `Keyucircumflex`

```foundation
fn Keyucircumflex() u32
```

#### `Keyudiaeresis`

```foundation
fn Keyudiaeresis() u32
```

#### `Keyudoubleacute`

```foundation
fn Keyudoubleacute() u32
```

#### `Keyugrave`

```foundation
fn Keyugrave() u32
```

#### `Keyuhook`

```foundation
fn Keyuhook() u32
```

#### `Keyuhorn`

```foundation
fn Keyuhorn() u32
```

#### `Keyuhornacute`

```foundation
fn Keyuhornacute() u32
```

#### `Keyuhornbelowdot`

```foundation
fn Keyuhornbelowdot() u32
```

#### `Keyuhorngrave`

```foundation
fn Keyuhorngrave() u32
```

#### `Keyuhornhook`

```foundation
fn Keyuhornhook() u32
```

#### `Keyuhorntilde`

```foundation
fn Keyuhorntilde() u32
```

#### `Keyumacron`

```foundation
fn Keyumacron() u32
```

#### `Keyunderbar`

```foundation
fn Keyunderbar() u32
```

#### `Keyunderscore`

```foundation
fn Keyunderscore() u32
```

#### `Keyunion`

```foundation
fn Keyunion() u32
```

#### `Keyuogonek`

```foundation
fn Keyuogonek() u32
```

#### `Keyuparrow`

```foundation
fn Keyuparrow() u32
```

#### `Keyupcaret`

```foundation
fn Keyupcaret() u32
```

#### `Keyupleftcorner`

```foundation
fn Keyupleftcorner() u32
```

#### `Keyuprightcorner`

```foundation
fn Keyuprightcorner() u32
```

#### `Keyupshoe`

```foundation
fn Keyupshoe() u32
```

#### `Keyupstile`

```foundation
fn Keyupstile() u32
```

#### `Keyuptack`

```foundation
fn Keyuptack() u32
```

#### `Keyuring`

```foundation
fn Keyuring() u32
```

#### `Keyutilde`

```foundation
fn Keyutilde() u32
```

#### `Keyv`

```foundation
fn Keyv() u32
```

#### `KeyvalFromName`

/ gdk_keyval_from_name.

```foundation
fn KeyvalFromName(keyvalName String) u32
```

#### `KeyvalName`

/ gdk_keyval_name.

```foundation
fn KeyvalName(keyval u32) Option<String>
```

#### `KeyvalToUnicode`

/ gdk_keyval_to_unicode.

```foundation
fn KeyvalToUnicode(keyval u32) u32
```

#### `Keyvariation`

```foundation
fn Keyvariation() u32
```

#### `Keyvertbar`

```foundation
fn Keyvertbar() u32
```

#### `Keyvertconnector`

```foundation
fn Keyvertconnector() u32
```

#### `Keyvoicedsound`

```foundation
fn Keyvoicedsound() u32
```

#### `Keyvt`

```foundation
fn Keyvt() u32
```

#### `Keyw`

```foundation
fn Keyw() u32
```

#### `Keywacute`

```foundation
fn Keywacute() u32
```

#### `Keywcircumflex`

```foundation
fn Keywcircumflex() u32
```

#### `Keywdiaeresis`

```foundation
fn Keywdiaeresis() u32
```

#### `Keywgrave`

```foundation
fn Keywgrave() u32
```

#### `Keyx`

```foundation
fn Keyx() u32
```

#### `Keyxabovedot`

```foundation
fn Keyxabovedot() u32
```

#### `Keyy`

```foundation
fn Keyy() u32
```

#### `Keyyacute`

```foundation
fn Keyyacute() u32
```

#### `Keyybelowdot`

```foundation
fn Keyybelowdot() u32
```

#### `Keyycircumflex`

```foundation
fn Keyycircumflex() u32
```

#### `Keyydiaeresis`

```foundation
fn Keyydiaeresis() u32
```

#### `Keyyen`

```foundation
fn Keyyen() u32
```

#### `Keyygrave`

```foundation
fn Keyygrave() u32
```

#### `Keyyhook`

```foundation
fn Keyyhook() u32
```

#### `Keyytilde`

```foundation
fn Keyytilde() u32
```

#### `Keyz`

```foundation
fn Keyz() u32
```

#### `Keyzabovedot`

```foundation
fn Keyzabovedot() u32
```

#### `Keyzacute`

```foundation
fn Keyzacute() u32
```

#### `Keyzcaron`

```foundation
fn Keyzcaron() u32
```

#### `Keyzerosubscript`

```foundation
fn Keyzerosubscript() u32
```

#### `Keyzerosuperior`

```foundation
fn Keyzerosuperior() u32
```

#### `Keyzstroke`

```foundation
fn Keyzstroke() u32
```

#### `LabelType`

```foundation
fn LabelType() usize
```

#### `LaunchErrorCode`

/ The GtkDialogError code of a launch error, or the GIO error code of an Io error.

```foundation
fn LaunchErrorCode(problem LaunchError) i32
```

#### `LaunchErrorDomain`

/ The GError domain name of a launch error.

```foundation
fn LaunchErrorDomain(problem LaunchError) String
```

#### `LaunchErrorMessage`

/ The GError message GTK sets on a launch error.

```foundation
fn LaunchErrorMessage(problem LaunchError) String
```

#### `LayerAutoExclusiveZoneEnable`

/ sit_layer_auto_exclusive_zone_enable.

```foundation
fn LayerAutoExclusiveZoneEnable(window IsWindow) void
```

#### `LayerAutoExclusiveZoneIsEnabled`

/ sit_layer_auto_exclusive_zone_is_enabled.

```foundation
fn LayerAutoExclusiveZoneIsEnabled(window IsWindow) bool
```

#### `LayerGetAnchor`

/ sit_layer_get_anchor.

```foundation
fn LayerGetAnchor(window IsWindow, edge LayerShellEdge) bool
```

#### `LayerGetExclusiveZone`

/ sit_layer_get_exclusive_zone.

```foundation
fn LayerGetExclusiveZone(window IsWindow) i32
```

#### `LayerGetKeyboardMode`

/ sit_layer_get_keyboard_mode.

```foundation
fn LayerGetKeyboardMode(window IsWindow) LayerShellKeyboardMode
```

#### `LayerGetLayer`

/ sit_layer_get_layer.

```foundation
fn LayerGetLayer(window IsWindow) LayerShellLayer
```

#### `LayerGetMargin`

/ sit_layer_get_margin.

```foundation
fn LayerGetMargin(window IsWindow, edge LayerShellEdge) i32
```

#### `LayerGetMonitor`

/ sit_layer_get_monitor.

```foundation
fn LayerGetMonitor(window IsWindow) Option<Monitor>
```

#### `LayerGetNamespace`

/ sit_layer_get_namespace.

```foundation
fn LayerGetNamespace(window IsWindow) String
```

#### `LayerGetProtocolVersion`

/ sit_layer_get_protocol_version.

```foundation
fn LayerGetProtocolVersion() u32
```

#### `LayerGetRespectClose`

/ sit_layer_get_respect_close.

```foundation
fn LayerGetRespectClose(window IsWindow) bool
```

#### `LayerInitForWindow`

/ sit_layer_init_for_window.

```foundation
fn LayerInitForWindow(window IsWindow) void
```

#### `LayerIsLayerWindow`

/ sit_layer_is_layer_window.

```foundation
fn LayerIsLayerWindow(window IsWindow) bool
```

#### `LayerIsSupported`

/ sit_layer_is_supported.

```foundation
fn LayerIsSupported() bool
```

#### `LayerSetAnchor`

/ sit_layer_set_anchor.

```foundation
fn LayerSetAnchor(window IsWindow, edge LayerShellEdge, anchorToEdge bool) void
```

#### `LayerSetExclusiveZone`

/ sit_layer_set_exclusive_zone.

```foundation
fn LayerSetExclusiveZone(window IsWindow, exclusiveZone i32) void
```

#### `LayerSetKeyboardMode`

/ sit_layer_set_keyboard_mode.

```foundation
fn LayerSetKeyboardMode(window IsWindow, mode LayerShellKeyboardMode) void
```

#### `LayerSetLayer`

/ sit_layer_set_layer.

```foundation
fn LayerSetLayer(window IsWindow, layer LayerShellLayer) void
```

#### `LayerSetMargin`

/ sit_layer_set_margin.

```foundation
fn LayerSetMargin(window IsWindow, edge LayerShellEdge, marginSize i32) void
```

#### `LayerSetMonitor`

/ sit_layer_set_monitor.

```foundation
fn LayerSetMonitor(window IsWindow, monitor Monitor) void
```

#### `LayerSetNamespace`

/ sit_layer_set_namespace.

```foundation
fn LayerSetNamespace(window IsWindow, nameSpace String) void
```

#### `LayerSetRespectClose`

/ sit_layer_set_respect_close.

```foundation
fn LayerSetRespectClose(window IsWindow, respectClose bool) void
```

#### `LayerShellEdgeFrom`

/ The LayerShellEdge for a native value.

```foundation
fn LayerShellEdgeFrom(value i32) LayerShellEdge
```

#### `LayerShellEdgeValue`

/ The native value of a LayerShellEdge.

```foundation
fn LayerShellEdgeValue(value LayerShellEdge) i32
```

#### `LayerShellKeyboardModeFrom`

/ The LayerShellKeyboardMode for a native value.

```foundation
fn LayerShellKeyboardModeFrom(value i32) LayerShellKeyboardMode
```

#### `LayerShellKeyboardModeValue`

/ The native value of a LayerShellKeyboardMode.

```foundation
fn LayerShellKeyboardModeValue(value LayerShellKeyboardMode) i32
```

#### `LayerShellLayerFrom`

/ The LayerShellLayer for a native value.

```foundation
fn LayerShellLayerFrom(value i32) LayerShellLayer
```

#### `LayerShellLayerValue`

/ The native value of a LayerShellLayer.

```foundation
fn LayerShellLayerValue(value LayerShellLayer) i32
```

#### `LayerUnsetMonitor`

/ sit_layer_set_monitor with no monitor.

```foundation
fn LayerUnsetMonitor(window IsWindow) void
```

#### `LayoutLinePath`

/ pango_cairo_layout_line_path.

```foundation
fn LayoutLinePath(canvas Canvas, &layout Layout, line i32) void
```

#### `LayoutPath`

/ pango_cairo_layout_path: the outlines of the layout's glyphs join the current path, the layout's top left at the
/ current point.

```foundation
fn LayoutPath(canvas Canvas, &layout Layout) void
```

#### `LevelBarType`

/ The type code of GtkLevelBar, for consumers that test a widget's type.

```foundation
fn LevelBarType() usize
```

#### `LinePixelExtents`

```foundation
fn LinePixelExtents(&layout Layout, index i32) Option<RectangleInt>
```

#### `LinkButtonOf`

/ The link button behind a widget handle, when it is one.

```foundation
fn LinkButtonOf(widget Widget) Option<LinkButton>
```

#### `LinkButtonType`

```foundation
fn LinkButtonType() usize
```

#### `ListBoxOf`

/ A list box handle for widget when it is one.

```foundation
fn ListBoxOf(widget Widget) Option<ListBox>
```

#### `ListBoxRowOf`

/ A list box row handle for widget when it is one.

```foundation
fn ListBoxRowOf(widget Widget) Option<ListBoxRow>
```

#### `ListBoxRowType`

```foundation
fn ListBoxRowType() usize
```

#### `ListBoxType`

```foundation
fn ListBoxType() usize
```

#### `ListItemFactoryType`

```foundation
fn ListItemFactoryType() usize
```

#### `ListItemType`

```foundation
fn ListItemType() usize
```

#### `ListScrollFocus`

/ GTK_LIST_SCROLL_FOCUS.

```foundation
fn ListScrollFocus() u32
```

#### `ListScrollNone`

/ GTK_LIST_SCROLL_NONE.

```foundation
fn ListScrollNone() u32
```

#### `ListScrollSelect`

/ GTK_LIST_SCROLL_SELECT.

```foundation
fn ListScrollSelect() u32
```

#### `ListViewOf`

/ A list view handle for widget when it is one.

```foundation
fn ListViewOf(widget Widget) Option<ListView>
```

#### `ListViewType`

```foundation
fn ListViewType() usize
```

#### `LoadImageAnimation`

/ gdk_pixbuf_animation_new_from_file, showing its first frame; none for a still image.

```foundation
fn LoadImageAnimation(path String) Option<ImageAnimation>
```

#### `LogLine`

/ Writes a line for the log, away from the standard output that belongs to the program.

```foundation
fn LogLine(message String) void
```

#### `MainContextIsOwner`

/ g_main_context_is_owner on the default context: whether the calling thread runs the UI loop.

```foundation
fn MainContextIsOwner() bool
```

#### `MajorVersion`

/ Major version of the Sit C API targeted by the Foundation toolkit.

```foundation
fn MajorVersion() u32
```

#### `MaskGroupNode`

/ An offscreen group whose alpha masks color, premultiplied: the last step of a cairo shadow.

```foundation
fn MaskGroupNode(x f32, y f32, width f32, height f32, pixelWidth f32, pixelHeight f32, color Rgba, group u64) GpuNode
```

#### `MaxStops`

```foundation
fn MaxStops() i32
```

#### `Measure`

```foundation
fn Measure(widget Widget, orientation Orientation, forSize i32) CustomMeasure
```

#### `MediaFileOf`

/ The media file behind a stream, when the stream is one.

```foundation
fn MediaFileOf(stream IsMediaStream) Option<MediaFile>
```

#### `MediaFileType`

/ The type id of GtkMediaFile.

```foundation
fn MediaFileType() usize
```

#### `MediaIoErrorDomain`

/ G_IO_ERROR.

```foundation
fn MediaIoErrorDomain() String
```

#### `MediaIoErrorFailed`

/ G_IO_ERROR_FAILED.

```foundation
fn MediaIoErrorFailed() i32
```

#### `MediaIoErrorNotFound`

/ G_IO_ERROR_NOT_FOUND.

```foundation
fn MediaIoErrorNotFound() i32
```

#### `MediaIoErrorNotSupported`

/ G_IO_ERROR_NOT_SUPPORTED.

```foundation
fn MediaIoErrorNotSupported() i32
```

#### `MediaStreamType`

/ The type id of GtkMediaStream.

```foundation
fn MediaStreamType() usize
```

#### `MenuAttributeAction`

/ G_MENU_ATTRIBUTE_ACTION.

```foundation
fn MenuAttributeAction() String
```

#### `MenuAttributeActionNamespace`

/ G_MENU_ATTRIBUTE_ACTION_NAMESPACE.

```foundation
fn MenuAttributeActionNamespace() String
```

#### `MenuAttributeIcon`

/ G_MENU_ATTRIBUTE_ICON.

```foundation
fn MenuAttributeIcon() String
```

#### `MenuAttributeLabel`

/ G_MENU_ATTRIBUTE_LABEL.

```foundation
fn MenuAttributeLabel() String
```

#### `MenuAttributeTarget`

/ G_MENU_ATTRIBUTE_TARGET.

```foundation
fn MenuAttributeTarget() String
```

#### `MenuButtonOf`

/ GTK_MENU_BUTTON: the menu button behind a widget handle, when it is one.

```foundation
fn MenuButtonOf(widget Widget) Option<MenuButton>
```

#### `MenuButtonType`

```foundation
fn MenuButtonType() usize
```

#### `MenuLinkSection`

/ G_MENU_LINK_SECTION.

```foundation
fn MenuLinkSection() String
```

#### `MenuLinkSubmenu`

/ G_MENU_LINK_SUBMENU.

```foundation
fn MenuLinkSubmenu() String
```

#### `Message`

/ g_message in a caller's log domain.

```foundation
fn Message(domain String, message String) void
```

#### `MinorVersion`

/ Minor version of the Sit C API targeted by the Foundation toolkit.

```foundation
fn MinorVersion() u32
```

#### `MnemonicActionGet`

/ gtk_mnemonic_action_get.

```foundation
fn MnemonicActionGet() ShortcutAction
```

#### `ModifierTypeAltMask`

```foundation
fn ModifierTypeAltMask() u32
```

#### `ModifierTypeButton1Mask`

```foundation
fn ModifierTypeButton1Mask() u32
```

#### `ModifierTypeButton2Mask`

```foundation
fn ModifierTypeButton2Mask() u32
```

#### `ModifierTypeButton3Mask`

```foundation
fn ModifierTypeButton3Mask() u32
```

#### `ModifierTypeButton4Mask`

```foundation
fn ModifierTypeButton4Mask() u32
```

#### `ModifierTypeButton5Mask`

```foundation
fn ModifierTypeButton5Mask() u32
```

#### `ModifierTypeControlMask`

```foundation
fn ModifierTypeControlMask() u32
```

#### `ModifierTypeHyperMask`

```foundation
fn ModifierTypeHyperMask() u32
```

#### `ModifierTypeLockMask`

```foundation
fn ModifierTypeLockMask() u32
```

#### `ModifierTypeMetaMask`

```foundation
fn ModifierTypeMetaMask() u32
```

#### `ModifierTypeShiftMask`

```foundation
fn ModifierTypeShiftMask() u32
```

#### `ModifierTypeSuperMask`

```foundation
fn ModifierTypeSuperMask() u32
```

#### `MultiSelectionType`

```foundation
fn MultiSelectionType() usize
```

#### `NeverTriggerGet`

/ gtk_never_trigger_get.

```foundation
fn NeverTriggerGet() ShortcutTrigger
```

#### `NewActionGroup`

/ g_simple_action_group_new.

```foundation
fn NewActionGroup() ActionGroup
```

#### `NewAdjustment`

/ gtk_adjustment_new: the bounds and increments first, then the value, as the construct properties apply.

```foundation
fn NewAdjustment(valueValue f64, lower f64, upper f64, stepIncrement f64, pageIncrement f64, pageSize f64) Adjustment
```

#### `NewAlternativeTrigger`

/ gtk_alternative_trigger_new.

```foundation
fn NewAlternativeTrigger(first IsShortcutTrigger, second IsShortcutTrigger) ShortcutTrigger
```

#### `NewAnonymousTextTag`

/ A tag with no name, so any number of them can share a table.

```foundation
fn NewAnonymousTextTag() TextTag
```

#### `NewApplication`

```foundation
fn NewApplication(identifier String, flags u32) Application
```

#### `NewApplicationWindow`

/ gtk_application_window_new: gtk_application_window_init's "win" group, then the application.

```foundation
fn NewApplicationWindow(application IsApplication) ApplicationWindow
```

#### `NewAttrList`

```foundation
fn NewAttrList() AttrList
```

#### `NewBitsetEmpty`

/ gtk_bitset_new_empty.

```foundation
fn NewBitsetEmpty() Bitset
```

#### `NewBitsetRange`

/ gtk_bitset_new_range.

```foundation
fn NewBitsetRange(start u32, nItems u32) Bitset
```

#### `NewBoundedRecordingSurface`

/ cairo_recording_surface_create with extents.

```foundation
fn NewBoundedRecordingSurface(x f64, y f64, width f64, height f64) own ImageSurface
```

#### `NewBox`

```foundation
fn NewBox(orientation Orientation, spacing i32) Box
```

#### `NewBoxLayout`

```foundation
fn NewBoxLayout(orientation Orientation) BoxLayout
```

#### `NewButton`

```foundation
fn NewButton() Button
```

#### `NewButtonFromIconName`

```foundation
fn NewButtonFromIconName(iconName String) Button
```

#### `NewButtonWithLabel`

```foundation
fn NewButtonWithLabel(label String) Button
```

#### `NewButtonWithMnemonic`

```foundation
fn NewButtonWithMnemonic(label String) Button
```

#### `NewCalendar`

/ gtk_calendar_new.

```foundation
fn NewCalendar() Calendar
```

#### `NewCallbackAction`

/ gtk_callback_action_new: run reports whether the shortcut was handled.

```foundation
fn NewCallbackAction($run fn() bool) ShortcutAction
```

#### `NewCanvas`

/ cairo_create on surface.

```foundation
fn NewCanvas(surface ImageSurface) own Canvas
```

#### `NewCanvasPath`

```foundation
fn NewCanvasPath() CanvasPath
```

#### `NewCenterBox`

/ gtk_center_box_new: horizontal, baseline centered, shrinking the center last.

```foundation
fn NewCenterBox() CenterBox
```

#### `NewCheckButton`

/ gtk_check_button_init: the check indicator, a primary-button click gesture in the capture phase.

```foundation
fn NewCheckButton() CheckButton
```

#### `NewCheckButtonWithLabel`

```foundation
fn NewCheckButtonWithLabel(label String) CheckButton
```

#### `NewCheckButtonWithMnemonic`

```foundation
fn NewCheckButtonWithMnemonic(label String) CheckButton
```

#### `NewClosureExpression`

```foundation
fn NewClosureExpression(valueType String, inputs [ExpressionDependency], $evaluate fn(Option<WidgetRef>) Option<ContentValue>) own Expression
```

#### `NewColorChooserDialog`

/ gtk_color_chooser_dialog_new.

```foundation
fn NewColorChooserDialog(title Option<String>, parent Option<Window>) ColorChooserDialog
```

#### `NewColorChooserWidget`

/ gtk_color_chooser_widget_new.

```foundation
fn NewColorChooserWidget() ColorChooserWidget
```

#### `NewColorDialog`

/ gtk_color_dialog_new: modal, with alpha.

```foundation
fn NewColorDialog() ColorDialog
```

#### `NewColorDialogButton`

/ gtk_color_dialog_button_init with gtk_color_dialog_button_new.

```foundation
fn NewColorDialogButton(dialog Option<ColorDialog>) ColorDialogButton
```

#### `NewColumnView`

/ gtk_column_view_init and gtk_column_view_new: the header, the inner list view, the sorter.

```foundation
fn NewColumnView(model Option<SelectionModel>) ColumnView
```

#### `NewColumnViewColumn`

/ gtk_column_view_column_new: the column and its title button.

```foundation
fn NewColumnViewColumn(title Option<String>, factory Option<ListItemFactory>) ColumnViewColumn
```

#### `NewConstantExpression`

```foundation
fn NewConstantExpression(value ContentValue) own Expression
```

#### `NewContentProviderForBytes`

/ gdk_content_provider_new_for_bytes.

```foundation
fn NewContentProviderForBytes(mime String, $data own Bytes) ContentProvider
```

#### `NewContentProviderForValue`

/ gdk_content_provider_new_for_value.

```foundation
fn NewContentProviderForValue(value ContentValue) ContentProvider
```

#### `NewContentProviderUnion`

/ gdk_content_provider_new_union: the providers become parts of the union, in order.

```foundation
fn NewContentProviderUnion(providers [ContentProvider]) ContentProvider
```

#### `NewCssProvider`

```foundation
fn NewCssProvider() CssProvider
```

#### `NewCursorFromName`

```foundation
fn NewCursorFromName(name String) Cursor
```

#### `NewCursorFromTexture`

/ gdk_cursor_new_from_texture: a cursor with the pixels of texture; fallback takes its place where pixels cannot be shown.

```foundation
fn NewCursorFromTexture(texture Texture, hotspotX i32, hotspotY i32, fallback Option<Cursor>) Cursor
```

#### `NewCustomFilter`

/ gtk_custom_filter_new.

```foundation
fn NewCustomFilter($matchFunc fn(ModelItem) bool) CustomFilter
```

#### `NewCustomSorter`

/ gtk_custom_sorter_new.

```foundation
fn NewCustomSorter($sortFunc fn(ModelItem, ModelItem) Ordering) CustomSorter
```

#### `NewCustomWidget`

/ A new custom widget whose CSS node is named cssName.

```foundation
fn NewCustomWidget(cssName String) CustomWidget
```

#### `NewDragIconGetForDrag`

/ gtk_drag_icon_get_for_drag.

```foundation
fn NewDragIconGetForDrag(drag Drag) DragIcon
```

#### `NewDragSource`

/ gtk_drag_source_new.

```foundation
fn NewDragSource() DragSource
```

#### `NewDrawingArea`

/ gtk_drawing_area_new.

```foundation
fn NewDrawingArea() DrawingArea
```

#### `NewDropControllerMotion`

/ gtk_drop_controller_motion_new.

```foundation
fn NewDropControllerMotion() DropControllerMotion
```

#### `NewDropDown`

/ gtk_drop_down_new.

```foundation
fn NewDropDown(model IsListModel, $expression Option<fn(ModelItem) String>) DropDown
```

#### `NewDropDownEmpty`

/ gtk_drop_down_new with no model.

```foundation
fn NewDropDownEmpty() DropDown
```

#### `NewDropDownFromStrings`

/ gtk_drop_down_new_from_strings.

```foundation
fn NewDropDownFromStrings(strings [String]) DropDown
```

#### `NewDropTarget`

/ gtk_drop_target_new: the target takes values of typeName, or anything with an empty name.

```foundation
fn NewDropTarget(typeName String, actions u32) DropTarget
```

#### `NewDropTargetAsync`

/ gtk_drop_target_async_new.

```foundation
fn NewDropTargetAsync(formats Option<ContentFormats>, actions u32) DropTargetAsync
```

#### `NewEditableLabel`

/ gtk_editable_label_new.

```foundation
fn NewEditableLabel(value String) EditableLabel
```

#### `NewEmojiChooser`

/ gtk_emoji_chooser_new.

```foundation
fn NewEmojiChooser() EmojiChooser
```

#### `NewEmptyFileLauncher`

/ A GtkFileLauncher with no file.

```foundation
fn NewEmptyFileLauncher() FileLauncher
```

#### `NewEmptyPaintable`

/ gdk_paintable_new_empty.

```foundation
fn NewEmptyPaintable(intrinsicWidth i32, intrinsicHeight i32) Paintable
```

#### `NewEmptyUriLauncher`

/ A GtkUriLauncher whose uri property is unset.

```foundation
fn NewEmptyUriLauncher() UriLauncher
```

#### `NewEmptyWidgetPaintable`

/ gtk_widget_paintable_new (NULL).

```foundation
fn NewEmptyWidgetPaintable() WidgetPaintable
```

#### `NewEntry`

/ gtk_entry_new.

```foundation
fn NewEntry() Entry
```

#### `NewEntryBuffer`

/ gtk_entry_buffer_new.

```foundation
fn NewEntryBuffer(initialChars String, count i32) EntryBuffer
```

#### `NewEntryWithBuffer`

/ gtk_entry_new_with_buffer.

```foundation
fn NewEntryWithBuffer(buffer EntryBuffer) Entry
```

#### `NewEventControllerFocus`

```foundation
fn NewEventControllerFocus() EventControllerFocus
```

#### `NewEventControllerKey`

```foundation
fn NewEventControllerKey() EventControllerKey
```

#### `NewEventControllerLegacy`

/ gtk_event_controller_legacy_new.

```foundation
fn NewEventControllerLegacy() EventControllerLegacy
```

#### `NewEventControllerMotion`

```foundation
fn NewEventControllerMotion() EventControllerMotion
```

#### `NewEventControllerScroll`

```foundation
fn NewEventControllerScroll(flags u32) EventControllerScroll
```

#### `NewExpander`

/ gtk_expander_new.

```foundation
fn NewExpander(label String) Expander
```

#### `NewExpanderWithMnemonic`

/ gtk_expander_new_with_mnemonic.

```foundation
fn NewExpanderWithMnemonic(label String) Expander
```

#### `NewFileDialog`

/ gtk_file_dialog_new.

```foundation
fn NewFileDialog() FileDialog
```

#### `NewFileFilter`

/ gtk_file_filter_new.

```foundation
fn NewFileFilter() FileFilter
```

#### `NewFileLauncher`

/ gtk_file_launcher_new.

```foundation
fn NewFileLauncher(file Option<String>) FileLauncher
```

#### `NewFileLauncherFor`

/ A GtkFileLauncher for a local path or URI.

```foundation
fn NewFileLauncherFor(file String) FileLauncher
```

#### `NewFilterListModel`

/ gtk_filter_list_model_new.

```foundation
fn NewFilterListModel(model IsListModel, filter IsFilter) FilterListModel
```

#### `NewFilterListModelUnfiltered`

/ gtk_filter_list_model_new with no filter: every item shows.

```foundation
fn NewFilterListModelUnfiltered(model IsListModel) FilterListModel
```

#### `NewFixed`

/ gtk_fixed_new: gtk_fixed_init sets overflow hidden.

```foundation
fn NewFixed() Fixed
```

#### `NewFlowBox`

/ gtk_flow_box_init.

```foundation
fn NewFlowBox() FlowBox
```

#### `NewFlowBoxChild`

/ gtk_flow_box_child_init.

```foundation
fn NewFlowBoxChild() FlowBoxChild
```

#### `NewFontDescription`

/ pango_font_description_new: every field unset.

```foundation
fn NewFontDescription() FontDescription
```

#### `NewFontDialog`

/ gtk_font_dialog_new.

```foundation
fn NewFontDialog() FontDialog
```

#### `NewFontDialogButton`

/ gtk_font_dialog_button_init: the font and size labels in a button, at level Font with "Sans 12".

```foundation
fn NewFontDialogButton() FontDialogButton
```

#### `NewFrame`

/ gtk_frame_new: gtk_frame_init, then the label.

```foundation
fn NewFrame(label String) Frame
```

#### `NewGestureClick`

```foundation
fn NewGestureClick() GestureClick
```

#### `NewGestureDrag`

```foundation
fn NewGestureDrag() GestureDrag
```

#### `NewGestureLongPress`

```foundation
fn NewGestureLongPress() GestureLongPress
```

#### `NewGesturePan`

```foundation
fn NewGesturePan(orientation Orientation) GesturePan
```

#### `NewGestureRotate`

/ gtk_gesture_rotate_new.

```foundation
fn NewGestureRotate() GestureRotate
```

#### `NewGestureStylus`

/ gtk_gesture_stylus_new.

```foundation
fn NewGestureStylus() GestureStylus
```

#### `NewGestureSwipe`

```foundation
fn NewGestureSwipe() GestureSwipe
```

#### `NewGestureZoom`

/ gtk_gesture_zoom_new.

```foundation
fn NewGestureZoom() GestureZoom
```

#### `NewGlyphAtlas`

```foundation
fn NewGlyphAtlas(size i32) own GlyphAtlas
```

#### `NewGraphicsOffload`

/ gtk_graphics_offload_new.

```foundation
fn NewGraphicsOffload(child Option<WidgetRef>) GraphicsOffload
```

#### `NewGrid`

```foundation
fn NewGrid() Grid
```

#### `NewGridView`

/ gtk_grid_view_new.

```foundation
fn NewGridView(model Option<SelectionModel>, factory Option<ListItemFactory>) GridView
```

#### `NewHeaderBar`

/ gtk_header_bar_new: a window handle around a center box holding the start box, the title and
/ the end box, with window controls at both ends.

```foundation
fn NewHeaderBar() HeaderBar
```

#### `NewIconPaintableForFile`

/ gtk_icon_paintable_new_for_file.

```foundation
fn NewIconPaintableForFile(file String, size i32, scale i32) IconPaintable
```

#### `NewIconTheme`

/ gtk_icon_theme_new: a theme of its own with the default search and resource paths, no display
/ and no theme name until one is set.

```foundation
fn NewIconTheme() IconTheme
```

#### `NewImage`

```foundation
fn NewImage() Image
```

#### `NewImageFromGicon`

/ gtk_image_new_from_gicon.

```foundation
fn NewImageFromGicon($icon Icon) Image
```

#### `NewImageFromIconName`

```foundation
fn NewImageFromIconName(iconName String) Image
```

#### `NewImageFromPaintable`

/ gtk_image_new_from_paintable.

```foundation
fn NewImageFromPaintable(paintable IsPaintable) Image
```

#### `NewImageSurface`

/ cairo_image_surface_create in ARGB32, cleared to transparent.

```foundation
fn NewImageSurface(width i32, height i32) own ImageSurface
```

#### `NewImageSurfaceFromPng`

/ cairo_image_surface_create_from_png: decodes the PNG and keeps premultiplied pixels.

```foundation
fn NewImageSurfaceFromPng(path String) own ImageSurface
```

#### `NewImageSurfaceOf`

/ cairo_image_surface_create: Rgb24 starts opaque black, the others transparent.

```foundation
fn NewImageSurfaceOf(format SurfaceFormat, width i32, height i32) own ImageSurface
```

#### `NewInputMethodContext`

/ The input method context of client, released with the widget.

```foundation
fn NewInputMethodContext(client Widget) InputMethodContext
```

#### `NewKeyvalTrigger`

/ gtk_keyval_trigger_new.

```foundation
fn NewKeyvalTrigger(keyval u32, modifiers u32) ShortcutTrigger
```

#### `NewLabel`

```foundation
fn NewLabel(value String) Label
```

#### `NewLevelBar`

/ gtk_level_bar_new.

```foundation
fn NewLevelBar() LevelBar
```

#### `NewLevelBarForInterval`

/ gtk_level_bar_new_for_interval.

```foundation
fn NewLevelBarForInterval(minValue f64, maxValue f64) LevelBar
```

#### `NewLinearGradient`

/ cairo_pattern_create_linear.

```foundation
fn NewLinearGradient(x0 f64, y0 f64, x1 f64, y1 f64) own Pattern
```

#### `NewLinkButton`

/ gtk_link_button_new: the uri is also the label.

```foundation
fn NewLinkButton(uri String) LinkButton
```

#### `NewLinkButtonWithLabel`

/ gtk_link_button_new_with_label.

```foundation
fn NewLinkButtonWithLabel(uri String, label Option<String>) LinkButton
```

#### `NewListBox`

/ gtk_list_box_init.

```foundation
fn NewListBox() ListBox
```

#### `NewListBoxRow`

/ gtk_list_box_row_init.

```foundation
fn NewListBoxRow() ListBoxRow
```

#### `NewListStore`

/ g_list_store_new: the item type is the ModelItem enum.

```foundation
fn NewListStore() ListStore
```

#### `NewListView`

/ gtk_list_view_new.

```foundation
fn NewListView(model Option<SelectionModel>, factory Option<ListItemFactory>) ListView
```

#### `NewLivePaintable`

/ Creates a paintable without a frame.

```foundation
fn NewLivePaintable() LivePaintable
```

#### `NewMatrix`

/ cairo_matrix_init.

```foundation
fn NewMatrix(xx f64, yx f64, xy f64, yy f64, x0 f64, y0 f64) Matrix
```

#### `NewMediaControls`

/ gtk_media_controls_new.

```foundation
fn NewMediaControls(stream Option<MediaStream>) MediaControls
```

#### `NewMediaFile`

/ gtk_media_file_new.

```foundation
fn NewMediaFile() MediaFile
```

#### `NewMediaFileForFile`

/ gtk_media_file_new_for_file.

```foundation
fn NewMediaFileForFile(file String) MediaFile
```

#### `NewMediaFileForFilename`

/ gtk_media_file_new_for_filename.

```foundation
fn NewMediaFileForFilename(filename String) MediaFile
```

#### `NewMediaFileForResource`

/ gtk_media_file_new_for_resource.

```foundation
fn NewMediaFileForResource(resourcePath String) MediaFile
```

#### `NewMediaStream`

/ A stream subclass made by the application: its implementation supplies the vfuncs.

```foundation
fn NewMediaStream(typeName String, $implementation own MediaStreamImplementation) MediaStream
```

#### `NewMemoryTexture`

/ gdk_memory_texture_new: rows stride bytes apart, converted to premultiplied RGBA as
/ gdk_memory_convert does.

```foundation
fn NewMemoryTexture(width i32, height i32, format MemoryFormat, data Bytes, stride u64) Texture
```

#### `NewMenu`

/ g_menu_new.

```foundation
fn NewMenu() Menu
```

#### `NewMenuButton`

/ gtk_menu_button_init.

```foundation
fn NewMenuButton() MenuButton
```

#### `NewMenuItem`

/ g_menu_item_new.

```foundation
fn NewMenuItem(label Option<String>, detailedAction Option<String>) MenuItem
```

#### `NewMenuItemFromModel`

/ g_menu_item_new_from_model.

```foundation
fn NewMenuItemFromModel(model IsMenuModel, itemIndex i32) MenuItem
```

#### `NewMenuItemSection`

/ g_menu_item_new_section.

```foundation
fn NewMenuItemSection(label Option<String>, section IsMenuModel) MenuItem
```

#### `NewMenuItemSubmenu`

/ g_menu_item_new_submenu.

```foundation
fn NewMenuItemSubmenu(label Option<String>, submenu IsMenuModel) MenuItem
```

#### `NewMeshPattern`

/ Makes a mesh without patches.

```foundation
fn NewMeshPattern() MeshPattern
```

#### `NewMnemonicTrigger`

/ gtk_mnemonic_trigger_new.

```foundation
fn NewMnemonicTrigger(keyval u32) ShortcutTrigger
```

#### `NewMultiSelection`

/ gtk_multi_selection_new.

```foundation
fn NewMultiSelection(model IsListModel) MultiSelection
```

#### `NewMutablePaintable`

```foundation
fn NewMutablePaintable(width i32, height i32) MutablePaintable
```

#### `NewNamedAction`

/ gtk_named_action_new.

```foundation
fn NewNamedAction(name String) ShortcutAction
```

#### `NewNoSelection`

/ gtk_no_selection_new.

```foundation
fn NewNoSelection(model IsListModel) NoSelection
```

#### `NewNotebook`

/ gtk_notebook_new.

```foundation
fn NewNotebook() Notebook
```

#### `NewOverlay`

```foundation
fn NewOverlay() Overlay
```

#### `NewPaned`

/ gtk_paned_new.

```foundation
fn NewPaned(orientation Orientation) Paned
```

#### `NewPasswordEntry`

/ gtk_password_entry_new.

```foundation
fn NewPasswordEntry() PasswordEntry
```

#### `NewPasswordEntryBuffer`

/ gtk_password_entry_buffer_new: the same buffer, whose text never leaves it in the clear.

```foundation
fn NewPasswordEntryBuffer() EntryBuffer
```

#### `NewPathBuilder`

/ gsk_path_builder_new.

```foundation
fn NewPathBuilder() PathBuilder
```

#### `NewPdfSurface`

/ cairo_pdf_surface_create: a PDF document whose first page measures width by height points.

```foundation
fn NewPdfSurface(path String, width f64, height f64) own ImageSurface
```

#### `NewPicture`

/ gtk_picture_new.

```foundation
fn NewPicture() Picture
```

#### `NewPictureForFile`

/ gtk_picture_new_for_file.

```foundation
fn NewPictureForFile(file String) Picture
```

#### `NewPictureForFilename`

/ gtk_picture_new_for_filename.

```foundation
fn NewPictureForFilename(filename String) Picture
```

#### `NewPictureForPaintable`

/ gtk_picture_new_for_paintable.

```foundation
fn NewPictureForPaintable(paintable IsPaintable) Picture
```

#### `NewPictureForResource`

/ gtk_picture_new_for_resource.

```foundation
fn NewPictureForResource(resourcePath String) Picture
```

#### `NewPopover`

/ gtk_popover_new: gtk_popover_init on a hidden native.

```foundation
fn NewPopover() Popover
```

#### `NewPopoverMenuBarFromModel`

/ gtk_popover_menu_bar_new_from_model.

```foundation
fn NewPopoverMenuBarFromModel(model IsMenuModel) PopoverMenuBar
```

#### `NewPopoverMenuFromModel`

/ gtk_popover_menu_new_from_model.

```foundation
fn NewPopoverMenuFromModel(model IsMenuModel) PopoverMenu
```

#### `NewPopoverMenuFromModelFull`

/ gtk_popover_menu_new_from_model_full.

```foundation
fn NewPopoverMenuFromModelFull(model IsMenuModel, flags u32) PopoverMenu
```

#### `NewProgressBar`

/ gtk_progress_bar_new.

```foundation
fn NewProgressBar() ProgressBar
```

#### `NewPropertyExpression`

```foundation
fn NewPropertyExpression(valueType String, property String, source Option<WidgetRef>, $getter fn(WidgetRef) Option<ContentValue>) own Expression
```

#### `NewRadialGradient`

/ cairo_pattern_create_radial: from the circle at cx0, cy0 of radius0 to the one at cx1, cy1 of radius1.

```foundation
fn NewRadialGradient(cx0 f64, cy0 f64, radius0 f64, cx1 f64, cy1 f64, radius1 f64) own Pattern
```

#### `NewRecentData`

/ Makes recent data with no name, description or groups.

```foundation
fn NewRecentData(mimeType String, appName String, appExec String) RecentData
```

#### `NewRecordingSurface`

/ cairo_recording_surface_create without extents: keeps what is drawn, to be drawn again at any size.

```foundation
fn NewRecordingSurface() own ImageSurface
```

#### `NewRectangleRegion`

```foundation
fn NewRectangleRegion(area RectangleInt) own Region
```

#### `NewRegion`

```foundation
fn NewRegion() own Region
```

#### `NewRevealer`

```foundation
fn NewRevealer() Revealer
```

#### `NewRgbTexture`

/ Creates a texture from RGB or straight alpha RGBA rows, with optional row padding.

```foundation
fn NewRgbTexture(data Bytes, width i32, height i32, stride i32, alpha bool) Option<Texture>
```

#### `NewScale`

/ gtk_scale_new.

```foundation
fn NewScale(orientation Orientation, adjustment Option<Adjustment>) Scale
```

#### `NewScaleButton`

/ gtk_scale_button_new.

```foundation
fn NewScaleButton(min f64, max f64, step f64, icons [String]) ScaleButton
```

#### `NewScaleWithRange`

/ gtk_scale_new_with_range: the digits follow the step.

```foundation
fn NewScaleWithRange(orientation Orientation, min f64, max f64, step f64) Scale
```

#### `NewScrollInfo`

/ gtk_scroll_info_new.

```foundation
fn NewScrollInfo() ScrollInfo
```

#### `NewScrollbar`

```foundation
fn NewScrollbar(orientation Orientation, adjustment Option<Adjustment>) Scrollbar
```

#### `NewScrolledWindow`

/ gtk_scrolled_window_new.

```foundation
fn NewScrolledWindow() ScrolledWindow
```

#### `NewSearchBar`

/ gtk_search_bar_new.

```foundation
fn NewSearchBar() SearchBar
```

#### `NewSearchEntry`

/ gtk_search_entry_new.

```foundation
fn NewSearchEntry() SearchEntry
```

#### `NewSeparator`

/ gtk_separator_new.

```foundation
fn NewSeparator(orientation Orientation) Separator
```

#### `NewSettingsBindGuard`

```foundation
fn NewSettingsBindGuard() SettingsBindGuard
```

#### `NewShortcut`

/ gtk_shortcut_new.

```foundation
fn NewShortcut(trigger IsShortcutTrigger, actionValue IsShortcutAction) Shortcut
```

#### `NewShortcutController`

/ gtk_shortcut_controller_new.

```foundation
fn NewShortcutController() ShortcutController
```

#### `NewShortcutLabel`

/ gtk_shortcut_label_new.

```foundation
fn NewShortcutLabel(accelerator String) ShortcutLabel
```

#### `NewShortcutTriggerParseString`

/ gtk_shortcut_trigger_parse_string; a string that does not parse gives the never trigger.

```foundation
fn NewShortcutTriggerParseString(value String) ShortcutTrigger
```

#### `NewSignalListItemFactory`

/ gtk_signal_list_item_factory_new.

```foundation
fn NewSignalListItemFactory() SignalListItemFactory
```

#### `NewSimpleAction`

/ g_simple_action_new: parameterType is a basic GVariant type string such as "s", or nothing.

```foundation
fn NewSimpleAction(name String, parameterType Option<String>) SimpleAction
```

#### `NewSimpleActionStateful`

/ g_simple_action_new_stateful.

```foundation
fn NewSimpleActionStateful(name String, parameterType Option<String>, initial Variant) SimpleAction
```

#### `NewSingleSelection`

/ gtk_single_selection_new.

```foundation
fn NewSingleSelection(model IsListModel) SingleSelection
```

#### `NewSingleSelectionEmpty`

/ gtk_single_selection_new with no model.

```foundation
fn NewSingleSelectionEmpty() SingleSelection
```

#### `NewSizeGroup`

/ gtk_size_group_new.

```foundation
fn NewSizeGroup(mode SizeGroupMode) SizeGroup
```

#### `NewSnapshot`

/ gtk_snapshot_new, a recorder independent of widget draw callbacks.

```foundation
fn NewSnapshot() own Snapshot
```

#### `NewSolidPattern`

/ cairo_pattern_create_rgba.

```foundation
fn NewSolidPattern(red f64, green f64, blue f64, alpha f64) own Pattern
```

#### `NewSortListModel`

/ gtk_sort_list_model_new.

```foundation
fn NewSortListModel(model IsListModel, sorter IsSorter) SortListModel
```

#### `NewSpinButton`

/ gtk_spin_button_new.

```foundation
fn NewSpinButton(adjustment Adjustment, climbRate f64, digits u32) SpinButton
```

#### `NewSpinButtonWithRange`

/ gtk_spin_button_new_with_range.

```foundation
fn NewSpinButtonWithRange(min f64, max f64, step f64) SpinButton
```

#### `NewSpinner`

/ gtk_spinner_new, with gtk_spinner_map and gtk_spinner_unmap as the first handlers of map and unmap.

```foundation
fn NewSpinner() Spinner
```

#### `NewStack`

```foundation
fn NewStack() Stack
```

#### `NewStackSwitcher`

/ gtk_stack_switcher_new: a linked horizontal box of tab buttons.

```foundation
fn NewStackSwitcher() StackSwitcher
```

#### `NewStringFilter`

/ gtk_string_filter_new with the string of a GtkStringObject item as expression.

```foundation
fn NewStringFilter() StringFilter
```

#### `NewStringList`

/ gtk_string_list_new.

```foundation
fn NewStringList(strings [String]) StringList
```

#### `NewStringObject`

/ gtk_string_object_new.

```foundation
fn NewStringObject(string String) StringObject
```

#### `NewStroke`

/ gsk_stroke_new.

```foundation
fn NewStroke(lineWidth f64) Stroke
```

#### `NewSurfacePattern`

/ cairo_pattern_create_for_surface.

```foundation
fn NewSurfacePattern(surface ImageSurface) own Pattern
```

#### `NewSvgPicture`

/ Parses an SVG document; nothing when it is not one.

```foundation
fn NewSvgPicture(source String) Option<SvgPicture>
```

#### `NewSvgSurface`

/ cairo_svg_surface_create; an empty path keeps the document for SvgText.

```foundation
fn NewSvgSurface(path String, width f64, height f64) own ImageSurface
```

#### `NewSwitch`

/ gtk_switch_init.

```foundation
fn NewSwitch() Switch
```

#### `NewText`

/ gtk_text_new.

```foundation
fn NewText() Text
```

#### `NewTextBuffer`

/ gtk_text_buffer_new.

```foundation
fn NewTextBuffer(table Option<TextTagTable>) TextBuffer
```

#### `NewTextMark`

/ gtk_text_mark_new: a mark not yet in a buffer.

```foundation
fn NewTextMark(name String, leftGravity bool) TextMark
```

#### `NewTextTag`

/ gtk_text_tag_new.

```foundation
fn NewTextTag(name String) TextTag
```

#### `NewTextTagTable`

/ gtk_text_tag_table_new.

```foundation
fn NewTextTagTable() TextTagTable
```

#### `NewTextView`

/ gtk_text_view_new.

```foundation
fn NewTextView() TextView
```

#### `NewTextViewWithBuffer`

/ gtk_text_view_new_with_buffer.

```foundation
fn NewTextViewWithBuffer(buffer TextBuffer) TextView
```

#### `NewTextWithBuffer`

/ gtk_text_new_with_buffer.

```foundation
fn NewTextWithBuffer(buffer EntryBuffer) Text
```

#### `NewTextureFromBytes`

/ gdk_texture_new_from_bytes.

```foundation
fn NewTextureFromBytes(data Bytes) Result<Texture, TextureError>
```

#### `NewTextureFromBytesAt`

/ gdk_texture_new_from_bytes, with an SVG drawn at the size where it fits width by height, or covers it.

```foundation
fn NewTextureFromBytesAt(data Bytes, width i32, height i32, cover bool) Result<Texture, TextureError>
```

#### `NewTextureFromFilename`

/ gdk_texture_new_from_filename.

```foundation
fn NewTextureFromFilename(path String) Result<Texture, TextureError>
```

#### `NewTextureFromFilenameAt`

/ gdk_texture_new_from_filename, with an SVG drawn at the size where it fits width by height, or covers it.

```foundation
fn NewTextureFromFilenameAt(path String, width i32, height i32, cover bool) Result<Texture, TextureError>
```

#### `NewToggleButton`

/ gtk_toggle_button_init on top of gtk_button_init: the toggle class.

```foundation
fn NewToggleButton() ToggleButton
```

#### `NewToggleButtonWithLabel`

```foundation
fn NewToggleButtonWithLabel(label String) ToggleButton
```

#### `NewToggleButtonWithMnemonic`

```foundation
fn NewToggleButtonWithMnemonic(label String) ToggleButton
```

#### `NewTransform`

/ The identity GskTransform.

```foundation
fn NewTransform() Transform
```

#### `NewTreeExpander`

```foundation
fn NewTreeExpander() TreeExpander
```

#### `NewTreeListModel`

```foundation
fn NewTreeListModel(root IsListModel, passthrough bool, autoexpand bool, $create fn($ModelItem) Option<ListModel>) TreeListModel
```

#### `NewTypesetLayout`

/ A layout whose base direction is left to right, or right to left, whatever the text starts with.

```foundation
fn NewTypesetLayout(rtl bool) TypesetLayout
```

#### `NewUriLauncher`

/ gtk_uri_launcher_new.

```foundation
fn NewUriLauncher(uri String) UriLauncher
```

#### `NewVideo`

/ gtk_video_new.

```foundation
fn NewVideo() Video
```

#### `NewVideoForFile`

/ gtk_video_new_for_file.

```foundation
fn NewVideoForFile(file String) Video
```

#### `NewVideoForFilename`

/ gtk_video_new_for_filename.

```foundation
fn NewVideoForFilename(filename String) Video
```

#### `NewVideoForMediaStream`

/ gtk_video_new_for_media_stream.

```foundation
fn NewVideoForMediaStream(stream IsMediaStream) Video
```

#### `NewVideoForResource`

/ gtk_video_new_for_resource.

```foundation
fn NewVideoForResource(resourcePath String) Video
```

#### `NewViewport`

```foundation
fn NewViewport(hadjustment Option<Adjustment>, vadjustment Option<Adjustment>) Viewport
```

#### `NewWidgetPaintable`

/ gtk_widget_paintable_new.

```foundation
fn NewWidgetPaintable(widget Widget) WidgetPaintable
```

#### `NewWindow`

```foundation
fn NewWindow() Window
```

#### `NewWindowControls`

/ gtk_window_controls_new: empty and on the start side until set otherwise, never focusable.

```foundation
fn NewWindowControls(side PackType) WindowControls
```

#### `NewWindowGroup`

/ gtk_window_group_new. The default window group has ID zero.

```foundation
fn NewWindowGroup() WindowGroup
```

#### `NewWindowHandle`

```foundation
fn NewWindowHandle() WindowHandle
```

#### `NextSibling`

```foundation
fn NextSibling(widget Widget) Option<WidgetRef>
```

#### `NoSelectionType`

```foundation
fn NoSelectionType() usize
```

#### `NoWidget`

/ A handle that names no widget; every method on it does nothing.

```foundation
fn NoWidget() WidgetRef
```

#### `NodeStride`

```foundation
fn NodeStride() i32
```

#### `NotebookOf`

/ GTK_NOTEBOOK: the notebook behind a widget handle, when it is one.

```foundation
fn NotebookOf(widget Widget) Option<Notebook>
```

#### `NotebookType`

```foundation
fn NotebookType() usize
```

#### `NothingActionGet`

/ gtk_nothing_action_get.

```foundation
fn NothingActionGet() ShortcutAction
```

#### `OnWidgetMapped`

/ g_signal_add_emission_hook on GtkWidget::map: handler runs with every widget that maps, before its own ::map
/ handlers, until the subscription is cancelled.

```foundation
fn OnWidgetMapped($handler fn(WidgetRef) void) Subscription
```

#### `OpenFontFile`

/ Opens a font for private use without adding it to the desktop font map.

```foundation
fn OpenFontFile(path String) Option<FontFile>
```

#### `OpenVulkan`

```foundation
fn OpenVulkan(displayAddress u64, surfaceAddress u64, width u32, height u32, shared u64) Option<VulkanRenderer>
```

#### `OutsetShadowNode`

/ An outset box-shadow cast by box.

```foundation
fn OutsetShadowNode(box RoundedBox, offsetX f32, offsetY f32, spread f32, blur f32, color Rgba, clip NodeClip) GpuNode
```

#### `OverlayType`

```foundation
fn OverlayType() usize
```

#### `OverlayTypeId`

```foundation
fn OverlayTypeId() usize
```

#### `PaintableStaticContents`

/ GDK_PAINTABLE_STATIC_CONTENTS.

```foundation
fn PaintableStaticContents() u32
```

#### `PaintableStaticSize`

/ GDK_PAINTABLE_STATIC_SIZE.

```foundation
fn PaintableStaticSize() u32
```

#### `PaintableType`

/ The type id of GdkPaintable.

```foundation
fn PaintableType() usize
```

#### `PanedOf`

/ The paned behind a widget handle, when it is one.

```foundation
fn PanedOf(widget Widget) Option<Paned>
```

#### `PanedType`

```foundation
fn PanedType() usize
```

#### `PanelClear`

```foundation
fn PanelClear() VkClearValue
```

#### `PangoScale`

/ PANGO_SCALE: pango units per device unit.

```foundation
fn PangoScale() i32
```

#### `PaperSizeGetDefault`

/ GTK's default paper size for the process environment's LC_PAPER locale.

```foundation
fn PaperSizeGetDefault() String
```

#### `ParseFontDescription`

/ pango_font_description_from_string: a family list, style words and a size in points or with px in pixels.

```foundation
fn ParseFontDescription(value String) FontDescription
```

#### `ParseMarkup`

```foundation
fn ParseMarkup(source String, mnemonic bool) ParsedMarkup
```

#### `ParseRgba`

/ gdk_rgba_parse.

```foundation
fn ParseRgba(spec String) Option<Rgba>
```

#### `PasswordEntryType`

```foundation
fn PasswordEntryType() usize
```

#### `PickFlagsDefault`

```foundation
fn PickFlagsDefault() u32
```

#### `PictureOrientation`

/ The EXIF orientation of a JPEG file, from 1, upright, to 8; 1 for other files.

```foundation
fn PictureOrientation(data Bytes) i32
```

#### `PictureType`

/ The type id of GtkPicture.

```foundation
fn PictureType() usize
```

#### `PopoverGetPointingTo`

/ gtk_popover_get_pointing_to: report whether the area was set or came from the parent.

```foundation
fn PopoverGetPointingTo(popover IsPopover) PopoverPointingToResult
```

#### `PopoverMenuBarOf`

/ GTK_POPOVER_MENU_BAR: the menu bar behind a widget handle, when it is one.

```foundation
fn PopoverMenuBarOf(widget Widget) Option<PopoverMenuBar>
```

#### `PopoverMenuBarType`

```foundation
fn PopoverMenuBarType() usize
```

#### `PopoverMenuFlagsNested`

/ GTK_POPOVER_MENU_NESTED.

```foundation
fn PopoverMenuFlagsNested() u32
```

#### `PopoverMenuFlagsSliding`

/ GTK_POPOVER_MENU_SLIDING.

```foundation
fn PopoverMenuFlagsSliding() u32
```

#### `PopoverMenuOf`

/ GTK_POPOVER_MENU: the popover menu behind a widget handle, when it is one.

```foundation
fn PopoverMenuOf(widget Widget) Option<PopoverMenu>
```

#### `PopoverMenuType`

```foundation
fn PopoverMenuType() usize
```

#### `PopoverOf`

/ GTK_POPOVER: the popover behind a widget handle, when it is one.

```foundation
fn PopoverOf(widget Widget) Option<Popover>
```

#### `PopoverType`

```foundation
fn PopoverType() usize
```

#### `PriorityDefault`

/ G_PRIORITY_DEFAULT, the priority of timeouts and of input.

```foundation
fn PriorityDefault() i32
```

#### `PriorityDefaultIdle`

/ G_PRIORITY_DEFAULT_IDLE.

```foundation
fn PriorityDefaultIdle() i32
```

#### `PriorityHigh`

/ G_PRIORITY_HIGH.

```foundation
fn PriorityHigh() i32
```

#### `PriorityHighIdle`

/ G_PRIORITY_HIGH_IDLE.

```foundation
fn PriorityHighIdle() i32
```

#### `PriorityLow`

/ G_PRIORITY_LOW.

```foundation
fn PriorityLow() i32
```

#### `ProbeImageSize`

/ Reads the dimensions of PNG, JPEG, WebP or SVG without decoding its pixels.

```foundation
fn ProbeImageSize(file String) Option<ImageSize>
```

#### `ProbeMain`

/ Runs the toolkit probes behind sit-core: CSS, Wayland, text, Vulkan, loop, IME, app scenes and SVG.

```foundation
fn ProbeMain(args [String]) i32
```

#### `ProcessExitStatus`

/ WEXITSTATUS.

```foundation
fn ProcessExitStatus(status i32) i32
```

#### `ProcessIfExited`

/ WIFEXITED.

```foundation
fn ProcessIfExited(status i32) bool
```

#### `ProcessIfSignaled`

/ WIFSIGNALED.

```foundation
fn ProcessIfSignaled(status i32) bool
```

#### `ProcessTermSig`

/ WTERMSIG.

```foundation
fn ProcessTermSig(status i32) i32
```

#### `ProgressBarOf`

/ The progress bar behind a widget handle, when it is one.

```foundation
fn ProgressBarOf(widget Widget) Option<ProgressBar>
```

#### `ProgressBarType`

/ The type code of GtkProgressBar, for consumers that test a widget's type.

```foundation
fn ProgressBarType() usize
```

#### `ProjectedGroupNode`

/ An offscreen group drawn through a 3D transform: corner x, y in window coordinates after the
/ perspective divide, and each corner's w, in the order top-left, top-right, bottom-right,
/ bottom-left of the group.

```foundation
fn ProjectedGroupNode(cornersX [4]f32, cornersY [4]f32, cornersW [4]f32, pixelWidth f32, pixelHeight f32, group u64, clip NodeClip) GpuNode
```

#### `QueueAllocate`

```foundation
fn QueueAllocate(widget Widget) void
```

#### `QueueDraw`

```foundation
fn QueueDraw(widget Widget) void
```

#### `QueueResize`

```foundation
fn QueueResize(widget Widget) void
```

#### `RaiseUnixSignalDefault`

/ signal(signum, SIG_DFL) followed by raise(signum): ends the process the way the signal would have without a
/ handler, after the handler has done its own work.

```foundation
fn RaiseUnixSignalDefault(signum i32) void
```

#### `RangeFromWidget`

/ The GtkRange behind a widget handle: a range or a scale, never a spin button or a scrollbar.

```foundation
fn RangeFromWidget(widget Widget) Option<Range>
```

#### `RangeOf`

/ A range handle for a widget that is a GtkRange.

```foundation
fn RangeOf(id WidgetId) Range
```

#### `RangeType`

/ The type code of GtkRange, for consumers that test a widget's type.

```foundation
fn RangeType() usize
```

#### `ReadbackVulkan`

```foundation
fn ReadbackVulkan(&renderer VulkanRenderer, request ReadbackRequest) ReadbackResult
```

#### `RecentManagerGetDefault`

/ gtk_recent_manager_get_default: the per-thread manager of $XDG_DATA_HOME/recently-used.xbel.

```foundation
fn RecentManagerGetDefault() Option<RecentManager>
```

#### `RegionContainsPoint`

```foundation
fn RegionContainsPoint(&region Region, x i32, y i32) bool
```

#### `RegionExtents`

```foundation
fn RegionExtents(&region Region) RectangleInt
```

#### `RegionIntersect`

```foundation
fn RegionIntersect(&region Region, &other Region) void
```

#### `RegionIsEmpty`

```foundation
fn RegionIsEmpty(&region Region) bool
```

#### `RegionRectangle`

```foundation
fn RegionRectangle(&region Region, index i32) Option<RectangleInt>
```

#### `RegionRectangleCount`

```foundation
fn RegionRectangleCount(&region Region) i32
```

#### `RegionSubtractRectangle`

```foundation
fn RegionSubtractRectangle(&region Region, cut RectangleInt) i32
```

#### `RegionTranslate`

```foundation
fn RegionTranslate(&region Region, dx i32, dy i32) void
```

#### `RegionUnionRectangle`

```foundation
fn RegionUnionRectangle(&region Region, area RectangleInt) i32
```

#### `RegisterMediaFileExtension`

/ g_io_extension_point_implement on the gtk-media-file extension point.

```foundation
fn RegisterMediaFileExtension(name String, priority i32, typeName String, $create fn() own MediaStreamImplementation) void
```

#### `ReleaseActionGroup`

/ Gives an action group back at the next turn of the loop, unless a widget holds it: the group ends with its handlers
/ and with the actions that are in no other group.

```foundation
fn ReleaseActionGroup(group ActionGroup) void
```

#### `ReleaseChildren`

/ ReleaseWidget for every child widget has now. Called before a container is emptied, it ends the children nothing
/ took over by the next turn of the loop.

```foundation
fn ReleaseChildren(widget Widget) void
```

#### `ReleaseMenu`

/ Gives a menu the application made back at the next turn of the loop: its items and handlers end. The menus it links
/ stay, and so does a menu a popover shows. Nothing may link or show it afterwards.

```foundation
fn ReleaseMenu(menu Menu) void
```

#### `ReleaseMenuItem`

/ Gives a menu item back, once a menu holds its copy.

```foundation
fn ReleaseMenuItem(item MenuItem) void
```

#### `ReleasePaintable`

/ Gives a paintable the application created back to the toolkit: it goes away with the last widget or paintable
/ that shows it, at once when none does. The handle must not be used to show it again.

```foundation
fn ReleasePaintable(paintable IsPaintable) void
```

#### `ReleaseWidget`

/ The last g_object_unref of a widget taken out of its parent: at the next turn of the loop the widget and its children
/ end, ::destroy runs and their handlers go, unless the widget has a parent again by then.

```foundation
fn ReleaseWidget(widget Widget) void
```

#### `RemoveSource`

/ g_source_remove: whether a live source had that id.

```foundation
fn RemoveSource(id u32) bool
```

#### `RemoveTickCallback`

```foundation
fn RemoveTickCallback(widget Widget, id u32) void
```

#### `RenderLoop`

/ The render thread: asks the UI thread for a frame whenever the GPU can take one.

```foundation
task RenderLoop(shared u64, gate u64, display u64, surface u64, key i32, $frames Receiver<RenderFrame>, $ready Sender<i32>) void
```

#### `RenderLoopWithReadback`

```foundation
task RenderLoopWithReadback(shared u64, gate u64, display u64, surface u64, key i32, $frames Receiver<RenderFrame>, $ready Sender<i32>, $readback Receiver<ReadbackRequest>) void
```

#### `RendererRenderTexture`

```foundation
fn RendererRenderTexture(renderer Renderer, node RenderNode, viewport RenderViewport) Option<Texture>
```

#### `ResponseCancel`

/ GTK_RESPONSE_CANCEL.

```foundation
fn ResponseCancel() i32
```

#### `ResponseClose`

/ GTK_RESPONSE_CLOSE.

```foundation
fn ResponseClose() i32
```

#### `ResponseDeleteEvent`

/ GTK_RESPONSE_DELETE_EVENT.

```foundation
fn ResponseDeleteEvent() i32
```

#### `ResponseNone`

/ GTK_RESPONSE_NONE.

```foundation
fn ResponseNone() i32
```

#### `ResponseOk`

/ GTK_RESPONSE_OK.

```foundation
fn ResponseOk() i32
```

#### `RevealerOf`

/ The revealer behind a widget handle, when it is one.

```foundation
fn RevealerOf(widget Widget) Option<Revealer>
```

#### `RevealerType`

```foundation
fn RevealerType() usize
```

#### `ScaleButtonType`

/ The type of ScaleButton.

```foundation
fn ScaleButtonType() usize
```

#### `ScaleOf`

/ The scale behind a widget handle, when it is one.

```foundation
fn ScaleOf(widget Widget) Option<Scale>
```

#### `ScaleType`

/ The type code of GtkScale, for consumers that test a widget's type.

```foundation
fn ScaleType() usize
```

#### `ScheduleBackendTimeout`

/ g_timeout_add for an implementation: its Timeout runs every milliseconds while it returns true.

```foundation
fn ScheduleBackendTimeout(stream MediaStream, milliseconds u32) u32
```

#### `ScrollableOf`

```foundation
fn ScrollableOf(widget Widget) Option<Scrollable>
```

#### `ScrollbarOf`

```foundation
fn ScrollbarOf(id WidgetId) Scrollbar
```

#### `ScrollbarType`

```foundation
fn ScrollbarType() usize
```

#### `ScrolledWindowType`

```foundation
fn ScrolledWindowType() usize
```

#### `SearchBarOf`

/ The search bar behind a widget handle, when it is one.

```foundation
fn SearchBarOf(widget Widget) Option<SearchBar>
```

#### `SearchBarType`

```foundation
fn SearchBarType() usize
```

#### `SearchEntryType`

```foundation
fn SearchEntryType() usize
```

#### `SeatCapabilityKeyboard`

```foundation
fn SeatCapabilityKeyboard() u32
```

#### `SeatCapabilityPointer`

```foundation
fn SeatCapabilityPointer() u32
```

#### `SeatCapabilityTabletPad`

```foundation
fn SeatCapabilityTabletPad() u32
```

#### `SeatCapabilityTabletStylus`

```foundation
fn SeatCapabilityTabletStylus() u32
```

#### `SeatCapabilityTouch`

```foundation
fn SeatCapabilityTouch() u32
```

#### `SelectionModelOf`

/ The selection model handle for a list model when it is one.

```foundation
fn SelectionModelOf(model IsListModel) Option<SelectionModel>
```

#### `SetAccessiblePlug`

/ Puts the accessible tree of another process below a widget, as the only child assistive tools see.
/ An empty bus name takes it away.

```foundation
fn SetAccessiblePlug(widget Widget, busName String, objectPath String) void
```

#### `SetApplicationName`

/ g_set_application_name: the localized name shown to the user.

```foundation
fn SetApplicationName(name String) void
```

#### `SetLabelFontFile`

/ Sets the private font map and the font-description attribute on this label.

```foundation
fn SetLabelFontFile(label Label, file FontFile, points f64) void
```

#### `SetParent`

```foundation
fn SetParent(widget Widget, parent Widget) void
```

#### `SetProgramName`

/ g_set_prgname.

```foundation
fn SetProgramName(name String) void
```

#### `SetVisualClip`

/ sit_widget_set_visual_clip with a typed rounded rectangle. None clears the clip.

```foundation
fn SetVisualClip(widget Widget, clip Option<RoundedBox>) bool
```

#### `SetVisualOpacity`

```foundation
fn SetVisualOpacity(widget Widget, opacity f64) bool
```

#### `SetVisualTransform`

```foundation
fn SetVisualTransform(widget Widget, transform Option<Transform>) bool
```

#### `SetWidgetBooleanProperty`

/ g_object_set of a boolean property of a widget.

```foundation
fn SetWidgetBooleanProperty(widget Widget, name String, value bool) void
```

#### `SetWidgetGlass`

```foundation
fn SetWidgetGlass(widget Widget, glass Option<Glass>) bool
```

#### `SettingDelivered`

/ Whether the portal delivered the setting, rather than its fallback standing in.

```foundation
fn SettingDelivered(&settings displaySettings, setting String) bool
```

#### `SettingNumber`

/ An integer, enum or boolean setting, when the portal supplies settings.

```foundation
fn SettingNumber(&settings displaySettings, setting String) Option<i32>
```

#### `SettingText`

/ A string setting, when the portal supplies settings.

```foundation
fn SettingText(&settings displaySettings, setting String) Option<String>
```

#### `SettingTextScale`

/ org.gnome.desktop.interface text-scaling-factor, or 1 when the portal gave none.

```foundation
fn SettingTextScale(&settings displaySettings) f64
```

#### `SettingsBind`

/ g_settings_bind: keeps a key and a widget property in step until the widget is destroyed. Boolean keys bind to
/ boolean properties, numeric keys to numeric ones; with SET and without NO_SENSITIVITY the widget follows the
/ writability of the key.

```foundation
fn SettingsBind(settings Settings, key String, object Widget, property String, flags u32) void
```

#### `SettingsBindDefault`

/ G_SETTINGS_BIND_DEFAULT.

```foundation
fn SettingsBindDefault() u32
```

#### `SettingsBindGet`

/ G_SETTINGS_BIND_GET.

```foundation
fn SettingsBindGet() u32
```

#### `SettingsBindGetNoChanges`

/ G_SETTINGS_BIND_GET_NO_CHANGES.

```foundation
fn SettingsBindGetNoChanges() u32
```

#### `SettingsBindInvertBoolean`

/ G_SETTINGS_BIND_INVERT_BOOLEAN.

```foundation
fn SettingsBindInvertBoolean() u32
```

#### `SettingsBindNoSensitivity`

/ G_SETTINGS_BIND_NO_SENSITIVITY.

```foundation
fn SettingsBindNoSensitivity() u32
```

#### `SettingsBindSet`

/ G_SETTINGS_BIND_SET.

```foundation
fn SettingsBindSet() u32
```

#### `SettingsGetDefault`

/ The settings of the default display.

```foundation
fn SettingsGetDefault() Option<Settings>
```

#### `SettingsGetForDisplay`

/ gtk_settings_get_for_display.

```foundation
fn SettingsGetForDisplay(display Display) Settings
```

#### `SettingsHasProperty`

```foundation
fn SettingsHasProperty(name String) bool
```

#### `ShouldLayout`

```foundation
fn ShouldLayout(widget Widget) bool
```

#### `ShowLayout`

/ pango_cairo_show_layout: the layout drawn with the current source, its top left at the current point.

```foundation
fn ShowLayout(canvas Canvas, &layout Layout) void
```

#### `ShowLayoutLine`

/ pango_cairo_show_layout_line: one line of the layout with its baseline at the current point.

```foundation
fn ShowLayoutLine(canvas Canvas, &layout Layout, line i32) void
```

#### `ShowTypeset`

/ pango_cairo_show_layout: the whole text with its top left at the current point.

```foundation
fn ShowTypeset(canvas Canvas, &layout TypesetLayout) void
```

#### `ShowTypesetLine`

/ pango_cairo_show_layout_line: one line with its left end and baseline at the current point.

```foundation
fn ShowTypesetLine(canvas Canvas, &layout TypesetLayout, line i32) void
```

#### `ShowUriFull`

/ gtk_show_uri_full.

```foundation
fn ShowUriFull(parent Option<Window>, uri String, timestamp u32, $cancellation Option<Cancellation>) Task<Result<bool, LaunchError>>
```

#### `SignalListItemFactoryType`

```foundation
fn SignalListItemFactoryType() usize
```

#### `SingleSelectionOf`

/ The single selection handle for a model when it is one.

```foundation
fn SingleSelectionOf(model IsListModel) Option<SingleSelection>
```

#### `SingleSelectionType`

```foundation
fn SingleSelectionType() usize
```

#### `SizeRequest`

```foundation
fn SizeRequest(widget Widget) [2]i32
```

#### `SizeRequestModeValue`

```foundation
fn SizeRequestModeValue(mode SizeRequestMode) i32
```

#### `SnapshotAppendBorder`

```foundation
fn SnapshotAppendBorder(snapshot Snapshot, outline WidgetBorderBox, widths [4]f64, colors [4]Rgba) void
```

#### `SnapshotAppendColor`

```foundation
fn SnapshotAppendColor(snapshot Snapshot, color Rgba, x f64, y f64, width f64, height f64) void
```

#### `SnapshotAppendGlass`

```foundation
fn SnapshotAppendGlass(snapshot Snapshot, outline WidgetBorderBox, glass Glass) bool
```

#### `SnapshotAppendInsetShadow`

```foundation
fn SnapshotAppendInsetShadow(snapshot Snapshot, outline WidgetBorderBox, color Rgba, dx f64, dy f64, spread f64, blur f64) void
```

#### `SnapshotAppendScaledTexture`

```foundation
fn SnapshotAppendScaledTexture(snapshot Snapshot, texture Texture, filter CanvasFilter, x f64, y f64, width f64, height f64) void
```

#### `SnapshotChild`

```foundation
fn SnapshotChild(snapshot Snapshot, child Widget) void
```

#### `SnapshotPop`

```foundation
fn SnapshotPop(snapshot Snapshot) void
```

#### `SnapshotPushBlur`

```foundation
fn SnapshotPushBlur(snapshot Snapshot, radius f64) void
```

#### `SnapshotPushClip`

```foundation
fn SnapshotPushClip(snapshot Snapshot, x f64, y f64, width f64, height f64) void
```

#### `SnapshotPushColorMatrix`

```foundation
fn SnapshotPushColorMatrix(snapshot Snapshot, matrix [16]f64, offset [4]f64) void
```

#### `SnapshotPushOpacity`

```foundation
fn SnapshotPushOpacity(snapshot Snapshot, opacity f64) void
```

#### `SnapshotPushRoundedClip`

```foundation
fn SnapshotPushRoundedClip(snapshot Snapshot, outline WidgetBorderBox) void
```

#### `SnapshotRestore`

```foundation
fn SnapshotRestore(snapshot Snapshot) void
```

#### `SnapshotRotate`

```foundation
fn SnapshotRotate(snapshot Snapshot, degrees f64) void
```

#### `SnapshotSave`

```foundation
fn SnapshotSave(snapshot Snapshot) void
```

#### `SnapshotScale`

```foundation
fn SnapshotScale(snapshot Snapshot, x f64, y f64) void
```

#### `SnapshotTranslate`

```foundation
fn SnapshotTranslate(snapshot Snapshot, x f64, y f64) void
```

#### `SpinButtonOf`

/ The spinbutton behind a widget handle, when it is one.

```foundation
fn SpinButtonOf(widget Widget) Option<SpinButton>
```

#### `SpinButtonType`

```foundation
fn SpinButtonType() usize
```

#### `SpinnerType`

/ The type code of GtkSpinner, for consumers that test a widget's type.

```foundation
fn SpinnerType() usize
```

#### `SquareBox`

```foundation
fn SquareBox(x f32, y f32, width f32, height f32) RoundedBox
```

#### `StackOf`

/ GTK_STACK: the stack behind a widget handle, when it is one.

```foundation
fn StackOf(widget Widget) Option<Stack>
```

#### `StackPageCount`

```foundation
fn StackPageCount(stack Stack) u32
```

#### `StackPageNameAt`

```foundation
fn StackPageNameAt(stack Stack, index u32) String
```

#### `StackPageOf`

```foundation
fn StackPageOf(item ModelItem) Option<StackPage>
```

#### `StackPageTitleAt`

```foundation
fn StackPageTitleAt(stack Stack, index u32) String
```

#### `StackPages`

```foundation
fn StackPages(stack Stack) StackPagesModel
```

#### `StackSwitcherType`

```foundation
fn StackSwitcherType() usize
```

#### `StackType`

```foundation
fn StackType() usize
```

#### `StateFlagsActive`

```foundation
fn StateFlagsActive() u32
```

#### `StateFlagsBackdrop`

```foundation
fn StateFlagsBackdrop() u32
```

#### `StateFlagsChecked`

```foundation
fn StateFlagsChecked() u32
```

#### `StateFlagsDirLtr`

```foundation
fn StateFlagsDirLtr() u32
```

#### `StateFlagsDirRtl`

```foundation
fn StateFlagsDirRtl() u32
```

#### `StateFlagsDropActive`

```foundation
fn StateFlagsDropActive() u32
```

#### `StateFlagsFocusVisible`

```foundation
fn StateFlagsFocusVisible() u32
```

#### `StateFlagsFocusWithin`

```foundation
fn StateFlagsFocusWithin() u32
```

#### `StateFlagsFocused`

```foundation
fn StateFlagsFocused() u32
```

#### `StateFlagsInconsistent`

```foundation
fn StateFlagsInconsistent() u32
```

#### `StateFlagsInsensitive`

```foundation
fn StateFlagsInsensitive() u32
```

#### `StateFlagsLink`

```foundation
fn StateFlagsLink() u32
```

#### `StateFlagsNormal`

```foundation
fn StateFlagsNormal() u32
```

#### `StateFlagsPrelight`

```foundation
fn StateFlagsPrelight() u32
```

#### `StateFlagsSelected`

```foundation
fn StateFlagsSelected() u32
```

#### `StateFlagsVisited`

```foundation
fn StateFlagsVisited() u32
```

#### `StopStride`

```foundation
fn StopStride() i32
```

#### `StringObjectType`

```foundation
fn StringObjectType() usize
```

#### `StyleContextAddProviderForDisplay`

/ _sit_style_cascade_add_provider: a provider added again moves behind every provider of the
/ same priority.

```foundation
fn StyleContextAddProviderForDisplay(display Display, provider CssProvider, priority u32) void
```

#### `StyleContextRemoveProviderForDisplay`

```foundation
fn StyleContextRemoveProviderForDisplay(display Display, provider CssProvider) void
```

#### `StyleProviderPriorityApplication`

```foundation
fn StyleProviderPriorityApplication() u32
```

#### `StyleProviderPriorityFallback`

```foundation
fn StyleProviderPriorityFallback() u32
```

#### `StyleProviderPrioritySettings`

```foundation
fn StyleProviderPrioritySettings() u32
```

#### `StyleProviderPriorityTheme`

```foundation
fn StyleProviderPriorityTheme() u32
```

#### `StyleProviderPriorityUser`

```foundation
fn StyleProviderPriorityUser() u32
```

#### `SwitchOf`

/ GTK_SWITCH: the switch behind a widget handle, when it is one.

```foundation
fn SwitchOf(widget Widget) Option<Switch>
```

#### `SwitchType`

```foundation
fn SwitchType() usize
```

#### `TextBufferApplyTag`

```foundation
fn TextBufferApplyTag(buffer TextBuffer, tag TextTag, start TextIter, end TextIter) void
```

#### `TextBufferApplyTagByName`

```foundation
fn TextBufferApplyTagByName(buffer TextBuffer, name String, start TextIter, end TextIter) void
```

#### `TextBufferConnectApplyTagAfter`

/ ::apply-tag, connected after the default handler.

```foundation
fn TextBufferConnectApplyTagAfter(buffer TextBuffer, $handler fn(TextTag, TextIter, TextIter) void) Subscription
```

#### `TextBufferConnectDeleteRange`

/ ::delete-range, before the default handler deletes.

```foundation
fn TextBufferConnectDeleteRange(buffer TextBuffer, $handler fn(TextIter, TextIter) void) Subscription
```

#### `TextBufferConnectInsertText`

/ ::insert-text, before the default handler inserts.

```foundation
fn TextBufferConnectInsertText(buffer TextBuffer, $handler fn(TextIter, String) void) Subscription
```

#### `TextBufferConnectInsertTextAfter`

/ ::insert-text, connected after the default handler: the place is the end of the new text.

```foundation
fn TextBufferConnectInsertTextAfter(buffer TextBuffer, $handler fn(TextIter, String) void) Subscription
```

#### `TextBufferConnectRemoveTagAfter`

/ ::remove-tag, connected after the default handler.

```foundation
fn TextBufferConnectRemoveTagAfter(buffer TextBuffer, $handler fn(TextTag, TextIter, TextIter) void) Subscription
```

#### `TextBufferCreateChildAnchor`

/ gtk_text_buffer_create_child_anchor.

```foundation
fn TextBufferCreateChildAnchor(buffer TextBuffer, at TextIter) TextChildAnchor
```

#### `TextBufferCreateMark`

```foundation
fn TextBufferCreateMark(buffer TextBuffer, at TextIter, leftGravity bool) TextMark
```

#### `TextBufferCreateNamedMark`

```foundation
fn TextBufferCreateNamedMark(buffer TextBuffer, name String, at TextIter, leftGravity bool) TextMark
```

#### `TextBufferDeleteRange`

```foundation
fn TextBufferDeleteRange(buffer TextBuffer, start TextIter, end TextIter) void
```

#### `TextBufferEndIter`

```foundation
fn TextBufferEndIter(buffer TextBuffer) TextIter
```

#### `TextBufferInsertAt`

```foundation
fn TextBufferInsertAt(buffer TextBuffer, at TextIter, value String) void
```

#### `TextBufferInsertMarkup`

/ gtk_text_buffer_insert_markup: inserts the text of a Pango markup at an iterator and gives it tags for its attributes.
/ Markup with an error inserts nothing. Returns the end of the inserted text.

```foundation
fn TextBufferInsertMarkup(buffer TextBuffer, at TextIter, markup String) TextIter
```

#### `TextBufferInsertPaintable`

/ gtk_text_buffer_insert_paintable.

```foundation
fn TextBufferInsertPaintable(buffer TextBuffer, at TextIter, paintable PaintableId) void
```

#### `TextBufferIterAtChildAnchor`

/ gtk_text_buffer_get_iter_at_child_anchor; a deleted anchor gives the start of the buffer.

```foundation
fn TextBufferIterAtChildAnchor(buffer TextBuffer, anchor TextChildAnchor) TextIter
```

#### `TextBufferIterAtLine`

/ gtk_text_buffer_get_iter_at_line.

```foundation
fn TextBufferIterAtLine(buffer TextBuffer, line i32) Option<TextIter>
```

#### `TextBufferIterAtLineOffset`

/ gtk_text_buffer_get_iter_at_line_offset: none past the last line or past the end of the line.

```foundation
fn TextBufferIterAtLineOffset(buffer TextBuffer, line i32, offset i32) Option<TextIter>
```

#### `TextBufferIterAtMark`

```foundation
fn TextBufferIterAtMark(buffer TextBuffer, mark TextMark) TextIter
```

#### `TextBufferIterAtOffset`

/ gtk_text_buffer_get_iter_at_offset: -1 or past the end gives the end.

```foundation
fn TextBufferIterAtOffset(buffer TextBuffer, offset i32) TextIter
```

#### `TextBufferMoveMark`

```foundation
fn TextBufferMoveMark(buffer TextBuffer, mark TextMark, at TextIter) void
```

#### `TextBufferPlaceCursor`

```foundation
fn TextBufferPlaceCursor(buffer TextBuffer, at TextIter) void
```

#### `TextBufferRangeText`

```foundation
fn TextBufferRangeText(buffer TextBuffer, start TextIter, end TextIter, hidden bool) String
```

#### `TextBufferRemoveAllTags`

```foundation
fn TextBufferRemoveAllTags(buffer TextBuffer, start TextIter, end TextIter) void
```

#### `TextBufferRemoveTag`

```foundation
fn TextBufferRemoveTag(buffer TextBuffer, tag TextTag, start TextIter, end TextIter) void
```

#### `TextBufferRemoveTagByName`

```foundation
fn TextBufferRemoveTagByName(buffer TextBuffer, name String, start TextIter, end TextIter) void
```

#### `TextBufferSelectRange`

```foundation
fn TextBufferSelectRange(buffer TextBuffer, insert TextIter, bound TextIter) void
```

#### `TextBufferStartIter`

```foundation
fn TextBufferStartIter(buffer TextBuffer) TextIter
```

#### `TextBufferText`

/ gtk_text_buffer_get_text over the whole buffer.

```foundation
fn TextBufferText(buffer TextBuffer) String
```

#### `TextBufferType`

```foundation
fn TextBufferType() usize
```

#### `TextIterBackwardChar`

/ gtk_text_iter_backward_char: false at the start.

```foundation
fn TextIterBackwardChar(iter TextIter) TextIterStep
```

#### `TextIterBackwardLine`

/ gtk_text_iter_backward_line: the start of the previous line; on the first line the start of it, true when that moved.

```foundation
fn TextIterBackwardLine(iter TextIter) TextIterStep
```

#### `TextIterBackwardWordStart`

/ gtk_text_iter_backward_word_start.

```foundation
fn TextIterBackwardWordStart(iter TextIter) TextIterStep
```

#### `TextIterChar`

/ gtk_text_iter_get_char: 0 at the end of the buffer.

```foundation
fn TextIterChar(iter TextIter) u32
```

#### `TextIterChildAnchor`

/ gtk_text_iter_get_child_anchor.

```foundation
fn TextIterChildAnchor(iter TextIter) Option<TextChildAnchor>
```

#### `TextIterCompare`

```foundation
fn TextIterCompare(first TextIter, second TextIter) i32
```

#### `TextIterEndsLine`

/ gtk_text_iter_ends_line: a carriage return, paragraph separator or the end, or a newline not after a carriage return of the same line.

```foundation
fn TextIterEndsLine(iter TextIter) bool
```

#### `TextIterEndsWord`

```foundation
fn TextIterEndsWord(iter TextIter) bool
```

#### `TextIterEqual`

```foundation
fn TextIterEqual(first TextIter, second TextIter) bool
```

#### `TextIterForwardChar`

/ gtk_text_iter_forward_char: false when it reaches the end.

```foundation
fn TextIterForwardChar(iter TextIter) TextIterStep
```

#### `TextIterForwardLine`

/ gtk_text_iter_forward_line: the start of the next line, or the end of the buffer on the last line.

```foundation
fn TextIterForwardLine(iter TextIter) TextIterStep
```

#### `TextIterForwardToAnyTagToggle`

```foundation
fn TextIterForwardToAnyTagToggle(iter TextIter) Option<TextIter>
```

#### `TextIterForwardToLineEnd`

/ gtk_text_iter_forward_to_line_end.

```foundation
fn TextIterForwardToLineEnd(iter TextIter) TextIterStep
```

#### `TextIterForwardToTagToggle`

```foundation
fn TextIterForwardToTagToggle(iter TextIter, tag TextTag) Option<TextIter>
```

#### `TextIterForwardWordEnd`

/ gtk_text_iter_forward_word_end.

```foundation
fn TextIterForwardWordEnd(iter TextIter) TextIterStep
```

#### `TextIterInRange`

/ gtk_text_iter_in_range: the start included, the end excluded.

```foundation
fn TextIterInRange(iter TextIter, start TextIter, end TextIter) bool
```

#### `TextIterInsideWord`

```foundation
fn TextIterInsideWord(iter TextIter) bool
```

#### `TextIterIsEnd`

```foundation
fn TextIterIsEnd(iter TextIter) bool
```

#### `TextIterLine`

```foundation
fn TextIterLine(iter TextIter) i32
```

#### `TextIterLineOffset`

```foundation
fn TextIterLineOffset(iter TextIter) i32
```

#### `TextIterOffset`

```foundation
fn TextIterOffset(iter TextIter) i32
```

#### `TextIterSetLineOffset`

/ gtk_text_iter_set_line_offset.

```foundation
fn TextIterSetLineOffset(iter TextIter, offset i32) TextIter
```

#### `TextIterStartsAnyTag`

```foundation
fn TextIterStartsAnyTag(iter TextIter) bool
```

#### `TextIterStartsLine`

```foundation
fn TextIterStartsLine(iter TextIter) bool
```

#### `TextIterStartsTag`

```foundation
fn TextIterStartsTag(iter TextIter, tag TextTag) bool
```

#### `TextIterStartsWord`

```foundation
fn TextIterStartsWord(iter TextIter) bool
```

#### `TextIterTagLanguage`

/ gtk_text_iter_get_language through the highest priority tag that sets one.

```foundation
fn TextIterTagLanguage(iter TextIter) String
```

#### `TextIterTags`

/ gtk_text_iter_get_tags: the tags on the character, lowest priority first.

```foundation
fn TextIterTags(iter TextIter) own List<TextTag>
```

#### `TextMarkType`

```foundation
fn TextMarkType() usize
```

#### `TextRunInk`

/ pango_glyph_string_extents for value laid out from x on baseline: the ink rectangle left, top, right, bottom,
/ or None when no glyph has ink, as gsk_text_node_new bounds a text node.

```foundation
fn TextRunInk(&face textFace, value String, x f64, baseline f64) Option<[4]f64>
```

#### `TextRunNodes`

/ Appends one glyph node per shaped glyph of value, pen starting at x on baseline, and returns the advance.
/ Positions snap to quarter pixels horizontally as cairo 1.18 does; the remainder picks the raster phase.

```foundation
fn TextRunNodes(&nodes nodeStore, &atlas GlyphAtlas, &face textFace, faceId u32, value String, x f64, baseline f64, color Rgba, clip NodeClip) f64
```

#### `TextRunNodesMapped`

/ TextRunNodes under a scale and translation that cairo folds into the CTM: glyphs shaped in user space are
/ positioned through map, rasterized by scaled at the device size, and emitted where map takes them.

```foundation
fn TextRunNodesMapped(&nodes nodeStore, &atlas GlyphAtlas, glyphs arena<shapedGlyph>, &scaled textFace, scaledId u32, x f64, baseline f64, color Rgba, clip NodeClip, map [4]f64) f64
```

#### `TextTagTableType`

```foundation
fn TextTagTableType() usize
```

#### `TextTagType`

```foundation
fn TextTagType() usize
```

#### `TextType`

```foundation
fn TextType() usize
```

#### `TextViewFollowWidth`

/ Asks for the height the whole text takes at the given width, as a wrapped label does, instead of the height of the last layout.

```foundation
fn TextViewFollowWidth(textView IsTextView, follow bool) void
```

#### `TextViewIterAtLocation`

/ gtk_text_view_get_iter_at_location: the position under a buffer point, when it is over text.

```foundation
fn TextViewIterAtLocation(textView IsTextView, x i32, y i32) Option<TextIter>
```

#### `TextViewIterLocation`

/ gtk_text_view_get_iter_location.

```foundation
fn TextViewIterLocation(textView IsTextView, iter TextIter) Rectangle
```

#### `TextViewLineAtY`

/ gtk_text_view_get_line_at_y.

```foundation
fn TextViewLineAtY(textView IsTextView, y i32) TextLineAt
```

#### `TextViewLineYrange`

/ gtk_text_view_get_line_yrange.

```foundation
fn TextViewLineYrange(textView IsTextView, iter TextIter) TextLineSpan
```

#### `TextViewOnSnapshotLayer`

/ The snapshot_layer vfunc: draw runs for the layer under the text and the one over it, in buffer coordinates.

```foundation
fn TextViewOnSnapshotLayer(textView IsTextView, $draw fn(TextViewLayer, Snapshot) void) void
```

#### `TextViewScrollToIter`

/ gtk_text_view_scroll_to_iter: scrolls at once, by the least needed or to the given alignment; false when it did not move.

```foundation
fn TextViewScrollToIter(textView IsTextView, iter TextIter, withinMargin f64, useAlign bool, xalign f64, yalign f64) bool
```

#### `TextViewSetTabStep`

/ Tab stops every step pixels: gtk_text_view_set_tabs with one stop in pixels at that place.

```foundation
fn TextViewSetTabStep(textView IsTextView, step i32) void
```

#### `TextViewSetTabWidth`

/ Tab stops every chars spaces of the view's font: gtk_text_view_set_tabs with one stop at that width.

```foundation
fn TextViewSetTabWidth(textView IsTextView, chars i32) void
```

#### `TextViewType`

```foundation
fn TextViewType() usize
```

#### `TextureNode`

/ A premultiplied image from the atlas at opacity.

```foundation
fn TextureNode(x f32, y f32, width f32, height f32, uv [4]f32, opacity f32, clip NodeClip) GpuNode
```

#### `TextureOf`

/ Returns a paintable as the texture it is, or nothing for other kinds of paintables.

```foundation
fn TextureOf(paintable IsPaintable) Option<Texture>
```

#### `TextureType`

/ The type id of GdkTexture.

```foundation
fn TextureType() usize
```

#### `ThemeAccent`

/ The accent colour in use as #rrggbb.

```foundation
fn ThemeAccent() String
```

#### `ThemeAccentForeground`

/ The foreground that reads on the accent colour, as #rrggbb.

```foundation
fn ThemeAccentForeground() String
```

#### `ThemeAppDark`

/ Tells whether applications look dark now, after any forced scheme.

```foundation
fn ThemeAppDark() bool
```

#### `ThemeBaseMode`

/ The colour mode the user picked, before any schedule.

```foundation
fn ThemeBaseMode() ThemeColorMode
```

#### `ThemeClearModeOverride`

/ Drops the colour mode picked with ThemeSetModeOverride.

```foundation
fn ThemeClearModeOverride() void
```

#### `ThemeEffectiveMode`

/ The colour mode in effect now, after the adaptive and night light schedules.

```foundation
fn ThemeEffectiveMode() ThemeColorMode
```

#### `ThemeFollowScheme`

/ Lets the application follow the system scheme again.

```foundation
fn ThemeFollowScheme() void
```

#### `ThemeFollowShellTone`

/ Makes the application follow the shell tone: dark unless the theme mode is fully light.

```foundation
fn ThemeFollowShellTone() void
```

#### `ThemeForceAccent`

/ Uses a #rrggbb accent colour whatever the system says.

```foundation
fn ThemeForceAccent(hex String) void
```

#### `ThemeForceScheme`

/ Makes the application dark or light whatever the system says.

```foundation
fn ThemeForceScheme(dark bool) void
```

#### `ThemeHoldDark`

/ Keeps the application dark while a window shows on a TV; each entering call holds it once
/ and each leaving call releases one hold.

```foundation
fn ThemeHoldDark(entering bool) void
```

#### `ThemeLowerButtons`

/ Marks the application as a Singularity.Application, whose button sheets the look lowers below
/ the application's own styles.

```foundation
fn ThemeLowerButtons(lowered bool) void
```

#### `ThemeOnChanged`

/ Calls handler after the look changes colours, scheme, accent or theme.

```foundation
fn ThemeOnChanged($handler fn() void) Subscription
```

#### `ThemeSetModeOverride`

/ Picks the colour mode where no desktop settings reach the application.

```foundation
fn ThemeSetModeOverride(mode ThemeColorMode) void
```

#### `ThemeShellDark`

/ Tells whether the shell is dark now: dark unless the theme mode is fully light.

```foundation
fn ThemeShellDark() bool
```

#### `ToggleButtonOf`

/ The toggle button behind a widget handle, when it is one.

```foundation
fn ToggleButtonOf(widget Widget) Option<ToggleButton>
```

#### `ToggleButtonType`

```foundation
fn ToggleButtonType() usize
```

#### `ToplevelStateAbove`

```foundation
fn ToplevelStateAbove() u32
```

#### `ToplevelStateBelow`

```foundation
fn ToplevelStateBelow() u32
```

#### `ToplevelStateBottomResizable`

```foundation
fn ToplevelStateBottomResizable() u32
```

#### `ToplevelStateBottomTiled`

```foundation
fn ToplevelStateBottomTiled() u32
```

#### `ToplevelStateFocused`

```foundation
fn ToplevelStateFocused() u32
```

#### `ToplevelStateFullscreen`

```foundation
fn ToplevelStateFullscreen() u32
```

#### `ToplevelStateLeftResizable`

```foundation
fn ToplevelStateLeftResizable() u32
```

#### `ToplevelStateLeftTiled`

```foundation
fn ToplevelStateLeftTiled() u32
```

#### `ToplevelStateMaximized`

```foundation
fn ToplevelStateMaximized() u32
```

#### `ToplevelStateMinimized`

```foundation
fn ToplevelStateMinimized() u32
```

#### `ToplevelStateRightResizable`

```foundation
fn ToplevelStateRightResizable() u32
```

#### `ToplevelStateRightTiled`

```foundation
fn ToplevelStateRightTiled() u32
```

#### `ToplevelStateSticky`

```foundation
fn ToplevelStateSticky() u32
```

#### `ToplevelStateSuspended`

```foundation
fn ToplevelStateSuspended() u32
```

#### `ToplevelStateTiled`

```foundation
fn ToplevelStateTiled() u32
```

#### `ToplevelStateTopResizable`

```foundation
fn ToplevelStateTopResizable() u32
```

#### `ToplevelStateTopTiled`

```foundation
fn ToplevelStateTopTiled() u32
```

#### `TransformScale`

```foundation
fn TransformScale(transform Transform, x f64, y f64) Transform
```

#### `TransformTranslate`

```foundation
fn TransformTranslate(transform Transform, x f64, y f64) Transform
```

#### `TreeListRowOf`

```foundation
fn TreeListRowOf(item ModelItem) Option<TreeListRow>
```

#### `TypesetGlyphPath`

/ The outline of one glyph of a run, where TypesetRunPath places it.

```foundation
fn TypesetGlyphPath(canvas Canvas, &layout TypesetLayout, line i32, run i32, glyph i32) void
```

#### `TypesetLinePath`

/ pango_cairo_layout_line_path.

```foundation
fn TypesetLinePath(canvas Canvas, &layout TypesetLayout, line i32) void
```

#### `TypesetPath`

/ pango_cairo_layout_path.

```foundation
fn TypesetPath(canvas Canvas, &layout TypesetLayout) void
```

#### `TypesetRunPath`

/ pango_cairo_glyph_string_path of one run of a line, the left end of the line at the current point.

```foundation
fn TypesetRunPath(canvas Canvas, &layout TypesetLayout, line i32, run i32) void
```

#### `UnicodeToKeyval`

/ gdk_unicode_to_keyval uses the legacy keysym when one exists.

```foundation
fn UnicodeToKeyval(codepoint u32) u32
```

#### `UniformBox`

/ Uniform corner radius clamped the way CSS scales overlapping radii.

```foundation
fn UniformBox(x f32, y f32, width f32, height f32, radius f32) RoundedBox
```

#### `UnixSignalAdd`

/ g_unix_signal_add_full: callback runs on the UI loop after signum is delivered (SIGHUP, SIGINT, SIGTERM,
/ SIGUSR1, SIGUSR2, SIGWINCH or SIGCONT), until it returns false or the source is removed; deliveries between
/ two dispatches coalesce. Zero for any other signal.

```foundation
fn UnixSignalAdd(priority i32, signum i32, $callback fn() bool) u32
```

#### `Unparent`

```foundation
fn Unparent(widget Widget) void
```

#### `UpdateAccessibleCaret`

/ gtk_accessible_text_update_caret_position for a custom widget; offset runs only when something listens.

```foundation
fn UpdateAccessibleCaret(accessible Widget, offset fn() i32) void
```

#### `UpdateAccessibleContents`

/ gtk_accessible_text_update_contents for a custom widget; an end of -1 is the end of the text and contents runs only when
/ something listens.

```foundation
fn UpdateAccessibleContents(accessible Widget, change AccessibleTextContentChange, start i32, end i32, contents fn(i32, i32) String) void
```

#### `UpdateAccessibleSelection`

/ gtk_accessible_text_update_selection_bound for a custom widget.

```foundation
fn UpdateAccessibleSelection(accessible Widget) void
```

#### `UpdateAccessibleText`

/ gtk_accessible_update_property with a string value (the call shape used for labels and value texts).

```foundation
fn UpdateAccessibleText(accessible Widget, property AccessibleProperty, value String) void
```

#### `UpdateLayout`

/ pango_cairo_update_layout: the layout follows the canvas when it is next measured or drawn.

```foundation
fn UpdateLayout(canvas Canvas, &layout Layout) void
```

#### `VideoOf`

/ The video behind a widget handle, when it is one.

```foundation
fn VideoOf(widget Widget) Option<Video>
```

#### `VideoType`

/ The type id of GtkVideo.

```foundation
fn VideoType() usize
```

#### `ViewportOf`

/ gtk_viewport_new: gtk_viewport_init then the construct adjustments.
/ Returns the viewport handle of a widget that is a viewport, or nothing.

```foundation
fn ViewportOf(widget Widget) Option<Viewport>
```

#### `ViewportType`

```foundation
fn ViewportType() usize
```

#### `VisitFontFamilies`

/ pango_font_map_list_families: hands every family with a scalable font to visit, a family once for every font of it,
/ then the generic names Pango adds.

```foundation
fn VisitFontFamilies(visit fn(String) void) void
```

#### `VisitFontFiles`

/ Hands the path of every font file of a family to visit; a file with several faces comes more than once.

```foundation
fn VisitFontFiles(family String, visit fn(String) void) void
```

#### `Warning`

/ g_warning in a caller's log domain.

```foundation
fn Warning(domain String, message String) void
```

#### `WaylandDisplayGetWlCompositor`

/ gdk_wayland_display_get_wl_compositor: borrowed for the lifetime of the display connection.

```foundation
fn WaylandDisplayGetWlCompositor(display Display) *void
```

#### `WaylandDisplayGetWlDisplay`

/ gdk_wayland_display_get_wl_display: borrowed for the lifetime of the display connection.

```foundation
fn WaylandDisplayGetWlDisplay(display Display) *void
```

#### `WaylandMonitorGetWlOutput`

/ gdk_wayland_monitor_get_wl_output: null once the monitor has been invalidated.

```foundation
fn WaylandMonitorGetWlOutput(monitor Monitor) *void
```

#### `WaylandSeatGetWlSeat`

/ gdk_wayland_seat_get_wl_seat: borrowed while the seat remains attached to the display.

```foundation
fn WaylandSeatGetWlSeat(seat Seat) *void
```

#### `WaylandSurfaceGetWlSurface`

/ gdk_wayland_surface_get_wl_surface: null once the surface has been destroyed.

```foundation
fn WaylandSurfaceGetWlSurface(surface Surface) *void
```

#### `WidgetActivateAction`

/ gtk_widget_activate_action without parameters.

```foundation
fn WidgetActivateAction(widget Widget, name String) bool
```

#### `WidgetBooleanProperty`

/ g_object_get of a boolean property of a widget; GtkWidget's own properties, then those of its class.

```foundation
fn WidgetBooleanProperty(widget Widget, name String) bool
```

#### `WidgetColor`

```foundation
fn WidgetColor(widget Widget) Rgba
```

#### `WidgetComputePoint`

```foundation
fn WidgetComputePoint(widget Widget, target Widget, x f64, y f64) Option<[2]f64>
```

#### `WidgetCreatePangoLayout`

```foundation
fn WidgetCreatePangoLayout(widget Widget, value String) Layout
```

#### `WidgetFrameRate`

/ The current frame rate, while the widget has a frame clock.

```foundation
fn WidgetFrameRate(widget Widget) Option<f64>
```

#### `WidgetHeight`

```foundation
fn WidgetHeight(widget Widget) i32
```

#### `WidgetOrigin`

```foundation
fn WidgetOrigin(widget Widget, target Widget) Option<WidgetPoint>
```

#### `WidgetPaintableType`

/ The type id of GtkWidgetPaintable.

```foundation
fn WidgetPaintableType() usize
```

#### `WidgetTextLayout`

```foundation
fn WidgetTextLayout(widget Widget, value String) Option<Layout>
```

#### `WidgetTypeId`

/ The type id of every widget, G_TYPE_WIDGET.

```foundation
fn WidgetTypeId() usize
```

#### `WidgetVisible`

```foundation
fn WidgetVisible(widget Widget) bool
```

#### `WidgetWidth`

```foundation
fn WidgetWidth(widget Widget) i32
```

#### `WindowControlsType`

```foundation
fn WindowControlsType() usize
```

#### `WindowFocus`

/ The widget that has the focus of window.

```foundation
fn WindowFocus(window Window) Option<WidgetRef>
```

#### `WindowGetDefaultIconName`

/ gtk_window_get_default_icon_name.

```foundation
fn WindowGetDefaultIconName() String
```

#### `WindowGetToplevels`

/ gtk_window_get_toplevels: every live window, in creation order.

```foundation
fn WindowGetToplevels() own List<Window>
```

#### `WindowSetDefaultIconName`

/ gtk_window_set_default_icon_name: every window without its own icon rebuilds its controls.

```foundation
fn WindowSetDefaultIconName(name String) void
```

#### `WindowSetInteractiveDebugging`

/ gtk_window_set_interactive_debugging.

```foundation
fn WindowSetInteractiveDebugging(enabled bool) void
```

#### `WindowType`

```foundation
fn WindowType() usize
```

#### `WindowTypeId`

```foundation
fn WindowTypeId() usize
```
