# Foundation API Reference

## Package `sit`

### Types

#### `ATContext`

Holds one reference to a native ATContext.

```foundation
struct ATContext
```

Implements: `IsATContext`.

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

#### `AboutDialog`

Holds one reference to a native AboutDialog.

```foundation
struct AboutDialog
```

Implements: `IsAboutDialog`.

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

#### `AcceleratorParseResult`

Holds the values returned by sit_accelerator_parse.

```foundation
struct AcceleratorParseResult
```

Fields:

- `AcceleratorKey u32`

  Holds the accelerator_key value.
- `AcceleratorMods u32`

  Holds the accelerator_mods value.

#### `Accessible`

Holds one reference to a native Accessible.

```foundation
struct Accessible
```

Implements: `IsAccessible`.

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

#### `AccessibleGetBoundsResult`

Holds the values returned by sit_accessible_get_bounds.

```foundation
struct AccessibleGetBoundsResult
```

Fields:

- `X i32`

  Holds the x value.
- `Y i32`

  Holds the y value.
- `Width i32`

  Holds the width value.
- `Height i32`

  Holds the height value.

#### `AccessibleHyperlink`

Holds one reference to a native AccessibleHyperlink.

```foundation
struct AccessibleHyperlink
```

Implements: `IsAccessibleHyperlink`.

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

#### `AccessibleHypertext`

Holds one reference to a native AccessibleHypertext.

```foundation
struct AccessibleHypertext
```

Implements: `IsAccessibleHypertext`.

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

#### `AccessibleRange`

Holds one reference to a native AccessibleRange.

```foundation
struct AccessibleRange
```

Implements: `IsAccessibleRange`.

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

#### `AccessibleText`

Holds one reference to a native AccessibleText.

```foundation
struct AccessibleText
```

Implements: `IsAccessibleText`.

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

#### `AccessibleTextRange`

A range inside the text of an accessible object.

```foundation
struct AccessibleTextRange
```

Fields:

- `Start usize`

  the start of the range, in characters
- `Length usize`

  the length of the range, in characters

#### `ActionBar`

Holds one reference to a native ActionBar.

```foundation
struct ActionBar
```

Implements: `IsActionBar`.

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

#### `Actionable`

Holds one reference to a native Actionable.

```foundation
struct Actionable
```

Implements: `IsActionable`.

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

#### `ActivateAction`

Holds one reference to a native ActivateAction.

```foundation
struct ActivateAction
```

Implements: `IsActivateAction`.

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

#### `Adjustment`

Holds one reference to a native Adjustment.

```foundation
struct Adjustment
```

Implements: `IsAdjustment`.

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

#### `AlertDialog`

Holds one reference to a native AlertDialog.

```foundation
struct AlertDialog
```

Implements: `IsAlertDialog`.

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

#### `AlternativeTrigger`

Holds one reference to a native AlternativeTrigger.

```foundation
struct AlternativeTrigger
```

Implements: `IsAlternativeTrigger`.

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

#### `AnyFilter`

Holds one reference to a native AnyFilter.

```foundation
struct AnyFilter
```

Implements: `IsAnyFilter`.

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

#### `Application`

Holds one reference to a native Application.

```foundation
struct Application
```

Implements: `IsApplication`.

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

###### `WindowAt`

Returns a retained window at this position in the application's list.

```foundation
fn WindowAt(self, index u32) Option<Window>
```

#### `ApplicationWindow`

Holds one reference to a native ApplicationWindow.

```foundation
struct ApplicationWindow
```

Implements: `IsApplicationWindow`.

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

#### `AspectFrame`

Holds one reference to a native AspectFrame.

```foundation
struct AspectFrame
```

Implements: `IsAspectFrame`.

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

#### `BinLayout`

Holds one reference to a native BinLayout.

```foundation
struct BinLayout
```

Implements: `IsBinLayout`.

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

#### `Bitset`

Holds one reference to a native Bitset.

```foundation
struct Bitset
```

Implements: `IsBitset`.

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

#### `BoolFilter`

Holds one reference to a native BoolFilter.

```foundation
struct BoolFilter
```

Implements: `IsBoolFilter`.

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

#### `Border`

Specifies a border around a rectangular area.

```foundation
struct Border
```

Fields:

- `Left i16`

  The width of the left border
- `Right i16`

  The width of the right border
- `Top i16`

  The width of the top border
- `Bottom i16`

  The width of the bottom border

#### `Box`

Holds one reference to a native Box.

```foundation
struct Box
```

Implements: `IsBox`.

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

#### `BoxLayout`

Holds one reference to a native BoxLayout.

```foundation
struct BoxLayout
```

Implements: `IsBoxLayout`.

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

#### `Buildable`

Holds one reference to a native Buildable.

```foundation
struct Buildable
```

Implements: `IsBuildable`.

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

#### `Builder`

Holds one reference to a native Builder.

```foundation
struct Builder
```

Implements: `IsBuilder`.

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

#### `BuilderCScope`

Holds one reference to a native BuilderCScope.

```foundation
struct BuilderCScope
```

Implements: `IsBuilderCScope`.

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

#### `BuilderListItemFactory`

Holds one reference to a native BuilderListItemFactory.

```foundation
struct BuilderListItemFactory
```

Implements: `IsBuilderListItemFactory`.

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

#### `BuilderScope`

Holds one reference to a native BuilderScope.

```foundation
struct BuilderScope
```

Implements: `IsBuilderScope`.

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

#### `Button`

Holds one reference to a native Button.

```foundation
struct Button
```

Implements: `IsButton`.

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

#### `CClosureExpression`

Holds one reference to a native CClosureExpression.

```foundation
struct CClosureExpression
```

Implements: `IsCClosureExpression`.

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

#### `Calendar`

Holds one reference to a native Calendar.

```foundation
struct Calendar
```

Implements: `IsCalendar`.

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

#### `CallbackAction`

Holds one reference to a native CallbackAction.

```foundation
struct CallbackAction
```

Implements: `IsCallbackAction`.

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

#### `CenterBox`

Holds one reference to a native CenterBox.

```foundation
struct CenterBox
```

Implements: `IsCenterBox`.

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

#### `CenterLayout`

Holds one reference to a native CenterLayout.

```foundation
struct CenterLayout
```

Implements: `IsCenterLayout`.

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

#### `ChannelValue`

Holds one reference to a native ChannelValue.

```foundation
struct ChannelValue
```

Implements: `IsChannelValue`.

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

#### `CheckButton`

Holds one reference to a native CheckButton.

```foundation
struct CheckButton
```

Implements: `IsCheckButton`.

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

#### `ClosureExpression`

Holds one reference to a native ClosureExpression.

```foundation
struct ClosureExpression
```

Implements: `IsClosureExpression`.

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

#### `ColorDialog`

Holds one reference to a native ColorDialog.

```foundation
struct ColorDialog
```

Implements: `IsColorDialog`.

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

#### `ColorDialogButton`

Holds one reference to a native ColorDialogButton.

```foundation
struct ColorDialogButton
```

Implements: `IsColorDialogButton`.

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

#### `ColumnView`

Holds one reference to a native ColumnView.

```foundation
struct ColumnView
```

Implements: `IsColumnView`.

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

#### `ColumnViewCell`

Holds one reference to a native ColumnViewCell.

```foundation
struct ColumnViewCell
```

Implements: `IsColumnViewCell`.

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

#### `ColumnViewColumn`

Holds one reference to a native ColumnViewColumn.

```foundation
struct ColumnViewColumn
```

Implements: `IsColumnViewColumn`.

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

#### `ColumnViewRow`

Holds one reference to a native ColumnViewRow.

```foundation
struct ColumnViewRow
```

Implements: `IsColumnViewRow`.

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

#### `ColumnViewSorter`

Holds one reference to a native ColumnViewSorter.

```foundation
struct ColumnViewSorter
```

Implements: `IsColumnViewSorter`.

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

#### `ColumnViewSorterGetNthSortColumnResult`

Holds the values returned by sit_column_view_sorter_get_nth_sort_column.

```foundation
struct ColumnViewSorterGetNthSortColumnResult
```

Fields:

- `SortOrder SortType`

  Holds the sort_order value.
- `Returned Option<ColumnViewColumn>`

  Holds the returned value.

#### `ConstantExpression`

Holds one reference to a native ConstantExpression.

```foundation
struct ConstantExpression
```

Implements: `IsConstantExpression`.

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

#### `CssLocation`

Points at a location inside a CSS stream.

```foundation
struct CssLocation
```

Fields:

- `Bytes usize`

  Holds bytes.
- `Chars usize`

  Holds chars.
- `Lines usize`

  Holds lines.
- `LineBytes usize`

  Holds line bytes.
- `LineChars usize`

  Holds line chars.

#### `CssProvider`

Holds one reference to a native CssProvider.

```foundation
struct CssProvider
```

Implements: `IsCssProvider`.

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

#### `CssSection`

Holds one reference to a native CssSection.

```foundation
struct CssSection
```

Implements: `IsCssSection`.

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

#### `CustomFilter`

Holds one reference to a native CustomFilter.

```foundation
struct CustomFilter
```

Implements: `IsCustomFilter`.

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

#### `CustomLayout`

Holds one reference to a native CustomLayout.

```foundation
struct CustomLayout
```

Implements: `IsCustomLayout`.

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

#### `CustomSorter`

Holds one reference to a native CustomSorter.

```foundation
struct CustomSorter
```

Implements: `IsCustomSorter`.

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

#### `DragIcon`

Holds one reference to a native DragIcon.

```foundation
struct DragIcon
```

Implements: `IsDragIcon`.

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

#### `DragSource`

Holds one reference to a native DragSource.

```foundation
struct DragSource
```

Implements: `IsDragSource`.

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

#### `DrawingArea`

Holds one reference to a native DrawingArea.

```foundation
struct DrawingArea
```

Implements: `IsDrawingArea`.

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

#### `DropControllerMotion`

Holds one reference to a native DropControllerMotion.

```foundation
struct DropControllerMotion
```

Implements: `IsDropControllerMotion`.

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

#### `DropDown`

Holds one reference to a native DropDown.

```foundation
struct DropDown
```

Implements: `IsDropDown`.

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

#### `DropTarget`

Holds one reference to a native DropTarget.

```foundation
struct DropTarget
```

Implements: `IsDropTarget`.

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

#### `DropTargetAsync`

Holds one reference to a native DropTargetAsync.

```foundation
struct DropTargetAsync
```

Implements: `IsDropTargetAsync`.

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

#### `Editable`

Holds one reference to a native Editable.

```foundation
struct Editable
```

Implements: `IsEditable`.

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

#### `EditableGetSelectionBoundsResult`

Holds the values returned by sit_editable_get_selection_bounds.

```foundation
struct EditableGetSelectionBoundsResult
```

Fields:

- `StartPos i32`

  Holds the start_pos value.
- `EndPos i32`

  Holds the end_pos value.

#### `EditableLabel`

Holds one reference to a native EditableLabel.

```foundation
struct EditableLabel
```

Implements: `IsEditableLabel`.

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

#### `EmojiChooser`

Holds one reference to a native EmojiChooser.

```foundation
struct EmojiChooser
```

Implements: `IsEmojiChooser`.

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

#### `Entry`

Holds one reference to a native Entry.

```foundation
struct Entry
```

Implements: `IsEntry`.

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

#### `EntryBuffer`

Holds one reference to a native EntryBuffer.

```foundation
struct EntryBuffer
```

Implements: `IsEntryBuffer`.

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

#### `EventController`

Holds one reference to a native EventController.

```foundation
struct EventController
```

Implements: `IsEventController`.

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

#### `EventControllerFocus`

Holds one reference to a native EventControllerFocus.

```foundation
struct EventControllerFocus
```

Implements: `IsEventControllerFocus`.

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

#### `EventControllerKey`

Holds one reference to a native EventControllerKey.

```foundation
struct EventControllerKey
```

Implements: `IsEventControllerKey`.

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

#### `EventControllerLegacy`

Holds one reference to a native EventControllerLegacy.

```foundation
struct EventControllerLegacy
```

Implements: `IsEventControllerLegacy`.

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

#### `EventControllerMotion`

Holds one reference to a native EventControllerMotion.

```foundation
struct EventControllerMotion
```

Implements: `IsEventControllerMotion`.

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

#### `EventControllerScroll`

Holds one reference to a native EventControllerScroll.

```foundation
struct EventControllerScroll
```

Implements: `IsEventControllerScroll`.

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

#### `EveryFilter`

Holds one reference to a native EveryFilter.

```foundation
struct EveryFilter
```

Implements: `IsEveryFilter`.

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

#### `Expander`

Holds one reference to a native Expander.

```foundation
struct Expander
```

Implements: `IsExpander`.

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

#### `Expression`

Holds one reference to a native Expression.

```foundation
struct Expression
```

Implements: `IsExpression`.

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

#### `ExpressionWatch`

Holds one reference to a native ExpressionWatch.

```foundation
struct ExpressionWatch
```

Implements: `IsExpressionWatch`.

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

#### `FileDialog`

Holds one reference to a native FileDialog.

```foundation
struct FileDialog
```

Implements: `IsFileDialog`.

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

#### `FileFilter`

Holds one reference to a native FileFilter.

```foundation
struct FileFilter
```

Implements: `IsFileFilter`.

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

#### `FileLauncher`

Holds one reference to a native FileLauncher.

```foundation
struct FileLauncher
```

Implements: `IsFileLauncher`.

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

#### `Filter`

Holds one reference to a native Filter.

```foundation
struct Filter
```

Implements: `IsFilter`.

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

#### `FilterListModel`

Holds one reference to a native FilterListModel.

```foundation
struct FilterListModel
```

Implements: `IsFilterListModel`.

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

#### `Fixed`

Holds one reference to a native Fixed.

```foundation
struct Fixed
```

Implements: `IsFixed`.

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

#### `FixedGetChildPositionResult`

Holds the values returned by sit_fixed_get_child_position.

```foundation
struct FixedGetChildPositionResult
```

Fields:

- `X f64`

  Holds the x value.
- `Y f64`

  Holds the y value.

#### `FixedLayout`

Holds one reference to a native FixedLayout.

```foundation
struct FixedLayout
```

Implements: `IsFixedLayout`.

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

#### `FixedLayoutChild`

Holds one reference to a native FixedLayoutChild.

```foundation
struct FixedLayoutChild
```

Implements: `IsFixedLayoutChild`.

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

#### `FlattenListModel`

Holds one reference to a native FlattenListModel.

```foundation
struct FlattenListModel
```

Implements: `IsFlattenListModel`.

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

#### `FlowBox`

Holds one reference to a native FlowBox.

```foundation
struct FlowBox
```

Implements: `IsFlowBox`.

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

#### `FlowBoxChild`

Holds one reference to a native FlowBoxChild.

```foundation
struct FlowBoxChild
```

Implements: `IsFlowBoxChild`.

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

#### `FontDialog`

Holds one reference to a native FontDialog.

```foundation
struct FontDialog
```

Implements: `IsFontDialog`.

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

#### `FontDialogButton`

Holds one reference to a native FontDialogButton.

```foundation
struct FontDialogButton
```

Implements: `IsFontDialogButton`.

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

#### `Frame`

Holds one reference to a native Frame.

```foundation
struct Frame
```

Implements: `IsFrame`.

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

#### `Future`

Holds one reference to a native Future.

```foundation
struct Future
```

Implements: `IsFuture`.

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

#### `GLArea`

Holds one reference to a native GLArea.

```foundation
struct GLArea
```

Implements: `IsGLArea`.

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

#### `GLAreaGetRequiredVersionResult`

Holds the values returned by sit_gl_area_get_required_version.

```foundation
struct GLAreaGetRequiredVersionResult
```

Fields:

- `Major i32`

  Holds the major value.
- `Minor i32`

  Holds the minor value.

#### `Gesture`

Holds one reference to a native Gesture.

```foundation
struct Gesture
```

Implements: `IsGesture`.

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

#### `GestureClick`

Holds one reference to a native GestureClick.

```foundation
struct GestureClick
```

Implements: `IsGestureClick`.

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

#### `GestureDrag`

Holds one reference to a native GestureDrag.

```foundation
struct GestureDrag
```

Implements: `IsGestureDrag`.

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

#### `GestureDragGetOffsetResult`

Holds the values returned by sit_gesture_drag_get_offset.

```foundation
struct GestureDragGetOffsetResult
```

Fields:

- `X f64`

  Holds the x value.
- `Y f64`

  Holds the y value.

#### `GestureDragGetStartPointResult`

Holds the values returned by sit_gesture_drag_get_start_point.

```foundation
struct GestureDragGetStartPointResult
```

Fields:

- `X f64`

  Holds the x value.
- `Y f64`

  Holds the y value.

#### `GestureGetBoundingBoxCenterResult`

Holds the values returned by sit_gesture_get_bounding_box_center.

```foundation
struct GestureGetBoundingBoxCenterResult
```

Fields:

- `X f64`

  Holds the x value.
- `Y f64`

  Holds the y value.

#### `GestureLongPress`

Holds one reference to a native GestureLongPress.

```foundation
struct GestureLongPress
```

Implements: `IsGestureLongPress`.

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

#### `GesturePan`

Holds one reference to a native GesturePan.

```foundation
struct GesturePan
```

Implements: `IsGesturePan`.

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

#### `GestureRotate`

Holds one reference to a native GestureRotate.

```foundation
struct GestureRotate
```

Implements: `IsGestureRotate`.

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

#### `GestureSingle`

Holds one reference to a native GestureSingle.

```foundation
struct GestureSingle
```

Implements: `IsGestureSingle`.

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

#### `GestureStylus`

Holds one reference to a native GestureStylus.

```foundation
struct GestureStylus
```

Implements: `IsGestureStylus`.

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

#### `GestureSwipe`

Holds one reference to a native GestureSwipe.

```foundation
struct GestureSwipe
```

Implements: `IsGestureSwipe`.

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

#### `GestureSwipeGetVelocityResult`

Holds the values returned by sit_gesture_swipe_get_velocity.

```foundation
struct GestureSwipeGetVelocityResult
```

Fields:

- `VelocityX f64`

  Holds the velocity_x value.
- `VelocityY f64`

  Holds the velocity_y value.

#### `GestureZoom`

Holds one reference to a native GestureZoom.

```foundation
struct GestureZoom
```

Implements: `IsGestureZoom`.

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

#### `Glass`

Fields of Glass.

```foundation
struct Glass
```

Fields:

- `Blur f32`

  Holds blur.
- `Refraction f32`

  Holds refraction.
- `Bezel f32`

  Holds bezel.
- `Zoom f32`

  Holds zoom.
- `Saturation f32`

  Holds saturation.
- `Opacity f32`

  Holds opacity.

#### `GraphicsOffload`

Holds one reference to a native GraphicsOffload.

```foundation
struct GraphicsOffload
```

Implements: `IsGraphicsOffload`.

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

#### `Grid`

Holds one reference to a native Grid.

```foundation
struct Grid
```

Implements: `IsGrid`.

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

#### `GridLayout`

Holds one reference to a native GridLayout.

```foundation
struct GridLayout
```

Implements: `IsGridLayout`.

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

#### `GridLayoutChild`

Holds one reference to a native GridLayoutChild.

```foundation
struct GridLayoutChild
```

Implements: `IsGridLayoutChild`.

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

#### `GridQueryChildResult`

Holds the values returned by sit_grid_query_child.

```foundation
struct GridQueryChildResult
```

Fields:

- `Column i32`

  Holds the column value.
- `Row i32`

  Holds the row value.
- `Width i32`

  Holds the width value.
- `Height i32`

  Holds the height value.

#### `GridView`

Holds one reference to a native GridView.

```foundation
struct GridView
```

Implements: `IsGridView`.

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

#### `HeaderBar`

Holds one reference to a native HeaderBar.

```foundation
struct HeaderBar
```

Implements: `IsHeaderBar`.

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

#### `HsvToRgbResult`

Holds the values returned by sit_hsv_to_rgb.

```foundation
struct HsvToRgbResult
```

Fields:

- `R f32`

  Holds the r value.
- `G f32`

  Holds the g value.
- `B f32`

  Holds the b value.

#### `IMContext`

Holds one reference to a native IMContext.

```foundation
struct IMContext
```

Implements: `IsIMContext`.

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

#### `IMContextSimple`

Holds one reference to a native IMContextSimple.

```foundation
struct IMContextSimple
```

Implements: `IsIMContextSimple`.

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

#### `IMMulticontext`

Holds one reference to a native IMMulticontext.

```foundation
struct IMMulticontext
```

Implements: `IsIMMulticontext`.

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

#### `IconPaintable`

Holds one reference to a native IconPaintable.

```foundation
struct IconPaintable
```

Implements: `IsIconPaintable`.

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

#### `IconTheme`

Holds one reference to a native IconTheme.

```foundation
struct IconTheme
```

Implements: `IsIconTheme`.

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

#### `Image`

Holds one reference to a native Image.

```foundation
struct Image
```

Implements: `IsImage`.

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

#### `Inscription`

Holds one reference to a native Inscription.

```foundation
struct Inscription
```

Implements: `IsInscription`.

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

#### `KeyvalTrigger`

Holds one reference to a native KeyvalTrigger.

```foundation
struct KeyvalTrigger
```

Implements: `IsKeyvalTrigger`.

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

#### `Label`

Holds one reference to a native Label.

```foundation
struct Label
```

Implements: `IsLabel`.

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

#### `LabelGetLayoutOffsetsResult`

Holds the values returned by sit_label_get_layout_offsets.

```foundation
struct LabelGetLayoutOffsetsResult
```

Fields:

- `X i32`

  Holds the x value.
- `Y i32`

  Holds the y value.

#### `LabelGetSelectionBoundsResult`

Holds the values returned by sit_label_get_selection_bounds.

```foundation
struct LabelGetSelectionBoundsResult
```

Fields:

- `Start i32`

  Holds the start value.
- `End i32`

  Holds the end value.

#### `LayoutChild`

Holds one reference to a native LayoutChild.

```foundation
struct LayoutChild
```

Implements: `IsLayoutChild`.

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

#### `LayoutManager`

Holds one reference to a native LayoutManager.

```foundation
struct LayoutManager
```

Implements: `IsLayoutManager`.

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

#### `LayoutManagerMeasureResult`

Holds the values returned by sit_layout_manager_measure.

```foundation
struct LayoutManagerMeasureResult
```

Fields:

- `Minimum i32`

  Holds the minimum value.
- `Natural i32`

  Holds the natural value.
- `MinimumBaseline i32`

  Holds the minimum_baseline value.
- `NaturalBaseline i32`

  Holds the natural_baseline value.

#### `LevelBar`

Holds one reference to a native LevelBar.

```foundation
struct LevelBar
```

Implements: `IsLevelBar`.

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

#### `LinkButton`

Holds one reference to a native LinkButton.

```foundation
struct LinkButton
```

Implements: `IsLinkButton`.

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

#### `ListBase`

Holds one reference to a native ListBase.

```foundation
struct ListBase
```

Implements: `IsListBase`.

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

#### `ListBox`

Holds one reference to a native ListBox.

```foundation
struct ListBox
```

Implements: `IsListBox`.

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

#### `ListBoxRow`

Holds one reference to a native ListBoxRow.

```foundation
struct ListBoxRow
```

Implements: `IsListBoxRow`.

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

#### `ListHeader`

Holds one reference to a native ListHeader.

```foundation
struct ListHeader
```

Implements: `IsListHeader`.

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

#### `ListItem`

Holds one reference to a native ListItem.

```foundation
struct ListItem
```

Implements: `IsListItem`.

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

#### `ListItemFactory`

Holds one reference to a native ListItemFactory.

```foundation
struct ListItemFactory
```

Implements: `IsListItemFactory`.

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

#### `ListView`

Holds one reference to a native ListView.

```foundation
struct ListView
```

Implements: `IsListView`.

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

#### `MediaControls`

Holds one reference to a native MediaControls.

```foundation
struct MediaControls
```

Implements: `IsMediaControls`.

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

#### `MediaFile`

Holds one reference to a native MediaFile.

```foundation
struct MediaFile
```

Implements: `IsMediaFile`.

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

#### `MediaStream`

Holds one reference to a native MediaStream.

```foundation
struct MediaStream
```

Implements: `IsMediaStream`.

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

#### `MenuButton`

Holds one reference to a native MenuButton.

```foundation
struct MenuButton
```

Implements: `IsMenuButton`.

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

#### `MnemonicAction`

Holds one reference to a native MnemonicAction.

```foundation
struct MnemonicAction
```

Implements: `IsMnemonicAction`.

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

#### `MnemonicTrigger`

Holds one reference to a native MnemonicTrigger.

```foundation
struct MnemonicTrigger
```

Implements: `IsMnemonicTrigger`.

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

#### `MountOperation`

Holds one reference to a native MountOperation.

```foundation
struct MountOperation
```

Implements: `IsMountOperation`.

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

#### `MultiFilter`

Holds one reference to a native MultiFilter.

```foundation
struct MultiFilter
```

Implements: `IsMultiFilter`.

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

#### `MultiSelection`

Holds one reference to a native MultiSelection.

```foundation
struct MultiSelection
```

Implements: `IsMultiSelection`.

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

#### `MultiSorter`

Holds one reference to a native MultiSorter.

```foundation
struct MultiSorter
```

Implements: `IsMultiSorter`.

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

#### `NamedAction`

Holds one reference to a native NamedAction.

```foundation
struct NamedAction
```

Implements: `IsNamedAction`.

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

#### `Native`

Holds one reference to a native Native.

```foundation
struct Native
```

Implements: `IsNative`.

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

#### `NativeDialog`

Holds one reference to a native NativeDialog.

```foundation
struct NativeDialog
```

Implements: `IsNativeDialog`.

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

#### `NativeGetSurfaceTransformResult`

Holds the values returned by sit_native_get_surface_transform.

```foundation
struct NativeGetSurfaceTransformResult
```

Fields:

- `X f64`

  Holds the x value.
- `Y f64`

  Holds the y value.

#### `NeverTrigger`

Holds one reference to a native NeverTrigger.

```foundation
struct NeverTrigger
```

Implements: `IsNeverTrigger`.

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

#### `NoSelection`

Holds one reference to a native NoSelection.

```foundation
struct NoSelection
```

Implements: `IsNoSelection`.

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

#### `Notebook`

Holds one reference to a native Notebook.

```foundation
struct Notebook
```

Implements: `IsNotebook`.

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

#### `NotebookPage`

Holds one reference to a native NotebookPage.

```foundation
struct NotebookPage
```

Implements: `IsNotebookPage`.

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

#### `NothingAction`

Holds one reference to a native NothingAction.

```foundation
struct NothingAction
```

Implements: `IsNothingAction`.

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

#### `NumericSorter`

Holds one reference to a native NumericSorter.

```foundation
struct NumericSorter
```

Implements: `IsNumericSorter`.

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

#### `ObjectExpression`

Holds one reference to a native ObjectExpression.

```foundation
struct ObjectExpression
```

Implements: `IsObjectExpression`.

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

#### `Orientable`

Holds one reference to a native Orientable.

```foundation
struct Orientable
```

Implements: `IsOrientable`.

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

#### `Overlay`

Holds one reference to a native Overlay.

```foundation
struct Overlay
```

Implements: `IsOverlay`.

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

#### `OverlayLayout`

Holds one reference to a native OverlayLayout.

```foundation
struct OverlayLayout
```

Implements: `IsOverlayLayout`.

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

#### `OverlayLayoutChild`

Holds one reference to a native OverlayLayoutChild.

```foundation
struct OverlayLayoutChild
```

Implements: `IsOverlayLayoutChild`.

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

#### `PageRange`

A range of pages to print.

```foundation
struct PageRange
```

Fields:

- `Start i32`

  start of page range.
- `End i32`

  end of page range.

#### `PageSetup`

Holds one reference to a native PageSetup.

```foundation
struct PageSetup
```

Implements: `IsPageSetup`.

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

#### `PageSetupUnixDialog`

Holds one reference to a native PageSetupUnixDialog.

```foundation
struct PageSetupUnixDialog
```

Implements: `IsPageSetupUnixDialog`.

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

#### `Paned`

Holds one reference to a native Paned.

```foundation
struct Paned
```

Implements: `IsPaned`.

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

#### `PaperSize`

Holds one reference to a native PaperSize.

```foundation
struct PaperSize
```

Implements: `IsPaperSize`.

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

#### `ParamSpecExpression`

Holds one reference to a native ParamSpecExpression.

```foundation
struct ParamSpecExpression
```

Implements: `IsParamSpecExpression`.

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

#### `PasswordEntry`

Holds one reference to a native PasswordEntry.

```foundation
struct PasswordEntry
```

Implements: `IsPasswordEntry`.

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

#### `PasswordEntryBuffer`

Holds one reference to a native PasswordEntryBuffer.

```foundation
struct PasswordEntryBuffer
```

Implements: `IsPasswordEntryBuffer`.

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

#### `Picture`

Holds one reference to a native Picture.

```foundation
struct Picture
```

Implements: `IsPicture`.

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

#### `Popover`

Holds one reference to a native Popover.

```foundation
struct Popover
```

Implements: `IsPopover`.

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

#### `PopoverGetOffsetResult`

Holds the values returned by sit_popover_get_offset.

```foundation
struct PopoverGetOffsetResult
```

Fields:

- `XOffset i32`

  Holds the x_offset value.
- `YOffset i32`

  Holds the y_offset value.

#### `PopoverMenu`

Holds one reference to a native PopoverMenu.

```foundation
struct PopoverMenu
```

Implements: `IsPopoverMenu`.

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

#### `PopoverMenuBar`

Holds one reference to a native PopoverMenuBar.

```foundation
struct PopoverMenuBar
```

Implements: `IsPopoverMenuBar`.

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

#### `PrintContext`

Holds one reference to a native PrintContext.

```foundation
struct PrintContext
```

Implements: `IsPrintContext`.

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

#### `PrintContextGetHardMarginsResult`

Holds the values returned by sit_print_context_get_hard_margins.

```foundation
struct PrintContextGetHardMarginsResult
```

Fields:

- `Top f64`

  Holds the top value.
- `Bottom f64`

  Holds the bottom value.
- `Left f64`

  Holds the left value.
- `Right f64`

  Holds the right value.

#### `PrintJob`

Holds one reference to a native PrintJob.

```foundation
struct PrintJob
```

Implements: `IsPrintJob`.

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

#### `PrintOperation`

Holds one reference to a native PrintOperation.

```foundation
struct PrintOperation
```

Implements: `IsPrintOperation`.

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

#### `PrintOperationPreview`

Holds one reference to a native PrintOperationPreview.

```foundation
struct PrintOperationPreview
```

Implements: `IsPrintOperationPreview`.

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

#### `PrintSettings`

Holds one reference to a native PrintSettings.

```foundation
struct PrintSettings
```

Implements: `IsPrintSettings`.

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

#### `PrintUnixDialog`

Holds one reference to a native PrintUnixDialog.

```foundation
struct PrintUnixDialog
```

Implements: `IsPrintUnixDialog`.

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

#### `Printer`

Holds one reference to a native Printer.

```foundation
struct Printer
```

Implements: `IsPrinter`.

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

#### `PrinterGetHardMarginsForPaperSizeResult`

Holds the values returned by sit_printer_get_hard_margins_for_paper_size.

```foundation
struct PrinterGetHardMarginsForPaperSizeResult
```

Fields:

- `Top f64`

  Holds the top value.
- `Bottom f64`

  Holds the bottom value.
- `Left f64`

  Holds the left value.
- `Right f64`

  Holds the right value.

#### `PrinterGetHardMarginsResult`

Holds the values returned by sit_printer_get_hard_margins.

```foundation
struct PrinterGetHardMarginsResult
```

Fields:

- `Top f64`

  Holds the top value.
- `Bottom f64`

  Holds the bottom value.
- `Left f64`

  Holds the left value.
- `Right f64`

  Holds the right value.

#### `ProgressBar`

Holds one reference to a native ProgressBar.

```foundation
struct ProgressBar
```

Implements: `IsProgressBar`.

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

#### `PropertyExpression`

Holds one reference to a native PropertyExpression.

```foundation
struct PropertyExpression
```

Implements: `IsPropertyExpression`.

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

#### `Range`

Holds one reference to a native Range.

```foundation
struct Range
```

Implements: `IsRange`.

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

#### `RangeGetSliderRangeResult`

Holds the values returned by sit_range_get_slider_range.

```foundation
struct RangeGetSliderRangeResult
```

Fields:

- `SliderStart i32`

  Holds the slider_start value.
- `SliderEnd i32`

  Holds the slider_end value.

#### `RecentInfo`

Holds one reference to a native RecentInfo.

```foundation
struct RecentInfo
```

Implements: `IsRecentInfo`.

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

#### `RecentManager`

Holds one reference to a native RecentManager.

```foundation
struct RecentManager
```

Implements: `IsRecentManager`.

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

#### `Requisition`

Represents the desired size of a widget.

```foundation
struct Requisition
```

Fields:

- `Width i32`

  the widget’s desired width
- `Height i32`

  the widget’s desired height

#### `Revealer`

Holds one reference to a native Revealer.

```foundation
struct Revealer
```

Implements: `IsRevealer`.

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

#### `RgbToHsvResult`

Holds the values returned by sit_rgb_to_hsv.

```foundation
struct RgbToHsvResult
```

Fields:

- `H f32`

  Holds the h value.
- `S f32`

  Holds the s value.
- `V f32`

  Holds the v value.

#### `Root`

Holds one reference to a native Root.

```foundation
struct Root
```

Implements: `IsRoot`.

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

#### `Scale`

Holds one reference to a native Scale.

```foundation
struct Scale
```

Implements: `IsScale`.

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

#### `ScaleButton`

Holds one reference to a native ScaleButton.

```foundation
struct ScaleButton
```

Implements: `IsScaleButton`.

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

#### `ScaleGetLayoutOffsetsResult`

Holds the values returned by sit_scale_get_layout_offsets.

```foundation
struct ScaleGetLayoutOffsetsResult
```

Fields:

- `X i32`

  Holds the x value.
- `Y i32`

  Holds the y value.

#### `Scope`

Holds one reference to a native Scope.

```foundation
struct Scope
```

Implements: `IsScope`.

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

#### `ScrollInfo`

Holds one reference to a native ScrollInfo.

```foundation
struct ScrollInfo
```

Implements: `IsScrollInfo`.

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

#### `Scrollable`

Holds one reference to a native Scrollable.

```foundation
struct Scrollable
```

Implements: `IsScrollable`.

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

#### `Scrollbar`

Holds one reference to a native Scrollbar.

```foundation
struct Scrollbar
```

Implements: `IsScrollbar`.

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

#### `ScrolledWindow`

Holds one reference to a native ScrolledWindow.

```foundation
struct ScrolledWindow
```

Implements: `IsScrolledWindow`.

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

#### `ScrolledWindowGetPolicyResult`

Holds the values returned by sit_scrolled_window_get_policy.

```foundation
struct ScrolledWindowGetPolicyResult
```

Fields:

- `HscrollbarPolicy PolicyType`

  Holds the hscrollbar_policy value.
- `VscrollbarPolicy PolicyType`

  Holds the vscrollbar_policy value.

#### `SearchBar`

Holds one reference to a native SearchBar.

```foundation
struct SearchBar
```

Implements: `IsSearchBar`.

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

#### `SearchEntry`

Holds one reference to a native SearchEntry.

```foundation
struct SearchEntry
```

Implements: `IsSearchEntry`.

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

#### `SectionModel`

Holds one reference to a native SectionModel.

```foundation
struct SectionModel
```

Implements: `IsSectionModel`.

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

#### `SectionModelGetSectionResult`

Holds the values returned by sit_section_model_get_section.

```foundation
struct SectionModelGetSectionResult
```

Fields:

- `OutStart u32`

  Holds the out_start value.
- `OutEnd u32`

  Holds the out_end value.

#### `SelectionModel`

Holds one reference to a native SelectionModel.

```foundation
struct SelectionModel
```

Implements: `IsSelectionModel`.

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

#### `Separator`

Holds one reference to a native Separator.

```foundation
struct Separator
```

Implements: `IsSeparator`.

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

#### `Settings`

Holds one reference to a native Settings.

```foundation
struct Settings
```

Implements: `IsSettings`.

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

#### `Shortcut`

Holds one reference to a native Shortcut.

```foundation
struct Shortcut
```

Implements: `IsShortcut`.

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

#### `ShortcutAction`

Holds one reference to a native ShortcutAction.

```foundation
struct ShortcutAction
```

Implements: `IsShortcutAction`.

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

#### `ShortcutController`

Holds one reference to a native ShortcutController.

```foundation
struct ShortcutController
```

Implements: `IsShortcutController`.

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

#### `ShortcutLabel`

Holds one reference to a native ShortcutLabel.

```foundation
struct ShortcutLabel
```

Implements: `IsShortcutLabel`.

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

#### `ShortcutManager`

Holds one reference to a native ShortcutManager.

```foundation
struct ShortcutManager
```

Implements: `IsShortcutManager`.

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

#### `ShortcutTrigger`

Holds one reference to a native ShortcutTrigger.

```foundation
struct ShortcutTrigger
```

Implements: `IsShortcutTrigger`.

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

#### `SignalAction`

Holds one reference to a native SignalAction.

```foundation
struct SignalAction
```

Implements: `IsSignalAction`.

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

#### `SignalListItemFactory`

Holds one reference to a native SignalListItemFactory.

```foundation
struct SignalListItemFactory
```

Implements: `IsSignalListItemFactory`.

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

#### `SingleSelection`

Holds one reference to a native SingleSelection.

```foundation
struct SingleSelection
```

Implements: `IsSingleSelection`.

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

#### `SizeGroup`

Holds one reference to a native SizeGroup.

```foundation
struct SizeGroup
```

Implements: `IsSizeGroup`.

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

#### `SliceListModel`

Holds one reference to a native SliceListModel.

```foundation
struct SliceListModel
```

Implements: `IsSliceListModel`.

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

#### `SortListModel`

Holds one reference to a native SortListModel.

```foundation
struct SortListModel
```

Implements: `IsSortListModel`.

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

#### `Sorter`

Holds one reference to a native Sorter.

```foundation
struct Sorter
```

Implements: `IsSorter`.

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

#### `SpinButton`

Holds one reference to a native SpinButton.

```foundation
struct SpinButton
```

Implements: `IsSpinButton`.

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

#### `SpinButtonGetIncrementsResult`

Holds the values returned by sit_spin_button_get_increments.

```foundation
struct SpinButtonGetIncrementsResult
```

Fields:

- `Step f64`

  Holds the step value.
- `Page f64`

  Holds the page value.

#### `SpinButtonGetRangeResult`

Holds the values returned by sit_spin_button_get_range.

```foundation
struct SpinButtonGetRangeResult
```

Fields:

- `Min f64`

  Holds the min value.
- `Max f64`

  Holds the max value.

#### `Spinner`

Holds one reference to a native Spinner.

```foundation
struct Spinner
```

Implements: `IsSpinner`.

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

#### `Stack`

Holds one reference to a native Stack.

```foundation
struct Stack
```

Implements: `IsStack`.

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

#### `StackPage`

Holds one reference to a native StackPage.

```foundation
struct StackPage
```

Implements: `IsStackPage`.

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

#### `StackSidebar`

Holds one reference to a native StackSidebar.

```foundation
struct StackSidebar
```

Implements: `IsStackSidebar`.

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

#### `StackSwitcher`

Holds one reference to a native StackSwitcher.

```foundation
struct StackSwitcher
```

Implements: `IsStackSwitcher`.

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

#### `Stream`

Holds one reference to a native Stream.

```foundation
struct Stream
```

Implements: `IsStream`.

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

#### `StringFilter`

Holds one reference to a native StringFilter.

```foundation
struct StringFilter
```

Implements: `IsStringFilter`.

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

#### `StringList`

Holds one reference to a native StringList.

```foundation
struct StringList
```

Implements: `IsStringList`.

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

#### `StringObject`

Holds one reference to a native StringObject.

```foundation
struct StringObject
```

Implements: `IsStringObject`.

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

#### `StringSorter`

Holds one reference to a native StringSorter.

```foundation
struct StringSorter
```

Implements: `IsStringSorter`.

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

#### `StyleContext`

Holds one reference to a native StyleContext.

```foundation
struct StyleContext
```

Implements: `IsStyleContext`.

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

#### `StyleProvider`

Holds one reference to a native StyleProvider.

```foundation
struct StyleProvider
```

Implements: `IsStyleProvider`.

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

#### `Switch`

Holds one reference to a native Switch.

```foundation
struct Switch
```

Implements: `IsSwitch`.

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

#### `Text`

Holds one reference to a native Text.

```foundation
struct Text
```

Implements: `IsText`.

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

#### `TextBuffer`

Holds one reference to a native TextBuffer.

```foundation
struct TextBuffer
```

Implements: `IsTextBuffer`.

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

#### `TextChildAnchor`

Holds one reference to a native TextChildAnchor.

```foundation
struct TextChildAnchor
```

Implements: `IsTextChildAnchor`.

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

#### `TextIter`

Mirrors the native SitTextIter storage.

```foundation
struct TextIter
```

Fields:

- `A u64`

  Holds opaque native state.
- `B u64`

  Holds opaque native state.
- `C u64`

  Holds opaque native state.
- `D u64`

  Holds opaque native state.
- `E u64`

  Holds opaque native state.
- `F u64`

  Holds opaque native state.
- `G u64`

  Holds opaque native state.
- `H u64`

  Holds opaque native state.
- `I u64`

  Holds opaque native state.
- `J u64`

  Holds opaque native state.

#### `TextIterStep`

The position a move reached and whether the move succeeded.

```foundation
struct TextIterStep
```

Fields:

- `At TextIter`

  Holds the position after the move.
- `Done bool`

  Tells whether the move succeeded.

#### `TextLineAt`

The line found at a height of a text view.

```foundation
struct TextLineAt
```

Fields:

- `At TextIter`

  Holds the start of the line.
- `Top i32`

  Holds the top of the line in buffer coordinates.

#### `TextLineSpan`

The vertical span of a line in buffer coordinates.

```foundation
struct TextLineSpan
```

Fields:

- `Y i32`

  Holds the top of the line.
- `Height i32`

  Holds the height of the line.

#### `TextMark`

Holds one reference to a native TextMark.

```foundation
struct TextMark
```

Implements: `IsTextMark`.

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

#### `TextTag`

Holds one reference to a native TextTag.

```foundation
struct TextTag
```

Implements: `IsTextTag`.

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

#### `TextTagTable`

Holds one reference to a native TextTagTable.

```foundation
struct TextTagTable
```

Implements: `IsTextTagTable`.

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

#### `TextView`

Holds one reference to a native TextView.

```foundation
struct TextView
```

Implements: `IsTextView`.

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

#### `TextViewBufferToWindowCoordsResult`

Holds the values returned by sit_text_view_buffer_to_window_coords.

```foundation
struct TextViewBufferToWindowCoordsResult
```

Fields:

- `WindowX i32`

  Holds the window_x value.
- `WindowY i32`

  Holds the window_y value.

#### `TextViewGetVisibleOffsetResult`

Holds the values returned by sit_text_view_get_visible_offset.

```foundation
struct TextViewGetVisibleOffsetResult
```

Fields:

- `XOffset f64`

  Holds the x_offset value.
- `YOffset f64`

  Holds the y_offset value.

#### `TextViewWindowToBufferCoordsResult`

Holds the values returned by sit_text_view_window_to_buffer_coords.

```foundation
struct TextViewWindowToBufferCoordsResult
```

Fields:

- `BufferX i32`

  Holds the buffer_x value.
- `BufferY i32`

  Holds the buffer_y value.

#### `ToggleButton`

Holds one reference to a native ToggleButton.

```foundation
struct ToggleButton
```

Implements: `IsToggleButton`.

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

#### `Tooltip`

Holds one reference to a native Tooltip.

```foundation
struct Tooltip
```

Implements: `IsTooltip`.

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

#### `TreeExpander`

Holds one reference to a native TreeExpander.

```foundation
struct TreeExpander
```

Implements: `IsTreeExpander`.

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

#### `TreeListModel`

Holds one reference to a native TreeListModel.

```foundation
struct TreeListModel
```

Implements: `IsTreeListModel`.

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

#### `TreeListRow`

Holds one reference to a native TreeListRow.

```foundation
struct TreeListRow
```

Implements: `IsTreeListRow`.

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

#### `TreeListRowSorter`

Holds one reference to a native TreeListRowSorter.

```foundation
struct TreeListRowSorter
```

Implements: `IsTreeListRowSorter`.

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

#### `TryExpression`

Holds one reference to a native TryExpression.

```foundation
struct TryExpression
```

Implements: `IsTryExpression`.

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

#### `UriLauncher`

Holds one reference to a native UriLauncher.

```foundation
struct UriLauncher
```

Implements: `IsUriLauncher`.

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

#### `Video`

Holds one reference to a native Video.

```foundation
struct Video
```

Implements: `IsVideo`.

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

#### `Viewport`

Holds one reference to a native Viewport.

```foundation
struct Viewport
```

Implements: `IsViewport`.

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

#### `Widget`

Holds one reference to a native Widget.

```foundation
struct Widget
```

Implements: `IsWidget`.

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

#### `WidgetGetPreferredSizeResult`

Holds the values returned by sit_widget_get_preferred_size.

```foundation
struct WidgetGetPreferredSizeResult
```

Fields:

- `MinimumSize Requisition`

  Holds the minimum_size value.
- `NaturalSize Requisition`

  Holds the natural_size value.

#### `WidgetPaintable`

Holds one reference to a native WidgetPaintable.

```foundation
struct WidgetPaintable
```

Implements: `IsWidgetPaintable`.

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

#### `WidgetPoint`

Coordinates in the target widget.

```foundation
struct WidgetPoint
```

Fields:

- `X f32`

  Horizontal coordinate.
- `Y f32`

  Vertical coordinate.

#### `Window`

Holds one reference to a native Window.

```foundation
struct Window
```

Implements: `IsWindow`.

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

#### `WindowControls`

Holds one reference to a native WindowControls.

```foundation
struct WindowControls
```

Implements: `IsWindowControls`.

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

#### `WindowGetDefaultSizeResult`

Holds the values returned by sit_window_get_default_size.

```foundation
struct WindowGetDefaultSizeResult
```

Fields:

- `Width i32`

  Holds the width value.
- `Height i32`

  Holds the height value.

#### `WindowGroup`

Holds one reference to a native WindowGroup.

```foundation
struct WindowGroup
```

Implements: `IsWindowGroup`.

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

#### `WindowHandle`

Holds one reference to a native WindowHandle.

```foundation
struct WindowHandle
```

Implements: `IsWindowHandle`.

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

#### `AccessibleAnnouncementPriority`

The priority of an accessibility announcement.

```foundation
enum AccessibleAnnouncementPriority
```

Variants:

- `Low`

  The Low value.
- `Medium`

  The Medium value.
- `High`

  The High value.

#### `AccessibleAutocomplete`

The possible values for the %SIT_ACCESSIBLE_PROPERTY_AUTOCOMPLETE accessible
property.

```foundation
enum AccessibleAutocomplete
```

Variants:

- `None`

  The None value.
- `Inline`

  The Inline value.
- `List`

  The List value.
- `Both`

  The Both value.

#### `AccessibleInvalidState`

The possible values for the %SIT_ACCESSIBLE_STATE_INVALID accessible state.

```foundation
enum AccessibleInvalidState
```

Variants:

- `False`

  The False value.
- `True`

  The True value.
- `Grammar`

  The Grammar value.
- `Spelling`

  The Spelling value.

#### `AccessiblePlatformState`

The various platform states which can be queried using
[method@Sit.Accessible.get_platform_state].

```foundation
enum AccessiblePlatformState
```

Variants:

- `Focusable`

  The Focusable value.
- `Focused`

  The Focused value.
- `Active`

  The Active value.

#### `AccessibleProperty`

The possible accessible properties of a [iface@Accessible].

```foundation
enum AccessibleProperty
```

Variants:

- `Autocomplete`

  The Autocomplete value.
- `Description`

  The Description value.
- `HasPopup`

  The HasPopup value.
- `KeyShortcuts`

  The KeyShortcuts value.
- `Label`

  The Label value.
- `Level`

  The Level value.
- `Modal`

  The Modal value.
- `MultiLine`

  The MultiLine value.
- `MultiSelectable`

  The MultiSelectable value.
- `Orientation`

  The Orientation value.
- `Placeholder`

  The Placeholder value.
- `ReadOnly`

  The ReadOnly value.
- `Required`

  The Required value.
- `RoleDescription`

  The RoleDescription value.
- `Sort`

  The Sort value.
- `ValueMax`

  The ValueMax value.
- `ValueMin`

  The ValueMin value.
- `ValueNow`

  The ValueNow value.
- `ValueText`

  The ValueText value.
- `HelpText`

  The HelpText value.

#### `AccessibleRelation`

The possible accessible relations of a [iface@Accessible].

```foundation
enum AccessibleRelation
```

Variants:

- `ActiveDescendant`

  The ActiveDescendant value.
- `ColCount`

  The ColCount value.
- `ColIndex`

  The ColIndex value.
- `ColIndexText`

  The ColIndexText value.
- `ColSpan`

  The ColSpan value.
- `Controls`

  The Controls value.
- `DescribedBy`

  The DescribedBy value.
- `Details`

  The Details value.
- `ErrorMessage`

  The ErrorMessage value.
- `FlowTo`

  The FlowTo value.
- `LabelledBy`

  The LabelledBy value.
- `Owns`

  The Owns value.
- `PosInSet`

  The PosInSet value.
- `RowCount`

  The RowCount value.
- `RowIndex`

  The RowIndex value.
- `RowIndexText`

  The RowIndexText value.
- `RowSpan`

  The RowSpan value.
- `SetSize`

  The SetSize value.
- `LabelFor`

  The LabelFor value.
- `DescriptionFor`

  The DescriptionFor value.
- `ControlledBy`

  The ControlledBy value.
- `DetailsFor`

  The DetailsFor value.
- `ErrorMessageFor`

  The ErrorMessageFor value.
- `FlowFrom`

  The FlowFrom value.

#### `AccessibleRole`

The accessible role for a [iface@Accessible] implementation.

```foundation
enum AccessibleRole
```

Variants:

- `Alert`

  The Alert value.
- `AlertDialog`

  The AlertDialog value.
- `Banner`

  The Banner value.
- `Button`

  The Button value.
- `Caption`

  The Caption value.
- `Cell`

  The Cell value.
- `Checkbox`

  The Checkbox value.
- `ColumnHeader`

  The ColumnHeader value.
- `ComboBox`

  The ComboBox value.
- `Command`

  The Command value.
- `Composite`

  The Composite value.
- `Dialog`

  The Dialog value.
- `Document`

  The Document value.
- `Feed`

  The Feed value.
- `Form`

  The Form value.
- `Generic`

  The Generic value.
- `Grid`

  The Grid value.
- `GridCell`

  The GridCell value.
- `Group`

  The Group value.
- `Heading`

  The Heading value.
- `Img`

  The Img value.
- `Input`

  The Input value.
- `Label`

  The Label value.
- `Landmark`

  The Landmark value.
- `Legend`

  The Legend value.
- `Link`

  The Link value.
- `List`

  The List value.
- `ListBox`

  The ListBox value.
- `ListItem`

  The ListItem value.
- `Log`

  The Log value.
- `Main`

  The Main value.
- `Marquee`

  The Marquee value.
- `Math`

  The Math value.
- `Meter`

  The Meter value.
- `Menu`

  The Menu value.
- `MenuBar`

  The MenuBar value.
- `MenuItem`

  The MenuItem value.
- `MenuItemCheckbox`

  The MenuItemCheckbox value.
- `MenuItemRadio`

  The MenuItemRadio value.
- `Navigation`

  The Navigation value.
- `None`

  The None value.
- `Note`

  The Note value.
- `Option`

  The Option value.
- `Presentation`

  The Presentation value.
- `ProgressBar`

  The ProgressBar value.
- `Radio`

  The Radio value.
- `RadioGroup`

  The RadioGroup value.
- `Range`

  The Range value.
- `Region`

  The Region value.
- `Row`

  The Row value.
- `RowGroup`

  The RowGroup value.
- `RowHeader`

  The RowHeader value.
- `Scrollbar`

  The Scrollbar value.
- `Search`

  The Search value.
- `SearchBox`

  The SearchBox value.
- `Section`

  The Section value.
- `SectionHead`

  The SectionHead value.
- `Select`

  The Select value.
- `Separator`

  The Separator value.
- `Slider`

  The Slider value.
- `SpinButton`

  The SpinButton value.
- `Status`

  The Status value.
- `Structure`

  The Structure value.
- `Switch`

  The Switch value.
- `Tab`

  The Tab value.
- `Table`

  The Table value.
- `TabList`

  The TabList value.
- `TabPanel`

  The TabPanel value.
- `TextBox`

  The TextBox value.
- `Time`

  The Time value.
- `Timer`

  The Timer value.
- `Toolbar`

  The Toolbar value.
- `Tooltip`

  The Tooltip value.
- `Tree`

  The Tree value.
- `TreeGrid`

  The TreeGrid value.
- `TreeItem`

  The TreeItem value.
- `Widget`

  The Widget value.
- `Window`

  The Window value.
- `ToggleButton`

  The ToggleButton value.
- `Application`

  The Application value.
- `Paragraph`

  The Paragraph value.
- `BlockQuote`

  The BlockQuote value.
- `Article`

  The Article value.
- `Comment`

  The Comment value.
- `Terminal`

  The Terminal value.

#### `AccessibleSort`

The possible values for the %SIT_ACCESSIBLE_PROPERTY_SORT accessible
property.

```foundation
enum AccessibleSort
```

Variants:

- `None`

  The None value.
- `Ascending`

  The Ascending value.
- `Descending`

  The Descending value.
- `Other`

  The Other value.

#### `AccessibleState`

The possible accessible states of a [iface@Accessible].

```foundation
enum AccessibleState
```

Variants:

- `Busy`

  The Busy value.
- `Checked`

  The Checked value.
- `Disabled`

  The Disabled value.
- `Expanded`

  The Expanded value.
- `Hidden`

  The Hidden value.
- `Invalid`

  The Invalid value.
- `Pressed`

  The Pressed value.
- `Selected`

  The Selected value.
- `Visited`

  The Visited value.

#### `AccessibleTextContentChange`

The type of contents change operation.

```foundation
enum AccessibleTextContentChange
```

Variants:

- `Insert`

  The Insert value.
- `Remove`

  The Remove value.

#### `AccessibleTextGranularity`

The granularity for queries about the text contents of a
[iface@Sit.AccessibleText] implementation.

```foundation
enum AccessibleTextGranularity
```

Variants:

- `Character`

  The Character value.
- `Word`

  The Word value.
- `Sentence`

  The Sentence value.
- `Line`

  The Line value.
- `Paragraph`

  The Paragraph value.

#### `AccessibleTristate`

The possible values for the %SIT_ACCESSIBLE_STATE_PRESSED accessible state.

```foundation
enum AccessibleTristate
```

Variants:

- `False`

  The False value.
- `True`

  The True value.
- `Mixed`

  The Mixed value.

#### `Align`

Controls how a widget deals with extra space in a single dimension.

```foundation
enum Align
```

Variants:

- `Fill`

  The Fill value.
- `Start`

  The Start value.
- `End`

  The End value.
- `Center`

  The Center value.
- `BaselineFill`

  The BaselineFill value.
- `Baseline`

  The Baseline value.
- `BaselineCenter`

  The BaselineCenter value.

#### `ArrowType`

Indicates the direction in which an arrow should point.

```foundation
enum ArrowType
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
- `None`

  The None value.

#### `BaselinePosition`

Baseline position in a row of widgets.

```foundation
enum BaselinePosition
```

Variants:

- `Top`

  The Top value.
- `Center`

  The Center value.
- `Bottom`

  The Bottom value.

#### `BorderStyle`

Describes how the border of a UI element should be rendered.

```foundation
enum BorderStyle
```

Variants:

- `None`

  The None value.
- `Hidden`

  The Hidden value.
- `Solid`

  The Solid value.
- `Inset`

  The Inset value.
- `Outset`

  The Outset value.
- `Dotted`

  The Dotted value.
- `Dashed`

  The Dashed value.
- `Double`

  The Double value.
- `Groove`

  The Groove value.
- `Ridge`

  The Ridge value.

#### `BuilderError`

Error codes that identify various errors that can occur while using
`SitBuilder`.

```foundation
enum BuilderError
```

Variants:

- `InvalidTypeFunction`

  The InvalidTypeFunction value.
- `UnhandledTag`

  The UnhandledTag value.
- `MissingAttribute`

  The MissingAttribute value.
- `InvalidAttribute`

  The InvalidAttribute value.
- `InvalidTag`

  The InvalidTag value.
- `MissingPropertyValue`

  The MissingPropertyValue value.
- `InvalidValue`

  The InvalidValue value.
- `VersionMismatch`

  The VersionMismatch value.
- `DuplicateId`

  The DuplicateId value.
- `ObjectTypeRefused`

  The ObjectTypeRefused value.
- `TemplateMismatch`

  The TemplateMismatch value.
- `InvalidProperty`

  The InvalidProperty value.
- `InvalidSignal`

  The InvalidSignal value.
- `InvalidId`

  The InvalidId value.
- `InvalidFunction`

  The InvalidFunction value.

#### `ButtonsType`

Prebuilt sets of buttons for `SitDialog`.

```foundation
enum ButtonsType
```

Variants:

- `None`

  The None value.
- `Ok`

  The Ok value.
- `Close`

  The Close value.
- `Cancel`

  The Cancel value.
- `YesNo`

  The YesNo value.
- `OkCancel`

  The OkCancel value.

#### `Collation`

Describes how a [class@Sit.StringSorter] turns strings into sort keys to
compare them.

```foundation
enum Collation
```

Variants:

- `None`

  The None value.
- `Unicode`

  The Unicode value.
- `Filename`

  The Filename value.

#### `ContentFit`

Controls how a content should be made to fit inside an allocation.

```foundation
enum ContentFit
```

Variants:

- `Fill`

  The Fill value.
- `Contain`

  The Contain value.
- `Cover`

  The Cover value.
- `ScaleDown`

  The ScaleDown value.

#### `CornerType`

Specifies which corner a child widget should be placed in when packed into a
`SitScrolledWindow.` This is effectively the opposite of where the scroll
bars are placed.

```foundation
enum CornerType
```

Variants:

- `TopLeft`

  The TopLeft value.
- `BottomLeft`

  The BottomLeft value.
- `TopRight`

  The TopRight value.
- `BottomRight`

  The BottomRight value.

#### `CssParserError`

Errors that can occur while parsing CSS.

```foundation
enum CssParserError
```

Variants:

- `Failed`

  The Failed value.
- `Syntax`

  The Syntax value.
- `Import`

  The Import value.
- `Name`

  The Name value.
- `UnknownValue`

  The UnknownValue value.

#### `CssParserWarning`

Warnings that can occur while parsing CSS.

```foundation
enum CssParserWarning
```

Variants:

- `Deprecated`

  The Deprecated value.
- `Syntax`

  The Syntax value.
- `Unimplemented`

  The Unimplemented value.

#### `DeleteType`

Passed to various keybinding signals for deleting text.

```foundation
enum DeleteType
```

Variants:

- `Chars`

  The Chars value.
- `WordEnds`

  The WordEnds value.
- `Words`

  The Words value.
- `DisplayLines`

  The DisplayLines value.
- `DisplayLineEnds`

  The DisplayLineEnds value.
- `ParagraphEnds`

  The ParagraphEnds value.
- `Paragraphs`

  The Paragraphs value.
- `Whitespace`

  The Whitespace value.

#### `DialogError`

Error codes in the `SIT_DIALOG_ERROR` domain that can be returned by async
dialog functions.

```foundation
enum DialogError
```

Variants:

- `Failed`

  The Failed value.
- `Cancelled`

  The Cancelled value.
- `Dismissed`

  The Dismissed value.

#### `DirectionType`

Focus movement types.

```foundation
enum DirectionType
```

Variants:

- `TabForward`

  The TabForward value.
- `TabBackward`

  The TabBackward value.
- `Up`

  The Up value.
- `Down`

  The Down value.
- `Left`

  The Left value.
- `Right`

  The Right value.

#### `EditableProperties`

The identifiers for [iface@Sit.Editable] properties.

```foundation
enum EditableProperties
```

Variants:

- `PropText`

  The PropText value.
- `PropCursorPosition`

  The PropCursorPosition value.
- `PropSelectionBound`

  The PropSelectionBound value.
- `PropEditable`

  The PropEditable value.
- `PropWidthChars`

  The PropWidthChars value.
- `PropMaxWidthChars`

  The PropMaxWidthChars value.
- `PropXalign`

  The PropXalign value.
- `PropEnableUndo`

  The PropEnableUndo value.
- `NumProperties`

  The NumProperties value.

#### `EntryIconPosition`

Specifies the side of the entry at which an icon is placed.

```foundation
enum EntryIconPosition
```

Variants:

- `Primary`

  The Primary value.
- `Secondary`

  The Secondary value.

#### `EventSequenceState`

Describes the state of a [struct@Sit.EventSequence] in a [class@Gesture].

```foundation
enum EventSequenceState
```

Variants:

- `None`

  The None value.
- `Claimed`

  The Claimed value.
- `Denied`

  The Denied value.

#### `FileChooserAction`

Describes whether a `SitFileChooser` is being used to open existing files or
to save to a possibly new file.

```foundation
enum FileChooserAction
```

Variants:

- `Open`

  The Open value.
- `Save`

  The Save value.
- `SelectFolder`

  The SelectFolder value.

#### `FilterChange`

Describes changes in a filter in more detail and allows objects using the
filter to optimize refiltering items.

```foundation
enum FilterChange
```

Variants:

- `Different`

  The Different value.
- `LessStrict`

  The LessStrict value.
- `MoreStrict`

  The MoreStrict value.
- `DifferentRewatch`

  The DifferentRewatch value.
- `LessStrictRewatch`

  The LessStrictRewatch value.
- `MoreStrictRewatch`

  The MoreStrictRewatch value.

#### `FilterMatch`

Describes the known strictness of a filter.

```foundation
enum FilterMatch
```

Variants:

- `Some`

  The Some value.
- `None`

  The None value.
- `All`

  The All value.

#### `FontLevel`

The level of granularity for the font selection.

```foundation
enum FontLevel
```

Variants:

- `Family`

  The Family value.
- `Face`

  The Face value.
- `Font`

  The Font value.
- `Features`

  The Features value.

#### `FontRendering`

Values for the [property@Sit.Settings:sit-font-rendering] setting that
influence how SIT renders fonts.

```foundation
enum FontRendering
```

Variants:

- `Automatic`

  The Automatic value.
- `Manual`

  The Manual value.

#### `GraphicsOffloadEnabled`

Represents the state of graphics offloading.

```foundation
enum GraphicsOffloadEnabled
```

Variants:

- `Enabled`

  The Enabled value.
- `Disabled`

  The Disabled value.

#### `IconSize`

Built-in icon sizes.

```foundation
enum IconSize
```

Variants:

- `Inherit`

  The Inherit value.
- `Normal`

  The Normal value.
- `Large`

  The Large value.

#### `IconThemeError`

Error codes for `SitIconTheme` operations.

```foundation
enum IconThemeError
```

Variants:

- `NotFound`

  The NotFound value.
- `Failed`

  The Failed value.

#### `ImageType`

Describes the image data representation used by a [class@Sit.Image].

```foundation
enum ImageType
```

Variants:

- `Empty`

  The Empty value.
- `IconName`

  The IconName value.
- `Gicon`

  The Gicon value.
- `Paintable`

  The Paintable value.

#### `InputPurpose`

Describes primary purpose of the input widget.

```foundation
enum InputPurpose
```

Variants:

- `FreeForm`

  The FreeForm value.
- `Alpha`

  The Alpha value.
- `Digits`

  The Digits value.
- `Number`

  The Number value.
- `Phone`

  The Phone value.
- `Url`

  The Url value.
- `Email`

  The Email value.
- `Name`

  The Name value.
- `Password`

  The Password value.
- `Pin`

  The Pin value.
- `Terminal`

  The Terminal value.

#### `InscriptionOverflow`

The different methods to handle text in #SitInscription when it doesn't fit
the available space.

```foundation
enum InscriptionOverflow
```

Variants:

- `Clip`

  The Clip value.
- `EllipsizeStart`

  The EllipsizeStart value.
- `EllipsizeMiddle`

  The EllipsizeMiddle value.
- `EllipsizeEnd`

  The EllipsizeEnd value.

#### `InterfaceColorScheme`

Values for the [property@Sit.Settings:sit-interface-color-scheme] and
[property@Sit.CssProvider:prefers-color-scheme] properties that indicates
what color scheme is used.

```foundation
enum InterfaceColorScheme
```

Variants:

- `Unsupported`

  The Unsupported value.
- `Default`

  The Default value.
- `Dark`

  The Dark value.
- `Light`

  The Light value.

#### `InterfaceContrast`

Values for the [property@Sit.Settings:sit-interface-contrast] and
[property@Sit.CssProvider:prefers-contrast] properties that indicates the
preferred level of contrast.

```foundation
enum InterfaceContrast
```

Variants:

- `Unsupported`

  The Unsupported value.
- `NoPreference`

  The NoPreference value.
- `More`

  The More value.
- `Less`

  The Less value.

#### `Justification`

Used for justifying the text inside a [class@Label] widget.

```foundation
enum Justification
```

Variants:

- `Left`

  The Left value.
- `Right`

  The Right value.
- `Center`

  The Center value.
- `Fill`

  The Fill value.

#### `LayerShellEdge`

Values of LayerShellEdge.

```foundation
enum LayerShellEdge
```

Variants:

- `Left`

  The Left value.
- `Right`

  The Right value.
- `Top`

  The Top value.
- `Bottom`

  The Bottom value.
- `EntryNumber`

  The EntryNumber value.

#### `LayerShellKeyboardMode`

Values of LayerShellKeyboardMode.

```foundation
enum LayerShellKeyboardMode
```

Variants:

- `None`

  The None value.
- `Exclusive`

  The Exclusive value.
- `OnDemand`

  The OnDemand value.
- `EntryNumber`

  The EntryNumber value.

#### `LayerShellLayer`

Values of LayerShellLayer.

```foundation
enum LayerShellLayer
```

Variants:

- `Background`

  The Background value.
- `Bottom`

  The Bottom value.
- `Top`

  The Top value.
- `Overlay`

  The Overlay value.
- `EntryNumber`

  The EntryNumber value.

#### `LevelBarMode`

Describes how [class@LevelBar] contents should be rendered.

```foundation
enum LevelBarMode
```

Variants:

- `Continuous`

  The Continuous value.
- `Discrete`

  The Discrete value.

#### `License`

The type of license for an application.

```foundation
enum License
```

Variants:

- `Unknown`

  The Unknown value.
- `Custom`

  The Custom value.
- `Gpl20`

  The Gpl20 value.
- `Gpl30`

  The Gpl30 value.
- `Lgpl21`

  The Lgpl21 value.
- `Lgpl30`

  The Lgpl30 value.
- `Bsd`

  The Bsd value.
- `MitX11`

  The MitX11 value.
- `Artistic`

  The Artistic value.
- `Gpl20Only`

  The Gpl20Only value.
- `Gpl30Only`

  The Gpl30Only value.
- `Lgpl21Only`

  The Lgpl21Only value.
- `Lgpl30Only`

  The Lgpl30Only value.
- `Agpl30`

  The Agpl30 value.
- `Agpl30Only`

  The Agpl30Only value.
- `Bsd3`

  The Bsd3 value.
- `Apache20`

  The Apache20 value.
- `Mpl20`

  The Mpl20 value.
- `Value0bsd`

  The Value0bsd value.

#### `ListTabBehavior`

Used to configure the focus behavior in the `SIT_DIR_TAB_FORWARD` and
`SIT_DIR_TAB_BACKWARD` direction, like the <kbd>Tab</kbd> key in a
[class@Sit.ListView].

```foundation
enum ListTabBehavior
```

Variants:

- `All`

  The All value.
- `Item`

  The Item value.
- `Cell`

  The Cell value.

#### `MessageType`

The type of message being displayed in a [class@MessageDialog].

```foundation
enum MessageType
```

Variants:

- `Info`

  The Info value.
- `Warning`

  The Warning value.
- `Question`

  The Question value.
- `Error`

  The Error value.
- `Other`

  The Other value.

#### `MovementStep`

Passed as argument to various keybinding signals for moving the cursor
position.

```foundation
enum MovementStep
```

Variants:

- `LogicalPositions`

  The LogicalPositions value.
- `VisualPositions`

  The VisualPositions value.
- `Words`

  The Words value.
- `DisplayLines`

  The DisplayLines value.
- `DisplayLineEnds`

  The DisplayLineEnds value.
- `Paragraphs`

  The Paragraphs value.
- `ParagraphEnds`

  The ParagraphEnds value.
- `Pages`

  The Pages value.
- `BufferEnds`

  The BufferEnds value.
- `HorizontalPages`

  The HorizontalPages value.

#### `NaturalWrapMode`

Options for selecting a different wrap mode for natural size requests.

```foundation
enum NaturalWrapMode
```

Variants:

- `Inherit`

  The Inherit value.
- `None`

  The None value.
- `Word`

  The Word value.

#### `NotebookTab`

The parameter used in the action signals of `SitNotebook`.

```foundation
enum NotebookTab
```

Variants:

- `First`

  The First value.
- `Last`

  The Last value.

#### `NumberUpLayout`

Used to determine the layout of pages on a sheet when printing multiple pages
per sheet.

```foundation
enum NumberUpLayout
```

Variants:

- `Lrtb`

  The Lrtb value.
- `Lrbt`

  The Lrbt value.
- `Rltb`

  The Rltb value.
- `Rlbt`

  The Rlbt value.
- `Tblr`

  The Tblr value.
- `Tbrl`

  The Tbrl value.
- `Btlr`

  The Btlr value.
- `Btrl`

  The Btrl value.

#### `Ordering`

Describes the way two values can be compared.

```foundation
enum Ordering
```

Variants:

- `Smaller`

  The Smaller value.
- `Equal`

  The Equal value.
- `Larger`

  The Larger value.

#### `Orientation`

Represents the orientation of widgets and other objects.

```foundation
enum Orientation
```

Variants:

- `Horizontal`

  The Horizontal value.
- `Vertical`

  The Vertical value.

#### `Overflow`

Defines how content overflowing a given area should be handled.

```foundation
enum Overflow
```

Variants:

- `Visible`

  The Visible value.
- `Hidden`

  The Hidden value.

#### `PackType`

Represents the packing location of a children in its parent.

```foundation
enum PackType
```

Variants:

- `Start`

  The Start value.
- `End`

  The End value.

#### `PageOrientation`

See also sit_print_settings_set_orientation().

```foundation
enum PageOrientation
```

Variants:

- `Portrait`

  The Portrait value.
- `Landscape`

  The Landscape value.
- `ReversePortrait`

  The ReversePortrait value.
- `ReverseLandscape`

  The ReverseLandscape value.

#### `PageSet`

See also sit_print_job_set_page_set().

```foundation
enum PageSet
```

Variants:

- `All`

  The All value.
- `Even`

  The Even value.
- `Odd`

  The Odd value.

#### `PanDirection`

Describes the panning direction of a [class@GesturePan].

```foundation
enum PanDirection
```

Variants:

- `Left`

  The Left value.
- `Right`

  The Right value.
- `Up`

  The Up value.
- `Down`

  The Down value.

#### `PolicyType`

Determines how the size should be computed to achieve the one of the
visibility mode for the scrollbars.

```foundation
enum PolicyType
```

Variants:

- `Always`

  The Always value.
- `Automatic`

  The Automatic value.
- `Never`

  The Never value.
- `External`

  The External value.

#### `PositionType`

Describes which edge of a widget a certain feature is positioned at.

```foundation
enum PositionType
```

Variants:

- `Left`

  The Left value.
- `Right`

  The Right value.
- `Top`

  The Top value.
- `Bottom`

  The Bottom value.

#### `PrintDuplex`

See also sit_print_settings_set_duplex().

```foundation
enum PrintDuplex
```

Variants:

- `Simplex`

  The Simplex value.
- `Horizontal`

  The Horizontal value.
- `Vertical`

  The Vertical value.

#### `PrintError`

Error codes that identify various errors that can occur while using the SIT
printing support.

```foundation
enum PrintError
```

Variants:

- `General`

  The General value.
- `InternalError`

  The InternalError value.
- `Nomem`

  The Nomem value.
- `InvalidFile`

  The InvalidFile value.

#### `PrintOperationAction`

Determines what action the print operation should perform.

```foundation
enum PrintOperationAction
```

Variants:

- `PrintDialog`

  The PrintDialog value.
- `Print`

  The Print value.
- `Preview`

  The Preview value.
- `Export`

  The Export value.

#### `PrintOperationResult`

The result of a print operation.

```foundation
enum PrintOperationResult
```

Variants:

- `Error`

  The Error value.
- `Apply`

  The Apply value.
- `Cancel`

  The Cancel value.
- `InProgress`

  The InProgress value.

#### `PrintPages`

See also sit_print_job_set_pages()

```foundation
enum PrintPages
```

Variants:

- `All`

  The All value.
- `Current`

  The Current value.
- `Ranges`

  The Ranges value.
- `Selection`

  The Selection value.

#### `PrintQuality`

See also sit_print_settings_set_quality().

```foundation
enum PrintQuality
```

Variants:

- `Low`

  The Low value.
- `Normal`

  The Normal value.
- `High`

  The High value.
- `Draft`

  The Draft value.

#### `PrintStatus`

The status gives a rough indication of the completion of a running print
operation.

```foundation
enum PrintStatus
```

Variants:

- `Initial`

  The Initial value.
- `Preparing`

  The Preparing value.
- `GeneratingData`

  The GeneratingData value.
- `SendingData`

  The SendingData value.
- `Pending`

  The Pending value.
- `PendingIssue`

  The PendingIssue value.
- `Printing`

  The Printing value.
- `Finished`

  The Finished value.
- `FinishedAborted`

  The FinishedAborted value.

#### `PropagationLimit`

Describes limits of a [class@EventController] for handling events targeting
other widgets.

```foundation
enum PropagationLimit
```

Variants:

- `None`

  The None value.
- `SameNative`

  The SameNative value.

#### `PropagationPhase`

Describes the stage at which events are fed into a [class@EventController].

```foundation
enum PropagationPhase
```

Variants:

- `None`

  The None value.
- `Capture`

  The Capture value.
- `Bubble`

  The Bubble value.
- `Target`

  The Target value.

#### `Qos`

Values of Qos.

```foundation
enum Qos
```

Variants:

- `Interactive`

  The Interactive value.
- `User`

  The User value.
- `Utility`

  The Utility value.
- `Background`

  The Background value.

#### `RecentManagerError`

Error codes for `SitRecentManager` operations

```foundation
enum RecentManagerError
```

Variants:

- `NotFound`

  The NotFound value.
- `InvalidUri`

  The InvalidUri value.
- `InvalidEncoding`

  The InvalidEncoding value.
- `NotRegistered`

  The NotRegistered value.
- `Read`

  The Read value.
- `Write`

  The Write value.
- `Unknown`

  The Unknown value.

#### `ReducedMotion`

Values for the [property@Sit.Settings:sit-interface-reduced-motion] and
[property@Sit.CssProvider:prefers-reduced-motion] properties that indicates
the preferred level of motion animations.

```foundation
enum ReducedMotion
```

Variants:

- `NoPreference`

  The NoPreference value.
- `Reduce`

  The Reduce value.

#### `RevealerTransitionType`

These enumeration values describe the possible transitions when the child of
a `SitRevealer` widget is shown or hidden.

```foundation
enum RevealerTransitionType
```

Variants:

- `None`

  The None value.
- `Crossfade`

  The Crossfade value.
- `SlideRight`

  The SlideRight value.
- `SlideLeft`

  The SlideLeft value.
- `SlideUp`

  The SlideUp value.
- `SlideDown`

  The SlideDown value.
- `SwingRight`

  The SwingRight value.
- `SwingLeft`

  The SwingLeft value.
- `SwingUp`

  The SwingUp value.
- `SwingDown`

  The SwingDown value.
- `FadeSlideRight`

  The FadeSlideRight value.
- `FadeSlideLeft`

  The FadeSlideLeft value.
- `FadeSlideUp`

  The FadeSlideUp value.
- `FadeSlideDown`

  The FadeSlideDown value.

#### `ScrollStep`

Passed as argument to various keybinding signals.

```foundation
enum ScrollStep
```

Variants:

- `Steps`

  The Steps value.
- `Pages`

  The Pages value.
- `Ends`

  The Ends value.
- `HorizontalSteps`

  The HorizontalSteps value.
- `HorizontalPages`

  The HorizontalPages value.
- `HorizontalEnds`

  The HorizontalEnds value.

#### `ScrollType`

Scrolling types.

```foundation
enum ScrollType
```

Variants:

- `None`

  The None value.
- `Jump`

  The Jump value.
- `StepBackward`

  The StepBackward value.
- `StepForward`

  The StepForward value.
- `PageBackward`

  The PageBackward value.
- `PageForward`

  The PageForward value.
- `StepUp`

  The StepUp value.
- `StepDown`

  The StepDown value.
- `PageUp`

  The PageUp value.
- `PageDown`

  The PageDown value.
- `StepLeft`

  The StepLeft value.
- `StepRight`

  The StepRight value.
- `PageLeft`

  The PageLeft value.
- `PageRight`

  The PageRight value.
- `Start`

  The Start value.
- `End`

  The End value.

#### `ScrollablePolicy`

Defines the policy to be used in a scrollable widget when updating the
scrolled window adjustments in a given orientation.

```foundation
enum ScrollablePolicy
```

Variants:

- `Minimum`

  The Minimum value.
- `Natural`

  The Natural value.

#### `SelectionMode`

Used to control what selections users are allowed to make.

```foundation
enum SelectionMode
```

Variants:

- `None`

  The None value.
- `Single`

  The Single value.
- `Browse`

  The Browse value.
- `Multiple`

  The Multiple value.

#### `SensitivityType`

Determines how SIT handles the sensitivity of various controls, such as combo
box buttons.

```foundation
enum SensitivityType
```

Variants:

- `Auto`

  The Auto value.
- `On`

  The On value.
- `Off`

  The Off value.

#### `ShortcutScope`

Describes where [class@Shortcut]s added to a [class@ShortcutController] get
handled.

```foundation
enum ShortcutScope
```

Variants:

- `Local`

  The Local value.
- `Managed`

  The Managed value.
- `Global`

  The Global value.

#### `ShortcutType`

SitShortcutType specifies the kind of shortcut that is being described.

```foundation
enum ShortcutType
```

Variants:

- `Accelerator`

  The Accelerator value.
- `GesturePinch`

  The GesturePinch value.
- `GestureStretch`

  The GestureStretch value.
- `GestureRotateClockwise`

  The GestureRotateClockwise value.
- `GestureRotateCounterclockwise`

  The GestureRotateCounterclockwise value.
- `GestureTwoFingerSwipeLeft`

  The GestureTwoFingerSwipeLeft value.
- `GestureTwoFingerSwipeRight`

  The GestureTwoFingerSwipeRight value.
- `Gesture`

  The Gesture value.
- `GestureSwipeLeft`

  The GestureSwipeLeft value.
- `GestureSwipeRight`

  The GestureSwipeRight value.

#### `SizeGroupMode`

The mode of the size group determines the directions in which the size group
affects the requested sizes of its component widgets.

```foundation
enum SizeGroupMode
```

Variants:

- `None`

  The None value.
- `Horizontal`

  The Horizontal value.
- `Vertical`

  The Vertical value.
- `Both`

  The Both value.

#### `SizeRequestMode`

Specifies a preference for height-for-width or width-for-height geometry
management.

```foundation
enum SizeRequestMode
```

Variants:

- `HeightForWidth`

  The HeightForWidth value.
- `WidthForHeight`

  The WidthForHeight value.
- `ConstantSize`

  The ConstantSize value.

#### `SortType`

Determines the direction of a sort.

```foundation
enum SortType
```

Variants:

- `Ascending`

  The Ascending value.
- `Descending`

  The Descending value.

#### `SorterChange`

Describes changes in a sorter in more detail and allows users to optimize
resorting.

```foundation
enum SorterChange
```

Variants:

- `Different`

  The Different value.
- `Inverted`

  The Inverted value.
- `LessStrict`

  The LessStrict value.
- `MoreStrict`

  The MoreStrict value.

#### `SorterOrder`

Describes the type of order that a `SitSorter` may produce.

```foundation
enum SorterOrder
```

Variants:

- `Partial`

  The Partial value.
- `None`

  The None value.
- `Total`

  The Total value.

#### `SpinButtonUpdatePolicy`

Determines whether the spin button displays values outside the adjustment
bounds.

```foundation
enum SpinButtonUpdatePolicy
```

Variants:

- `Always`

  The Always value.
- `IfValid`

  The IfValid value.

#### `SpinType`

The values of the SitSpinType enumeration are used to specify the change to
make in sit_spin_button_spin().

```foundation
enum SpinType
```

Variants:

- `StepForward`

  The StepForward value.
- `StepBackward`

  The StepBackward value.
- `PageForward`

  The PageForward value.
- `PageBackward`

  The PageBackward value.
- `Home`

  The Home value.
- `End`

  The End value.
- `UserDefined`

  The UserDefined value.

#### `StackTransitionType`

Possible transitions between pages in a `SitStack` widget.

```foundation
enum StackTransitionType
```

Variants:

- `None`

  The None value.
- `Crossfade`

  The Crossfade value.
- `SlideRight`

  The SlideRight value.
- `SlideLeft`

  The SlideLeft value.
- `SlideUp`

  The SlideUp value.
- `SlideDown`

  The SlideDown value.
- `SlideLeftRight`

  The SlideLeftRight value.
- `SlideUpDown`

  The SlideUpDown value.
- `OverUp`

  The OverUp value.
- `OverDown`

  The OverDown value.
- `OverLeft`

  The OverLeft value.
- `OverRight`

  The OverRight value.
- `UnderUp`

  The UnderUp value.
- `UnderDown`

  The UnderDown value.
- `UnderLeft`

  The UnderLeft value.
- `UnderRight`

  The UnderRight value.
- `OverUpDown`

  The OverUpDown value.
- `OverDownUp`

  The OverDownUp value.
- `OverLeftRight`

  The OverLeftRight value.
- `OverRightLeft`

  The OverRightLeft value.
- `RotateLeft`

  The RotateLeft value.
- `RotateRight`

  The RotateRight value.
- `RotateLeftRight`

  The RotateLeftRight value.

#### `StringFilterMatchMode`

Specifies how search strings are matched inside text.

```foundation
enum StringFilterMatchMode
```

Variants:

- `Exact`

  The Exact value.
- `Substring`

  The Substring value.
- `Prefix`

  The Prefix value.

#### `SystemSetting`

Values that can be passed to the [vfunc@Sit.Widget.system_setting_changed]
vfunc.

```foundation
enum SystemSetting
```

Variants:

- `Dpi`

  The Dpi value.
- `FontName`

  The FontName value.
- `FontConfig`

  The FontConfig value.
- `Display`

  The Display value.
- `IconTheme`

  The IconTheme value.

#### `TextDirection`

Reading directions for text.

```foundation
enum TextDirection
```

Variants:

- `None`

  The None value.
- `Ltr`

  The Ltr value.
- `Rtl`

  The Rtl value.

#### `TextExtendSelection`

Granularity types that extend the text selection.

```foundation
enum TextExtendSelection
```

Variants:

- `Word`

  The Word value.
- `Line`

  The Line value.

#### `TextViewLayer`

Used to reference the layers of `SitTextView` for the purpose of customized
drawing with the ::snapshot_layer vfunc.

```foundation
enum TextViewLayer
```

Variants:

- `BelowText`

  The BelowText value.
- `AboveText`

  The AboveText value.

#### `TextWindowType`

Used to reference the parts of `SitTextView`.

```foundation
enum TextWindowType
```

Variants:

- `Widget`

  The Widget value.
- `Text`

  The Text value.
- `Left`

  The Left value.
- `Right`

  The Right value.
- `Top`

  The Top value.
- `Bottom`

  The Bottom value.

#### `Unit`

See also sit_print_settings_set_paper_width().

```foundation
enum Unit
```

Variants:

- `None`

  The None value.
- `Points`

  The Points value.
- `Inch`

  The Inch value.
- `Mm`

  The Mm value.

#### `WindowGravity`

Determines which point or edge of a window is meant to remain fixed when a
window changes size.

```foundation
enum WindowGravity
```

Variants:

- `TopLeft`

  The TopLeft value.
- `Top`

  The Top value.
- `TopRight`

  The TopRight value.
- `Left`

  The Left value.
- `Center`

  The Center value.
- `Right`

  The Right value.
- `BottomLeft`

  The BottomLeft value.
- `Bottom`

  The Bottom value.
- `BottomRight`

  The BottomRight value.
- `TopStart`

  The TopStart value.
- `TopEnd`

  The TopEnd value.
- `Start`

  The Start value.
- `End`

  The End value.
- `BottomStart`

  The BottomStart value.
- `BottomEnd`

  The BottomEnd value.

#### `WrapMode`

Describes a type of line wrapping.

```foundation
enum WrapMode
```

Variants:

- `None`

  The None value.
- `Char`

  The Char value.
- `Word`

  The Word value.
- `WordChar`

  The WordChar value.

### Contracts

#### `IsATContext`

Communicates with platform-specific assistive technologies API.

```foundation
contract IsATContext
```

Extends: `IsObject`.

Methods:

##### `ConnectStateChange`

Emitted when the attributes of the accessible for the `SitATContext`
instance change.

```foundation
fn ConnectStateChange(self, $handler fn() void) u64
```

##### `GetAccessible`

Retrieves the `SitAccessible` using this context.

```foundation
fn GetAccessible(self) Accessible
```

##### `GetAccessibleRole`

Retrieves the accessible role of this context.

```foundation
fn GetAccessibleRole(self) AccessibleRole
```

#### `IsAboutDialog`

Displays information about a program.

```foundation
contract IsAboutDialog
```

Extends: `IsWindow`, `IsAccessible`, `IsBuildable`, `IsNative`, `IsRoot`, `IsShortcutManager`.

Methods:

##### `AddCreditSection`

Creates a new section in the "Credits" page.

```foundation
fn AddCreditSection(self, sectionName String, people [String]) void
```

##### `ConnectActivateLink`

Emitted every time a URL is activated.

```foundation
fn ConnectActivateLink(self, $handler fn(String) bool) u64
```

##### `GetArtists`

Returns the names of the artists which are displayed in the credits page.

```foundation
fn GetArtists(self) own List<String>
```

##### `GetAuthors`

Returns the names of the authors which are displayed in the credits page.

```foundation
fn GetAuthors(self) own List<String>
```

##### `GetComments`

Returns the comments string.

```foundation
fn GetComments(self) String
```

##### `GetCopyright`

Returns the copyright string.

```foundation
fn GetCopyright(self) String
```

##### `GetDocumenters`

Returns the name of the documenters which are displayed in the credits
page.

```foundation
fn GetDocumenters(self) own List<String>
```

##### `GetLicense`

Returns the license information.

```foundation
fn GetLicense(self) String
```

##### `GetLicenseType`

Retrieves the license type.

```foundation
fn GetLicenseType(self) License
```

##### `GetLogo`

Returns the paintable displayed as logo in the about dialog.

```foundation
fn GetLogo(self) Option<Paintable>
```

##### `GetLogoIconName`

Returns the icon name displayed as logo in the about dialog.

```foundation
fn GetLogoIconName(self) String
```

##### `GetProgramName`

Returns the program name displayed in the about dialog.

```foundation
fn GetProgramName(self) String
```

##### `GetSystemInformation`

Returns the system information that is shown in the about dialog.

```foundation
fn GetSystemInformation(self) String
```

##### `GetTranslatorCredits`

Returns the translator credits string which is displayed in the credits
page.

```foundation
fn GetTranslatorCredits(self) String
```

##### `GetVersion`

Returns the version string.

```foundation
fn GetVersion(self) String
```

##### `GetWebsite`

Returns the website URL.

```foundation
fn GetWebsite(self) String
```

##### `GetWebsiteLabel`

Returns the label used for the website link.

```foundation
fn GetWebsiteLabel(self) String
```

##### `GetWrapLicense`

Returns whether the license text in the about dialog is automatically
wrapped.

```foundation
fn GetWrapLicense(self) bool
```

##### `SetArtists`

Sets the names of the artists to be displayed in the "Credits" page.

```foundation
fn SetArtists(self, artists [String]) void
```

##### `SetAuthors`

Sets the names of the authors which are displayed in the "Credits" page
of the about dialog.

```foundation
fn SetAuthors(self, authors [String]) void
```

##### `SetComments`

Sets the comments string to display in the about dialog.

```foundation
fn SetComments(self, comments String) void
```

##### `SetCopyright`

Sets the copyright string to display in the about dialog.

```foundation
fn SetCopyright(self, copyright String) void
```

##### `SetDocumenters`

Sets the names of the documenters which are displayed in the "Credits"
page.

```foundation
fn SetDocumenters(self, documenters [String]) void
```

##### `SetLicense`

Sets the license information to be displayed in the about dialog.

```foundation
fn SetLicense(self, license String) void
```

##### `SetLicenseType`

Sets the license of the application showing the about dialog from a list
of known licenses.

```foundation
fn SetLicenseType(self, licenseType License) void
```

##### `SetLogo`

Sets the logo in the about dialog.

```foundation
fn SetLogo(self, logo IsPaintable) void
```

##### `SetLogoIconName`

Sets the icon name to be displayed as logo in the about dialog.

```foundation
fn SetLogoIconName(self, iconName String) void
```

##### `SetProgramName`

Sets the name to display in the about dialog.

```foundation
fn SetProgramName(self, name String) void
```

##### `SetSystemInformation`

Sets the system information to be displayed in the about dialog.

```foundation
fn SetSystemInformation(self, systemInformation String) void
```

##### `SetTranslatorCredits`

Sets the translator credits string which is displayed in the credits
page.

```foundation
fn SetTranslatorCredits(self, translatorCredits String) void
```

##### `SetVersion`

Sets the version string to display in the about dialog.

```foundation
fn SetVersion(self, version String) void
```

##### `SetWebsite`

Sets the URL to use for the website link.

```foundation
fn SetWebsite(self, website String) void
```

##### `SetWebsiteLabel`

Sets the label to be used for the website link.

```foundation
fn SetWebsiteLabel(self, websiteLabel String) void
```

##### `SetWrapLicense`

Sets whether the license text in the about dialog should be automatically
wrapped.

```foundation
fn SetWrapLicense(self, wrapLicense bool) void
```

##### `UnsetLogo`

Sets the logo in the about dialog.

```foundation
fn UnsetLogo(self) void
```

#### `IsAccessible`

An interface for describing UI elements for Assistive Technologies.

```foundation
contract IsAccessible
```

Extends: `IsObject`.

Methods:

##### `Announce`

Requests the user's screen reader to announce the given message.

```foundation
fn Announce(self, message String, priority AccessibleAnnouncementPriority) void
```

##### `GetAccessibleId`

Retrieves the accessible identifier for the accessible object.

```foundation
fn GetAccessibleId(self) String
```

##### `GetAccessibleParent`

Retrieves the accessible parent for an accessible object.

```foundation
fn GetAccessibleParent(self) Option<Accessible>
```

##### `GetAccessibleRole`

Retrieves the accessible role of an accessible object.

```foundation
fn GetAccessibleRole(self) AccessibleRole
```

##### `GetAtContext`

Retrieves the implementation for the given accessible object.

```foundation
fn GetAtContext(self) ATContext
```

##### `GetBounds`

Queries the coordinates and dimensions of this accessible This
functionality can be overridden by `SitAccessible` implementations, e.g.

```foundation
fn GetBounds(self) Option<AccessibleGetBoundsResult>
```

##### `GetFirstAccessibleChild`

Retrieves the first accessible child of an accessible object.

```foundation
fn GetFirstAccessibleChild(self) Option<Accessible>
```

##### `GetNextAccessibleSibling`

Retrieves the next accessible sibling of an accessible object

```foundation
fn GetNextAccessibleSibling(self) Option<Accessible>
```

##### `GetPlatformState`

Queries a platform state, such as focus.

```foundation
fn GetPlatformState(self, state AccessiblePlatformState) bool
```

##### `ResetProperty`

Resets the accessible property to its default value.

```foundation
fn ResetProperty(self, property AccessibleProperty) void
```

##### `ResetRelation`

Resets the accessible relation to its default value.

```foundation
fn ResetRelation(self, relation AccessibleRelation) void
```

##### `ResetState`

Resets the accessible state to its default value.

```foundation
fn ResetState(self, state AccessibleState) void
```

##### `SetAccessibleParent`

Sets the parent and sibling of an accessible object.

```foundation
fn SetAccessibleParent(self, parent IsAccessible, nextSibling IsAccessible) void
```

##### `UnsetAccessibleParent`

Sets the parent and sibling of an accessible object.

```foundation
fn UnsetAccessibleParent(self) void
```

##### `UpdateNextAccessibleSibling`

Updates the next accessible sibling.

```foundation
fn UpdateNextAccessibleSibling(self, newSibling IsAccessible) void
```

##### `UpdatePlatformState`

Informs ATs that the platform state has changed.

```foundation
fn UpdatePlatformState(self, state AccessiblePlatformState) void
```

#### `IsAccessibleHyperlink`

Represents a link (i.e.

```foundation
contract IsAccessibleHyperlink
```

Extends: `IsObject`, `IsAccessible`.

Methods:

##### `SetPlatformState`

Sets a platform state on the accessible.

```foundation
fn SetPlatformState(self, state AccessiblePlatformState, enabled bool) void
```

#### `IsAccessibleHypertext`

An interface for accessible objects containing links.

```foundation
contract IsAccessibleHypertext
```

Extends: `IsObject`, `IsAccessible`.

#### `IsAccessibleRange`

An interface for accessible objects containing a numeric value.

```foundation
contract IsAccessibleRange
```

Extends: `IsObject`, `IsAccessible`.

#### `IsAccessibleText`

An interface for accessible objects containing formatted text.

```foundation
contract IsAccessibleText
```

Extends: `IsObject`, `IsAccessible`.

Methods:

##### `UpdateCaretPosition`

Updates the position of the caret.

```foundation
fn UpdateCaretPosition(self) void
```

##### `UpdateContents`

Notifies assistive technologies of a change in contents.

```foundation
fn UpdateContents(self, change AccessibleTextContentChange, start u32, end u32) void
```

##### `UpdateSelectionBound`

Updates the boundary of the selection.

```foundation
fn UpdateSelectionBound(self) void
```

#### `IsActionBar`

Presents contextual actions.

```foundation
contract IsActionBar
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetCenterWidget`

Retrieves the center bar widget of the bar.

```foundation
fn GetCenterWidget(self) Option<Widget>
```

##### `GetRevealed`

Gets whether the contents of the action bar are revealed.

```foundation
fn GetRevealed(self) bool
```

##### `PackEnd`

Adds a child to the action bar, packed with reference to the end of the
action bar.

```foundation
fn PackEnd(self, child IsWidget) void
```

##### `PackStart`

Adds a child to the action, packed with reference to the start of the
action bar.

```foundation
fn PackStart(self, child IsWidget) void
```

##### `Remove`

Removes a child from the action bar.

```foundation
fn Remove(self, child IsWidget) void
```

##### `SetCenterWidget`

Sets the center widget for the action bar.

```foundation
fn SetCenterWidget(self, centerWidget IsWidget) void
```

##### `SetRevealed`

Reveals or conceals the content of the action bar.

```foundation
fn SetRevealed(self, revealed bool) void
```

##### `UnsetCenterWidget`

Sets the center widget for the action bar.

```foundation
fn UnsetCenterWidget(self) void
```

#### `IsActionable`

Provides a way to associate widgets with actions.

```foundation
contract IsActionable
```

Extends: `IsObject`, `IsWidget`.

Methods:

##### `GetActionName`

Gets the action name for @actionable.

```foundation
fn GetActionName(self) String
```

##### `SetActionName`

Specifies the name of the action with which this widget should be
associated.

```foundation
fn SetActionName(self, actionName String) void
```

##### `SetDetailedActionName`

Sets the action-name and associated string target value of an actionable
widget.

```foundation
fn SetDetailedActionName(self, detailedActionName String) void
```

#### `IsActivateAction`

Activates a widget.

```foundation
contract IsActivateAction
```

Extends: `IsShortcutAction`.

#### `IsAdjustment`

A model for a numeric value.

```foundation
contract IsAdjustment
```

Extends: `IsInitiallyUnowned`.

Methods:

##### `ClampPage`

Updates the value of the adjustment to ensure that the given range is
contained in the current page.

```foundation
fn ClampPage(self, lower f64, upper f64) void
```

##### `Configure`

Sets all properties of the adjustment at once.

```foundation
fn Configure(self, valueValue f64, lower f64, upper f64, stepIncrement f64, pageIncrement f64, pageSize f64) void
```

##### `ConnectChanged`

Emitted when one or more of the `SitAdjustment` properties have been
changed.

```foundation
fn ConnectChanged(self, $handler fn() void) u64
```

##### `ConnectValueChanged`

Emitted when the value has been changed.

```foundation
fn ConnectValueChanged(self, $handler fn() void) u64
```

##### `GetLower`

Retrieves the minimum value of the adjustment.

```foundation
fn GetLower(self) f64
```

##### `GetMinimumIncrement`

Gets the smaller of step increment and page increment.

```foundation
fn GetMinimumIncrement(self) f64
```

##### `GetPageIncrement`

Retrieves the page increment of the adjustment.

```foundation
fn GetPageIncrement(self) f64
```

##### `GetPageSize`

Retrieves the page size of the adjustment.

```foundation
fn GetPageSize(self) f64
```

##### `GetStepIncrement`

Retrieves the step increment of the adjustment.

```foundation
fn GetStepIncrement(self) f64
```

##### `GetUpper`

Retrieves the maximum value of the adjustment.

```foundation
fn GetUpper(self) f64
```

##### `GetValue`

Gets the current value of the adjustment.

```foundation
fn GetValue(self) f64
```

##### `SetLower`

Sets the minimum value of the adjustment.

```foundation
fn SetLower(self, lower f64) void
```

##### `SetPageIncrement`

Sets the page increment of the adjustment.

```foundation
fn SetPageIncrement(self, pageIncrement f64) void
```

##### `SetPageSize`

Sets the page size of the adjustment.

```foundation
fn SetPageSize(self, pageSize f64) void
```

##### `SetStepIncrement`

Sets the step increment of the adjustment.

```foundation
fn SetStepIncrement(self, stepIncrement f64) void
```

##### `SetUpper`

Sets the maximum value of the adjustment.

```foundation
fn SetUpper(self, upper f64) void
```

##### `SetValue`

Sets the `SitAdjustment` value.

```foundation
fn SetValue(self, valueValue f64) void
```

#### `IsAlertDialog`

Collects the arguments that are needed to present a message to the user.

```foundation
contract IsAlertDialog
```

Extends: `IsObject`.

Methods:

##### `Choose`

Shows the alert to the user.

```foundation
fn Choose(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `ChooseFinish`

Finishes the [method@Sit.AlertDialog.choose] call.

```foundation
fn ChooseFinish(self, resultValue IsAsyncResult) Result<i32, Error>
```

##### `GetButtons`

Returns the button labels for the alert.

```foundation
fn GetButtons(self) own List<String>
```

##### `GetCancelButton`

Returns the index of the cancel button.

```foundation
fn GetCancelButton(self) i32
```

##### `GetDefaultButton`

Returns the index of the default button.

```foundation
fn GetDefaultButton(self) i32
```

##### `GetDetail`

Returns the detail text that will be shown in the alert.

```foundation
fn GetDetail(self) String
```

##### `GetMessage`

Returns the message that will be shown in the alert.

```foundation
fn GetMessage(self) String
```

##### `GetModal`

Returns whether the alert blocks interaction with the parent window while
it is presented.

```foundation
fn GetModal(self) bool
```

##### `SetButtons`

Sets the button labels for the alert.

```foundation
fn SetButtons(self, labels [String]) void
```

##### `SetCancelButton`

Sets the index of the cancel button.

```foundation
fn SetCancelButton(self, button i32) void
```

##### `SetDefaultButton`

Sets the index of the default button.

```foundation
fn SetDefaultButton(self, button i32) void
```

##### `SetDetail`

Sets the detail text that will be shown in the alert.

```foundation
fn SetDetail(self, detail String) void
```

##### `SetMessage`

Sets the message that will be shown in the alert.

```foundation
fn SetMessage(self, message String) void
```

##### `SetModal`

Sets whether the alert blocks interaction with the parent window while it
is presented.

```foundation
fn SetModal(self, modal bool) void
```

##### `Show`

Shows the alert to the user.

```foundation
fn Show(self, parent IsWindow) void
```

#### `IsAlternativeTrigger`

Combines two shortcut triggers.

```foundation
contract IsAlternativeTrigger
```

Extends: `IsShortcutTrigger`.

Methods:

##### `GetFirst`

Gets the first of the two alternative triggers that may trigger @self.

```foundation
fn GetFirst(self) ShortcutTrigger
```

##### `GetSecond`

Gets the second of the two alternative triggers that may trigger @self.

```foundation
fn GetSecond(self) ShortcutTrigger
```

#### `IsAnyFilter`

Matches an item when at least one of its filters matches.

```foundation
contract IsAnyFilter
```

Extends: `IsMultiFilter`, `IsListModel`, `IsBuildable`.

#### `IsApplication`

A high-level API for writing applications.

```foundation
contract IsApplication
```

Extends: `IsApplication`, `IsActionGroup`, `IsActionMap`.

Methods:

##### `AddWindow`

Adds a window to the application.

```foundation
fn AddWindow(self, window IsWindow) void
```

##### `ConnectQueryEnd`

Emitted when the session manager is about to end the session.

```foundation
fn ConnectQueryEnd(self, $handler fn() void) u64
```

##### `ConnectWindowAdded`

Emitted when a window is added to an application.

```foundation
fn ConnectWindowAdded(self, $handler fn(Window) void) u64
```

##### `ConnectWindowRemoved`

Emitted when a window is removed from an application.

```foundation
fn ConnectWindowRemoved(self, $handler fn(Window) void) u64
```

##### `GetAccelsForAction`

Gets the accelerators that are currently associated with the given
action.

```foundation
fn GetAccelsForAction(self, detailedActionName String) own List<String>
```

##### `GetActionsForAccel`

Returns the list of actions (possibly empty) that the accelerator maps
to.

```foundation
fn GetActionsForAccel(self, accel String) own List<String>
```

##### `GetActiveWindow`

Gets the “active” window for the application.

```foundation
fn GetActiveWindow(self) Option<Window>
```

##### `GetMenuById`

Gets a menu from automatically loaded resources.

```foundation
fn GetMenuById(self, id String) Option<Menu>
```

##### `GetMenubar`

Returns the menu model for the menu bar of the application.

```foundation
fn GetMenubar(self) Option<MenuModel>
```

##### `GetWindowById`

Returns the window with the given ID.

```foundation
fn GetWindowById(self, id u32) Option<Window>
```

##### `Inhibit`

Informs the session manager that certain types of actions should be
inhibited.

```foundation
fn Inhibit(self, window IsWindow, flags u32, reason String) u32
```

##### `ListActionDescriptions`

Lists the detailed action names which have associated accelerators.

```foundation
fn ListActionDescriptions(self) own List<String>
```

##### `RemoveWindow`

Remove a window from the application.

```foundation
fn RemoveWindow(self, window IsWindow) void
```

##### `SetAccelsForAction`

Sets zero or more keyboard accelerators that will trigger the given
action.

```foundation
fn SetAccelsForAction(self, detailedActionName String, accels [String]) void
```

##### `SetMenubar`

Sets or unsets the menubar for windows of the application.

```foundation
fn SetMenubar(self, menubar IsMenuModel) void
```

##### `Uninhibit`

Removes an inhibitor that has been previously established.

```foundation
fn Uninhibit(self, cookie u32) void
```

##### `UnsetMenubar`

Sets or unsets the menubar for windows of the application.

```foundation
fn UnsetMenubar(self) void
```

#### `IsApplicationWindow`

A `SitWindow` subclass that integrates with `SitApplication`.

```foundation
contract IsApplicationWindow
```

Extends: `IsWindow`, `IsActionGroup`, `IsActionMap`, `IsAccessible`, `IsBuildable`, `IsNative`, `IsRoot`, `IsShortcutManager`.

Methods:

##### `GetId`

Returns the unique ID of the window.

```foundation
fn GetId(self) u32
```

##### `GetShowMenubar`

Returns whether the window will display a menubar for the app menu and
menubar as needed.

```foundation
fn GetShowMenubar(self) bool
```

##### `SetShowMenubar`

Sets whether the window will display a menubar for the app menu and
menubar as needed.

```foundation
fn SetShowMenubar(self, showMenubar bool) void
```

#### `IsAspectFrame`

Preserves the aspect ratio of its child.

```foundation
contract IsAspectFrame
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetChild`

Gets the child widget of @self.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetObeyChild`

Returns whether the child's size request should override the set aspect
ratio of the `SitAspectFrame`.

```foundation
fn GetObeyChild(self) bool
```

##### `GetRatio`

Returns the desired aspect ratio of the child.

```foundation
fn GetRatio(self) f32
```

##### `GetXalign`

Returns the horizontal alignment of the child within the allocation of
the `SitAspectFrame`.

```foundation
fn GetXalign(self) f32
```

##### `GetYalign`

Returns the vertical alignment of the child within the allocation of the
`SitAspectFrame`.

```foundation
fn GetYalign(self) f32
```

##### `SetChild`

Sets the child widget of @self.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetObeyChild`

Sets whether the aspect ratio of the child's size request should override
the set aspect ratio of the `SitAspectFrame`.

```foundation
fn SetObeyChild(self, obeyChild bool) void
```

##### `SetRatio`

Sets the desired aspect ratio of the child.

```foundation
fn SetRatio(self, ratio f32) void
```

##### `SetXalign`

Sets the horizontal alignment of the child within the allocation of the
`SitAspectFrame`.

```foundation
fn SetXalign(self, xalign f32) void
```

##### `SetYalign`

Sets the vertical alignment of the child within the allocation of the
`SitAspectFrame`.

```foundation
fn SetYalign(self, yalign f32) void
```

##### `UnsetChild`

Sets the child widget of @self.

```foundation
fn UnsetChild(self) void
```

#### `IsBinLayout`

A layout manager for widgets with a single child.

```foundation
contract IsBinLayout
```

Extends: `IsLayoutManager`.

#### `IsBitset`

A set of unsigned integers.

```foundation
contract IsBitset
```

Methods:

##### `Add`

Adds @value to @self if it wasn't part of it before.

```foundation
fn Add(self, valueValue u32) bool
```

##### `AddRange`

Adds all values from @start (inclusive) to @start + @n_items (exclusive)
in @self.

```foundation
fn AddRange(self, start u32, nItems u32) void
```

##### `AddRangeClosed`

Adds the closed range [@first, @last], so @first, @last and all values in
between.

```foundation
fn AddRangeClosed(self, first u32, last u32) void
```

##### `AddRectangle`

Interprets the values as a 2-dimensional boolean grid with the given
@stride and inside that grid, adds a rectangle with the given @width and
@height.

```foundation
fn AddRectangle(self, start u32, width u32, height u32, stride u32) void
```

##### `Contains`

Checks if the given @value has been added to @self

```foundation
fn Contains(self, valueValue u32) bool
```

##### `Difference`

Sets @self to be the symmetric difference of @self and @other.

```foundation
fn Difference(self, other IsBitset) void
```

##### `Equals`

Returns true if @self and @other contain the same values.

```foundation
fn Equals(self, other IsBitset) bool
```

##### `GetMaximum`

Returns the largest value in @self.

```foundation
fn GetMaximum(self) u32
```

##### `GetMinimum`

Returns the smallest value in @self.

```foundation
fn GetMinimum(self) u32
```

##### `GetNth`

Returns the value of the @nth item in self.

```foundation
fn GetNth(self, nth u32) u32
```

##### `GetSize`

Gets the number of values that were added to the set.

```foundation
fn GetSize(self) u64
```

##### `GetSizeInRange`

Gets the number of values that are part of the set from @first to @last
(inclusive).

```foundation
fn GetSizeInRange(self, first u32, last u32) u64
```

##### `Intersect`

Sets @self to be the intersection of @self and @other.

```foundation
fn Intersect(self, other IsBitset) void
```

##### `IsEmpty`

Check if no value is contained in bitset.

```foundation
fn IsEmpty(self) bool
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `Remove`

Removes @value from @self if it was part of it before.

```foundation
fn Remove(self, valueValue u32) bool
```

##### `RemoveAll`

Removes all values from the bitset so that it is empty again.

```foundation
fn RemoveAll(self) void
```

##### `RemoveRange`

Removes all values from @start (inclusive) to @start + @n_items
(exclusive) in @self.

```foundation
fn RemoveRange(self, start u32, nItems u32) void
```

##### `RemoveRangeClosed`

Removes the closed range [@first, @last], so @first, @last and all values
in between.

```foundation
fn RemoveRangeClosed(self, first u32, last u32) void
```

##### `RemoveRectangle`

Interprets the values as a 2-dimensional boolean grid with the given
@stride and inside that grid, removes a rectangle with the given @width
and @height.

```foundation
fn RemoveRectangle(self, start u32, width u32, height u32, stride u32) void
```

##### `ShiftLeft`

Shifts all values in @self to the left by @amount.

```foundation
fn ShiftLeft(self, amount u32) void
```

##### `ShiftRight`

Shifts all values in @self to the right by @amount.

```foundation
fn ShiftRight(self, amount u32) void
```

##### `Splice`

This is a support function for `GListModel` handling, by mirroring the
`GlistModel::items-changed` signal.

```foundation
fn Splice(self, position u32, removed u32, added u32) void
```

##### `Subtract`

Sets @self to be the subtraction of @other from @self.

```foundation
fn Subtract(self, other IsBitset) void
```

##### `Union`

Sets @self to be the union of @self and @other.

```foundation
fn Union(self, other IsBitset) void
```

#### `IsBoolFilter`

Evaluates a boolean expression to determine whether to include items.

```foundation
contract IsBoolFilter
```

Extends: `IsFilter`.

Methods:

##### `GetExpression`

Gets the expression that the filter evaluates for each item.

```foundation
fn GetExpression(self) Option<Expression>
```

##### `GetInvert`

Returns whether the filter inverts the expression.

```foundation
fn GetInvert(self) bool
```

##### `SetExpression`

Sets the expression that the filter uses to check if items should be
filtered.

```foundation
fn SetExpression(self, expression IsExpression) void
```

##### `SetInvert`

Sets whether the filter should invert the expression.

```foundation
fn SetInvert(self, invert bool) void
```

##### `UnsetExpression`

Sets the expression that the filter uses to check if items should be
filtered.

```foundation
fn UnsetExpression(self) void
```

#### `IsBox`

Arranges child widgets into a single row or column.

```foundation
contract IsBox
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsOrientable`.

Methods:

##### `Append`

Adds a child at the end.

```foundation
fn Append(self, child IsWidget) void
```

##### `GetBaselineChild`

Gets the value set by [method@Sit.Box.set_baseline_child].

```foundation
fn GetBaselineChild(self) i32
```

##### `GetBaselinePosition`

Gets the value set by [method@Sit.Box.set_baseline_position].

```foundation
fn GetBaselinePosition(self) BaselinePosition
```

##### `GetHomogeneous`

Returns whether the box is homogeneous.

```foundation
fn GetHomogeneous(self) bool
```

##### `GetSpacing`

Gets the value set by [method@Sit.Box.set_spacing].

```foundation
fn GetSpacing(self) i32
```

##### `InsertChildAfter`

Inserts a child at a specific position.

```foundation
fn InsertChildAfter(self, child IsWidget, sibling IsWidget) void
```

##### `Prepend`

Adds a child at the beginning.

```foundation
fn Prepend(self, child IsWidget) void
```

##### `Remove`

Removes a child widget from the box.

```foundation
fn Remove(self, child IsWidget) void
```

##### `ReorderChildAfter`

Moves a child to a different position.

```foundation
fn ReorderChildAfter(self, child IsWidget, sibling IsWidget) void
```

##### `SetBaselineChild`

Sets the baseline child of a box.

```foundation
fn SetBaselineChild(self, child i32) void
```

##### `SetBaselinePosition`

Sets the baseline position of a box.

```foundation
fn SetBaselinePosition(self, position BaselinePosition) void
```

##### `SetHomogeneous`

Sets whether or not all children are given equal space in the box.

```foundation
fn SetHomogeneous(self, homogeneous bool) void
```

##### `SetSpacing`

Sets the number of pixels to place between children.

```foundation
fn SetSpacing(self, spacing i32) void
```

#### `IsBoxLayout`

Arranges children in a single row or column.

```foundation
contract IsBoxLayout
```

Extends: `IsLayoutManager`, `IsOrientable`.

Methods:

##### `GetBaselineChild`

Gets the value set by sit_box_layout_set_baseline_child().

```foundation
fn GetBaselineChild(self) i32
```

##### `GetBaselinePosition`

Gets the value set by sit_box_layout_set_baseline_position().

```foundation
fn GetBaselinePosition(self) BaselinePosition
```

##### `GetHomogeneous`

Returns whether the layout is set to be homogeneous.

```foundation
fn GetHomogeneous(self) bool
```

##### `GetSpacing`

Returns the space that @box_layout puts between children.

```foundation
fn GetSpacing(self) u32
```

##### `SetBaselineChild`

Sets the index of the child that determines the baseline in vertical
layout.

```foundation
fn SetBaselineChild(self, child i32) void
```

##### `SetBaselinePosition`

Sets the baseline position of a box layout.

```foundation
fn SetBaselinePosition(self, position BaselinePosition) void
```

##### `SetHomogeneous`

Sets whether the box layout will allocate the same size to all children.

```foundation
fn SetHomogeneous(self, homogeneous bool) void
```

##### `SetSpacing`

Sets how much spacing to put between children.

```foundation
fn SetSpacing(self, spacing u32) void
```

#### `IsBuildable`

Allows objects to extend and customize deserialization from ui files.

```foundation
contract IsBuildable
```

Extends: `IsObject`.

Methods:

##### `GetBuildableId`

Gets the ID of the @buildable object.

```foundation
fn GetBuildableId(self) String
```

#### `IsBuilder`

Reads XML descriptions of a user interface and instantiates the described
objects.

```foundation
contract IsBuilder
```

Extends: `IsObject`.

Methods:

##### `AddFromFile`

Parses a file containing a UI definition and merges it with the current
contents of @builder.

```foundation
fn AddFromFile(self, filename String) Result<bool, Error>
```

##### `AddFromResource`

Parses a resource file containing a UI definition and merges it with the
current contents of @builder.

```foundation
fn AddFromResource(self, resourcePath String) Result<bool, Error>
```

##### `AddFromString`

Parses a string containing a UI definition and merges it with the current
contents of @builder.

```foundation
fn AddFromString(self, buffer String, length isize) Result<bool, Error>
```

##### `AddObjectsFromFile`

Parses a file containing a UI definition building only the requested
objects and merges them with the current contents of @builder.

```foundation
fn AddObjectsFromFile(self, filename String, objectIds [String]) Result<bool, Error>
```

##### `AddObjectsFromResource`

Parses a resource file containing a UI definition, building only the
requested objects and merges them with the current contents of @builder.

```foundation
fn AddObjectsFromResource(self, resourcePath String, objectIds [String]) Result<bool, Error>
```

##### `AddObjectsFromString`

Parses a string containing a UI definition, building only the requested
objects and merges them with the current contents of @builder.

```foundation
fn AddObjectsFromString(self, buffer String, length isize, objectIds [String]) Result<bool, Error>
```

##### `ExposeObject`

Add @object to the @builder object pool so it can be referenced just like
any other object built by builder.

```foundation
fn ExposeObject(self, name String, object IsObject) void
```

##### `ExtendWithTemplate`

Main private entry point for building composite components from template
XML.

```foundation
fn ExtendWithTemplate(self, object IsObject, templateType usize, buffer String, length isize) Result<bool, Error>
```

##### `GetCurrentObject`

Gets the current object set via sit_builder_set_current_object().

```foundation
fn GetCurrentObject(self) Option<Object>
```

##### `GetObject`

Gets the object named @name.

```foundation
fn GetObject(self, name String) Option<Object>
```

##### `GetScope`

Gets the scope in use that was set via sit_builder_set_scope().

```foundation
fn GetScope(self) BuilderScope
```

##### `GetTranslationDomain`

Gets the translation domain of @builder.

```foundation
fn GetTranslationDomain(self) String
```

##### `GetTypeFromName`

Looks up a type by name.

```foundation
fn GetTypeFromName(self, typeName String) usize
```

##### `SetCurrentObject`

Sets the current object for the @builder.

```foundation
fn SetCurrentObject(self, currentObject IsObject) void
```

##### `SetScope`

Sets the scope the builder should operate in.

```foundation
fn SetScope(self, scope IsBuilderScope) void
```

##### `SetTranslationDomain`

Sets the translation domain of @builder.

```foundation
fn SetTranslationDomain(self, domain String) void
```

##### `UnsetCurrentObject`

Sets the current object for the @builder.

```foundation
fn UnsetCurrentObject(self) void
```

##### `UnsetScope`

Sets the scope the builder should operate in.

```foundation
fn UnsetScope(self) void
```

#### `IsBuilderCScope`

A `SitBuilderScope` implementation for the C language.

```foundation
contract IsBuilderCScope
```

Extends: `IsObject`, `IsBuilderScope`.

#### `IsBuilderListItemFactory`

Creates widgets by instantiating `SitBuilder` UI templates.

```foundation
contract IsBuilderListItemFactory
```

Extends: `IsListItemFactory`.

Methods:

##### `GetResource`

If the data references a resource, gets the path of that resource.

```foundation
fn GetResource(self) String
```

##### `GetScope`

Gets the scope used when constructing listitems.

```foundation
fn GetScope(self) Option<BuilderScope>
```

#### `IsBuilderScope`

Provides language binding support to `SitBuilder`.

```foundation
contract IsBuilderScope
```

Extends: `IsObject`.

#### `IsButton`

Calls a callback function when the button is clicked.

```foundation
contract IsButton
```

Extends: `IsWidget`, `IsAccessible`, `IsActionable`, `IsBuildable`.

Methods:

##### `ConnectActivate`

Emitted to animate press then release.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `ConnectClicked`

Emitted when the button has been activated (pressed and released).

```foundation
fn ConnectClicked(self, $handler fn() void) u64
```

##### `GetCanShrink`

Retrieves whether the button can be smaller than the natural size of its
contents.

```foundation
fn GetCanShrink(self) bool
```

##### `GetChild`

Gets the child widget of @button.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetHasFrame`

Returns whether the button has a frame.

```foundation
fn GetHasFrame(self) bool
```

##### `GetIconName`

Returns the icon name of the button.

```foundation
fn GetIconName(self) String
```

##### `GetLabel`

Fetches the text from the label of the button.

```foundation
fn GetLabel(self) String
```

##### `GetUseUnderline`

gets whether underlines are interpreted as mnemonics.

```foundation
fn GetUseUnderline(self) bool
```

##### `SetCanShrink`

Sets whether the button size can be smaller than the natural size of its
contents.

```foundation
fn SetCanShrink(self, canShrink bool) void
```

##### `SetChild`

Sets the child widget of @button.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetHasFrame`

Sets the style of the button.

```foundation
fn SetHasFrame(self, hasFrame bool) void
```

##### `SetIconName`

Adds a `SitImage` with the given icon name as a child.

```foundation
fn SetIconName(self, iconName String) void
```

##### `SetLabel`

Sets the text of the label of the button to @label.

```foundation
fn SetLabel(self, label String) void
```

##### `SetUseUnderline`

Sets whether to use underlines as mnemonics.

```foundation
fn SetUseUnderline(self, useUnderline bool) void
```

##### `UnsetChild`

Sets the child widget of @button.

```foundation
fn UnsetChild(self) void
```

#### `IsCClosureExpression`

A variant of `SitClosureExpression` using a C closure.

```foundation
contract IsCClosureExpression
```

Extends: `IsExpression`.

#### `IsCalendar`

Displays a Gregorian calendar, one month at a time.

```foundation
contract IsCalendar
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `ClearMarks`

Remove all visual markers.

```foundation
fn ClearMarks(self) void
```

##### `ConnectDaySelected`

Emitted when the user selects a day.

```foundation
fn ConnectDaySelected(self, $handler fn() void) u64
```

##### `ConnectNextMonth`

Emitted when the user switches to the next month.

```foundation
fn ConnectNextMonth(self, $handler fn() void) u64
```

##### `ConnectNextYear`

Emitted when user switches to the next year.

```foundation
fn ConnectNextYear(self, $handler fn() void) u64
```

##### `ConnectPrevMonth`

Emitted when the user switches to the previous month.

```foundation
fn ConnectPrevMonth(self, $handler fn() void) u64
```

##### `ConnectPrevYear`

Emitted when user switches to the previous year.

```foundation
fn ConnectPrevYear(self, $handler fn() void) u64
```

##### `GetDay`

Gets the day of the selected date.

```foundation
fn GetDay(self) i32
```

##### `GetDayIsMarked`

Returns if the @day of the @calendar is already marked.

```foundation
fn GetDayIsMarked(self, day u32) bool
```

##### `GetMonth`

Gets the month of the selected date.

```foundation
fn GetMonth(self) i32
```

##### `GetShowDayNames`

Returns whether @self is currently showing the names of the week days.

```foundation
fn GetShowDayNames(self) bool
```

##### `GetShowHeading`

Returns whether @self is currently showing the heading.

```foundation
fn GetShowHeading(self) bool
```

##### `GetShowWeekNumbers`

Returns whether @self is showing week numbers right now.

```foundation
fn GetShowWeekNumbers(self) bool
```

##### `GetYear`

Gets the year of the selected date.

```foundation
fn GetYear(self) i32
```

##### `MarkDay`

Places a visual marker on a particular day of the current month.

```foundation
fn MarkDay(self, day u32) void
```

##### `SetDay`

Sets the day for the selected date.

```foundation
fn SetDay(self, day i32) void
```

##### `SetMonth`

Sets the month for the selected date.

```foundation
fn SetMonth(self, month i32) void
```

##### `SetShowDayNames`

Sets whether the calendar shows day names.

```foundation
fn SetShowDayNames(self, valueValue bool) void
```

##### `SetShowHeading`

Sets whether the calendar should show a heading.

```foundation
fn SetShowHeading(self, valueValue bool) void
```

##### `SetShowWeekNumbers`

Sets whether week numbers are shown in the calendar.

```foundation
fn SetShowWeekNumbers(self, valueValue bool) void
```

##### `SetYear`

Sets the year for the selected date.

```foundation
fn SetYear(self, year i32) void
```

##### `UnmarkDay`

Removes the visual marker from a particular day.

```foundation
fn UnmarkDay(self, day u32) void
```

#### `IsCallbackAction`

Invokes a callback.

```foundation
contract IsCallbackAction
```

Extends: `IsShortcutAction`.

#### `IsCenterBox`

Arranges three children in a row, keeping the middle child centered as well
as possible.

```foundation
contract IsCenterBox
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsOrientable`.

Methods:

##### `GetBaselinePosition`

Gets the baseline position of the center box.

```foundation
fn GetBaselinePosition(self) BaselinePosition
```

##### `GetCenterWidget`

Gets the center widget.

```foundation
fn GetCenterWidget(self) Option<Widget>
```

##### `GetEndWidget`

Gets the end widget.

```foundation
fn GetEndWidget(self) Option<Widget>
```

##### `GetShrinkCenterLast`

Gets whether the center widget shrinks after other children.

```foundation
fn GetShrinkCenterLast(self) bool
```

##### `GetStartWidget`

Gets the start widget.

```foundation
fn GetStartWidget(self) Option<Widget>
```

##### `SetBaselinePosition`

Sets the baseline position of a center box.

```foundation
fn SetBaselinePosition(self, position BaselinePosition) void
```

##### `SetCenterWidget`

Sets the center widget.

```foundation
fn SetCenterWidget(self, child IsWidget) void
```

##### `SetEndWidget`

Sets the end widget.

```foundation
fn SetEndWidget(self, child IsWidget) void
```

##### `SetShrinkCenterLast`

Sets whether to shrink the center widget after other children.

```foundation
fn SetShrinkCenterLast(self, shrinkCenterLast bool) void
```

##### `SetStartWidget`

Sets the start widget.

```foundation
fn SetStartWidget(self, child IsWidget) void
```

##### `UnsetCenterWidget`

Sets the center widget.

```foundation
fn UnsetCenterWidget(self) void
```

##### `UnsetEndWidget`

Sets the end widget.

```foundation
fn UnsetEndWidget(self) void
```

##### `UnsetStartWidget`

Sets the start widget.

```foundation
fn UnsetStartWidget(self) void
```

#### `IsCenterLayout`

Manages up to three children.

```foundation
contract IsCenterLayout
```

Extends: `IsLayoutManager`.

Methods:

##### `GetBaselinePosition`

Returns the baseline position of the layout.

```foundation
fn GetBaselinePosition(self) BaselinePosition
```

##### `GetCenterWidget`

Returns the center widget of the layout.

```foundation
fn GetCenterWidget(self) Option<Widget>
```

##### `GetEndWidget`

Returns the end widget of the layout.

```foundation
fn GetEndWidget(self) Option<Widget>
```

##### `GetOrientation`

Gets the current orienration of the layout manager.

```foundation
fn GetOrientation(self) Orientation
```

##### `GetShrinkCenterLast`

Gets whether @self shrinks the center widget after other children.

```foundation
fn GetShrinkCenterLast(self) bool
```

##### `GetStartWidget`

Returns the start widget of the layout.

```foundation
fn GetStartWidget(self) Option<Widget>
```

##### `SetBaselinePosition`

Sets the new baseline position of @self

```foundation
fn SetBaselinePosition(self, baselinePosition BaselinePosition) void
```

##### `SetCenterWidget`

Sets the new center widget of @self.

```foundation
fn SetCenterWidget(self, widget IsWidget) void
```

##### `SetEndWidget`

Sets the new end widget of @self.

```foundation
fn SetEndWidget(self, widget IsWidget) void
```

##### `SetOrientation`

Sets the orientation of @self.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

##### `SetShrinkCenterLast`

Sets whether to shrink the center widget after other children.

```foundation
fn SetShrinkCenterLast(self, shrinkCenterLast bool) void
```

##### `SetStartWidget`

Sets the new start widget of @self.

```foundation
fn SetStartWidget(self, widget IsWidget) void
```

##### `UnsetCenterWidget`

Sets the new center widget of @self.

```foundation
fn UnsetCenterWidget(self) void
```

##### `UnsetEndWidget`

Sets the new end widget of @self.

```foundation
fn UnsetEndWidget(self) void
```

##### `UnsetStartWidget`

Sets the new start widget of @self.

```foundation
fn UnsetStartWidget(self) void
```

#### `IsChannelValue`

Operations of ChannelValue.

```foundation
contract IsChannelValue
```

Extends: `IsObject`.

Methods:

##### `Close`

Can be called from any thread.

```foundation
fn Close(self) void
```

##### `GetLength`

Calls sit_channel_get_length.

```foundation
fn GetLength(self) u32
```

##### `ReceiveAsync`

Calls sit_channel_receive_async.

```foundation
fn ReceiveAsync(self, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

#### `IsCheckButton`

Places a label next to an indicator.

```foundation
contract IsCheckButton
```

Extends: `IsWidget`, `IsAccessible`, `IsActionable`, `IsBuildable`.

Methods:

##### `ConnectActivate`

Emitted to when the check button is activated.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `ConnectToggled`

Emitted when the buttons's [property@Sit.CheckButton:active] property
changes.

```foundation
fn ConnectToggled(self, $handler fn() void) u64
```

##### `GetActive`

Returns whether the check button is active.

```foundation
fn GetActive(self) bool
```

##### `GetChild`

Gets the child widget of @button or `NULL` if
[property@CheckButton:label] is set.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetInconsistent`

Returns whether the check button is in an inconsistent state.

```foundation
fn GetInconsistent(self) bool
```

##### `GetLabel`

Returns the label of the check button or `NULL` if
[property@CheckButton:child] is set.

```foundation
fn GetLabel(self) String
```

##### `GetUseUnderline`

Returns whether underlines in the label indicate mnemonics.

```foundation
fn GetUseUnderline(self) bool
```

##### `SetActive`

Changes the check buttons active state.

```foundation
fn SetActive(self, setting bool) void
```

##### `SetChild`

Sets the child widget of @button.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetGroup`

Adds @self to the group of @group.

```foundation
fn SetGroup(self, group IsCheckButton) void
```

##### `SetInconsistent`

Sets the `SitCheckButton` to inconsistent state.

```foundation
fn SetInconsistent(self, inconsistent bool) void
```

##### `SetLabel`

Sets the text of @self.

```foundation
fn SetLabel(self, label String) void
```

##### `SetUseUnderline`

Sets whether underlines in the label indicate mnemonics.

```foundation
fn SetUseUnderline(self, setting bool) void
```

##### `UnsetChild`

Sets the child widget of @button.

```foundation
fn UnsetChild(self) void
```

##### `UnsetGroup`

Adds @self to the group of @group.

```foundation
fn UnsetGroup(self) void
```

#### `IsClosureExpression`

An expression using a custom `GClosure` to compute the value from its
parameters.

```foundation
contract IsClosureExpression
```

Extends: `IsExpression`.

#### `IsColorDialog`

Asynchronous API to present a color chooser dialog.

```foundation
contract IsColorDialog
```

Extends: `IsObject`.

Methods:

##### `ChooseRgba`

Presents a color chooser dialog to the user.

```foundation
fn ChooseRgba(self, parent IsWindow, initialColor Option<RGBA>, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `GetModal`

Returns whether the color chooser dialog blocks interaction with the
parent window while it is presented.

```foundation
fn GetModal(self) bool
```

##### `GetTitle`

Returns the title that will be shown on the color chooser dialog.

```foundation
fn GetTitle(self) String
```

##### `GetWithAlpha`

Returns whether colors may have alpha.

```foundation
fn GetWithAlpha(self) bool
```

##### `SetModal`

Sets whether the color chooser dialog blocks interaction with the parent
window while it is presented.

```foundation
fn SetModal(self, modal bool) void
```

##### `SetTitle`

Sets the title that will be shown on the color chooser dialog.

```foundation
fn SetTitle(self, title String) void
```

##### `SetWithAlpha`

Sets whether colors may have alpha.

```foundation
fn SetWithAlpha(self, withAlpha bool) void
```

#### `IsColorDialogButton`

Opens a color chooser dialog to select a color.

```foundation
contract IsColorDialogButton
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `ConnectActivate`

Emitted when the color dialog button is activated.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `GetDialog`

Returns the `SitColorDialog` of @self.

```foundation
fn GetDialog(self) Option<ColorDialog>
```

##### `GetRgba`

Returns the color of the button.

```foundation
fn GetRgba(self) RGBA
```

##### `SetDialog`

Sets a `SitColorDialog` object to use for creating the color chooser
dialog that is presented when the user clicks the button.

```foundation
fn SetDialog(self, dialog IsColorDialog) void
```

##### `SetRgba`

Sets the color of the button.

```foundation
fn SetRgba(self, color RGBA) void
```

#### `IsColumnView`

Presents a large dynamic list of items using multiple columns with headers.

```foundation
contract IsColumnView
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsScrollable`.

Methods:

##### `AppendColumn`

Appends the @column to the end of the columns in @self.

```foundation
fn AppendColumn(self, column IsColumnViewColumn) void
```

##### `ConnectActivate`

Emitted when a row has been activated by the user, usually via activating
the SitListBase|list.activate-item action.

```foundation
fn ConnectActivate(self, $handler fn(u32) void) u64
```

##### `GetColumns`

Gets the list of columns in this column view.

```foundation
fn GetColumns(self) ListModel
```

##### `GetEnableRubberband`

Returns whether rows can be selected by dragging with the mouse.

```foundation
fn GetEnableRubberband(self) bool
```

##### `GetHeaderFactory`

Gets the factory that's currently used to populate section headers.

```foundation
fn GetHeaderFactory(self) Option<ListItemFactory>
```

##### `GetModel`

Gets the model that's currently used to read the items displayed.

```foundation
fn GetModel(self) Option<SelectionModel>
```

##### `GetReorderable`

Returns whether columns are reorderable.

```foundation
fn GetReorderable(self) bool
```

##### `GetRowFactory`

Gets the factory set via [method@Sit.ColumnView.set_row_factory].

```foundation
fn GetRowFactory(self) Option<ListItemFactory>
```

##### `GetShowColumnSeparators`

Returns whether the list should show separators between columns.

```foundation
fn GetShowColumnSeparators(self) bool
```

##### `GetShowRowSeparators`

Returns whether the list should show separators between rows.

```foundation
fn GetShowRowSeparators(self) bool
```

##### `GetSingleClickActivate`

Returns whether rows will be activated on single click and selected on
hover.

```foundation
fn GetSingleClickActivate(self) bool
```

##### `GetSorter`

Returns a special sorter that reflects the users sorting choices in the
column view.

```foundation
fn GetSorter(self) Option<Sorter>
```

##### `GetTabBehavior`

Gets the behavior set for the <kbd>Tab</kbd> key.

```foundation
fn GetTabBehavior(self) ListTabBehavior
```

##### `InsertColumn`

Inserts a column at the given position in the columns of @self.

```foundation
fn InsertColumn(self, position u32, column IsColumnViewColumn) void
```

##### `RemoveColumn`

Removes the @column from the list of columns of @self.

```foundation
fn RemoveColumn(self, column IsColumnViewColumn) void
```

##### `ScrollTo`

Scroll to the row at the given position - or cell if a column is given -
and performs the actions specified in @flags.

```foundation
fn ScrollTo(self, pos u32, column IsColumnViewColumn, flags u32, scroll IsScrollInfo) void
```

##### `SetEnableRubberband`

Sets whether selections can be changed by dragging with the mouse.

```foundation
fn SetEnableRubberband(self, enableRubberband bool) void
```

##### `SetHeaderFactory`

Sets the factory to use for populating the [class@Sit.ListHeader] objects
used in section headers.

```foundation
fn SetHeaderFactory(self, factory IsListItemFactory) void
```

##### `SetModel`

Sets the model to use.

```foundation
fn SetModel(self, model IsSelectionModel) void
```

##### `SetReorderable`

Sets whether columns should be reorderable by dragging.

```foundation
fn SetReorderable(self, reorderable bool) void
```

##### `SetRowFactory`

Sets the factory used for configuring rows.

```foundation
fn SetRowFactory(self, factory IsListItemFactory) void
```

##### `SetShowColumnSeparators`

Sets whether the list should show separators between columns.

```foundation
fn SetShowColumnSeparators(self, showColumnSeparators bool) void
```

##### `SetShowRowSeparators`

Sets whether the list should show separators between rows.

```foundation
fn SetShowRowSeparators(self, showRowSeparators bool) void
```

##### `SetSingleClickActivate`

Sets whether rows should be activated on single click and selected on
hover.

```foundation
fn SetSingleClickActivate(self, singleClickActivate bool) void
```

##### `SetTabBehavior`

Sets the <kbd>Tab</kbd> key behavior.

```foundation
fn SetTabBehavior(self, tabBehavior ListTabBehavior) void
```

##### `SortByColumn`

Sets the sorting of the view.

```foundation
fn SortByColumn(self, column IsColumnViewColumn, direction SortType) void
```

##### `UnsetHeaderFactory`

Sets the factory to use for populating the [class@Sit.ListHeader] objects
used in section headers.

```foundation
fn UnsetHeaderFactory(self) void
```

##### `UnsetModel`

Sets the model to use.

```foundation
fn UnsetModel(self) void
```

##### `UnsetRowFactory`

Sets the factory used for configuring rows.

```foundation
fn UnsetRowFactory(self) void
```

#### `IsColumnViewCell`

Represents items in a cell in [class@Sit.ColumnView].

```foundation
contract IsColumnViewCell
```

Extends: `IsListItem`.

Methods:

##### `ColumnViewCellGetChild`

Gets the child previously set via sit_column_view_cell_set_child() or
null if none was set.

```foundation
fn ColumnViewCellGetChild(self) Option<Widget>
```

##### `ColumnViewCellGetFocusable`

Checks if a list item has been set to be focusable via
sit_column_view_cell_set_focusable().

```foundation
fn ColumnViewCellGetFocusable(self) bool
```

##### `ColumnViewCellGetItem`

Gets the model item that associated with @self.

```foundation
fn ColumnViewCellGetItem(self) Option<Object>
```

##### `ColumnViewCellGetPosition`

Gets the position in the model that @self currently displays.

```foundation
fn ColumnViewCellGetPosition(self) u32
```

##### `ColumnViewCellGetSelected`

Checks if the item is displayed as selected.

```foundation
fn ColumnViewCellGetSelected(self) bool
```

##### `ColumnViewCellSetChild`

Sets the child to be used for this listitem.

```foundation
fn ColumnViewCellSetChild(self, child IsWidget) void
```

##### `ColumnViewCellSetFocusable`

Sets @self to be focusable.

```foundation
fn ColumnViewCellSetFocusable(self, focusable bool) void
```

##### `UnsetColumnViewCellChild`

Sets the child to be used for this listitem.

```foundation
fn UnsetColumnViewCellChild(self) void
```

#### `IsColumnViewColumn`

Represents the columns in a `SitColumnView`.

```foundation
contract IsColumnViewColumn
```

Extends: `IsObject`.

Methods:

##### `GetColumnView`

Gets the column view that's currently displaying this column.

```foundation
fn GetColumnView(self) Option<ColumnView>
```

##### `GetExpand`

Returns whether this column should expand.

```foundation
fn GetExpand(self) bool
```

##### `GetFactory`

Gets the factory that's currently used to populate list items for this
column.

```foundation
fn GetFactory(self) Option<ListItemFactory>
```

##### `GetFixedWidth`

Gets the fixed width of the column.

```foundation
fn GetFixedWidth(self) i32
```

##### `GetHeaderMenu`

Gets the menu model that is used to create the context menu for the
column header.

```foundation
fn GetHeaderMenu(self) Option<MenuModel>
```

##### `GetId`

Returns the ID set with [method@Sit.ColumnViewColumn.set_id].

```foundation
fn GetId(self) String
```

##### `GetResizable`

Returns whether this column is resizable.

```foundation
fn GetResizable(self) bool
```

##### `GetSorter`

Returns the sorter that is associated with the column.

```foundation
fn GetSorter(self) Option<Sorter>
```

##### `GetTitle`

Returns the title set with [method@Sit.ColumnViewColumn.set_title].

```foundation
fn GetTitle(self) String
```

##### `GetVisible`

Returns whether this column is visible.

```foundation
fn GetVisible(self) bool
```

##### `SetExpand`

Sets the column to take available extra space.

```foundation
fn SetExpand(self, expand bool) void
```

##### `SetFactory`

Sets the `SitListItemFactory` to use for populating list items for this
column.

```foundation
fn SetFactory(self, factory IsListItemFactory) void
```

##### `SetFixedWidth`

Sets the fixed width of the column.

```foundation
fn SetFixedWidth(self, fixedWidth i32) void
```

##### `SetHeaderMenu`

Sets the menu model that is used to create the context menu for the
column header.

```foundation
fn SetHeaderMenu(self, menu IsMenuModel) void
```

##### `SetId`

Sets the id of this column.

```foundation
fn SetId(self, id String) void
```

##### `SetResizable`

Sets whether this column should be resizable by dragging.

```foundation
fn SetResizable(self, resizable bool) void
```

##### `SetSorter`

Associates a sorter with the column.

```foundation
fn SetSorter(self, sorter IsSorter) void
```

##### `SetTitle`

Sets the title of this column.

```foundation
fn SetTitle(self, title String) void
```

##### `SetVisible`

Sets whether this column should be visible in views.

```foundation
fn SetVisible(self, visible bool) void
```

##### `UnsetFactory`

Sets the `SitListItemFactory` to use for populating list items for this
column.

```foundation
fn UnsetFactory(self) void
```

##### `UnsetHeaderMenu`

Sets the menu model that is used to create the context menu for the
column header.

```foundation
fn UnsetHeaderMenu(self) void
```

##### `UnsetSorter`

Associates a sorter with the column.

```foundation
fn UnsetSorter(self) void
```

#### `IsColumnViewRow`

Configures how rows are displayed in a [class@Sit.ColumnView].

```foundation
contract IsColumnViewRow
```

Extends: `IsObject`.

Methods:

##### `GetAccessibleDescription`

Gets the accessible description of @self.

```foundation
fn GetAccessibleDescription(self) String
```

##### `GetAccessibleLabel`

Gets the accessible label of @self.

```foundation
fn GetAccessibleLabel(self) String
```

##### `GetActivatable`

Checks if the row has been set to be activatable via
sit_column_view_row_set_activatable().

```foundation
fn GetActivatable(self) bool
```

##### `GetFocusable`

Checks if a row item has been set to be focusable via
sit_column_view_row_set_focusable().

```foundation
fn GetFocusable(self) bool
```

##### `GetItem`

Gets the model item that associated with @self.

```foundation
fn GetItem(self) Option<Object>
```

##### `GetPosition`

Gets the position in the model that @self currently displays.

```foundation
fn GetPosition(self) u32
```

##### `GetSelectable`

Checks if the row has been set to be selectable via
sit_column_view_row_set_selectable().

```foundation
fn GetSelectable(self) bool
```

##### `GetSelected`

Checks if the item is selected that this row corresponds to.

```foundation
fn GetSelected(self) bool
```

##### `SetAccessibleDescription`

Sets the accessible description for the row, which may be used by e.g.

```foundation
fn SetAccessibleDescription(self, description String) void
```

##### `SetAccessibleLabel`

Sets the accessible label for the row, which may be used by e.g.

```foundation
fn SetAccessibleLabel(self, label String) void
```

##### `SetActivatable`

Sets @self to be activatable.

```foundation
fn SetActivatable(self, activatable bool) void
```

##### `SetFocusable`

Sets @self to be focusable.

```foundation
fn SetFocusable(self, focusable bool) void
```

##### `SetSelectable`

Sets @self to be selectable.

```foundation
fn SetSelectable(self, selectable bool) void
```

#### `IsColumnViewSorter`

Sorts [class@Sit.ColumnView] columns.

```foundation
contract IsColumnViewSorter
```

Extends: `IsSorter`.

Methods:

##### `GetNSortColumns`

Returns the number of columns by which the sorter sorts.

```foundation
fn GetNSortColumns(self) u32
```

##### `GetNthSortColumn`

Gets the @position'th sort column and its associated sort order.

```foundation
fn GetNthSortColumn(self, position u32) ColumnViewSorterGetNthSortColumnResult
```

##### `GetPrimarySortColumn`

Returns the primary sort column.

```foundation
fn GetPrimarySortColumn(self) Option<ColumnViewColumn>
```

##### `GetPrimarySortOrder`

Returns the primary sort order.

```foundation
fn GetPrimarySortOrder(self) SortType
```

#### `IsConstantExpression`

A constant value in a `SitExpression`.

```foundation
contract IsConstantExpression
```

Extends: `IsExpression`.

#### `IsCssProvider`

A style provider for CSS.

```foundation
contract IsCssProvider
```

Extends: `IsObject`, `IsStyleProvider`.

Methods:

##### `LoadFromFile`

Loads the data contained in @file into @css_provider.

```foundation
fn LoadFromFile(self, file IsFile) void
```

##### `LoadFromPath`

Loads the data contained in @path into @css_provider.

```foundation
fn LoadFromPath(self, path String) void
```

##### `LoadFromResource`

Loads the data contained in the resource at @resource_path into the
@css_provider.

```foundation
fn LoadFromResource(self, resourcePath String) void
```

##### `LoadFromString`

Loads @string into @css_provider.

```foundation
fn LoadFromString(self, string String) void
```

##### `ToString`

Converts the @provider into a string representation in CSS format.

```foundation
fn ToString(self) String
```

#### `IsCssSection`

Defines a part of a CSS document.

```foundation
contract IsCssSection
```

Methods:

##### `GetEndLocation`

Returns the location in the CSS document where this section ends.

```foundation
fn GetEndLocation(self) CssLocation
```

##### `GetFile`

Gets the file that @section was parsed from.

```foundation
fn GetFile(self) Option<File>
```

##### `GetParent`

Gets the parent section for the given `section`.

```foundation
fn GetParent(self) Option<CssSection>
```

##### `GetStartLocation`

Returns the location in the CSS document where this section starts.

```foundation
fn GetStartLocation(self) CssLocation
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `ToString`

Prints the section into a human-readable text form using
[method@Sit.CssSection.print].

```foundation
fn ToString(self) String
```

#### `IsCustomFilter`

Determines whether to include items with a callback.

```foundation
contract IsCustomFilter
```

Extends: `IsFilter`.

Methods:

##### `SetFilterFunc`

Sets the function used for filtering items.

```foundation
fn SetFilterFunc(self, $matchFunc fn(Object) bool) void
```

#### `IsCustomLayout`

Uses closures for size negotiation.

```foundation
contract IsCustomLayout
```

Extends: `IsLayoutManager`.

#### `IsCustomSorter`

Sorts items via a callback function.

```foundation
contract IsCustomSorter
```

Extends: `IsSorter`.

#### `IsDragIcon`

A `SitRoot` implementation for drag icons.

```foundation
contract IsDragIcon
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsNative`, `IsRoot`.

Methods:

##### `GetChild`

Gets the widget currently used as drag icon.

```foundation
fn GetChild(self) Option<Widget>
```

##### `SetChild`

Sets the widget to display as the drag icon.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `UnsetChild`

Sets the widget to display as the drag icon.

```foundation
fn UnsetChild(self) void
```

#### `IsDragSource`

An event controller to initiate Drag-And-Drop operations.

```foundation
contract IsDragSource
```

Extends: `IsGestureSingle`.

Methods:

##### `ConnectDragBegin`

Emitted on the drag source when a drag is started.

```foundation
fn ConnectDragBegin(self, $handler fn(DragOperation) void) u64
```

##### `ConnectDragCancel`

Emitted on the drag source when a drag has failed.

```foundation
fn ConnectDragCancel(self, $handler fn(DragOperation, DragCancelReason) bool) u64
```

##### `ConnectDragEnd`

Emitted on the drag source when a drag is finished.

```foundation
fn ConnectDragEnd(self, $handler fn(DragOperation, bool) void) u64
```

##### `DragCancel`

Cancels a currently ongoing drag operation.

```foundation
fn DragCancel(self) void
```

##### `GetActions`

Gets the actions that are currently set on the `SitDragSource`.

```foundation
fn GetActions(self) u32
```

##### `GetContent`

Gets the current content provider of a `SitDragSource`.

```foundation
fn GetContent(self) Option<ContentProvider>
```

##### `GetDrag`

Returns the underlying `SitDragOperation` object for an ongoing drag.

```foundation
fn GetDrag(self) Option<DragOperation>
```

##### `SetActions`

Sets the actions on the `SitDragSource`.

```foundation
fn SetActions(self, actions u32) void
```

##### `SetContent`

Sets a content provider on a `SitDragSource`.

```foundation
fn SetContent(self, content IsContentProvider) void
```

##### `SetIcon`

Sets a paintable to use as icon during DND operations.

```foundation
fn SetIcon(self, paintable IsPaintable, hotX i32, hotY i32) void
```

##### `UnsetContent`

Sets a content provider on a `SitDragSource`.

```foundation
fn UnsetContent(self) void
```

##### `UnsetIcon`

Sets a paintable to use as icon during DND operations.

```foundation
fn UnsetIcon(self, hotX i32, hotY i32) void
```

#### `IsDrawingArea`

Allows drawing with cairo.

```foundation
contract IsDrawingArea
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `ConnectResize`

Emitted once when the widget is realized, and then each time the widget
is changed while realized.

```foundation
fn ConnectResize(self, $handler fn(i32, i32) void) u64
```

##### `GetContentHeight`

Retrieves the content height of the `SitDrawingArea`.

```foundation
fn GetContentHeight(self) i32
```

##### `GetContentWidth`

Retrieves the content width of the `SitDrawingArea`.

```foundation
fn GetContentWidth(self) i32
```

##### `SetContentHeight`

Sets the desired height of the contents of the drawing area.

```foundation
fn SetContentHeight(self, height i32) void
```

##### `SetContentWidth`

Sets the desired width of the contents of the drawing area.

```foundation
fn SetContentWidth(self, width i32) void
```

#### `IsDropControllerMotion`

An event controller tracking the pointer during Drag-and-Drop operations.

```foundation
contract IsDropControllerMotion
```

Extends: `IsEventController`.

Methods:

##### `ConnectEnter`

Signals that the pointer has entered the widget.

```foundation
fn ConnectEnter(self, $handler fn(f64, f64) void) u64
```

##### `ConnectLeave`

Signals that the pointer has left the widget.

```foundation
fn ConnectLeave(self, $handler fn() void) u64
```

##### `ConnectMotion`

Emitted when the pointer moves inside the widget.

```foundation
fn ConnectMotion(self, $handler fn(f64, f64) void) u64
```

##### `ContainsPointer`

Returns if a Drag-and-Drop operation is within the widget @self or one of
its children.

```foundation
fn ContainsPointer(self) bool
```

##### `GetDrop`

Returns the `SitDropOperation` of a current Drag-and-Drop operation over
the widget of @self.

```foundation
fn GetDrop(self) Option<DropOperation>
```

##### `IsPointer`

Returns if a Drag-and-Drop operation is within the widget @self, not one
of its children.

```foundation
fn IsPointer(self) bool
```

#### `IsDropDown`

Allows the user to choose an item from a list of options.

```foundation
contract IsDropDown
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `ConnectActivate`

Emitted to when the drop down is activated.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `GetEnableSearch`

Returns whether search is enabled.

```foundation
fn GetEnableSearch(self) bool
```

##### `GetExpression`

Gets the expression set that is used to obtain strings from items.

```foundation
fn GetExpression(self) Option<Expression>
```

##### `GetFactory`

Gets the factory that's currently used to populate list items.

```foundation
fn GetFactory(self) Option<ListItemFactory>
```

##### `GetHeaderFactory`

Gets the factory that's currently used to create header widgets for the
popup.

```foundation
fn GetHeaderFactory(self) Option<ListItemFactory>
```

##### `GetListFactory`

Gets the factory that's currently used to populate list items in the
popup.

```foundation
fn GetListFactory(self) Option<ListItemFactory>
```

##### `GetModel`

Gets the model that provides the displayed items.

```foundation
fn GetModel(self) Option<ListModel>
```

##### `GetSearchMatchMode`

Returns the match mode that the search filter is using.

```foundation
fn GetSearchMatchMode(self) StringFilterMatchMode
```

##### `GetSelected`

Gets the position of the selected item.

```foundation
fn GetSelected(self) u32
```

##### `GetSelectedItem`

Gets the selected item.

```foundation
fn GetSelectedItem(self) Option<Object>
```

##### `GetShowArrow`

Returns whether to show an arrow within the widget.

```foundation
fn GetShowArrow(self) bool
```

##### `SetEnableSearch`

Sets whether a search entry will be shown in the popup that allows to
search for items in the list.

```foundation
fn SetEnableSearch(self, enableSearch bool) void
```

##### `SetExpression`

Sets the expression that gets evaluated to obtain strings from items.

```foundation
fn SetExpression(self, expression IsExpression) void
```

##### `SetFactory`

Sets the `SitListItemFactory` to use for populating list items.

```foundation
fn SetFactory(self, factory IsListItemFactory) void
```

##### `SetHeaderFactory`

Sets the `SitListItemFactory` to use for creating header widgets for the
popup.

```foundation
fn SetHeaderFactory(self, factory IsListItemFactory) void
```

##### `SetListFactory`

Sets the `SitListItemFactory` to use for populating list items in the
popup.

```foundation
fn SetListFactory(self, factory IsListItemFactory) void
```

##### `SetModel`

Sets the `GListModel` to use.

```foundation
fn SetModel(self, model IsListModel) void
```

##### `SetSearchMatchMode`

Sets the match mode for the search filter.

```foundation
fn SetSearchMatchMode(self, searchMatchMode StringFilterMatchMode) void
```

##### `SetSelected`

Selects the item at the given position.

```foundation
fn SetSelected(self, position u32) void
```

##### `SetShowArrow`

Sets whether an arrow will be displayed within the widget.

```foundation
fn SetShowArrow(self, showArrow bool) void
```

##### `UnsetExpression`

Sets the expression that gets evaluated to obtain strings from items.

```foundation
fn UnsetExpression(self) void
```

##### `UnsetFactory`

Sets the `SitListItemFactory` to use for populating list items.

```foundation
fn UnsetFactory(self) void
```

##### `UnsetHeaderFactory`

Sets the `SitListItemFactory` to use for creating header widgets for the
popup.

```foundation
fn UnsetHeaderFactory(self) void
```

##### `UnsetListFactory`

Sets the `SitListItemFactory` to use for populating list items in the
popup.

```foundation
fn UnsetListFactory(self) void
```

##### `UnsetModel`

Sets the `GListModel` to use.

```foundation
fn UnsetModel(self) void
```

#### `IsDropTarget`

An event controller to receive Drag-and-Drop operations.

```foundation
contract IsDropTarget
```

Extends: `IsEventController`.

Methods:

##### `ConnectAccept`

Emitted on the drop site when a drop operation is about to begin.

```foundation
fn ConnectAccept(self, $handler fn(DropOperation) bool) u64
```

##### `ConnectLeave`

Emitted on the drop site when the pointer leaves the widget.

```foundation
fn ConnectLeave(self, $handler fn() void) u64
```

##### `GetActions`

Gets the actions that this drop target supports.

```foundation
fn GetActions(self) u32
```

##### `GetCurrentDrop`

Gets the currently handled drop operation.

```foundation
fn GetCurrentDrop(self) Option<DropOperation>
```

##### `GetFormats`

Gets the data formats that this drop target accepts.

```foundation
fn GetFormats(self) Option<ContentFormats>
```

##### `GetPreload`

Gets whether data should be preloaded on hover.

```foundation
fn GetPreload(self) bool
```

##### `Reject`

Rejects the ongoing drop operation.

```foundation
fn Reject(self) void
```

##### `SetActions`

Sets the actions that this drop target supports.

```foundation
fn SetActions(self, actions u32) void
```

##### `SetGtypes`

Sets the supported `GType`s for this drop target.

```foundation
fn SetGtypes(self, types [usize]) void
```

##### `SetPreload`

Sets whether data should be preloaded on hover.

```foundation
fn SetPreload(self, preload bool) void
```

#### `IsDropTargetAsync`

An event controller to receive Drag-and-Drop operations, asynchronously.

```foundation
contract IsDropTargetAsync
```

Extends: `IsEventController`.

Methods:

##### `ConnectAccept`

Emitted on the drop site when a drop operation is about to begin.

```foundation
fn ConnectAccept(self, $handler fn(DropOperation) bool) u64
```

##### `ConnectDragLeave`

Emitted on the drop site when the pointer leaves the widget.

```foundation
fn ConnectDragLeave(self, $handler fn(DropOperation) void) u64
```

##### `ConnectDrop`

Emitted on the drop site when the user drops the data onto the widget.

```foundation
fn ConnectDrop(self, $handler fn(DropOperation, f64, f64) bool) u64
```

##### `GetActions`

Gets the actions that this drop target supports.

```foundation
fn GetActions(self) u32
```

##### `GetFormats`

Gets the data formats that this drop target accepts.

```foundation
fn GetFormats(self) Option<ContentFormats>
```

##### `RejectDrop`

Sets the @drop as not accepted on this drag site.

```foundation
fn RejectDrop(self, dropValue IsDropOperation) void
```

##### `SetActions`

Sets the actions that this drop target supports.

```foundation
fn SetActions(self, actions u32) void
```

##### `SetFormats`

Sets the data formats that this drop target will accept.

```foundation
fn SetFormats(self, formats IsContentFormats) void
```

##### `UnsetFormats`

Sets the data formats that this drop target will accept.

```foundation
fn UnsetFormats(self) void
```

#### `IsEditable`

Interface for single-line text editing widgets.

```foundation
contract IsEditable
```

Extends: `IsObject`, `IsWidget`.

Methods:

##### `ConnectChanged`

Emitted at the end of a single user-visible operation on the contents.

```foundation
fn ConnectChanged(self, $handler fn() void) u64
```

##### `ConnectDeleteText`

Emitted when text is deleted from the widget by the user.

```foundation
fn ConnectDeleteText(self, $handler fn(i32, i32) void) u64
```

##### `DelegateGetAccessiblePlatformState`

Retrieves the accessible platform state from the editable delegate.

```foundation
fn DelegateGetAccessiblePlatformState(self, state AccessiblePlatformState) bool
```

##### `DeleteSelection`

Deletes the currently selected text of the editable.

```foundation
fn DeleteSelection(self) void
```

##### `DeleteText`

Deletes a sequence of characters.

```foundation
fn DeleteText(self, startPos i32, endPos i32) void
```

##### `EditableGetAlignment`

Gets the alignment of the editable.

```foundation
fn EditableGetAlignment(self) f32
```

##### `EditableSetAlignment`

Sets the alignment for the contents of the editable.

```foundation
fn EditableSetAlignment(self, xalign f32) void
```

##### `FinishDelegate`

Undoes the setup done by [method@Sit.Editable.init_delegate].

```foundation
fn FinishDelegate(self) void
```

##### `GetChars`

Retrieves a sequence of characters.

```foundation
fn GetChars(self, startPos i32, endPos i32) String
```

##### `GetDelegate`

Gets the `SitEditable` that @editable is delegating its implementation
to.

```foundation
fn GetDelegate(self) Option<Editable>
```

##### `GetEditable`

Retrieves whether @editable is editable.

```foundation
fn GetEditable(self) bool
```

##### `GetEnableUndo`

Gets if undo/redo actions are enabled for @editable

```foundation
fn GetEnableUndo(self) bool
```

##### `GetMaxWidthChars`

Retrieves the desired maximum width of @editable, in characters.

```foundation
fn GetMaxWidthChars(self) i32
```

##### `GetPosition`

Retrieves the current position of the cursor relative to the start of the
content of the editable.

```foundation
fn GetPosition(self) i32
```

##### `GetSelectionBounds`

Retrieves the selection bound of the editable.

```foundation
fn GetSelectionBounds(self) Option<EditableGetSelectionBoundsResult>
```

##### `GetText`

Retrieves the contents of @editable.

```foundation
fn GetText(self) String
```

##### `GetWidthChars`

Gets the number of characters of space reserved for the contents of the
editable.

```foundation
fn GetWidthChars(self) i32
```

##### `InitDelegate`

Sets up a delegate for `SitEditable`.

```foundation
fn InitDelegate(self) void
```

##### `SelectRegion`

Selects a region of text.

```foundation
fn SelectRegion(self, startPos i32, endPos i32) void
```

##### `SetEditable`

Determines if the user can edit the text in the editable widget.

```foundation
fn SetEditable(self, isEditable bool) void
```

##### `SetEnableUndo`

If enabled, changes to @editable will be saved for undo/redo actions.

```foundation
fn SetEnableUndo(self, enableUndo bool) void
```

##### `SetMaxWidthChars`

Sets the desired maximum width in characters of @editable.

```foundation
fn SetMaxWidthChars(self, nChars i32) void
```

##### `SetPosition`

Sets the cursor position in the editable to the given value.

```foundation
fn SetPosition(self, position i32) void
```

##### `SetText`

Sets the text in the editable to the given value.

```foundation
fn SetText(self, textValue String) void
```

##### `SetWidthChars`

Changes the size request of the editable to be about the right size for
@n_chars characters.

```foundation
fn SetWidthChars(self, nChars i32) void
```

#### `IsEditableLabel`

Allows users to edit the displayed text by switching to an “edit mode”.

```foundation
contract IsEditableLabel
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsEditable`.

Methods:

##### `GetEditing`

Returns whether the label is currently in “editing mode”.

```foundation
fn GetEditing(self) bool
```

##### `StartEditing`

Switches the label into “editing mode”.

```foundation
fn StartEditing(self) void
```

##### `StopEditing`

Switches the label out of “editing mode”.

```foundation
fn StopEditing(self, commit bool) void
```

#### `IsEmojiChooser`

Used by text widgets to let users insert Emoji characters.

```foundation
contract IsEmojiChooser
```

Extends: `IsPopover`, `IsAccessible`, `IsBuildable`, `IsNative`, `IsShortcutManager`.

Methods:

##### `ConnectEmojiPicked`

Emitted when the user selects an Emoji.

```foundation
fn ConnectEmojiPicked(self, $handler fn(String) void) u64
```

#### `IsEntry`

A single-line text entry widget.

```foundation
contract IsEntry
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsEditable`.

Methods:

##### `ConnectActivate`

Emitted when the entry is activated.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `ConnectIconPress`

Emitted when an activatable icon is clicked.

```foundation
fn ConnectIconPress(self, $handler fn(EntryIconPosition) void) u64
```

##### `ConnectIconRelease`

Emitted on the button release from a mouse click over an activatable
icon.

```foundation
fn ConnectIconRelease(self, $handler fn(EntryIconPosition) void) u64
```

##### `EntryGetAlignment`

Gets the value set by sit_entry_set_alignment().

```foundation
fn EntryGetAlignment(self) f32
```

##### `EntrySetAlignment`

Sets the alignment for the contents of the entry.

```foundation
fn EntrySetAlignment(self, xalign f32) void
```

##### `GetActivatesDefault`

Retrieves the value set by sit_entry_set_activates_default().

```foundation
fn GetActivatesDefault(self) bool
```

##### `GetBuffer`

Get the `SitEntryBuffer` object which holds the text for this widget.

```foundation
fn GetBuffer(self) EntryBuffer
```

##### `GetCurrentIconDragSource`

Returns the index of the icon which is the source of the current DND
operation, or -1.

```foundation
fn GetCurrentIconDragSource(self) i32
```

##### `GetExtraMenu`

Gets the menu model set with sit_entry_set_extra_menu().

```foundation
fn GetExtraMenu(self) Option<MenuModel>
```

##### `GetHasFrame`

Gets the value set by sit_entry_set_has_frame().

```foundation
fn GetHasFrame(self) bool
```

##### `GetIconActivatable`

Returns whether the icon is activatable.

```foundation
fn GetIconActivatable(self, iconPos EntryIconPosition) bool
```

##### `GetIconArea`

Gets the area where entry’s icon at @icon_pos is drawn.

```foundation
fn GetIconArea(self, iconPos EntryIconPosition) Rectangle
```

##### `GetIconAtPos`

Finds the icon at the given position and return its index.

```foundation
fn GetIconAtPos(self, x i32, y i32) i32
```

##### `GetIconGicon`

Retrieves the `GIcon` used for the icon.

```foundation
fn GetIconGicon(self, iconPos EntryIconPosition) Option<Icon>
```

##### `GetIconName`

Retrieves the icon name used for the icon.

```foundation
fn GetIconName(self, iconPos EntryIconPosition) String
```

##### `GetIconPaintable`

Retrieves the `SitPaintable` used for the icon.

```foundation
fn GetIconPaintable(self, iconPos EntryIconPosition) Option<Paintable>
```

##### `GetIconSensitive`

Returns whether the icon appears sensitive or insensitive.

```foundation
fn GetIconSensitive(self, iconPos EntryIconPosition) bool
```

##### `GetIconStorageType`

Gets the type of representation being used by the icon to store image
data.

```foundation
fn GetIconStorageType(self, iconPos EntryIconPosition) ImageType
```

##### `GetIconTooltipMarkup`

Gets the contents of the tooltip on the icon at the specified position in
@entry.

```foundation
fn GetIconTooltipMarkup(self, iconPos EntryIconPosition) String
```

##### `GetIconTooltipText`

Gets the contents of the tooltip on the icon at the specified position in
@entry.

```foundation
fn GetIconTooltipText(self, iconPos EntryIconPosition) String
```

##### `GetInputHints`

Gets the input hints of this `SitEntry`.

```foundation
fn GetInputHints(self) u32
```

##### `GetInputPurpose`

Gets the input purpose of the `SitEntry`.

```foundation
fn GetInputPurpose(self) InputPurpose
```

##### `GetInvisibleChar`

Retrieves the character displayed in place of the actual text in
“password mode”.

```foundation
fn GetInvisibleChar(self) u32
```

##### `GetMaxLength`

Retrieves the maximum allowed length of the text in @entry.

```foundation
fn GetMaxLength(self) i32
```

##### `GetMenuEntryIconText`

Gets the text that will be used in the context menu of the `SitEntry`
when the specified icon is activatable.

```foundation
fn GetMenuEntryIconText(self, iconPos EntryIconPosition) String
```

##### `GetOverwriteMode`

Gets whether the `SitEntry` is in overwrite mode.

```foundation
fn GetOverwriteMode(self) bool
```

##### `GetPlaceholderText`

Retrieves the text that will be displayed when @entry is empty and
unfocused

```foundation
fn GetPlaceholderText(self) String
```

##### `GetProgressFraction`

Returns the current fraction of the task that’s been completed.

```foundation
fn GetProgressFraction(self) f64
```

##### `GetProgressPulseStep`

Retrieves the pulse step set with sit_entry_set_progress_pulse_step().

```foundation
fn GetProgressPulseStep(self) f64
```

##### `GetTextLength`

Retrieves the current length of the text in @entry.

```foundation
fn GetTextLength(self) u16
```

##### `GetVisibility`

Retrieves whether the text in @entry is visible.

```foundation
fn GetVisibility(self) bool
```

##### `GrabFocusWithoutSelecting`

Causes @entry to have keyboard focus.

```foundation
fn GrabFocusWithoutSelecting(self) bool
```

##### `ProgressPulse`

Indicates that some progress is made, but you don’t know how much.

```foundation
fn ProgressPulse(self) void
```

##### `ResetImContext`

Reset the input method context of the entry if needed.

```foundation
fn ResetImContext(self) void
```

##### `SetActivatesDefault`

Sets whether pressing Enter in the @entry will activate the default
widget for the window containing the entry.

```foundation
fn SetActivatesDefault(self, setting bool) void
```

##### `SetBuffer`

Set the `SitEntryBuffer` object which holds the text for this widget.

```foundation
fn SetBuffer(self, buffer IsEntryBuffer) void
```

##### `SetExtraMenu`

Sets a menu model to add when constructing the context menu for @entry.

```foundation
fn SetExtraMenu(self, model IsMenuModel) void
```

##### `SetHasFrame`

Sets whether the entry has a beveled frame around it.

```foundation
fn SetHasFrame(self, setting bool) void
```

##### `SetIconActivatable`

Sets whether the icon is activatable.

```foundation
fn SetIconActivatable(self, iconPos EntryIconPosition, activatable bool) void
```

##### `SetIconDragSource`

Sets up the icon at the given position as drag source.

```foundation
fn SetIconDragSource(self, iconPos EntryIconPosition, provider IsContentProvider, actions u32) void
```

##### `SetIconFromGicon`

Sets the icon shown in the entry at the specified position from the
current icon theme.

```foundation
fn SetIconFromGicon(self, iconPos EntryIconPosition, icon IsIcon) void
```

##### `SetIconFromIconName`

Sets the icon shown in the entry at the specified position from the
current icon theme.

```foundation
fn SetIconFromIconName(self, iconPos EntryIconPosition, iconName String) void
```

##### `SetIconFromPaintable`

Sets the icon shown in the specified position using a `SitPaintable`.

```foundation
fn SetIconFromPaintable(self, iconPos EntryIconPosition, paintable IsPaintable) void
```

##### `SetIconSensitive`

Sets the sensitivity for the specified icon.

```foundation
fn SetIconSensitive(self, iconPos EntryIconPosition, sensitive bool) void
```

##### `SetIconTooltipMarkup`

Sets @tooltip as the contents of the tooltip for the icon at the
specified position.

```foundation
fn SetIconTooltipMarkup(self, iconPos EntryIconPosition, tooltip String) void
```

##### `SetIconTooltipText`

Sets @tooltip as the contents of the tooltip for the icon at the
specified position.

```foundation
fn SetIconTooltipText(self, iconPos EntryIconPosition, tooltip String) void
```

##### `SetInputHints`

Set additional hints which allow input methods to fine-tune their
behavior.

```foundation
fn SetInputHints(self, hints u32) void
```

##### `SetInputPurpose`

Sets the input purpose which can be used by input methods to adjust their
behavior.

```foundation
fn SetInputPurpose(self, purpose InputPurpose) void
```

##### `SetInvisibleChar`

Sets the character to use in place of the actual text in “password
mode”.

```foundation
fn SetInvisibleChar(self, ch u32) void
```

##### `SetMaxLength`

Sets the maximum allowed length of the contents of the widget.

```foundation
fn SetMaxLength(self, max i32) void
```

##### `SetMenuEntryIconText`

Sets the text that will be used in the context menu of the `SitEntry`
when the specified icon is activatable.

```foundation
fn SetMenuEntryIconText(self, iconPos EntryIconPosition, textValue String) void
```

##### `SetOverwriteMode`

Sets whether the text is overwritten when typing in the `SitEntry`.

```foundation
fn SetOverwriteMode(self, overwrite bool) void
```

##### `SetPlaceholderText`

Sets text to be displayed in @entry when it is empty.

```foundation
fn SetPlaceholderText(self, textValue String) void
```

##### `SetProgressFraction`

Causes the entry’s progress indicator to “fill in” the given
fraction of the bar.

```foundation
fn SetProgressFraction(self, fraction f64) void
```

##### `SetProgressPulseStep`

Sets the fraction of total entry width to move the progress bouncing
block for each pulse.

```foundation
fn SetProgressPulseStep(self, fraction f64) void
```

##### `SetVisibility`

Sets whether the contents of the entry are visible or not.

```foundation
fn SetVisibility(self, visible bool) void
```

##### `UnsetExtraMenu`

Sets a menu model to add when constructing the context menu for @entry.

```foundation
fn UnsetExtraMenu(self) void
```

##### `UnsetIconFromGicon`

Sets the icon shown in the entry at the specified position from the
current icon theme.

```foundation
fn UnsetIconFromGicon(self, iconPos EntryIconPosition) void
```

##### `UnsetIconFromPaintable`

Sets the icon shown in the specified position using a `SitPaintable`.

```foundation
fn UnsetIconFromPaintable(self, iconPos EntryIconPosition) void
```

##### `UnsetInvisibleChar`

Unsets the invisible char, so that the default invisible char is used
again.

```foundation
fn UnsetInvisibleChar(self) void
```

#### `IsEntryBuffer`

Holds the text that is displayed in a single-line text entry widget.

```foundation
contract IsEntryBuffer
```

Extends: `IsObject`.

Methods:

##### `ConnectDeletedText`

The text is altered in the default handler for this signal.

```foundation
fn ConnectDeletedText(self, $handler fn(u32, u32) void) u64
```

##### `ConnectInsertedText`

This signal is emitted after text is inserted into the buffer.

```foundation
fn ConnectInsertedText(self, $handler fn(u32, String, u32) void) u64
```

##### `DeleteText`

Deletes a sequence of characters from the buffer.

```foundation
fn DeleteText(self, position u32, nChars i32) u32
```

##### `EmitDeletedText`

Used when subclassing `SitEntryBuffer`.

```foundation
fn EmitDeletedText(self, position u32, nChars u32) void
```

##### `EmitInsertedText`

Used when subclassing `SitEntryBuffer`.

```foundation
fn EmitInsertedText(self, position u32, chars String, nChars u32) void
```

##### `GetBytes`

Retrieves the length in bytes of the buffer.

```foundation
fn GetBytes(self) usize
```

##### `GetLength`

Retrieves the length in characters of the buffer.

```foundation
fn GetLength(self) u32
```

##### `GetMaxLength`

Retrieves the maximum allowed length of the text in @buffer.

```foundation
fn GetMaxLength(self) i32
```

##### `GetText`

Retrieves the contents of the buffer.

```foundation
fn GetText(self) String
```

##### `InsertText`

Inserts @n_chars characters of @chars into the contents of the buffer, at
position @position.

```foundation
fn InsertText(self, position u32, chars String, nChars i32) u32
```

##### `SetMaxLength`

Sets the maximum allowed length of the contents of the buffer.

```foundation
fn SetMaxLength(self, maxLength i32) void
```

##### `SetText`

Sets the text in the buffer.

```foundation
fn SetText(self, chars String, nChars i32) void
```

#### `IsEventController`

The base class for event controllers.

```foundation
contract IsEventController
```

Extends: `IsObject`.

Methods:

##### `GetCurrentEvent`

Returns the event that is currently being handled by the controller.

```foundation
fn GetCurrentEvent(self) Option<Event>
```

##### `GetCurrentEventDevice`

Returns the device of the event that is currently being handled by the
controller.

```foundation
fn GetCurrentEventDevice(self) Option<Device>
```

##### `GetCurrentEventState`

Returns the modifier state of the event that is currently being handled
by the controller.

```foundation
fn GetCurrentEventState(self) u32
```

##### `GetCurrentEventTime`

Returns the timestamp of the event that is currently being handled by the
controller.

```foundation
fn GetCurrentEventTime(self) u32
```

##### `GetName`

Gets the name of @controller.

```foundation
fn GetName(self) String
```

##### `GetPropagationLimit`

Gets the propagation limit of the event controller.

```foundation
fn GetPropagationLimit(self) PropagationLimit
```

##### `GetPropagationPhase`

Gets the propagation phase at which @controller handles events.

```foundation
fn GetPropagationPhase(self) PropagationPhase
```

##### `GetWidget`

Returns the `SitWidget` this controller relates to.

```foundation
fn GetWidget(self) Option<Widget>
```

##### `Reset`

Resets the @controller to a clean state.

```foundation
fn Reset(self) void
```

##### `SetName`

Sets a name on the controller that can be used for debugging.

```foundation
fn SetName(self, name String) void
```

##### `SetPropagationLimit`

Sets the event propagation limit on the event controller.

```foundation
fn SetPropagationLimit(self, limit PropagationLimit) void
```

##### `SetPropagationPhase`

Sets the propagation phase at which a controller handles events.

```foundation
fn SetPropagationPhase(self, phase PropagationPhase) void
```

##### `SetStaticName`

Sets a name on the controller that can be used for debugging.

```foundation
fn SetStaticName(self, name String) void
```

#### `IsEventControllerFocus`

Tracks keyboard focus.

```foundation
contract IsEventControllerFocus
```

Extends: `IsEventController`.

Methods:

##### `ConnectEnter`

Emitted whenever the focus enters into the widget or one of its
descendents.

```foundation
fn ConnectEnter(self, $handler fn() void) u64
```

##### `ConnectLeave`

Emitted whenever the focus leaves the widget hierarchy that is rooted at
the widget that the controller is attached to.

```foundation
fn ConnectLeave(self, $handler fn() void) u64
```

##### `ContainsFocus`

Returns true if focus is within @self or one of its children.

```foundation
fn ContainsFocus(self) bool
```

##### `IsFocus`

Returns true if focus is within @self, but not one of its children.

```foundation
fn IsFocus(self) bool
```

#### `IsEventControllerKey`

Provides access to key events.

```foundation
contract IsEventControllerKey
```

Extends: `IsEventController`.

Methods:

##### `ConnectImUpdate`

Emitted whenever the input method context filters away a keypress and
prevents the @controller receiving it.

```foundation
fn ConnectImUpdate(self, $handler fn() void) u64
```

##### `ConnectKeyPressed`

Emitted whenever a key is pressed.

```foundation
fn ConnectKeyPressed(self, $handler fn(u32, u32, u32) bool) u64
```

##### `ConnectKeyReleased`

Emitted whenever a key is released.

```foundation
fn ConnectKeyReleased(self, $handler fn(u32, u32, u32) void) u64
```

##### `ConnectModifiers`

Emitted whenever the state of modifier keys and pointer buttons change.

```foundation
fn ConnectModifiers(self, $handler fn(u32) bool) u64
```

##### `Forward`

Forwards the current event of this @controller to a @widget.

```foundation
fn Forward(self, widget IsWidget) bool
```

##### `GetGroup`

Gets the key group of the current event of this @controller.

```foundation
fn GetGroup(self) u32
```

##### `GetImContext`

Gets the input method context of the key @controller.

```foundation
fn GetImContext(self) Option<IMContext>
```

##### `SetImContext`

Sets the input method context of the key @controller.

```foundation
fn SetImContext(self, imContext IsIMContext) void
```

##### `UnsetImContext`

Sets the input method context of the key @controller.

```foundation
fn UnsetImContext(self) void
```

#### `IsEventControllerLegacy`

Provides raw access to the event stream.

```foundation
contract IsEventControllerLegacy
```

Extends: `IsEventController`.

Methods:

##### `ConnectEvent`

Emitted for each SIT event delivered to @controller.

```foundation
fn ConnectEvent(self, $handler fn(Event) bool) u64
```

#### `IsEventControllerMotion`

Tracks the pointer position.

```foundation
contract IsEventControllerMotion
```

Extends: `IsEventController`.

Methods:

##### `ConnectEnter`

Signals that the pointer has entered the widget.

```foundation
fn ConnectEnter(self, $handler fn(f64, f64) void) u64
```

##### `ConnectLeave`

Signals that the pointer has left the widget.

```foundation
fn ConnectLeave(self, $handler fn() void) u64
```

##### `ConnectMotion`

Emitted when the pointer moves inside the widget.

```foundation
fn ConnectMotion(self, $handler fn(f64, f64) void) u64
```

##### `ContainsPointer`

Returns if a pointer is within @self or one of its children.

```foundation
fn ContainsPointer(self) bool
```

##### `IsPointer`

Returns if a pointer is within @self, but not one of its children.

```foundation
fn IsPointer(self) bool
```

#### `IsEventControllerScroll`

Handles scroll events.

```foundation
contract IsEventControllerScroll
```

Extends: `IsEventController`.

Methods:

##### `ConnectDecelerate`

Emitted after scroll is finished if the
%SIT_EVENT_CONTROLLER_SCROLL_KINETIC flag is set.

```foundation
fn ConnectDecelerate(self, $handler fn(f64, f64) void) u64
```

##### `ConnectScroll`

Signals that the widget should scroll by the amount specified by @dx and
@dy.

```foundation
fn ConnectScroll(self, $handler fn(f64, f64) bool) u64
```

##### `ConnectScrollBegin`

Signals that a new scrolling operation has begun.

```foundation
fn ConnectScrollBegin(self, $handler fn() void) u64
```

##### `ConnectScrollEnd`

Signals that a scrolling operation has finished.

```foundation
fn ConnectScrollEnd(self, $handler fn() void) u64
```

##### `GetFlags`

Gets the flags conditioning the scroll controller behavior.

```foundation
fn GetFlags(self) u32
```

##### `GetUnit`

Gets the scroll unit of the last
[signal@Sit.EventControllerScroll::scroll] signal received.

```foundation
fn GetUnit(self) ScrollUnit
```

##### `SetFlags`

Sets the flags conditioning scroll controller behavior.

```foundation
fn SetFlags(self, flags u32) void
```

#### `IsEveryFilter`

Matches an item when each of its filters matches.

```foundation
contract IsEveryFilter
```

Extends: `IsMultiFilter`, `IsListModel`, `IsBuildable`.

#### `IsExpander`

Allows the user to reveal or conceal a child widget.

```foundation
contract IsExpander
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `ConnectActivate`

Activates the `SitExpander`.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `GetChild`

Gets the child widget of @expander.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetExpanded`

Queries a `SitExpander` and returns its current state.

```foundation
fn GetExpanded(self) bool
```

##### `GetLabel`

Fetches the text from a label widget.

```foundation
fn GetLabel(self) String
```

##### `GetLabelWidget`

Retrieves the label widget for the frame.

```foundation
fn GetLabelWidget(self) Option<Widget>
```

##### `GetResizeToplevel`

Returns whether the expander will resize the toplevel widget containing
the expander upon resizing and collapsing.

```foundation
fn GetResizeToplevel(self) bool
```

##### `GetUseMarkup`

Returns whether the label’s text is interpreted as Pango markup.

```foundation
fn GetUseMarkup(self) bool
```

##### `GetUseUnderline`

Returns whether an underline in the text indicates a mnemonic.

```foundation
fn GetUseUnderline(self) bool
```

##### `SetChild`

Sets the child widget of @expander.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetExpanded`

Sets the state of the expander.

```foundation
fn SetExpanded(self, expanded bool) void
```

##### `SetLabel`

Sets the text of the label of the expander to @label.

```foundation
fn SetLabel(self, label String) void
```

##### `SetLabelWidget`

Set the label widget for the expander.

```foundation
fn SetLabelWidget(self, labelWidget IsWidget) void
```

##### `SetResizeToplevel`

Sets whether the expander will resize the toplevel widget containing the
expander upon resizing and collapsing.

```foundation
fn SetResizeToplevel(self, resizeToplevel bool) void
```

##### `SetUseMarkup`

Sets whether the text of the label contains Pango markup.

```foundation
fn SetUseMarkup(self, useMarkup bool) void
```

##### `SetUseUnderline`

If true, an underline in the text indicates a mnemonic.

```foundation
fn SetUseUnderline(self, useUnderline bool) void
```

##### `UnsetChild`

Sets the child widget of @expander.

```foundation
fn UnsetChild(self) void
```

##### `UnsetLabelWidget`

Set the label widget for the expander.

```foundation
fn UnsetLabelWidget(self) void
```

#### `IsExpression`

Provides a way to describe references to values.

```foundation
contract IsExpression
```

Methods:

##### `Bind`

Bind `target`'s property named `property` to `self`.

```foundation
fn Bind(self, target IsObject, property String, this IsObject) ExpressionWatch
```

##### `GetValueType`

Gets the `GType` that this expression evaluates to.

```foundation
fn GetValueType(self) usize
```

##### `IsStatic`

Checks if the expression is static.

```foundation
fn IsStatic(self) bool
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `Ref`

Acquires a reference on the given `SitExpression`.

```foundation
fn Ref(self) Expression
```

##### `Unref`

Releases a reference on the given `SitExpression`.

```foundation
fn Unref(self) void
```

##### `Watch`

Watch the given `expression` for changes.

```foundation
fn Watch(self, this IsObject, $notify fn() void) ExpressionWatch
```

#### `IsExpressionWatch`

An opaque structure representing a watched `SitExpression`.

```foundation
contract IsExpressionWatch
```

Methods:

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `Unwatch`

Stops watching an expression.

```foundation
fn Unwatch(self) void
```

#### `IsFileDialog`

Asynchronous API to present a file chooser dialog.

```foundation
contract IsFileDialog
```

Extends: `IsObject`.

Methods:

##### `GetAcceptLabel`

Retrieves the text used by the dialog on its accept button.

```foundation
fn GetAcceptLabel(self) String
```

##### `GetDefaultFilter`

Gets the filter that will be selected by default in the file chooser
dialog.

```foundation
fn GetDefaultFilter(self) Option<FileFilter>
```

##### `GetFilters`

Gets the filters that will be offered to the user in the file chooser
dialog.

```foundation
fn GetFilters(self) Option<ListModel>
```

##### `GetInitialFile`

Gets the file that will be initially selected in the file chooser dialog.

```foundation
fn GetInitialFile(self) Option<File>
```

##### `GetInitialFolder`

Gets the folder that will be set as the initial folder in the file
chooser dialog.

```foundation
fn GetInitialFolder(self) Option<File>
```

##### `GetInitialName`

Gets the filename that will be initially selected.

```foundation
fn GetInitialName(self) String
```

##### `GetModal`

Returns whether the file chooser dialog blocks interaction with the
parent window while it is presented.

```foundation
fn GetModal(self) bool
```

##### `GetTitle`

Returns the title that will be shown on the file chooser dialog.

```foundation
fn GetTitle(self) String
```

##### `Open`

Presents a file chooser dialog to the user.

```foundation
fn Open(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `OpenFinish`

Finishes the [method@Sit.FileDialog.open] call.

```foundation
fn OpenFinish(self, resultValue IsAsyncResult) Result<File, Error>
```

##### `OpenMultiple`

Presents a file chooser dialog to the user.

```foundation
fn OpenMultiple(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `OpenMultipleFinish`

Finishes the [method@Sit.FileDialog.open] call.

```foundation
fn OpenMultipleFinish(self, resultValue IsAsyncResult) Result<ListModel, Error>
```

##### `OpenMultipleTextFiles`

Presents a file chooser dialog to the user.

```foundation
fn OpenMultipleTextFiles(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `OpenTextFile`

Initiates a file selection operation by presenting a file chooser dialog
to the user.

```foundation
fn OpenTextFile(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `Save`

Presents a file chooser dialog to the user.

```foundation
fn Save(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `SaveFinish`

Finishes the [method@Sit.FileDialog.save] call.

```foundation
fn SaveFinish(self, resultValue IsAsyncResult) Result<File, Error>
```

##### `SaveTextFile`

Initiates a file save operation by presenting a file chooser dialog to
the user.

```foundation
fn SaveTextFile(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `SelectFolder`

Presents a file chooser dialog to the user.

```foundation
fn SelectFolder(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `SelectFolderFinish`

Finishes the [method@Sit.FileDialog.select_folder] call.

```foundation
fn SelectFolderFinish(self, resultValue IsAsyncResult) Result<File, Error>
```

##### `SelectMultipleFolders`

Presents a file chooser dialog to the user.

```foundation
fn SelectMultipleFolders(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `SelectMultipleFoldersFinish`

Finishes the [method@Sit.FileDialog.select_multiple_folders] call.

```foundation
fn SelectMultipleFoldersFinish(self, resultValue IsAsyncResult) Result<ListModel, Error>
```

##### `SetAcceptLabel`

Sets the label shown on the file chooser's accept button.

```foundation
fn SetAcceptLabel(self, acceptLabel String) void
```

##### `SetDefaultFilter`

Sets the filter that will be selected by default in the file chooser
dialog.

```foundation
fn SetDefaultFilter(self, filter IsFileFilter) void
```

##### `SetFilters`

Sets the filters that will be offered to the user in the file chooser
dialog.

```foundation
fn SetFilters(self, filters IsListModel) void
```

##### `SetInitialFile`

Sets the file that will be initially selected in the file chooser dialog.

```foundation
fn SetInitialFile(self, file IsFile) void
```

##### `SetInitialFolder`

Sets the folder that will be set as the initial folder in the file
chooser dialog.

```foundation
fn SetInitialFolder(self, folder IsFile) void
```

##### `SetInitialName`

Sets the filename that will be initially selected.

```foundation
fn SetInitialName(self, name String) void
```

##### `SetModal`

Sets whether the file chooser dialog blocks interaction with the parent
window while it is presented.

```foundation
fn SetModal(self, modal bool) void
```

##### `SetTitle`

Sets the title that will be shown on the file chooser dialog.

```foundation
fn SetTitle(self, title String) void
```

##### `UnsetDefaultFilter`

Sets the filter that will be selected by default in the file chooser
dialog.

```foundation
fn UnsetDefaultFilter(self) void
```

##### `UnsetFilters`

Sets the filters that will be offered to the user in the file chooser
dialog.

```foundation
fn UnsetFilters(self) void
```

##### `UnsetInitialFile`

Sets the file that will be initially selected in the file chooser dialog.

```foundation
fn UnsetInitialFile(self) void
```

##### `UnsetInitialFolder`

Sets the folder that will be set as the initial folder in the file
chooser dialog.

```foundation
fn UnsetInitialFolder(self) void
```

#### `IsFileFilter`

Filters files by name or mime type.

```foundation
contract IsFileFilter
```

Extends: `IsFilter`, `IsBuildable`.

Methods:

##### `AddImageFormats`

Adds a rule allowing image files in the formats that SIT can load.

```foundation
fn AddImageFormats(self) void
```

##### `AddMimeType`

Adds a rule allowing a given mime type.

```foundation
fn AddMimeType(self, mimeType String) void
```

##### `AddMimeTypes`

Adds a rule allowing a given array of mime types.

```foundation
fn AddMimeTypes(self, mimeTypes [String]) void
```

##### `AddPattern`

Adds a rule allowing a shell style glob pattern.

```foundation
fn AddPattern(self, pattern String) void
```

##### `AddSuffix`

Adds a suffix match rule to a filter.

```foundation
fn AddSuffix(self, suffix String) void
```

##### `GetAttributes`

Gets the attributes that need to be filled in for the `GFileInfo` passed
to this filter.

```foundation
fn GetAttributes(self) own List<String>
```

##### `GetName`

Gets the human-readable name for the filter.

```foundation
fn GetName(self) String
```

##### `SetName`

Sets a human-readable name of the filter.

```foundation
fn SetName(self, name String) void
```

#### `IsFileLauncher`

Asynchronous API to open a file with an application.

```foundation
contract IsFileLauncher
```

Extends: `IsObject`.

Methods:

##### `GetAlwaysAsk`

Returns whether to ask the user which app to use.

```foundation
fn GetAlwaysAsk(self) bool
```

##### `GetFile`

Gets the file that will be opened.

```foundation
fn GetFile(self) Option<File>
```

##### `GetWritable`

Returns whether to make the file writable for the handler.

```foundation
fn GetWritable(self) bool
```

##### `Launch`

Launches an application to open the file.

```foundation
fn Launch(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `LaunchFinish`

Finishes the [method@Sit.FileLauncher.launch] call and returns the
result.

```foundation
fn LaunchFinish(self, resultValue IsAsyncResult) Result<bool, Error>
```

##### `OpenContainingFolder`

Launches a file manager to show the file in its parent directory.

```foundation
fn OpenContainingFolder(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `OpenContainingFolderFinish`

Finishes the [method@Sit.FileLauncher.open_containing_folder] call and
returns the result.

```foundation
fn OpenContainingFolderFinish(self, resultValue IsAsyncResult) Result<bool, Error>
```

##### `SetAlwaysAsk`

Sets whether to always ask the user which app to use.

```foundation
fn SetAlwaysAsk(self, alwaysAsk bool) void
```

##### `SetFile`

Sets the file that will be opened.

```foundation
fn SetFile(self, file IsFile) void
```

##### `SetWritable`

Sets whether to make the file writable for the handler.

```foundation
fn SetWritable(self, writable bool) void
```

##### `UnsetFile`

Sets the file that will be opened.

```foundation
fn UnsetFile(self) void
```

#### `IsFilter`

Describes the filtering to be performed by a [class@Sit.FilterListModel].

```foundation
contract IsFilter
```

Extends: `IsObject`.

Methods:

##### `Changed`

Notifies all users of the filter that it has changed.

```foundation
fn Changed(self, change FilterChange) void
```

##### `ConnectChanged`

Emitted whenever the filter changed.

```foundation
fn ConnectChanged(self, $handler fn(FilterChange) void) u64
```

##### `GetStrictness`

Gets the known strictness of a filter.

```foundation
fn GetStrictness(self) FilterMatch
```

##### `Match`

Checks if the given @item is matched by the filter or not.

```foundation
fn Match(self, item IsObject) bool
```

#### `IsFilterListModel`

A list model that filters the elements of another model.

```foundation
contract IsFilterListModel
```

Extends: `IsObject`, `IsListModel`, `IsSectionModel`.

Methods:

##### `GetFilter`

Gets the `SitFilter` currently set on @self.

```foundation
fn GetFilter(self) Option<Filter>
```

##### `GetIncremental`

Returns whether incremental filtering is enabled.

```foundation
fn GetIncremental(self) bool
```

##### `GetModel`

Gets the model currently filtered or null if none.

```foundation
fn GetModel(self) Option<ListModel>
```

##### `GetPending`

Returns the number of items that have not been filtered yet.

```foundation
fn GetPending(self) u32
```

##### `GetWatchItems`

Returns whether watching items is enabled.

```foundation
fn GetWatchItems(self) bool
```

##### `SetFilter`

Sets the filter used to filter items.

```foundation
fn SetFilter(self, filter IsFilter) void
```

##### `SetIncremental`

Sets the filter model to do an incremental sort.

```foundation
fn SetIncremental(self, incremental bool) void
```

##### `SetModel`

Sets the model to be filtered.

```foundation
fn SetModel(self, model IsListModel) void
```

##### `SetWatchItems`

Sets the filter model to monitor properties of its items.

```foundation
fn SetWatchItems(self, watchItems bool) void
```

##### `UnsetFilter`

Sets the filter used to filter items.

```foundation
fn UnsetFilter(self) void
```

##### `UnsetModel`

Sets the model to be filtered.

```foundation
fn UnsetModel(self) void
```

#### `IsFixed`

Places its child widgets at fixed positions and with fixed sizes.

```foundation
contract IsFixed
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetChildPosition`

Retrieves the translation transformation of the given child `SitWidget`
in the `SitFixed`.

```foundation
fn GetChildPosition(self, widget IsWidget) FixedGetChildPositionResult
```

##### `GetChildTransform`

Retrieves the transformation for @widget set using
sit_fixed_set_child_transform().

```foundation
fn GetChildTransform(self, widget IsWidget) Option<Transform>
```

##### `Move`

Sets a translation transformation to the given @x and @y coordinates to
the child @widget of the `SitFixed`.

```foundation
fn Move(self, widget IsWidget, x f64, y f64) void
```

##### `Put`

Adds a widget to a `SitFixed` at the given position.

```foundation
fn Put(self, widget IsWidget, x f64, y f64) void
```

##### `Remove`

Removes a child from @fixed.

```foundation
fn Remove(self, widget IsWidget) void
```

##### `SetChildTransform`

Sets the transformation for @widget.

```foundation
fn SetChildTransform(self, widget IsWidget, transform IsTransform) void
```

##### `UnsetChildTransform`

Sets the transformation for @widget.

```foundation
fn UnsetChildTransform(self, widget IsWidget) void
```

#### `IsFixedLayout`

Places child widgets at fixed positions.

```foundation
contract IsFixedLayout
```

Extends: `IsLayoutManager`.

#### `IsFixedLayoutChild`

`SitLayoutChild` subclass for children in a `SitFixedLayout`.

```foundation
contract IsFixedLayoutChild
```

Extends: `IsLayoutChild`.

Methods:

##### `GetTransform`

Retrieves the transformation of the child.

```foundation
fn GetTransform(self) Option<Transform>
```

##### `SetTransform`

Sets the transformation of the child of a `SitFixedLayout`.

```foundation
fn SetTransform(self, transform IsTransform) void
```

#### `IsFlattenListModel`

A list model that concatenates other list models.

```foundation
contract IsFlattenListModel
```

Extends: `IsObject`, `IsListModel`, `IsSectionModel`.

Methods:

##### `GetModel`

Gets the model set via sit_flatten_list_model_set_model().

```foundation
fn GetModel(self) Option<ListModel>
```

##### `GetModelForItem`

Returns the model containing the item at the given position.

```foundation
fn GetModelForItem(self, position u32) Option<ListModel>
```

##### `SetModel`

Sets a new model to be flattened.

```foundation
fn SetModel(self, model IsListModel) void
```

##### `UnsetModel`

Sets a new model to be flattened.

```foundation
fn UnsetModel(self) void
```

#### `IsFlowBox`

Puts child widgets in a reflowing grid.

```foundation
contract IsFlowBox
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsOrientable`.

Methods:

##### `Append`

Adds @child to the end of @self.

```foundation
fn Append(self, child IsWidget) void
```

##### `ConnectActivateCursorChild`

Emitted when the user activates the @box.

```foundation
fn ConnectActivateCursorChild(self, $handler fn() void) u64
```

##### `ConnectChildActivated`

Emitted when a child has been activated by the user.

```foundation
fn ConnectChildActivated(self, $handler fn(FlowBoxChild) void) u64
```

##### `ConnectMoveCursor`

Emitted when the user initiates a cursor movement.

```foundation
fn ConnectMoveCursor(self, $handler fn(MovementStep, i32, bool, bool) bool) u64
```

##### `ConnectSelectAll`

Emitted to select all children of the box, if the selection mode permits
it.

```foundation
fn ConnectSelectAll(self, $handler fn() void) u64
```

##### `ConnectSelectedChildrenChanged`

Emitted when the set of selected children changes.

```foundation
fn ConnectSelectedChildrenChanged(self, $handler fn() void) u64
```

##### `ConnectToggleCursorChild`

Emitted to toggle the selection of the child that has the focus.

```foundation
fn ConnectToggleCursorChild(self, $handler fn() void) u64
```

##### `ConnectUnselectAll`

Emitted to unselect all children of the box, if the selection mode
permits it.

```foundation
fn ConnectUnselectAll(self, $handler fn() void) u64
```

##### `GetActivateOnSingleClick`

Returns whether children activate on single clicks.

```foundation
fn GetActivateOnSingleClick(self) bool
```

##### `GetChildAtIndex`

Gets the nth child in the @box.

```foundation
fn GetChildAtIndex(self, idx i32) Option<FlowBoxChild>
```

##### `GetChildAtPos`

Gets the child in the (@x, @y) position.

```foundation
fn GetChildAtPos(self, x i32, y i32) Option<FlowBoxChild>
```

##### `GetColumnSpacing`

Gets the horizontal spacing.

```foundation
fn GetColumnSpacing(self) u32
```

##### `GetHomogeneous`

Returns whether the box is homogeneous.

```foundation
fn GetHomogeneous(self) bool
```

##### `GetMaxChildrenPerLine`

Gets the maximum number of children per line.

```foundation
fn GetMaxChildrenPerLine(self) u32
```

##### `GetMinChildrenPerLine`

Gets the minimum number of children per line.

```foundation
fn GetMinChildrenPerLine(self) u32
```

##### `GetRowSpacing`

Gets the vertical spacing.

```foundation
fn GetRowSpacing(self) u32
```

##### `GetSelectionMode`

Gets the selection mode of @box.

```foundation
fn GetSelectionMode(self) SelectionMode
```

##### `Insert`

Inserts the @widget into @box at @position.

```foundation
fn Insert(self, widget IsWidget, position i32) void
```

##### `InvalidateFilter`

Updates the filtering for all children.

```foundation
fn InvalidateFilter(self) void
```

##### `InvalidateSort`

Updates the sorting for all children.

```foundation
fn InvalidateSort(self) void
```

##### `Prepend`

Adds @child to the start of @self.

```foundation
fn Prepend(self, child IsWidget) void
```

##### `Remove`

Removes a child from @box.

```foundation
fn Remove(self, widget IsWidget) void
```

##### `RemoveAll`

Removes all children from @box.

```foundation
fn RemoveAll(self) void
```

##### `SelectAll`

Select all children of @box, if the selection mode allows it.

```foundation
fn SelectAll(self) void
```

##### `SelectChild`

Selects a single child of @box, if the selection mode allows it.

```foundation
fn SelectChild(self, child IsFlowBoxChild) void
```

##### `SelectedForeach`

Calls a function for each selected child.

```foundation
fn SelectedForeach(self, $func fn(FlowBox, FlowBoxChild) void) void
```

##### `SetActivateOnSingleClick`

If @single is true, children will be activated when you click on them,
otherwise you need to double-click.

```foundation
fn SetActivateOnSingleClick(self, single bool) void
```

##### `SetColumnSpacing`

Sets the horizontal space to add between children.

```foundation
fn SetColumnSpacing(self, spacing u32) void
```

##### `SetFilterFunc`

By setting a filter function on the @box one can decide dynamically which
of the children to show.

```foundation
fn SetFilterFunc(self, $filterFunc fn(FlowBoxChild) bool) void
```

##### `SetHadjustment`

Hooks up an adjustment to focus handling in @box.

```foundation
fn SetHadjustment(self, adjustment IsAdjustment) void
```

##### `SetHomogeneous`

Sets whether or not all children of @box are given equal space in the
box.

```foundation
fn SetHomogeneous(self, homogeneous bool) void
```

##### `SetMaxChildrenPerLine`

Sets the maximum number of children to request and allocate space for in
@box’s orientation.

```foundation
fn SetMaxChildrenPerLine(self, nChildren u32) void
```

##### `SetMinChildrenPerLine`

Sets the minimum number of children to line up in @box’s orientation
before flowing.

```foundation
fn SetMinChildrenPerLine(self, nChildren u32) void
```

##### `SetRowSpacing`

Sets the vertical space to add between children.

```foundation
fn SetRowSpacing(self, spacing u32) void
```

##### `SetSelectionMode`

Sets how selection works in @box.

```foundation
fn SetSelectionMode(self, mode SelectionMode) void
```

##### `SetSortFunc`

By setting a sort function on the @box, one can dynamically reorder the
children of the box, based on the contents of the children.

```foundation
fn SetSortFunc(self, $sortFunc fn(FlowBoxChild, FlowBoxChild) i32) void
```

##### `SetVadjustment`

Hooks up an adjustment to focus handling in @box.

```foundation
fn SetVadjustment(self, adjustment IsAdjustment) void
```

##### `UnselectAll`

Unselect all children of @box, if the selection mode allows it.

```foundation
fn UnselectAll(self) void
```

##### `UnselectChild`

Unselects a single child of @box, if the selection mode allows it.

```foundation
fn UnselectChild(self, child IsFlowBoxChild) void
```

#### `IsFlowBoxChild`

The kind of widget that can be added to a `SitFlowBox`.

```foundation
contract IsFlowBoxChild
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `Changed`

Marks @child as changed, causing any state that depends on this to be
updated.

```foundation
fn Changed(self) void
```

##### `ConnectActivate`

Emitted when the user activates a child widget in a `SitFlowBox`.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `GetChild`

Gets the child widget of @self.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetIndex`

Gets the current index of the @child in its `SitFlowBox` container.

```foundation
fn GetIndex(self) i32
```

##### `IsSelected`

Returns whether the @child is currently selected in its `SitFlowBox`
container.

```foundation
fn IsSelected(self) bool
```

##### `SetChild`

Sets the child widget of @self.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `UnsetChild`

Sets the child widget of @self.

```foundation
fn UnsetChild(self) void
```

#### `IsFontDialog`

Asynchronous API to present a font chooser dialog.

```foundation
contract IsFontDialog
```

Extends: `IsObject`.

Methods:

##### `GetFilter`

Returns the filter that decides which fonts to display in the font
chooser dialog.

```foundation
fn GetFilter(self) Option<Filter>
```

##### `GetModal`

Returns whether the font chooser dialog blocks interaction with the
parent window while it is presented.

```foundation
fn GetModal(self) bool
```

##### `GetTitle`

Returns the title that will be shown on the font chooser dialog.

```foundation
fn GetTitle(self) String
```

##### `SetFilter`

Adds a filter that decides which fonts to display in the font chooser
dialog.

```foundation
fn SetFilter(self, filter IsFilter) void
```

##### `SetModal`

Sets whether the font chooser dialog blocks interaction with the parent
window while it is presented.

```foundation
fn SetModal(self, modal bool) void
```

##### `SetTitle`

Sets the title that will be shown on the font chooser dialog.

```foundation
fn SetTitle(self, title String) void
```

##### `UnsetFilter`

Adds a filter that decides which fonts to display in the font chooser
dialog.

```foundation
fn UnsetFilter(self) void
```

#### `IsFontDialogButton`

Opens a font chooser dialog to select a font.

```foundation
contract IsFontDialogButton
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `ConnectActivate`

Emitted when the font dialog button is activated.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `GetDialog`

Returns the `SitFontDialog` of @self.

```foundation
fn GetDialog(self) Option<FontDialog>
```

##### `GetFontFeatures`

Returns the font features of the button.

```foundation
fn GetFontFeatures(self) String
```

##### `GetLevel`

Returns the level of detail at which this dialog lets the user select
fonts.

```foundation
fn GetLevel(self) FontLevel
```

##### `GetUseFont`

Returns whether the selected font is used in the label.

```foundation
fn GetUseFont(self) bool
```

##### `GetUseSize`

Returns whether the selected font size is used in the label.

```foundation
fn GetUseSize(self) bool
```

##### `SetDialog`

Sets a `SitFontDialog` object to use for creating the font chooser dialog
that is presented when the user clicks the button.

```foundation
fn SetDialog(self, dialog IsFontDialog) void
```

##### `SetFontFeatures`

Sets the font features of the button.

```foundation
fn SetFontFeatures(self, fontFeatures String) void
```

##### `SetLevel`

Sets the level of detail at which this dialog lets the user select fonts.

```foundation
fn SetLevel(self, level FontLevel) void
```

##### `SetUseFont`

If @use_font is `TRUE`, the font name will be written using the selected
font.

```foundation
fn SetUseFont(self, useFont bool) void
```

##### `SetUseSize`

If @use_size is `TRUE`, the font name will be written using the selected
font size.

```foundation
fn SetUseSize(self, useSize bool) void
```

#### `IsFrame`

Surrounds its child with a decorative frame and an optional label.

```foundation
contract IsFrame
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetChild`

Gets the child widget of @frame.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetLabel`

Returns the frame labels text.

```foundation
fn GetLabel(self) String
```

##### `GetLabelAlign`

Retrieves the X alignment of the frame’s label.

```foundation
fn GetLabelAlign(self) f32
```

##### `GetLabelWidget`

Retrieves the label widget for the frame.

```foundation
fn GetLabelWidget(self) Option<Widget>
```

##### `SetChild`

Sets the child widget of @frame.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetLabel`

Creates a new `SitLabel` with the @label and sets it as the frame's label
widget.

```foundation
fn SetLabel(self, label String) void
```

##### `SetLabelAlign`

Sets the X alignment of the frame widget’s label.

```foundation
fn SetLabelAlign(self, xalign f32) void
```

##### `SetLabelWidget`

Sets the label widget for the frame.

```foundation
fn SetLabelWidget(self, labelWidget IsWidget) void
```

##### `UnsetChild`

Sets the child widget of @frame.

```foundation
fn UnsetChild(self) void
```

##### `UnsetLabelWidget`

Sets the label widget for the frame.

```foundation
fn UnsetLabelWidget(self) void
```

#### `IsFuture`

Operations of Future.

```foundation
contract IsFuture
```

Extends: `IsObject`.

Methods:

##### `Cancel`

Calls sit_future_cancel.

```foundation
fn Cancel(self) void
```

##### `IsDone`

Calls sit_future_is_done.

```foundation
fn IsDone(self) bool
```

##### `Timeout`

Calls sit_future_timeout.

```foundation
fn Timeout(self, timeoutMs u32) Future
```

##### `Wait`

Calls sit_future_wait.

```foundation
fn Wait(self, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

#### `IsGLArea`

Allows drawing with OpenGL.

```foundation
contract IsGLArea
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `AttachBuffers`

Binds buffers to the framebuffer.

```foundation
fn AttachBuffers(self) void
```

##### `ConnectRender`

Emitted every time the contents of the `SitGLArea` should be redrawn.

```foundation
fn ConnectRender(self, $handler fn(GLContext) bool) u64
```

##### `ConnectResize`

Emitted once when the widget is realized, and then each time the widget
is changed while realized.

```foundation
fn ConnectResize(self, $handler fn(i32, i32) void) u64
```

##### `GetAllowedApis`

Gets the allowed APIs.

```foundation
fn GetAllowedApis(self) u32
```

##### `GetApi`

Gets the API that is currently in use.

```foundation
fn GetApi(self) u32
```

##### `GetAutoRender`

Returns whether the area is in auto render mode or not.

```foundation
fn GetAutoRender(self) bool
```

##### `GetContext`

Retrieves the `SitGLContext` used by @area.

```foundation
fn GetContext(self) Option<GLContext>
```

##### `GetHasDepthBuffer`

Returns whether the area has a depth buffer.

```foundation
fn GetHasDepthBuffer(self) bool
```

##### `GetHasStencilBuffer`

Returns whether the area has a stencil buffer.

```foundation
fn GetHasStencilBuffer(self) bool
```

##### `GetRequiredVersion`

Retrieves the required version of OpenGL.

```foundation
fn GetRequiredVersion(self) GLAreaGetRequiredVersionResult
```

##### `MakeCurrent`

Ensures that the `SitGLContext` used by @area is associated with the
`SitGLArea`.

```foundation
fn MakeCurrent(self) void
```

##### `QueueRender`

Marks the currently rendered data (if any) as invalid, and queues a
redraw of the widget.

```foundation
fn QueueRender(self) void
```

##### `SetAllowedApis`

Sets the allowed APIs to create a context with.

```foundation
fn SetAllowedApis(self, apis u32) void
```

##### `SetAutoRender`

Sets whether the `SitGLArea` is in auto render mode.

```foundation
fn SetAutoRender(self, autoRender bool) void
```

##### `SetHasDepthBuffer`

Sets whether the `SitGLArea` should use a depth buffer.

```foundation
fn SetHasDepthBuffer(self, hasDepthBuffer bool) void
```

##### `SetHasStencilBuffer`

Sets whether the `SitGLArea` should use a stencil buffer.

```foundation
fn SetHasStencilBuffer(self, hasStencilBuffer bool) void
```

##### `SetRequiredVersion`

Sets the required version of OpenGL to be used when creating the context
for the widget.

```foundation
fn SetRequiredVersion(self, major i32, minor i32) void
```

#### `IsGesture`

The base class for gesture recognition.

```foundation
contract IsGesture
```

Extends: `IsEventController`.

Methods:

##### `GetBoundingBox`

If there are touch sequences being currently handled by @gesture, returns
true and fills in @rect with the bounding box containing all active
touches.

```foundation
fn GetBoundingBox(self) Option<Rectangle>
```

##### `GetBoundingBoxCenter`

If there are touch sequences being currently handled by @gesture, returns
true and fills in @x and @y with the center of the bounding box
containing all active touches.

```foundation
fn GetBoundingBoxCenter(self) Option<GestureGetBoundingBoxCenterResult>
```

##### `GetDevice`

Returns the logical `SitDevice` that is currently operating on @gesture.

```foundation
fn GetDevice(self) Option<Device>
```

##### `Group`

Adds @gesture to the same group than @group_gesture.

```foundation
fn Group(self, gesture IsGesture) void
```

##### `IsActive`

Returns true if the gesture is currently active.

```foundation
fn IsActive(self) bool
```

##### `IsGroupedWith`

Returns true if both gestures pertain to the same group.

```foundation
fn IsGroupedWith(self, other IsGesture) bool
```

##### `IsRecognized`

Returns true if the gesture is currently recognized.

```foundation
fn IsRecognized(self) bool
```

##### `SetState`

Sets the state of all sequences that @gesture is currently interacting
with.

```foundation
fn SetState(self, state EventSequenceState) bool
```

##### `Ungroup`

Separates @gesture into an isolated group.

```foundation
fn Ungroup(self) void
```

#### `IsGestureClick`

Recognizes click gestures.

```foundation
contract IsGestureClick
```

Extends: `IsGestureSingle`.

Methods:

##### `ConnectPressed`

Emitted whenever a button or touch press happens.

```foundation
fn ConnectPressed(self, $handler fn(i32, f64, f64) void) u64
```

##### `ConnectReleased`

Emitted when a button or touch is released.

```foundation
fn ConnectReleased(self, $handler fn(i32, f64, f64) void) u64
```

##### `ConnectStopped`

Emitted whenever any time/distance threshold has been exceeded.

```foundation
fn ConnectStopped(self, $handler fn() void) u64
```

#### `IsGestureDrag`

Recognizes drag gestures.

```foundation
contract IsGestureDrag
```

Extends: `IsGestureSingle`.

Methods:

##### `ConnectDragBegin`

Emitted whenever dragging starts.

```foundation
fn ConnectDragBegin(self, $handler fn(f64, f64) void) u64
```

##### `ConnectDragEnd`

Emitted whenever the dragging is finished.

```foundation
fn ConnectDragEnd(self, $handler fn(f64, f64) void) u64
```

##### `ConnectDragUpdate`

Emitted whenever the dragging point moves.

```foundation
fn ConnectDragUpdate(self, $handler fn(f64, f64) void) u64
```

##### `GetOffset`

Gets the offset from the start point.

```foundation
fn GetOffset(self) Option<GestureDragGetOffsetResult>
```

##### `GetStartPoint`

Gets the point where the drag started.

```foundation
fn GetStartPoint(self) Option<GestureDragGetStartPointResult>
```

#### `IsGestureLongPress`

Recognizes long press gestures.

```foundation
contract IsGestureLongPress
```

Extends: `IsGestureSingle`.

Methods:

##### `ConnectCancelled`

Emitted whenever a press moved too far, or was released before
[signal@Sit.GestureLongPress::pressed] happened.

```foundation
fn ConnectCancelled(self, $handler fn() void) u64
```

##### `ConnectPressed`

Emitted whenever a press goes unmoved/unreleased longer than what the SIT
defaults tell.

```foundation
fn ConnectPressed(self, $handler fn(f64, f64) void) u64
```

##### `GetDelayFactor`

Returns the delay factor.

```foundation
fn GetDelayFactor(self) f64
```

##### `SetDelayFactor`

Applies the given delay factor.

```foundation
fn SetDelayFactor(self, delayFactor f64) void
```

#### `IsGesturePan`

Recognizes pan gestures.

```foundation
contract IsGesturePan
```

Extends: `IsGestureDrag`.

Methods:

##### `ConnectPan`

Emitted once a panning gesture along the expected axis is detected.

```foundation
fn ConnectPan(self, $handler fn(PanDirection, f64) void) u64
```

##### `GetOrientation`

Returns the orientation of the pan gestures that this @gesture expects.

```foundation
fn GetOrientation(self) Orientation
```

##### `SetOrientation`

Sets the orientation to be expected on pan gestures.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `IsGestureRotate`

Recognizes 2-finger rotation gestures.

```foundation
contract IsGestureRotate
```

Extends: `IsGesture`.

Methods:

##### `ConnectAngleChanged`

Emitted when the angle between both tracked points changes.

```foundation
fn ConnectAngleChanged(self, $handler fn(f64, f64) void) u64
```

##### `GetAngleDelta`

Gets the angle delta in radians.

```foundation
fn GetAngleDelta(self) f64
```

#### `IsGestureSingle`

A `SitGesture` subclass optimized for singe-touch and mouse gestures.

```foundation
contract IsGestureSingle
```

Extends: `IsGesture`.

Methods:

##### `GetButton`

Returns the button number @gesture listens for.

```foundation
fn GetButton(self) u32
```

##### `GetCurrentButton`

Returns the button number currently interacting with @gesture, or 0 if
there is none.

```foundation
fn GetCurrentButton(self) u32
```

##### `GetExclusive`

Gets whether a gesture is exclusive.

```foundation
fn GetExclusive(self) bool
```

##### `GetTouchOnly`

Returns true if the gesture is only triggered by touch events.

```foundation
fn GetTouchOnly(self) bool
```

##### `SetButton`

Sets the button number @gesture listens to.

```foundation
fn SetButton(self, button u32) void
```

##### `SetExclusive`

Sets whether @gesture is exclusive.

```foundation
fn SetExclusive(self, exclusive bool) void
```

##### `SetTouchOnly`

Sets whether to handle only touch events.

```foundation
fn SetTouchOnly(self, touchOnly bool) void
```

#### `IsGestureStylus`

Recognizes tablet stylus input.

```foundation
contract IsGestureStylus
```

Extends: `IsGestureSingle`.

Methods:

##### `ConnectDown`

Emitted when the stylus touches the device.

```foundation
fn ConnectDown(self, $handler fn(f64, f64) void) u64
```

##### `ConnectMotion`

Emitted when the stylus moves while touching the device.

```foundation
fn ConnectMotion(self, $handler fn(f64, f64) void) u64
```

##### `ConnectProximity`

Emitted when the stylus is in proximity of the device.

```foundation
fn ConnectProximity(self, $handler fn(f64, f64) void) u64
```

##### `ConnectUp`

Emitted when the stylus no longer touches the device.

```foundation
fn ConnectUp(self, $handler fn(f64, f64) void) u64
```

##### `GetAxis`

Returns the current value for the requested @axis.

```foundation
fn GetAxis(self, axis AxisUse) Option<f64>
```

##### `GetDeviceTool`

Returns the `SitDeviceTool` currently driving input through this gesture.

```foundation
fn GetDeviceTool(self) Option<DeviceTool>
```

##### `GetStylusOnly`

Checks whether the gesture is for styluses only.

```foundation
fn GetStylusOnly(self) bool
```

##### `SetStylusOnly`

Sets the state of stylus-only If true, the gesture will exclusively
handle events from stylus input devices, otherwise it'll handle events
from any pointing device.

```foundation
fn SetStylusOnly(self, stylusOnly bool) void
```

#### `IsGestureSwipe`

Recognizes swipe gestures.

```foundation
contract IsGestureSwipe
```

Extends: `IsGestureSingle`.

Methods:

##### `ConnectSwipe`

Emitted when the recognized gesture is finished.

```foundation
fn ConnectSwipe(self, $handler fn(f64, f64) void) u64
```

##### `GetVelocity`

Gets the current velocity.

```foundation
fn GetVelocity(self) Option<GestureSwipeGetVelocityResult>
```

#### `IsGestureZoom`

Recognizes 2-finger pinch/zoom gestures.

```foundation
contract IsGestureZoom
```

Extends: `IsGesture`.

Methods:

##### `ConnectScaleChanged`

Emitted whenever the distance between both tracked sequences changes.

```foundation
fn ConnectScaleChanged(self, $handler fn(f64) void) u64
```

##### `GetScaleDelta`

Gets the scale delta.

```foundation
fn GetScaleDelta(self) f64
```

#### `IsGraphicsOffload`

Bypasses sit rendering by passing the content of its child directly to the
compositor.

```foundation
contract IsGraphicsOffload
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetBlackBackground`

Returns whether the widget draws a black background.

```foundation
fn GetBlackBackground(self) bool
```

##### `GetChild`

Gets the child of @self.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetEnabled`

Returns whether offload is enabled for @self.

```foundation
fn GetEnabled(self) GraphicsOffloadEnabled
```

##### `SetBlackBackground`

Sets whether this SitGraphicsOffload widget will draw a black background.

```foundation
fn SetBlackBackground(self, valueValue bool) void
```

##### `SetChild`

Sets the child of @self.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetEnabled`

Sets whether this SitGraphicsOffload widget will attempt to offload the
content of its child widget.

```foundation
fn SetEnabled(self, enabled GraphicsOffloadEnabled) void
```

##### `UnsetChild`

Sets the child of @self.

```foundation
fn UnsetChild(self) void
```

#### `IsGrid`

Arranges its child widgets in rows and columns.

```foundation
contract IsGrid
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsOrientable`.

Methods:

##### `Attach`

Adds a widget to the grid.

```foundation
fn Attach(self, child IsWidget, column i32, row i32, width i32, height i32) void
```

##### `AttachNextTo`

Adds a widget to the grid.

```foundation
fn AttachNextTo(self, child IsWidget, sibling IsWidget, side PositionType, width i32, height i32) void
```

##### `GetBaselineRow`

Returns which row defines the global baseline of @grid.

```foundation
fn GetBaselineRow(self) i32
```

##### `GetChildAt`

Gets the child of @grid whose area covers the grid cell at @column, @row.

```foundation
fn GetChildAt(self, column i32, row i32) Option<Widget>
```

##### `GetColumnHomogeneous`

Returns whether all columns of @grid have the same width.

```foundation
fn GetColumnHomogeneous(self) bool
```

##### `GetColumnSpacing`

Returns the amount of space between the columns of @grid.

```foundation
fn GetColumnSpacing(self) u32
```

##### `GetRowBaselinePosition`

Returns the baseline position of @row.

```foundation
fn GetRowBaselinePosition(self, row i32) BaselinePosition
```

##### `GetRowHomogeneous`

Returns whether all rows of @grid have the same height.

```foundation
fn GetRowHomogeneous(self) bool
```

##### `GetRowSpacing`

Returns the amount of space between the rows of @grid.

```foundation
fn GetRowSpacing(self) u32
```

##### `InsertColumn`

Inserts a column at the specified position.

```foundation
fn InsertColumn(self, position i32) void
```

##### `InsertNextTo`

Inserts a row or column at the specified position.

```foundation
fn InsertNextTo(self, sibling IsWidget, side PositionType) void
```

##### `InsertRow`

Inserts a row at the specified position.

```foundation
fn InsertRow(self, position i32) void
```

##### `QueryChild`

Queries the attach points and spans of @child inside the given `SitGrid`.

```foundation
fn QueryChild(self, child IsWidget) GridQueryChildResult
```

##### `Remove`

Removes a child from @grid.

```foundation
fn Remove(self, child IsWidget) void
```

##### `RemoveColumn`

Removes a column from the grid.

```foundation
fn RemoveColumn(self, position i32) void
```

##### `RemoveRow`

Removes a row from the grid.

```foundation
fn RemoveRow(self, position i32) void
```

##### `SetBaselineRow`

Sets which row defines the global baseline for the entire grid.

```foundation
fn SetBaselineRow(self, row i32) void
```

##### `SetColumnHomogeneous`

Sets whether all columns of @grid will have the same width.

```foundation
fn SetColumnHomogeneous(self, homogeneous bool) void
```

##### `SetColumnSpacing`

Sets the amount of space between columns of @grid.

```foundation
fn SetColumnSpacing(self, spacing u32) void
```

##### `SetRowBaselinePosition`

Sets how the baseline should be positioned on @row of the grid, in case
that row is assigned more space than is requested.

```foundation
fn SetRowBaselinePosition(self, row i32, pos BaselinePosition) void
```

##### `SetRowHomogeneous`

Sets whether all rows of @grid will have the same height.

```foundation
fn SetRowHomogeneous(self, homogeneous bool) void
```

##### `SetRowSpacing`

Sets the amount of space between rows of @grid.

```foundation
fn SetRowSpacing(self, spacing u32) void
```

#### `IsGridLayout`

Arranges child widgets in rows and columns.

```foundation
contract IsGridLayout
```

Extends: `IsLayoutManager`.

Methods:

##### `GetBaselineRow`

Retrieves the row set with sit_grid_layout_set_baseline_row().

```foundation
fn GetBaselineRow(self) i32
```

##### `GetColumnHomogeneous`

Checks whether all columns of @grid should have the same width.

```foundation
fn GetColumnHomogeneous(self) bool
```

##### `GetColumnSpacing`

Retrieves the spacing set with sit_grid_layout_set_column_spacing().

```foundation
fn GetColumnSpacing(self) u32
```

##### `GetRowBaselinePosition`

Returns the baseline position of @row.

```foundation
fn GetRowBaselinePosition(self, row i32) BaselinePosition
```

##### `GetRowHomogeneous`

Checks whether all rows of @grid should have the same height.

```foundation
fn GetRowHomogeneous(self) bool
```

##### `GetRowSpacing`

Retrieves the spacing set with sit_grid_layout_set_row_spacing().

```foundation
fn GetRowSpacing(self) u32
```

##### `SetBaselineRow`

Sets which row defines the global baseline for the entire grid.

```foundation
fn SetBaselineRow(self, row i32) void
```

##### `SetColumnHomogeneous`

Sets whether all columns of @grid should have the same width.

```foundation
fn SetColumnHomogeneous(self, homogeneous bool) void
```

##### `SetColumnSpacing`

Sets the amount of space to insert between consecutive columns.

```foundation
fn SetColumnSpacing(self, spacing u32) void
```

##### `SetRowBaselinePosition`

Sets how the baseline should be positioned on @row of the grid, in case
that row is assigned more space than is requested.

```foundation
fn SetRowBaselinePosition(self, row i32, pos BaselinePosition) void
```

##### `SetRowHomogeneous`

Sets whether all rows of @grid should have the same height.

```foundation
fn SetRowHomogeneous(self, homogeneous bool) void
```

##### `SetRowSpacing`

Sets the amount of space to insert between consecutive rows.

```foundation
fn SetRowSpacing(self, spacing u32) void
```

#### `IsGridLayoutChild`

`SitLayoutChild` subclass for children in a `SitGridLayout`.

```foundation
contract IsGridLayoutChild
```

Extends: `IsLayoutChild`.

Methods:

##### `GetColumn`

Retrieves the column number to which @child attaches its left side.

```foundation
fn GetColumn(self) i32
```

##### `GetColumnSpan`

Retrieves the number of columns that @child spans to.

```foundation
fn GetColumnSpan(self) i32
```

##### `GetRow`

Retrieves the row number to which @child attaches its top side.

```foundation
fn GetRow(self) i32
```

##### `GetRowSpan`

Retrieves the number of rows that @child spans to.

```foundation
fn GetRowSpan(self) i32
```

##### `SetColumn`

Sets the column number to attach the left side of @child.

```foundation
fn SetColumn(self, column i32) void
```

##### `SetColumnSpan`

Sets the number of columns @child spans to.

```foundation
fn SetColumnSpan(self, span i32) void
```

##### `SetRow`

Sets the row to place @child in.

```foundation
fn SetRow(self, row i32) void
```

##### `SetRowSpan`

Sets the number of rows @child spans to.

```foundation
fn SetRowSpan(self, span i32) void
```

#### `IsGridView`

Presents a large dynamic grid of items.

```foundation
contract IsGridView
```

Extends: `IsListBase`, `IsAccessible`, `IsBuildable`, `IsOrientable`, `IsScrollable`.

Methods:

##### `ConnectActivate`

Emitted when a cell has been activated by the user, usually via
activating the SitGridView|list.activate-item action.

```foundation
fn ConnectActivate(self, $handler fn(u32) void) u64
```

##### `GetEnableRubberband`

Returns whether rows can be selected by dragging with the mouse.

```foundation
fn GetEnableRubberband(self) bool
```

##### `GetFactory`

Gets the factory that's currently used to populate list items.

```foundation
fn GetFactory(self) Option<ListItemFactory>
```

##### `GetMaxColumns`

Gets the maximum number of columns that the grid will use.

```foundation
fn GetMaxColumns(self) u32
```

##### `GetMinColumns`

Gets the minimum number of columns that the grid will use.

```foundation
fn GetMinColumns(self) u32
```

##### `GetModel`

Gets the model that's currently used to read the items displayed.

```foundation
fn GetModel(self) Option<SelectionModel>
```

##### `GetSingleClickActivate`

Returns whether items will be activated on single click and selected on
hover.

```foundation
fn GetSingleClickActivate(self) bool
```

##### `GetTabBehavior`

Gets the behavior set for the <kbd>Tab</kbd> key.

```foundation
fn GetTabBehavior(self) ListTabBehavior
```

##### `ScrollTo`

Scrolls to the item at the given position and performs the actions
specified in @flags.

```foundation
fn ScrollTo(self, pos u32, flags u32, scroll IsScrollInfo) void
```

##### `SetEnableRubberband`

Sets whether selections can be changed by dragging with the mouse.

```foundation
fn SetEnableRubberband(self, enableRubberband bool) void
```

##### `SetFactory`

Sets the `SitListItemFactory` to use for populating list items.

```foundation
fn SetFactory(self, factory IsListItemFactory) void
```

##### `SetMaxColumns`

Sets the maximum number of columns to use.

```foundation
fn SetMaxColumns(self, maxColumns u32) void
```

##### `SetMinColumns`

Sets the minimum number of columns to use.

```foundation
fn SetMinColumns(self, minColumns u32) void
```

##### `SetModel`

Sets the model to use.

```foundation
fn SetModel(self, model IsSelectionModel) void
```

##### `SetSingleClickActivate`

Sets whether items should be activated on single click and selected on
hover.

```foundation
fn SetSingleClickActivate(self, singleClickActivate bool) void
```

##### `SetTabBehavior`

Sets the behavior of the <kbd>Tab</kbd> and
<kbd>Shift</kbd>+<kbd>Tab</kbd> keys.

```foundation
fn SetTabBehavior(self, tabBehavior ListTabBehavior) void
```

##### `UnsetFactory`

Sets the `SitListItemFactory` to use for populating list items.

```foundation
fn UnsetFactory(self) void
```

##### `UnsetModel`

Sets the model to use.

```foundation
fn UnsetModel(self) void
```

#### `IsHeaderBar`

Creates a custom titlebar for a window.

```foundation
contract IsHeaderBar
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetDecorationLayout`

Gets the decoration layout of the header bar.

```foundation
fn GetDecorationLayout(self) String
```

##### `GetShowTitleButtons`

Returns whether this header bar shows the standard window title buttons.

```foundation
fn GetShowTitleButtons(self) bool
```

##### `GetTitleWidget`

Retrieves the title widget of the header bar.

```foundation
fn GetTitleWidget(self) Option<Widget>
```

##### `GetUseNativeControls`

Returns whether this header bar shows platform native window controls.

```foundation
fn GetUseNativeControls(self) bool
```

##### `PackEnd`

Adds a child to the header bar, packed with reference to the end.

```foundation
fn PackEnd(self, child IsWidget) void
```

##### `PackStart`

Adds a child to the header bar, packed with reference to the start.

```foundation
fn PackStart(self, child IsWidget) void
```

##### `Remove`

Removes a child from the header bar.

```foundation
fn Remove(self, child IsWidget) void
```

##### `SetDecorationLayout`

Sets the decoration layout for this header bar.

```foundation
fn SetDecorationLayout(self, layout String) void
```

##### `SetShowTitleButtons`

Sets whether this header bar shows the standard window title buttons.

```foundation
fn SetShowTitleButtons(self, setting bool) void
```

##### `SetTitleWidget`

Sets the title for the header bar.

```foundation
fn SetTitleWidget(self, titleWidget IsWidget) void
```

##### `SetUseNativeControls`

Sets whether this header bar shows native window controls.

```foundation
fn SetUseNativeControls(self, setting bool) void
```

##### `UnsetTitleWidget`

Sets the title for the header bar.

```foundation
fn UnsetTitleWidget(self) void
```

#### `IsIMContext`

The interface for SIT input methods.

```foundation
contract IsIMContext
```

Extends: `IsObject`.

Methods:

##### `ActivateOsk`

Requests the platform to show an on-screen keyboard for user input.

```foundation
fn ActivateOsk(self, event IsEvent) bool
```

##### `ConnectCommit`

The ::commit signal is emitted when a complete input sequence has been
entered by the user.

```foundation
fn ConnectCommit(self, $handler fn(String) void) u64
```

##### `ConnectDeleteSurrounding`

The ::delete-surrounding signal is emitted when the input method needs to
delete all or part of the context surrounding the cursor.

```foundation
fn ConnectDeleteSurrounding(self, $handler fn(i32, i32) bool) u64
```

##### `ConnectInvalidComposition`

Emitted when the filtered keys do not compose to a single valid
character.

```foundation
fn ConnectInvalidComposition(self, $handler fn(String) bool) u64
```

##### `ConnectPreeditChanged`

The ::preedit-changed signal is emitted whenever the preedit sequence
currently being entered has changed.

```foundation
fn ConnectPreeditChanged(self, $handler fn() void) u64
```

##### `ConnectPreeditEnd`

The ::preedit-end signal is emitted when a preediting sequence has been
completed or canceled.

```foundation
fn ConnectPreeditEnd(self, $handler fn() void) u64
```

##### `ConnectPreeditStart`

The ::preedit-start signal is emitted when a new preediting sequence
starts.

```foundation
fn ConnectPreeditStart(self, $handler fn() void) u64
```

##### `ConnectRetrieveSurrounding`

The ::retrieve-surrounding signal is emitted when the input method
requires the context surrounding the cursor.

```foundation
fn ConnectRetrieveSurrounding(self, $handler fn() bool) u64
```

##### `DeleteSurrounding`

Asks the widget that the input context is attached to delete characters
around the cursor position by emitting the `::delete_surrounding` signal.

```foundation
fn DeleteSurrounding(self, offset i32, nChars i32) bool
```

##### `FilterKey`

Allow an input method to forward key press and release events to another
input method without necessarily having a `SitEvent` available.

```foundation
fn FilterKey(self, press bool, surface IsSurface, device IsDevice, time u32, keycode u32, state u32, group i32) bool
```

##### `FilterKeypress`

Allow an input method to internally handle key press and release events.

```foundation
fn FilterKeypress(self, event IsEvent) bool
```

##### `FocusIn`

Notify the input method that the widget to which this input context
corresponds has gained focus.

```foundation
fn FocusIn(self) void
```

##### `FocusOut`

Notify the input method that the widget to which this input context
corresponds has lost focus.

```foundation
fn FocusOut(self) void
```

##### `Reset`

Notify the input method that a change such as a change in cursor position
has been made.

```foundation
fn Reset(self) void
```

##### `SetClientWidget`

Set the client widget for the input context.

```foundation
fn SetClientWidget(self, widget IsWidget) void
```

##### `SetCursorLocation`

Notify the input method that a change in cursor position has been made.

```foundation
fn SetCursorLocation(self, area Rectangle) void
```

##### `SetSurroundingWithSelection`

Sets surrounding context around the insertion point and preedit string.

```foundation
fn SetSurroundingWithSelection(self, textValue String, len i32, cursorIndex i32, anchorIndex i32) void
```

##### `SetUsePreedit`

Sets whether the IM context should use the preedit string to display
feedback.

```foundation
fn SetUsePreedit(self, usePreedit bool) void
```

##### `UnsetClientWidget`

Set the client widget for the input context.

```foundation
fn UnsetClientWidget(self) void
```

#### `IsIMContextSimple`

Supports compose sequences, dead keys and numeric Unicode input.

```foundation
contract IsIMContextSimple
```

Extends: `IsIMContext`.

Methods:

##### `AddComposeFile`

Adds an additional table from the X11 compose file.

```foundation
fn AddComposeFile(self, composeFile String) void
```

#### `IsIMMulticontext`

Supports switching between multiple input methods.

```foundation
contract IsIMMulticontext
```

Extends: `IsIMContext`.

Methods:

##### `GetContextId`

Gets the id of the currently active delegate of the @context.

```foundation
fn GetContextId(self) String
```

##### `SetContextId`

Sets the context id for @context.

```foundation
fn SetContextId(self, contextId String) void
```

#### `IsIconPaintable`

Contains information found when looking up an icon in `SitIconTheme` or
loading it from a file.

```foundation
contract IsIconPaintable
```

Extends: `IsObject`, `IsPaintable`, `IsSymbolicPaintable`.

Methods:

##### `GetFile`

Gets the `GFile` that was used to load the icon.

```foundation
fn GetFile(self) Option<File>
```

#### `IsIconTheme`

Loads themed icons.

```foundation
contract IsIconTheme
```

Extends: `IsObject`.

Methods:

##### `AddResourcePath`

Adds a resource path that will be looked at when looking for icons,
similar to search paths.

```foundation
fn AddResourcePath(self, path String) void
```

##### `AddSearchPath`

Appends a directory to the search path.

```foundation
fn AddSearchPath(self, path String) void
```

##### `ConnectChanged`

Emitted when the icon theme changes.

```foundation
fn ConnectChanged(self, $handler fn() void) u64
```

##### `GetDisplay`

Returns the display that the `SitIconTheme` object was created for.

```foundation
fn GetDisplay(self) Option<Display>
```

##### `GetIconNames`

Lists the names of icons in the current icon theme.

```foundation
fn GetIconNames(self) own List<String>
```

##### `GetResourcePath`

Gets the current resource path.

```foundation
fn GetResourcePath(self) own List<String>
```

##### `GetSearchPath`

Gets the current search path.

```foundation
fn GetSearchPath(self) own List<String>
```

##### `GetThemeName`

Gets the current icon theme name.

```foundation
fn GetThemeName(self) String
```

##### `HasGicon`

Checks whether an icon theme includes an icon for a particular `GIcon`.

```foundation
fn HasGicon(self, gicon IsIcon) bool
```

##### `HasIcon`

Checks whether an icon theme includes an icon for a particular name.

```foundation
fn HasIcon(self, iconName String) bool
```

##### `LookupByGicon`

Looks up a icon for a desired size and window scale.

```foundation
fn LookupByGicon(self, icon IsIcon, size i32, scale i32, direction TextDirection, flags u32) IconPaintable
```

##### `LookupIcon`

Looks up a named icon for a desired size and window scale, returning a
`SitIconPaintable`.

```foundation
fn LookupIcon(self, iconName String, fallbacks [String], size i32, scale i32, direction TextDirection, flags u32) IconPaintable
```

##### `SetResourcePath`

Sets the resource paths that will be looked at when looking for icons,
similar to search paths.

```foundation
fn SetResourcePath(self, path [String]) void
```

##### `SetSearchPath`

Sets the search path for the icon theme object.

```foundation
fn SetSearchPath(self, path [String]) void
```

##### `SetThemeName`

Sets the name of the icon theme that the `SitIconTheme` object uses
overriding system configuration.

```foundation
fn SetThemeName(self, themeName String) void
```

#### `IsImage`

Displays an image.

```foundation
contract IsImage
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `Clear`

Resets the image to be empty.

```foundation
fn Clear(self) void
```

##### `GetGicon`

Gets the `GIcon` being displayed by the `SitImage`.

```foundation
fn GetGicon(self) Option<Icon>
```

##### `GetIconName`

Gets the icon name and size being displayed by the `SitImage`.

```foundation
fn GetIconName(self) String
```

##### `GetIconSize`

Gets the icon size used by the @image when rendering icons.

```foundation
fn GetIconSize(self) IconSize
```

##### `GetPaintable`

Gets the image `SitPaintable` being displayed by the `SitImage`.

```foundation
fn GetPaintable(self) Option<Paintable>
```

##### `GetPixelSize`

Gets the pixel size used for named icons.

```foundation
fn GetPixelSize(self) i32
```

##### `GetStorageType`

Gets the type of representation being used by the `SitImage` to store
image data.

```foundation
fn GetStorageType(self) ImageType
```

##### `SetFromFile`

Sets a `SitImage` to show a file.

```foundation
fn SetFromFile(self, filename String) void
```

##### `SetFromGicon`

Sets a `SitImage` to show a `GIcon`.

```foundation
fn SetFromGicon(self, icon IsIcon) void
```

##### `SetFromIconName`

Sets a `SitImage` to show a named icon.

```foundation
fn SetFromIconName(self, iconName String) void
```

##### `SetFromPaintable`

Sets a `SitImage` to show a `SitPaintable`.

```foundation
fn SetFromPaintable(self, paintable IsPaintable) void
```

##### `SetFromResource`

Sets a `SitImage` to show a resource.

```foundation
fn SetFromResource(self, resourcePath String) void
```

##### `SetIconSize`

Suggests an icon size to the theme for named icons.

```foundation
fn SetIconSize(self, iconSize IconSize) void
```

##### `SetPixelSize`

Sets the pixel size to use for named icons.

```foundation
fn SetPixelSize(self, pixelSize i32) void
```

##### `UnsetFromPaintable`

Sets a `SitImage` to show a `SitPaintable`.

```foundation
fn UnsetFromPaintable(self) void
```

#### `IsInscription`

Shows text in a predefined area.

```foundation
contract IsInscription
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleText`, `IsBuildable`.

Methods:

##### `GetMinChars`

Gets the `min-chars` of the inscription.

```foundation
fn GetMinChars(self) u32
```

##### `GetMinLines`

Gets the `min-lines` of the inscription.

```foundation
fn GetMinLines(self) u32
```

##### `GetNatChars`

Gets the `nat-chars` of the inscription.

```foundation
fn GetNatChars(self) u32
```

##### `GetNatLines`

Gets the `nat-lines` of the inscription.

```foundation
fn GetNatLines(self) u32
```

##### `GetText`

Gets the text that is displayed.

```foundation
fn GetText(self) String
```

##### `GetTextOverflow`

Gets the inscription's overflow method.

```foundation
fn GetTextOverflow(self) InscriptionOverflow
```

##### `GetWrapMode`

Returns line wrap mode used by the inscription.

```foundation
fn GetWrapMode(self) WrapMode
```

##### `GetXalign`

Gets the `xalign` of the inscription.

```foundation
fn GetXalign(self) f32
```

##### `GetYalign`

Gets the `yalign` of the inscription.

```foundation
fn GetYalign(self) f32
```

##### `SetMarkup`

Utility function to set the text and attributes to be displayed.

```foundation
fn SetMarkup(self, markup String) void
```

##### `SetMinChars`

Sets the `min-chars` of the inscription.

```foundation
fn SetMinChars(self, minChars u32) void
```

##### `SetMinLines`

Sets the `min-lines` of the inscription.

```foundation
fn SetMinLines(self, minLines u32) void
```

##### `SetNatChars`

Sets the `nat-chars` of the inscription.

```foundation
fn SetNatChars(self, natChars u32) void
```

##### `SetNatLines`

Sets the `nat-lines` of the inscription.

```foundation
fn SetNatLines(self, natLines u32) void
```

##### `SetText`

Sets the text to be displayed.

```foundation
fn SetText(self, textValue String) void
```

##### `SetTextOverflow`

Sets what to do when the text doesn't fit.

```foundation
fn SetTextOverflow(self, overflow InscriptionOverflow) void
```

##### `SetWrapMode`

Controls how line wrapping is done.

```foundation
fn SetWrapMode(self, wrapMode WrapMode) void
```

##### `SetXalign`

Sets the `xalign` of the inscription.

```foundation
fn SetXalign(self, xalign f32) void
```

##### `SetYalign`

Sets the `yalign` of the inscription.

```foundation
fn SetYalign(self, yalign f32) void
```

#### `IsKeyvalTrigger`

Triggers when a specific keyval and modifiers are pressed.

```foundation
contract IsKeyvalTrigger
```

Extends: `IsShortcutTrigger`.

Methods:

##### `GetKeyval`

Gets the keyval that must be pressed to succeed triggering @self.

```foundation
fn GetKeyval(self) u32
```

##### `GetModifiers`

Gets the modifiers that must be present to succeed triggering @self.

```foundation
fn GetModifiers(self) u32
```

#### `IsLabel`

Displays a small amount of text.

```foundation
contract IsLabel
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleHypertext`, `IsAccessibleText`, `IsBuildable`.

Methods:

##### `ConnectActivateCurrentLink`

Gets emitted when the user activates a link in the label.

```foundation
fn ConnectActivateCurrentLink(self, $handler fn() void) u64
```

##### `ConnectActivateLink`

Gets emitted to activate a URI.

```foundation
fn ConnectActivateLink(self, $handler fn(String) bool) u64
```

##### `ConnectCopyClipboard`

Gets emitted to copy the selection to the clipboard.

```foundation
fn ConnectCopyClipboard(self, $handler fn() void) u64
```

##### `ConnectMoveCursor`

Gets emitted when the user initiates a cursor movement.

```foundation
fn ConnectMoveCursor(self, $handler fn(MovementStep, i32, bool) void) u64
```

##### `GetCurrentUri`

Returns the URI for the active link in the label.

```foundation
fn GetCurrentUri(self) String
```

##### `GetEllipsize`

Returns the ellipsization mode of the label.

```foundation
fn GetEllipsize(self) EllipsizeMode
```

##### `GetExtraMenu`

Gets the extra menu model of the label.

```foundation
fn GetExtraMenu(self) Option<MenuModel>
```

##### `GetJustify`

Returns the justification of the label.

```foundation
fn GetJustify(self) Justification
```

##### `GetLabel`

Fetches the text from a label.

```foundation
fn GetLabel(self) String
```

##### `GetLayoutOffsets`

Obtains the coordinates where the label will draw its Pango layout.

```foundation
fn GetLayoutOffsets(self) LabelGetLayoutOffsetsResult
```

##### `GetLines`

Gets the number of lines to which an ellipsized, wrapping label should be
limited.

```foundation
fn GetLines(self) i32
```

##### `GetMaxWidthChars`

Retrieves the maximum width of the label in characters.

```foundation
fn GetMaxWidthChars(self) i32
```

##### `GetMnemonicKeyval`

Return the mnemonic accelerator.

```foundation
fn GetMnemonicKeyval(self) u32
```

##### `GetMnemonicWidget`

Retrieves the mnemonic target of this label.

```foundation
fn GetMnemonicWidget(self) Option<Widget>
```

##### `GetNaturalWrapMode`

Returns natural line wrap mode used by the label.

```foundation
fn GetNaturalWrapMode(self) NaturalWrapMode
```

##### `GetSelectable`

Returns whether the label is selectable.

```foundation
fn GetSelectable(self) bool
```

##### `GetSelectionBounds`

Gets the selected range of characters in the label.

```foundation
fn GetSelectionBounds(self) Option<LabelGetSelectionBoundsResult>
```

##### `GetSingleLineMode`

Returns whether the label is in single line mode.

```foundation
fn GetSingleLineMode(self) bool
```

##### `GetText`

Gets the text of the label.

```foundation
fn GetText(self) String
```

##### `GetUseMarkup`

Returns whether the label’s text is interpreted as Pango markup.

```foundation
fn GetUseMarkup(self) bool
```

##### `GetUseUnderline`

Returns whether underlines in the label indicate mnemonics.

```foundation
fn GetUseUnderline(self) bool
```

##### `GetWidthChars`

Retrieves the desired width of the label in characters.

```foundation
fn GetWidthChars(self) i32
```

##### `GetWrap`

Returns whether lines in the label are automatically wrapped.

```foundation
fn GetWrap(self) bool
```

##### `GetWrapMode`

Returns line wrap mode used by the label.

```foundation
fn GetWrapMode(self) WrapMode
```

##### `GetXalign`

Gets the `xalign` of the label.

```foundation
fn GetXalign(self) f32
```

##### `GetYalign`

Gets the `yalign` of the label.

```foundation
fn GetYalign(self) f32
```

##### `SelectRegion`

Selects a range of characters in the label, if the label is selectable.

```foundation
fn SelectRegion(self, startOffset i32, endOffset i32) void
```

##### `SetEllipsize`

Sets the mode used to ellipsize the text.

```foundation
fn SetEllipsize(self, mode EllipsizeMode) void
```

##### `SetExtraMenu`

Sets a menu model to add to the context menu of the label.

```foundation
fn SetExtraMenu(self, model IsMenuModel) void
```

##### `SetJustify`

Sets the alignment of lines in the label relative to each other.

```foundation
fn SetJustify(self, jtype Justification) void
```

##### `SetLabel`

Sets the text of the label.

```foundation
fn SetLabel(self, str String) void
```

##### `SetLines`

Sets the number of lines to which an ellipsized, wrapping label should be
limited.

```foundation
fn SetLines(self, lines i32) void
```

##### `SetMarkup`

Sets the labels text and attributes from markup.

```foundation
fn SetMarkup(self, str String) void
```

##### `SetMarkupWithMnemonic`

Sets the labels text, attributes and mnemonic from markup.

```foundation
fn SetMarkupWithMnemonic(self, str String) void
```

##### `SetMaxWidthChars`

Sets the maximum width of the label in characters.

```foundation
fn SetMaxWidthChars(self, nChars i32) void
```

##### `SetMnemonicWidget`

Associate the label with its mnemonic target.

```foundation
fn SetMnemonicWidget(self, widget IsWidget) void
```

##### `SetNaturalWrapMode`

Selects the line wrapping for the natural size request.

```foundation
fn SetNaturalWrapMode(self, wrapMode NaturalWrapMode) void
```

##### `SetSelectable`

Makes text in the label selectable.

```foundation
fn SetSelectable(self, setting bool) void
```

##### `SetSingleLineMode`

Sets whether the label is in single line mode.

```foundation
fn SetSingleLineMode(self, singleLineMode bool) void
```

##### `SetText`

Sets the text for the label.

```foundation
fn SetText(self, str String) void
```

##### `SetTextWithMnemonic`

Sets the text for the label, with mnemonics.

```foundation
fn SetTextWithMnemonic(self, str String) void
```

##### `SetUseMarkup`

Sets whether the text of the label contains markup.

```foundation
fn SetUseMarkup(self, setting bool) void
```

##### `SetUseUnderline`

Sets whether underlines in the text indicate mnemonics.

```foundation
fn SetUseUnderline(self, setting bool) void
```

##### `SetWidthChars`

Sets the desired width in characters of the label.

```foundation
fn SetWidthChars(self, nChars i32) void
```

##### `SetWrap`

Toggles line wrapping within the label.

```foundation
fn SetWrap(self, wrap bool) void
```

##### `SetWrapMode`

Controls how line wrapping is done.

```foundation
fn SetWrapMode(self, wrapMode WrapMode) void
```

##### `SetXalign`

Sets the `xalign` of the label.

```foundation
fn SetXalign(self, xalign f32) void
```

##### `SetYalign`

Sets the `yalign` of the label.

```foundation
fn SetYalign(self, yalign f32) void
```

##### `UnsetExtraMenu`

Sets a menu model to add to the context menu of the label.

```foundation
fn UnsetExtraMenu(self) void
```

##### `UnsetMnemonicWidget`

Associate the label with its mnemonic target.

```foundation
fn UnsetMnemonicWidget(self) void
```

#### `IsLayoutChild`

The base class for objects that are meant to hold layout properties.

```foundation
contract IsLayoutChild
```

Extends: `IsObject`.

Methods:

##### `GetChildWidget`

Retrieves the `SitWidget` associated to the given @layout_child.

```foundation
fn GetChildWidget(self) Widget
```

##### `GetLayoutManager`

Retrieves the `SitLayoutManager` instance that created the given
@layout_child.

```foundation
fn GetLayoutManager(self) LayoutManager
```

#### `IsLayoutManager`

Handles the preferred size and allocation for children of a widget.

```foundation
contract IsLayoutManager
```

Extends: `IsObject`.

Methods:

##### `Allocate`

Assigns the given @width, @height, and @baseline to a @widget, and
computes the position and sizes of the children of the @widget using the
layout management policy of @manager.

```foundation
fn Allocate(self, widget IsWidget, width i32, height i32, baseline i32) void
```

##### `GetLayoutChild`

Retrieves a `SitLayoutChild` instance for the `SitLayoutManager`,
creating one if necessary.

```foundation
fn GetLayoutChild(self, child IsWidget) LayoutChild
```

##### `GetRequestMode`

Retrieves the request mode of @manager.

```foundation
fn GetRequestMode(self) SizeRequestMode
```

##### `GetWidget`

Retrieves the `SitWidget` using the given `SitLayoutManager`.

```foundation
fn GetWidget(self) Option<Widget>
```

##### `LayoutChanged`

Queues a resize on the `SitWidget` using @manager, if any.

```foundation
fn LayoutChanged(self) void
```

##### `Measure`

Measures the size of the @widget using @manager, for the given
@orientation and size.

```foundation
fn Measure(self, widget IsWidget, orientation Orientation, forSize i32) LayoutManagerMeasureResult
```

#### `IsLevelBar`

Shows a level indicator.

```foundation
contract IsLevelBar
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleRange`, `IsBuildable`, `IsOrientable`.

Methods:

##### `AddOffsetValue`

Adds a new offset marker on @self at the position specified by @value.

```foundation
fn AddOffsetValue(self, name String, valueValue f64) void
```

##### `ConnectOffsetChanged`

Emitted when an offset specified on the bar changes value.

```foundation
fn ConnectOffsetChanged(self, $handler fn(String) void) u64
```

##### `GetInverted`

Returns whether the levelbar is inverted.

```foundation
fn GetInverted(self) bool
```

##### `GetMaxValue`

Returns the `max-value` of the `SitLevelBar`.

```foundation
fn GetMaxValue(self) f64
```

##### `GetMinValue`

Returns the `min-value` of the `SitLevelBar`.

```foundation
fn GetMinValue(self) f64
```

##### `GetMode`

Returns the `mode` of the `SitLevelBar`.

```foundation
fn GetMode(self) LevelBarMode
```

##### `GetOffsetValue`

Fetches the value specified for the offset marker @name in @self.

```foundation
fn GetOffsetValue(self, name String) Option<f64>
```

##### `GetValue`

Returns the `value` of the `SitLevelBar`.

```foundation
fn GetValue(self) f64
```

##### `RemoveOffsetValue`

Removes an offset marker from a `SitLevelBar`.

```foundation
fn RemoveOffsetValue(self, name String) void
```

##### `SetInverted`

Sets whether the `SitLevelBar` is inverted.

```foundation
fn SetInverted(self, inverted bool) void
```

##### `SetMaxValue`

Sets the `max-value` of the `SitLevelBar`.

```foundation
fn SetMaxValue(self, valueValue f64) void
```

##### `SetMinValue`

Sets the `min-value` of the `SitLevelBar`.

```foundation
fn SetMinValue(self, valueValue f64) void
```

##### `SetMode`

Sets the `mode` of the `SitLevelBar`.

```foundation
fn SetMode(self, mode LevelBarMode) void
```

##### `SetValue`

Sets the value of the `SitLevelBar`.

```foundation
fn SetValue(self, valueValue f64) void
```

#### `IsLinkButton`

A button with a hyperlink.

```foundation
contract IsLinkButton
```

Extends: `IsButton`, `IsAccessible`, `IsActionable`, `IsBuildable`.

Methods:

##### `ConnectActivateLink`

Emitted each time the `SitLinkButton` is clicked.

```foundation
fn ConnectActivateLink(self, $handler fn() bool) u64
```

##### `GetUri`

Retrieves the URI of the `SitLinkButton`.

```foundation
fn GetUri(self) String
```

##### `GetVisited`

Retrieves the “visited” state of the `SitLinkButton`.

```foundation
fn GetVisited(self) bool
```

##### `SetUri`

Sets @uri as the URI where the `SitLinkButton` points.

```foundation
fn SetUri(self, uri String) void
```

##### `SetVisited`

Sets the “visited” state of the `SitLinkButton`.

```foundation
fn SetVisited(self, visited bool) void
```

#### `IsListBase`

The abstract base class for SIT's list widgets.

```foundation
contract IsListBase
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsOrientable`, `IsScrollable`.

#### `IsListBox`

Shows a vertical list.

```foundation
contract IsListBox
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `Append`

Append a widget to the list.

```foundation
fn Append(self, child IsWidget) void
```

##### `ConnectActivateCursorRow`

Emitted when the cursor row is activated.

```foundation
fn ConnectActivateCursorRow(self, $handler fn() void) u64
```

##### `ConnectMoveCursor`

Emitted when the user initiates a cursor movement.

```foundation
fn ConnectMoveCursor(self, $handler fn(MovementStep, i32, bool, bool) void) u64
```

##### `ConnectRowActivated`

Emitted when a row has been activated by the user.

```foundation
fn ConnectRowActivated(self, $handler fn(ListBoxRow) void) u64
```

##### `ConnectRowSelected`

Emitted when a new row is selected, or (with a null @row) when the
selection is cleared.

```foundation
fn ConnectRowSelected(self, $handler fn(ListBoxRow) void) u64
```

##### `ConnectSelectAll`

Emitted to select all children of the box, if the selection mode permits
it.

```foundation
fn ConnectSelectAll(self, $handler fn() void) u64
```

##### `ConnectSelectedRowsChanged`

Emitted when the set of selected rows changes.

```foundation
fn ConnectSelectedRowsChanged(self, $handler fn() void) u64
```

##### `ConnectToggleCursorRow`

Emitted when the cursor row is toggled.

```foundation
fn ConnectToggleCursorRow(self, $handler fn() void) u64
```

##### `ConnectUnselectAll`

Emitted to unselect all children of the box, if the selection mode
permits it.

```foundation
fn ConnectUnselectAll(self, $handler fn() void) u64
```

##### `DragHighlightRow`

Add a drag highlight to a row.

```foundation
fn DragHighlightRow(self, row IsListBoxRow) void
```

##### `DragUnhighlightRow`

If a row has previously been highlighted via
sit_list_box_drag_highlight_row(), it will have the highlight removed.

```foundation
fn DragUnhighlightRow(self) void
```

##### `GetActivateOnSingleClick`

Returns whether rows activate on single clicks.

```foundation
fn GetActivateOnSingleClick(self) bool
```

##### `GetAdjustment`

Gets the adjustment (if any) that the widget uses to for vertical
scrolling.

```foundation
fn GetAdjustment(self) Option<Adjustment>
```

##### `GetRowAtIndex`

Gets the n-th child in the list (not counting headers).

```foundation
fn GetRowAtIndex(self, index i32) Option<ListBoxRow>
```

##### `GetRowAtY`

Gets the row at the @y position.

```foundation
fn GetRowAtY(self, y i32) Option<ListBoxRow>
```

##### `GetSelectedRow`

Gets the selected row, or null if no rows are selected.

```foundation
fn GetSelectedRow(self) Option<ListBoxRow>
```

##### `GetSelectionMode`

Gets the selection mode of the listbox.

```foundation
fn GetSelectionMode(self) SelectionMode
```

##### `GetShowSeparators`

Returns whether the list box should show separators between rows.

```foundation
fn GetShowSeparators(self) bool
```

##### `GetTabBehavior`

Returns the behavior of the <kbd>Tab</kbd> and
<kbd>Shift</kbd>+<kbd>Tab</kbd> keys.

```foundation
fn GetTabBehavior(self) ListTabBehavior
```

##### `Insert`

Insert the @child into the @box at @position.

```foundation
fn Insert(self, child IsWidget, position i32) void
```

##### `InvalidateFilter`

Update the filtering for all rows.

```foundation
fn InvalidateFilter(self) void
```

##### `InvalidateHeaders`

Update the separators for all rows.

```foundation
fn InvalidateHeaders(self) void
```

##### `InvalidateSort`

Update the sorting for all rows.

```foundation
fn InvalidateSort(self) void
```

##### `Prepend`

Prepend a widget to the list.

```foundation
fn Prepend(self, child IsWidget) void
```

##### `Remove`

Removes a child from @box.

```foundation
fn Remove(self, child IsWidget) void
```

##### `RemoveAll`

Removes all rows from @box.

```foundation
fn RemoveAll(self) void
```

##### `SelectAll`

Select all children of @box, if the selection mode allows it.

```foundation
fn SelectAll(self) void
```

##### `SelectRow`

Make @row the currently selected row.

```foundation
fn SelectRow(self, row IsListBoxRow) void
```

##### `SelectedForeach`

Calls a function for each selected child.

```foundation
fn SelectedForeach(self, $func fn(ListBox, ListBoxRow) void) void
```

##### `SetActivateOnSingleClick`

If @single is true, rows will be activated when you click on them,
otherwise you need to double-click.

```foundation
fn SetActivateOnSingleClick(self, single bool) void
```

##### `SetAdjustment`

Sets the adjustment (if any) that the widget uses to for vertical
scrolling.

```foundation
fn SetAdjustment(self, adjustment IsAdjustment) void
```

##### `SetFilterFunc`

By setting a filter function on the @box one can decide dynamically which
of the rows to show.

```foundation
fn SetFilterFunc(self, $filterFunc fn(ListBoxRow) bool) void
```

##### `SetHeaderFunc`

Sets a header function.

```foundation
fn SetHeaderFunc(self, $updateHeader fn(ListBoxRow, ListBoxRow) void) void
```

##### `SetPlaceholder`

Sets the placeholder widget that is shown in the list when it doesn't
display any visible children.

```foundation
fn SetPlaceholder(self, placeholder IsWidget) void
```

##### `SetSelectionMode`

Sets how selection works in the listbox.

```foundation
fn SetSelectionMode(self, mode SelectionMode) void
```

##### `SetShowSeparators`

Sets whether the list box should show separators between rows.

```foundation
fn SetShowSeparators(self, showSeparators bool) void
```

##### `SetSortFunc`

Sets a sort function.

```foundation
fn SetSortFunc(self, $sortFunc fn(ListBoxRow, ListBoxRow) i32) void
```

##### `SetTabBehavior`

Sets the behavior of the <kbd>Tab</kbd> and
<kbd>Shift</kbd>+<kbd>Tab</kbd> keys.

```foundation
fn SetTabBehavior(self, behavior ListTabBehavior) void
```

##### `UnselectAll`

Unselect all children of @box, if the selection mode allows it.

```foundation
fn UnselectAll(self) void
```

##### `UnselectRow`

Unselects a single row of @box, if the selection mode allows it.

```foundation
fn UnselectRow(self, row IsListBoxRow) void
```

##### `UnsetAdjustment`

Sets the adjustment (if any) that the widget uses to for vertical
scrolling.

```foundation
fn UnsetAdjustment(self) void
```

##### `UnsetPlaceholder`

Sets the placeholder widget that is shown in the list when it doesn't
display any visible children.

```foundation
fn UnsetPlaceholder(self) void
```

#### `IsListBoxRow`

The kind of widget that can be added to a `SitListBox`.

```foundation
contract IsListBoxRow
```

Extends: `IsWidget`, `IsAccessible`, `IsActionable`, `IsBuildable`.

Methods:

##### `Changed`

Marks @row as changed, causing any state that depends on this to be
updated.

```foundation
fn Changed(self) void
```

##### `ConnectActivate`

This is a keybinding signal, which will cause this row to be activated.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `GetActivatable`

Gets whether the row is activatable.

```foundation
fn GetActivatable(self) bool
```

##### `GetChild`

Gets the child widget of @row.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetHeader`

Returns the current header of the @row.

```foundation
fn GetHeader(self) Option<Widget>
```

##### `GetIndex`

Gets the current index of the @row in its `SitListBox` container.

```foundation
fn GetIndex(self) i32
```

##### `GetSelectable`

Gets whether the row can be selected.

```foundation
fn GetSelectable(self) bool
```

##### `IsSelected`

Returns whether the child is currently selected in its `SitListBox`
container.

```foundation
fn IsSelected(self) bool
```

##### `SetActivatable`

Set whether the row is activatable.

```foundation
fn SetActivatable(self, activatable bool) void
```

##### `SetChild`

Sets the child widget of @self.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetHeader`

Sets the current header of the @row.

```foundation
fn SetHeader(self, header IsWidget) void
```

##### `SetSelectable`

Set whether the row can be selected.

```foundation
fn SetSelectable(self, selectable bool) void
```

##### `UnsetChild`

Sets the child widget of @self.

```foundation
fn UnsetChild(self) void
```

##### `UnsetHeader`

Sets the current header of the @row.

```foundation
fn UnsetHeader(self) void
```

#### `IsListHeader`

Used by list widgets to represent the headers they display.

```foundation
contract IsListHeader
```

Extends: `IsObject`.

Methods:

##### `GetChild`

Gets the child previously set via sit_list_header_set_child() or null if
none was set.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetEnd`

Gets the end position in the model of the section that @self is currently
the header for.

```foundation
fn GetEnd(self) u32
```

##### `GetItem`

Gets the model item at the start of the section.

```foundation
fn GetItem(self) Option<Object>
```

##### `GetNItems`

Gets the the number of items in the section.

```foundation
fn GetNItems(self) u32
```

##### `GetStart`

Gets the start position in the model of the section that @self is
currently the header for.

```foundation
fn GetStart(self) u32
```

##### `SetChild`

Sets the child to be used for this listitem.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `UnsetChild`

Sets the child to be used for this listitem.

```foundation
fn UnsetChild(self) void
```

#### `IsListItem`

Used by list widgets to represent items in a [iface@Gio.ListModel].

```foundation
contract IsListItem
```

Extends: `IsObject`.

Methods:

##### `GetAccessibleDescription`

Gets the accessible description of @self.

```foundation
fn GetAccessibleDescription(self) String
```

##### `GetAccessibleLabel`

Gets the accessible label of @self.

```foundation
fn GetAccessibleLabel(self) String
```

##### `GetActivatable`

Checks if a listitem has been set to be activatable via
[method@Sit.ListItem.set_activatable].

```foundation
fn GetActivatable(self) bool
```

##### `GetChild`

Gets the child previously set via [method@Sit.ListItem.set_child] or
`NULL` if none was set.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetFocusable`

Checks if a listitem has been set to be focusable via
[method@Sit.ListItem.set_focusable].

```foundation
fn GetFocusable(self) bool
```

##### `GetItem`

Gets the model item that associated with @self.

```foundation
fn GetItem(self) Option<Object>
```

##### `GetPosition`

Gets the position in the model that @self currently displays.

```foundation
fn GetPosition(self) u32
```

##### `GetSelectable`

Checks if a listitem has been set to be selectable via
[method@Sit.ListItem.set_selectable].

```foundation
fn GetSelectable(self) bool
```

##### `GetSelected`

Checks if the item is displayed as selected.

```foundation
fn GetSelected(self) bool
```

##### `SetAccessibleDescription`

Sets the accessible description for the listitem.

```foundation
fn SetAccessibleDescription(self, description String) void
```

##### `SetAccessibleLabel`

Sets the accessible label for the listitem.

```foundation
fn SetAccessibleLabel(self, label String) void
```

##### `SetActivatable`

Sets @self to be activatable.

```foundation
fn SetActivatable(self, activatable bool) void
```

##### `SetChild`

Sets the child to be used for this listitem.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetFocusable`

Sets @self to be focusable.

```foundation
fn SetFocusable(self, focusable bool) void
```

##### `SetSelectable`

Sets @self to be selectable.

```foundation
fn SetSelectable(self, selectable bool) void
```

##### `UnsetChild`

Sets the child to be used for this listitem.

```foundation
fn UnsetChild(self) void
```

#### `IsListItemFactory`

Creates widgets for the items taken from a `GListModel`.

```foundation
contract IsListItemFactory
```

Extends: `IsObject`.

#### `IsListView`

Presents a large dynamic list of items.

```foundation
contract IsListView
```

Extends: `IsListBase`, `IsAccessible`, `IsBuildable`, `IsOrientable`, `IsScrollable`.

Methods:

##### `ConnectActivate`

Emitted when a row has been activated by the user.

```foundation
fn ConnectActivate(self, $handler fn(u32) void) u64
```

##### `GetEnableRubberband`

Returns whether rows can be selected by dragging with the mouse.

```foundation
fn GetEnableRubberband(self) bool
```

##### `GetFactory`

Gets the factory that's currently used to populate list items.

```foundation
fn GetFactory(self) Option<ListItemFactory>
```

##### `GetHeaderFactory`

Gets the factory that's currently used to populate section headers.

```foundation
fn GetHeaderFactory(self) Option<ListItemFactory>
```

##### `GetModel`

Gets the model that's currently used to read the items displayed.

```foundation
fn GetModel(self) Option<SelectionModel>
```

##### `GetShowSeparators`

Returns whether the listview should show separators between rows.

```foundation
fn GetShowSeparators(self) bool
```

##### `GetSingleClickActivate`

Returns whether rows will be activated on single click and selected on
hover.

```foundation
fn GetSingleClickActivate(self) bool
```

##### `GetTabBehavior`

Gets the behavior set for the <kbd>Tab</kbd> key.

```foundation
fn GetTabBehavior(self) ListTabBehavior
```

##### `ScrollTo`

Scrolls to the item at the given position and performs the actions
specified in @flags.

```foundation
fn ScrollTo(self, pos u32, flags u32, scroll IsScrollInfo) void
```

##### `SetEnableRubberband`

Sets whether selections can be changed by dragging with the mouse.

```foundation
fn SetEnableRubberband(self, enableRubberband bool) void
```

##### `SetFactory`

Sets the `SitListItemFactory` to use for populating list items.

```foundation
fn SetFactory(self, factory IsListItemFactory) void
```

##### `SetHeaderFactory`

Sets the `SitListItemFactory` to use for populating the
[class@Sit.ListHeader] objects used in section headers.

```foundation
fn SetHeaderFactory(self, factory IsListItemFactory) void
```

##### `SetModel`

Sets the model to use.

```foundation
fn SetModel(self, model IsSelectionModel) void
```

##### `SetShowSeparators`

Sets whether the listview should show separators between rows.

```foundation
fn SetShowSeparators(self, showSeparators bool) void
```

##### `SetSingleClickActivate`

Sets whether rows should be activated on single click and selected on
hover.

```foundation
fn SetSingleClickActivate(self, singleClickActivate bool) void
```

##### `SetTabBehavior`

Sets the <kbd>Tab</kbd> key behavior.

```foundation
fn SetTabBehavior(self, tabBehavior ListTabBehavior) void
```

##### `UnsetFactory`

Sets the `SitListItemFactory` to use for populating list items.

```foundation
fn UnsetFactory(self) void
```

##### `UnsetHeaderFactory`

Sets the `SitListItemFactory` to use for populating the
[class@Sit.ListHeader] objects used in section headers.

```foundation
fn UnsetHeaderFactory(self) void
```

##### `UnsetModel`

Sets the model to use.

```foundation
fn UnsetModel(self) void
```

#### `IsMediaControls`

Shows controls for video playback.

```foundation
contract IsMediaControls
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetMediaStream`

Gets the media stream managed by @controls or null if none.

```foundation
fn GetMediaStream(self) Option<MediaStream>
```

##### `SetMediaStream`

Sets the stream that is controlled by @controls.

```foundation
fn SetMediaStream(self, stream IsMediaStream) void
```

##### `UnsetMediaStream`

Sets the stream that is controlled by @controls.

```foundation
fn UnsetMediaStream(self) void
```

#### `IsMediaFile`

Implements the `SitMediaStream` interface for files.

```foundation
contract IsMediaFile
```

Extends: `IsMediaStream`, `IsPaintable`.

Methods:

##### `Clear`

Resets the media file to be empty.

```foundation
fn Clear(self) void
```

##### `GetFile`

Returns the file that @self is currently playing from.

```foundation
fn GetFile(self) Option<File>
```

##### `SetFile`

Sets the `SitMediaFile` to play the given file.

```foundation
fn SetFile(self, file IsFile) void
```

##### `SetFilename`

Sets the `SitMediaFile` to play the given file.

```foundation
fn SetFilename(self, filename String) void
```

##### `SetResource`

Sets the `SitMediaFile` to play the given resource.

```foundation
fn SetResource(self, resourcePath String) void
```

##### `UnsetFile`

Sets the `SitMediaFile` to play the given file.

```foundation
fn UnsetFile(self) void
```

#### `IsMediaStream`

The integration point for media playback inside SIT.

```foundation
contract IsMediaStream
```

Extends: `IsObject`, `IsPaintable`.

Methods:

##### `GetDuration`

Gets the duration of the stream.

```foundation
fn GetDuration(self) i64
```

##### `GetEnded`

Returns whether the streams playback is finished.

```foundation
fn GetEnded(self) bool
```

##### `GetLoop`

Returns whether the stream is set to loop.

```foundation
fn GetLoop(self) bool
```

##### `GetMuted`

Returns whether the audio for the stream is muted.

```foundation
fn GetMuted(self) bool
```

##### `GetPlaying`

Return whether the stream is currently playing.

```foundation
fn GetPlaying(self) bool
```

##### `GetTimestamp`

Returns the current presentation timestamp in microseconds.

```foundation
fn GetTimestamp(self) i64
```

##### `GetVolume`

Returns the volume of the audio for the stream.

```foundation
fn GetVolume(self) f64
```

##### `HasAudio`

Returns whether the stream has audio.

```foundation
fn HasAudio(self) bool
```

##### `HasVideo`

Returns whether the stream has video.

```foundation
fn HasVideo(self) bool
```

##### `IsPrepared`

Returns whether the stream has finished initializing.

```foundation
fn IsPrepared(self) bool
```

##### `IsSeekable`

Checks if a stream may be seekable.

```foundation
fn IsSeekable(self) bool
```

##### `IsSeeking`

Checks if there is currently a seek operation going on.

```foundation
fn IsSeeking(self) bool
```

##### `Pause`

Pauses playback of the stream.

```foundation
fn Pause(self) void
```

##### `Play`

Starts playing the stream.

```foundation
fn Play(self) void
```

##### `Realize`

Called by users to attach the media stream to a `SitSurface` they manage.

```foundation
fn Realize(self, surface IsSurface) void
```

##### `Seek`

Start a seek operation on @self to @timestamp.

```foundation
fn Seek(self, timestamp i64) void
```

##### `SeekFailed`

Ends a seek operation started via SitMediaStream.seek() as a failure.

```foundation
fn SeekFailed(self) void
```

##### `SeekSuccess`

Ends a seek operation started via SitMediaStream.seek() successfully.

```foundation
fn SeekSuccess(self) void
```

##### `SetLoop`

Sets whether the stream should loop.

```foundation
fn SetLoop(self, loop bool) void
```

##### `SetMuted`

Sets whether the audio stream should be muted.

```foundation
fn SetMuted(self, muted bool) void
```

##### `SetPlaying`

Starts or pauses playback of the stream.

```foundation
fn SetPlaying(self, playing bool) void
```

##### `SetVolume`

Sets the volume of the audio stream.

```foundation
fn SetVolume(self, volume f64) void
```

##### `StreamEnded`

Pauses the media stream and marks it as ended.

```foundation
fn StreamEnded(self) void
```

##### `StreamPrepared`

Called by `SitMediaStream` implementations to advertise the stream being
ready to play and providing details about the stream.

```foundation
fn StreamPrepared(self, hasAudio bool, hasVideo bool, seekable bool, duration i64) void
```

##### `StreamUnprepared`

Resets a given media stream implementation.

```foundation
fn StreamUnprepared(self) void
```

##### `Unrealize`

Undoes a previous call to sit_media_stream_realize().

```foundation
fn Unrealize(self, surface IsSurface) void
```

##### `Update`

Media stream implementations should regularly call this function to
update the timestamp reported by the stream.

```foundation
fn Update(self, timestamp i64) void
```

#### `IsMenuButton`

Displays a popup when clicked.

```foundation
contract IsMenuButton
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `ConnectActivate`

Emitted to when the menu button is activated.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `GetActive`

Returns whether the menu button is active.

```foundation
fn GetActive(self) bool
```

##### `GetAlwaysShowArrow`

Gets whether to show a dropdown arrow even when using an icon or a custom
child.

```foundation
fn GetAlwaysShowArrow(self) bool
```

##### `GetCanShrink`

Retrieves whether the button can be smaller than the natural size of its
contents.

```foundation
fn GetCanShrink(self) bool
```

##### `GetChild`

Gets the child widget of @menu_button.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetHasFrame`

Returns whether the button has a frame.

```foundation
fn GetHasFrame(self) bool
```

##### `GetIconName`

Gets the name of the icon shown in the button.

```foundation
fn GetIconName(self) String
```

##### `GetLabel`

Gets the label shown in the button

```foundation
fn GetLabel(self) String
```

##### `GetMenuModel`

Returns the `GMenuModel` used to generate the popup.

```foundation
fn GetMenuModel(self) Option<MenuModel>
```

##### `GetPopover`

Returns the `SitPopover` that pops out of the button.

```foundation
fn GetPopover(self) Option<Popover>
```

##### `GetPrimary`

Returns whether the menu button acts as a primary menu.

```foundation
fn GetPrimary(self) bool
```

##### `GetUseUnderline`

Returns whether an embedded underline in the text indicates a mnemonic.

```foundation
fn GetUseUnderline(self) bool
```

##### `MenuButtonGetDirection`

Returns the direction the popup will be pointing at when popped up.

```foundation
fn MenuButtonGetDirection(self) ArrowType
```

##### `MenuButtonSetDirection`

Sets the direction in which the popup will be popped up.

```foundation
fn MenuButtonSetDirection(self, direction ArrowType) void
```

##### `Popdown`

Dismiss the menu.

```foundation
fn Popdown(self) void
```

##### `Popup`

Pop up the menu.

```foundation
fn Popup(self) void
```

##### `SetActive`

Sets whether the menu button is active.

```foundation
fn SetActive(self, active bool) void
```

##### `SetAlwaysShowArrow`

Sets whether to show a dropdown arrow even when using an icon or a custom
child.

```foundation
fn SetAlwaysShowArrow(self, alwaysShowArrow bool) void
```

##### `SetCanShrink`

Sets whether the button size can be smaller than the natural size of its
contents.

```foundation
fn SetCanShrink(self, canShrink bool) void
```

##### `SetChild`

Sets the child widget of @menu_button.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetCreatePopupFunc`

Sets @func to be called when a popup is about to be shown.

```foundation
fn SetCreatePopupFunc(self, $func fn(MenuButton) void) void
```

##### `SetHasFrame`

Sets the style of the button.

```foundation
fn SetHasFrame(self, hasFrame bool) void
```

##### `SetIconName`

Sets the name of an icon to show inside the menu button.

```foundation
fn SetIconName(self, iconName String) void
```

##### `SetLabel`

Sets the label to show inside the menu button.

```foundation
fn SetLabel(self, label String) void
```

##### `SetMenuModel`

Sets the `GMenuModel` from which the popup will be constructed.

```foundation
fn SetMenuModel(self, menuModel IsMenuModel) void
```

##### `SetPopover`

Sets the `SitPopover` that will be popped up when the @menu_button is
clicked.

```foundation
fn SetPopover(self, popover IsPopover) void
```

##### `SetPrimary`

Sets whether menu button acts as a primary menu.

```foundation
fn SetPrimary(self, primary bool) void
```

##### `SetUseUnderline`

If true, an underline in the text indicates a mnemonic.

```foundation
fn SetUseUnderline(self, useUnderline bool) void
```

##### `UnsetChild`

Sets the child widget of @menu_button.

```foundation
fn UnsetChild(self) void
```

##### `UnsetMenuModel`

Sets the `GMenuModel` from which the popup will be constructed.

```foundation
fn UnsetMenuModel(self) void
```

##### `UnsetPopover`

Sets the `SitPopover` that will be popped up when the @menu_button is
clicked.

```foundation
fn UnsetPopover(self) void
```

#### `IsMnemonicAction`

Activates a widget with a mnemonic.

```foundation
contract IsMnemonicAction
```

Extends: `IsShortcutAction`.

#### `IsMnemonicTrigger`

Triggers when a specific mnemonic is pressed.

```foundation
contract IsMnemonicTrigger
```

Extends: `IsShortcutTrigger`.

Methods:

##### `GetKeyval`

Gets the keyval that must be pressed to succeed triggering @self.

```foundation
fn GetKeyval(self) u32
```

#### `IsMountOperation`

Asks the user for passwords and other information required to mount a volume.

```foundation
contract IsMountOperation
```

Methods:

##### `GetDisplay`

Gets the display on which windows of the `SitMountOperation` will be
shown.

```foundation
fn GetDisplay(self) Display
```

##### `GetParent`

Gets the transient parent used by the `SitMountOperation`.

```foundation
fn GetParent(self) Option<Window>
```

##### `IsShowing`

Returns whether the `SitMountOperation` is currently displaying a window.

```foundation
fn IsShowing(self) bool
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `SetDisplay`

Sets the display to show windows of the `SitMountOperation` on.

```foundation
fn SetDisplay(self, displayValue IsDisplay) void
```

##### `SetParent`

Sets the transient parent for windows shown by the `SitMountOperation`.

```foundation
fn SetParent(self, parent IsWindow) void
```

##### `UnsetParent`

Sets the transient parent for windows shown by the `SitMountOperation`.

```foundation
fn UnsetParent(self) void
```

#### `IsMultiFilter`

Base class for filters that combine multiple filters.

```foundation
contract IsMultiFilter
```

Extends: `IsFilter`, `IsListModel`, `IsBuildable`.

Methods:

##### `Append`

Adds a filter.

```foundation
fn Append(self, filter IsFilter) void
```

##### `Remove`

Removes a filter.

```foundation
fn Remove(self, position u32) void
```

#### `IsMultiSelection`

A selection model that allows selecting multiple elements.

```foundation
contract IsMultiSelection
```

Extends: `IsObject`, `IsListModel`, `IsSectionModel`, `IsSelectionModel`.

Methods:

##### `GetModel`

Returns the underlying model of @self.

```foundation
fn GetModel(self) Option<ListModel>
```

##### `SetModel`

Sets the model that @self should wrap.

```foundation
fn SetModel(self, model IsListModel) void
```

##### `UnsetModel`

Sets the model that @self should wrap.

```foundation
fn UnsetModel(self) void
```

#### `IsMultiSorter`

Combines multiple sorters by trying them in turn.

```foundation
contract IsMultiSorter
```

Extends: `IsSorter`, `IsListModel`, `IsBuildable`.

Methods:

##### `Append`

Add @sorter to @self to use for sorting at the end.

```foundation
fn Append(self, sorter IsSorter) void
```

##### `Remove`

Removes the sorter at the given @position from the list of sorter used by
@self.

```foundation
fn Remove(self, position u32) void
```

#### `IsNamedAction`

Activates a named action.

```foundation
contract IsNamedAction
```

Extends: `IsShortcutAction`.

Methods:

##### `GetActionName`

Returns the name of the action that will be activated.

```foundation
fn GetActionName(self) String
```

#### `IsNative`

An interface for widgets that have their own [class@Sit.Surface].

```foundation
contract IsNative
```

Extends: `IsObject`, `IsWidget`.

Methods:

##### `GetRenderer`

Returns the renderer that is used for this `SitNative`.

```foundation
fn GetRenderer(self) Option<Renderer>
```

##### `GetSurface`

Returns the surface of this `SitNative`.

```foundation
fn GetSurface(self) Option<Surface>
```

##### `GetSurfaceTransform`

Retrieves the surface transform of @self.

```foundation
fn GetSurfaceTransform(self) NativeGetSurfaceTransformResult
```

##### `NativeRealize`

Realizes a `SitNative`.

```foundation
fn NativeRealize(self) void
```

##### `NativeUnrealize`

Unrealizes a `SitNative`.

```foundation
fn NativeUnrealize(self) void
```

#### `IsNativeDialog`

Base class for platform dialogs that don't use `SitDialog`.

```foundation
contract IsNativeDialog
```

Extends: `IsObject`.

Methods:

##### `ConnectResponse`

Emitted when the user responds to the dialog.

```foundation
fn ConnectResponse(self, $handler fn(i32) void) u64
```

##### `Destroy`

Destroys a dialog.

```foundation
fn Destroy(self) void
```

##### `GetModal`

Returns whether the dialog is modal.

```foundation
fn GetModal(self) bool
```

##### `GetTitle`

Gets the title of the `SitNativeDialog`.

```foundation
fn GetTitle(self) String
```

##### `GetTransientFor`

Fetches the transient parent for this window.

```foundation
fn GetTransientFor(self) Option<Window>
```

##### `GetVisible`

Determines whether the dialog is visible.

```foundation
fn GetVisible(self) bool
```

##### `Hide`

Hides the dialog if it is visible, aborting any interaction.

```foundation
fn Hide(self) void
```

##### `SetModal`

Sets a dialog modal or non-modal.

```foundation
fn SetModal(self, modal bool) void
```

##### `SetTitle`

Sets the title of the `SitNativeDialog.`

```foundation
fn SetTitle(self, title String) void
```

##### `SetTransientFor`

Dialog windows should be set transient for the main application window
they were spawned from.

```foundation
fn SetTransientFor(self, parent IsWindow) void
```

##### `Show`

Shows the dialog on the display.

```foundation
fn Show(self) void
```

##### `UnsetTransientFor`

Dialog windows should be set transient for the main application window
they were spawned from.

```foundation
fn UnsetTransientFor(self) void
```

#### `IsNeverTrigger`

A `SitShortcutTrigger` that never triggers.

```foundation
contract IsNeverTrigger
```

Extends: `IsShortcutTrigger`.

#### `IsNoSelection`

A selection model that does not allow selecting anything.

```foundation
contract IsNoSelection
```

Extends: `IsObject`, `IsListModel`, `IsSectionModel`, `IsSelectionModel`.

Methods:

##### `GetModel`

Gets the model that @self is wrapping.

```foundation
fn GetModel(self) Option<ListModel>
```

##### `SetModel`

Sets the model that @self should wrap.

```foundation
fn SetModel(self, model IsListModel) void
```

##### `UnsetModel`

Sets the model that @self should wrap.

```foundation
fn UnsetModel(self) void
```

#### `IsNotebook`

Switches between children using tabs.

```foundation
contract IsNotebook
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `AppendPage`

Appends a page to @notebook.

```foundation
fn AppendPage(self, child IsWidget, tabLabel IsWidget) i32
```

##### `AppendPageMenu`

Appends a page to @notebook, specifying the widget to use as the label in
the popup menu.

```foundation
fn AppendPageMenu(self, child IsWidget, tabLabel IsWidget, menuLabel IsWidget) i32
```

##### `ConnectChangeCurrentPage`

Emitted when the current page should be changed.

```foundation
fn ConnectChangeCurrentPage(self, $handler fn(i32) bool) u64
```

##### `ConnectFocusTab`

Emitted when a tab should be focused.

```foundation
fn ConnectFocusTab(self, $handler fn(NotebookTab) bool) u64
```

##### `ConnectMoveFocusOut`

Emitted when focus was moved out.

```foundation
fn ConnectMoveFocusOut(self, $handler fn(DirectionType) void) u64
```

##### `ConnectPageAdded`

the ::page-added signal is emitted in the notebook right after a page is
added to the notebook.

```foundation
fn ConnectPageAdded(self, $handler fn(Widget, u32) void) u64
```

##### `ConnectPageRemoved`

the ::page-removed signal is emitted in the notebook right after a page
is removed from the notebook.

```foundation
fn ConnectPageRemoved(self, $handler fn(Widget, u32) void) u64
```

##### `ConnectPageReordered`

the ::page-reordered signal is emitted in the notebook right after a page
has been reordered.

```foundation
fn ConnectPageReordered(self, $handler fn(Widget, u32) void) u64
```

##### `ConnectReorderTab`

Emitted when the tab should be reordered.

```foundation
fn ConnectReorderTab(self, $handler fn(DirectionType, bool) bool) u64
```

##### `ConnectSelectPage`

Emitted when a page should be selected.

```foundation
fn ConnectSelectPage(self, $handler fn(bool) bool) u64
```

##### `ConnectSwitchPage`

Emitted when the user or a function changes the current page.

```foundation
fn ConnectSwitchPage(self, $handler fn(Widget, u32) void) u64
```

##### `DetachTab`

Removes the child from the notebook.

```foundation
fn DetachTab(self, child IsWidget) void
```

##### `GetActionWidget`

Gets one of the action widgets.

```foundation
fn GetActionWidget(self, packType PackType) Option<Widget>
```

##### `GetCurrentPage`

Returns the page number of the current page.

```foundation
fn GetCurrentPage(self) i32
```

##### `GetGroupName`

Gets the current group name for @notebook.

```foundation
fn GetGroupName(self) String
```

##### `GetMenuLabel`

Retrieves the menu label widget of the page containing @child.

```foundation
fn GetMenuLabel(self, child IsWidget) Option<Widget>
```

##### `GetMenuLabelText`

Retrieves the text of the menu label for the page containing @child.

```foundation
fn GetMenuLabelText(self, child IsWidget) String
```

##### `GetNPages`

Gets the number of pages in a notebook.

```foundation
fn GetNPages(self) i32
```

##### `GetNthPage`

Returns the child widget contained in page number @page_num.

```foundation
fn GetNthPage(self, pageNum i32) Option<Widget>
```

##### `GetPage`

Returns the `SitNotebookPage` for @child.

```foundation
fn GetPage(self, child IsWidget) NotebookPage
```

##### `GetPages`

Returns a `GListModel` that contains the pages of the notebook.

```foundation
fn GetPages(self) ListModel
```

##### `GetScrollable`

Returns whether the tab label area has arrows for scrolling.

```foundation
fn GetScrollable(self) bool
```

##### `GetShowBorder`

Returns whether a bevel will be drawn around the notebook pages.

```foundation
fn GetShowBorder(self) bool
```

##### `GetShowTabs`

Returns whether the tabs of the notebook are shown.

```foundation
fn GetShowTabs(self) bool
```

##### `GetTabDetachable`

Returns whether the tab contents can be detached from @notebook.

```foundation
fn GetTabDetachable(self, child IsWidget) bool
```

##### `GetTabLabel`

Returns the tab label widget for the page @child.

```foundation
fn GetTabLabel(self, child IsWidget) Option<Widget>
```

##### `GetTabLabelText`

Retrieves the text of the tab label for the page containing @child.

```foundation
fn GetTabLabelText(self, child IsWidget) String
```

##### `GetTabPos`

Gets the edge at which the tabs are drawn.

```foundation
fn GetTabPos(self) PositionType
```

##### `GetTabReorderable`

Gets whether the tab can be reordered via drag and drop or not.

```foundation
fn GetTabReorderable(self, child IsWidget) bool
```

##### `InsertPage`

Insert a page into @notebook at the given position.

```foundation
fn InsertPage(self, child IsWidget, tabLabel IsWidget, position i32) i32
```

##### `InsertPageMenu`

Insert a page into @notebook at the given position, specifying the widget
to use as the label in the popup menu.

```foundation
fn InsertPageMenu(self, child IsWidget, tabLabel IsWidget, menuLabel IsWidget, position i32) i32
```

##### `NextPage`

Switches to the next page.

```foundation
fn NextPage(self) void
```

##### `PageNum`

Finds the index of the page which contains the given child widget.

```foundation
fn PageNum(self, child IsWidget) i32
```

##### `PopupDisable`

Disables the popup menu.

```foundation
fn PopupDisable(self) void
```

##### `PopupEnable`

Enables the popup menu.

```foundation
fn PopupEnable(self) void
```

##### `PrependPage`

Prepends a page to @notebook.

```foundation
fn PrependPage(self, child IsWidget, tabLabel IsWidget) i32
```

##### `PrependPageMenu`

Prepends a page to @notebook, specifying the widget to use as the label
in the popup menu.

```foundation
fn PrependPageMenu(self, child IsWidget, tabLabel IsWidget, menuLabel IsWidget) i32
```

##### `PrevPage`

Switches to the previous page.

```foundation
fn PrevPage(self) void
```

##### `RemovePage`

Removes a page from the notebook given its index in the notebook.

```foundation
fn RemovePage(self, pageNum i32) void
```

##### `ReorderChild`

Reorders the page containing @child, so that it appears in position
@position.

```foundation
fn ReorderChild(self, child IsWidget, position i32) void
```

##### `SetActionWidget`

Sets @widget as one of the action widgets.

```foundation
fn SetActionWidget(self, widget IsWidget, packType PackType) void
```

##### `SetCurrentPage`

Switches to the page number @page_num.

```foundation
fn SetCurrentPage(self, pageNum i32) void
```

##### `SetGroupName`

Sets a group name for @notebook.

```foundation
fn SetGroupName(self, groupName String) void
```

##### `SetMenuLabel`

Changes the menu label for the page containing @child.

```foundation
fn SetMenuLabel(self, child IsWidget, menuLabel IsWidget) void
```

##### `SetMenuLabelText`

Creates a new label and sets it as the menu label of @child.

```foundation
fn SetMenuLabelText(self, child IsWidget, menuText String) void
```

##### `SetScrollable`

Sets whether the tab label area will have arrows for scrolling if there
are too many tabs to fit in the area.

```foundation
fn SetScrollable(self, scrollable bool) void
```

##### `SetShowBorder`

Sets whether a bevel will be drawn around the notebook pages.

```foundation
fn SetShowBorder(self, showBorder bool) void
```

##### `SetShowTabs`

Sets whether to show the tabs for the notebook or not.

```foundation
fn SetShowTabs(self, showTabs bool) void
```

##### `SetTabDetachable`

Sets whether the tab can be detached from @notebook to another notebook
or widget.

```foundation
fn SetTabDetachable(self, child IsWidget, detachable bool) void
```

##### `SetTabLabel`

Changes the tab label for @child.

```foundation
fn SetTabLabel(self, child IsWidget, tabLabel IsWidget) void
```

##### `SetTabLabelText`

Creates a new label and sets it as the tab label for the page containing
@child.

```foundation
fn SetTabLabelText(self, child IsWidget, tabText String) void
```

##### `SetTabPos`

Sets the edge at which the tabs are drawn.

```foundation
fn SetTabPos(self, pos PositionType) void
```

##### `SetTabReorderable`

Sets whether the notebook tab can be reordered via drag and drop or not.

```foundation
fn SetTabReorderable(self, child IsWidget, reorderable bool) void
```

##### `UnsetMenuLabel`

Changes the menu label for the page containing @child.

```foundation
fn UnsetMenuLabel(self, child IsWidget) void
```

##### `UnsetTabLabel`

Changes the tab label for @child.

```foundation
fn UnsetTabLabel(self, child IsWidget) void
```

#### `IsNotebookPage`

An auxiliary object used by `SitNotebook`.

```foundation
contract IsNotebookPage
```

Extends: `IsObject`.

Methods:

##### `GetChild`

Returns the notebook child to which @page belongs.

```foundation
fn GetChild(self) Widget
```

#### `IsNothingAction`

Does nothing.

```foundation
contract IsNothingAction
```

Extends: `IsShortcutAction`.

#### `IsNumericSorter`

Sorts items numerically.

```foundation
contract IsNumericSorter
```

Extends: `IsSorter`.

Methods:

##### `GetExpression`

Gets the expression that is evaluated to obtain numbers from items.

```foundation
fn GetExpression(self) Option<Expression>
```

##### `GetSortOrder`

Gets whether this sorter will sort smaller numbers first.

```foundation
fn GetSortOrder(self) SortType
```

##### `SetExpression`

Sets the expression that is evaluated to obtain numbers from items.

```foundation
fn SetExpression(self, expression IsExpression) void
```

##### `SetSortOrder`

Sets whether to sort smaller numbers before larger ones.

```foundation
fn SetSortOrder(self, sortOrder SortType) void
```

##### `UnsetExpression`

Sets the expression that is evaluated to obtain numbers from items.

```foundation
fn UnsetExpression(self) void
```

#### `IsObjectExpression`

A `GObject` value in a `SitExpression`.

```foundation
contract IsObjectExpression
```

Extends: `IsExpression`.

Methods:

##### `GetObject`

Gets the object that the expression evaluates to.

```foundation
fn GetObject(self) Option<Object>
```

#### `IsOrientable`

An interface for widgets that can be oriented horizontally or vertically.

```foundation
contract IsOrientable
```

Extends: `IsObject`.

Methods:

##### `GetOrientation`

Retrieves the orientation of the @orientable.

```foundation
fn GetOrientation(self) Orientation
```

##### `SetOrientation`

Sets the orientation of the @orientable.

```foundation
fn SetOrientation(self, orientation Orientation) void
```

#### `IsOverlay`

Places “overlay” widgets on top of a single main child.

```foundation
contract IsOverlay
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `AddOverlay`

Adds @widget to @overlay.

```foundation
fn AddOverlay(self, widget IsWidget) void
```

##### `GetChild`

Gets the child widget of @overlay.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetClipOverlay`

Gets whether @widget should be clipped within the parent.

```foundation
fn GetClipOverlay(self, widget IsWidget) bool
```

##### `GetMeasureOverlay`

Gets whether @widget's size is included in the measurement of @overlay.

```foundation
fn GetMeasureOverlay(self, widget IsWidget) bool
```

##### `RemoveOverlay`

Removes an overlay that was added with sit_overlay_add_overlay().

```foundation
fn RemoveOverlay(self, widget IsWidget) void
```

##### `SetChild`

Sets the child widget of @overlay.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetClipOverlay`

Sets whether @widget should be clipped within the parent.

```foundation
fn SetClipOverlay(self, widget IsWidget, clipOverlay bool) void
```

##### `SetMeasureOverlay`

Sets whether @widget is included in the measured size of @overlay.

```foundation
fn SetMeasureOverlay(self, widget IsWidget, measure bool) void
```

##### `UnsetChild`

Sets the child widget of @overlay.

```foundation
fn UnsetChild(self) void
```

#### `IsOverlayLayout`

The layout manager used by [class@Sit.Overlay].

```foundation
contract IsOverlayLayout
```

Extends: `IsLayoutManager`.

#### `IsOverlayLayoutChild`

`SitLayoutChild` subclass for children in a `SitOverlayLayout`.

```foundation
contract IsOverlayLayoutChild
```

Extends: `IsLayoutChild`.

Methods:

##### `GetClipOverlay`

Retrieves whether the child is clipped.

```foundation
fn GetClipOverlay(self) bool
```

##### `GetMeasure`

Retrieves whether the child is measured.

```foundation
fn GetMeasure(self) bool
```

##### `SetClipOverlay`

Sets whether to clip this child.

```foundation
fn SetClipOverlay(self, clipOverlay bool) void
```

##### `SetMeasure`

Sets whether to measure this child.

```foundation
fn SetMeasure(self, measure bool) void
```

#### `IsPageSetup`

Stores page size, orientation and margins for printing.

```foundation
contract IsPageSetup
```

Extends: `IsObject`.

Methods:

##### `Copy`

Copies a `SitPageSetup`.

```foundation
fn Copy(self) PageSetup
```

##### `GetBottomMargin`

Gets the bottom margin in units of @unit.

```foundation
fn GetBottomMargin(self, unit Unit) f64
```

##### `GetLeftMargin`

Gets the left margin in units of @unit.

```foundation
fn GetLeftMargin(self, unit Unit) f64
```

##### `GetOrientation`

Gets the page orientation of the `SitPageSetup`.

```foundation
fn GetOrientation(self) PageOrientation
```

##### `GetPageHeight`

Returns the page height in units of @unit.

```foundation
fn GetPageHeight(self, unit Unit) f64
```

##### `GetPageWidth`

Returns the page width in units of @unit.

```foundation
fn GetPageWidth(self, unit Unit) f64
```

##### `GetPaperHeight`

Returns the paper height in units of @unit.

```foundation
fn GetPaperHeight(self, unit Unit) f64
```

##### `GetPaperSize`

Gets the paper size of the `SitPageSetup`.

```foundation
fn GetPaperSize(self) PaperSize
```

##### `GetPaperWidth`

Returns the paper width in units of @unit.

```foundation
fn GetPaperWidth(self, unit Unit) f64
```

##### `GetRightMargin`

Gets the right margin in units of @unit.

```foundation
fn GetRightMargin(self, unit Unit) f64
```

##### `GetTopMargin`

Gets the top margin in units of @unit.

```foundation
fn GetTopMargin(self, unit Unit) f64
```

##### `LoadFile`

Reads the page setup from the file @file_name.

```foundation
fn LoadFile(self, fileName String) Result<bool, Error>
```

##### `SetBottomMargin`

Sets the bottom margin of the `SitPageSetup`.

```foundation
fn SetBottomMargin(self, margin f64, unit Unit) void
```

##### `SetLeftMargin`

Sets the left margin of the `SitPageSetup`.

```foundation
fn SetLeftMargin(self, margin f64, unit Unit) void
```

##### `SetOrientation`

Sets the page orientation of the `SitPageSetup`.

```foundation
fn SetOrientation(self, orientation PageOrientation) void
```

##### `SetPaperSize`

Sets the paper size of the `SitPageSetup` without changing the margins.

```foundation
fn SetPaperSize(self, size IsPaperSize) void
```

##### `SetPaperSizeAndDefaultMargins`

Sets the paper size of the `SitPageSetup` and modifies the margins
according to the new paper size.

```foundation
fn SetPaperSizeAndDefaultMargins(self, size IsPaperSize) void
```

##### `SetRightMargin`

Sets the right margin of the `SitPageSetup`.

```foundation
fn SetRightMargin(self, margin f64, unit Unit) void
```

##### `SetTopMargin`

Sets the top margin of the `SitPageSetup`.

```foundation
fn SetTopMargin(self, margin f64, unit Unit) void
```

##### `ToFile`

This function saves the information from @setup to @file_name.

```foundation
fn ToFile(self, fileName String) Result<bool, Error>
```

#### `IsPageSetupUnixDialog`

Presents a page setup dialog for platforms which don’t provide a native
page setup dialog, like Unix.

```foundation
contract IsPageSetupUnixDialog
```

Extends: `IsAccessible`, `IsBuildable`, `IsNative`, `IsRoot`, `IsShortcutManager`.

Methods:

##### `GetPageSetup`

Gets the currently selected page setup from the dialog.

```foundation
fn GetPageSetup(self) PageSetup
```

##### `GetPrintSettings`

Gets the current print settings from the dialog.

```foundation
fn GetPrintSettings(self) Option<PrintSettings>
```

##### `SetPageSetup`

Sets the `SitPageSetup` from which the page setup dialog takes its
values.

```foundation
fn SetPageSetup(self, pageSetup IsPageSetup) void
```

##### `SetPrintSettings`

Sets the `SitPrintSettings` from which the page setup dialog takes its
values.

```foundation
fn SetPrintSettings(self, printSettings IsPrintSettings) void
```

##### `UnsetPrinttings`

Sets the `SitPrintSettings` from which the page setup dialog takes its
values.

```foundation
fn UnsetPrinttings(self) void
```

#### `IsPaned`

Arranges its children in two panes, horizontally or vertically.

```foundation
contract IsPaned
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleRange`, `IsBuildable`, `IsOrientable`.

Methods:

##### `ConnectAcceptPosition`

Emitted to accept the current position of the handle when moving it using
key bindings.

```foundation
fn ConnectAcceptPosition(self, $handler fn() bool) u64
```

##### `ConnectCancelPosition`

Emitted to cancel moving the position of the handle using key bindings.

```foundation
fn ConnectCancelPosition(self, $handler fn() bool) u64
```

##### `ConnectCycleChildFocus`

Emitted to cycle the focus between the children of the paned.

```foundation
fn ConnectCycleChildFocus(self, $handler fn(bool) bool) u64
```

##### `ConnectCycleHandleFocus`

Emitted to cycle whether the paned should grab focus to allow the user to
change position of the handle by using key bindings.

```foundation
fn ConnectCycleHandleFocus(self, $handler fn(bool) bool) u64
```

##### `ConnectMoveHandle`

Emitted to move the handle with key bindings.

```foundation
fn ConnectMoveHandle(self, $handler fn(ScrollType) bool) u64
```

##### `ConnectToggleHandleFocus`

Emitted to accept the current position of the handle and then move focus
to the next widget in the focus chain.

```foundation
fn ConnectToggleHandleFocus(self, $handler fn() bool) u64
```

##### `GetEndChild`

Retrieves the end child of the given `SitPaned`.

```foundation
fn GetEndChild(self) Option<Widget>
```

##### `GetPosition`

Obtains the position of the divider between the two panes.

```foundation
fn GetPosition(self) i32
```

##### `GetResizeEndChild`

Returns whether the [property@Sit.Paned:end-child] can be resized.

```foundation
fn GetResizeEndChild(self) bool
```

##### `GetResizeStartChild`

Returns whether the [property@Sit.Paned:start-child] can be resized.

```foundation
fn GetResizeStartChild(self) bool
```

##### `GetShrinkEndChild`

Returns whether the [property@Sit.Paned:end-child] can shrink.

```foundation
fn GetShrinkEndChild(self) bool
```

##### `GetShrinkStartChild`

Returns whether the [property@Sit.Paned:start-child] can shrink.

```foundation
fn GetShrinkStartChild(self) bool
```

##### `GetStartChild`

Retrieves the start child of the given `SitPaned`.

```foundation
fn GetStartChild(self) Option<Widget>
```

##### `GetWideHandle`

Gets whether the separator should be wide.

```foundation
fn GetWideHandle(self) bool
```

##### `SetEndChild`

Sets the end child of @paned to @child.

```foundation
fn SetEndChild(self, child IsWidget) void
```

##### `SetPosition`

Sets the position of the divider between the two panes.

```foundation
fn SetPosition(self, position i32) void
```

##### `SetResizeEndChild`

Sets whether the [property@Sit.Paned:end-child] can be resized.

```foundation
fn SetResizeEndChild(self, resize bool) void
```

##### `SetResizeStartChild`

Sets whether the [property@Sit.Paned:start-child] can be resized.

```foundation
fn SetResizeStartChild(self, resize bool) void
```

##### `SetShrinkEndChild`

Sets whether the [property@Sit.Paned:end-child] can shrink.

```foundation
fn SetShrinkEndChild(self, resize bool) void
```

##### `SetShrinkStartChild`

Sets whether the [property@Sit.Paned:start-child] can shrink.

```foundation
fn SetShrinkStartChild(self, resize bool) void
```

##### `SetStartChild`

Sets the start child of @paned to @child.

```foundation
fn SetStartChild(self, child IsWidget) void
```

##### `SetWideHandle`

Sets whether the separator should be wide.

```foundation
fn SetWideHandle(self, wide bool) void
```

##### `UnsetEndChild`

Sets the end child of @paned to @child.

```foundation
fn UnsetEndChild(self) void
```

##### `UnsetStartChild`

Sets the start child of @paned to @child.

```foundation
fn UnsetStartChild(self) void
```

#### `IsPaperSize`

`SitPaperSize` handles paper sizes.

```foundation
contract IsPaperSize
```

Methods:

##### `GetDefaultBottomMargin`

Gets the default bottom margin for the `SitPaperSize`.

```foundation
fn GetDefaultBottomMargin(self, unit Unit) f64
```

##### `GetDefaultLeftMargin`

Gets the default left margin for the `SitPaperSize`.

```foundation
fn GetDefaultLeftMargin(self, unit Unit) f64
```

##### `GetDefaultRightMargin`

Gets the default right margin for the `SitPaperSize`.

```foundation
fn GetDefaultRightMargin(self, unit Unit) f64
```

##### `GetDefaultTopMargin`

Gets the default top margin for the `SitPaperSize`.

```foundation
fn GetDefaultTopMargin(self, unit Unit) f64
```

##### `GetDisplayName`

Gets the human-readable name of the `SitPaperSize`.

```foundation
fn GetDisplayName(self) String
```

##### `GetHeight`

Gets the paper height of the `SitPaperSize`, in units of @unit.

```foundation
fn GetHeight(self, unit Unit) f64
```

##### `GetName`

Gets the name of the `SitPaperSize`.

```foundation
fn GetName(self) String
```

##### `GetPpdName`

Gets the PPD name of the `SitPaperSize`, which may be null.

```foundation
fn GetPpdName(self) String
```

##### `GetWidth`

Gets the paper width of the `SitPaperSize`, in units of @unit.

```foundation
fn GetWidth(self, unit Unit) f64
```

##### `IsCustom`

Returns true if @size is not a standard paper size.

```foundation
fn IsCustom(self) bool
```

##### `IsEqual`

Compares two `SitPaperSize` objects.

```foundation
fn IsEqual(self, size2 IsPaperSize) bool
```

##### `IsIpp`

Returns true if @size is an IPP standard paper size.

```foundation
fn IsIpp(self) bool
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `SetSize`

Changes the dimensions of a @size to @width x @height.

```foundation
fn SetSize(self, width f64, height f64, unit Unit) void
```

#### `IsParamSpecExpression`

A `GParamSpec` for properties holding a `SitExpression`.

```foundation
contract IsParamSpecExpression
```

Methods:

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsPasswordEntry`

A single-line text entry widget for entering passwords and other secrets.

```foundation
contract IsPasswordEntry
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsEditable`.

Methods:

##### `ConnectActivate`

Emitted when the entry is activated.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `GetExtraMenu`

Gets the menu model set with sit_password_entry_set_extra_menu().

```foundation
fn GetExtraMenu(self) Option<MenuModel>
```

##### `GetShowPeekIcon`

Returns whether the entry is showing an icon to reveal the contents.

```foundation
fn GetShowPeekIcon(self) bool
```

##### `SetExtraMenu`

Sets a menu model to add when constructing the context menu for @entry.

```foundation
fn SetExtraMenu(self, model IsMenuModel) void
```

##### `SetShowPeekIcon`

Sets whether the entry should have a clickable icon to reveal the
contents.

```foundation
fn SetShowPeekIcon(self, showPeekIcon bool) void
```

##### `UnsetExtraMenu`

Sets a menu model to add when constructing the context menu for @entry.

```foundation
fn UnsetExtraMenu(self) void
```

#### `IsPasswordEntryBuffer`

A `SitEntryBuffer` that locks the underlying memory to prevent it from being
swapped to disk.

```foundation
contract IsPasswordEntryBuffer
```

Extends: `IsEntryBuffer`.

#### `IsPicture`

Displays a `SitPaintable`.

```foundation
contract IsPicture
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetAlternativeText`

Gets the alternative textual description of the picture.

```foundation
fn GetAlternativeText(self) String
```

##### `GetCanShrink`

Returns whether the `SitPicture` respects its contents size.

```foundation
fn GetCanShrink(self) bool
```

##### `GetContentFit`

Returns the fit mode for the content of the `SitPicture`.

```foundation
fn GetContentFit(self) ContentFit
```

##### `GetFile`

Gets the `GFile` currently displayed if @self is displaying a file.

```foundation
fn GetFile(self) Option<File>
```

##### `GetIsolateContents`

Returns whether the contents are isolated.

```foundation
fn GetIsolateContents(self) bool
```

##### `GetPaintable`

Gets the `SitPaintable` being displayed by the `SitPicture`.

```foundation
fn GetPaintable(self) Option<Paintable>
```

##### `SetAlternativeText`

Sets an alternative textual description for the picture contents.

```foundation
fn SetAlternativeText(self, alternativeText String) void
```

##### `SetCanShrink`

If set to true, then @self can be made smaller than its contents.

```foundation
fn SetCanShrink(self, canShrink bool) void
```

##### `SetContentFit`

Sets how the content should be resized to fit the `SitPicture`.

```foundation
fn SetContentFit(self, contentFit ContentFit) void
```

##### `SetFile`

Makes @self load and display @file.

```foundation
fn SetFile(self, file IsFile) void
```

##### `SetFilename`

Makes @self load and display the given @filename.

```foundation
fn SetFilename(self, filename String) void
```

##### `SetIsolateContents`

If set to true, then the contents will be rendered individually.

```foundation
fn SetIsolateContents(self, isolateContents bool) void
```

##### `SetPaintable`

Makes @self display the given @paintable.

```foundation
fn SetPaintable(self, paintable IsPaintable) void
```

##### `SetResource`

Makes @self load and display the resource at the given @resource_path.

```foundation
fn SetResource(self, resourcePath String) void
```

##### `UnsetFile`

Makes @self load and display @file.

```foundation
fn UnsetFile(self) void
```

##### `UnsetPaintable`

Makes @self display the given @paintable.

```foundation
fn UnsetPaintable(self) void
```

#### `IsPopover`

Presents a bubble-like popup.

```foundation
contract IsPopover
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsNative`, `IsShortcutManager`.

Methods:

##### `ConnectActivateDefault`

Emitted whend the user activates the default widget.

```foundation
fn ConnectActivateDefault(self, $handler fn() void) u64
```

##### `ConnectClosed`

Emitted when the popover is closed.

```foundation
fn ConnectClosed(self, $handler fn() void) u64
```

##### `GetAutohide`

Returns whether the popover is modal.

```foundation
fn GetAutohide(self) bool
```

##### `GetCascadePopdown`

Returns whether the popover will close after a modal child is closed.

```foundation
fn GetCascadePopdown(self) bool
```

##### `GetChild`

Gets the child widget of @popover.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetHasArrow`

Gets whether this popover is showing an arrow pointing at the widget that
it is relative to.

```foundation
fn GetHasArrow(self) bool
```

##### `GetMnemonicsVisible`

Gets whether mnemonics are visible.

```foundation
fn GetMnemonicsVisible(self) bool
```

##### `GetOffset`

Gets the offset previous set with [method@Sit.Popover.set_offset].

```foundation
fn GetOffset(self) PopoverGetOffsetResult
```

##### `GetPosition`

Returns the preferred position of @popover.

```foundation
fn GetPosition(self) PositionType
```

##### `Popdown`

Pops @popover down.

```foundation
fn Popdown(self) void
```

##### `Popup`

Pops @popover up.

```foundation
fn Popup(self) void
```

##### `Present`

Allocate a size for the `SitPopover`.

```foundation
fn Present(self) void
```

##### `SetAutohide`

Sets whether @popover is modal.

```foundation
fn SetAutohide(self, autohide bool) void
```

##### `SetCascadePopdown`

If @cascade_popdown is true, the popover will be closed when a child
modal popover is closed.

```foundation
fn SetCascadePopdown(self, cascadePopdown bool) void
```

##### `SetChild`

Sets the child widget of @popover.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetDefaultWidget`

Sets the default widget of a `SitPopover`.

```foundation
fn SetDefaultWidget(self, widget IsWidget) void
```

##### `SetHasArrow`

Sets whether this popover should draw an arrow pointing at the widget it
is relative to.

```foundation
fn SetHasArrow(self, hasArrow bool) void
```

##### `SetMnemonicsVisible`

Sets whether mnemonics should be visible.

```foundation
fn SetMnemonicsVisible(self, mnemonicsVisible bool) void
```

##### `SetOffset`

Sets the offset to use when calculating the position of the popover.

```foundation
fn SetOffset(self, xOffset i32, yOffset i32) void
```

##### `SetPointingTo`

Sets the rectangle that @popover points to.

```foundation
fn SetPointingTo(self, rect Option<Rectangle>) void
```

##### `SetPosition`

Sets the preferred position for @popover to appear.

```foundation
fn SetPosition(self, position PositionType) void
```

##### `UnsetChild`

Sets the child widget of @popover.

```foundation
fn UnsetChild(self) void
```

##### `UnsetDefaultWidget`

Sets the default widget of a `SitPopover`.

```foundation
fn UnsetDefaultWidget(self) void
```

#### `IsPopoverMenu`

A subclass of `SitPopover` that implements menu behavior.

```foundation
contract IsPopoverMenu
```

Extends: `IsPopover`, `IsAccessible`, `IsBuildable`, `IsNative`, `IsShortcutManager`.

Methods:

##### `AddChild`

Adds a custom widget to a generated menu.

```foundation
fn AddChild(self, child IsWidget, id String) bool
```

##### `GetFlags`

Returns the flags that @popover uses to create/display a menu from its
model.

```foundation
fn GetFlags(self) u32
```

##### `GetMenuModel`

Returns the menu model used to populate the popover.

```foundation
fn GetMenuModel(self) Option<MenuModel>
```

##### `RemoveChild`

Removes a widget that has previously been added with
[method@Sit.PopoverMenu.add_child]

```foundation
fn RemoveChild(self, child IsWidget) bool
```

##### `SetFlags`

Sets the flags that @popover uses to create/display a menu from its
model.

```foundation
fn SetFlags(self, flags u32) void
```

##### `SetMenuModel`

Sets a new menu model on @popover.

```foundation
fn SetMenuModel(self, model IsMenuModel) void
```

##### `UnsetMenuModel`

Sets a new menu model on @popover.

```foundation
fn UnsetMenuModel(self) void
```

#### `IsPopoverMenuBar`

Presents a horizontal bar of items that pop up menus when clicked.

```foundation
contract IsPopoverMenuBar
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `AddChild`

Adds a custom widget to a generated menubar.

```foundation
fn AddChild(self, child IsWidget, id String) bool
```

##### `GetMenuModel`

Returns the model from which the contents of @bar are taken.

```foundation
fn GetMenuModel(self) Option<MenuModel>
```

##### `RemoveChild`

Removes a widget that has previously been added with
sit_popover_menu_bar_add_child().

```foundation
fn RemoveChild(self, child IsWidget) bool
```

##### `SetMenuModel`

Sets a menu model from which @bar should take its contents.

```foundation
fn SetMenuModel(self, model IsMenuModel) void
```

##### `UnsetMenuModel`

Sets a menu model from which @bar should take its contents.

```foundation
fn UnsetMenuModel(self) void
```

#### `IsPrintContext`

Encapsulates context information that is required when drawing pages for
printing.

```foundation
contract IsPrintContext
```

Extends: `IsObject`.

Methods:

##### `GetDpiX`

Obtains the horizontal resolution of the `SitPrintContext`, in dots per
inch.

```foundation
fn GetDpiX(self) f64
```

##### `GetDpiY`

Obtains the vertical resolution of the `SitPrintContext`, in dots per
inch.

```foundation
fn GetDpiY(self) f64
```

##### `GetHardMargins`

Obtains the hardware printer margins of the `SitPrintContext`, in units.

```foundation
fn GetHardMargins(self) Option<PrintContextGetHardMarginsResult>
```

##### `GetHeight`

Obtains the height of the `SitPrintContext`, in pixels.

```foundation
fn GetHeight(self) f64
```

##### `GetPageSetup`

Obtains the `SitPageSetup` that determines the page dimensions of the
`SitPrintContext`.

```foundation
fn GetPageSetup(self) PageSetup
```

##### `GetWidth`

Obtains the width of the `SitPrintContext`, in pixels.

```foundation
fn GetWidth(self) f64
```

#### `IsPrintJob`

Represents a job that is sent to a printer.

```foundation
contract IsPrintJob
```

Extends: `IsObject`.

Methods:

##### `ConnectStatusChanged`

Emitted when the status of a job changes.

```foundation
fn ConnectStatusChanged(self, $handler fn() void) u64
```

##### `GetCollate`

Gets whether this job is printed collated.

```foundation
fn GetCollate(self) bool
```

##### `GetNUp`

Gets the n-up setting for this job.

```foundation
fn GetNUp(self) u32
```

##### `GetNUpLayout`

Gets the n-up layout setting for this job.

```foundation
fn GetNUpLayout(self) NumberUpLayout
```

##### `GetNumCopies`

Gets the number of copies of this job.

```foundation
fn GetNumCopies(self) i32
```

##### `GetPageSet`

Gets the `SitPageSet` setting for this job.

```foundation
fn GetPageSet(self) PageSet
```

##### `GetPages`

Gets the `SitPrintPages` setting for this job.

```foundation
fn GetPages(self) PrintPages
```

##### `GetPrinter`

Gets the `SitPrinter` of the print job.

```foundation
fn GetPrinter(self) Printer
```

##### `GetReverse`

Gets whether this job is printed reversed.

```foundation
fn GetReverse(self) bool
```

##### `GetRotate`

Gets whether the job is printed rotated.

```foundation
fn GetRotate(self) bool
```

##### `GetScale`

Gets the scale for this job.

```foundation
fn GetScale(self) f64
```

##### `GetSettings`

Gets the `SitPrintSettings` of the print job.

```foundation
fn GetSettings(self) PrintSettings
```

##### `GetStatus`

Gets the status of the print job.

```foundation
fn GetStatus(self) PrintStatus
```

##### `GetTitle`

Gets the job title.

```foundation
fn GetTitle(self) String
```

##### `GetTrackPrintStatus`

Returns whether jobs will be tracked after printing.

```foundation
fn GetTrackPrintStatus(self) bool
```

##### `SetCollate`

Sets whether this job is printed collated.

```foundation
fn SetCollate(self, collate bool) void
```

##### `SetNUp`

Sets the n-up setting for this job.

```foundation
fn SetNUp(self, nUp u32) void
```

##### `SetNUpLayout`

Sets the n-up layout setting for this job.

```foundation
fn SetNUpLayout(self, layout NumberUpLayout) void
```

##### `SetNumCopies`

Sets the number of copies for this job.

```foundation
fn SetNumCopies(self, numCopies i32) void
```

##### `SetPageSet`

Sets the `SitPageSet` setting for this job.

```foundation
fn SetPageSet(self, pageSet PageSet) void
```

##### `SetPages`

Sets the `SitPrintPages` setting for this job.

```foundation
fn SetPages(self, pages PrintPages) void
```

##### `SetReverse`

Sets whether this job is printed reversed.

```foundation
fn SetReverse(self, reverse bool) void
```

##### `SetRotate`

Sets whether this job is printed rotated.

```foundation
fn SetRotate(self, rotate bool) void
```

##### `SetScale`

Sets the scale for this job.

```foundation
fn SetScale(self, scale f64) void
```

##### `SetSourceFd`

Make the `SitPrintJob` send an existing document to the printing system.

```foundation
fn SetSourceFd(self, fd i32) Result<bool, Error>
```

##### `SetSourceFile`

Make the `SitPrintJob` send an existing document to the printing system.

```foundation
fn SetSourceFile(self, filename String) Result<bool, Error>
```

##### `SetTrackPrintStatus`

If track_status is true, the print job will try to continue report on the
status of the print job in the printer queues and printer.

```foundation
fn SetTrackPrintStatus(self, trackStatus bool) void
```

#### `IsPrintOperation`

High-level, portable printing API.

```foundation
contract IsPrintOperation
```

Extends: `IsObject`, `IsPrintOperationPreview`.

Methods:

##### `Cancel`

Cancels a running print operation.

```foundation
fn Cancel(self) void
```

##### `ConnectBeginPrint`

Emitted after the user has finished changing print settings in the
dialog, before the actual rendering starts.

```foundation
fn ConnectBeginPrint(self, $handler fn(PrintContext) void) u64
```

##### `ConnectCustomWidgetApply`

Emitted right before ::begin-print if you added a custom widget in the
::create-custom-widget handler.

```foundation
fn ConnectCustomWidgetApply(self, $handler fn(Widget) void) u64
```

##### `ConnectDone`

Emitted when the print operation run has finished doing everything
required for printing.

```foundation
fn ConnectDone(self, $handler fn(PrintOperationResult) void) u64
```

##### `ConnectDrawPage`

Emitted for every page that is printed.

```foundation
fn ConnectDrawPage(self, $handler fn(PrintContext, i32) void) u64
```

##### `ConnectEndPrint`

Emitted after all pages have been rendered.

```foundation
fn ConnectEndPrint(self, $handler fn(PrintContext) void) u64
```

##### `ConnectPaginate`

Emitted after the ::begin-print signal, but before the actual rendering
starts.

```foundation
fn ConnectPaginate(self, $handler fn(PrintContext) bool) u64
```

##### `ConnectPreview`

Gets emitted when a preview is requested from the native dialog.

```foundation
fn ConnectPreview(self, $handler fn(PrintOperationPreview, PrintContext, Window) bool) u64
```

##### `ConnectRequestPageSetup`

Emitted once for every page that is printed.

```foundation
fn ConnectRequestPageSetup(self, $handler fn(PrintContext, i32, PageSetup) void) u64
```

##### `ConnectStatusChanged`

Emitted at between the various phases of the print operation.

```foundation
fn ConnectStatusChanged(self, $handler fn() void) u64
```

##### `ConnectUpdateCustomWidget`

Emitted after change of selected printer.

```foundation
fn ConnectUpdateCustomWidget(self, $handler fn(Widget, PageSetup, PrintSettings) void) u64
```

##### `DrawPageFinish`

Signal that drawing of particular page is complete.

```foundation
fn DrawPageFinish(self) void
```

##### `GetDefaultPageSetup`

Returns the default page setup.

```foundation
fn GetDefaultPageSetup(self) PageSetup
```

##### `GetEmbedPageSetup`

Gets whether page setup selection combos are embedded

```foundation
fn GetEmbedPageSetup(self) bool
```

##### `GetError`

Call this when the result of a print operation is
%SIT_PRINT_OPERATION_RESULT_ERROR.

```foundation
fn GetError(self) Result<void, Error>
```

##### `GetHasSelection`

Gets whether there is a selection.

```foundation
fn GetHasSelection(self) bool
```

##### `GetNPagesToPrint`

Returns the number of pages that will be printed.

```foundation
fn GetNPagesToPrint(self) i32
```

##### `GetPrintSettings`

Returns the current print settings.

```foundation
fn GetPrintSettings(self) Option<PrintSettings>
```

##### `GetStatus`

Returns the status of the print operation.

```foundation
fn GetStatus(self) PrintStatus
```

##### `GetStatusString`

Returns a string representation of the status of the print operation.

```foundation
fn GetStatusString(self) String
```

##### `GetSupportSelection`

Gets whether the application supports print of selection

```foundation
fn GetSupportSelection(self) bool
```

##### `IsFinished`

A convenience function to find out if the print operation is finished.

```foundation
fn IsFinished(self) bool
```

##### `Run`

Runs the print operation.

```foundation
fn Run(self, actionValue PrintOperationAction, parent IsWindow) Result<PrintOperationResult, Error>
```

##### `SetAllowAsync`

Sets whether sit_print_operation_run() may return before the print
operation is completed.

```foundation
fn SetAllowAsync(self, allowAsync bool) void
```

##### `SetCurrentPage`

Sets the current page.

```foundation
fn SetCurrentPage(self, currentPage i32) void
```

##### `SetCustomTabLabel`

Sets the label for the tab holding custom widgets.

```foundation
fn SetCustomTabLabel(self, label String) void
```

##### `SetDefaultPageSetup`

Makes @default_page_setup the default page setup for @op.

```foundation
fn SetDefaultPageSetup(self, defaultPageSetup IsPageSetup) void
```

##### `SetDeferDrawing`

Sets up the `SitPrintOperation` to wait for calling of
[method@Sit.PrintOperation.draw_page_finish from application.

```foundation
fn SetDeferDrawing(self) void
```

##### `SetEmbedPageSetup`

Embed page size combo box and orientation combo box into page setup page.

```foundation
fn SetEmbedPageSetup(self, embed bool) void
```

##### `SetExportFilename`

Sets up the `SitPrintOperation` to generate a file instead of showing the
print dialog.

```foundation
fn SetExportFilename(self, filename String) void
```

##### `SetHasSelection`

Sets whether there is a selection to print.

```foundation
fn SetHasSelection(self, hasSelection bool) void
```

##### `SetJobName`

Sets the name of the print job.

```foundation
fn SetJobName(self, jobName String) void
```

##### `SetNPages`

Sets the number of pages in the document.

```foundation
fn SetNPages(self, nPages i32) void
```

##### `SetPrintSettings`

Sets the print settings for @op.

```foundation
fn SetPrintSettings(self, printSettings IsPrintSettings) void
```

##### `SetShowProgress`

If @show_progress is true, the print operation will show a progress
dialog during the print operation.

```foundation
fn SetShowProgress(self, showProgress bool) void
```

##### `SetSupportSelection`

Sets whether selection is supported by `SitPrintOperation`.

```foundation
fn SetSupportSelection(self, supportSelection bool) void
```

##### `SetTrackPrintStatus`

If track_status is true, the print operation will try to continue report
on the status of the print job in the printer queues and printer.

```foundation
fn SetTrackPrintStatus(self, trackStatus bool) void
```

##### `SetUnit`

Sets up the transformation for the cairo context obtained from
`SitPrintContext` in such a way that distances are measured in units of
@unit.

```foundation
fn SetUnit(self, unit Unit) void
```

##### `SetUseFullPage`

If @full_page is true, the transformation for the cairo context obtained
from `SitPrintContext` puts the origin at the top left corner of the
page.

```foundation
fn SetUseFullPage(self, fullPage bool) void
```

##### `UnsetDefaultPageup`

Makes @default_page_setup the default page setup for @op.

```foundation
fn UnsetDefaultPageup(self) void
```

##### `UnsetPrinttings`

Sets the print settings for @op.

```foundation
fn UnsetPrinttings(self) void
```

#### `IsPrintOperationPreview`

The interface that is used to implement print preview.

```foundation
contract IsPrintOperationPreview
```

Extends: `IsObject`.

Methods:

##### `ConnectGotPageSize`

Emitted once for each page that gets rendered to the preview.

```foundation
fn ConnectGotPageSize(self, $handler fn(PrintContext, PageSetup) void) u64
```

##### `ConnectReady`

The ::ready signal gets emitted once per preview operation, before the
first page is rendered.

```foundation
fn ConnectReady(self, $handler fn(PrintContext) void) u64
```

##### `EndPreview`

Ends a preview.

```foundation
fn EndPreview(self) void
```

##### `IsSelected`

Returns whether the given page is included in the set of pages that have
been selected for printing.

```foundation
fn IsSelected(self, pageNr i32) bool
```

##### `RenderPage`

Renders a page to the preview.

```foundation
fn RenderPage(self, pageNr i32) void
```

#### `IsPrintSettings`

Collects the settings of a print dialog in a system-independent way.

```foundation
contract IsPrintSettings
```

Extends: `IsObject`.

Methods:

##### `Copy`

Copies a `SitPrintSettings` object.

```foundation
fn Copy(self) PrintSettings
```

##### `Foreach`

Calls @func for each key-value pair of @settings.

```foundation
fn Foreach(self, $func fn(String, String) void) void
```

##### `Get`

Looks up the string value associated with @key.

```foundation
fn Get(self, key String) String
```

##### `GetBool`

Returns the boolean represented by the value that is associated with
@key.

```foundation
fn GetBool(self, key String) bool
```

##### `GetCollate`

Gets the value of %SIT_PRINT_SETTINGS_COLLATE.

```foundation
fn GetCollate(self) bool
```

##### `GetDefaultSource`

Gets the value of %SIT_PRINT_SETTINGS_DEFAULT_SOURCE.

```foundation
fn GetDefaultSource(self) String
```

##### `GetDither`

Gets the value of %SIT_PRINT_SETTINGS_DITHER.

```foundation
fn GetDither(self) String
```

##### `GetDouble`

Returns the double value associated with @key, or 0.

```foundation
fn GetDouble(self, key String) f64
```

##### `GetDoubleWithDefault`

Returns the floating point number represented by the value that is
associated with @key, or @default_val if the value does not represent a
floating point number.

```foundation
fn GetDoubleWithDefault(self, key String, def f64) f64
```

##### `GetDuplex`

Gets the value of %SIT_PRINT_SETTINGS_DUPLEX.

```foundation
fn GetDuplex(self) PrintDuplex
```

##### `GetFinishings`

Gets the value of %SIT_PRINT_SETTINGS_FINISHINGS.

```foundation
fn GetFinishings(self) String
```

##### `GetInt`

Returns the integer value of @key, or 0.

```foundation
fn GetInt(self, key String) i32
```

##### `GetIntWithDefault`

Returns the value of @key, interpreted as an integer, or the default
value.

```foundation
fn GetIntWithDefault(self, key String, def i32) i32
```

##### `GetLength`

Returns the value associated with @key, interpreted as a length.

```foundation
fn GetLength(self, key String, unit Unit) f64
```

##### `GetMediaType`

Gets the value of %SIT_PRINT_SETTINGS_MEDIA_TYPE.

```foundation
fn GetMediaType(self) String
```

##### `GetNCopies`

Gets the value of %SIT_PRINT_SETTINGS_N_COPIES.

```foundation
fn GetNCopies(self) i32
```

##### `GetNumberUp`

Gets the value of %SIT_PRINT_SETTINGS_NUMBER_UP.

```foundation
fn GetNumberUp(self) i32
```

##### `GetNumberUpLayout`

Gets the value of %SIT_PRINT_SETTINGS_NUMBER_UP_LAYOUT.

```foundation
fn GetNumberUpLayout(self) NumberUpLayout
```

##### `GetOrientation`

Get the value of %SIT_PRINT_SETTINGS_ORIENTATION, converted to a
`SitPageOrientation`.

```foundation
fn GetOrientation(self) PageOrientation
```

##### `GetOutputBin`

Gets the value of %SIT_PRINT_SETTINGS_OUTPUT_BIN.

```foundation
fn GetOutputBin(self) String
```

##### `GetPageSet`

Gets the value of %SIT_PRINT_SETTINGS_PAGE_SET.

```foundation
fn GetPageSet(self) PageSet
```

##### `GetPaperHeight`

Gets the value of %SIT_PRINT_SETTINGS_PAPER_HEIGHT, converted to @unit.

```foundation
fn GetPaperHeight(self, unit Unit) f64
```

##### `GetPaperSize`

Gets the value of %SIT_PRINT_SETTINGS_PAPER_FORMAT, converted to a
`SitPaperSize`.

```foundation
fn GetPaperSize(self) Option<PaperSize>
```

##### `GetPaperWidth`

Gets the value of %SIT_PRINT_SETTINGS_PAPER_WIDTH, converted to @unit.

```foundation
fn GetPaperWidth(self, unit Unit) f64
```

##### `GetPrintPages`

Gets the value of %SIT_PRINT_SETTINGS_PRINT_PAGES.

```foundation
fn GetPrintPages(self) PrintPages
```

##### `GetPrinter`

Convenience function to obtain the value of %SIT_PRINT_SETTINGS_PRINTER.

```foundation
fn GetPrinter(self) String
```

##### `GetPrinterLpi`

Gets the value of %SIT_PRINT_SETTINGS_PRINTER_LPI.

```foundation
fn GetPrinterLpi(self) f64
```

##### `GetQuality`

Gets the value of %SIT_PRINT_SETTINGS_QUALITY.

```foundation
fn GetQuality(self) PrintQuality
```

##### `GetResolution`

Gets the value of %SIT_PRINT_SETTINGS_RESOLUTION.

```foundation
fn GetResolution(self) i32
```

##### `GetResolutionX`

Gets the value of %SIT_PRINT_SETTINGS_RESOLUTION_X.

```foundation
fn GetResolutionX(self) i32
```

##### `GetResolutionY`

Gets the value of %SIT_PRINT_SETTINGS_RESOLUTION_Y.

```foundation
fn GetResolutionY(self) i32
```

##### `GetReverse`

Gets the value of %SIT_PRINT_SETTINGS_REVERSE.

```foundation
fn GetReverse(self) bool
```

##### `GetScale`

Gets the value of %SIT_PRINT_SETTINGS_SCALE.

```foundation
fn GetScale(self) f64
```

##### `GetUseColor`

Gets the value of %SIT_PRINT_SETTINGS_USE_COLOR.

```foundation
fn GetUseColor(self) bool
```

##### `HasKey`

Returns true, if a value is associated with @key.

```foundation
fn HasKey(self, key String) bool
```

##### `LoadFile`

Reads the print settings from @file_name.

```foundation
fn LoadFile(self, fileName String) Result<bool, Error>
```

##### `Set`

Associates @value with @key.

```foundation
fn Set(self, key String, valueValue String) void
```

##### `SetBool`

Sets @key to a boolean value.

```foundation
fn SetBool(self, key String, valueValue bool) void
```

##### `SetCollate`

Sets the value of %SIT_PRINT_SETTINGS_COLLATE.

```foundation
fn SetCollate(self, collate bool) void
```

##### `SetDefaultSource`

Sets the value of %SIT_PRINT_SETTINGS_DEFAULT_SOURCE.

```foundation
fn SetDefaultSource(self, defaultSource String) void
```

##### `SetDither`

Sets the value of %SIT_PRINT_SETTINGS_DITHER.

```foundation
fn SetDither(self, dither String) void
```

##### `SetDouble`

Sets @key to a double value.

```foundation
fn SetDouble(self, key String, valueValue f64) void
```

##### `SetDuplex`

Sets the value of %SIT_PRINT_SETTINGS_DUPLEX.

```foundation
fn SetDuplex(self, duplex PrintDuplex) void
```

##### `SetFinishings`

Sets the value of %SIT_PRINT_SETTINGS_FINISHINGS.

```foundation
fn SetFinishings(self, finishings String) void
```

##### `SetInt`

Sets @key to an integer value.

```foundation
fn SetInt(self, key String, valueValue i32) void
```

##### `SetLength`

Associates a length in units of @unit with @key.

```foundation
fn SetLength(self, key String, valueValue f64, unit Unit) void
```

##### `SetMediaType`

Sets the value of %SIT_PRINT_SETTINGS_MEDIA_TYPE.

```foundation
fn SetMediaType(self, mediaType String) void
```

##### `SetNCopies`

Sets the value of %SIT_PRINT_SETTINGS_N_COPIES.

```foundation
fn SetNCopies(self, numCopies i32) void
```

##### `SetNumberUp`

Sets the value of %SIT_PRINT_SETTINGS_NUMBER_UP.

```foundation
fn SetNumberUp(self, numberUp i32) void
```

##### `SetNumberUpLayout`

Sets the value of %SIT_PRINT_SETTINGS_NUMBER_UP_LAYOUT.

```foundation
fn SetNumberUpLayout(self, numberUpLayout NumberUpLayout) void
```

##### `SetOrientation`

Sets the value of %SIT_PRINT_SETTINGS_ORIENTATION.

```foundation
fn SetOrientation(self, orientation PageOrientation) void
```

##### `SetOutputBin`

Sets the value of %SIT_PRINT_SETTINGS_OUTPUT_BIN.

```foundation
fn SetOutputBin(self, outputBin String) void
```

##### `SetPageRanges`

Sets the value of %SIT_PRINT_SETTINGS_PAGE_RANGES.

```foundation
fn SetPageRanges(self, pageRanges [PageRange]) void
```

##### `SetPageSet`

Sets the value of %SIT_PRINT_SETTINGS_PAGE_SET.

```foundation
fn SetPageSet(self, pageSet PageSet) void
```

##### `SetPaperHeight`

Sets the value of %SIT_PRINT_SETTINGS_PAPER_HEIGHT.

```foundation
fn SetPaperHeight(self, height f64, unit Unit) void
```

##### `SetPaperSize`

Sets the value of %SIT_PRINT_SETTINGS_PAPER_FORMAT,
%SIT_PRINT_SETTINGS_PAPER_WIDTH and %SIT_PRINT_SETTINGS_PAPER_HEIGHT.

```foundation
fn SetPaperSize(self, paperSize IsPaperSize) void
```

##### `SetPaperWidth`

Sets the value of %SIT_PRINT_SETTINGS_PAPER_WIDTH.

```foundation
fn SetPaperWidth(self, width f64, unit Unit) void
```

##### `SetPrintPages`

Sets the value of %SIT_PRINT_SETTINGS_PRINT_PAGES.

```foundation
fn SetPrintPages(self, pages PrintPages) void
```

##### `SetPrinter`

Convenience function to set %SIT_PRINT_SETTINGS_PRINTER to @printer.

```foundation
fn SetPrinter(self, printer String) void
```

##### `SetPrinterLpi`

Sets the value of %SIT_PRINT_SETTINGS_PRINTER_LPI.

```foundation
fn SetPrinterLpi(self, lpi f64) void
```

##### `SetQuality`

Sets the value of %SIT_PRINT_SETTINGS_QUALITY.

```foundation
fn SetQuality(self, quality PrintQuality) void
```

##### `SetResolution`

Sets the values of %SIT_PRINT_SETTINGS_RESOLUTION,
%SIT_PRINT_SETTINGS_RESOLUTION_X and %SIT_PRINT_SETTINGS_RESOLUTION_Y.

```foundation
fn SetResolution(self, resolution i32) void
```

##### `SetResolutionXy`

Sets the values of %SIT_PRINT_SETTINGS_RESOLUTION,
%SIT_PRINT_SETTINGS_RESOLUTION_X and %SIT_PRINT_SETTINGS_RESOLUTION_Y.

```foundation
fn SetResolutionXy(self, resolutionX i32, resolutionY i32) void
```

##### `SetReverse`

Sets the value of %SIT_PRINT_SETTINGS_REVERSE.

```foundation
fn SetReverse(self, reverse bool) void
```

##### `SetScale`

Sets the value of %SIT_PRINT_SETTINGS_SCALE.

```foundation
fn SetScale(self, scale f64) void
```

##### `SetUseColor`

Sets the value of %SIT_PRINT_SETTINGS_USE_COLOR.

```foundation
fn SetUseColor(self, useColor bool) void
```

##### `ToFile`

This function saves the print settings from @settings to @file_name.

```foundation
fn ToFile(self, fileName String) Result<bool, Error>
```

##### `Unset`

Removes any value associated with @key.

```foundation
fn Unset(self, key String) void
```

#### `IsPrintUnixDialog`

A print dialog for platforms which don’t provide a native print dialog,
like Unix.

```foundation
contract IsPrintUnixDialog
```

Extends: `IsAccessible`, `IsBuildable`, `IsNative`, `IsRoot`, `IsShortcutManager`.

Methods:

##### `AddCustomTab`

Adds a custom tab to the print dialog.

```foundation
fn AddCustomTab(self, child IsWidget, tabLabel IsWidget) void
```

##### `GetCurrentPage`

Gets the current page of the `SitPrintUnixDialog`.

```foundation
fn GetCurrentPage(self) i32
```

##### `GetEmbedPageSetup`

Gets whether to embed the page setup.

```foundation
fn GetEmbedPageSetup(self) bool
```

##### `GetHasSelection`

Gets whether there is a selection.

```foundation
fn GetHasSelection(self) bool
```

##### `GetManualCapabilities`

Gets the capabilities that have been set on this `SitPrintUnixDialog`.

```foundation
fn GetManualCapabilities(self) u32
```

##### `GetPageSetup`

Gets the page setup that is used by the `SitPrintUnixDialog`.

```foundation
fn GetPageSetup(self) PageSetup
```

##### `GetPageSetupSet`

Gets whether a page setup was set by the user.

```foundation
fn GetPageSetupSet(self) bool
```

##### `GetSelectedPrinter`

Gets the currently selected printer.

```foundation
fn GetSelectedPrinter(self) Option<Printer>
```

##### `GetSupportSelection`

Gets whether the print dialog allows user to print a selection.

```foundation
fn GetSupportSelection(self) bool
```

##### `PrintUnixDialogGetSettings`

Gets a new `SitPrintSettings` object that represents the current values
in the print dialog.

```foundation
fn PrintUnixDialogGetSettings(self) PrintSettings
```

##### `SetCurrentPage`

Sets the current page number.

```foundation
fn SetCurrentPage(self, currentPage i32) void
```

##### `SetEmbedPageSetup`

Embed page size combo box and orientation combo box into page setup page.

```foundation
fn SetEmbedPageSetup(self, embed bool) void
```

##### `SetHasSelection`

Sets whether a selection exists.

```foundation
fn SetHasSelection(self, hasSelection bool) void
```

##### `SetManualCapabilities`

This lets you specify the printing capabilities your application
supports.

```foundation
fn SetManualCapabilities(self, capabilities u32) void
```

##### `SetPageSetup`

Sets the page setup of the `SitPrintUnixDialog`.

```foundation
fn SetPageSetup(self, pageSetup IsPageSetup) void
```

##### `SetSettings`

Sets the `SitPrintSettings` for the `SitPrintUnixDialog`.

```foundation
fn SetSettings(self, settings IsPrintSettings) void
```

##### `SetSupportSelection`

Sets whether the print dialog allows user to print a selection.

```foundation
fn SetSupportSelection(self, supportSelection bool) void
```

##### `Unsettings`

Sets the `SitPrintSettings` for the `SitPrintUnixDialog`.

```foundation
fn Unsettings(self) void
```

#### `IsPrinter`

Represents a printer.

```foundation
contract IsPrinter
```

Extends: `IsObject`.

Methods:

##### `AcceptsPdf`

Returns whether the printer accepts input in PDF format.

```foundation
fn AcceptsPdf(self) bool
```

##### `AcceptsPs`

Returns whether the printer accepts input in PostScript format.

```foundation
fn AcceptsPs(self) bool
```

##### `Compare`

Compares two printers.

```foundation
fn Compare(self, b IsPrinter) i32
```

##### `ConnectDetailsAcquired`

Emitted in response to a request for detailed information about a printer
from the print backend.

```foundation
fn ConnectDetailsAcquired(self, $handler fn(bool) void) u64
```

##### `GetCapabilities`

Returns the printer’s capabilities.

```foundation
fn GetCapabilities(self) u32
```

##### `GetDefaultPageSize`

Returns default page size of @printer.

```foundation
fn GetDefaultPageSize(self) PageSetup
```

##### `GetDescription`

Gets the description of the printer.

```foundation
fn GetDescription(self) String
```

##### `GetHardMargins`

Retrieve the hard margins of @printer.

```foundation
fn GetHardMargins(self) Option<PrinterGetHardMarginsResult>
```

##### `GetHardMarginsForPaperSize`

Retrieve the hard margins of @printer for @paper_size.

```foundation
fn GetHardMarginsForPaperSize(self, paperSize IsPaperSize) Option<PrinterGetHardMarginsForPaperSizeResult>
```

##### `GetIconName`

Gets the name of the icon to use for the printer.

```foundation
fn GetIconName(self) String
```

##### `GetJobCount`

Gets the number of jobs currently queued on the printer.

```foundation
fn GetJobCount(self) i32
```

##### `GetLocation`

Returns a description of the location of the printer.

```foundation
fn GetLocation(self) String
```

##### `GetName`

Returns the name of the printer.

```foundation
fn GetName(self) String
```

##### `GetStateMessage`

Returns the state message describing the current state of the printer.

```foundation
fn GetStateMessage(self) String
```

##### `HasDetails`

Returns whether the printer details are available.

```foundation
fn HasDetails(self) bool
```

##### `IsAcceptingJobs`

Returns whether the printer is accepting jobs

```foundation
fn IsAcceptingJobs(self) bool
```

##### `IsActive`

Returns whether the printer is currently active (i.e.

```foundation
fn IsActive(self) bool
```

##### `IsDefault`

Returns whether the printer is the default printer.

```foundation
fn IsDefault(self) bool
```

##### `IsPaused`

Returns whether the printer is currently paused.

```foundation
fn IsPaused(self) bool
```

##### `IsVirtual`

Returns whether the printer is virtual (i.e.

```foundation
fn IsVirtual(self) bool
```

##### `RequestDetails`

Requests the printer details.

```foundation
fn RequestDetails(self) void
```

#### `IsProgressBar`

Displays the progress of a long-running operation.

```foundation
contract IsProgressBar
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleRange`, `IsBuildable`, `IsOrientable`.

Methods:

##### `GetEllipsize`

Returns the ellipsizing position of the progress bar.

```foundation
fn GetEllipsize(self) EllipsizeMode
```

##### `GetFraction`

Returns the current fraction of the task that’s been completed.

```foundation
fn GetFraction(self) f64
```

##### `GetInverted`

Returns whether the progress bar is inverted.

```foundation
fn GetInverted(self) bool
```

##### `GetPulseStep`

Retrieves the pulse step.

```foundation
fn GetPulseStep(self) f64
```

##### `GetShowText`

Returns whether the `SitProgressBar` shows text.

```foundation
fn GetShowText(self) bool
```

##### `GetText`

Retrieves the text that is displayed with the progress bar.

```foundation
fn GetText(self) String
```

##### `Pulse`

Indicates that some progress has been made, but you don’t know how
much.

```foundation
fn Pulse(self) void
```

##### `SetEllipsize`

Sets the mode used to ellipsize the text.

```foundation
fn SetEllipsize(self, mode EllipsizeMode) void
```

##### `SetFraction`

Causes the progress bar to “fill in” the given fraction of the bar.

```foundation
fn SetFraction(self, fraction f64) void
```

##### `SetInverted`

Sets whether the progress bar is inverted.

```foundation
fn SetInverted(self, inverted bool) void
```

##### `SetPulseStep`

Sets the fraction of total progress bar length to move the bouncing
block.

```foundation
fn SetPulseStep(self, fraction f64) void
```

##### `SetShowText`

Sets whether the progress bar will show text next to the bar.

```foundation
fn SetShowText(self, showText bool) void
```

##### `SetText`

Causes the given @text to appear next to the progress bar.

```foundation
fn SetText(self, textValue String) void
```

#### `IsPropertyExpression`

A `GObject` property value in a `SitExpression`.

```foundation
contract IsPropertyExpression
```

Extends: `IsExpression`.

Methods:

##### `GetExpression`

Gets the expression specifying the object of a property expression.

```foundation
fn GetExpression(self) Option<Expression>
```

#### `IsRange`

Base class for widgets which visualize an adjustment.

```foundation
contract IsRange
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleRange`, `IsBuildable`, `IsOrientable`.

Methods:

##### `ConnectAdjustBounds`

Emitted before clamping a value, to give the application a chance to
adjust the bounds.

```foundation
fn ConnectAdjustBounds(self, $handler fn(f64) void) u64
```

##### `ConnectChangeValue`

Emitted when a scroll action is performed on a range.

```foundation
fn ConnectChangeValue(self, $handler fn(ScrollType, f64) bool) u64
```

##### `ConnectMoveSlider`

Virtual function that moves the slider.

```foundation
fn ConnectMoveSlider(self, $handler fn(ScrollType) void) u64
```

##### `ConnectValueChanged`

Emitted when the range value changes.

```foundation
fn ConnectValueChanged(self, $handler fn() void) u64
```

##### `GetAdjustment`

Get the adjustment which is the “model” object for `SitRange`.

```foundation
fn GetAdjustment(self) Adjustment
```

##### `GetFillLevel`

Gets the current position of the fill level indicator.

```foundation
fn GetFillLevel(self) f64
```

##### `GetFlippable`

Gets whether the `SitRange` respects text direction.

```foundation
fn GetFlippable(self) bool
```

##### `GetInverted`

Gets whether the range is inverted.

```foundation
fn GetInverted(self) bool
```

##### `GetRangeRect`

This function returns the area that contains the range’s trough, in
coordinates relative to @range's origin.

```foundation
fn GetRangeRect(self) Rectangle
```

##### `GetRestrictToFillLevel`

Gets whether the range is restricted to the fill level.

```foundation
fn GetRestrictToFillLevel(self) bool
```

##### `GetRoundDigits`

Gets the number of digits to round the value to when it changes.

```foundation
fn GetRoundDigits(self) i32
```

##### `GetShowFillLevel`

Gets whether the range displays the fill level graphically.

```foundation
fn GetShowFillLevel(self) bool
```

##### `GetSliderRange`

This function returns sliders range along the long dimension, in
widget->window coordinates.

```foundation
fn GetSliderRange(self) RangeGetSliderRangeResult
```

##### `GetSliderSizeFixed`

This function is useful mainly for `SitRange` subclasses.

```foundation
fn GetSliderSizeFixed(self) bool
```

##### `GetValue`

Gets the current value of the range.

```foundation
fn GetValue(self) f64
```

##### `SetAdjustment`

Sets the adjustment to be used as the “model” object for the
`SitRange` The adjustment indicates the current range value, the minimum
and maximum range values, the step/page increments used for keybindings
and scrolling, and the page size.

```foundation
fn SetAdjustment(self, adjustment IsAdjustment) void
```

##### `SetFillLevel`

Set the new position of the fill level indicator.

```foundation
fn SetFillLevel(self, fillLevel f64) void
```

##### `SetFlippable`

Sets whether the `SitRange` respects text direction.

```foundation
fn SetFlippable(self, flippable bool) void
```

##### `SetIncrements`

Sets the step and page sizes for the range.

```foundation
fn SetIncrements(self, step f64, page f64) void
```

##### `SetInverted`

Sets whether to invert the range.

```foundation
fn SetInverted(self, setting bool) void
```

##### `SetRange`

Sets the allowable values in the `SitRange`.

```foundation
fn SetRange(self, min f64, max f64) void
```

##### `SetRestrictToFillLevel`

Sets whether the slider is restricted to the fill level.

```foundation
fn SetRestrictToFillLevel(self, restrictToFillLevel bool) void
```

##### `SetRoundDigits`

Sets the number of digits to round the value to when it changes.

```foundation
fn SetRoundDigits(self, roundDigits i32) void
```

##### `SetShowFillLevel`

Sets whether a graphical fill level is show on the trough.

```foundation
fn SetShowFillLevel(self, showFillLevel bool) void
```

##### `SetSliderSizeFixed`

Sets whether the range’s slider has a fixed size, or a size that
depends on its adjustment’s page size.

```foundation
fn SetSliderSizeFixed(self, sizeFixed bool) void
```

##### `SetValue`

Sets the current value of the range.

```foundation
fn SetValue(self, valueValue f64) void
```

#### `IsRecentInfo`

Contains the metadata associated with an item in the recently used files
list.

```foundation
contract IsRecentInfo
```

Methods:

##### `Exists`

Checks whether the resource pointed by @info still exists.

```foundation
fn Exists(self) bool
```

##### `GetAge`

Gets the number of days elapsed since the last update of the resource
pointed by @info.

```foundation
fn GetAge(self) i32
```

##### `GetDescription`

Gets the (short) description of the resource.

```foundation
fn GetDescription(self) String
```

##### `GetDisplayName`

Gets the name of the resource.

```foundation
fn GetDisplayName(self) String
```

##### `GetGicon`

Retrieves the icon associated to the resource MIME type.

```foundation
fn GetGicon(self) Option<Icon>
```

##### `GetMimeType`

Gets the MIME type of the resource.

```foundation
fn GetMimeType(self) String
```

##### `GetPrivateHint`

Gets the value of the “private” flag.

```foundation
fn GetPrivateHint(self) bool
```

##### `GetShortName`

Computes a valid UTF-8 string that can be used as the name of the item in
a menu or list.

```foundation
fn GetShortName(self) String
```

##### `GetUri`

Gets the URI of the resource.

```foundation
fn GetUri(self) String
```

##### `GetUriDisplay`

Gets a displayable version of the resource’s URI.

```foundation
fn GetUriDisplay(self) String
```

##### `HasApplication`

Checks whether an application registered this resource using @app_name.

```foundation
fn HasApplication(self, appName String) bool
```

##### `HasGroup`

Checks whether @group_name appears inside the groups registered for the
recently used item @info.

```foundation
fn HasGroup(self, groupName String) bool
```

##### `IsLocal`

Checks whether the resource is local or not by looking at the scheme of
its URI.

```foundation
fn IsLocal(self) bool
```

##### `LastApplication`

Gets the name of the last application that have registered the recently
used resource represented by @info.

```foundation
fn LastApplication(self) String
```

##### `Match`

Checks whether two `SitRecentInfo` point to the same resource.

```foundation
fn Match(self, infoB IsRecentInfo) bool
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsRecentManager`

Manages and looks up recently used files.

```foundation
contract IsRecentManager
```

Extends: `IsObject`.

Methods:

##### `AddItem`

Adds a new resource, pointed by @uri, into the recently used resources
list.

```foundation
fn AddItem(self, uri String) bool
```

##### `ConnectChanged`

Emitted when the current recently used resources manager changes its
contents.

```foundation
fn ConnectChanged(self, $handler fn() void) u64
```

##### `HasItem`

Checks whether there is a recently used resource registered with @uri
inside the recent manager.

```foundation
fn HasItem(self, uri String) bool
```

##### `LookupItem`

Searches for a URI inside the recently used resources list, and returns a
`SitRecentInfo` containing information about the resource like its MIME
type, or its display name.

```foundation
fn LookupItem(self, uri String) Result<Option<RecentInfo>, Error>
```

##### `MoveItem`

Changes the location of a recently used resource from @uri to @new_uri.

```foundation
fn MoveItem(self, uri String, newUri String) Result<bool, Error>
```

##### `PurgeItems`

Purges every item from the recently used resources list.

```foundation
fn PurgeItems(self) Result<i32, Error>
```

##### `RemoveItem`

Removes a resource pointed by @uri from the recently used resources list
handled by a recent manager.

```foundation
fn RemoveItem(self, uri String) Result<bool, Error>
```

#### `IsRevealer`

Animates the transition of its child from invisible to visible.

```foundation
contract IsRevealer
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetChild`

Gets the child widget of @revealer.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetChildRevealed`

Returns whether the child is fully revealed.

```foundation
fn GetChildRevealed(self) bool
```

##### `GetRevealChild`

Returns whether the child is currently revealed.

```foundation
fn GetRevealChild(self) bool
```

##### `GetTransitionDuration`

Returns the amount of time (in milliseconds) that transitions will take.

```foundation
fn GetTransitionDuration(self) u32
```

##### `GetTransitionType`

Gets the type of animation that will be used for transitions in
@revealer.

```foundation
fn GetTransitionType(self) RevealerTransitionType
```

##### `SetChild`

Sets the child widget of @revealer.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetRevealChild`

Tells the `SitRevealer` to reveal or conceal its child.

```foundation
fn SetRevealChild(self, revealChild bool) void
```

##### `SetTransitionDuration`

Sets the duration that transitions will take.

```foundation
fn SetTransitionDuration(self, duration u32) void
```

##### `SetTransitionType`

Sets the type of animation that will be used for transitions in
@revealer.

```foundation
fn SetTransitionType(self, transition RevealerTransitionType) void
```

##### `UnsetChild`

Sets the child widget of @revealer.

```foundation
fn UnsetChild(self) void
```

#### `IsRoot`

An interface for widgets that can act as the root of a widget hierarchy.

```foundation
contract IsRoot
```

Extends: `IsObject`, `IsNative`, `IsWidget`.

Methods:

##### `RootGetDisplay`

Returns the display that this `SitRoot` is on.

```foundation
fn RootGetDisplay(self) Display
```

##### `RootGetFocus`

Retrieves the current focused widget within the root.

```foundation
fn RootGetFocus(self) Option<Widget>
```

##### `RootSetFocus`

If @focus is not the current focus widget, and is focusable, sets it as
the focus widget for the root.

```foundation
fn RootSetFocus(self, focus IsWidget) void
```

##### `UnsetRootFocus`

If @focus is not the current focus widget, and is focusable, sets it as
the focus widget for the root.

```foundation
fn UnsetRootFocus(self) void
```

#### `IsScale`

Allows to select a numeric value with a slider control.

```foundation
contract IsScale
```

Extends: `IsRange`, `IsAccessible`, `IsAccessibleRange`, `IsBuildable`, `IsOrientable`.

Methods:

##### `AddMark`

Adds a mark at @value.

```foundation
fn AddMark(self, valueValue f64, position PositionType, markup String) void
```

##### `ClearMarks`

Removes any marks that have been added.

```foundation
fn ClearMarks(self) void
```

##### `GetDigits`

Gets the number of decimal places that are displayed in the value.

```foundation
fn GetDigits(self) i32
```

##### `GetDrawValue`

Returns whether the current value is displayed as a string next to the
slider.

```foundation
fn GetDrawValue(self) bool
```

##### `GetHasOrigin`

Returns whether the scale has an origin.

```foundation
fn GetHasOrigin(self) bool
```

##### `GetLayoutOffsets`

Obtains the coordinates where the scale will draw the `PangoLayout`
representing the text in the scale.

```foundation
fn GetLayoutOffsets(self) ScaleGetLayoutOffsetsResult
```

##### `GetValuePos`

Gets the position in which the current value is displayed.

```foundation
fn GetValuePos(self) PositionType
```

##### `SetDigits`

Sets the number of decimal places that are displayed in the value.

```foundation
fn SetDigits(self, digits i32) void
```

##### `SetDrawValue`

Specifies whether the current value is displayed as a string next to the
slider.

```foundation
fn SetDrawValue(self, drawValue bool) void
```

##### `SetHasOrigin`

Sets whether the scale has an origin.

```foundation
fn SetHasOrigin(self, hasOrigin bool) void
```

##### `SetValuePos`

Sets the position in which the current value is displayed.

```foundation
fn SetValuePos(self, pos PositionType) void
```

#### `IsScaleButton`

Provides a button which pops up a scale widget.

```foundation
contract IsScaleButton
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleRange`, `IsBuildable`, `IsOrientable`.

Methods:

##### `ConnectPopdown`

Emitted to dismiss the popup.

```foundation
fn ConnectPopdown(self, $handler fn() void) u64
```

##### `ConnectPopup`

Emitted to popup the scale widget.

```foundation
fn ConnectPopup(self, $handler fn() void) u64
```

##### `ConnectValueChanged`

Emitted when the value field has changed.

```foundation
fn ConnectValueChanged(self, $handler fn(f64) void) u64
```

##### `GetActive`

Queries a `SitScaleButton` and returns its current state.

```foundation
fn GetActive(self) bool
```

##### `GetAdjustment`

Gets the `SitAdjustment` associated with the `SitScaleButton`’s scale.

```foundation
fn GetAdjustment(self) Adjustment
```

##### `GetHasFrame`

Returns whether the button has a frame.

```foundation
fn GetHasFrame(self) bool
```

##### `GetMinusButton`

Retrieves the minus button of the `SitScaleButton`.

```foundation
fn GetMinusButton(self) Button
```

##### `GetPlusButton`

Retrieves the plus button of the `SitScaleButton.`

```foundation
fn GetPlusButton(self) Button
```

##### `GetPopup`

Retrieves the popup of the `SitScaleButton`.

```foundation
fn GetPopup(self) Widget
```

##### `GetValue`

Gets the current value of the scale button.

```foundation
fn GetValue(self) f64
```

##### `SetAdjustment`

Sets the `SitAdjustment` to be used as a model for the
`SitScaleButton`’s scale.

```foundation
fn SetAdjustment(self, adjustment IsAdjustment) void
```

##### `SetHasFrame`

Sets the style of the button.

```foundation
fn SetHasFrame(self, hasFrame bool) void
```

##### `SetIcons`

Sets the icons to be used by the scale button.

```foundation
fn SetIcons(self, icons [String]) void
```

##### `SetValue`

Sets the current value of the scale.

```foundation
fn SetValue(self, valueValue f64) void
```

#### `IsScope`

Operations of Scope.

```foundation
contract IsScope
```

Extends: `IsObject`.

Methods:

##### `Cancel`

Calls sit_scope_cancel.

```foundation
fn Cancel(self) void
```

##### `GetCancellable`

Calls sit_scope_get_cancellable.

```foundation
fn GetCancellable(self) Cancellable
```

##### `IsCancelled`

Calls sit_scope_is_cancelled.

```foundation
fn IsCancelled(self) bool
```

#### `IsScrollInfo`

Provides detailed information on how a scroll operation should be performed.

```foundation
contract IsScrollInfo
```

Methods:

##### `GetEnableHorizontal`

Checks if horizontal scrolling is enabled.

```foundation
fn GetEnableHorizontal(self) bool
```

##### `GetEnableVertical`

Checks if vertical scrolling is enabled.

```foundation
fn GetEnableVertical(self) bool
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `SetEnableHorizontal`

Turns horizontal scrolling on or off.

```foundation
fn SetEnableHorizontal(self, horizontal bool) void
```

##### `SetEnableVertical`

Turns vertical scrolling on or off.

```foundation
fn SetEnableVertical(self, vertical bool) void
```

#### `IsScrollable`

An interface for widgets with native scrolling ability.

```foundation
contract IsScrollable
```

Extends: `IsObject`.

Methods:

##### `GetBorder`

Returns the size of a non-scrolling border around the outside of the
scrollable.

```foundation
fn GetBorder(self) Option<Border>
```

##### `GetHadjustment`

Retrieves the `SitAdjustment` used for horizontal scrolling.

```foundation
fn GetHadjustment(self) Option<Adjustment>
```

##### `GetHscrollPolicy`

Gets the horizontal `SitScrollablePolicy`.

```foundation
fn GetHscrollPolicy(self) ScrollablePolicy
```

##### `GetVadjustment`

Retrieves the `SitAdjustment` used for vertical scrolling.

```foundation
fn GetVadjustment(self) Option<Adjustment>
```

##### `GetVscrollPolicy`

Gets the vertical `SitScrollablePolicy`.

```foundation
fn GetVscrollPolicy(self) ScrollablePolicy
```

##### `SetHadjustment`

Sets the horizontal adjustment of the `SitScrollable`.

```foundation
fn SetHadjustment(self, hadjustment IsAdjustment) void
```

##### `SetHscrollPolicy`

Sets the `SitScrollablePolicy`.

```foundation
fn SetHscrollPolicy(self, policy ScrollablePolicy) void
```

##### `SetVadjustment`

Sets the vertical adjustment of the `SitScrollable`.

```foundation
fn SetVadjustment(self, vadjustment IsAdjustment) void
```

##### `SetVscrollPolicy`

Sets the `SitScrollablePolicy`.

```foundation
fn SetVscrollPolicy(self, policy ScrollablePolicy) void
```

##### `UnsetHadjustment`

Sets the horizontal adjustment of the `SitScrollable`.

```foundation
fn UnsetHadjustment(self) void
```

##### `UnsetVadjustment`

Sets the vertical adjustment of the `SitScrollable`.

```foundation
fn UnsetVadjustment(self) void
```

#### `IsScrollbar`

Shows a horizontal or vertical scrollbar.

```foundation
contract IsScrollbar
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleRange`, `IsBuildable`, `IsOrientable`.

Methods:

##### `GetAdjustment`

Returns the scrollbar's adjustment.

```foundation
fn GetAdjustment(self) Adjustment
```

##### `SetAdjustment`

Makes the scrollbar use the given adjustment.

```foundation
fn SetAdjustment(self, adjustment IsAdjustment) void
```

##### `UnsetAdjustment`

Makes the scrollbar use the given adjustment.

```foundation
fn UnsetAdjustment(self) void
```

#### `IsScrolledWindow`

Makes its child scrollable.

```foundation
contract IsScrolledWindow
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `ConnectEdgeOvershot`

Emitted whenever user initiated scrolling makes the scrolled window
firmly surpass the limits defined by the adjustment in that orientation.

```foundation
fn ConnectEdgeOvershot(self, $handler fn(PositionType) void) u64
```

##### `ConnectEdgeReached`

Emitted whenever user-initiated scrolling makes the scrolled window
exactly reach the lower or upper limits defined by the adjustment in that
orientation.

```foundation
fn ConnectEdgeReached(self, $handler fn(PositionType) void) u64
```

##### `ConnectMoveFocusOut`

Emitted when focus is moved away from the scrolled window by a
keybinding.

```foundation
fn ConnectMoveFocusOut(self, $handler fn(DirectionType) void) u64
```

##### `ConnectScrollChild`

Emitted when a keybinding that scrolls is pressed.

```foundation
fn ConnectScrollChild(self, $handler fn(ScrollType, bool) bool) u64
```

##### `GetChild`

Gets the child widget of @scrolled_window.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetHadjustment`

Returns the horizontal scrollbar’s adjustment.

```foundation
fn GetHadjustment(self) Adjustment
```

##### `GetHasFrame`

Gets whether the scrolled window draws a frame.

```foundation
fn GetHasFrame(self) bool
```

##### `GetHscrollbar`

Returns the horizontal scrollbar of @scrolled_window.

```foundation
fn GetHscrollbar(self) Widget
```

##### `GetKineticScrolling`

Returns the specified kinetic scrolling behavior.

```foundation
fn GetKineticScrolling(self) bool
```

##### `GetMaxContentHeight`

Returns the maximum content height set.

```foundation
fn GetMaxContentHeight(self) i32
```

##### `GetMaxContentWidth`

Returns the maximum content width set.

```foundation
fn GetMaxContentWidth(self) i32
```

##### `GetMinContentHeight`

Gets the minimal content height of @scrolled_window.

```foundation
fn GetMinContentHeight(self) i32
```

##### `GetMinContentWidth`

Gets the minimum content width of @scrolled_window.

```foundation
fn GetMinContentWidth(self) i32
```

##### `GetOverlayScrolling`

Returns whether overlay scrolling is enabled for this scrolled window.

```foundation
fn GetOverlayScrolling(self) bool
```

##### `GetPlacement`

Gets the placement of the contents with respect to the scrollbars.

```foundation
fn GetPlacement(self) CornerType
```

##### `GetPolicy`

Retrieves the current policy values for the horizontal and vertical
scrollbars.

```foundation
fn GetPolicy(self) ScrolledWindowGetPolicyResult
```

##### `GetPropagateNaturalHeight`

Reports whether the natural height of the child will be calculated and
propagated through the scrolled window’s requested natural height.

```foundation
fn GetPropagateNaturalHeight(self) bool
```

##### `GetPropagateNaturalWidth`

Reports whether the natural width of the child will be calculated and
propagated through the scrolled window’s requested natural width.

```foundation
fn GetPropagateNaturalWidth(self) bool
```

##### `GetVadjustment`

Returns the vertical scrollbar’s adjustment.

```foundation
fn GetVadjustment(self) Adjustment
```

##### `GetVscrollbar`

Returns the vertical scrollbar of @scrolled_window.

```foundation
fn GetVscrollbar(self) Widget
```

##### `SetChild`

Sets the child widget of @scrolled_window.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetHadjustment`

Sets the `SitAdjustment` for the horizontal scrollbar.

```foundation
fn SetHadjustment(self, hadjustment IsAdjustment) void
```

##### `SetHasFrame`

Changes the frame drawn around the contents of @scrolled_window.

```foundation
fn SetHasFrame(self, hasFrame bool) void
```

##### `SetKineticScrolling`

Turns kinetic scrolling on or off.

```foundation
fn SetKineticScrolling(self, kineticScrolling bool) void
```

##### `SetMaxContentHeight`

Sets the maximum height that @scrolled_window should keep visible.

```foundation
fn SetMaxContentHeight(self, height i32) void
```

##### `SetMaxContentWidth`

Sets the maximum width that @scrolled_window should keep visible.

```foundation
fn SetMaxContentWidth(self, width i32) void
```

##### `SetMinContentHeight`

Sets the minimum height that @scrolled_window should keep visible.

```foundation
fn SetMinContentHeight(self, height i32) void
```

##### `SetMinContentWidth`

Sets the minimum width that @scrolled_window should keep visible.

```foundation
fn SetMinContentWidth(self, width i32) void
```

##### `SetOverlayScrolling`

Enables or disables overlay scrolling for this scrolled window.

```foundation
fn SetOverlayScrolling(self, overlayScrolling bool) void
```

##### `SetPlacement`

Sets the placement of the contents with respect to the scrollbars for the
scrolled window.

```foundation
fn SetPlacement(self, windowPlacement CornerType) void
```

##### `SetPolicy`

Sets the scrollbar policy for the horizontal and vertical scrollbars.

```foundation
fn SetPolicy(self, hscrollbarPolicy PolicyType, vscrollbarPolicy PolicyType) void
```

##### `SetPropagateNaturalHeight`

Sets whether the natural height of the child should be calculated and
propagated through the scrolled window’s requested natural height.

```foundation
fn SetPropagateNaturalHeight(self, propagate bool) void
```

##### `SetPropagateNaturalWidth`

Sets whether the natural width of the child should be calculated and
propagated through the scrolled window’s requested natural width.

```foundation
fn SetPropagateNaturalWidth(self, propagate bool) void
```

##### `SetVadjustment`

Sets the `SitAdjustment` for the vertical scrollbar.

```foundation
fn SetVadjustment(self, vadjustment IsAdjustment) void
```

##### `UnsetChild`

Sets the child widget of @scrolled_window.

```foundation
fn UnsetChild(self) void
```

##### `UnsetHadjustment`

Sets the `SitAdjustment` for the horizontal scrollbar.

```foundation
fn UnsetHadjustment(self) void
```

##### `UnsetPlacement`

Unsets the placement of the contents with respect to the scrollbars.

```foundation
fn UnsetPlacement(self) void
```

##### `UnsetVadjustment`

Sets the `SitAdjustment` for the vertical scrollbar.

```foundation
fn UnsetVadjustment(self) void
```

#### `IsSearchBar`

Reveals a search entry when search is started.

```foundation
contract IsSearchBar
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `ConnectEntry`

Connects the `SitEditable` widget passed as the one to be used in this
search bar.

```foundation
fn ConnectEntry(self, entry IsEditable) void
```

##### `GetChild`

Gets the child widget of @bar.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetKeyCaptureWidget`

Gets the widget that @bar is capturing key events from.

```foundation
fn GetKeyCaptureWidget(self) Option<Widget>
```

##### `GetSearchMode`

Returns whether the search mode is on or off.

```foundation
fn GetSearchMode(self) bool
```

##### `GetShowCloseButton`

Returns whether the close button is shown.

```foundation
fn GetShowCloseButton(self) bool
```

##### `SetChild`

Sets the child widget of @bar.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetKeyCaptureWidget`

Sets @widget as the widget that @bar will capture key events from.

```foundation
fn SetKeyCaptureWidget(self, widget IsWidget) void
```

##### `SetSearchMode`

Switches the search mode on or off.

```foundation
fn SetSearchMode(self, searchMode bool) void
```

##### `SetShowCloseButton`

Shows or hides the close button.

```foundation
fn SetShowCloseButton(self, visible bool) void
```

##### `UnsetChild`

Sets the child widget of @bar.

```foundation
fn UnsetChild(self) void
```

##### `UnsetKeyCaptureWidget`

Sets @widget as the widget that @bar will capture key events from.

```foundation
fn UnsetKeyCaptureWidget(self) void
```

#### `IsSearchEntry`

A single-line text entry widget for use as a search entry.

```foundation
contract IsSearchEntry
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsEditable`.

Methods:

##### `ConnectActivate`

Emitted when the entry is activated.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `ConnectNextMatch`

Emitted when the user initiates a move to the next match for the current
search string.

```foundation
fn ConnectNextMatch(self, $handler fn() void) u64
```

##### `ConnectPreviousMatch`

Emitted when the user initiates a move to the previous match for the
current search string.

```foundation
fn ConnectPreviousMatch(self, $handler fn() void) u64
```

##### `ConnectSearchChanged`

Emitted with a delay.

```foundation
fn ConnectSearchChanged(self, $handler fn() void) u64
```

##### `ConnectSearchStarted`

Emitted when the user initiated a search on the entry.

```foundation
fn ConnectSearchStarted(self, $handler fn() void) u64
```

##### `ConnectStopSearch`

Emitted when the user stops a search via keyboard input.

```foundation
fn ConnectStopSearch(self, $handler fn() void) u64
```

##### `GetInputHints`

Gets the input purpose for @entry.

```foundation
fn GetInputHints(self) u32
```

##### `GetInputPurpose`

Gets the input purpose of @entry.

```foundation
fn GetInputPurpose(self) InputPurpose
```

##### `GetKeyCaptureWidget`

Gets the widget that @entry is capturing key events from.

```foundation
fn GetKeyCaptureWidget(self) Option<Widget>
```

##### `GetPlaceholderText`

Gets the placeholder text associated with @entry.

```foundation
fn GetPlaceholderText(self) String
```

##### `GetSearchDelay`

Get the delay to be used between the last keypress and the
[signal@Sit.SearchEntry::search-changed] signal being emitted.

```foundation
fn GetSearchDelay(self) u32
```

##### `SetInputHints`

Sets the input hints for @entry.

```foundation
fn SetInputHints(self, hints u32) void
```

##### `SetInputPurpose`

Sets the input purpose of @entry.

```foundation
fn SetInputPurpose(self, purpose InputPurpose) void
```

##### `SetKeyCaptureWidget`

Sets @widget as the widget that @entry will capture key events from.

```foundation
fn SetKeyCaptureWidget(self, widget IsWidget) void
```

##### `SetPlaceholderText`

Sets the placeholder text associated with @entry.

```foundation
fn SetPlaceholderText(self, textValue String) void
```

##### `SetSearchDelay`

Set the delay to be used between the last keypress and the
[signal@Sit.SearchEntry::search-changed] signal being emitted.

```foundation
fn SetSearchDelay(self, delay u32) void
```

##### `UnsetKeyCaptureWidget`

Sets @widget as the widget that @entry will capture key events from.

```foundation
fn UnsetKeyCaptureWidget(self) void
```

#### `IsSectionModel`

An interface that adds support for sections to list models.

```foundation
contract IsSectionModel
```

Extends: `IsObject`, `IsListModel`.

Methods:

##### `ConnectSectionsChanged`

Emitted when the start-of-section state of some of the items in @model
changes.

```foundation
fn ConnectSectionsChanged(self, $handler fn(u32, u32) void) u64
```

##### `GetSection`

Query the section that covers the given position.

```foundation
fn GetSection(self, position u32) SectionModelGetSectionResult
```

##### `SectionsChanged`

This function emits the [signal@Sit.SectionModel::sections-changed]
signal to notify about changes to sections.

```foundation
fn SectionsChanged(self, position u32, nItems u32) void
```

#### `IsSelectionModel`

An interface that adds support for selection to list models.

```foundation
contract IsSelectionModel
```

Extends: `IsObject`, `IsListModel`.

Methods:

##### `ConnectSelectionChanged`

Emitted when the selection state of some of the items in @model changes.

```foundation
fn ConnectSelectionChanged(self, $handler fn(u32, u32) void) u64
```

##### `GetSelection`

Gets the set containing all currently selected items in the model.

```foundation
fn GetSelection(self) Bitset
```

##### `GetSelectionInRange`

Gets the set of selected items in a range.

```foundation
fn GetSelectionInRange(self, position u32, nItems u32) Bitset
```

##### `IsSelected`

Checks if the given item is selected.

```foundation
fn IsSelected(self, position u32) bool
```

##### `SelectAll`

Requests to select all items in the model.

```foundation
fn SelectAll(self) bool
```

##### `SelectItem`

Requests to select an item in the model.

```foundation
fn SelectItem(self, position u32, unselectRest bool) bool
```

##### `SelectRange`

Requests to select a range of items in the model.

```foundation
fn SelectRange(self, position u32, nItems u32, unselectRest bool) bool
```

##### `SelectionChanged`

Helper function for implementations of `SitSelectionModel`.

```foundation
fn SelectionChanged(self, position u32, nItems u32) void
```

##### `SetSelection`

Make selection changes.

```foundation
fn SetSelection(self, selected IsBitset, mask IsBitset) bool
```

##### `UnselectAll`

Requests to unselect all items in the model.

```foundation
fn UnselectAll(self) bool
```

##### `UnselectItem`

Requests to unselect an item in the model.

```foundation
fn UnselectItem(self, position u32) bool
```

##### `UnselectRange`

Requests to unselect a range of items in the model.

```foundation
fn UnselectRange(self, position u32, nItems u32) bool
```

#### `IsSeparator`

Draws a horizontal or vertical line to separate other widgets.

```foundation
contract IsSeparator
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsOrientable`.

#### `IsSettings`

Provides a mechanism to share global settings between applications.

```foundation
contract IsSettings
```

Extends: `IsObject`, `IsStyleProvider`.

Methods:

##### `ResetProperty`

Undoes the effect of calling g_object_set() to install an
application-specific value for a setting.

```foundation
fn ResetProperty(self, name String) void
```

#### `IsShortcut`

Describes a keyboard shortcut.

```foundation
contract IsShortcut
```

Extends: `IsObject`.

Methods:

##### `GetAction`

Gets the action that is activated by this shortcut.

```foundation
fn GetAction(self) Option<ShortcutAction>
```

##### `GetTrigger`

Gets the trigger used to trigger @self.

```foundation
fn GetTrigger(self) Option<ShortcutTrigger>
```

##### `SetAction`

Sets the new action for @self to be @action.

```foundation
fn SetAction(self, actionValue IsShortcutAction) void
```

##### `SetTrigger`

Sets the new trigger for @self to be @trigger.

```foundation
fn SetTrigger(self, trigger IsShortcutTrigger) void
```

##### `UnsetAction`

Sets the new action for @self to be @action.

```foundation
fn UnsetAction(self) void
```

##### `UnsetTrigger`

Sets the new trigger for @self to be @trigger.

```foundation
fn UnsetTrigger(self) void
```

#### `IsShortcutAction`

Encodes an action that can be triggered by a keyboard shortcut.

```foundation
contract IsShortcutAction
```

Extends: `IsObject`.

Methods:

##### `ToString`

Prints the given action into a human-readable string.

```foundation
fn ToString(self) String
```

#### `IsShortcutController`

Manages keyboard shortcuts and their activation.

```foundation
contract IsShortcutController
```

Extends: `IsEventController`, `IsListModel`, `IsBuildable`.

Methods:

##### `AddShortcut`

Adds @shortcut to the list of shortcuts handled by @self.

```foundation
fn AddShortcut(self, shortcut IsShortcut) void
```

##### `GetMnemonicsModifiers`

Gets the mnemonics modifiers for when this controller activates its
shortcuts.

```foundation
fn GetMnemonicsModifiers(self) u32
```

##### `GetScope`

Gets the scope for when this controller activates its shortcuts.

```foundation
fn GetScope(self) ShortcutScope
```

##### `RemoveShortcut`

Removes @shortcut from the list of shortcuts handled by @self.

```foundation
fn RemoveShortcut(self, shortcut IsShortcut) void
```

##### `SetMnemonicsModifiers`

Sets the controller to use the given modifier for mnemonics.

```foundation
fn SetMnemonicsModifiers(self, modifiers u32) void
```

##### `SetScope`

Sets the controller to have the given @scope.

```foundation
fn SetScope(self, scope ShortcutScope) void
```

#### `IsShortcutLabel`

`SitShortcutLabel` displays a single keyboard shortcut or gesture.

```foundation
contract IsShortcutLabel
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetAccelerator`

Retrieves the current accelerator of @self.

```foundation
fn GetAccelerator(self) String
```

##### `GetDisabledText`

Retrieves the text that is displayed when no accelerator is set.

```foundation
fn GetDisabledText(self) String
```

##### `SetAccelerator`

Sets the accelerator to be displayed by @self.

```foundation
fn SetAccelerator(self, accelerator String) void
```

##### `SetDisabledText`

Sets the text to be displayed by @self when no accelerator is set.

```foundation
fn SetDisabledText(self, disabledText String) void
```

#### `IsShortcutManager`

An interface that is used to implement shortcut scopes.

```foundation
contract IsShortcutManager
```

Extends: `IsObject`.

#### `IsShortcutTrigger`

Tracks how a `SitShortcut` can be activated.

```foundation
contract IsShortcutTrigger
```

Extends: `IsObject`.

Methods:

##### `Compare`

The types of @trigger1 and @trigger2 are `gconstpointer` only to allow
use of this function as a `GCompareFunc`.

```foundation
fn Compare(self, trigger2 IsShortcutTrigger) i32
```

##### `Equal`

Checks if @trigger1 and @trigger2 trigger under the same conditions.

```foundation
fn Equal(self, trigger2 IsShortcutTrigger) bool
```

##### `Hash`

Generates a hash value for a `SitShortcutTrigger`.

```foundation
fn Hash(self) u32
```

##### `ToLabel`

Gets textual representation for the given trigger.

```foundation
fn ToLabel(self, displayValue IsDisplay) String
```

##### `ToString`

Prints the given trigger into a human-readable string.

```foundation
fn ToString(self) String
```

##### `Trigger`

Checks if the given @event triggers @self.

```foundation
fn Trigger(self, event IsEvent, enableMnemonics bool) KeyMatch
```

#### `IsSignalAction`

Emits a signal on a widget.

```foundation
contract IsSignalAction
```

Extends: `IsShortcutAction`.

Methods:

##### `GetSignalName`

Returns the name of the signal that will be emitted.

```foundation
fn GetSignalName(self) String
```

#### `IsSignalListItemFactory`

Emits signals to manage listitems.

```foundation
contract IsSignalListItemFactory
```

Extends: `IsListItemFactory`.

Methods:

##### `ConnectBind`

Emitted when an object has been bound to an item.

```foundation
fn ConnectBind(self, $handler fn(Object) void) u64
```

##### `ConnectSetup`

Emitted when a newly created listitem needs to be prepared for use.

```foundation
fn ConnectSetup(self, $handler fn(Object) void) u64
```

##### `ConnectTeardown`

Emitted when an object is about to be destroyed.

```foundation
fn ConnectTeardown(self, $handler fn(Object) void) u64
```

##### `ConnectUnbind`

Emitted when an object has been unbound from its item.

```foundation
fn ConnectUnbind(self, $handler fn(Object) void) u64
```

#### `IsSingleSelection`

A selection model that allows selecting a single item.

```foundation
contract IsSingleSelection
```

Extends: `IsObject`, `IsListModel`, `IsSectionModel`, `IsSelectionModel`.

Methods:

##### `GetAutoselect`

Checks if autoselect has been enabled or disabled via
sit_single_selection_set_autoselect().

```foundation
fn GetAutoselect(self) bool
```

##### `GetCanUnselect`

If true, sit_selection_model_unselect_item() is supported and allows
unselecting the selected item.

```foundation
fn GetCanUnselect(self) bool
```

##### `GetModel`

Gets the model that @self is wrapping.

```foundation
fn GetModel(self) Option<ListModel>
```

##### `GetSelected`

Gets the position of the selected item.

```foundation
fn GetSelected(self) u32
```

##### `GetSelectedItem`

Gets the selected item.

```foundation
fn GetSelectedItem(self) Option<Object>
```

##### `SetAutoselect`

Enables or disables autoselect.

```foundation
fn SetAutoselect(self, autoselect bool) void
```

##### `SetCanUnselect`

If true, unselecting the current item via
sit_selection_model_unselect_item() is supported.

```foundation
fn SetCanUnselect(self, canUnselect bool) void
```

##### `SetModel`

Sets the model that @self should wrap.

```foundation
fn SetModel(self, model IsListModel) void
```

##### `SetSelected`

Selects the item at the given position.

```foundation
fn SetSelected(self, position u32) void
```

##### `UnsetModel`

Sets the model that @self should wrap.

```foundation
fn UnsetModel(self) void
```

#### `IsSizeGroup`

Groups widgets together so they all request the same size.

```foundation
contract IsSizeGroup
```

Extends: `IsObject`, `IsBuildable`.

Methods:

##### `AddWidget`

Adds a widget to a `SitSizeGroup`.

```foundation
fn AddWidget(self, widget IsWidget) void
```

##### `GetMode`

Gets the current mode of the size group.

```foundation
fn GetMode(self) SizeGroupMode
```

##### `RemoveWidget`

Removes a widget from a `SitSizeGroup`.

```foundation
fn RemoveWidget(self, widget IsWidget) void
```

##### `SetMode`

Sets the `SitSizeGroupMode` of the size group.

```foundation
fn SetMode(self, mode SizeGroupMode) void
```

#### `IsSliceListModel`

A list model that presents a slice of another model.

```foundation
contract IsSliceListModel
```

Extends: `IsObject`, `IsListModel`, `IsSectionModel`.

Methods:

##### `GetModel`

Gets the model that is currently being used or null if none.

```foundation
fn GetModel(self) Option<ListModel>
```

##### `GetOffset`

Gets the offset set via sit_slice_list_model_set_offset().

```foundation
fn GetOffset(self) u32
```

##### `GetSize`

Gets the size set via sit_slice_list_model_set_size().

```foundation
fn GetSize(self) u32
```

##### `SetModel`

Sets the model to show a slice of.

```foundation
fn SetModel(self, model IsListModel) void
```

##### `SetOffset`

Sets the offset into the original model for this slice.

```foundation
fn SetOffset(self, offset u32) void
```

##### `SetSize`

Sets the maximum size.

```foundation
fn SetSize(self, size u32) void
```

##### `UnsetModel`

Sets the model to show a slice of.

```foundation
fn UnsetModel(self) void
```

#### `IsSortListModel`

A list model that sorts the elements of another model.

```foundation
contract IsSortListModel
```

Extends: `IsObject`, `IsListModel`, `IsSectionModel`.

Methods:

##### `GetIncremental`

Returns whether incremental sorting is enabled.

```foundation
fn GetIncremental(self) bool
```

##### `GetModel`

Gets the model currently sorted or null if none.

```foundation
fn GetModel(self) Option<ListModel>
```

##### `GetPending`

Estimates progress of an ongoing sorting operation.

```foundation
fn GetPending(self) u32
```

##### `GetSectionSorter`

Gets the section sorter that is used to sort items of @self into
sections.

```foundation
fn GetSectionSorter(self) Option<Sorter>
```

##### `GetSorter`

Gets the sorter that is used to sort @self.

```foundation
fn GetSorter(self) Option<Sorter>
```

##### `SetIncremental`

Sets the sort model to do an incremental sort.

```foundation
fn SetIncremental(self, incremental bool) void
```

##### `SetModel`

Sets the model to be sorted.

```foundation
fn SetModel(self, model IsListModel) void
```

##### `SetSectionSorter`

Sets a new section sorter on @self.

```foundation
fn SetSectionSorter(self, sorter IsSorter) void
```

##### `SetSorter`

Sets a new sorter on @self.

```foundation
fn SetSorter(self, sorter IsSorter) void
```

##### `UnsetModel`

Sets the model to be sorted.

```foundation
fn UnsetModel(self) void
```

##### `UnsetSectionSorter`

Sets a new section sorter on @self.

```foundation
fn UnsetSectionSorter(self) void
```

##### `UnsetSorter`

Sets a new sorter on @self.

```foundation
fn UnsetSorter(self) void
```

#### `IsSorter`

Describes sorting criteria for a [class@Sit.SortListModel].

```foundation
contract IsSorter
```

Extends: `IsObject`.

Methods:

##### `Changed`

Notifies all users of the sorter that it has changed.

```foundation
fn Changed(self, change SorterChange) void
```

##### `Compare`

Compares two given items according to the sort order implemented by the
sorter.

```foundation
fn Compare(self, item1 IsObject, item2 IsObject) Ordering
```

##### `ConnectChanged`

Emitted whenever the sorter changed.

```foundation
fn ConnectChanged(self, $handler fn(SorterChange) void) u64
```

##### `GetOrder`

Gets the order that @self conforms to.

```foundation
fn GetOrder(self) SorterOrder
```

#### `IsSpinButton`

Allows to enter or change numeric values.

```foundation
contract IsSpinButton
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleRange`, `IsBuildable`, `IsEditable`, `IsOrientable`.

Methods:

##### `Configure`

Changes the properties of an existing spin button.

```foundation
fn Configure(self, adjustment IsAdjustment, climbRate f64, digits u32) void
```

##### `ConnectActivate`

Emitted when the spin button is activated.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `ConnectChangeValue`

Emitted when the user initiates a value change.

```foundation
fn ConnectChangeValue(self, $handler fn(ScrollType) void) u64
```

##### `ConnectOutput`

Emitted to tweak the formatting of the value for display.

```foundation
fn ConnectOutput(self, $handler fn() bool) u64
```

##### `ConnectValueChanged`

Emitted when the value is changed.

```foundation
fn ConnectValueChanged(self, $handler fn() void) u64
```

##### `ConnectWrapped`

Emitted right after the spinbutton wraps from its maximum to its minimum
value or vice-versa.

```foundation
fn ConnectWrapped(self, $handler fn() void) u64
```

##### `GetActivatesDefault`

Retrieves the value set by [method@Sit.SpinButton.set_activates_default].

```foundation
fn GetActivatesDefault(self) bool
```

##### `GetAdjustment`

Get the adjustment associated with a `SitSpinButton`.

```foundation
fn GetAdjustment(self) Adjustment
```

##### `GetClimbRate`

Returns the acceleration rate for repeated changes.

```foundation
fn GetClimbRate(self) f64
```

##### `GetDigits`

Fetches the precision of @spin_button.

```foundation
fn GetDigits(self) u32
```

##### `GetIncrements`

Gets the current step and page the increments used by @spin_button.

```foundation
fn GetIncrements(self) SpinButtonGetIncrementsResult
```

##### `GetNumeric`

Returns whether non-numeric text can be typed into the spin button.

```foundation
fn GetNumeric(self) bool
```

##### `GetRange`

Gets the range allowed for @spin_button.

```foundation
fn GetRange(self) SpinButtonGetRangeResult
```

##### `GetSnapToTicks`

Returns whether the values are corrected to the nearest step.

```foundation
fn GetSnapToTicks(self) bool
```

##### `GetUpdatePolicy`

Gets the update behavior of a spin button.

```foundation
fn GetUpdatePolicy(self) SpinButtonUpdatePolicy
```

##### `GetValue`

Get the value in the @spin_button.

```foundation
fn GetValue(self) f64
```

##### `GetValueAsInt`

Get the value @spin_button represented as an integer.

```foundation
fn GetValueAsInt(self) i32
```

##### `GetWrap`

Returns whether the spin button’s value wraps around to the opposite
limit when the upper or lower limit of the range is exceeded.

```foundation
fn GetWrap(self) bool
```

##### `SetActivatesDefault`

Sets whether activating the spin button will activate the default widget
for the window containing the spin button.

```foundation
fn SetActivatesDefault(self, activatesDefault bool) void
```

##### `SetAdjustment`

Replaces the `SitAdjustment` associated with @spin_button.

```foundation
fn SetAdjustment(self, adjustment IsAdjustment) void
```

##### `SetClimbRate`

Sets the acceleration rate for repeated changes when you hold down a
button or key.

```foundation
fn SetClimbRate(self, climbRate f64) void
```

##### `SetDigits`

Set the precision to be displayed by @spin_button.

```foundation
fn SetDigits(self, digits u32) void
```

##### `SetIncrements`

Sets the step and page increments for spin_button.

```foundation
fn SetIncrements(self, step f64, page f64) void
```

##### `SetNumeric`

Sets the flag that determines if non-numeric text can be typed into the
spin button.

```foundation
fn SetNumeric(self, numeric bool) void
```

##### `SetRange`

Sets the minimum and maximum allowable values for @spin_button.

```foundation
fn SetRange(self, min f64, max f64) void
```

##### `SetSnapToTicks`

Sets the policy as to whether values are corrected to the nearest step
increment when a spin button is activated after providing an invalid
value.

```foundation
fn SetSnapToTicks(self, snapToTicks bool) void
```

##### `SetUpdatePolicy`

Sets the update behavior of a spin button.

```foundation
fn SetUpdatePolicy(self, policy SpinButtonUpdatePolicy) void
```

##### `SetValue`

Sets the value of @spin_button.

```foundation
fn SetValue(self, valueValue f64) void
```

##### `SetWrap`

Sets the flag that determines if a spin button value wraps around to the
opposite limit when the upper or lower limit of the range is exceeded.

```foundation
fn SetWrap(self, wrap bool) void
```

##### `Spin`

Increment or decrement a spin button’s value in a specified direction
by a specified amount.

```foundation
fn Spin(self, direction SpinType, increment f64) void
```

##### `Update`

Manually force an update of the spin button.

```foundation
fn Update(self) void
```

#### `IsSpinner`

Displays an icon-size spinning animation.

```foundation
contract IsSpinner
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetSpinning`

Returns whether the spinner is spinning.

```foundation
fn GetSpinning(self) bool
```

##### `SetSpinning`

Sets the activity of the spinner.

```foundation
fn SetSpinning(self, spinning bool) void
```

##### `Start`

Starts the animation of the spinner.

```foundation
fn Start(self) void
```

##### `Stop`

Stops the animation of the spinner.

```foundation
fn Stop(self) void
```

#### `IsStack`

Shows one of its children at a time.

```foundation
contract IsStack
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `AddChild`

Adds a child to @stack.

```foundation
fn AddChild(self, child IsWidget) StackPage
```

##### `AddNamed`

Adds a child to @stack.

```foundation
fn AddNamed(self, child IsWidget, name String) StackPage
```

##### `AddTitled`

Adds a child to @stack.

```foundation
fn AddTitled(self, child IsWidget, name String, title String) StackPage
```

##### `GetChildByName`

Finds the child with the name given as the argument.

```foundation
fn GetChildByName(self, name String) Option<Widget>
```

##### `GetHhomogeneous`

Gets whether @stack is horizontally homogeneous.

```foundation
fn GetHhomogeneous(self) bool
```

##### `GetInterpolateSize`

Returns whether the `SitStack` is set up to interpolate between the sizes
of children on page switch.

```foundation
fn GetInterpolateSize(self) bool
```

##### `GetPage`

Returns the `SitStackPage` object for @child.

```foundation
fn GetPage(self, child IsWidget) StackPage
```

##### `GetTransitionDuration`

Returns the amount of time (in milliseconds) that transitions between
pages in @stack will take.

```foundation
fn GetTransitionDuration(self) u32
```

##### `GetTransitionRunning`

Returns whether the @stack is currently in a transition from one page to
another.

```foundation
fn GetTransitionRunning(self) bool
```

##### `GetTransitionType`

Gets the type of animation that will be used for transitions between
pages in @stack.

```foundation
fn GetTransitionType(self) StackTransitionType
```

##### `GetVhomogeneous`

Gets whether @stack is vertically homogeneous.

```foundation
fn GetVhomogeneous(self) bool
```

##### `GetVisibleChild`

Gets the currently visible child of @stack.

```foundation
fn GetVisibleChild(self) Option<Widget>
```

##### `GetVisibleChildName`

Returns the name of the currently visible child of @stack.

```foundation
fn GetVisibleChildName(self) String
```

##### `Remove`

Removes a child widget from @stack.

```foundation
fn Remove(self, child IsWidget) void
```

##### `SetHhomogeneous`

Sets the `SitStack` to be horizontally homogeneous or not.

```foundation
fn SetHhomogeneous(self, hhomogeneous bool) void
```

##### `SetInterpolateSize`

Sets whether or not @stack will interpolate its size when changing the
visible child.

```foundation
fn SetInterpolateSize(self, interpolateSize bool) void
```

##### `SetTransitionDuration`

Sets the duration that transitions between pages in @stack will take.

```foundation
fn SetTransitionDuration(self, duration u32) void
```

##### `SetTransitionType`

Sets the type of animation that will be used for transitions between
pages in @stack.

```foundation
fn SetTransitionType(self, transition StackTransitionType) void
```

##### `SetVhomogeneous`

Sets the `SitStack` to be vertically homogeneous or not.

```foundation
fn SetVhomogeneous(self, vhomogeneous bool) void
```

##### `SetVisibleChild`

Makes @child the visible child of @stack.

```foundation
fn SetVisibleChild(self, child IsWidget) void
```

##### `SetVisibleChildFull`

Makes the child with the given name visible.

```foundation
fn SetVisibleChildFull(self, name String, transition StackTransitionType) void
```

##### `SetVisibleChildName`

Makes the child with the given name visible.

```foundation
fn SetVisibleChildName(self, name String) void
```

#### `IsStackPage`

An auxiliary class used by `SitStack`.

```foundation
contract IsStackPage
```

Extends: `IsObject`, `IsAccessible`.

Methods:

##### `GetChild`

Returns the stack child to which @self belongs.

```foundation
fn GetChild(self) Widget
```

##### `GetIconName`

Returns the icon name of the page.

```foundation
fn GetIconName(self) String
```

##### `GetNeedsAttention`

Returns whether the page is marked as “needs attention”.

```foundation
fn GetNeedsAttention(self) bool
```

##### `GetUseUnderline`

Gets whether underlines in the page title indicate mnemonics.

```foundation
fn GetUseUnderline(self) bool
```

##### `GetVisible`

Returns whether @page is visible in its `SitStack`.

```foundation
fn GetVisible(self) bool
```

##### `SetIconName`

Sets the icon name of the page.

```foundation
fn SetIconName(self, setting String) void
```

##### `SetName`

Sets the name of the page.

```foundation
fn SetName(self, setting String) void
```

##### `SetNeedsAttention`

Sets whether the page is marked as “needs attention”.

```foundation
fn SetNeedsAttention(self, setting bool) void
```

##### `SetTitle`

Sets the page title.

```foundation
fn SetTitle(self, setting String) void
```

##### `SetUseUnderline`

Sets whether underlines in the page title indicate mnemonics.

```foundation
fn SetUseUnderline(self, setting bool) void
```

##### `SetVisible`

Sets whether @page is visible in its `SitStack`.

```foundation
fn SetVisible(self, visible bool) void
```

#### `IsStackSidebar`

Uses a sidebar to switch between `SitStack` pages.

```foundation
contract IsStackSidebar
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetStack`

Retrieves the stack.

```foundation
fn GetStack(self) Option<Stack>
```

##### `SetStack`

Set the `SitStack` associated with this `SitStackSidebar`.

```foundation
fn SetStack(self, stack IsStack) void
```

#### `IsStackSwitcher`

Shows a row of buttons to switch between `SitStack` pages.

```foundation
contract IsStackSwitcher
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsOrientable`.

Methods:

##### `GetStack`

Retrieves the stack.

```foundation
fn GetStack(self) Option<Stack>
```

##### `SetStack`

Sets the stack to control.

```foundation
fn SetStack(self, stack IsStack) void
```

##### `UnsetStack`

Sets the stack to control.

```foundation
fn UnsetStack(self) void
```

#### `IsStream`

Operations of Stream.

```foundation
contract IsStream
```

Extends: `IsObject`.

Methods:

##### `Next`

Only one read can be pending at a time.

```foundation
fn Next(self, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `Push`

Can be called from any thread.

```foundation
fn Push(self, item IsObject) void
```

#### `IsStringFilter`

Determines whether to include items by comparing strings to a fixed search
term.

```foundation
contract IsStringFilter
```

Extends: `IsFilter`.

Methods:

##### `GetExpression`

Gets the expression that the string filter uses to obtain strings from
items.

```foundation
fn GetExpression(self) Option<Expression>
```

##### `GetIgnoreCase`

Returns whether the filter ignores case differences.

```foundation
fn GetIgnoreCase(self) bool
```

##### `GetMatchMode`

Returns the match mode that the filter is using.

```foundation
fn GetMatchMode(self) StringFilterMatchMode
```

##### `GetSearch`

Gets the search term.

```foundation
fn GetSearch(self) String
```

##### `SetExpression`

Sets the expression that the string filter uses to obtain strings from
items.

```foundation
fn SetExpression(self, expression IsExpression) void
```

##### `SetIgnoreCase`

Sets whether the filter ignores case differences.

```foundation
fn SetIgnoreCase(self, ignoreCase bool) void
```

##### `SetMatchMode`

Sets the match mode for the filter.

```foundation
fn SetMatchMode(self, mode StringFilterMatchMode) void
```

##### `SetSearch`

Sets the string to search for.

```foundation
fn SetSearch(self, search String) void
```

##### `UnsetExpression`

Sets the expression that the string filter uses to obtain strings from
items.

```foundation
fn UnsetExpression(self) void
```

#### `IsStringList`

A list model that wraps an array of strings.

```foundation
contract IsStringList
```

Extends: `IsObject`, `IsListModel`, `IsBuildable`.

Methods:

##### `Append`

Appends @string to @self.

```foundation
fn Append(self, string String) void
```

##### `Find`

Gets the position of the @string in @self.

```foundation
fn Find(self, string String) u32
```

##### `GetString`

Gets the string that is at @position in @self.

```foundation
fn GetString(self, position u32) String
```

##### `Remove`

Removes the string at @position from @self.

```foundation
fn Remove(self, position u32) void
```

##### `Splice`

Changes @self by removing @n_removals strings and adding @additions to
it.

```foundation
fn Splice(self, position u32, nRemovals u32, additions [String]) void
```

##### `Take`

Adds @string to self at the end, and takes ownership of it.

```foundation
fn Take(self, string String) void
```

#### `IsStringObject`

The type of items in a `SitStringList`.

```foundation
contract IsStringObject
```

Extends: `IsObject`.

Methods:

##### `GetString`

Returns the string contained in a `SitStringObject`.

```foundation
fn GetString(self) String
```

#### `IsStringSorter`

Sorts items by comparing strings.

```foundation
contract IsStringSorter
```

Extends: `IsSorter`.

Methods:

##### `GetCollation`

Gets which collation method the sorter uses.

```foundation
fn GetCollation(self) Collation
```

##### `GetExpression`

Gets the expression that is evaluated to obtain strings from items.

```foundation
fn GetExpression(self) Option<Expression>
```

##### `GetIgnoreCase`

Gets whether the sorter ignores case differences.

```foundation
fn GetIgnoreCase(self) bool
```

##### `SetCollation`

Sets the collation method to use for sorting.

```foundation
fn SetCollation(self, collation Collation) void
```

##### `SetExpression`

Sets the expression that is evaluated to obtain strings from items.

```foundation
fn SetExpression(self, expression IsExpression) void
```

##### `SetIgnoreCase`

Sets whether the sorter will ignore case differences.

```foundation
fn SetIgnoreCase(self, ignoreCase bool) void
```

##### `UnsetExpression`

Sets the expression that is evaluated to obtain strings from items.

```foundation
fn UnsetExpression(self) void
```

#### `IsStyleContext`

`SitStyleContext` stores styling information affecting a widget.

```foundation
contract IsStyleContext
```

Extends: `IsObject`.

#### `IsStyleProvider`

An interface for style information used by [class@Sit.StyleContext].

```foundation
contract IsStyleProvider
```

Extends: `IsObject`.

Methods:

##### `ConnectSitPrivateChanged`

Connects sit-private-changed.

```foundation
fn ConnectSitPrivateChanged(self, $handler fn() void) u64
```

#### `IsSwitch`

Shows a "light switch" that has two states: on or off.

```foundation
contract IsSwitch
```

Extends: `IsWidget`, `IsAccessible`, `IsActionable`, `IsBuildable`.

Methods:

##### `ConnectActivate`

Emitted to animate the switch.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `ConnectStateSet`

Emitted to change the underlying state.

```foundation
fn ConnectStateSet(self, $handler fn(bool) bool) u64
```

##### `GetActive`

Gets whether the `SitSwitch` is in its “on” or “off” state.

```foundation
fn GetActive(self) bool
```

##### `GetState`

Gets the underlying state of the `SitSwitch`.

```foundation
fn GetState(self) bool
```

##### `SetActive`

Changes the state of @self to the desired one.

```foundation
fn SetActive(self, isActive bool) void
```

##### `SetState`

Sets the underlying state of the `SitSwitch`.

```foundation
fn SetState(self, state bool) void
```

#### `IsText`

A single-line text entry.

```foundation
contract IsText
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleText`, `IsBuildable`, `IsEditable`.

Methods:

##### `ConnectActivate`

Emitted when the user hits the <kbd>Enter</kbd> key.

```foundation
fn ConnectActivate(self, $handler fn() void) u64
```

##### `ConnectBackspace`

Emitted when the user asks for it.

```foundation
fn ConnectBackspace(self, $handler fn() void) u64
```

##### `ConnectCopyClipboard`

Emitted to copy the selection to the clipboard.

```foundation
fn ConnectCopyClipboard(self, $handler fn() void) u64
```

##### `ConnectCutClipboard`

Emitted to cut the selection to the clipboard.

```foundation
fn ConnectCutClipboard(self, $handler fn() void) u64
```

##### `ConnectDeleteFromCursor`

Emitted when the user initiates a text deletion.

```foundation
fn ConnectDeleteFromCursor(self, $handler fn(DeleteType, i32) void) u64
```

##### `ConnectInsertAtCursor`

Emitted when the user initiates the insertion of a fixed string at the
cursor.

```foundation
fn ConnectInsertAtCursor(self, $handler fn(String) void) u64
```

##### `ConnectInsertEmoji`

Emitted to present the Emoji chooser.

```foundation
fn ConnectInsertEmoji(self, $handler fn() void) u64
```

##### `ConnectMoveCursor`

Emitted when the user initiates a cursor movement.

```foundation
fn ConnectMoveCursor(self, $handler fn(MovementStep, i32, bool) void) u64
```

##### `ConnectPasteClipboard`

Emitted to paste the contents of the clipboard.

```foundation
fn ConnectPasteClipboard(self, $handler fn() void) u64
```

##### `ConnectPreeditChanged`

Emitted when the preedit text changes.

```foundation
fn ConnectPreeditChanged(self, $handler fn(String) void) u64
```

##### `ConnectToggleOverwrite`

Emitted to toggle the overwrite mode.

```foundation
fn ConnectToggleOverwrite(self, $handler fn() void) u64
```

##### `GetActivatesDefault`

Returns whether pressing <kbd>Enter</kbd> will activate the default
widget for the window containing the widget.

```foundation
fn GetActivatesDefault(self) bool
```

##### `GetBuffer`

Get the entry buffer object which holds the text for this widget.

```foundation
fn GetBuffer(self) EntryBuffer
```

##### `GetEnableEmojiCompletion`

Returns whether Emoji completion is enabled.

```foundation
fn GetEnableEmojiCompletion(self) bool
```

##### `GetExtraMenu`

Gets the extra menu model of the text widget.

```foundation
fn GetExtraMenu(self) Option<MenuModel>
```

##### `GetInputHints`

Gets the input hints of the text widget.

```foundation
fn GetInputHints(self) u32
```

##### `GetInputPurpose`

Gets the input purpose of the text widget.

```foundation
fn GetInputPurpose(self) InputPurpose
```

##### `GetInvisibleChar`

Retrieves the character displayed when visibility is set to false.

```foundation
fn GetInvisibleChar(self) u32
```

##### `GetMaxLength`

Retrieves the maximum allowed length of the contents.

```foundation
fn GetMaxLength(self) i32
```

##### `GetOverwriteMode`

Gets whether text is overwritten when typing.

```foundation
fn GetOverwriteMode(self) bool
```

##### `GetPlaceholderText`

Retrieves the text that will be displayed when the text widget is empty
and unfocused See [method@Sit.Text.set_placeholder_text].

```foundation
fn GetPlaceholderText(self) String
```

##### `GetPropagateTextWidth`

Returns whether the text widget will grow and shrink with the content.

```foundation
fn GetPropagateTextWidth(self) bool
```

##### `GetTextLength`

Retrieves the length of the contents.

```foundation
fn GetTextLength(self) u16
```

##### `GetTruncateMultiline`

Returns whether pasted text will be truncated to the first line.

```foundation
fn GetTruncateMultiline(self) bool
```

##### `GetVisibility`

Retrieves whether the text is visible.

```foundation
fn GetVisibility(self) bool
```

##### `GrabFocusWithoutSelecting`

Causes the text widget to have the keyboard focus.

```foundation
fn GrabFocusWithoutSelecting(self) bool
```

##### `SetActivatesDefault`

Sets whether pressing <kbd>Enter</kbd> will activate the default widget.

```foundation
fn SetActivatesDefault(self, activates bool) void
```

##### `SetBuffer`

Set the entry buffer object which holds the text for this widget.

```foundation
fn SetBuffer(self, buffer IsEntryBuffer) void
```

##### `SetEnableEmojiCompletion`

Sets whether Emoji completion is enabled.

```foundation
fn SetEnableEmojiCompletion(self, enableEmojiCompletion bool) void
```

##### `SetExtraMenu`

Sets a menu model to add to the context menu of the text widget.

```foundation
fn SetExtraMenu(self, model IsMenuModel) void
```

##### `SetInputHints`

Sets hints that allow input methods to fine-tune their behaviour.

```foundation
fn SetInputHints(self, hints u32) void
```

##### `SetInputPurpose`

Sets the input purpose of the text widget.

```foundation
fn SetInputPurpose(self, purpose InputPurpose) void
```

##### `SetInvisibleChar`

Sets the character to use when in “password mode”.

```foundation
fn SetInvisibleChar(self, ch u32) void
```

##### `SetMaxLength`

Sets the maximum allowed length of the contents.

```foundation
fn SetMaxLength(self, length i32) void
```

##### `SetOverwriteMode`

Sets whether the text is overwritten when typing.

```foundation
fn SetOverwriteMode(self, overwrite bool) void
```

##### `SetPlaceholderText`

Sets the text to be displayed when the text widget is empty and
unfocused.

```foundation
fn SetPlaceholderText(self, textValue String) void
```

##### `SetPropagateTextWidth`

Sets whether the text widget should grow and shrink with the content.

```foundation
fn SetPropagateTextWidth(self, propagateTextWidth bool) void
```

##### `SetTruncateMultiline`

Sets whether pasted text should be truncated to the first line.

```foundation
fn SetTruncateMultiline(self, truncateMultiline bool) void
```

##### `SetVisibility`

Sets whether the contents of the text widget are visible or not.

```foundation
fn SetVisibility(self, visible bool) void
```

##### `UnsetExtraMenu`

Sets a menu model to add to the context menu of the text widget.

```foundation
fn UnsetExtraMenu(self) void
```

##### `UnsetInvisibleChar`

Unsets the invisible char.

```foundation
fn UnsetInvisibleChar(self) void
```

#### `IsTextBuffer`

Stores text and attributes for display in a `SitTextView`.

```foundation
contract IsTextBuffer
```

Extends: `IsObject`.

Methods:

##### `AddSelectionClipboard`

Adds @clipboard to the list of clipboards in which the selection contents
of @buffer are available.

```foundation
fn AddSelectionClipboard(self, clipboard IsClipboard) void
```

##### `BeginIrreversibleAction`

Denotes the beginning of an action that may not be undone.

```foundation
fn BeginIrreversibleAction(self) void
```

##### `BeginUserAction`

Called to indicate that the buffer operations between here and a call to
sit_text_buffer_end_user_action() are part of a single user-visible
operation.

```foundation
fn BeginUserAction(self) void
```

##### `ConnectBeginUserAction`

Emitted at the beginning of a single user-visible operation on a
`SitTextBuffer`.

```foundation
fn ConnectBeginUserAction(self, $handler fn() void) u64
```

##### `ConnectChanged`

Emitted when the content of a `SitTextBuffer` has changed.

```foundation
fn ConnectChanged(self, $handler fn() void) u64
```

##### `ConnectEndUserAction`

Emitted at the end of a single user-visible operation on the
`SitTextBuffer`.

```foundation
fn ConnectEndUserAction(self, $handler fn() void) u64
```

##### `ConnectMarkDeleted`

Emitted as notification after a `SitTextMark` is deleted.

```foundation
fn ConnectMarkDeleted(self, $handler fn(TextMark) void) u64
```

##### `ConnectModifiedChanged`

Emitted when the modified bit of a `SitTextBuffer` flips.

```foundation
fn ConnectModifiedChanged(self, $handler fn() void) u64
```

##### `ConnectPasteDone`

Emitted after paste operation has been completed.

```foundation
fn ConnectPasteDone(self, $handler fn(Clipboard) void) u64
```

##### `ConnectRedo`

Emitted when a request has been made to redo the previously undone
operation.

```foundation
fn ConnectRedo(self, $handler fn() void) u64
```

##### `ConnectUndo`

Emitted when a request has been made to undo the previous operation or
set of operations that have been grouped together.

```foundation
fn ConnectUndo(self, $handler fn() void) u64
```

##### `CopyClipboard`

Copies the currently-selected text to a clipboard.

```foundation
fn CopyClipboard(self, clipboard IsClipboard) void
```

##### `CutClipboard`

Copies the currently-selected text to a clipboard, then deletes said text
if it’s editable.

```foundation
fn CutClipboard(self, clipboard IsClipboard, defaultEditable bool) void
```

##### `DeleteMark`

Deletes @mark, so that it’s no longer located anywhere in the buffer.

```foundation
fn DeleteMark(self, mark IsTextMark) void
```

##### `DeleteMarkByName`

Deletes the mark named @name; the mark must exist.

```foundation
fn DeleteMarkByName(self, name String) void
```

##### `DeleteSelection`

Deletes the range between the “insert” and “selection_bound”
marks, that is, the currently-selected text.

```foundation
fn DeleteSelection(self, interactive bool, defaultEditable bool) bool
```

##### `EndIrreversibleAction`

Denotes the end of an action that may not be undone.

```foundation
fn EndIrreversibleAction(self) void
```

##### `EndUserAction`

Ends a user-visible operation.

```foundation
fn EndUserAction(self) void
```

##### `GetCanRedo`

Gets whether there is a redoable action in the history.

```foundation
fn GetCanRedo(self) bool
```

##### `GetCanUndo`

Gets whether there is an undoable action in the history.

```foundation
fn GetCanUndo(self) bool
```

##### `GetCharCount`

Gets the number of characters in the buffer.

```foundation
fn GetCharCount(self) i32
```

##### `GetEnableUndo`

Gets whether the buffer is saving modifications to the buffer to allow
for undo and redo actions.

```foundation
fn GetEnableUndo(self) bool
```

##### `GetHasSelection`

Indicates whether the buffer has some text currently selected.

```foundation
fn GetHasSelection(self) bool
```

##### `GetInsert`

Returns the mark that represents the cursor (insertion point).

```foundation
fn GetInsert(self) TextMark
```

##### `GetLineCount`

Obtains the number of lines in the buffer.

```foundation
fn GetLineCount(self) i32
```

##### `GetMark`

Returns the mark named @name in buffer @buffer, or null if no such mark
exists in the buffer.

```foundation
fn GetMark(self, name String) Option<TextMark>
```

##### `GetMaxUndoLevels`

Gets the maximum number of undo levels to perform.

```foundation
fn GetMaxUndoLevels(self) u32
```

##### `GetModified`

Indicates whether the buffer has been modified since the last call to
[method@Sit.TextBuffer.set_modified] set the modification flag to false.

```foundation
fn GetModified(self) bool
```

##### `GetSelectionBound`

Returns the mark that represents the selection bound.

```foundation
fn GetSelectionBound(self) TextMark
```

##### `GetSelectionContent`

Get a content provider for this buffer.

```foundation
fn GetSelectionContent(self) ContentProvider
```

##### `GetTagTable`

Get the `SitTextTagTable` associated with this buffer.

```foundation
fn GetTagTable(self) TextTagTable
```

##### `InsertAtCursor`

Inserts @text in @buffer.

```foundation
fn InsertAtCursor(self, textValue String, len i32) void
```

##### `InsertInteractiveAtCursor`

Inserts @text in @buffer.

```foundation
fn InsertInteractiveAtCursor(self, textValue String, len i32, defaultEditable bool) bool
```

##### `Redo`

Redoes the next redoable action on the buffer, if there is one.

```foundation
fn Redo(self) void
```

##### `RemoveCommitNotify`

Removes the `SitTextBufferCommitNotify` handler previously registered
with [method@Sit.TextBuffer.add_commit_notify].

```foundation
fn RemoveCommitNotify(self, commitNotifyHandler u32) void
```

##### `RemoveSelectionClipboard`

Removes a `SitClipboard` added with
[method@Sit.TextBuffer.add_selection_clipboard]

```foundation
fn RemoveSelectionClipboard(self, clipboard IsClipboard) void
```

##### `SetEnableUndo`

Sets whether or not to enable undoable actions in the text buffer.

```foundation
fn SetEnableUndo(self, enableUndo bool) void
```

##### `SetMaxUndoLevels`

Sets the maximum number of undo levels to perform.

```foundation
fn SetMaxUndoLevels(self, maxUndoLevels u32) void
```

##### `SetModified`

Used to keep track of whether the buffer has been modified since the last
time it was saved.

```foundation
fn SetModified(self, setting bool) void
```

##### `SetText`

Deletes current contents of @buffer, and inserts @text instead.

```foundation
fn SetText(self, textValue String, len i32) void
```

##### `Undo`

Undoes the last undoable action on the buffer, if there is one.

```foundation
fn Undo(self) void
```

#### `IsTextChildAnchor`

Marks a spot in a `SitTextBuffer` where child widgets can be “anchored”.

```foundation
contract IsTextChildAnchor
```

Extends: `IsObject`.

Methods:

##### `GetDeleted`

Determines whether a child anchor has been deleted from the buffer.

```foundation
fn GetDeleted(self) bool
```

#### `IsTextMark`

Marks a position in a `SitTextbuffer` that is preserved across modifications.

```foundation
contract IsTextMark
```

Extends: `IsObject`.

Methods:

##### `GetBuffer`

Gets the buffer this mark is located inside.

```foundation
fn GetBuffer(self) Option<TextBuffer>
```

##### `GetDeleted`

Returns true if the mark has been removed from its buffer.

```foundation
fn GetDeleted(self) bool
```

##### `GetLeftGravity`

Determines whether the mark has left gravity.

```foundation
fn GetLeftGravity(self) bool
```

##### `GetName`

Returns the mark name.

```foundation
fn GetName(self) String
```

##### `GetVisible`

Returns true if the mark is visible.

```foundation
fn GetVisible(self) bool
```

##### `SetVisible`

Sets the visibility of @mark.

```foundation
fn SetVisible(self, setting bool) void
```

#### `IsTextTag`

Can be applied to text contained in a `SitTextBuffer`.

```foundation
contract IsTextTag
```

Extends: `IsObject`.

Methods:

##### `Changed`

Emits the [signal@Sit.TextTagTable::tag-changed] signal on the
`SitTextTagTable` where the tag is included.

```foundation
fn Changed(self, sizeChanged bool) void
```

##### `GetPriority`

Get the tag priority.

```foundation
fn GetPriority(self) i32
```

##### `SetPriority`

Sets the priority of a `SitTextTag`.

```foundation
fn SetPriority(self, priority i32) void
```

#### `IsTextTagTable`

Collects the tags in a `SitTextBuffer`.

```foundation
contract IsTextTagTable
```

Extends: `IsObject`, `IsBuildable`.

Methods:

##### `Add`

Add a tag to the table.

```foundation
fn Add(self, tag IsTextTag) bool
```

##### `ConnectTagAdded`

Emitted every time a new tag is added in the `SitTextTagTable`.

```foundation
fn ConnectTagAdded(self, $handler fn(TextTag) void) u64
```

##### `ConnectTagChanged`

Emitted every time a tag in the `SitTextTagTable` changes.

```foundation
fn ConnectTagChanged(self, $handler fn(TextTag, bool) void) u64
```

##### `ConnectTagRemoved`

Emitted every time a tag is removed from the `SitTextTagTable`.

```foundation
fn ConnectTagRemoved(self, $handler fn(TextTag) void) u64
```

##### `Foreach`

Calls @func on each tag in @table, with user data @data.

```foundation
fn Foreach(self, $func fn(TextTag) void) void
```

##### `GetSize`

Returns the size of the table (number of tags)

```foundation
fn GetSize(self) i32
```

##### `Lookup`

Look up a named tag.

```foundation
fn Lookup(self, name String) Option<TextTag>
```

##### `Remove`

Remove a tag from the table.

```foundation
fn Remove(self, tag IsTextTag) void
```

#### `IsTextView`

Displays the contents of a [class@Sit.TextBuffer].

```foundation
contract IsTextView
```

Extends: `IsWidget`, `IsAccessible`, `IsAccessibleText`, `IsBuildable`, `IsScrollable`.

Methods:

##### `AddChildAtAnchor`

Adds a child widget in the text buffer, at the given @anchor.

```foundation
fn AddChildAtAnchor(self, child IsWidget, anchor IsTextChildAnchor) void
```

##### `AddOverlay`

Adds @child at a fixed coordinate in the `SitTextView`'s text window.

```foundation
fn AddOverlay(self, child IsWidget, xpos i32, ypos i32) void
```

##### `BufferToWindowCoords`

Converts buffer coordinates to window coordinates.

```foundation
fn BufferToWindowCoords(self, win TextWindowType, bufferX i32, bufferY i32) TextViewBufferToWindowCoordsResult
```

##### `ConnectBackspace`

Gets emitted when the user asks for it.

```foundation
fn ConnectBackspace(self, $handler fn() void) u64
```

##### `ConnectCopyClipboard`

Gets emitted to copy the selection to the clipboard.

```foundation
fn ConnectCopyClipboard(self, $handler fn() void) u64
```

##### `ConnectCutClipboard`

Gets emitted to cut the selection to the clipboard.

```foundation
fn ConnectCutClipboard(self, $handler fn() void) u64
```

##### `ConnectDeleteFromCursor`

Gets emitted when the user initiates a text deletion.

```foundation
fn ConnectDeleteFromCursor(self, $handler fn(DeleteType, i32) void) u64
```

##### `ConnectInsertAtCursor`

Gets emitted when the user initiates the insertion of a fixed string at
the cursor.

```foundation
fn ConnectInsertAtCursor(self, $handler fn(String) void) u64
```

##### `ConnectInsertEmoji`

Gets emitted to present the Emoji chooser for the @text_view.

```foundation
fn ConnectInsertEmoji(self, $handler fn() void) u64
```

##### `ConnectMoveCursor`

Gets emitted when the user initiates a cursor movement.

```foundation
fn ConnectMoveCursor(self, $handler fn(MovementStep, i32, bool) void) u64
```

##### `ConnectMoveViewport`

Gets emitted to move the viewport.

```foundation
fn ConnectMoveViewport(self, $handler fn(ScrollStep, i32) void) u64
```

##### `ConnectPasteClipboard`

Gets emitted to paste the contents of the clipboard into the text view.

```foundation
fn ConnectPasteClipboard(self, $handler fn() void) u64
```

##### `ConnectPreeditChanged`

Emitted when preedit text of the active IM changes.

```foundation
fn ConnectPreeditChanged(self, $handler fn(String) void) u64
```

##### `ConnectSelectAll`

Gets emitted to select or unselect the complete contents of the text
view.

```foundation
fn ConnectSelectAll(self, $handler fn(bool) void) u64
```

##### `ConnectSetAnchor`

Gets emitted when the user initiates settings the "anchor" mark.

```foundation
fn ConnectSetAnchor(self, $handler fn() void) u64
```

##### `ConnectToggleCursorVisible`

Gets emitted to toggle the `cursor-visible` property.

```foundation
fn ConnectToggleCursorVisible(self, $handler fn() void) u64
```

##### `ConnectToggleOverwrite`

Gets emitted to toggle the overwrite mode of the text view.

```foundation
fn ConnectToggleOverwrite(self, $handler fn() void) u64
```

##### `GetAcceptsTab`

Returns whether pressing the <kbd>Tab</kbd> key inserts a tab characters.

```foundation
fn GetAcceptsTab(self) bool
```

##### `GetBottomMargin`

Gets the bottom margin for text in the @text_view.

```foundation
fn GetBottomMargin(self) i32
```

##### `GetBuffer`

Returns the `SitTextBuffer` being displayed by this text view.

```foundation
fn GetBuffer(self) TextBuffer
```

##### `GetCursorVisible`

Find out whether the cursor should be displayed.

```foundation
fn GetCursorVisible(self) bool
```

##### `GetEditable`

Returns the default editability of the `SitTextView`.

```foundation
fn GetEditable(self) bool
```

##### `GetExtraMenu`

Gets the menu model that gets added to the context menu or null if none
has been set.

```foundation
fn GetExtraMenu(self) Option<MenuModel>
```

##### `GetGutter`

Gets a `SitWidget` that has previously been set as gutter.

```foundation
fn GetGutter(self, win TextWindowType) Option<Widget>
```

##### `GetIndent`

Gets the default indentation of paragraphs in @text_view.

```foundation
fn GetIndent(self) i32
```

##### `GetInputHints`

Gets the `input-hints` of the `SitTextView`.

```foundation
fn GetInputHints(self) u32
```

##### `GetInputPurpose`

Gets the `input-purpose` of the `SitTextView`.

```foundation
fn GetInputPurpose(self) InputPurpose
```

##### `GetJustification`

Gets the default justification of paragraphs in @text_view.

```foundation
fn GetJustification(self) Justification
```

##### `GetLeftMargin`

Gets the default left margin size of paragraphs in the @text_view.

```foundation
fn GetLeftMargin(self) i32
```

##### `GetMonospace`

Gets whether the `SitTextView` uses monospace styling.

```foundation
fn GetMonospace(self) bool
```

##### `GetOverwrite`

Returns whether the `SitTextView` is in overwrite mode or not.

```foundation
fn GetOverwrite(self) bool
```

##### `GetPixelsAboveLines`

Gets the default number of pixels to put above paragraphs.

```foundation
fn GetPixelsAboveLines(self) i32
```

##### `GetPixelsBelowLines`

Gets the default number of pixels to put below paragraphs.

```foundation
fn GetPixelsBelowLines(self) i32
```

##### `GetPixelsInsideWrap`

Gets the default number of pixels to put between wrapped lines inside a
paragraph.

```foundation
fn GetPixelsInsideWrap(self) i32
```

##### `GetRightMargin`

Gets the default right margin for text in @text_view.

```foundation
fn GetRightMargin(self) i32
```

##### `GetTopMargin`

Gets the top margin for text in the @text_view.

```foundation
fn GetTopMargin(self) i32
```

##### `GetVisibleOffset`

Gets the X,Y offset in buffer coordinates of the top-left corner of the
textview's text contents.

```foundation
fn GetVisibleOffset(self) TextViewGetVisibleOffsetResult
```

##### `GetVisibleRect`

Fills @visible_rect with the currently-visible region of the buffer, in
buffer coordinates.

```foundation
fn GetVisibleRect(self) Rectangle
```

##### `GetWrapMode`

Gets the line wrapping for the view.

```foundation
fn GetWrapMode(self) WrapMode
```

##### `ImContextFilterKeypress`

Allow the `SitTextView` input method to internally handle key press and
release events.

```foundation
fn ImContextFilterKeypress(self, event IsEvent) bool
```

##### `MoveMarkOnscreen`

Moves a mark within the buffer so that it's located within the
currently-visible text area.

```foundation
fn MoveMarkOnscreen(self, mark IsTextMark) bool
```

##### `MoveOverlay`

Updates the position of a child.

```foundation
fn MoveOverlay(self, child IsWidget, xpos i32, ypos i32) void
```

##### `PlaceCursorOnscreen`

Moves the cursor to the currently visible region of the buffer.

```foundation
fn PlaceCursorOnscreen(self) bool
```

##### `Remove`

Removes a child widget from @text_view.

```foundation
fn Remove(self, child IsWidget) void
```

##### `ResetCursorBlink`

Ensures that the cursor is shown.

```foundation
fn ResetCursorBlink(self) void
```

##### `ResetImContext`

Reset the input method context of the text view if needed.

```foundation
fn ResetImContext(self) void
```

##### `ScrollMarkOnscreen`

Scrolls @text_view the minimum distance such that @mark is contained
within the visible area of the widget.

```foundation
fn ScrollMarkOnscreen(self, mark IsTextMark) void
```

##### `ScrollToMark`

Scrolls @text_view so that @mark is on the screen in the position
indicated by @xalign and @yalign.

```foundation
fn ScrollToMark(self, mark IsTextMark, withinMargin f64, useAlign bool, xalign f64, yalign f64) void
```

##### `SetAcceptsTab`

Sets the behavior of the text widget when the <kbd>Tab</kbd> key is
pressed.

```foundation
fn SetAcceptsTab(self, acceptsTab bool) void
```

##### `SetBottomMargin`

Sets the bottom margin for text in @text_view.

```foundation
fn SetBottomMargin(self, bottomMargin i32) void
```

##### `SetBuffer`

Sets @buffer as the buffer being displayed by @text_view.

```foundation
fn SetBuffer(self, buffer IsTextBuffer) void
```

##### `SetCursorVisible`

Toggles whether the insertion point should be displayed.

```foundation
fn SetCursorVisible(self, setting bool) void
```

##### `SetEditable`

Sets the default editability of the `SitTextView`.

```foundation
fn SetEditable(self, setting bool) void
```

##### `SetExtraMenu`

Sets a menu model to add when constructing the context menu for
@text_view.

```foundation
fn SetExtraMenu(self, model IsMenuModel) void
```

##### `SetGutter`

Places @widget into the gutter specified by @win.

```foundation
fn SetGutter(self, win TextWindowType, widget IsWidget) void
```

##### `SetIndent`

Sets the default indentation for paragraphs in @text_view.

```foundation
fn SetIndent(self, indent i32) void
```

##### `SetInputHints`

Sets the `input-hints` of the `SitTextView`.

```foundation
fn SetInputHints(self, hints u32) void
```

##### `SetInputPurpose`

Sets the `input-purpose` of the `SitTextView`.

```foundation
fn SetInputPurpose(self, purpose InputPurpose) void
```

##### `SetJustification`

Sets the default justification of text in @text_view.

```foundation
fn SetJustification(self, justification Justification) void
```

##### `SetLeftMargin`

Sets the default left margin for text in @text_view.

```foundation
fn SetLeftMargin(self, leftMargin i32) void
```

##### `SetMonospace`

Sets whether the `SitTextView` should display text in monospace styling.

```foundation
fn SetMonospace(self, monospace bool) void
```

##### `SetOverwrite`

Changes the `SitTextView` overwrite mode.

```foundation
fn SetOverwrite(self, overwrite bool) void
```

##### `SetPixelsAboveLines`

Sets the default number of blank pixels above paragraphs in @text_view.

```foundation
fn SetPixelsAboveLines(self, pixelsAboveLines i32) void
```

##### `SetPixelsBelowLines`

Sets the default number of pixels of blank space to put below paragraphs
in @text_view.

```foundation
fn SetPixelsBelowLines(self, pixelsBelowLines i32) void
```

##### `SetPixelsInsideWrap`

Sets the default number of pixels of blank space to leave between
display/wrapped lines within a paragraph.

```foundation
fn SetPixelsInsideWrap(self, pixelsInsideWrap i32) void
```

##### `SetRightMargin`

Sets the default right margin for text in the text view.

```foundation
fn SetRightMargin(self, rightMargin i32) void
```

##### `SetTopMargin`

Sets the top margin for text in @text_view.

```foundation
fn SetTopMargin(self, topMargin i32) void
```

##### `SetWrapMode`

Sets the line wrapping for the view.

```foundation
fn SetWrapMode(self, wrapMode WrapMode) void
```

##### `UnsetBuffer`

Sets @buffer as the buffer being displayed by @text_view.

```foundation
fn UnsetBuffer(self) void
```

##### `UnsetExtraMenu`

Sets a menu model to add when constructing the context menu for
@text_view.

```foundation
fn UnsetExtraMenu(self) void
```

##### `UnsetGutter`

Places @widget into the gutter specified by @win.

```foundation
fn UnsetGutter(self, win TextWindowType) void
```

##### `WindowToBufferCoords`

Converts coordinates on the window identified by @win to buffer
coordinates.

```foundation
fn WindowToBufferCoords(self, win TextWindowType, windowX i32, windowY i32) TextViewWindowToBufferCoordsResult
```

#### `IsToggleButton`

Shows a button which remains “pressed-in” when clicked.

```foundation
contract IsToggleButton
```

Extends: `IsButton`, `IsAccessible`, `IsActionable`, `IsBuildable`.

Methods:

##### `ConnectToggled`

Emitted whenever the `SitToggleButton`'s state is changed.

```foundation
fn ConnectToggled(self, $handler fn() void) u64
```

##### `GetActive`

Queries a `SitToggleButton` and returns its current state.

```foundation
fn GetActive(self) bool
```

##### `SetActive`

Sets the status of the toggle button.

```foundation
fn SetActive(self, isActive bool) void
```

##### `SetGroup`

Adds @self to the group of @group.

```foundation
fn SetGroup(self, group IsToggleButton) void
```

##### `UnsetGroup`

Adds @self to the group of @group.

```foundation
fn UnsetGroup(self) void
```

#### `IsTooltip`

Represents a widget tooltip.

```foundation
contract IsTooltip
```

Extends: `IsObject`.

Methods:

##### `SetCustom`

Replaces the widget packed into the tooltip with @custom_widget.

```foundation
fn SetCustom(self, customWidget IsWidget) void
```

##### `SetIcon`

Sets the icon of the tooltip (which is in front of the text) to be
@paintable.

```foundation
fn SetIcon(self, paintable IsPaintable) void
```

##### `SetIconFromGicon`

Sets the icon of the tooltip (which is in front of the text) to be the
icon indicated by @gicon with the size indicated by @size.

```foundation
fn SetIconFromGicon(self, gicon IsIcon) void
```

##### `SetIconFromIconName`

Sets the icon of the tooltip (which is in front of the text) to be the
icon indicated by @icon_name with the size indicated by @size.

```foundation
fn SetIconFromIconName(self, iconName String) void
```

##### `SetMarkup`

Sets the text of the tooltip to be @markup.

```foundation
fn SetMarkup(self, markup String) void
```

##### `SetText`

Sets the text of the tooltip to be @text.

```foundation
fn SetText(self, textValue String) void
```

##### `SetTipArea`

Sets the area of the widget, where the contents of this tooltip apply, to
be @rect (in widget coordinates).

```foundation
fn SetTipArea(self, rect Rectangle) void
```

##### `UnsetCustom`

Replaces the widget packed into the tooltip with @custom_widget.

```foundation
fn UnsetCustom(self) void
```

##### `UnsetIcon`

Sets the icon of the tooltip (which is in front of the text) to be
@paintable.

```foundation
fn UnsetIcon(self) void
```

##### `UnsetIconFromGicon`

Sets the icon of the tooltip (which is in front of the text) to be the
icon indicated by @gicon with the size indicated by @size.

```foundation
fn UnsetIconFromGicon(self) void
```

#### `IsTreeExpander`

Provides an expander for a tree-like list.

```foundation
contract IsTreeExpander
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetChild`

Gets the child widget displayed by @self.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetHideExpander`

Gets whether the TreeExpander should be hidden in a SitTreeListRow.

```foundation
fn GetHideExpander(self) bool
```

##### `GetIndentForDepth`

TreeExpander indents each level of depth with an additional indent.

```foundation
fn GetIndentForDepth(self) bool
```

##### `GetIndentForIcon`

TreeExpander indents the child by the width of an expander-icon if it is
not expandable.

```foundation
fn GetIndentForIcon(self) bool
```

##### `GetItem`

Forwards the item set on the `SitTreeListRow` that @self is managing.

```foundation
fn GetItem(self) Option<Object>
```

##### `GetListRow`

Gets the list row managed by @self.

```foundation
fn GetListRow(self) Option<TreeListRow>
```

##### `SetChild`

Sets the content widget to display.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetHideExpander`

Sets whether the expander icon should be visible in a SitTreeListRow.

```foundation
fn SetHideExpander(self, hideExpander bool) void
```

##### `SetIndentForDepth`

Sets if the TreeExpander should indent the child according to its depth.

```foundation
fn SetIndentForDepth(self, indentForDepth bool) void
```

##### `SetIndentForIcon`

Sets if the TreeExpander should indent the child by the width of an
expander-icon when it is not expandable.

```foundation
fn SetIndentForIcon(self, indentForIcon bool) void
```

##### `SetListRow`

Sets the tree list row that this expander should manage.

```foundation
fn SetListRow(self, listRow IsTreeListRow) void
```

##### `UnsetChild`

Sets the content widget to display.

```foundation
fn UnsetChild(self) void
```

##### `UnsetListRow`

Sets the tree list row that this expander should manage.

```foundation
fn UnsetListRow(self) void
```

#### `IsTreeListModel`

A list model that can create child models on demand.

```foundation
contract IsTreeListModel
```

Extends: `IsObject`, `IsListModel`.

Methods:

##### `GetAutoexpand`

Gets whether the model is set to automatically expand new rows that get
added.

```foundation
fn GetAutoexpand(self) bool
```

##### `GetChildRow`

Gets the row item corresponding to the child at index @position for
@self's root model.

```foundation
fn GetChildRow(self, position u32) Option<TreeListRow>
```

##### `GetModel`

Gets the root model that @self was created with.

```foundation
fn GetModel(self) ListModel
```

##### `GetPassthrough`

Gets whether the model is passing through original row items.

```foundation
fn GetPassthrough(self) bool
```

##### `GetRow`

Gets the row object for the given row.

```foundation
fn GetRow(self, position u32) Option<TreeListRow>
```

##### `SetAutoexpand`

Sets whether the model should autoexpand.

```foundation
fn SetAutoexpand(self, autoexpand bool) void
```

#### `IsTreeListRow`

The type of item used by `SitTreeListModel`.

```foundation
contract IsTreeListRow
```

Extends: `IsObject`.

Methods:

##### `GetChildRow`

If @self is not expanded or @position is greater than the number of
children, null is returned.

```foundation
fn GetChildRow(self, position u32) Option<TreeListRow>
```

##### `GetChildren`

If the row is expanded, gets the model holding the children of @self.

```foundation
fn GetChildren(self) Option<ListModel>
```

##### `GetDepth`

Gets the depth of this row.

```foundation
fn GetDepth(self) u32
```

##### `GetExpanded`

Gets if a row is currently expanded.

```foundation
fn GetExpanded(self) bool
```

##### `GetItem`

Gets the item corresponding to this row,

```foundation
fn GetItem(self) Option<Object>
```

##### `GetParent`

Gets the row representing the parent for @self.

```foundation
fn GetParent(self) Option<TreeListRow>
```

##### `GetPosition`

Returns the position in the `SitTreeListModel` that @self occupies at the
moment.

```foundation
fn GetPosition(self) u32
```

##### `IsExpandable`

Checks if a row can be expanded.

```foundation
fn IsExpandable(self) bool
```

##### `SetExpanded`

Expands or collapses a row.

```foundation
fn SetExpanded(self, expanded bool) void
```

#### `IsTreeListRowSorter`

Applies a gives sorter to the levels in a tree.

```foundation
contract IsTreeListRowSorter
```

Extends: `IsSorter`.

Methods:

##### `GetSorter`

Returns the sorter used by @self.

```foundation
fn GetSorter(self) Option<Sorter>
```

##### `SetSorter`

Sets the sorter to use for items with the same parent.

```foundation
fn SetSorter(self, sorter IsSorter) void
```

##### `UnsetSorter`

Sets the sorter to use for items with the same parent.

```foundation
fn UnsetSorter(self) void
```

#### `IsTryExpression`

A `SitExpression` that tries to evaluate each of its expressions until it
succeeds.

```foundation
contract IsTryExpression
```

Extends: `IsExpression`.

#### `IsUriLauncher`

Asynchronous API to open a uri with an application.

```foundation
contract IsUriLauncher
```

Extends: `IsObject`.

Methods:

##### `CanLaunch`

Returns whether the launcher is likely to succeed in launching an
application for its uri.

```foundation
fn CanLaunch(self, parent IsWindow) bool
```

##### `GetUri`

Gets the uri that will be opened.

```foundation
fn GetUri(self) String
```

##### `Launch`

Launches an application to open the uri.

```foundation
fn Launch(self, parent IsWindow, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

##### `LaunchFinish`

Finishes the [method@Sit.UriLauncher.launch] call and returns the result.

```foundation
fn LaunchFinish(self, resultValue IsAsyncResult) Result<bool, Error>
```

##### `SetUri`

Sets the uri that will be opened.

```foundation
fn SetUri(self, uri String) void
```

#### `IsVideo`

Shows a `SitMediaStream` with media controls.

```foundation
contract IsVideo
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetAutoplay`

Returns true if videos have been set to loop.

```foundation
fn GetAutoplay(self) bool
```

##### `GetFile`

Gets the file played by @self or null if not playing back a file.

```foundation
fn GetFile(self) Option<File>
```

##### `GetGraphicsOffload`

Returns whether graphics offload is enabled.

```foundation
fn GetGraphicsOffload(self) GraphicsOffloadEnabled
```

##### `GetLoop`

Returns true if videos have been set to loop.

```foundation
fn GetLoop(self) bool
```

##### `GetMediaStream`

Gets the media stream managed by @self or null if none.

```foundation
fn GetMediaStream(self) Option<MediaStream>
```

##### `SetAutoplay`

Sets whether @self automatically starts playback when it becomes visible
or when a new file gets loaded.

```foundation
fn SetAutoplay(self, autoplay bool) void
```

##### `SetFile`

Makes @self play the given @file.

```foundation
fn SetFile(self, file IsFile) void
```

##### `SetFilename`

Makes @self play the given @filename.

```foundation
fn SetFilename(self, filename String) void
```

##### `SetGraphicsOffload`

Sets whether to enable graphics offload.

```foundation
fn SetGraphicsOffload(self, enabled GraphicsOffloadEnabled) void
```

##### `SetLoop`

Sets whether new files loaded by @self should be set to loop.

```foundation
fn SetLoop(self, loop bool) void
```

##### `SetMediaStream`

Sets the media stream to be played back.

```foundation
fn SetMediaStream(self, stream IsMediaStream) void
```

##### `SetResource`

Makes @self play the resource at the given @resource_path.

```foundation
fn SetResource(self, resourcePath String) void
```

##### `UnsetFile`

Makes @self play the given @file.

```foundation
fn UnsetFile(self) void
```

##### `UnsetMediaStream`

Sets the media stream to be played back.

```foundation
fn UnsetMediaStream(self) void
```

#### `IsViewport`

Implements scrollability for widgets that don't support scrolling on their
own.

```foundation
contract IsViewport
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsScrollable`.

Methods:

##### `GetChild`

Gets the child widget of @viewport.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetScrollToFocus`

Gets whether the viewport is scrolling to keep the focused child in view.

```foundation
fn GetScrollToFocus(self) bool
```

##### `ScrollTo`

Scrolls a descendant of the viewport into view.

```foundation
fn ScrollTo(self, descendant IsWidget, scroll IsScrollInfo) void
```

##### `SetChild`

Sets the child widget of @viewport.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetScrollToFocus`

Sets whether the viewport should automatically scroll to keep the focused
child in view.

```foundation
fn SetScrollToFocus(self, scrollToFocus bool) void
```

##### `UnsetChild`

Sets the child widget of @viewport.

```foundation
fn UnsetChild(self) void
```

#### `IsWidget`

The base class for all widgets.

```foundation
contract IsWidget
```

Extends: `IsInitiallyUnowned`, `IsAccessible`, `IsBuildable`.

Methods:

##### `ActionSetEnabled`

Enables or disables an action installed with
[method@Sit.WidgetClass.install_action].

```foundation
fn ActionSetEnabled(self, actionName String, enabled bool) void
```

##### `Activate`

Activates the widget.

```foundation
fn Activate(self) bool
```

##### `ActivateDefault`

Activates the `default.activate` action for the widget.

```foundation
fn ActivateDefault(self) void
```

##### `AddController`

Adds an event controller to the widget.

```foundation
fn AddController(self, controller IsEventController) void
```

##### `AddCssClass`

Adds a style class to the widget.

```foundation
fn AddCssClass(self, cssClass String) void
```

##### `AddMnemonicLabel`

Adds a widget to the list of mnemonic labels for this widget.

```foundation
fn AddMnemonicLabel(self, label IsWidget) void
```

##### `ChildFocus`

Called by widgets as the user moves around the window using keyboard
shortcuts.

```foundation
fn ChildFocus(self, direction DirectionType) bool
```

##### `ComputeExpand`

Computes whether a parent widget should give this widget extra space when
possible.

```foundation
fn ComputeExpand(self, orientation Orientation) bool
```

##### `ConnectDestroy`

Signals that all holders of a reference to the widget should release the
reference that they hold.

```foundation
fn ConnectDestroy(self, $handler fn() void) u64
```

##### `ConnectDirectionChanged`

Emitted when the text direction of a widget changes.

```foundation
fn ConnectDirectionChanged(self, $handler fn(TextDirection) void) u64
```

##### `ConnectHide`

Emitted when @widget is hidden.

```foundation
fn ConnectHide(self, $handler fn() void) u64
```

##### `ConnectKeynavFailed`

Emitted if keyboard navigation fails.

```foundation
fn ConnectKeynavFailed(self, $handler fn(DirectionType) bool) u64
```

##### `ConnectMap`

Emitted when @widget is going to be mapped.

```foundation
fn ConnectMap(self, $handler fn() void) u64
```

##### `ConnectMnemonicActivate`

Emitted when a widget is activated via a mnemonic.

```foundation
fn ConnectMnemonicActivate(self, $handler fn(bool) bool) u64
```

##### `ConnectMoveFocus`

Emitted when the focus is moved.

```foundation
fn ConnectMoveFocus(self, $handler fn(DirectionType) void) u64
```

##### `ConnectQueryTooltip`

Emitted when the widget’s tooltip is about to be shown.

```foundation
fn ConnectQueryTooltip(self, $handler fn(i32, i32, bool, Tooltip) bool) u64
```

##### `ConnectRealize`

Emitted when @widget is associated with a `SitSurface`.

```foundation
fn ConnectRealize(self, $handler fn() void) u64
```

##### `ConnectShow`

Emitted when @widget is shown.

```foundation
fn ConnectShow(self, $handler fn() void) u64
```

##### `ConnectStateFlagsChanged`

Emitted when the widget state changes.

```foundation
fn ConnectStateFlagsChanged(self, $handler fn(u32) void) u64
```

##### `ConnectUnmap`

Emitted when @widget is going to be unmapped.

```foundation
fn ConnectUnmap(self, $handler fn() void) u64
```

##### `ConnectUnrealize`

Emitted when the `SitSurface` associated with @widget is destroyed.

```foundation
fn ConnectUnrealize(self, $handler fn() void) u64
```

##### `Contains`

Tests if a given point is contained in the widget.

```foundation
fn Contains(self, x f64, y f64) bool
```

##### `CreateBorderRegion`

Creates an integer region of the CSS border box in native surface
coordinates.

```foundation
fn CreateBorderRegion(self, transformWidget IsWidget, transform IsTransform) Option<Region>
```

##### `DisposeTemplate`

Clears the template children for the widget.

```foundation
fn DisposeTemplate(self, widgetType usize) void
```

##### `DragCheckThreshold`

Checks to see if a drag movement has passed the SIT drag threshold.

```foundation
fn DragCheckThreshold(self, startX i32, startY i32, currentX i32, currentY i32) bool
```

##### `ErrorBell`

Notifies the user about an input-related error on the widget.

```foundation
fn ErrorBell(self) void
```

##### `GetAllocatedWidth`

Returns the width that has currently been allocated to the widget.

```foundation
fn GetAllocatedWidth(self) i32
```

##### `GetAncestor`

Gets the first ancestor of the widget with type @widget_type.

```foundation
fn GetAncestor(self, widgetType usize) Option<Widget>
```

##### `GetBaseline`

Returns the baseline that has currently been allocated to the widget.

```foundation
fn GetBaseline(self) i32
```

##### `GetCanFocus`

Determines whether the input focus can enter the widget or any of its
children.

```foundation
fn GetCanFocus(self) bool
```

##### `GetCanTarget`

Queries whether the widget can be the target of pointer events.

```foundation
fn GetCanTarget(self) bool
```

##### `GetChildVisible`

Gets the value set with [method@Sit.Widget.set_child_visible].

```foundation
fn GetChildVisible(self) bool
```

##### `GetClipboard`

Gets the clipboard object for the widget.

```foundation
fn GetClipboard(self) Clipboard
```

##### `GetCssClasses`

Returns the list of style classes applied to the widget.

```foundation
fn GetCssClasses(self) own List<String>
```

##### `GetCssName`

Returns the CSS name of the widget.

```foundation
fn GetCssName(self) String
```

##### `GetCursor`

Gets the cursor set on the widget.

```foundation
fn GetCursor(self) Option<Cursor>
```

##### `GetDirection`

Gets the reading direction for the widget.

```foundation
fn GetDirection(self) TextDirection
```

##### `GetDisplay`

Get the display for the window that the widget belongs to.

```foundation
fn GetDisplay(self) Display
```

##### `GetFirstChild`

Returns the widget’s first child.

```foundation
fn GetFirstChild(self) Option<Widget>
```

##### `GetFocusChild`

Returns the focus child of the widget.

```foundation
fn GetFocusChild(self) Option<Widget>
```

##### `GetFocusOnClick`

Returns whether the widget should grab focus when it is clicked with the
mouse.

```foundation
fn GetFocusOnClick(self) bool
```

##### `GetFocusable`

Determines whether the widget can own the input focus.

```foundation
fn GetFocusable(self) bool
```

##### `GetGlassAccelerated`

Tells whether glass drawn in @widget's window runs on a GPU.

```foundation
fn GetGlassAccelerated(self) bool
```

##### `GetHalign`

Gets the horizontal alignment of the widget.

```foundation
fn GetHalign(self) Align
```

##### `GetHasTooltip`

Returns the current value of the `has-tooltip` property.

```foundation
fn GetHasTooltip(self) bool
```

##### `GetHeight`

Returns the content height of the widget.

```foundation
fn GetHeight(self) i32
```

##### `GetHexpand`

Gets whether the widget would like any available extra horizontal space.

```foundation
fn GetHexpand(self) bool
```

##### `GetHexpandSet`

Gets whether the `hexpand` flag has been explicitly set.

```foundation
fn GetHexpandSet(self) bool
```

##### `GetLastChild`

Returns the widget’s last child.

```foundation
fn GetLastChild(self) Option<Widget>
```

##### `GetLayoutManager`

Retrieves the layout manager of the widget.

```foundation
fn GetLayoutManager(self) Option<LayoutManager>
```

##### `GetLimitEvents`

Gets the value of the [property@Sit.Widget:limit-events] property.

```foundation
fn GetLimitEvents(self) bool
```

##### `GetMapped`

Returns whether the widget is mapped.

```foundation
fn GetMapped(self) bool
```

##### `GetMarginBottom`

Gets the bottom margin of the widget.

```foundation
fn GetMarginBottom(self) i32
```

##### `GetMarginEnd`

Gets the end margin of the widget.

```foundation
fn GetMarginEnd(self) i32
```

##### `GetMarginStart`

Gets the start margin of the widget.

```foundation
fn GetMarginStart(self) i32
```

##### `GetMarginTop`

Gets the top margin of the widget.

```foundation
fn GetMarginTop(self) i32
```

##### `GetName`

Retrieves the name of a widget.

```foundation
fn GetName(self) String
```

##### `GetNative`

Returns the nearest `SitNative` ancestor of the widget.

```foundation
fn GetNative(self) Option<Native>
```

##### `GetNextSibling`

Returns the widget’s next sibling.

```foundation
fn GetNextSibling(self) Option<Widget>
```

##### `GetOpacity`

Fetches the requested opacity for the widget.

```foundation
fn GetOpacity(self) f64
```

##### `GetOverflow`

Returns the widget’s overflow value.

```foundation
fn GetOverflow(self) Overflow
```

##### `GetParent`

Returns the parent widget of the widget.

```foundation
fn GetParent(self) Option<Widget>
```

##### `GetPreferredSize`

Retrieves the minimum and natural size of a widget, taking into account
the widget’s preference for height-for-width management.

```foundation
fn GetPreferredSize(self) WidgetGetPreferredSizeResult
```

##### `GetPrevSibling`

Returns the widget’s previous sibling.

```foundation
fn GetPrevSibling(self) Option<Widget>
```

##### `GetPrimaryClipboard`

Gets the primary clipboard of the widget.

```foundation
fn GetPrimaryClipboard(self) Clipboard
```

##### `GetRealized`

Determines whether the widget is realized.

```foundation
fn GetRealized(self) bool
```

##### `GetReceivesDefault`

Determines whether the widget is always treated as the default widget
within its toplevel when it has the focus, even if another widget is the
default.

```foundation
fn GetReceivesDefault(self) bool
```

##### `GetRequestMode`

Gets whether the widget prefers a height-for-width layout or a
width-for-height layout.

```foundation
fn GetRequestMode(self) SizeRequestMode
```

##### `GetRoot`

Returns the `SitRoot` widget of the widget.

```foundation
fn GetRoot(self) Option<Root>
```

##### `GetScaleFactor`

Retrieves the internal scale factor that maps from window coordinates to
the actual device pixels.

```foundation
fn GetScaleFactor(self) i32
```

##### `GetScope`

The scope is cancelled when @widget is destroyed, so work started in it
never delivers results to a disposed widget.

```foundation
fn GetScope(self) Scope
```

##### `GetSensitive`

Returns the widget’s sensitivity.

```foundation
fn GetSensitive(self) bool
```

##### `GetSettings`

Gets the settings object holding the settings used for the widget.

```foundation
fn GetSettings(self) Settings
```

##### `GetSize`

Returns the content width or height of the widget.

```foundation
fn GetSize(self, orientation Orientation) i32
```

##### `GetStateFlags`

Returns the widget state as a flag set.

```foundation
fn GetStateFlags(self) u32
```

##### `GetTemplateChild`

Fetches an object build from the template XML for @widget_type in the
widget.

```foundation
fn GetTemplateChild(self, widgetType usize, name String) Object
```

##### `GetTooltipMarkup`

Gets the contents of the tooltip for the widget.

```foundation
fn GetTooltipMarkup(self) String
```

##### `GetTooltipText`

Gets the contents of the tooltip for the widget.

```foundation
fn GetTooltipText(self) String
```

##### `GetValign`

Gets the vertical alignment of the widget.

```foundation
fn GetValign(self) Align
```

##### `GetVexpand`

Gets whether the widget would like any available extra vertical space.

```foundation
fn GetVexpand(self) bool
```

##### `GetVexpandSet`

Gets whether the `vexpand` flag has been explicitly set.

```foundation
fn GetVexpandSet(self) bool
```

##### `GetVisible`

Determines whether the widget is visible.

```foundation
fn GetVisible(self) bool
```

##### `GetVisualTransform`

Calls sit_widget_get_visual_transform.

```foundation
fn GetVisualTransform(self) Option<Transform>
```

##### `GetWidth`

Returns the content width of the widget.

```foundation
fn GetWidth(self) i32
```

##### `GrabFocus`

Causes @widget to have the keyboard focus for the window that it belongs
to.

```foundation
fn GrabFocus(self) bool
```

##### `HasCssClass`

Returns whether a style class is currently applied to the widget.

```foundation
fn HasCssClass(self, cssClass String) bool
```

##### `HasDefault`

Determines whether the widget is the current default widget within its
toplevel.

```foundation
fn HasDefault(self) bool
```

##### `HasFocus`

Determines if the widget has the global input focus.

```foundation
fn HasFocus(self) bool
```

##### `HasVisibleFocus`

Determines if the widget should show a visible indication that it has the
global input focus.

```foundation
fn HasVisibleFocus(self) bool
```

##### `InDestruction`

Returns whether the widget is currently being destroyed.

```foundation
fn InDestruction(self) bool
```

##### `InitTemplate`

Creates and initializes child widgets defined in templates.

```foundation
fn InitTemplate(self) void
```

##### `InsertActionGroup`

Inserts an action group into the widget's actions.

```foundation
fn InsertActionGroup(self, name String, group IsActionGroup) void
```

##### `InsertAfter`

Sets the parent widget of the widget.

```foundation
fn InsertAfter(self, parent IsWidget, previousSibling IsWidget) void
```

##### `IsAncestor`

Determines whether the widget is a descendent of @ancestor.

```foundation
fn IsAncestor(self, ancestor IsWidget) bool
```

##### `IsDrawable`

Determines whether the widget can be drawn to.

```foundation
fn IsDrawable(self) bool
```

##### `IsFocus`

Determines if the widget is the focus widget within its toplevel.

```foundation
fn IsFocus(self) bool
```

##### `IsSensitive`

Returns the widget’s effective sensitivity.

```foundation
fn IsSensitive(self) bool
```

##### `IsVisible`

Determines whether the widget and all its parents are marked as visible.

```foundation
fn IsVisible(self) bool
```

##### `KeynavFailed`

Emits the [signal@Sit.Widget::keynav-failed] signal on the widget.

```foundation
fn KeynavFailed(self, direction DirectionType) bool
```

##### `Map`

Causes a widget to be mapped if it isn’t already.

```foundation
fn Map(self) void
```

##### `MnemonicActivate`

Emits the [signal@Sit.Widget::mnemonic-activate] signal.

```foundation
fn MnemonicActivate(self, groupCycling bool) bool
```

##### `ObserveChildren`

Returns a list model to track the children of the widget.

```foundation
fn ObserveChildren(self) ListModel
```

##### `ObserveControllers`

Returns a list model to track the event controllers of the widget.

```foundation
fn ObserveControllers(self) ListModel
```

##### `Pick`

Finds the descendant of the widget closest to a point.

```foundation
fn Pick(self, x f64, y f64, flags u32) Option<Widget>
```

##### `QueueDraw`

Schedules this widget to be redrawn.

```foundation
fn QueueDraw(self) void
```

##### `QueueResize`

Flags a widget to have its size renegotiated.

```foundation
fn QueueResize(self) void
```

##### `Realize`

Creates the SIT resources associated with a widget.

```foundation
fn Realize(self) void
```

##### `RemoveController`

Removes an event controller from the widget.

```foundation
fn RemoveController(self, controller IsEventController) void
```

##### `RemoveCssClass`

Removes a style from the widget.

```foundation
fn RemoveCssClass(self, cssClass String) void
```

##### `RemoveMnemonicLabel`

Removes a widget from the list of mnemonic labels for this widget.

```foundation
fn RemoveMnemonicLabel(self, label IsWidget) void
```

##### `SetCanFocus`

Sets whether the input focus can enter the widget or any of its children.

```foundation
fn SetCanFocus(self, canFocus bool) void
```

##### `SetCanTarget`

Sets whether the widget can be the target of pointer events.

```foundation
fn SetCanTarget(self, canTarget bool) void
```

##### `SetChildVisible`

Sets whether the widget should be mapped along with its parent.

```foundation
fn SetChildVisible(self, childVisible bool) void
```

##### `SetCssClasses`

Replaces the current style classes of the widget with @classes.

```foundation
fn SetCssClasses(self, classes [String]) void
```

##### `SetCursor`

Sets the cursor to be shown when the pointer hovers over the widget.

```foundation
fn SetCursor(self, cursor IsCursor) void
```

##### `SetCursorFromName`

Sets the cursor to be shown when the pointer hovers over the widget.

```foundation
fn SetCursorFromName(self, name String) void
```

##### `SetDirection`

Sets the reading direction on the widget.

```foundation
fn SetDirection(self, dir TextDirection) void
```

##### `SetFocusChild`

Set the focus child of the widget.

```foundation
fn SetFocusChild(self, child IsWidget) void
```

##### `SetFocusOnClick`

Sets whether the widget should grab focus when it is clicked with the
mouse.

```foundation
fn SetFocusOnClick(self, focusOnClick bool) void
```

##### `SetFocusable`

Sets whether the widget can own the input focus.

```foundation
fn SetFocusable(self, focusable bool) void
```

##### `SetGlass`

Draws the widget's CSS border box as glass, below its CSS background, as
[func@Sit.snapshot_append_glass] does.

```foundation
fn SetGlass(self, glass Option<Glass>) bool
```

##### `SetHalign`

Sets the horizontal alignment of the widget.

```foundation
fn SetHalign(self, align Align) void
```

##### `SetHasTooltip`

Sets the `has-tooltip` property on the widget.

```foundation
fn SetHasTooltip(self, hasTooltip bool) void
```

##### `SetHexpand`

Sets whether the widget would like any available extra horizontal space.

```foundation
fn SetHexpand(self, expand bool) void
```

##### `SetHexpandSet`

Sets whether the hexpand flag will be used.

```foundation
fn SetHexpandSet(self, set bool) void
```

##### `SetLayoutManager`

Sets the layout manager to use for measuring and allocating children of
the widget.

```foundation
fn SetLayoutManager(self, layoutManager IsLayoutManager) void
```

##### `SetLimitEvents`

Sets whether the widget acts like a modal dialog, with respect to event
delivery.

```foundation
fn SetLimitEvents(self, limitEvents bool) void
```

##### `SetMarginBottom`

Sets the bottom margin of the widget.

```foundation
fn SetMarginBottom(self, margin i32) void
```

##### `SetMarginEnd`

Sets the end margin of the widget.

```foundation
fn SetMarginEnd(self, margin i32) void
```

##### `SetMarginStart`

Sets the start margin of the widget.

```foundation
fn SetMarginStart(self, margin i32) void
```

##### `SetMarginTop`

Sets the top margin of the widget.

```foundation
fn SetMarginTop(self, margin i32) void
```

##### `SetName`

Sets a widgets name.

```foundation
fn SetName(self, name String) void
```

##### `SetOpacity`

Requests the widget to be rendered partially transparent.

```foundation
fn SetOpacity(self, opacity f64) void
```

##### `SetOverflow`

Sets how the widget treats content that is drawn outside the it's content
area.

```foundation
fn SetOverflow(self, overflow Overflow) void
```

##### `SetParent`

Sets the parent widget of the widget.

```foundation
fn SetParent(self, parent IsWidget) void
```

##### `SetReceivesDefault`

Sets whether the widget will be treated as the default widget within its
toplevel when it has the focus, even if another widget is the default.

```foundation
fn SetReceivesDefault(self, receivesDefault bool) void
```

##### `SetSensitive`

Sets the sensitivity of the widget.

```foundation
fn SetSensitive(self, sensitive bool) void
```

##### `SetSizeRequest`

Sets the minimum size of the widget.

```foundation
fn SetSizeRequest(self, width i32, height i32) void
```

##### `SetStateFlags`

Turns on flag values in the current widget state.

```foundation
fn SetStateFlags(self, flags u32, clear bool) void
```

##### `SetTooltipMarkup`

Sets the contents of the tooltip for widget.

```foundation
fn SetTooltipMarkup(self, markup String) void
```

##### `SetTooltipText`

Sets the contents of the tooltip for the widget.

```foundation
fn SetTooltipText(self, textValue String) void
```

##### `SetValign`

Sets the vertical alignment of the widget.

```foundation
fn SetValign(self, align Align) void
```

##### `SetVexpand`

Sets whether the widget would like any available extra vertical space.

```foundation
fn SetVexpand(self, expand bool) void
```

##### `SetVexpandSet`

Sets whether the vexpand flag will be used.

```foundation
fn SetVexpandSet(self, set bool) void
```

##### `SetVisible`

Sets the visibility state of @widget.

```foundation
fn SetVisible(self, visible bool) void
```

##### `SetVisualOpacity`

Enables cached content for subsequent SitWidget opacity changes.

```foundation
fn SetVisualOpacity(self, opacity f64) bool
```

##### `SetVisualTransform`

Composes @transform with the widget's allocation and CSS transform.

```foundation
fn SetVisualTransform(self, transform IsTransform) bool
```

##### `TriggerTooltipQuery`

Triggers a tooltip query on the display of the widget.

```foundation
fn TriggerTooltipQuery(self) void
```

##### `Unmap`

Causes a widget to be unmapped if it’s currently mapped.

```foundation
fn Unmap(self) void
```

##### `Unparent`

Removes @widget from its parent.

```foundation
fn Unparent(self) void
```

##### `Unrealize`

Causes a widget to be unrealized.

```foundation
fn Unrealize(self) void
```

##### `UnsetCursor`

Sets the cursor to be shown when the pointer hovers over the widget.

```foundation
fn UnsetCursor(self) void
```

##### `UnsetFocusChild`

Set the focus child of the widget.

```foundation
fn UnsetFocusChild(self) void
```

##### `UnsetLayoutManager`

Sets the layout manager to use for measuring and allocating children of
the widget.

```foundation
fn UnsetLayoutManager(self) void
```

##### `UnsetStateFlags`

Turns off flag values for the current widget state.

```foundation
fn UnsetStateFlags(self, flags u32) void
```

##### `UnsetVisualTransform`

Composes @transform with the widget's allocation and CSS transform.

```foundation
fn UnsetVisualTransform(self) bool
```

#### `IsWidgetPaintable`

A `SitPaintable` that displays the contents of a widget.

```foundation
contract IsWidgetPaintable
```

Extends: `IsObject`, `IsPaintable`.

Methods:

##### `GetWidget`

Returns the widget that is observed or null if none.

```foundation
fn GetWidget(self) Option<Widget>
```

##### `SetWidget`

Sets the widget that should be observed.

```foundation
fn SetWidget(self, widget IsWidget) void
```

##### `UnsetWidget`

Sets the widget that should be observed.

```foundation
fn UnsetWidget(self) void
```

#### `IsWindow`

A toplevel window which can contain other widgets.

```foundation
contract IsWindow
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`, `IsNative`, `IsRoot`, `IsShortcutManager`.

Methods:

##### `Close`

Requests that the window is closed.

```foundation
fn Close(self) void
```

##### `ConnectActivateDefault`

Emitted when the user activates the default widget.

```foundation
fn ConnectActivateDefault(self, $handler fn() void) u64
```

##### `ConnectActivateFocus`

Emitted when the user activates the currently focused widget of @window.

```foundation
fn ConnectActivateFocus(self, $handler fn() void) u64
```

##### `ConnectCloseRequest`

Emitted when the user clicks on the close button of the window.

```foundation
fn ConnectCloseRequest(self, $handler fn() bool) u64
```

##### `ConnectEnableDebugging`

Emitted when the user enables or disables interactive debugging.

```foundation
fn ConnectEnableDebugging(self, $handler fn(bool) bool) u64
```

##### `Destroy`

Drops the internal reference SIT holds on toplevel windows.

```foundation
fn Destroy(self) void
```

##### `Fullscreen`

Asks to place the window in the fullscreen state.

```foundation
fn Fullscreen(self) void
```

##### `FullscreenOnMonitor`

Asks to place the window in the fullscreen state on the given monitor.

```foundation
fn FullscreenOnMonitor(self, monitor IsMonitor) void
```

##### `GetApplication`

Gets the application object associated with the window.

```foundation
fn GetApplication(self) Option<Application>
```

##### `GetChild`

Gets the child widget of the window.

```foundation
fn GetChild(self) Option<Widget>
```

##### `GetDecorated`

Returns whether the window has been set to have decorations.

```foundation
fn GetDecorated(self) bool
```

##### `GetDefaultSize`

Gets the default size of the window.

```foundation
fn GetDefaultSize(self) WindowGetDefaultSizeResult
```

##### `GetDefaultWidget`

Returns the default widget for @window.

```foundation
fn GetDefaultWidget(self) Option<Widget>
```

##### `GetDeletable`

Returns whether the window has been set to have a close button.

```foundation
fn GetDeletable(self) bool
```

##### `GetDestroyWithParent`

Returns whether the window will be destroyed with its transient parent.

```foundation
fn GetDestroyWithParent(self) bool
```

##### `GetFocusVisible`

Gets whether “focus rectangles” are supposed to be visible.

```foundation
fn GetFocusVisible(self) bool
```

##### `GetGravity`

Returns the gravity that is used when changing the window size
programmatically.

```foundation
fn GetGravity(self) WindowGravity
```

##### `GetGroup`

Returns the group for the window.

```foundation
fn GetGroup(self) WindowGroup
```

##### `GetHandleMenubarAccel`

Returns whether this window reacts to <kbd>F10</kbd> presses by
activating a menubar it contains.

```foundation
fn GetHandleMenubarAccel(self) bool
```

##### `GetHideOnClose`

Returns whether the window will be hidden instead of destroyed when the
close button is clicked.

```foundation
fn GetHideOnClose(self) bool
```

##### `GetIconName`

Returns the name of the themed icon for the window.

```foundation
fn GetIconName(self) String
```

##### `GetMnemonicsVisible`

Gets whether mnemonics are supposed to be visible.

```foundation
fn GetMnemonicsVisible(self) bool
```

##### `GetModal`

Returns whether the window is modal.

```foundation
fn GetModal(self) bool
```

##### `GetResizable`

Gets whether the user can resize the window.

```foundation
fn GetResizable(self) bool
```

##### `GetTitle`

Retrieves the title of the window.

```foundation
fn GetTitle(self) String
```

##### `GetTitlebar`

Returns the titlebar that has been set with
[method@Sit.Window.set_titlebar].

```foundation
fn GetTitlebar(self) Option<Widget>
```

##### `GetTransientFor`

Fetches the transient parent for this window.

```foundation
fn GetTransientFor(self) Option<Window>
```

##### `HasGroup`

Returns whether the window has an explicit window group.

```foundation
fn HasGroup(self) bool
```

##### `IsActive`

Returns whether the window is part of the current active toplevel.

```foundation
fn IsActive(self) bool
```

##### `IsFullscreen`

Retrieves the current fullscreen state of the window.

```foundation
fn IsFullscreen(self) bool
```

##### `IsMaximized`

Retrieves the current maximized state of the window.

```foundation
fn IsMaximized(self) bool
```

##### `IsSuspended`

Retrieves the current suspended state of the window.

```foundation
fn IsSuspended(self) bool
```

##### `Maximize`

Asks to maximize the window, so that it fills the screen.

```foundation
fn Maximize(self) void
```

##### `Minimize`

Asks to minimize the window.

```foundation
fn Minimize(self) void
```

##### `Present`

Presents a window to the user.

```foundation
fn Present(self) void
```

##### `SetApplication`

Sets or unsets the application object associated with the window.

```foundation
fn SetApplication(self, application IsApplication) void
```

##### `SetBorderWidget`

Uses @widget's CSS border for the window's shadow and native input shape.

```foundation
fn SetBorderWidget(self, widget IsWidget) bool
```

##### `SetChild`

Sets the child widget of the window.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `SetDecorated`

Sets whether the window should be decorated.

```foundation
fn SetDecorated(self, setting bool) void
```

##### `SetDefaultSize`

Sets the default size of a window.

```foundation
fn SetDefaultSize(self, width i32, height i32) void
```

##### `SetDefaultWidget`

Sets the default widget.

```foundation
fn SetDefaultWidget(self, defaultWidget IsWidget) void
```

##### `SetDeletable`

Sets whether the window should be deletable.

```foundation
fn SetDeletable(self, setting bool) void
```

##### `SetDestroyWithParent`

Sets whether to destroy the window when the transient parent is
destroyed.

```foundation
fn SetDestroyWithParent(self, setting bool) void
```

##### `SetDisplay`

Sets the display where the window is displayed.

```foundation
fn SetDisplay(self, displayValue IsDisplay) void
```

##### `SetFocusVisible`

Sets whether “focus rectangles” are supposed to be visible.

```foundation
fn SetFocusVisible(self, setting bool) void
```

##### `SetGravity`

Sets the gravity that is used when changing the window size
programmatically.

```foundation
fn SetGravity(self, gravity WindowGravity) void
```

##### `SetHandleMenubarAccel`

Sets whether this window should react to <kbd>F10</kbd> presses by
activating a menubar it contains.

```foundation
fn SetHandleMenubarAccel(self, handleMenubarAccel bool) void
```

##### `SetHideOnClose`

Sets whether clicking the close button will hide the window instead of
destroying it.

```foundation
fn SetHideOnClose(self, setting bool) void
```

##### `SetIconName`

Sets the icon for the window from a named themed icon.

```foundation
fn SetIconName(self, name String) void
```

##### `SetMnemonicsVisible`

Sets whether mnemonics are supposed to be visible.

```foundation
fn SetMnemonicsVisible(self, setting bool) void
```

##### `SetModal`

Sets a window modal or non-modal.

```foundation
fn SetModal(self, modal bool) void
```

##### `SetResizable`

Sets whether the user can resize a window.

```foundation
fn SetResizable(self, resizable bool) void
```

##### `SetStartupId`

Sets the startup notification ID.

```foundation
fn SetStartupId(self, startupId String) void
```

##### `SetTitle`

Sets the title of the window.

```foundation
fn SetTitle(self, title String) void
```

##### `SetTitlebar`

Sets a custom titlebar for the window.

```foundation
fn SetTitlebar(self, titlebar IsWidget) void
```

##### `SetTransientFor`

Sets a transient parent for the window.

```foundation
fn SetTransientFor(self, parent IsWindow) void
```

##### `Unfullscreen`

Asks to remove the fullscreen state for the window, and return to its
previous state.

```foundation
fn Unfullscreen(self) void
```

##### `Unmaximize`

Asks to unmaximize the window.

```foundation
fn Unmaximize(self) void
```

##### `Unminimize`

Asks to unminimize the window.

```foundation
fn Unminimize(self) void
```

##### `UnsetApplication`

Sets or unsets the application object associated with the window.

```foundation
fn UnsetApplication(self) void
```

##### `UnsetBorderWidget`

Uses @widget's CSS border for the window's shadow and native input shape.

```foundation
fn UnsetBorderWidget(self) bool
```

##### `UnsetChild`

Sets the child widget of the window.

```foundation
fn UnsetChild(self) void
```

##### `UnsetDefaultWidget`

Sets the default widget.

```foundation
fn UnsetDefaultWidget(self) void
```

##### `UnsetTitlebar`

Sets a custom titlebar for the window.

```foundation
fn UnsetTitlebar(self) void
```

##### `UnsetTransientFor`

Sets a transient parent for the window.

```foundation
fn UnsetTransientFor(self) void
```

##### `UnsetWindowFocus`

Sets the focus widget.

```foundation
fn UnsetWindowFocus(self) void
```

##### `WindowGetFocus`

Retrieves the current focused widget within the window.

```foundation
fn WindowGetFocus(self) Option<Widget>
```

##### `WindowSetFocus`

Sets the focus widget.

```foundation
fn WindowSetFocus(self, focus IsWidget) void
```

#### `IsWindowControls`

Shows window frame controls.

```foundation
contract IsWindowControls
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetDecorationLayout`

Gets the decoration layout of this window controls widget

```foundation
fn GetDecorationLayout(self) String
```

##### `GetEmpty`

Gets whether the widget has any window buttons.

```foundation
fn GetEmpty(self) bool
```

##### `GetSide`

Gets the side to which this window controls widget belongs.

```foundation
fn GetSide(self) PackType
```

##### `GetUseNativeControls`

Returns whether platform native window controls are shown.

```foundation
fn GetUseNativeControls(self) bool
```

##### `SetDecorationLayout`

Sets the decoration layout for the title buttons.

```foundation
fn SetDecorationLayout(self, layout String) void
```

##### `SetSide`

Determines which part of decoration layout the window controls widget
uses.

```foundation
fn SetSide(self, side PackType) void
```

##### `SetUseNativeControls`

Sets whether platform native window controls are used.

```foundation
fn SetUseNativeControls(self, setting bool) void
```

#### `IsWindowGroup`

Creates groups of windows that behave like separate applications.

```foundation
contract IsWindowGroup
```

Extends: `IsObject`.

Methods:

##### `AddWindow`

Adds a window to a `SitWindowGroup`.

```foundation
fn AddWindow(self, window IsWindow) void
```

##### `RemoveWindow`

Removes a window from a `SitWindowGroup`.

```foundation
fn RemoveWindow(self, window IsWindow) void
```

#### `IsWindowHandle`

Implements titlebar functionality for a window.

```foundation
contract IsWindowHandle
```

Extends: `IsWidget`, `IsAccessible`, `IsBuildable`.

Methods:

##### `GetChild`

Gets the child widget of @self.

```foundation
fn GetChild(self) Option<Widget>
```

##### `SetChild`

Sets the child widget of @self.

```foundation
fn SetChild(self, child IsWidget) void
```

##### `UnsetChild`

Sets the child widget of @self.

```foundation
fn UnsetChild(self) void
```

### Functions

#### `ATContextFrom`

Wraps a native ATContext, taking its reference when full.

SAFETY: the pointer must be a live ATContext instance.

```foundation
fn ATContextFrom(pointer *void, full bool) ATContext
```

#### `ATContextFromNullable`

Wraps a borrowed native ATContext that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ATContext.

```foundation
fn ATContextFromNullable(pointer *void) ATContext
```

#### `ATContextFromOptional`

Wraps a native ATContext that may be null.

SAFETY: the pointer must be null or a live ATContext.

```foundation
fn ATContextFromOptional(pointer *void, full bool) Option<ATContext>
```

#### `ATContextType`

Returns the registered type of ATContext.

```foundation
fn ATContextType() usize
```

#### `AboutDialogFrom`

Wraps a native AboutDialog, taking its reference when full.

SAFETY: the pointer must be a live AboutDialog instance.

```foundation
fn AboutDialogFrom(pointer *void, full bool) AboutDialog
```

#### `AboutDialogFromNullable`

Wraps a borrowed native AboutDialog that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AboutDialog.

```foundation
fn AboutDialogFromNullable(pointer *void) AboutDialog
```

#### `AboutDialogFromOptional`

Wraps a native AboutDialog that may be null.

SAFETY: the pointer must be null or a live AboutDialog.

```foundation
fn AboutDialogFromOptional(pointer *void, full bool) Option<AboutDialog>
```

#### `AboutDialogType`

Returns the registered type of AboutDialog.

```foundation
fn AboutDialogType() usize
```

#### `AcceleratorGetAccessibleLabel`

Generates an accessible description of an accelerator.

```foundation
fn AcceleratorGetAccessibleLabel(acceleratorKey u32, acceleratorMods u32) String
```

#### `AcceleratorGetDefaultModMask`

Gets the modifier mask.

```foundation
fn AcceleratorGetDefaultModMask() u32
```

#### `AcceleratorGetLabel`

Converts an accelerator keyval and modifier mask into a string which can be
used to represent the accelerator to the user.

```foundation
fn AcceleratorGetLabel(acceleratorKey u32, acceleratorMods u32) String
```

#### `AcceleratorGetLabelWithKeycode`

Converts an accelerator keyval and modifier mask into a string that can be
displayed to the user.

```foundation
fn AcceleratorGetLabelWithKeycode(displayValue IsDisplay, acceleratorKey u32, keycode u32, acceleratorMods u32) String
```

#### `AcceleratorName`

Converts an accelerator keyval and modifier mask into a string that can be
parsed by [func@Sit.accelerator_parse].

```foundation
fn AcceleratorName(acceleratorKey u32, acceleratorMods u32) String
```

#### `AcceleratorNameWithKeycode`

Converts an accelerator keyval and modifier mask into a string that can be
parsed by [func@Sit.accelerator_parse_with_keycode].

```foundation
fn AcceleratorNameWithKeycode(displayValue IsDisplay, acceleratorKey u32, keycode u32, acceleratorMods u32) String
```

#### `AcceleratorParse`

Parses a string representing an accelerator.

```foundation
fn AcceleratorParse(accelerator String) Option<AcceleratorParseResult>
```

#### `AcceleratorValid`

Determines whether a given keyval and modifier mask constitute a valid
keyboard accelerator.

```foundation
fn AcceleratorValid(keyval u32, modifiers u32) bool
```

#### `AccessibleAnnouncementPriorityFrom`

Returns the AccessibleAnnouncementPriority for a native value.

```foundation
fn AccessibleAnnouncementPriorityFrom(value i32) AccessibleAnnouncementPriority
```

#### `AccessibleAnnouncementPriorityValue`

Returns the native value of a AccessibleAnnouncementPriority.

```foundation
fn AccessibleAnnouncementPriorityValue(value AccessibleAnnouncementPriority) i32
```

#### `AccessibleAutocompleteFrom`

Returns the AccessibleAutocomplete for a native value.

```foundation
fn AccessibleAutocompleteFrom(value i32) AccessibleAutocomplete
```

#### `AccessibleAutocompleteValue`

Returns the native value of a AccessibleAutocomplete.

```foundation
fn AccessibleAutocompleteValue(value AccessibleAutocomplete) i32
```

#### `AccessibleFrom`

Wraps a native Accessible, taking its reference when full.

SAFETY: the pointer must be a live Accessible instance.

```foundation
fn AccessibleFrom(pointer *void, full bool) Accessible
```

#### `AccessibleFromNullable`

Wraps a borrowed native Accessible that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Accessible.

```foundation
fn AccessibleFromNullable(pointer *void) Accessible
```

#### `AccessibleFromOptional`

Wraps a native Accessible that may be null.

SAFETY: the pointer must be null or a live Accessible.

```foundation
fn AccessibleFromOptional(pointer *void, full bool) Option<Accessible>
```

#### `AccessibleHyperlinkFrom`

Wraps a native AccessibleHyperlink, taking its reference when full.

SAFETY: the pointer must be a live AccessibleHyperlink instance.

```foundation
fn AccessibleHyperlinkFrom(pointer *void, full bool) AccessibleHyperlink
```

#### `AccessibleHyperlinkFromNullable`

Wraps a borrowed native AccessibleHyperlink that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AccessibleHyperlink.

```foundation
fn AccessibleHyperlinkFromNullable(pointer *void) AccessibleHyperlink
```

#### `AccessibleHyperlinkFromOptional`

Wraps a native AccessibleHyperlink that may be null.

SAFETY: the pointer must be null or a live AccessibleHyperlink.

```foundation
fn AccessibleHyperlinkFromOptional(pointer *void, full bool) Option<AccessibleHyperlink>
```

#### `AccessibleHyperlinkType`

Returns the registered type of AccessibleHyperlink.

```foundation
fn AccessibleHyperlinkType() usize
```

#### `AccessibleHypertextFrom`

Wraps a native AccessibleHypertext, taking its reference when full.

SAFETY: the pointer must be a live AccessibleHypertext instance.

```foundation
fn AccessibleHypertextFrom(pointer *void, full bool) AccessibleHypertext
```

#### `AccessibleHypertextFromNullable`

Wraps a borrowed native AccessibleHypertext that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AccessibleHypertext.

```foundation
fn AccessibleHypertextFromNullable(pointer *void) AccessibleHypertext
```

#### `AccessibleHypertextFromOptional`

Wraps a native AccessibleHypertext that may be null.

SAFETY: the pointer must be null or a live AccessibleHypertext.

```foundation
fn AccessibleHypertextFromOptional(pointer *void, full bool) Option<AccessibleHypertext>
```

#### `AccessibleHypertextType`

Returns the registered type of AccessibleHypertext.

```foundation
fn AccessibleHypertextType() usize
```

#### `AccessibleInvalidStateFrom`

Returns the AccessibleInvalidState for a native value.

```foundation
fn AccessibleInvalidStateFrom(value i32) AccessibleInvalidState
```

#### `AccessibleInvalidStateValue`

Returns the native value of a AccessibleInvalidState.

```foundation
fn AccessibleInvalidStateValue(value AccessibleInvalidState) i32
```

#### `AccessiblePlatformStateFrom`

Returns the AccessiblePlatformState for a native value.

```foundation
fn AccessiblePlatformStateFrom(value i32) AccessiblePlatformState
```

#### `AccessiblePlatformStateValue`

Returns the native value of a AccessiblePlatformState.

```foundation
fn AccessiblePlatformStateValue(value AccessiblePlatformState) i32
```

#### `AccessiblePropertyFrom`

Returns the AccessibleProperty for a native value.

```foundation
fn AccessiblePropertyFrom(value i32) AccessibleProperty
```

#### `AccessiblePropertyValue`

Returns the native value of a AccessibleProperty.

```foundation
fn AccessiblePropertyValue(value AccessibleProperty) i32
```

#### `AccessibleRangeFrom`

Wraps a native AccessibleRange, taking its reference when full.

SAFETY: the pointer must be a live AccessibleRange instance.

```foundation
fn AccessibleRangeFrom(pointer *void, full bool) AccessibleRange
```

#### `AccessibleRangeFromNullable`

Wraps a borrowed native AccessibleRange that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AccessibleRange.

```foundation
fn AccessibleRangeFromNullable(pointer *void) AccessibleRange
```

#### `AccessibleRangeFromOptional`

Wraps a native AccessibleRange that may be null.

SAFETY: the pointer must be null or a live AccessibleRange.

```foundation
fn AccessibleRangeFromOptional(pointer *void, full bool) Option<AccessibleRange>
```

#### `AccessibleRangeType`

Returns the registered type of AccessibleRange.

```foundation
fn AccessibleRangeType() usize
```

#### `AccessibleRelationFrom`

Returns the AccessibleRelation for a native value.

```foundation
fn AccessibleRelationFrom(value i32) AccessibleRelation
```

#### `AccessibleRelationValue`

Returns the native value of a AccessibleRelation.

```foundation
fn AccessibleRelationValue(value AccessibleRelation) i32
```

#### `AccessibleRoleFrom`

Returns the AccessibleRole for a native value.

```foundation
fn AccessibleRoleFrom(value i32) AccessibleRole
```

#### `AccessibleRoleValue`

Returns the native value of a AccessibleRole.

```foundation
fn AccessibleRoleValue(value AccessibleRole) i32
```

#### `AccessibleSortFrom`

Returns the AccessibleSort for a native value.

```foundation
fn AccessibleSortFrom(value i32) AccessibleSort
```

#### `AccessibleSortValue`

Returns the native value of a AccessibleSort.

```foundation
fn AccessibleSortValue(value AccessibleSort) i32
```

#### `AccessibleStateFrom`

Returns the AccessibleState for a native value.

```foundation
fn AccessibleStateFrom(value i32) AccessibleState
```

#### `AccessibleStateValue`

Returns the native value of a AccessibleState.

```foundation
fn AccessibleStateValue(value AccessibleState) i32
```

#### `AccessibleTextContentChangeFrom`

Returns the AccessibleTextContentChange for a native value.

```foundation
fn AccessibleTextContentChangeFrom(value i32) AccessibleTextContentChange
```

#### `AccessibleTextContentChangeValue`

Returns the native value of a AccessibleTextContentChange.

```foundation
fn AccessibleTextContentChangeValue(value AccessibleTextContentChange) i32
```

#### `AccessibleTextFrom`

Wraps a native AccessibleText, taking its reference when full.

SAFETY: the pointer must be a live AccessibleText instance.

```foundation
fn AccessibleTextFrom(pointer *void, full bool) AccessibleText
```

#### `AccessibleTextFromNullable`

Wraps a borrowed native AccessibleText that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AccessibleText.

```foundation
fn AccessibleTextFromNullable(pointer *void) AccessibleText
```

#### `AccessibleTextFromOptional`

Wraps a native AccessibleText that may be null.

SAFETY: the pointer must be null or a live AccessibleText.

```foundation
fn AccessibleTextFromOptional(pointer *void, full bool) Option<AccessibleText>
```

#### `AccessibleTextGranularityFrom`

Returns the AccessibleTextGranularity for a native value.

```foundation
fn AccessibleTextGranularityFrom(value i32) AccessibleTextGranularity
```

#### `AccessibleTextGranularityValue`

Returns the native value of a AccessibleTextGranularity.

```foundation
fn AccessibleTextGranularityValue(value AccessibleTextGranularity) i32
```

#### `AccessibleTextType`

Returns the registered type of AccessibleText.

```foundation
fn AccessibleTextType() usize
```

#### `AccessibleTristateFrom`

Returns the AccessibleTristate for a native value.

```foundation
fn AccessibleTristateFrom(value i32) AccessibleTristate
```

#### `AccessibleTristateValue`

Returns the native value of a AccessibleTristate.

```foundation
fn AccessibleTristateValue(value AccessibleTristate) i32
```

#### `AccessibleType`

Returns the registered type of Accessible.

```foundation
fn AccessibleType() usize
```

#### `ActionBarFrom`

Wraps a native ActionBar, taking its reference when full.

SAFETY: the pointer must be a live ActionBar instance.

```foundation
fn ActionBarFrom(pointer *void, full bool) ActionBar
```

#### `ActionBarFromNullable`

Wraps a borrowed native ActionBar that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ActionBar.

```foundation
fn ActionBarFromNullable(pointer *void) ActionBar
```

#### `ActionBarFromOptional`

Wraps a native ActionBar that may be null.

SAFETY: the pointer must be null or a live ActionBar.

```foundation
fn ActionBarFromOptional(pointer *void, full bool) Option<ActionBar>
```

#### `ActionBarType`

Returns the registered type of ActionBar.

```foundation
fn ActionBarType() usize
```

#### `ActionableFrom`

Wraps a native Actionable, taking its reference when full.

SAFETY: the pointer must be a live Actionable instance.

```foundation
fn ActionableFrom(pointer *void, full bool) Actionable
```

#### `ActionableFromNullable`

Wraps a borrowed native Actionable that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Actionable.

```foundation
fn ActionableFromNullable(pointer *void) Actionable
```

#### `ActionableFromOptional`

Wraps a native Actionable that may be null.

SAFETY: the pointer must be null or a live Actionable.

```foundation
fn ActionableFromOptional(pointer *void, full bool) Option<Actionable>
```

#### `ActionableType`

Returns the registered type of Actionable.

```foundation
fn ActionableType() usize
```

#### `ActivateActionFrom`

Wraps a native ActivateAction, taking its reference when full.

SAFETY: the pointer must be a live ActivateAction instance.

```foundation
fn ActivateActionFrom(pointer *void, full bool) ActivateAction
```

#### `ActivateActionFromNullable`

Wraps a borrowed native ActivateAction that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ActivateAction.

```foundation
fn ActivateActionFromNullable(pointer *void) ActivateAction
```

#### `ActivateActionFromOptional`

Wraps a native ActivateAction that may be null.

SAFETY: the pointer must be null or a live ActivateAction.

```foundation
fn ActivateActionFromOptional(pointer *void, full bool) Option<ActivateAction>
```

#### `ActivateActionGet`

Gets the activate action.

```foundation
fn ActivateActionGet() ActivateAction
```

#### `ActivateActionType`

Returns the registered type of ActivateAction.

```foundation
fn ActivateActionType() usize
```

#### `AddTickCallback`

Runs callback at every frame of the widget's frame clock until it returns
false or is removed, and returns its id. destroy receives data once the
callback is gone.

SAFETY: widget must be live and data valid until destroy runs.

```foundation
fn AddTickCallback(widget *void, callback extern c fn(*void, *void, *void) i32, data *void, destroy extern c fn(*void) void) u32
```

#### `AdjustmentFrom`

Wraps a native Adjustment, taking its reference when full.

SAFETY: the pointer must be a live Adjustment instance.

```foundation
fn AdjustmentFrom(pointer *void, full bool) Adjustment
```

#### `AdjustmentFromNullable`

Wraps a borrowed native Adjustment that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Adjustment.

```foundation
fn AdjustmentFromNullable(pointer *void) Adjustment
```

#### `AdjustmentFromOptional`

Wraps a native Adjustment that may be null.

SAFETY: the pointer must be null or a live Adjustment.

```foundation
fn AdjustmentFromOptional(pointer *void, full bool) Option<Adjustment>
```

#### `AdjustmentType`

Returns the registered type of Adjustment.

```foundation
fn AdjustmentType() usize
```

#### `AlertDialogFrom`

Wraps a native AlertDialog, taking its reference when full.

SAFETY: the pointer must be a live AlertDialog instance.

```foundation
fn AlertDialogFrom(pointer *void, full bool) AlertDialog
```

#### `AlertDialogFromNullable`

Wraps a borrowed native AlertDialog that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AlertDialog.

```foundation
fn AlertDialogFromNullable(pointer *void) AlertDialog
```

#### `AlertDialogFromOptional`

Wraps a native AlertDialog that may be null.

SAFETY: the pointer must be null or a live AlertDialog.

```foundation
fn AlertDialogFromOptional(pointer *void, full bool) Option<AlertDialog>
```

#### `AlertDialogType`

Returns the registered type of AlertDialog.

```foundation
fn AlertDialogType() usize
```

#### `AlignFrom`

Returns the Align for a native value.

```foundation
fn AlignFrom(value i32) Align
```

#### `AlignValue`

Returns the native value of a Align.

```foundation
fn AlignValue(value Align) i32
```

#### `Allocate`

Gives a widget its size, baseline and transform, which it consumes.

SAFETY: widget must be live; transform is a SitTransform or null.

```foundation
fn Allocate(widget *void, width i32, height i32, baseline i32, transform *void) void
```

#### `AlternativeTriggerFrom`

Wraps a native AlternativeTrigger, taking its reference when full.

SAFETY: the pointer must be a live AlternativeTrigger instance.

```foundation
fn AlternativeTriggerFrom(pointer *void, full bool) AlternativeTrigger
```

#### `AlternativeTriggerFromNullable`

Wraps a borrowed native AlternativeTrigger that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AlternativeTrigger.

```foundation
fn AlternativeTriggerFromNullable(pointer *void) AlternativeTrigger
```

#### `AlternativeTriggerFromOptional`

Wraps a native AlternativeTrigger that may be null.

SAFETY: the pointer must be null or a live AlternativeTrigger.

```foundation
fn AlternativeTriggerFromOptional(pointer *void, full bool) Option<AlternativeTrigger>
```

#### `AlternativeTriggerType`

Returns the registered type of AlternativeTrigger.

```foundation
fn AlternativeTriggerType() usize
```

#### `AnyFilterFrom`

Wraps a native AnyFilter, taking its reference when full.

SAFETY: the pointer must be a live AnyFilter instance.

```foundation
fn AnyFilterFrom(pointer *void, full bool) AnyFilter
```

#### `AnyFilterFromNullable`

Wraps a borrowed native AnyFilter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AnyFilter.

```foundation
fn AnyFilterFromNullable(pointer *void) AnyFilter
```

#### `AnyFilterFromOptional`

Wraps a native AnyFilter that may be null.

SAFETY: the pointer must be null or a live AnyFilter.

```foundation
fn AnyFilterFromOptional(pointer *void, full bool) Option<AnyFilter>
```

#### `AnyFilterType`

Returns the registered type of AnyFilter.

```foundation
fn AnyFilterType() usize
```

#### `ApplicationFrom`

Wraps a native Application, taking its reference when full.

SAFETY: the pointer must be a live Application instance.

```foundation
fn ApplicationFrom(pointer *void, full bool) Application
```

#### `ApplicationFromNullable`

Wraps a borrowed native Application that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Application.

```foundation
fn ApplicationFromNullable(pointer *void) Application
```

#### `ApplicationFromOptional`

Wraps a native Application that may be null.

SAFETY: the pointer must be null or a live Application.

```foundation
fn ApplicationFromOptional(pointer *void, full bool) Option<Application>
```

#### `ApplicationInhibitFlagsIdle`

The Idle flag of ApplicationInhibitFlags.

```foundation
fn ApplicationInhibitFlagsIdle() u32
```

#### `ApplicationInhibitFlagsLogout`

The Logout flag of ApplicationInhibitFlags.

```foundation
fn ApplicationInhibitFlagsLogout() u32
```

#### `ApplicationInhibitFlagsSuspend`

The Suspend flag of ApplicationInhibitFlags.

```foundation
fn ApplicationInhibitFlagsSuspend() u32
```

#### `ApplicationInhibitFlagsSwitch`

The Switch flag of ApplicationInhibitFlags.

```foundation
fn ApplicationInhibitFlagsSwitch() u32
```

#### `ApplicationType`

Returns the registered type of Application.

```foundation
fn ApplicationType() usize
```

#### `ApplicationWindowFrom`

Wraps a native ApplicationWindow, taking its reference when full.

SAFETY: the pointer must be a live ApplicationWindow instance.

```foundation
fn ApplicationWindowFrom(pointer *void, full bool) ApplicationWindow
```

#### `ApplicationWindowFromNullable`

Wraps a borrowed native ApplicationWindow that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ApplicationWindow.

```foundation
fn ApplicationWindowFromNullable(pointer *void) ApplicationWindow
```

#### `ApplicationWindowFromOptional`

Wraps a native ApplicationWindow that may be null.

SAFETY: the pointer must be null or a live ApplicationWindow.

```foundation
fn ApplicationWindowFromOptional(pointer *void, full bool) Option<ApplicationWindow>
```

#### `ApplicationWindowType`

Returns the registered type of ApplicationWindow.

```foundation
fn ApplicationWindowType() usize
```

#### `ArrowTypeFrom`

Returns the ArrowType for a native value.

```foundation
fn ArrowTypeFrom(value i32) ArrowType
```

#### `ArrowTypeValue`

Returns the native value of a ArrowType.

```foundation
fn ArrowTypeValue(value ArrowType) i32
```

#### `AspectFrameFrom`

Wraps a native AspectFrame, taking its reference when full.

SAFETY: the pointer must be a live AspectFrame instance.

```foundation
fn AspectFrameFrom(pointer *void, full bool) AspectFrame
```

#### `AspectFrameFromNullable`

Wraps a borrowed native AspectFrame that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AspectFrame.

```foundation
fn AspectFrameFromNullable(pointer *void) AspectFrame
```

#### `AspectFrameFromOptional`

Wraps a native AspectFrame that may be null.

SAFETY: the pointer must be null or a live AspectFrame.

```foundation
fn AspectFrameFromOptional(pointer *void, full bool) Option<AspectFrame>
```

#### `AspectFrameType`

Returns the registered type of AspectFrame.

```foundation
fn AspectFrameType() usize
```

#### `AsyncFlush`

Delivers every result that is already complete, without a time budget.

```foundation
fn AsyncFlush() void
```

#### `BaselinePositionFrom`

Returns the BaselinePosition for a native value.

```foundation
fn BaselinePositionFrom(value i32) BaselinePosition
```

#### `BaselinePositionValue`

Returns the native value of a BaselinePosition.

```foundation
fn BaselinePositionValue(value BaselinePosition) i32
```

#### `BinLayoutFrom`

Wraps a native BinLayout, taking its reference when full.

SAFETY: the pointer must be a live BinLayout instance.

```foundation
fn BinLayoutFrom(pointer *void, full bool) BinLayout
```

#### `BinLayoutFromNullable`

Wraps a borrowed native BinLayout that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live BinLayout.

```foundation
fn BinLayoutFromNullable(pointer *void) BinLayout
```

#### `BinLayoutFromOptional`

Wraps a native BinLayout that may be null.

SAFETY: the pointer must be null or a live BinLayout.

```foundation
fn BinLayoutFromOptional(pointer *void, full bool) Option<BinLayout>
```

#### `BinLayoutType`

Returns the registered type of BinLayout.

```foundation
fn BinLayoutType() usize
```

#### `BitsetFrom`

Wraps a native Bitset, taking its reference when full.

SAFETY: the pointer must be a live Bitset instance.

```foundation
fn BitsetFrom(pointer *void, full bool) Bitset
```

#### `BitsetFromNullable`

Wraps a borrowed native Bitset that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Bitset.

```foundation
fn BitsetFromNullable(pointer *void) Bitset
```

#### `BitsetFromOptional`

Wraps a native Bitset that may be null.

SAFETY: the pointer must be null or a live Bitset.

```foundation
fn BitsetFromOptional(pointer *void, full bool) Option<Bitset>
```

#### `BitsetType`

Returns the registered type of Bitset.

```foundation
fn BitsetType() usize
```

#### `BoolFilterFrom`

Wraps a native BoolFilter, taking its reference when full.

SAFETY: the pointer must be a live BoolFilter instance.

```foundation
fn BoolFilterFrom(pointer *void, full bool) BoolFilter
```

#### `BoolFilterFromNullable`

Wraps a borrowed native BoolFilter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live BoolFilter.

```foundation
fn BoolFilterFromNullable(pointer *void) BoolFilter
```

#### `BoolFilterFromOptional`

Wraps a native BoolFilter that may be null.

SAFETY: the pointer must be null or a live BoolFilter.

```foundation
fn BoolFilterFromOptional(pointer *void, full bool) Option<BoolFilter>
```

#### `BoolFilterType`

Returns the registered type of BoolFilter.

```foundation
fn BoolFilterType() usize
```

#### `BorderBox`

Fills box, a SitRoundedRect of twelve floats, with the border box of a
widget as the SIT of Sinty computes it, and tells whether that SIT is
running; a stock SIT leaves box alone.

SAFETY: widget must be live and box must hold twelve floats.

```foundation
fn BorderBox(widget *void, box *f32) bool
```

#### `BorderStyleFrom`

Returns the BorderStyle for a native value.

```foundation
fn BorderStyleFrom(value i32) BorderStyle
```

#### `BorderStyleValue`

Returns the native value of a BorderStyle.

```foundation
fn BorderStyleValue(value BorderStyle) i32
```

#### `BoxFrom`

Wraps a native Box, taking its reference when full.

SAFETY: the pointer must be a live Box instance.

```foundation
fn BoxFrom(pointer *void, full bool) Box
```

#### `BoxFromNullable`

Wraps a borrowed native Box that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Box.

```foundation
fn BoxFromNullable(pointer *void) Box
```

#### `BoxFromOptional`

Wraps a native Box that may be null.

SAFETY: the pointer must be null or a live Box.

```foundation
fn BoxFromOptional(pointer *void, full bool) Option<Box>
```

#### `BoxInsertChild`

Inserts a child into a box after a sibling, or at the start of the box
when there is no sibling.

```foundation
fn BoxInsertChild(box Box, child IsWidget, sibling Option<Widget>) void
```

#### `BoxLayoutFrom`

Wraps a native BoxLayout, taking its reference when full.

SAFETY: the pointer must be a live BoxLayout instance.

```foundation
fn BoxLayoutFrom(pointer *void, full bool) BoxLayout
```

#### `BoxLayoutFromNullable`

Wraps a borrowed native BoxLayout that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live BoxLayout.

```foundation
fn BoxLayoutFromNullable(pointer *void) BoxLayout
```

#### `BoxLayoutFromOptional`

Wraps a native BoxLayout that may be null.

SAFETY: the pointer must be null or a live BoxLayout.

```foundation
fn BoxLayoutFromOptional(pointer *void, full bool) Option<BoxLayout>
```

#### `BoxLayoutType`

Returns the registered type of BoxLayout.

```foundation
fn BoxLayoutType() usize
```

#### `BoxReorderChild`

Moves a child of a box after a sibling, or to the start of the box when
there is no sibling.

```foundation
fn BoxReorderChild(box Box, child IsWidget, sibling Option<Widget>) void
```

#### `BoxType`

Returns the registered type of Box.

```foundation
fn BoxType() usize
```

#### `BoxTypeId`

Returns the GType of SitBox.

```foundation
fn BoxTypeId() usize
```

#### `BuildableFrom`

Wraps a native Buildable, taking its reference when full.

SAFETY: the pointer must be a live Buildable instance.

```foundation
fn BuildableFrom(pointer *void, full bool) Buildable
```

#### `BuildableFromNullable`

Wraps a borrowed native Buildable that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Buildable.

```foundation
fn BuildableFromNullable(pointer *void) Buildable
```

#### `BuildableFromOptional`

Wraps a native Buildable that may be null.

SAFETY: the pointer must be null or a live Buildable.

```foundation
fn BuildableFromOptional(pointer *void, full bool) Option<Buildable>
```

#### `BuildableType`

Returns the registered type of Buildable.

```foundation
fn BuildableType() usize
```

#### `BuilderCScopeFrom`

Wraps a native BuilderCScope, taking its reference when full.

SAFETY: the pointer must be a live BuilderCScope instance.

```foundation
fn BuilderCScopeFrom(pointer *void, full bool) BuilderCScope
```

#### `BuilderCScopeFromNullable`

Wraps a borrowed native BuilderCScope that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live BuilderCScope.

```foundation
fn BuilderCScopeFromNullable(pointer *void) BuilderCScope
```

#### `BuilderCScopeFromOptional`

Wraps a native BuilderCScope that may be null.

SAFETY: the pointer must be null or a live BuilderCScope.

```foundation
fn BuilderCScopeFromOptional(pointer *void, full bool) Option<BuilderCScope>
```

#### `BuilderCScopeType`

Returns the registered type of BuilderCScope.

```foundation
fn BuilderCScopeType() usize
```

#### `BuilderClosureFlagsSwapped`

The Swapped flag of BuilderClosureFlags.

```foundation
fn BuilderClosureFlagsSwapped() u32
```

#### `BuilderErrorFrom`

Returns the BuilderError for a native value.

```foundation
fn BuilderErrorFrom(value i32) BuilderError
```

#### `BuilderErrorValue`

Returns the native value of a BuilderError.

```foundation
fn BuilderErrorValue(value BuilderError) i32
```

#### `BuilderFrom`

Wraps a native Builder, taking its reference when full.

SAFETY: the pointer must be a live Builder instance.

```foundation
fn BuilderFrom(pointer *void, full bool) Builder
```

#### `BuilderFromNullable`

Wraps a borrowed native Builder that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Builder.

```foundation
fn BuilderFromNullable(pointer *void) Builder
```

#### `BuilderFromOptional`

Wraps a native Builder that may be null.

SAFETY: the pointer must be null or a live Builder.

```foundation
fn BuilderFromOptional(pointer *void, full bool) Option<Builder>
```

#### `BuilderListItemFactoryFrom`

Wraps a native BuilderListItemFactory, taking its reference when full.

SAFETY: the pointer must be a live BuilderListItemFactory instance.

```foundation
fn BuilderListItemFactoryFrom(pointer *void, full bool) BuilderListItemFactory
```

#### `BuilderListItemFactoryFromNullable`

Wraps a borrowed native BuilderListItemFactory that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live BuilderListItemFactory.

```foundation
fn BuilderListItemFactoryFromNullable(pointer *void) BuilderListItemFactory
```

#### `BuilderListItemFactoryFromOptional`

Wraps a native BuilderListItemFactory that may be null.

SAFETY: the pointer must be null or a live BuilderListItemFactory.

```foundation
fn BuilderListItemFactoryFromOptional(pointer *void, full bool) Option<BuilderListItemFactory>
```

#### `BuilderListItemFactoryType`

Returns the registered type of BuilderListItemFactory.

```foundation
fn BuilderListItemFactoryType() usize
```

#### `BuilderScopeFrom`

Wraps a native BuilderScope, taking its reference when full.

SAFETY: the pointer must be a live BuilderScope instance.

```foundation
fn BuilderScopeFrom(pointer *void, full bool) BuilderScope
```

#### `BuilderScopeFromNullable`

Wraps a borrowed native BuilderScope that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live BuilderScope.

```foundation
fn BuilderScopeFromNullable(pointer *void) BuilderScope
```

#### `BuilderScopeFromOptional`

Wraps a native BuilderScope that may be null.

SAFETY: the pointer must be null or a live BuilderScope.

```foundation
fn BuilderScopeFromOptional(pointer *void, full bool) Option<BuilderScope>
```

#### `BuilderScopeType`

Returns the registered type of BuilderScope.

```foundation
fn BuilderScopeType() usize
```

#### `BuilderType`

Returns the registered type of Builder.

```foundation
fn BuilderType() usize
```

#### `ButtonFrom`

Wraps a native Button, taking its reference when full.

SAFETY: the pointer must be a live Button instance.

```foundation
fn ButtonFrom(pointer *void, full bool) Button
```

#### `ButtonFromNullable`

Wraps a borrowed native Button that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Button.

```foundation
fn ButtonFromNullable(pointer *void) Button
```

#### `ButtonFromOptional`

Wraps a native Button that may be null.

SAFETY: the pointer must be null or a live Button.

```foundation
fn ButtonFromOptional(pointer *void, full bool) Option<Button>
```

#### `ButtonType`

Returns the registered type of Button.

```foundation
fn ButtonType() usize
```

#### `ButtonTypeId`

Returns the GType of SitButton.

```foundation
fn ButtonTypeId() usize
```

#### `ButtonsTypeFrom`

Returns the ButtonsType for a native value.

```foundation
fn ButtonsTypeFrom(value i32) ButtonsType
```

#### `ButtonsTypeValue`

Returns the native value of a ButtonsType.

```foundation
fn ButtonsTypeValue(value ButtonsType) i32
```

#### `CClosureExpressionFrom`

Wraps a native CClosureExpression, taking its reference when full.

SAFETY: the pointer must be a live CClosureExpression instance.

```foundation
fn CClosureExpressionFrom(pointer *void, full bool) CClosureExpression
```

#### `CClosureExpressionFromNullable`

Wraps a borrowed native CClosureExpression that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CClosureExpression.

```foundation
fn CClosureExpressionFromNullable(pointer *void) CClosureExpression
```

#### `CClosureExpressionFromOptional`

Wraps a native CClosureExpression that may be null.

SAFETY: the pointer must be null or a live CClosureExpression.

```foundation
fn CClosureExpressionFromOptional(pointer *void, full bool) Option<CClosureExpression>
```

#### `CClosureExpressionType`

Returns the registered type of CClosureExpression.

```foundation
fn CClosureExpressionType() usize
```

#### `CalendarFrom`

Wraps a native Calendar, taking its reference when full.

SAFETY: the pointer must be a live Calendar instance.

```foundation
fn CalendarFrom(pointer *void, full bool) Calendar
```

#### `CalendarFromNullable`

Wraps a borrowed native Calendar that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Calendar.

```foundation
fn CalendarFromNullable(pointer *void) Calendar
```

#### `CalendarFromOptional`

Wraps a native Calendar that may be null.

SAFETY: the pointer must be null or a live Calendar.

```foundation
fn CalendarFromOptional(pointer *void, full bool) Option<Calendar>
```

#### `CalendarType`

Returns the registered type of Calendar.

```foundation
fn CalendarType() usize
```

#### `CallbackActionFrom`

Wraps a native CallbackAction, taking its reference when full.

SAFETY: the pointer must be a live CallbackAction instance.

```foundation
fn CallbackActionFrom(pointer *void, full bool) CallbackAction
```

#### `CallbackActionFromNullable`

Wraps a borrowed native CallbackAction that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CallbackAction.

```foundation
fn CallbackActionFromNullable(pointer *void) CallbackAction
```

#### `CallbackActionFromOptional`

Wraps a native CallbackAction that may be null.

SAFETY: the pointer must be null or a live CallbackAction.

```foundation
fn CallbackActionFromOptional(pointer *void, full bool) Option<CallbackAction>
```

#### `CallbackActionType`

Returns the registered type of CallbackAction.

```foundation
fn CallbackActionType() usize
```

#### `CenterBoxFrom`

Wraps a native CenterBox, taking its reference when full.

SAFETY: the pointer must be a live CenterBox instance.

```foundation
fn CenterBoxFrom(pointer *void, full bool) CenterBox
```

#### `CenterBoxFromNullable`

Wraps a borrowed native CenterBox that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CenterBox.

```foundation
fn CenterBoxFromNullable(pointer *void) CenterBox
```

#### `CenterBoxFromOptional`

Wraps a native CenterBox that may be null.

SAFETY: the pointer must be null or a live CenterBox.

```foundation
fn CenterBoxFromOptional(pointer *void, full bool) Option<CenterBox>
```

#### `CenterBoxType`

Returns the registered type of CenterBox.

```foundation
fn CenterBoxType() usize
```

#### `CenterLayoutFrom`

Wraps a native CenterLayout, taking its reference when full.

SAFETY: the pointer must be a live CenterLayout instance.

```foundation
fn CenterLayoutFrom(pointer *void, full bool) CenterLayout
```

#### `CenterLayoutFromNullable`

Wraps a borrowed native CenterLayout that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CenterLayout.

```foundation
fn CenterLayoutFromNullable(pointer *void) CenterLayout
```

#### `CenterLayoutFromOptional`

Wraps a native CenterLayout that may be null.

SAFETY: the pointer must be null or a live CenterLayout.

```foundation
fn CenterLayoutFromOptional(pointer *void, full bool) Option<CenterLayout>
```

#### `CenterLayoutType`

Returns the registered type of CenterLayout.

```foundation
fn CenterLayoutType() usize
```

#### `ChannelValueFrom`

Wraps a native ChannelValue, taking its reference when full.

SAFETY: the pointer must be a live ChannelValue instance.

```foundation
fn ChannelValueFrom(pointer *void, full bool) ChannelValue
```

#### `ChannelValueFromNullable`

Wraps a borrowed native ChannelValue that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ChannelValue.

```foundation
fn ChannelValueFromNullable(pointer *void) ChannelValue
```

#### `ChannelValueFromOptional`

Wraps a native ChannelValue that may be null.

SAFETY: the pointer must be null or a live ChannelValue.

```foundation
fn ChannelValueFromOptional(pointer *void, full bool) Option<ChannelValue>
```

#### `ChannelValueType`

Returns the registered type of ChannelValue.

```foundation
fn ChannelValueType() usize
```

#### `CheckButtonFrom`

Wraps a native CheckButton, taking its reference when full.

SAFETY: the pointer must be a live CheckButton instance.

```foundation
fn CheckButtonFrom(pointer *void, full bool) CheckButton
```

#### `CheckButtonFromNullable`

Wraps a borrowed native CheckButton that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CheckButton.

```foundation
fn CheckButtonFromNullable(pointer *void) CheckButton
```

#### `CheckButtonFromOptional`

Wraps a native CheckButton that may be null.

SAFETY: the pointer must be null or a live CheckButton.

```foundation
fn CheckButtonFromOptional(pointer *void, full bool) Option<CheckButton>
```

#### `CheckButtonType`

Returns the registered type of CheckButton.

```foundation
fn CheckButtonType() usize
```

#### `CheckVersion`

Checks that the SIT library in use is compatible with the given version.

```foundation
fn CheckVersion(requiredMajor u32, requiredMinor u32, requiredMicro u32) String
```

#### `ChooseApplication`

Opens a modal chooser and delivers the selected application on acceptance.

```foundation
fn ChooseApplication(parent IsWindow, kind String, $chosen fn(Option<AppInfo>) void) void
```

#### `ClassSetCssName`

Sets the CSS name of a widget class during class init.

SAFETY: klass must be a SitWidgetClass and name a NUL-terminated text.

```foundation
fn ClassSetCssName(klass *void, name *const u8) void
```

#### `ClosureExpressionFrom`

Wraps a native ClosureExpression, taking its reference when full.

SAFETY: the pointer must be a live ClosureExpression instance.

```foundation
fn ClosureExpressionFrom(pointer *void, full bool) ClosureExpression
```

#### `ClosureExpressionFromNullable`

Wraps a borrowed native ClosureExpression that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ClosureExpression.

```foundation
fn ClosureExpressionFromNullable(pointer *void) ClosureExpression
```

#### `ClosureExpressionFromOptional`

Wraps a native ClosureExpression that may be null.

SAFETY: the pointer must be null or a live ClosureExpression.

```foundation
fn ClosureExpressionFromOptional(pointer *void, full bool) Option<ClosureExpression>
```

#### `ClosureExpressionType`

Returns the registered type of ClosureExpression.

```foundation
fn ClosureExpressionType() usize
```

#### `CollationFrom`

Returns the Collation for a native value.

```foundation
fn CollationFrom(value i32) Collation
```

#### `CollationValue`

Returns the native value of a Collation.

```foundation
fn CollationValue(value Collation) i32
```

#### `ColorDialogButtonFrom`

Wraps a native ColorDialogButton, taking its reference when full.

SAFETY: the pointer must be a live ColorDialogButton instance.

```foundation
fn ColorDialogButtonFrom(pointer *void, full bool) ColorDialogButton
```

#### `ColorDialogButtonFromNullable`

Wraps a borrowed native ColorDialogButton that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ColorDialogButton.

```foundation
fn ColorDialogButtonFromNullable(pointer *void) ColorDialogButton
```

#### `ColorDialogButtonFromOptional`

Wraps a native ColorDialogButton that may be null.

SAFETY: the pointer must be null or a live ColorDialogButton.

```foundation
fn ColorDialogButtonFromOptional(pointer *void, full bool) Option<ColorDialogButton>
```

#### `ColorDialogButtonType`

Returns the registered type of ColorDialogButton.

```foundation
fn ColorDialogButtonType() usize
```

#### `ColorDialogFrom`

Wraps a native ColorDialog, taking its reference when full.

SAFETY: the pointer must be a live ColorDialog instance.

```foundation
fn ColorDialogFrom(pointer *void, full bool) ColorDialog
```

#### `ColorDialogFromNullable`

Wraps a borrowed native ColorDialog that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ColorDialog.

```foundation
fn ColorDialogFromNullable(pointer *void) ColorDialog
```

#### `ColorDialogFromOptional`

Wraps a native ColorDialog that may be null.

SAFETY: the pointer must be null or a live ColorDialog.

```foundation
fn ColorDialogFromOptional(pointer *void, full bool) Option<ColorDialog>
```

#### `ColorDialogType`

Returns the registered type of ColorDialog.

```foundation
fn ColorDialogType() usize
```

#### `ColumnViewCellFrom`

Wraps a native ColumnViewCell, taking its reference when full.

SAFETY: the pointer must be a live ColumnViewCell instance.

```foundation
fn ColumnViewCellFrom(pointer *void, full bool) ColumnViewCell
```

#### `ColumnViewCellFromNullable`

Wraps a borrowed native ColumnViewCell that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ColumnViewCell.

```foundation
fn ColumnViewCellFromNullable(pointer *void) ColumnViewCell
```

#### `ColumnViewCellFromOptional`

Wraps a native ColumnViewCell that may be null.

SAFETY: the pointer must be null or a live ColumnViewCell.

```foundation
fn ColumnViewCellFromOptional(pointer *void, full bool) Option<ColumnViewCell>
```

#### `ColumnViewCellType`

Returns the registered type of ColumnViewCell.

```foundation
fn ColumnViewCellType() usize
```

#### `ColumnViewColumnFrom`

Wraps a native ColumnViewColumn, taking its reference when full.

SAFETY: the pointer must be a live ColumnViewColumn instance.

```foundation
fn ColumnViewColumnFrom(pointer *void, full bool) ColumnViewColumn
```

#### `ColumnViewColumnFromNullable`

Wraps a borrowed native ColumnViewColumn that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ColumnViewColumn.

```foundation
fn ColumnViewColumnFromNullable(pointer *void) ColumnViewColumn
```

#### `ColumnViewColumnFromOptional`

Wraps a native ColumnViewColumn that may be null.

SAFETY: the pointer must be null or a live ColumnViewColumn.

```foundation
fn ColumnViewColumnFromOptional(pointer *void, full bool) Option<ColumnViewColumn>
```

#### `ColumnViewColumnType`

Returns the registered type of ColumnViewColumn.

```foundation
fn ColumnViewColumnType() usize
```

#### `ColumnViewFrom`

Wraps a native ColumnView, taking its reference when full.

SAFETY: the pointer must be a live ColumnView instance.

```foundation
fn ColumnViewFrom(pointer *void, full bool) ColumnView
```

#### `ColumnViewFromNullable`

Wraps a borrowed native ColumnView that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ColumnView.

```foundation
fn ColumnViewFromNullable(pointer *void) ColumnView
```

#### `ColumnViewFromOptional`

Wraps a native ColumnView that may be null.

SAFETY: the pointer must be null or a live ColumnView.

```foundation
fn ColumnViewFromOptional(pointer *void, full bool) Option<ColumnView>
```

#### `ColumnViewRowFrom`

Wraps a native ColumnViewRow, taking its reference when full.

SAFETY: the pointer must be a live ColumnViewRow instance.

```foundation
fn ColumnViewRowFrom(pointer *void, full bool) ColumnViewRow
```

#### `ColumnViewRowFromNullable`

Wraps a borrowed native ColumnViewRow that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ColumnViewRow.

```foundation
fn ColumnViewRowFromNullable(pointer *void) ColumnViewRow
```

#### `ColumnViewRowFromOptional`

Wraps a native ColumnViewRow that may be null.

SAFETY: the pointer must be null or a live ColumnViewRow.

```foundation
fn ColumnViewRowFromOptional(pointer *void, full bool) Option<ColumnViewRow>
```

#### `ColumnViewRowType`

Returns the registered type of ColumnViewRow.

```foundation
fn ColumnViewRowType() usize
```

#### `ColumnViewSorterFrom`

Wraps a native ColumnViewSorter, taking its reference when full.

SAFETY: the pointer must be a live ColumnViewSorter instance.

```foundation
fn ColumnViewSorterFrom(pointer *void, full bool) ColumnViewSorter
```

#### `ColumnViewSorterFromNullable`

Wraps a borrowed native ColumnViewSorter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ColumnViewSorter.

```foundation
fn ColumnViewSorterFromNullable(pointer *void) ColumnViewSorter
```

#### `ColumnViewSorterFromOptional`

Wraps a native ColumnViewSorter that may be null.

SAFETY: the pointer must be null or a live ColumnViewSorter.

```foundation
fn ColumnViewSorterFromOptional(pointer *void, full bool) Option<ColumnViewSorter>
```

#### `ColumnViewSorterType`

Returns the registered type of ColumnViewSorter.

```foundation
fn ColumnViewSorterType() usize
```

#### `ColumnViewType`

Returns the registered type of ColumnView.

```foundation
fn ColumnViewType() usize
```

#### `ComputeBounds`

Fills bounds, four floats, with where widget is drawn relative to
target, and tells whether both share an ancestor.

SAFETY: both widgets must be live and bounds must hold four floats.

```foundation
fn ComputeBounds(widget *void, target *void, bounds *f32) bool
```

#### `ConnectGestureCancel`

Runs a handler when a gesture is cancelled, for example when a touch
sequence is taken by another gesture, and returns the handler id.

```foundation
fn ConnectGestureCancel(gesture IsGesture, $handler fn() void) u64
```

#### `ConstantExpressionFrom`

Wraps a native ConstantExpression, taking its reference when full.

SAFETY: the pointer must be a live ConstantExpression instance.

```foundation
fn ConstantExpressionFrom(pointer *void, full bool) ConstantExpression
```

#### `ConstantExpressionFromNullable`

Wraps a borrowed native ConstantExpression that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ConstantExpression.

```foundation
fn ConstantExpressionFromNullable(pointer *void) ConstantExpression
```

#### `ConstantExpressionFromOptional`

Wraps a native ConstantExpression that may be null.

SAFETY: the pointer must be null or a live ConstantExpression.

```foundation
fn ConstantExpressionFromOptional(pointer *void, full bool) Option<ConstantExpression>
```

#### `ConstantExpressionType`

Returns the registered type of ConstantExpression.

```foundation
fn ConstantExpressionType() usize
```

#### `ContentFitFrom`

Returns the ContentFit for a native value.

```foundation
fn ContentFitFrom(value i32) ContentFit
```

#### `ContentFitValue`

Returns the native value of a ContentFit.

```foundation
fn ContentFitValue(value ContentFit) i32
```

#### `CornerTypeFrom`

Returns the CornerType for a native value.

```foundation
fn CornerTypeFrom(value i32) CornerType
```

#### `CornerTypeValue`

Returns the native value of a CornerType.

```foundation
fn CornerTypeValue(value CornerType) i32
```

#### `CssParserErrorFrom`

Returns the CssParserError for a native value.

```foundation
fn CssParserErrorFrom(value i32) CssParserError
```

#### `CssParserErrorValue`

Returns the native value of a CssParserError.

```foundation
fn CssParserErrorValue(value CssParserError) i32
```

#### `CssParserWarningFrom`

Returns the CssParserWarning for a native value.

```foundation
fn CssParserWarningFrom(value i32) CssParserWarning
```

#### `CssParserWarningValue`

Returns the native value of a CssParserWarning.

```foundation
fn CssParserWarningValue(value CssParserWarning) i32
```

#### `CssProviderFrom`

Wraps a native CssProvider, taking its reference when full.

SAFETY: the pointer must be a live CssProvider instance.

```foundation
fn CssProviderFrom(pointer *void, full bool) CssProvider
```

#### `CssProviderFromNullable`

Wraps a borrowed native CssProvider that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CssProvider.

```foundation
fn CssProviderFromNullable(pointer *void) CssProvider
```

#### `CssProviderFromOptional`

Wraps a native CssProvider that may be null.

SAFETY: the pointer must be null or a live CssProvider.

```foundation
fn CssProviderFromOptional(pointer *void, full bool) Option<CssProvider>
```

#### `CssProviderType`

Returns the registered type of CssProvider.

```foundation
fn CssProviderType() usize
```

#### `CssSectionFrom`

Wraps a native CssSection, taking its reference when full.

SAFETY: the pointer must be a live CssSection instance.

```foundation
fn CssSectionFrom(pointer *void, full bool) CssSection
```

#### `CssSectionFromNullable`

Wraps a borrowed native CssSection that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CssSection.

```foundation
fn CssSectionFromNullable(pointer *void) CssSection
```

#### `CssSectionFromOptional`

Wraps a native CssSection that may be null.

SAFETY: the pointer must be null or a live CssSection.

```foundation
fn CssSectionFromOptional(pointer *void, full bool) Option<CssSection>
```

#### `CssSectionType`

Returns the registered type of CssSection.

```foundation
fn CssSectionType() usize
```

#### `CustomFilterFrom`

Wraps a native CustomFilter, taking its reference when full.

SAFETY: the pointer must be a live CustomFilter instance.

```foundation
fn CustomFilterFrom(pointer *void, full bool) CustomFilter
```

#### `CustomFilterFromNullable`

Wraps a borrowed native CustomFilter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CustomFilter.

```foundation
fn CustomFilterFromNullable(pointer *void) CustomFilter
```

#### `CustomFilterFromOptional`

Wraps a native CustomFilter that may be null.

SAFETY: the pointer must be null or a live CustomFilter.

```foundation
fn CustomFilterFromOptional(pointer *void, full bool) Option<CustomFilter>
```

#### `CustomFilterType`

Returns the registered type of CustomFilter.

```foundation
fn CustomFilterType() usize
```

#### `CustomLayoutFrom`

Wraps a native CustomLayout, taking its reference when full.

SAFETY: the pointer must be a live CustomLayout instance.

```foundation
fn CustomLayoutFrom(pointer *void, full bool) CustomLayout
```

#### `CustomLayoutFromNullable`

Wraps a borrowed native CustomLayout that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CustomLayout.

```foundation
fn CustomLayoutFromNullable(pointer *void) CustomLayout
```

#### `CustomLayoutFromOptional`

Wraps a native CustomLayout that may be null.

SAFETY: the pointer must be null or a live CustomLayout.

```foundation
fn CustomLayoutFromOptional(pointer *void, full bool) Option<CustomLayout>
```

#### `CustomLayoutType`

Returns the registered type of CustomLayout.

```foundation
fn CustomLayoutType() usize
```

#### `CustomSorterFrom`

Wraps a native CustomSorter, taking its reference when full.

SAFETY: the pointer must be a live CustomSorter instance.

```foundation
fn CustomSorterFrom(pointer *void, full bool) CustomSorter
```

#### `CustomSorterFromNullable`

Wraps a borrowed native CustomSorter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live CustomSorter.

```foundation
fn CustomSorterFromNullable(pointer *void) CustomSorter
```

#### `CustomSorterFromOptional`

Wraps a native CustomSorter that may be null.

SAFETY: the pointer must be null or a live CustomSorter.

```foundation
fn CustomSorterFromOptional(pointer *void, full bool) Option<CustomSorter>
```

#### `CustomSorterType`

Returns the registered type of CustomSorter.

```foundation
fn CustomSorterType() usize
```

#### `DebugFlagsA11y`

The A11y flag of DebugFlags.

```foundation
fn DebugFlagsA11y() u32
```

#### `DebugFlagsActions`

The Actions flag of DebugFlags.

```foundation
fn DebugFlagsActions() u32
```

#### `DebugFlagsBuilder`

The Builder flag of DebugFlags.

```foundation
fn DebugFlagsBuilder() u32
```

#### `DebugFlagsBuilderObjects`

The BuilderObjects flag of DebugFlags.

```foundation
fn DebugFlagsBuilderObjects() u32
```

#### `DebugFlagsBuilderTrace`

The BuilderTrace flag of DebugFlags.

```foundation
fn DebugFlagsBuilderTrace() u32
```

#### `DebugFlagsCss`

The Css flag of DebugFlags.

```foundation
fn DebugFlagsCss() u32
```

#### `DebugFlagsGeometry`

The Geometry flag of DebugFlags.

```foundation
fn DebugFlagsGeometry() u32
```

#### `DebugFlagsIconfallback`

The Iconfallback flag of DebugFlags.

```foundation
fn DebugFlagsIconfallback() u32
```

#### `DebugFlagsIcontheme`

The Icontheme flag of DebugFlags.

```foundation
fn DebugFlagsIcontheme() u32
```

#### `DebugFlagsInteractive`

The Interactive flag of DebugFlags.

```foundation
fn DebugFlagsInteractive() u32
```

#### `DebugFlagsInvertTextDir`

The InvertTextDir flag of DebugFlags.

```foundation
fn DebugFlagsInvertTextDir() u32
```

#### `DebugFlagsKeybindings`

The Keybindings flag of DebugFlags.

```foundation
fn DebugFlagsKeybindings() u32
```

#### `DebugFlagsLayout`

The Layout flag of DebugFlags.

```foundation
fn DebugFlagsLayout() u32
```

#### `DebugFlagsModules`

The Modules flag of DebugFlags.

```foundation
fn DebugFlagsModules() u32
```

#### `DebugFlagsNoCssCache`

The NoCssCache flag of DebugFlags.

```foundation
fn DebugFlagsNoCssCache() u32
```

#### `DebugFlagsPrinting`

The Printing flag of DebugFlags.

```foundation
fn DebugFlagsPrinting() u32
```

#### `DebugFlagsSession`

The Session flag of DebugFlags.

```foundation
fn DebugFlagsSession() u32
```

#### `DebugFlagsSizeRequest`

The SizeRequest flag of DebugFlags.

```foundation
fn DebugFlagsSizeRequest() u32
```

#### `DebugFlagsSnapshot`

The Snapshot flag of DebugFlags.

```foundation
fn DebugFlagsSnapshot() u32
```

#### `DebugFlagsText`

The Text flag of DebugFlags.

```foundation
fn DebugFlagsText() u32
```

#### `DebugFlagsTouchscreen`

The Touchscreen flag of DebugFlags.

```foundation
fn DebugFlagsTouchscreen() u32
```

#### `DebugFlagsTree`

The Tree flag of DebugFlags.

```foundation
fn DebugFlagsTree() u32
```

#### `DefaultSettings`

Returns the default SitSettings, or null without a display.

SAFETY: the settings object is borrowed from SIT.

```foundation
fn DefaultSettings() *void
```

#### `DeleteTypeFrom`

Returns the DeleteType for a native value.

```foundation
fn DeleteTypeFrom(value i32) DeleteType
```

#### `DeleteTypeValue`

Returns the native value of a DeleteType.

```foundation
fn DeleteTypeValue(value DeleteType) i32
```

#### `DialogDismissed`

Tells whether an error only says the user dismissed a dialog.

```foundation
fn DialogDismissed(failure Error) bool
```

#### `DialogErrorFrom`

Returns the DialogError for a native value.

```foundation
fn DialogErrorFrom(value i32) DialogError
```

#### `DialogErrorValue`

Returns the native value of a DialogError.

```foundation
fn DialogErrorValue(value DialogError) i32
```

#### `DirectionTypeFrom`

Returns the DirectionType for a native value.

```foundation
fn DirectionTypeFrom(value i32) DirectionType
```

#### `DirectionTypeValue`

Returns the native value of a DirectionType.

```foundation
fn DirectionTypeValue(value DirectionType) i32
```

#### `DisablePortalInterfaces`

Prevents SIT from using the specified portals.

```foundation
fn DisablePortalInterfaces(portalInterfaces [String]) void
```

#### `DisablePortals`

Prevents SIT from using portals.

```foundation
fn DisablePortals() void
```

#### `DisableSetlocale`

Prevents [func@Sit.init] and [func@Sit.init_check] from calling
`setlocale()`.

```foundation
fn DisableSetlocale() void
```

#### `DragIconFrom`

Wraps a native DragIcon, taking its reference when full.

SAFETY: the pointer must be a live DragIcon instance.

```foundation
fn DragIconFrom(pointer *void, full bool) DragIcon
```

#### `DragIconFromNullable`

Wraps a borrowed native DragIcon that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DragIcon.

```foundation
fn DragIconFromNullable(pointer *void) DragIcon
```

#### `DragIconFromOptional`

Wraps a native DragIcon that may be null.

SAFETY: the pointer must be null or a live DragIcon.

```foundation
fn DragIconFromOptional(pointer *void, full bool) Option<DragIcon>
```

#### `DragIconSetFromPaintable`

Creates a `SitDragIcon` that shows @paintable, and associates it with the
drag operation.

```foundation
fn DragIconSetFromPaintable(drag IsDragOperation, paintable IsPaintable, hotX i32, hotY i32) void
```

#### `DragIconType`

Returns the registered type of DragIcon.

```foundation
fn DragIconType() usize
```

#### `DragSourceFrom`

Wraps a native DragSource, taking its reference when full.

SAFETY: the pointer must be a live DragSource instance.

```foundation
fn DragSourceFrom(pointer *void, full bool) DragSource
```

#### `DragSourceFromNullable`

Wraps a borrowed native DragSource that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DragSource.

```foundation
fn DragSourceFromNullable(pointer *void) DragSource
```

#### `DragSourceFromOptional`

Wraps a native DragSource that may be null.

SAFETY: the pointer must be null or a live DragSource.

```foundation
fn DragSourceFromOptional(pointer *void, full bool) Option<DragSource>
```

#### `DragSourceType`

Returns the registered type of DragSource.

```foundation
fn DragSourceType() usize
```

#### `DrawingAreaFrom`

Wraps a native DrawingArea, taking its reference when full.

SAFETY: the pointer must be a live DrawingArea instance.

```foundation
fn DrawingAreaFrom(pointer *void, full bool) DrawingArea
```

#### `DrawingAreaFromNullable`

Wraps a borrowed native DrawingArea that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DrawingArea.

```foundation
fn DrawingAreaFromNullable(pointer *void) DrawingArea
```

#### `DrawingAreaFromOptional`

Wraps a native DrawingArea that may be null.

SAFETY: the pointer must be null or a live DrawingArea.

```foundation
fn DrawingAreaFromOptional(pointer *void, full bool) Option<DrawingArea>
```

#### `DrawingAreaType`

Returns the registered type of DrawingArea.

```foundation
fn DrawingAreaType() usize
```

#### `DropControllerMotionFrom`

Wraps a native DropControllerMotion, taking its reference when full.

SAFETY: the pointer must be a live DropControllerMotion instance.

```foundation
fn DropControllerMotionFrom(pointer *void, full bool) DropControllerMotion
```

#### `DropControllerMotionFromNullable`

Wraps a borrowed native DropControllerMotion that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DropControllerMotion.

```foundation
fn DropControllerMotionFromNullable(pointer *void) DropControllerMotion
```

#### `DropControllerMotionFromOptional`

Wraps a native DropControllerMotion that may be null.

SAFETY: the pointer must be null or a live DropControllerMotion.

```foundation
fn DropControllerMotionFromOptional(pointer *void, full bool) Option<DropControllerMotion>
```

#### `DropControllerMotionType`

Returns the registered type of DropControllerMotion.

```foundation
fn DropControllerMotionType() usize
```

#### `DropDownFrom`

Wraps a native DropDown, taking its reference when full.

SAFETY: the pointer must be a live DropDown instance.

```foundation
fn DropDownFrom(pointer *void, full bool) DropDown
```

#### `DropDownFromNullable`

Wraps a borrowed native DropDown that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DropDown.

```foundation
fn DropDownFromNullable(pointer *void) DropDown
```

#### `DropDownFromOptional`

Wraps a native DropDown that may be null.

SAFETY: the pointer must be null or a live DropDown.

```foundation
fn DropDownFromOptional(pointer *void, full bool) Option<DropDown>
```

#### `DropDownType`

Returns the registered type of DropDown.

```foundation
fn DropDownType() usize
```

#### `DropTargetAsyncFrom`

Wraps a native DropTargetAsync, taking its reference when full.

SAFETY: the pointer must be a live DropTargetAsync instance.

```foundation
fn DropTargetAsyncFrom(pointer *void, full bool) DropTargetAsync
```

#### `DropTargetAsyncFromNullable`

Wraps a borrowed native DropTargetAsync that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DropTargetAsync.

```foundation
fn DropTargetAsyncFromNullable(pointer *void) DropTargetAsync
```

#### `DropTargetAsyncFromOptional`

Wraps a native DropTargetAsync that may be null.

SAFETY: the pointer must be null or a live DropTargetAsync.

```foundation
fn DropTargetAsyncFromOptional(pointer *void, full bool) Option<DropTargetAsync>
```

#### `DropTargetAsyncType`

Returns the registered type of DropTargetAsync.

```foundation
fn DropTargetAsyncType() usize
```

#### `DropTargetFrom`

Wraps a native DropTarget, taking its reference when full.

SAFETY: the pointer must be a live DropTarget instance.

```foundation
fn DropTargetFrom(pointer *void, full bool) DropTarget
```

#### `DropTargetFromNullable`

Wraps a borrowed native DropTarget that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live DropTarget.

```foundation
fn DropTargetFromNullable(pointer *void) DropTarget
```

#### `DropTargetFromOptional`

Wraps a native DropTarget that may be null.

SAFETY: the pointer must be null or a live DropTarget.

```foundation
fn DropTargetFromOptional(pointer *void, full bool) Option<DropTarget>
```

#### `DropTargetType`

Returns the registered type of DropTarget.

```foundation
fn DropTargetType() usize
```

#### `EditableFrom`

Wraps a native Editable, taking its reference when full.

SAFETY: the pointer must be a live Editable instance.

```foundation
fn EditableFrom(pointer *void, full bool) Editable
```

#### `EditableFromNullable`

Wraps a borrowed native Editable that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Editable.

```foundation
fn EditableFromNullable(pointer *void) Editable
```

#### `EditableFromOptional`

Wraps a native Editable that may be null.

SAFETY: the pointer must be null or a live Editable.

```foundation
fn EditableFromOptional(pointer *void, full bool) Option<Editable>
```

#### `EditableInsertText`

Inserts text at a character position of an editable field and returns
the position after the inserted text.

```foundation
fn EditableInsertText(editable IsEditable, value String, position i32) i32
```

#### `EditableLabelFrom`

Wraps a native EditableLabel, taking its reference when full.

SAFETY: the pointer must be a live EditableLabel instance.

```foundation
fn EditableLabelFrom(pointer *void, full bool) EditableLabel
```

#### `EditableLabelFromNullable`

Wraps a borrowed native EditableLabel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live EditableLabel.

```foundation
fn EditableLabelFromNullable(pointer *void) EditableLabel
```

#### `EditableLabelFromOptional`

Wraps a native EditableLabel that may be null.

SAFETY: the pointer must be null or a live EditableLabel.

```foundation
fn EditableLabelFromOptional(pointer *void, full bool) Option<EditableLabel>
```

#### `EditableLabelType`

Returns the registered type of EditableLabel.

```foundation
fn EditableLabelType() usize
```

#### `EditablePropertiesFrom`

Returns the EditableProperties for a native value.

```foundation
fn EditablePropertiesFrom(value i32) EditableProperties
```

#### `EditablePropertiesValue`

Returns the native value of a EditableProperties.

```foundation
fn EditablePropertiesValue(value EditableProperties) i32
```

#### `EditableType`

Returns the registered type of Editable.

```foundation
fn EditableType() usize
```

#### `EmojiChooserFrom`

Wraps a native EmojiChooser, taking its reference when full.

SAFETY: the pointer must be a live EmojiChooser instance.

```foundation
fn EmojiChooserFrom(pointer *void, full bool) EmojiChooser
```

#### `EmojiChooserFromNullable`

Wraps a borrowed native EmojiChooser that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live EmojiChooser.

```foundation
fn EmojiChooserFromNullable(pointer *void) EmojiChooser
```

#### `EmojiChooserFromOptional`

Wraps a native EmojiChooser that may be null.

SAFETY: the pointer must be null or a live EmojiChooser.

```foundation
fn EmojiChooserFromOptional(pointer *void, full bool) Option<EmojiChooser>
```

#### `EmojiChooserType`

Returns the registered type of EmojiChooser.

```foundation
fn EmojiChooserType() usize
```

#### `EntryBufferFrom`

Wraps a native EntryBuffer, taking its reference when full.

SAFETY: the pointer must be a live EntryBuffer instance.

```foundation
fn EntryBufferFrom(pointer *void, full bool) EntryBuffer
```

#### `EntryBufferFromNullable`

Wraps a borrowed native EntryBuffer that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live EntryBuffer.

```foundation
fn EntryBufferFromNullable(pointer *void) EntryBuffer
```

#### `EntryBufferFromOptional`

Wraps a native EntryBuffer that may be null.

SAFETY: the pointer must be null or a live EntryBuffer.

```foundation
fn EntryBufferFromOptional(pointer *void, full bool) Option<EntryBuffer>
```

#### `EntryBufferType`

Returns the registered type of EntryBuffer.

```foundation
fn EntryBufferType() usize
```

#### `EntryFrom`

Wraps a native Entry, taking its reference when full.

SAFETY: the pointer must be a live Entry instance.

```foundation
fn EntryFrom(pointer *void, full bool) Entry
```

#### `EntryFromNullable`

Wraps a borrowed native Entry that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Entry.

```foundation
fn EntryFromNullable(pointer *void) Entry
```

#### `EntryFromOptional`

Wraps a native Entry that may be null.

SAFETY: the pointer must be null or a live Entry.

```foundation
fn EntryFromOptional(pointer *void, full bool) Option<Entry>
```

#### `EntryIconPositionFrom`

Returns the EntryIconPosition for a native value.

```foundation
fn EntryIconPositionFrom(value i32) EntryIconPosition
```

#### `EntryIconPositionValue`

Returns the native value of a EntryIconPosition.

```foundation
fn EntryIconPositionValue(value EntryIconPosition) i32
```

#### `EntryType`

Returns the registered type of Entry.

```foundation
fn EntryType() usize
```

#### `EnumeratePrinters`

Calls a function for all printers that are known to SIT.

```foundation
fn EnumeratePrinters($func fn(Printer) bool, wait bool) void
```

#### `EventControllerFocusFrom`

Wraps a native EventControllerFocus, taking its reference when full.

SAFETY: the pointer must be a live EventControllerFocus instance.

```foundation
fn EventControllerFocusFrom(pointer *void, full bool) EventControllerFocus
```

#### `EventControllerFocusFromNullable`

Wraps a borrowed native EventControllerFocus that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live EventControllerFocus.

```foundation
fn EventControllerFocusFromNullable(pointer *void) EventControllerFocus
```

#### `EventControllerFocusFromOptional`

Wraps a native EventControllerFocus that may be null.

SAFETY: the pointer must be null or a live EventControllerFocus.

```foundation
fn EventControllerFocusFromOptional(pointer *void, full bool) Option<EventControllerFocus>
```

#### `EventControllerFocusType`

Returns the registered type of EventControllerFocus.

```foundation
fn EventControllerFocusType() usize
```

#### `EventControllerFrom`

Wraps a native EventController, taking its reference when full.

SAFETY: the pointer must be a live EventController instance.

```foundation
fn EventControllerFrom(pointer *void, full bool) EventController
```

#### `EventControllerFromNullable`

Wraps a borrowed native EventController that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live EventController.

```foundation
fn EventControllerFromNullable(pointer *void) EventController
```

#### `EventControllerFromOptional`

Wraps a native EventController that may be null.

SAFETY: the pointer must be null or a live EventController.

```foundation
fn EventControllerFromOptional(pointer *void, full bool) Option<EventController>
```

#### `EventControllerKeyFrom`

Wraps a native EventControllerKey, taking its reference when full.

SAFETY: the pointer must be a live EventControllerKey instance.

```foundation
fn EventControllerKeyFrom(pointer *void, full bool) EventControllerKey
```

#### `EventControllerKeyFromNullable`

Wraps a borrowed native EventControllerKey that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live EventControllerKey.

```foundation
fn EventControllerKeyFromNullable(pointer *void) EventControllerKey
```

#### `EventControllerKeyFromOptional`

Wraps a native EventControllerKey that may be null.

SAFETY: the pointer must be null or a live EventControllerKey.

```foundation
fn EventControllerKeyFromOptional(pointer *void, full bool) Option<EventControllerKey>
```

#### `EventControllerKeyType`

Returns the registered type of EventControllerKey.

```foundation
fn EventControllerKeyType() usize
```

#### `EventControllerLegacyFrom`

Wraps a native EventControllerLegacy, taking its reference when full.

SAFETY: the pointer must be a live EventControllerLegacy instance.

```foundation
fn EventControllerLegacyFrom(pointer *void, full bool) EventControllerLegacy
```

#### `EventControllerLegacyFromNullable`

Wraps a borrowed native EventControllerLegacy that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live EventControllerLegacy.

```foundation
fn EventControllerLegacyFromNullable(pointer *void) EventControllerLegacy
```

#### `EventControllerLegacyFromOptional`

Wraps a native EventControllerLegacy that may be null.

SAFETY: the pointer must be null or a live EventControllerLegacy.

```foundation
fn EventControllerLegacyFromOptional(pointer *void, full bool) Option<EventControllerLegacy>
```

#### `EventControllerLegacyType`

Returns the registered type of EventControllerLegacy.

```foundation
fn EventControllerLegacyType() usize
```

#### `EventControllerMotionFrom`

Wraps a native EventControllerMotion, taking its reference when full.

SAFETY: the pointer must be a live EventControllerMotion instance.

```foundation
fn EventControllerMotionFrom(pointer *void, full bool) EventControllerMotion
```

#### `EventControllerMotionFromNullable`

Wraps a borrowed native EventControllerMotion that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live EventControllerMotion.

```foundation
fn EventControllerMotionFromNullable(pointer *void) EventControllerMotion
```

#### `EventControllerMotionFromOptional`

Wraps a native EventControllerMotion that may be null.

SAFETY: the pointer must be null or a live EventControllerMotion.

```foundation
fn EventControllerMotionFromOptional(pointer *void, full bool) Option<EventControllerMotion>
```

#### `EventControllerMotionType`

Returns the registered type of EventControllerMotion.

```foundation
fn EventControllerMotionType() usize
```

#### `EventControllerScrollFlagsBothAxes`

The BothAxes flag of EventControllerScrollFlags.

```foundation
fn EventControllerScrollFlagsBothAxes() u32
```

#### `EventControllerScrollFlagsDiscrete`

The Discrete flag of EventControllerScrollFlags.

```foundation
fn EventControllerScrollFlagsDiscrete() u32
```

#### `EventControllerScrollFlagsHorizontal`

The Horizontal flag of EventControllerScrollFlags.

```foundation
fn EventControllerScrollFlagsHorizontal() u32
```

#### `EventControllerScrollFlagsKinetic`

The Kinetic flag of EventControllerScrollFlags.

```foundation
fn EventControllerScrollFlagsKinetic() u32
```

#### `EventControllerScrollFlagsNone`

The None flag of EventControllerScrollFlags.

```foundation
fn EventControllerScrollFlagsNone() u32
```

#### `EventControllerScrollFlagsPhysicalDirection`

The PhysicalDirection flag of EventControllerScrollFlags.

```foundation
fn EventControllerScrollFlagsPhysicalDirection() u32
```

#### `EventControllerScrollFlagsVertical`

The Vertical flag of EventControllerScrollFlags.

```foundation
fn EventControllerScrollFlagsVertical() u32
```

#### `EventControllerScrollFrom`

Wraps a native EventControllerScroll, taking its reference when full.

SAFETY: the pointer must be a live EventControllerScroll instance.

```foundation
fn EventControllerScrollFrom(pointer *void, full bool) EventControllerScroll
```

#### `EventControllerScrollFromNullable`

Wraps a borrowed native EventControllerScroll that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live EventControllerScroll.

```foundation
fn EventControllerScrollFromNullable(pointer *void) EventControllerScroll
```

#### `EventControllerScrollFromOptional`

Wraps a native EventControllerScroll that may be null.

SAFETY: the pointer must be null or a live EventControllerScroll.

```foundation
fn EventControllerScrollFromOptional(pointer *void, full bool) Option<EventControllerScroll>
```

#### `EventControllerScrollType`

Returns the registered type of EventControllerScroll.

```foundation
fn EventControllerScrollType() usize
```

#### `EventControllerType`

Returns the registered type of EventController.

```foundation
fn EventControllerType() usize
```

#### `EventSequenceStateFrom`

Returns the EventSequenceState for a native value.

```foundation
fn EventSequenceStateFrom(value i32) EventSequenceState
```

#### `EventSequenceStateValue`

Returns the native value of a EventSequenceState.

```foundation
fn EventSequenceStateValue(value EventSequenceState) i32
```

#### `EveryFilterFrom`

Wraps a native EveryFilter, taking its reference when full.

SAFETY: the pointer must be a live EveryFilter instance.

```foundation
fn EveryFilterFrom(pointer *void, full bool) EveryFilter
```

#### `EveryFilterFromNullable`

Wraps a borrowed native EveryFilter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live EveryFilter.

```foundation
fn EveryFilterFromNullable(pointer *void) EveryFilter
```

#### `EveryFilterFromOptional`

Wraps a native EveryFilter that may be null.

SAFETY: the pointer must be null or a live EveryFilter.

```foundation
fn EveryFilterFromOptional(pointer *void, full bool) Option<EveryFilter>
```

#### `EveryFilterType`

Returns the registered type of EveryFilter.

```foundation
fn EveryFilterType() usize
```

#### `ExpanderFrom`

Wraps a native Expander, taking its reference when full.

SAFETY: the pointer must be a live Expander instance.

```foundation
fn ExpanderFrom(pointer *void, full bool) Expander
```

#### `ExpanderFromNullable`

Wraps a borrowed native Expander that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Expander.

```foundation
fn ExpanderFromNullable(pointer *void) Expander
```

#### `ExpanderFromOptional`

Wraps a native Expander that may be null.

SAFETY: the pointer must be null or a live Expander.

```foundation
fn ExpanderFromOptional(pointer *void, full bool) Option<Expander>
```

#### `ExpanderType`

Returns the registered type of Expander.

```foundation
fn ExpanderType() usize
```

#### `ExpressionFrom`

Wraps a native Expression, taking its reference when full.

SAFETY: the pointer must be a live Expression instance.

```foundation
fn ExpressionFrom(pointer *void, full bool) Expression
```

#### `ExpressionFromNullable`

Wraps a borrowed native Expression that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Expression.

```foundation
fn ExpressionFromNullable(pointer *void) Expression
```

#### `ExpressionFromOptional`

Wraps a native Expression that may be null.

SAFETY: the pointer must be null or a live Expression.

```foundation
fn ExpressionFromOptional(pointer *void, full bool) Option<Expression>
```

#### `ExpressionType`

Returns the registered type of Expression.

```foundation
fn ExpressionType() usize
```

#### `ExpressionWatchFrom`

Wraps a native ExpressionWatch, taking its reference when full.

SAFETY: the pointer must be a live ExpressionWatch instance.

```foundation
fn ExpressionWatchFrom(pointer *void, full bool) ExpressionWatch
```

#### `ExpressionWatchFromNullable`

Wraps a borrowed native ExpressionWatch that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ExpressionWatch.

```foundation
fn ExpressionWatchFromNullable(pointer *void) ExpressionWatch
```

#### `ExpressionWatchFromOptional`

Wraps a native ExpressionWatch that may be null.

SAFETY: the pointer must be null or a live ExpressionWatch.

```foundation
fn ExpressionWatchFromOptional(pointer *void, full bool) Option<ExpressionWatch>
```

#### `ExpressionWatchType`

Returns the registered type of ExpressionWatch.

```foundation
fn ExpressionWatchType() usize
```

#### `FileChooserActionFrom`

Returns the FileChooserAction for a native value.

```foundation
fn FileChooserActionFrom(value i32) FileChooserAction
```

#### `FileChooserActionValue`

Returns the native value of a FileChooserAction.

```foundation
fn FileChooserActionValue(value FileChooserAction) i32
```

#### `FileDialogFrom`

Wraps a native FileDialog, taking its reference when full.

SAFETY: the pointer must be a live FileDialog instance.

```foundation
fn FileDialogFrom(pointer *void, full bool) FileDialog
```

#### `FileDialogFromNullable`

Wraps a borrowed native FileDialog that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FileDialog.

```foundation
fn FileDialogFromNullable(pointer *void) FileDialog
```

#### `FileDialogFromOptional`

Wraps a native FileDialog that may be null.

SAFETY: the pointer must be null or a live FileDialog.

```foundation
fn FileDialogFromOptional(pointer *void, full bool) Option<FileDialog>
```

#### `FileDialogType`

Returns the registered type of FileDialog.

```foundation
fn FileDialogType() usize
```

#### `FileFilterFrom`

Wraps a native FileFilter, taking its reference when full.

SAFETY: the pointer must be a live FileFilter instance.

```foundation
fn FileFilterFrom(pointer *void, full bool) FileFilter
```

#### `FileFilterFromNullable`

Wraps a borrowed native FileFilter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FileFilter.

```foundation
fn FileFilterFromNullable(pointer *void) FileFilter
```

#### `FileFilterFromOptional`

Wraps a native FileFilter that may be null.

SAFETY: the pointer must be null or a live FileFilter.

```foundation
fn FileFilterFromOptional(pointer *void, full bool) Option<FileFilter>
```

#### `FileFilterType`

Returns the registered type of FileFilter.

```foundation
fn FileFilterType() usize
```

#### `FileLauncherFrom`

Wraps a native FileLauncher, taking its reference when full.

SAFETY: the pointer must be a live FileLauncher instance.

```foundation
fn FileLauncherFrom(pointer *void, full bool) FileLauncher
```

#### `FileLauncherFromNullable`

Wraps a borrowed native FileLauncher that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FileLauncher.

```foundation
fn FileLauncherFromNullable(pointer *void) FileLauncher
```

#### `FileLauncherFromOptional`

Wraps a native FileLauncher that may be null.

SAFETY: the pointer must be null or a live FileLauncher.

```foundation
fn FileLauncherFromOptional(pointer *void, full bool) Option<FileLauncher>
```

#### `FileLauncherType`

Returns the registered type of FileLauncher.

```foundation
fn FileLauncherType() usize
```

#### `FileLoadAsync`

Local files are read through io_uring where the kernel allows it, and on the
worker pool otherwise.

```foundation
fn FileLoadAsync(file IsFile, qos Qos, cancellable IsCancellable, $callbackValue fn(Object, AsyncResult) void) void
```

#### `FilterChangeFrom`

Returns the FilterChange for a native value.

```foundation
fn FilterChangeFrom(value i32) FilterChange
```

#### `FilterChangeValue`

Returns the native value of a FilterChange.

```foundation
fn FilterChangeValue(value FilterChange) i32
```

#### `FilterFrom`

Wraps a native Filter, taking its reference when full.

SAFETY: the pointer must be a live Filter instance.

```foundation
fn FilterFrom(pointer *void, full bool) Filter
```

#### `FilterFromNullable`

Wraps a borrowed native Filter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Filter.

```foundation
fn FilterFromNullable(pointer *void) Filter
```

#### `FilterFromOptional`

Wraps a native Filter that may be null.

SAFETY: the pointer must be null or a live Filter.

```foundation
fn FilterFromOptional(pointer *void, full bool) Option<Filter>
```

#### `FilterListModelFrom`

Wraps a native FilterListModel, taking its reference when full.

SAFETY: the pointer must be a live FilterListModel instance.

```foundation
fn FilterListModelFrom(pointer *void, full bool) FilterListModel
```

#### `FilterListModelFromNullable`

Wraps a borrowed native FilterListModel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FilterListModel.

```foundation
fn FilterListModelFromNullable(pointer *void) FilterListModel
```

#### `FilterListModelFromOptional`

Wraps a native FilterListModel that may be null.

SAFETY: the pointer must be null or a live FilterListModel.

```foundation
fn FilterListModelFromOptional(pointer *void, full bool) Option<FilterListModel>
```

#### `FilterListModelType`

Returns the registered type of FilterListModel.

```foundation
fn FilterListModelType() usize
```

#### `FilterMatchFrom`

Returns the FilterMatch for a native value.

```foundation
fn FilterMatchFrom(value i32) FilterMatch
```

#### `FilterMatchValue`

Returns the native value of a FilterMatch.

```foundation
fn FilterMatchValue(value FilterMatch) i32
```

#### `FilterType`

Returns the registered type of Filter.

```foundation
fn FilterType() usize
```

#### `FirstChild`

Returns the first child of a widget, or null.

SAFETY: widget must be live; the child is borrowed.

```foundation
fn FirstChild(widget *void) *void
```

#### `FixedFrom`

Wraps a native Fixed, taking its reference when full.

SAFETY: the pointer must be a live Fixed instance.

```foundation
fn FixedFrom(pointer *void, full bool) Fixed
```

#### `FixedFromNullable`

Wraps a borrowed native Fixed that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Fixed.

```foundation
fn FixedFromNullable(pointer *void) Fixed
```

#### `FixedFromOptional`

Wraps a native Fixed that may be null.

SAFETY: the pointer must be null or a live Fixed.

```foundation
fn FixedFromOptional(pointer *void, full bool) Option<Fixed>
```

#### `FixedLayoutChildFrom`

Wraps a native FixedLayoutChild, taking its reference when full.

SAFETY: the pointer must be a live FixedLayoutChild instance.

```foundation
fn FixedLayoutChildFrom(pointer *void, full bool) FixedLayoutChild
```

#### `FixedLayoutChildFromNullable`

Wraps a borrowed native FixedLayoutChild that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FixedLayoutChild.

```foundation
fn FixedLayoutChildFromNullable(pointer *void) FixedLayoutChild
```

#### `FixedLayoutChildFromOptional`

Wraps a native FixedLayoutChild that may be null.

SAFETY: the pointer must be null or a live FixedLayoutChild.

```foundation
fn FixedLayoutChildFromOptional(pointer *void, full bool) Option<FixedLayoutChild>
```

#### `FixedLayoutChildType`

Returns the registered type of FixedLayoutChild.

```foundation
fn FixedLayoutChildType() usize
```

#### `FixedLayoutFrom`

Wraps a native FixedLayout, taking its reference when full.

SAFETY: the pointer must be a live FixedLayout instance.

```foundation
fn FixedLayoutFrom(pointer *void, full bool) FixedLayout
```

#### `FixedLayoutFromNullable`

Wraps a borrowed native FixedLayout that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FixedLayout.

```foundation
fn FixedLayoutFromNullable(pointer *void) FixedLayout
```

#### `FixedLayoutFromOptional`

Wraps a native FixedLayout that may be null.

SAFETY: the pointer must be null or a live FixedLayout.

```foundation
fn FixedLayoutFromOptional(pointer *void, full bool) Option<FixedLayout>
```

#### `FixedLayoutType`

Returns the registered type of FixedLayout.

```foundation
fn FixedLayoutType() usize
```

#### `FixedType`

Returns the registered type of Fixed.

```foundation
fn FixedType() usize
```

#### `FlattenListModelFrom`

Wraps a native FlattenListModel, taking its reference when full.

SAFETY: the pointer must be a live FlattenListModel instance.

```foundation
fn FlattenListModelFrom(pointer *void, full bool) FlattenListModel
```

#### `FlattenListModelFromNullable`

Wraps a borrowed native FlattenListModel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FlattenListModel.

```foundation
fn FlattenListModelFromNullable(pointer *void) FlattenListModel
```

#### `FlattenListModelFromOptional`

Wraps a native FlattenListModel that may be null.

SAFETY: the pointer must be null or a live FlattenListModel.

```foundation
fn FlattenListModelFromOptional(pointer *void, full bool) Option<FlattenListModel>
```

#### `FlattenListModelType`

Returns the registered type of FlattenListModel.

```foundation
fn FlattenListModelType() usize
```

#### `FlowBoxChildFrom`

Wraps a native FlowBoxChild, taking its reference when full.

SAFETY: the pointer must be a live FlowBoxChild instance.

```foundation
fn FlowBoxChildFrom(pointer *void, full bool) FlowBoxChild
```

#### `FlowBoxChildFromNullable`

Wraps a borrowed native FlowBoxChild that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FlowBoxChild.

```foundation
fn FlowBoxChildFromNullable(pointer *void) FlowBoxChild
```

#### `FlowBoxChildFromOptional`

Wraps a native FlowBoxChild that may be null.

SAFETY: the pointer must be null or a live FlowBoxChild.

```foundation
fn FlowBoxChildFromOptional(pointer *void, full bool) Option<FlowBoxChild>
```

#### `FlowBoxChildType`

Returns the registered type of FlowBoxChild.

```foundation
fn FlowBoxChildType() usize
```

#### `FlowBoxFrom`

Wraps a native FlowBox, taking its reference when full.

SAFETY: the pointer must be a live FlowBox instance.

```foundation
fn FlowBoxFrom(pointer *void, full bool) FlowBox
```

#### `FlowBoxFromNullable`

Wraps a borrowed native FlowBox that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FlowBox.

```foundation
fn FlowBoxFromNullable(pointer *void) FlowBox
```

#### `FlowBoxFromOptional`

Wraps a native FlowBox that may be null.

SAFETY: the pointer must be null or a live FlowBox.

```foundation
fn FlowBoxFromOptional(pointer *void, full bool) Option<FlowBox>
```

#### `FlowBoxType`

Returns the registered type of FlowBox.

```foundation
fn FlowBoxType() usize
```

#### `FontDialogButtonFrom`

Wraps a native FontDialogButton, taking its reference when full.

SAFETY: the pointer must be a live FontDialogButton instance.

```foundation
fn FontDialogButtonFrom(pointer *void, full bool) FontDialogButton
```

#### `FontDialogButtonFromNullable`

Wraps a borrowed native FontDialogButton that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FontDialogButton.

```foundation
fn FontDialogButtonFromNullable(pointer *void) FontDialogButton
```

#### `FontDialogButtonFromOptional`

Wraps a native FontDialogButton that may be null.

SAFETY: the pointer must be null or a live FontDialogButton.

```foundation
fn FontDialogButtonFromOptional(pointer *void, full bool) Option<FontDialogButton>
```

#### `FontDialogButtonType`

Returns the registered type of FontDialogButton.

```foundation
fn FontDialogButtonType() usize
```

#### `FontDialogFrom`

Wraps a native FontDialog, taking its reference when full.

SAFETY: the pointer must be a live FontDialog instance.

```foundation
fn FontDialogFrom(pointer *void, full bool) FontDialog
```

#### `FontDialogFromNullable`

Wraps a borrowed native FontDialog that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live FontDialog.

```foundation
fn FontDialogFromNullable(pointer *void) FontDialog
```

#### `FontDialogFromOptional`

Wraps a native FontDialog that may be null.

SAFETY: the pointer must be null or a live FontDialog.

```foundation
fn FontDialogFromOptional(pointer *void, full bool) Option<FontDialog>
```

#### `FontDialogType`

Returns the registered type of FontDialog.

```foundation
fn FontDialogType() usize
```

#### `FontLevelFrom`

Returns the FontLevel for a native value.

```foundation
fn FontLevelFrom(value i32) FontLevel
```

#### `FontLevelValue`

Returns the native value of a FontLevel.

```foundation
fn FontLevelValue(value FontLevel) i32
```

#### `FontRenderingFrom`

Returns the FontRendering for a native value.

```foundation
fn FontRenderingFrom(value i32) FontRendering
```

#### `FontRenderingValue`

Returns the native value of a FontRendering.

```foundation
fn FontRenderingValue(value FontRendering) i32
```

#### `FrameClock`

Returns the frame clock of a realized widget, or null.

SAFETY: widget must be live; the clock is borrowed.

```foundation
fn FrameClock(widget *void) *void
```

#### `FrameFrom`

Wraps a native Frame, taking its reference when full.

SAFETY: the pointer must be a live Frame instance.

```foundation
fn FrameFrom(pointer *void, full bool) Frame
```

#### `FrameFromNullable`

Wraps a borrowed native Frame that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Frame.

```foundation
fn FrameFromNullable(pointer *void) Frame
```

#### `FrameFromOptional`

Wraps a native Frame that may be null.

SAFETY: the pointer must be null or a live Frame.

```foundation
fn FrameFromOptional(pointer *void, full bool) Option<Frame>
```

#### `FrameType`

Returns the registered type of Frame.

```foundation
fn FrameType() usize
```

#### `FutureAllFinish`

Calls sit_future_all_finish.

```foundation
fn FutureAllFinish(resultValue IsAsyncResult) Result<bool, Error>
```

#### `FutureAnyFinish`

Calls sit_future_any_finish.

```foundation
fn FutureAnyFinish(resultValue IsAsyncResult) Result<i32, Error>
```

#### `FutureFrom`

Wraps a native Future, taking its reference when full.

SAFETY: the pointer must be a live Future instance.

```foundation
fn FutureFrom(pointer *void, full bool) Future
```

#### `FutureFromNullable`

Wraps a borrowed native Future that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Future.

```foundation
fn FutureFromNullable(pointer *void) Future
```

#### `FutureFromOptional`

Wraps a native Future that may be null.

SAFETY: the pointer must be null or a live Future.

```foundation
fn FutureFromOptional(pointer *void, full bool) Option<Future>
```

#### `FutureRaceFinish`

Calls sit_future_race_finish.

```foundation
fn FutureRaceFinish(resultValue IsAsyncResult) Result<i32, Error>
```

#### `FutureType`

Returns the registered type of Future.

```foundation
fn FutureType() usize
```

#### `GLAreaFrom`

Wraps a native GLArea, taking its reference when full.

SAFETY: the pointer must be a live GLArea instance.

```foundation
fn GLAreaFrom(pointer *void, full bool) GLArea
```

#### `GLAreaFromNullable`

Wraps a borrowed native GLArea that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GLArea.

```foundation
fn GLAreaFromNullable(pointer *void) GLArea
```

#### `GLAreaFromOptional`

Wraps a native GLArea that may be null.

SAFETY: the pointer must be null or a live GLArea.

```foundation
fn GLAreaFromOptional(pointer *void, full bool) Option<GLArea>
```

#### `GLAreaType`

Returns the registered type of GLArea.

```foundation
fn GLAreaType() usize
```

#### `GestureClickFrom`

Wraps a native GestureClick, taking its reference when full.

SAFETY: the pointer must be a live GestureClick instance.

```foundation
fn GestureClickFrom(pointer *void, full bool) GestureClick
```

#### `GestureClickFromNullable`

Wraps a borrowed native GestureClick that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GestureClick.

```foundation
fn GestureClickFromNullable(pointer *void) GestureClick
```

#### `GestureClickFromOptional`

Wraps a native GestureClick that may be null.

SAFETY: the pointer must be null or a live GestureClick.

```foundation
fn GestureClickFromOptional(pointer *void, full bool) Option<GestureClick>
```

#### `GestureClickType`

Returns the registered type of GestureClick.

```foundation
fn GestureClickType() usize
```

#### `GestureConnectBegin`

Calls handler with the event sequence when a gesture is recognized.

```foundation
fn GestureConnectBegin(gesture IsGesture, $handler fn(*void) void) u64
```

#### `GestureConnectCancel`

Calls handler with the event sequence when a gesture is cancelled.

```foundation
fn GestureConnectCancel(gesture IsGesture, $handler fn(*void) void) u64
```

#### `GestureConnectEnd`

Calls handler with the event sequence when a gesture ends.

```foundation
fn GestureConnectEnd(gesture IsGesture, $handler fn(*void) void) u64
```

#### `GestureConnectUpdate`

Calls handler with the event sequence when a tracked sequence moves.

```foundation
fn GestureConnectUpdate(gesture IsGesture, $handler fn(*void) void) u64
```

#### `GestureDragFrom`

Wraps a native GestureDrag, taking its reference when full.

SAFETY: the pointer must be a live GestureDrag instance.

```foundation
fn GestureDragFrom(pointer *void, full bool) GestureDrag
```

#### `GestureDragFromNullable`

Wraps a borrowed native GestureDrag that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GestureDrag.

```foundation
fn GestureDragFromNullable(pointer *void) GestureDrag
```

#### `GestureDragFromOptional`

Wraps a native GestureDrag that may be null.

SAFETY: the pointer must be null or a live GestureDrag.

```foundation
fn GestureDragFromOptional(pointer *void, full bool) Option<GestureDrag>
```

#### `GestureDragType`

Returns the registered type of GestureDrag.

```foundation
fn GestureDragType() usize
```

#### `GestureFrom`

Wraps a native Gesture, taking its reference when full.

SAFETY: the pointer must be a live Gesture instance.

```foundation
fn GestureFrom(pointer *void, full bool) Gesture
```

#### `GestureFromNullable`

Wraps a borrowed native Gesture that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Gesture.

```foundation
fn GestureFromNullable(pointer *void) Gesture
```

#### `GestureFromOptional`

Wraps a native Gesture that may be null.

SAFETY: the pointer must be null or a live Gesture.

```foundation
fn GestureFromOptional(pointer *void, full bool) Option<Gesture>
```

#### `GestureLongPressFrom`

Wraps a native GestureLongPress, taking its reference when full.

SAFETY: the pointer must be a live GestureLongPress instance.

```foundation
fn GestureLongPressFrom(pointer *void, full bool) GestureLongPress
```

#### `GestureLongPressFromNullable`

Wraps a borrowed native GestureLongPress that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GestureLongPress.

```foundation
fn GestureLongPressFromNullable(pointer *void) GestureLongPress
```

#### `GestureLongPressFromOptional`

Wraps a native GestureLongPress that may be null.

SAFETY: the pointer must be null or a live GestureLongPress.

```foundation
fn GestureLongPressFromOptional(pointer *void, full bool) Option<GestureLongPress>
```

#### `GestureLongPressType`

Returns the registered type of GestureLongPress.

```foundation
fn GestureLongPressType() usize
```

#### `GesturePanFrom`

Wraps a native GesturePan, taking its reference when full.

SAFETY: the pointer must be a live GesturePan instance.

```foundation
fn GesturePanFrom(pointer *void, full bool) GesturePan
```

#### `GesturePanFromNullable`

Wraps a borrowed native GesturePan that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GesturePan.

```foundation
fn GesturePanFromNullable(pointer *void) GesturePan
```

#### `GesturePanFromOptional`

Wraps a native GesturePan that may be null.

SAFETY: the pointer must be null or a live GesturePan.

```foundation
fn GesturePanFromOptional(pointer *void, full bool) Option<GesturePan>
```

#### `GesturePanType`

Returns the registered type of GesturePan.

```foundation
fn GesturePanType() usize
```

#### `GestureRotateFrom`

Wraps a native GestureRotate, taking its reference when full.

SAFETY: the pointer must be a live GestureRotate instance.

```foundation
fn GestureRotateFrom(pointer *void, full bool) GestureRotate
```

#### `GestureRotateFromNullable`

Wraps a borrowed native GestureRotate that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GestureRotate.

```foundation
fn GestureRotateFromNullable(pointer *void) GestureRotate
```

#### `GestureRotateFromOptional`

Wraps a native GestureRotate that may be null.

SAFETY: the pointer must be null or a live GestureRotate.

```foundation
fn GestureRotateFromOptional(pointer *void, full bool) Option<GestureRotate>
```

#### `GestureRotateType`

Returns the registered type of GestureRotate.

```foundation
fn GestureRotateType() usize
```

#### `GestureSingleFrom`

Wraps a native GestureSingle, taking its reference when full.

SAFETY: the pointer must be a live GestureSingle instance.

```foundation
fn GestureSingleFrom(pointer *void, full bool) GestureSingle
```

#### `GestureSingleFromNullable`

Wraps a borrowed native GestureSingle that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GestureSingle.

```foundation
fn GestureSingleFromNullable(pointer *void) GestureSingle
```

#### `GestureSingleFromOptional`

Wraps a native GestureSingle that may be null.

SAFETY: the pointer must be null or a live GestureSingle.

```foundation
fn GestureSingleFromOptional(pointer *void, full bool) Option<GestureSingle>
```

#### `GestureSingleType`

Returns the registered type of GestureSingle.

```foundation
fn GestureSingleType() usize
```

#### `GestureStylusFrom`

Wraps a native GestureStylus, taking its reference when full.

SAFETY: the pointer must be a live GestureStylus instance.

```foundation
fn GestureStylusFrom(pointer *void, full bool) GestureStylus
```

#### `GestureStylusFromNullable`

Wraps a borrowed native GestureStylus that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GestureStylus.

```foundation
fn GestureStylusFromNullable(pointer *void) GestureStylus
```

#### `GestureStylusFromOptional`

Wraps a native GestureStylus that may be null.

SAFETY: the pointer must be null or a live GestureStylus.

```foundation
fn GestureStylusFromOptional(pointer *void, full bool) Option<GestureStylus>
```

#### `GestureStylusType`

Returns the registered type of GestureStylus.

```foundation
fn GestureStylusType() usize
```

#### `GestureSwipeFrom`

Wraps a native GestureSwipe, taking its reference when full.

SAFETY: the pointer must be a live GestureSwipe instance.

```foundation
fn GestureSwipeFrom(pointer *void, full bool) GestureSwipe
```

#### `GestureSwipeFromNullable`

Wraps a borrowed native GestureSwipe that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GestureSwipe.

```foundation
fn GestureSwipeFromNullable(pointer *void) GestureSwipe
```

#### `GestureSwipeFromOptional`

Wraps a native GestureSwipe that may be null.

SAFETY: the pointer must be null or a live GestureSwipe.

```foundation
fn GestureSwipeFromOptional(pointer *void, full bool) Option<GestureSwipe>
```

#### `GestureSwipeType`

Returns the registered type of GestureSwipe.

```foundation
fn GestureSwipeType() usize
```

#### `GestureType`

Returns the registered type of Gesture.

```foundation
fn GestureType() usize
```

#### `GestureZoomFrom`

Wraps a native GestureZoom, taking its reference when full.

SAFETY: the pointer must be a live GestureZoom instance.

```foundation
fn GestureZoomFrom(pointer *void, full bool) GestureZoom
```

#### `GestureZoomFromNullable`

Wraps a borrowed native GestureZoom that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GestureZoom.

```foundation
fn GestureZoomFromNullable(pointer *void) GestureZoom
```

#### `GestureZoomFromOptional`

Wraps a native GestureZoom that may be null.

SAFETY: the pointer must be null or a live GestureZoom.

```foundation
fn GestureZoomFromOptional(pointer *void, full bool) Option<GestureZoom>
```

#### `GestureZoomType`

Returns the registered type of GestureZoom.

```foundation
fn GestureZoomType() usize
```

#### `GetBinaryAge`

Returns the binary age as passed to `libtool`.

```foundation
fn GetBinaryAge() u32
```

#### `GetDebugFlags`

Returns the SIT debug flags that are currently active.

```foundation
fn GetDebugFlags() u32
```

#### `GetInterfaceAge`

Returns the interface age as passed to `libtool`.

```foundation
fn GetInterfaceAge() u32
```

#### `GetLocaleDirection`

Gets the direction of the current locale.

```foundation
fn GetLocaleDirection() TextDirection
```

#### `GetMicroVersion`

Returns the micro version number of the SIT library.

```foundation
fn GetMicroVersion() u32
```

#### `GlassAccelerated`

Tells whether glass under a widget is drawn by the GPU.

SAFETY: widget must be live.

```foundation
fn GlassAccelerated(widget *void) bool
```

#### `GlassSupported`

Tells whether the SIT of Sinty can draw glass.

```foundation
fn GlassSupported() bool
```

#### `GraphicsOffloadEnabledFrom`

Returns the GraphicsOffloadEnabled for a native value.

```foundation
fn GraphicsOffloadEnabledFrom(value i32) GraphicsOffloadEnabled
```

#### `GraphicsOffloadEnabledValue`

Returns the native value of a GraphicsOffloadEnabled.

```foundation
fn GraphicsOffloadEnabledValue(value GraphicsOffloadEnabled) i32
```

#### `GraphicsOffloadFrom`

Wraps a native GraphicsOffload, taking its reference when full.

SAFETY: the pointer must be a live GraphicsOffload instance.

```foundation
fn GraphicsOffloadFrom(pointer *void, full bool) GraphicsOffload
```

#### `GraphicsOffloadFromNullable`

Wraps a borrowed native GraphicsOffload that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GraphicsOffload.

```foundation
fn GraphicsOffloadFromNullable(pointer *void) GraphicsOffload
```

#### `GraphicsOffloadFromOptional`

Wraps a native GraphicsOffload that may be null.

SAFETY: the pointer must be null or a live GraphicsOffload.

```foundation
fn GraphicsOffloadFromOptional(pointer *void, full bool) Option<GraphicsOffload>
```

#### `GraphicsOffloadType`

Returns the registered type of GraphicsOffload.

```foundation
fn GraphicsOffloadType() usize
```

#### `GridFrom`

Wraps a native Grid, taking its reference when full.

SAFETY: the pointer must be a live Grid instance.

```foundation
fn GridFrom(pointer *void, full bool) Grid
```

#### `GridFromNullable`

Wraps a borrowed native Grid that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Grid.

```foundation
fn GridFromNullable(pointer *void) Grid
```

#### `GridFromOptional`

Wraps a native Grid that may be null.

SAFETY: the pointer must be null or a live Grid.

```foundation
fn GridFromOptional(pointer *void, full bool) Option<Grid>
```

#### `GridLayoutChildFrom`

Wraps a native GridLayoutChild, taking its reference when full.

SAFETY: the pointer must be a live GridLayoutChild instance.

```foundation
fn GridLayoutChildFrom(pointer *void, full bool) GridLayoutChild
```

#### `GridLayoutChildFromNullable`

Wraps a borrowed native GridLayoutChild that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GridLayoutChild.

```foundation
fn GridLayoutChildFromNullable(pointer *void) GridLayoutChild
```

#### `GridLayoutChildFromOptional`

Wraps a native GridLayoutChild that may be null.

SAFETY: the pointer must be null or a live GridLayoutChild.

```foundation
fn GridLayoutChildFromOptional(pointer *void, full bool) Option<GridLayoutChild>
```

#### `GridLayoutChildType`

Returns the registered type of GridLayoutChild.

```foundation
fn GridLayoutChildType() usize
```

#### `GridLayoutFrom`

Wraps a native GridLayout, taking its reference when full.

SAFETY: the pointer must be a live GridLayout instance.

```foundation
fn GridLayoutFrom(pointer *void, full bool) GridLayout
```

#### `GridLayoutFromNullable`

Wraps a borrowed native GridLayout that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GridLayout.

```foundation
fn GridLayoutFromNullable(pointer *void) GridLayout
```

#### `GridLayoutFromOptional`

Wraps a native GridLayout that may be null.

SAFETY: the pointer must be null or a live GridLayout.

```foundation
fn GridLayoutFromOptional(pointer *void, full bool) Option<GridLayout>
```

#### `GridLayoutType`

Returns the registered type of GridLayout.

```foundation
fn GridLayoutType() usize
```

#### `GridType`

Returns the registered type of Grid.

```foundation
fn GridType() usize
```

#### `GridViewFrom`

Wraps a native GridView, taking its reference when full.

SAFETY: the pointer must be a live GridView instance.

```foundation
fn GridViewFrom(pointer *void, full bool) GridView
```

#### `GridViewFromNullable`

Wraps a borrowed native GridView that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GridView.

```foundation
fn GridViewFromNullable(pointer *void) GridView
```

#### `GridViewFromOptional`

Wraps a native GridView that may be null.

SAFETY: the pointer must be null or a live GridView.

```foundation
fn GridViewFromOptional(pointer *void, full bool) Option<GridView>
```

#### `GridViewType`

Returns the registered type of GridView.

```foundation
fn GridViewType() usize
```

#### `HeaderBarFrom`

Wraps a native HeaderBar, taking its reference when full.

SAFETY: the pointer must be a live HeaderBar instance.

```foundation
fn HeaderBarFrom(pointer *void, full bool) HeaderBar
```

#### `HeaderBarFromNullable`

Wraps a borrowed native HeaderBar that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live HeaderBar.

```foundation
fn HeaderBarFromNullable(pointer *void) HeaderBar
```

#### `HeaderBarFromOptional`

Wraps a native HeaderBar that may be null.

SAFETY: the pointer must be null or a live HeaderBar.

```foundation
fn HeaderBarFromOptional(pointer *void, full bool) Option<HeaderBar>
```

#### `HeaderBarType`

Returns the registered type of HeaderBar.

```foundation
fn HeaderBarType() usize
```

#### `HsvToRgb`

Converts a color from HSV space to RGB.

```foundation
fn HsvToRgb(h f32, s f32, v f32) HsvToRgbResult
```

#### `IMContextFrom`

Wraps a native IMContext, taking its reference when full.

SAFETY: the pointer must be a live IMContext instance.

```foundation
fn IMContextFrom(pointer *void, full bool) IMContext
```

#### `IMContextFromNullable`

Wraps a borrowed native IMContext that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live IMContext.

```foundation
fn IMContextFromNullable(pointer *void) IMContext
```

#### `IMContextFromOptional`

Wraps a native IMContext that may be null.

SAFETY: the pointer must be null or a live IMContext.

```foundation
fn IMContextFromOptional(pointer *void, full bool) Option<IMContext>
```

#### `IMContextSimpleFrom`

Wraps a native IMContextSimple, taking its reference when full.

SAFETY: the pointer must be a live IMContextSimple instance.

```foundation
fn IMContextSimpleFrom(pointer *void, full bool) IMContextSimple
```

#### `IMContextSimpleFromNullable`

Wraps a borrowed native IMContextSimple that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live IMContextSimple.

```foundation
fn IMContextSimpleFromNullable(pointer *void) IMContextSimple
```

#### `IMContextSimpleFromOptional`

Wraps a native IMContextSimple that may be null.

SAFETY: the pointer must be null or a live IMContextSimple.

```foundation
fn IMContextSimpleFromOptional(pointer *void, full bool) Option<IMContextSimple>
```

#### `IMContextSimpleType`

Returns the registered type of IMContextSimple.

```foundation
fn IMContextSimpleType() usize
```

#### `IMContextType`

Returns the registered type of IMContext.

```foundation
fn IMContextType() usize
```

#### `IMMulticontextFrom`

Wraps a native IMMulticontext, taking its reference when full.

SAFETY: the pointer must be a live IMMulticontext instance.

```foundation
fn IMMulticontextFrom(pointer *void, full bool) IMMulticontext
```

#### `IMMulticontextFromNullable`

Wraps a borrowed native IMMulticontext that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live IMMulticontext.

```foundation
fn IMMulticontextFromNullable(pointer *void) IMMulticontext
```

#### `IMMulticontextFromOptional`

Wraps a native IMMulticontext that may be null.

SAFETY: the pointer must be null or a live IMMulticontext.

```foundation
fn IMMulticontextFromOptional(pointer *void, full bool) Option<IMMulticontext>
```

#### `IMMulticontextType`

Returns the registered type of IMMulticontext.

```foundation
fn IMMulticontextType() usize
```

#### `IconLookupFlagsForceRegular`

The ForceRegular flag of IconLookupFlags.

```foundation
fn IconLookupFlagsForceRegular() u32
```

#### `IconLookupFlagsForceSymbolic`

The ForceSymbolic flag of IconLookupFlags.

```foundation
fn IconLookupFlagsForceSymbolic() u32
```

#### `IconLookupFlagsNone`

The None flag of IconLookupFlags.

```foundation
fn IconLookupFlagsNone() u32
```

#### `IconLookupFlagsPreload`

The Preload flag of IconLookupFlags.

```foundation
fn IconLookupFlagsPreload() u32
```

#### `IconPaintableFrom`

Wraps a native IconPaintable, taking its reference when full.

SAFETY: the pointer must be a live IconPaintable instance.

```foundation
fn IconPaintableFrom(pointer *void, full bool) IconPaintable
```

#### `IconPaintableFromNullable`

Wraps a borrowed native IconPaintable that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live IconPaintable.

```foundation
fn IconPaintableFromNullable(pointer *void) IconPaintable
```

#### `IconPaintableFromOptional`

Wraps a native IconPaintable that may be null.

SAFETY: the pointer must be null or a live IconPaintable.

```foundation
fn IconPaintableFromOptional(pointer *void, full bool) Option<IconPaintable>
```

#### `IconPaintableType`

Returns the registered type of IconPaintable.

```foundation
fn IconPaintableType() usize
```

#### `IconSizeFrom`

Returns the IconSize for a native value.

```foundation
fn IconSizeFrom(value i32) IconSize
```

#### `IconSizeValue`

Returns the native value of a IconSize.

```foundation
fn IconSizeValue(value IconSize) i32
```

#### `IconThemeErrorFrom`

Returns the IconThemeError for a native value.

```foundation
fn IconThemeErrorFrom(value i32) IconThemeError
```

#### `IconThemeErrorValue`

Returns the native value of a IconThemeError.

```foundation
fn IconThemeErrorValue(value IconThemeError) i32
```

#### `IconThemeFrom`

Wraps a native IconTheme, taking its reference when full.

SAFETY: the pointer must be a live IconTheme instance.

```foundation
fn IconThemeFrom(pointer *void, full bool) IconTheme
```

#### `IconThemeFromNullable`

Wraps a borrowed native IconTheme that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live IconTheme.

```foundation
fn IconThemeFromNullable(pointer *void) IconTheme
```

#### `IconThemeFromOptional`

Wraps a native IconTheme that may be null.

SAFETY: the pointer must be null or a live IconTheme.

```foundation
fn IconThemeFromOptional(pointer *void, full bool) Option<IconTheme>
```

#### `IconThemeGetForDisplay`

Gets the icon theme object associated with @display.

```foundation
fn IconThemeGetForDisplay(displayValue IsDisplay) IconTheme
```

#### `IconThemeType`

Returns the registered type of IconTheme.

```foundation
fn IconThemeType() usize
```

#### `ImageFrom`

Wraps a native Image, taking its reference when full.

SAFETY: the pointer must be a live Image instance.

```foundation
fn ImageFrom(pointer *void, full bool) Image
```

#### `ImageFromNullable`

Wraps a borrowed native Image that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Image.

```foundation
fn ImageFromNullable(pointer *void) Image
```

#### `ImageFromOptional`

Wraps a native Image that may be null.

SAFETY: the pointer must be null or a live Image.

```foundation
fn ImageFromOptional(pointer *void, full bool) Option<Image>
```

#### `ImageType`

Returns the registered type of Image.

```foundation
fn ImageType() usize
```

#### `ImageTypeFrom`

Returns the ImageType for a native value.

```foundation
fn ImageTypeFrom(value i32) ImageType
```

#### `ImageTypeValue`

Returns the native value of a ImageType.

```foundation
fn ImageTypeValue(value ImageType) i32
```

#### `Init`

Initializes SIT.

```foundation
fn Init() void
```

#### `InitCheck`

Initializes SIT.

```foundation
fn InitCheck() bool
```

#### `InputHintsEmoji`

The Emoji flag of InputHints.

```foundation
fn InputHintsEmoji() u32
```

#### `InputHintsInhibitOsk`

The InhibitOsk flag of InputHints.

```foundation
fn InputHintsInhibitOsk() u32
```

#### `InputHintsLowercase`

The Lowercase flag of InputHints.

```foundation
fn InputHintsLowercase() u32
```

#### `InputHintsNoEmoji`

The NoEmoji flag of InputHints.

```foundation
fn InputHintsNoEmoji() u32
```

#### `InputHintsNoSpellcheck`

The NoSpellcheck flag of InputHints.

```foundation
fn InputHintsNoSpellcheck() u32
```

#### `InputHintsNone`

The None flag of InputHints.

```foundation
fn InputHintsNone() u32
```

#### `InputHintsPrivate`

The Private flag of InputHints.

```foundation
fn InputHintsPrivate() u32
```

#### `InputHintsSpellcheck`

The Spellcheck flag of InputHints.

```foundation
fn InputHintsSpellcheck() u32
```

#### `InputHintsUppercaseChars`

The UppercaseChars flag of InputHints.

```foundation
fn InputHintsUppercaseChars() u32
```

#### `InputHintsUppercaseSentences`

The UppercaseSentences flag of InputHints.

```foundation
fn InputHintsUppercaseSentences() u32
```

#### `InputHintsUppercaseWords`

The UppercaseWords flag of InputHints.

```foundation
fn InputHintsUppercaseWords() u32
```

#### `InputHintsVerticalWriting`

The VerticalWriting flag of InputHints.

```foundation
fn InputHintsVerticalWriting() u32
```

#### `InputHintsWordCompletion`

The WordCompletion flag of InputHints.

```foundation
fn InputHintsWordCompletion() u32
```

#### `InputPurposeFrom`

Returns the InputPurpose for a native value.

```foundation
fn InputPurposeFrom(value i32) InputPurpose
```

#### `InputPurposeValue`

Returns the native value of a InputPurpose.

```foundation
fn InputPurposeValue(value InputPurpose) i32
```

#### `InscriptionFrom`

Wraps a native Inscription, taking its reference when full.

SAFETY: the pointer must be a live Inscription instance.

```foundation
fn InscriptionFrom(pointer *void, full bool) Inscription
```

#### `InscriptionFromNullable`

Wraps a borrowed native Inscription that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Inscription.

```foundation
fn InscriptionFromNullable(pointer *void) Inscription
```

#### `InscriptionFromOptional`

Wraps a native Inscription that may be null.

SAFETY: the pointer must be null or a live Inscription.

```foundation
fn InscriptionFromOptional(pointer *void, full bool) Option<Inscription>
```

#### `InscriptionOverflowFrom`

Returns the InscriptionOverflow for a native value.

```foundation
fn InscriptionOverflowFrom(value i32) InscriptionOverflow
```

#### `InscriptionOverflowValue`

Returns the native value of a InscriptionOverflow.

```foundation
fn InscriptionOverflowValue(value InscriptionOverflow) i32
```

#### `InscriptionType`

Returns the registered type of Inscription.

```foundation
fn InscriptionType() usize
```

#### `InsertBefore`

Makes a widget a child of parent placed before next, or last.

SAFETY: widget and parent must be live; next is null or a child.

```foundation
fn InsertBefore(widget *void, parent *void, next *void) void
```

#### `InterfaceColorSchemeFrom`

Returns the InterfaceColorScheme for a native value.

```foundation
fn InterfaceColorSchemeFrom(value i32) InterfaceColorScheme
```

#### `InterfaceColorSchemeValue`

Returns the native value of a InterfaceColorScheme.

```foundation
fn InterfaceColorSchemeValue(value InterfaceColorScheme) i32
```

#### `InterfaceContrastFrom`

Returns the InterfaceContrast for a native value.

```foundation
fn InterfaceContrastFrom(value i32) InterfaceContrast
```

#### `InterfaceContrastValue`

Returns the native value of a InterfaceContrast.

```foundation
fn InterfaceContrastValue(value InterfaceContrast) i32
```

#### `InvalidListPosition`

Returns the list position that means no item, such as the selection of
a SingleSelection with nothing selected.

```foundation
fn InvalidListPosition() u32
```

#### `IsInitialized`

Returns whether SIT has been initialized.

```foundation
fn IsInitialized() bool
```

#### `JustificationFrom`

Returns the Justification for a native value.

```foundation
fn JustificationFrom(value i32) Justification
```

#### `JustificationValue`

Returns the native value of a Justification.

```foundation
fn JustificationValue(value Justification) i32
```

#### `KeyvalToUnicode`

Returns the Unicode character a key value types, or 0 when it types none.

```foundation
fn KeyvalToUnicode(keyval u32) u32
```

#### `KeyvalTriggerFrom`

Wraps a native KeyvalTrigger, taking its reference when full.

SAFETY: the pointer must be a live KeyvalTrigger instance.

```foundation
fn KeyvalTriggerFrom(pointer *void, full bool) KeyvalTrigger
```

#### `KeyvalTriggerFromNullable`

Wraps a borrowed native KeyvalTrigger that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live KeyvalTrigger.

```foundation
fn KeyvalTriggerFromNullable(pointer *void) KeyvalTrigger
```

#### `KeyvalTriggerFromOptional`

Wraps a native KeyvalTrigger that may be null.

SAFETY: the pointer must be null or a live KeyvalTrigger.

```foundation
fn KeyvalTriggerFromOptional(pointer *void, full bool) Option<KeyvalTrigger>
```

#### `KeyvalTriggerType`

Returns the registered type of KeyvalTrigger.

```foundation
fn KeyvalTriggerType() usize
```

#### `LabelFrom`

Wraps a native Label, taking its reference when full.

SAFETY: the pointer must be a live Label instance.

```foundation
fn LabelFrom(pointer *void, full bool) Label
```

#### `LabelFromNullable`

Wraps a borrowed native Label that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Label.

```foundation
fn LabelFromNullable(pointer *void) Label
```

#### `LabelFromOptional`

Wraps a native Label that may be null.

SAFETY: the pointer must be null or a live Label.

```foundation
fn LabelFromOptional(pointer *void, full bool) Option<Label>
```

#### `LabelType`

Returns the registered type of Label.

```foundation
fn LabelType() usize
```

#### `LayerAutoExclusiveZoneEnable`

Calls sit_layer_auto_exclusive_zone_enable.

```foundation
fn LayerAutoExclusiveZoneEnable(window IsWindow) void
```

#### `LayerAutoExclusiveZoneIsEnabled`

Calls sit_layer_auto_exclusive_zone_is_enabled.

```foundation
fn LayerAutoExclusiveZoneIsEnabled(window IsWindow) bool
```

#### `LayerGetAnchor`

Calls sit_layer_get_anchor.

```foundation
fn LayerGetAnchor(window IsWindow, edge LayerShellEdge) bool
```

#### `LayerGetExclusiveZone`

Calls sit_layer_get_exclusive_zone.

```foundation
fn LayerGetExclusiveZone(window IsWindow) i32
```

#### `LayerGetKeyboardMode`

Calls sit_layer_get_keyboard_mode.

```foundation
fn LayerGetKeyboardMode(window IsWindow) LayerShellKeyboardMode
```

#### `LayerGetLayer`

Calls sit_layer_get_layer.

```foundation
fn LayerGetLayer(window IsWindow) LayerShellLayer
```

#### `LayerGetMargin`

Calls sit_layer_get_margin.

```foundation
fn LayerGetMargin(window IsWindow, edge LayerShellEdge) i32
```

#### `LayerGetMonitor`

Calls sit_layer_get_monitor.

```foundation
fn LayerGetMonitor(window IsWindow) Option<Monitor>
```

#### `LayerGetNamespace`

Calls sit_layer_get_namespace.

```foundation
fn LayerGetNamespace(window IsWindow) String
```

#### `LayerGetProtocolVersion`

Calls sit_layer_get_protocol_version.

```foundation
fn LayerGetProtocolVersion() u32
```

#### `LayerGetRespectClose`

Calls sit_layer_get_respect_close.

```foundation
fn LayerGetRespectClose(window IsWindow) bool
```

#### `LayerInitForWindow`

Calls sit_layer_init_for_window.

```foundation
fn LayerInitForWindow(window IsWindow) void
```

#### `LayerIsLayerWindow`

Calls sit_layer_is_layer_window.

```foundation
fn LayerIsLayerWindow(window IsWindow) bool
```

#### `LayerIsSupported`

Calls sit_layer_is_supported.

```foundation
fn LayerIsSupported() bool
```

#### `LayerSetAnchor`

Calls sit_layer_set_anchor.

```foundation
fn LayerSetAnchor(window IsWindow, edge LayerShellEdge, anchorToEdge bool) void
```

#### `LayerSetExclusiveZone`

Calls sit_layer_set_exclusive_zone.

```foundation
fn LayerSetExclusiveZone(window IsWindow, exclusiveZone i32) void
```

#### `LayerSetKeyboardMode`

Calls sit_layer_set_keyboard_mode.

```foundation
fn LayerSetKeyboardMode(window IsWindow, mode LayerShellKeyboardMode) void
```

#### `LayerSetLayer`

Calls sit_layer_set_layer.

```foundation
fn LayerSetLayer(window IsWindow, layer LayerShellLayer) void
```

#### `LayerSetMargin`

Calls sit_layer_set_margin.

```foundation
fn LayerSetMargin(window IsWindow, edge LayerShellEdge, marginSize i32) void
```

#### `LayerSetMonitor`

Calls sit_layer_set_monitor.

```foundation
fn LayerSetMonitor(window IsWindow, monitor IsMonitor) void
```

#### `LayerSetNamespace`

Calls sit_layer_set_namespace.

```foundation
fn LayerSetNamespace(window IsWindow, nameSpace String) void
```

#### `LayerSetRespectClose`

Calls sit_layer_set_respect_close.

```foundation
fn LayerSetRespectClose(window IsWindow, respectClose bool) void
```

#### `LayerShellEdgeFrom`

Returns the LayerShellEdge for a native value.

```foundation
fn LayerShellEdgeFrom(value i32) LayerShellEdge
```

#### `LayerShellEdgeValue`

Returns the native value of a LayerShellEdge.

```foundation
fn LayerShellEdgeValue(value LayerShellEdge) i32
```

#### `LayerShellKeyboardModeFrom`

Returns the LayerShellKeyboardMode for a native value.

```foundation
fn LayerShellKeyboardModeFrom(value i32) LayerShellKeyboardMode
```

#### `LayerShellKeyboardModeValue`

Returns the native value of a LayerShellKeyboardMode.

```foundation
fn LayerShellKeyboardModeValue(value LayerShellKeyboardMode) i32
```

#### `LayerShellLayerFrom`

Returns the LayerShellLayer for a native value.

```foundation
fn LayerShellLayerFrom(value i32) LayerShellLayer
```

#### `LayerShellLayerValue`

Returns the native value of a LayerShellLayer.

```foundation
fn LayerShellLayerValue(value LayerShellLayer) i32
```

#### `LayerUnsetMonitor`

Lets the compositor choose the output of a layer surface again.

```foundation
fn LayerUnsetMonitor(window IsWindow) void
```

#### `LayoutChildFrom`

Wraps a native LayoutChild, taking its reference when full.

SAFETY: the pointer must be a live LayoutChild instance.

```foundation
fn LayoutChildFrom(pointer *void, full bool) LayoutChild
```

#### `LayoutChildFromNullable`

Wraps a borrowed native LayoutChild that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live LayoutChild.

```foundation
fn LayoutChildFromNullable(pointer *void) LayoutChild
```

#### `LayoutChildFromOptional`

Wraps a native LayoutChild that may be null.

SAFETY: the pointer must be null or a live LayoutChild.

```foundation
fn LayoutChildFromOptional(pointer *void, full bool) Option<LayoutChild>
```

#### `LayoutChildType`

Returns the registered type of LayoutChild.

```foundation
fn LayoutChildType() usize
```

#### `LayoutManagerFrom`

Wraps a native LayoutManager, taking its reference when full.

SAFETY: the pointer must be a live LayoutManager instance.

```foundation
fn LayoutManagerFrom(pointer *void, full bool) LayoutManager
```

#### `LayoutManagerFromNullable`

Wraps a borrowed native LayoutManager that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live LayoutManager.

```foundation
fn LayoutManagerFromNullable(pointer *void) LayoutManager
```

#### `LayoutManagerFromOptional`

Wraps a native LayoutManager that may be null.

SAFETY: the pointer must be null or a live LayoutManager.

```foundation
fn LayoutManagerFromOptional(pointer *void, full bool) Option<LayoutManager>
```

#### `LayoutManagerType`

Returns the registered type of LayoutManager.

```foundation
fn LayoutManagerType() usize
```

#### `LevelBarFrom`

Wraps a native LevelBar, taking its reference when full.

SAFETY: the pointer must be a live LevelBar instance.

```foundation
fn LevelBarFrom(pointer *void, full bool) LevelBar
```

#### `LevelBarFromNullable`

Wraps a borrowed native LevelBar that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live LevelBar.

```foundation
fn LevelBarFromNullable(pointer *void) LevelBar
```

#### `LevelBarFromOptional`

Wraps a native LevelBar that may be null.

SAFETY: the pointer must be null or a live LevelBar.

```foundation
fn LevelBarFromOptional(pointer *void, full bool) Option<LevelBar>
```

#### `LevelBarModeFrom`

Returns the LevelBarMode for a native value.

```foundation
fn LevelBarModeFrom(value i32) LevelBarMode
```

#### `LevelBarModeValue`

Returns the native value of a LevelBarMode.

```foundation
fn LevelBarModeValue(value LevelBarMode) i32
```

#### `LevelBarType`

Returns the registered type of LevelBar.

```foundation
fn LevelBarType() usize
```

#### `LicenseFrom`

Returns the License for a native value.

```foundation
fn LicenseFrom(value i32) License
```

#### `LicenseValue`

Returns the native value of a License.

```foundation
fn LicenseValue(value License) i32
```

#### `LinkButtonFrom`

Wraps a native LinkButton, taking its reference when full.

SAFETY: the pointer must be a live LinkButton instance.

```foundation
fn LinkButtonFrom(pointer *void, full bool) LinkButton
```

#### `LinkButtonFromNullable`

Wraps a borrowed native LinkButton that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live LinkButton.

```foundation
fn LinkButtonFromNullable(pointer *void) LinkButton
```

#### `LinkButtonFromOptional`

Wraps a native LinkButton that may be null.

SAFETY: the pointer must be null or a live LinkButton.

```foundation
fn LinkButtonFromOptional(pointer *void, full bool) Option<LinkButton>
```

#### `LinkButtonType`

Returns the registered type of LinkButton.

```foundation
fn LinkButtonType() usize
```

#### `ListBaseFrom`

Wraps a native ListBase, taking its reference when full.

SAFETY: the pointer must be a live ListBase instance.

```foundation
fn ListBaseFrom(pointer *void, full bool) ListBase
```

#### `ListBaseFromNullable`

Wraps a borrowed native ListBase that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ListBase.

```foundation
fn ListBaseFromNullable(pointer *void) ListBase
```

#### `ListBaseFromOptional`

Wraps a native ListBase that may be null.

SAFETY: the pointer must be null or a live ListBase.

```foundation
fn ListBaseFromOptional(pointer *void, full bool) Option<ListBase>
```

#### `ListBaseType`

Returns the registered type of ListBase.

```foundation
fn ListBaseType() usize
```

#### `ListBoxFrom`

Wraps a native ListBox, taking its reference when full.

SAFETY: the pointer must be a live ListBox instance.

```foundation
fn ListBoxFrom(pointer *void, full bool) ListBox
```

#### `ListBoxFromNullable`

Wraps a borrowed native ListBox that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ListBox.

```foundation
fn ListBoxFromNullable(pointer *void) ListBox
```

#### `ListBoxFromOptional`

Wraps a native ListBox that may be null.

SAFETY: the pointer must be null or a live ListBox.

```foundation
fn ListBoxFromOptional(pointer *void, full bool) Option<ListBox>
```

#### `ListBoxRowFrom`

Wraps a native ListBoxRow, taking its reference when full.

SAFETY: the pointer must be a live ListBoxRow instance.

```foundation
fn ListBoxRowFrom(pointer *void, full bool) ListBoxRow
```

#### `ListBoxRowFromNullable`

Wraps a borrowed native ListBoxRow that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ListBoxRow.

```foundation
fn ListBoxRowFromNullable(pointer *void) ListBoxRow
```

#### `ListBoxRowFromOptional`

Wraps a native ListBoxRow that may be null.

SAFETY: the pointer must be null or a live ListBoxRow.

```foundation
fn ListBoxRowFromOptional(pointer *void, full bool) Option<ListBoxRow>
```

#### `ListBoxRowType`

Returns the registered type of ListBoxRow.

```foundation
fn ListBoxRowType() usize
```

#### `ListBoxType`

Returns the registered type of ListBox.

```foundation
fn ListBoxType() usize
```

#### `ListHeaderFrom`

Wraps a native ListHeader, taking its reference when full.

SAFETY: the pointer must be a live ListHeader instance.

```foundation
fn ListHeaderFrom(pointer *void, full bool) ListHeader
```

#### `ListHeaderFromNullable`

Wraps a borrowed native ListHeader that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ListHeader.

```foundation
fn ListHeaderFromNullable(pointer *void) ListHeader
```

#### `ListHeaderFromOptional`

Wraps a native ListHeader that may be null.

SAFETY: the pointer must be null or a live ListHeader.

```foundation
fn ListHeaderFromOptional(pointer *void, full bool) Option<ListHeader>
```

#### `ListHeaderType`

Returns the registered type of ListHeader.

```foundation
fn ListHeaderType() usize
```

#### `ListItemFactoryFrom`

Wraps a native ListItemFactory, taking its reference when full.

SAFETY: the pointer must be a live ListItemFactory instance.

```foundation
fn ListItemFactoryFrom(pointer *void, full bool) ListItemFactory
```

#### `ListItemFactoryFromNullable`

Wraps a borrowed native ListItemFactory that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ListItemFactory.

```foundation
fn ListItemFactoryFromNullable(pointer *void) ListItemFactory
```

#### `ListItemFactoryFromOptional`

Wraps a native ListItemFactory that may be null.

SAFETY: the pointer must be null or a live ListItemFactory.

```foundation
fn ListItemFactoryFromOptional(pointer *void, full bool) Option<ListItemFactory>
```

#### `ListItemFactoryType`

Returns the registered type of ListItemFactory.

```foundation
fn ListItemFactoryType() usize
```

#### `ListItemFrom`

Wraps a native ListItem, taking its reference when full.

SAFETY: the pointer must be a live ListItem instance.

```foundation
fn ListItemFrom(pointer *void, full bool) ListItem
```

#### `ListItemFromNullable`

Wraps a borrowed native ListItem that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ListItem.

```foundation
fn ListItemFromNullable(pointer *void) ListItem
```

#### `ListItemFromOptional`

Wraps a native ListItem that may be null.

SAFETY: the pointer must be null or a live ListItem.

```foundation
fn ListItemFromOptional(pointer *void, full bool) Option<ListItem>
```

#### `ListItemType`

Returns the registered type of ListItem.

```foundation
fn ListItemType() usize
```

#### `ListScrollFlagsFocus`

The Focus flag of ListScrollFlags.

```foundation
fn ListScrollFlagsFocus() u32
```

#### `ListScrollFlagsNone`

The None flag of ListScrollFlags.

```foundation
fn ListScrollFlagsNone() u32
```

#### `ListScrollFlagsSelect`

The Select flag of ListScrollFlags.

```foundation
fn ListScrollFlagsSelect() u32
```

#### `ListTabBehaviorFrom`

Returns the ListTabBehavior for a native value.

```foundation
fn ListTabBehaviorFrom(value i32) ListTabBehavior
```

#### `ListTabBehaviorValue`

Returns the native value of a ListTabBehavior.

```foundation
fn ListTabBehaviorValue(value ListTabBehavior) i32
```

#### `ListViewFrom`

Wraps a native ListView, taking its reference when full.

SAFETY: the pointer must be a live ListView instance.

```foundation
fn ListViewFrom(pointer *void, full bool) ListView
```

#### `ListViewFromNullable`

Wraps a borrowed native ListView that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ListView.

```foundation
fn ListViewFromNullable(pointer *void) ListView
```

#### `ListViewFromOptional`

Wraps a native ListView that may be null.

SAFETY: the pointer must be null or a live ListView.

```foundation
fn ListViewFromOptional(pointer *void, full bool) Option<ListView>
```

#### `ListViewType`

Returns the registered type of ListView.

```foundation
fn ListViewType() usize
```

#### `MajorVersion`

Returns the major version of the running SIT.

```foundation
fn MajorVersion() u32
```

#### `Measure`

Measures a widget along an orientation, 0 horizontal and 1 vertical,
filling the smallest and preferred sizes and baselines.

SAFETY: widget must be live and each output must point to an i32.

```foundation
fn Measure(widget *void, orientation i32, forSize i32, minimum *i32, natural *i32, minimumBaseline *i32, naturalBaseline *i32) void
```

#### `MediaControlsFrom`

Wraps a native MediaControls, taking its reference when full.

SAFETY: the pointer must be a live MediaControls instance.

```foundation
fn MediaControlsFrom(pointer *void, full bool) MediaControls
```

#### `MediaControlsFromNullable`

Wraps a borrowed native MediaControls that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MediaControls.

```foundation
fn MediaControlsFromNullable(pointer *void) MediaControls
```

#### `MediaControlsFromOptional`

Wraps a native MediaControls that may be null.

SAFETY: the pointer must be null or a live MediaControls.

```foundation
fn MediaControlsFromOptional(pointer *void, full bool) Option<MediaControls>
```

#### `MediaControlsType`

Returns the registered type of MediaControls.

```foundation
fn MediaControlsType() usize
```

#### `MediaFileFrom`

Wraps a native MediaFile, taking its reference when full.

SAFETY: the pointer must be a live MediaFile instance.

```foundation
fn MediaFileFrom(pointer *void, full bool) MediaFile
```

#### `MediaFileFromNullable`

Wraps a borrowed native MediaFile that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MediaFile.

```foundation
fn MediaFileFromNullable(pointer *void) MediaFile
```

#### `MediaFileFromOptional`

Wraps a native MediaFile that may be null.

SAFETY: the pointer must be null or a live MediaFile.

```foundation
fn MediaFileFromOptional(pointer *void, full bool) Option<MediaFile>
```

#### `MediaFileType`

Returns the registered type of MediaFile.

```foundation
fn MediaFileType() usize
```

#### `MediaStreamFrom`

Wraps a native MediaStream, taking its reference when full.

SAFETY: the pointer must be a live MediaStream instance.

```foundation
fn MediaStreamFrom(pointer *void, full bool) MediaStream
```

#### `MediaStreamFromNullable`

Wraps a borrowed native MediaStream that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MediaStream.

```foundation
fn MediaStreamFromNullable(pointer *void) MediaStream
```

#### `MediaStreamFromOptional`

Wraps a native MediaStream that may be null.

SAFETY: the pointer must be null or a live MediaStream.

```foundation
fn MediaStreamFromOptional(pointer *void, full bool) Option<MediaStream>
```

#### `MediaStreamType`

Returns the registered type of MediaStream.

```foundation
fn MediaStreamType() usize
```

#### `MenuButtonFrom`

Wraps a native MenuButton, taking its reference when full.

SAFETY: the pointer must be a live MenuButton instance.

```foundation
fn MenuButtonFrom(pointer *void, full bool) MenuButton
```

#### `MenuButtonFromNullable`

Wraps a borrowed native MenuButton that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MenuButton.

```foundation
fn MenuButtonFromNullable(pointer *void) MenuButton
```

#### `MenuButtonFromOptional`

Wraps a native MenuButton that may be null.

SAFETY: the pointer must be null or a live MenuButton.

```foundation
fn MenuButtonFromOptional(pointer *void, full bool) Option<MenuButton>
```

#### `MenuButtonType`

Returns the registered type of MenuButton.

```foundation
fn MenuButtonType() usize
```

#### `MessageTypeFrom`

Returns the MessageType for a native value.

```foundation
fn MessageTypeFrom(value i32) MessageType
```

#### `MessageTypeValue`

Returns the native value of a MessageType.

```foundation
fn MessageTypeValue(value MessageType) i32
```

#### `MinorVersion`

Returns the minor version of the running SIT.

```foundation
fn MinorVersion() u32
```

#### `MnemonicActionFrom`

Wraps a native MnemonicAction, taking its reference when full.

SAFETY: the pointer must be a live MnemonicAction instance.

```foundation
fn MnemonicActionFrom(pointer *void, full bool) MnemonicAction
```

#### `MnemonicActionFromNullable`

Wraps a borrowed native MnemonicAction that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MnemonicAction.

```foundation
fn MnemonicActionFromNullable(pointer *void) MnemonicAction
```

#### `MnemonicActionFromOptional`

Wraps a native MnemonicAction that may be null.

SAFETY: the pointer must be null or a live MnemonicAction.

```foundation
fn MnemonicActionFromOptional(pointer *void, full bool) Option<MnemonicAction>
```

#### `MnemonicActionGet`

Gets the mnemonic action.

```foundation
fn MnemonicActionGet() MnemonicAction
```

#### `MnemonicActionType`

Returns the registered type of MnemonicAction.

```foundation
fn MnemonicActionType() usize
```

#### `MnemonicTriggerFrom`

Wraps a native MnemonicTrigger, taking its reference when full.

SAFETY: the pointer must be a live MnemonicTrigger instance.

```foundation
fn MnemonicTriggerFrom(pointer *void, full bool) MnemonicTrigger
```

#### `MnemonicTriggerFromNullable`

Wraps a borrowed native MnemonicTrigger that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MnemonicTrigger.

```foundation
fn MnemonicTriggerFromNullable(pointer *void) MnemonicTrigger
```

#### `MnemonicTriggerFromOptional`

Wraps a native MnemonicTrigger that may be null.

SAFETY: the pointer must be null or a live MnemonicTrigger.

```foundation
fn MnemonicTriggerFromOptional(pointer *void, full bool) Option<MnemonicTrigger>
```

#### `MnemonicTriggerType`

Returns the registered type of MnemonicTrigger.

```foundation
fn MnemonicTriggerType() usize
```

#### `MountOperationFrom`

Wraps a native MountOperation, taking its reference when full.

SAFETY: the pointer must be a live MountOperation instance.

```foundation
fn MountOperationFrom(pointer *void, full bool) MountOperation
```

#### `MountOperationFromNullable`

Wraps a borrowed native MountOperation that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MountOperation.

```foundation
fn MountOperationFromNullable(pointer *void) MountOperation
```

#### `MountOperationFromOptional`

Wraps a native MountOperation that may be null.

SAFETY: the pointer must be null or a live MountOperation.

```foundation
fn MountOperationFromOptional(pointer *void, full bool) Option<MountOperation>
```

#### `MountOperationType`

Returns the registered type of MountOperation.

```foundation
fn MountOperationType() usize
```

#### `MovementStepFrom`

Returns the MovementStep for a native value.

```foundation
fn MovementStepFrom(value i32) MovementStep
```

#### `MovementStepValue`

Returns the native value of a MovementStep.

```foundation
fn MovementStepValue(value MovementStep) i32
```

#### `MultiFilterFrom`

Wraps a native MultiFilter, taking its reference when full.

SAFETY: the pointer must be a live MultiFilter instance.

```foundation
fn MultiFilterFrom(pointer *void, full bool) MultiFilter
```

#### `MultiFilterFromNullable`

Wraps a borrowed native MultiFilter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MultiFilter.

```foundation
fn MultiFilterFromNullable(pointer *void) MultiFilter
```

#### `MultiFilterFromOptional`

Wraps a native MultiFilter that may be null.

SAFETY: the pointer must be null or a live MultiFilter.

```foundation
fn MultiFilterFromOptional(pointer *void, full bool) Option<MultiFilter>
```

#### `MultiFilterType`

Returns the registered type of MultiFilter.

```foundation
fn MultiFilterType() usize
```

#### `MultiSelectionFrom`

Wraps a native MultiSelection, taking its reference when full.

SAFETY: the pointer must be a live MultiSelection instance.

```foundation
fn MultiSelectionFrom(pointer *void, full bool) MultiSelection
```

#### `MultiSelectionFromNullable`

Wraps a borrowed native MultiSelection that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MultiSelection.

```foundation
fn MultiSelectionFromNullable(pointer *void) MultiSelection
```

#### `MultiSelectionFromOptional`

Wraps a native MultiSelection that may be null.

SAFETY: the pointer must be null or a live MultiSelection.

```foundation
fn MultiSelectionFromOptional(pointer *void, full bool) Option<MultiSelection>
```

#### `MultiSelectionType`

Returns the registered type of MultiSelection.

```foundation
fn MultiSelectionType() usize
```

#### `MultiSorterFrom`

Wraps a native MultiSorter, taking its reference when full.

SAFETY: the pointer must be a live MultiSorter instance.

```foundation
fn MultiSorterFrom(pointer *void, full bool) MultiSorter
```

#### `MultiSorterFromNullable`

Wraps a borrowed native MultiSorter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live MultiSorter.

```foundation
fn MultiSorterFromNullable(pointer *void) MultiSorter
```

#### `MultiSorterFromOptional`

Wraps a native MultiSorter that may be null.

SAFETY: the pointer must be null or a live MultiSorter.

```foundation
fn MultiSorterFromOptional(pointer *void, full bool) Option<MultiSorter>
```

#### `MultiSorterType`

Returns the registered type of MultiSorter.

```foundation
fn MultiSorterType() usize
```

#### `NamedActionFrom`

Wraps a native NamedAction, taking its reference when full.

SAFETY: the pointer must be a live NamedAction instance.

```foundation
fn NamedActionFrom(pointer *void, full bool) NamedAction
```

#### `NamedActionFromNullable`

Wraps a borrowed native NamedAction that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live NamedAction.

```foundation
fn NamedActionFromNullable(pointer *void) NamedAction
```

#### `NamedActionFromOptional`

Wraps a native NamedAction that may be null.

SAFETY: the pointer must be null or a live NamedAction.

```foundation
fn NamedActionFromOptional(pointer *void, full bool) Option<NamedAction>
```

#### `NamedActionType`

Returns the registered type of NamedAction.

```foundation
fn NamedActionType() usize
```

#### `NativeDialogFrom`

Wraps a native NativeDialog, taking its reference when full.

SAFETY: the pointer must be a live NativeDialog instance.

```foundation
fn NativeDialogFrom(pointer *void, full bool) NativeDialog
```

#### `NativeDialogFromNullable`

Wraps a borrowed native NativeDialog that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live NativeDialog.

```foundation
fn NativeDialogFromNullable(pointer *void) NativeDialog
```

#### `NativeDialogFromOptional`

Wraps a native NativeDialog that may be null.

SAFETY: the pointer must be null or a live NativeDialog.

```foundation
fn NativeDialogFromOptional(pointer *void, full bool) Option<NativeDialog>
```

#### `NativeDialogType`

Returns the registered type of NativeDialog.

```foundation
fn NativeDialogType() usize
```

#### `NativeFrom`

Wraps a native Native, taking its reference when full.

SAFETY: the pointer must be a live Native instance.

```foundation
fn NativeFrom(pointer *void, full bool) Native
```

#### `NativeFromNullable`

Wraps a borrowed native Native that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Native.

```foundation
fn NativeFromNullable(pointer *void) Native
```

#### `NativeFromOptional`

Wraps a native Native that may be null.

SAFETY: the pointer must be null or a live Native.

```foundation
fn NativeFromOptional(pointer *void, full bool) Option<Native>
```

#### `NativeGetForSurface`

Finds the `SitNative` associated with the surface.

```foundation
fn NativeGetForSurface(surface IsSurface) Option<Native>
```

#### `NativeType`

Returns the registered type of Native.

```foundation
fn NativeType() usize
```

#### `NaturalWrapModeFrom`

Returns the NaturalWrapMode for a native value.

```foundation
fn NaturalWrapModeFrom(value i32) NaturalWrapMode
```

#### `NaturalWrapModeValue`

Returns the native value of a NaturalWrapMode.

```foundation
fn NaturalWrapModeValue(value NaturalWrapMode) i32
```

#### `NeverTriggerFrom`

Wraps a native NeverTrigger, taking its reference when full.

SAFETY: the pointer must be a live NeverTrigger instance.

```foundation
fn NeverTriggerFrom(pointer *void, full bool) NeverTrigger
```

#### `NeverTriggerFromNullable`

Wraps a borrowed native NeverTrigger that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live NeverTrigger.

```foundation
fn NeverTriggerFromNullable(pointer *void) NeverTrigger
```

#### `NeverTriggerFromOptional`

Wraps a native NeverTrigger that may be null.

SAFETY: the pointer must be null or a live NeverTrigger.

```foundation
fn NeverTriggerFromOptional(pointer *void, full bool) Option<NeverTrigger>
```

#### `NeverTriggerGet`

Gets the never trigger.

```foundation
fn NeverTriggerGet() NeverTrigger
```

#### `NeverTriggerType`

Returns the registered type of NeverTrigger.

```foundation
fn NeverTriggerType() usize
```

#### `NewATContextCreate`

Creates a new `SitATContext` instance for the given accessible role,
accessible instance, and display connection.

```foundation
fn NewATContextCreate(accessibleRole AccessibleRole, accessible IsAccessible, displayValue IsDisplay) ATContext
```

#### `NewAboutDialog`

Creates a new `SitAboutDialog`.

```foundation
fn NewAboutDialog() AboutDialog
```

#### `NewAccessibleHyperlink`

Creates an accessible object that represents a hyperlink.

```foundation
fn NewAccessibleHyperlink(parent IsAccessibleHypertext, index u32, uri String, bounds AccessibleTextRange) AccessibleHyperlink
```

#### `NewActionBar`

Creates a new action bar widget.

```foundation
fn NewActionBar() ActionBar
```

#### `NewAdjustment`

Creates a new `SitAdjustment`.

```foundation
fn NewAdjustment(valueValue f64, lower f64, upper f64, stepIncrement f64, pageIncrement f64, pageSize f64) Adjustment
```

#### `NewAlternativeTrigger`

Creates a `SitShortcutTrigger` that will trigger whenever either of the two
given triggers gets triggered.

```foundation
fn NewAlternativeTrigger(first IsShortcutTrigger, second IsShortcutTrigger) AlternativeTrigger
```

#### `NewAnonymousTextTag`

Creates a tag with no name, so any number of them can share a table.

```foundation
fn NewAnonymousTextTag() TextTag
```

#### `NewAnyFilter`

Creates a new empty "any" filter.

```foundation
fn NewAnyFilter() AnyFilter
```

#### `NewApplication`

Creates a new application instance.

```foundation
fn NewApplication(applicationId String, flags u32) Application
```

#### `NewApplicationWindow`

Creates a new `SitApplicationWindow`.

```foundation
fn NewApplicationWindow(application IsApplication) ApplicationWindow
```

#### `NewAspectFrame`

Create a new `SitAspectFrame`.

```foundation
fn NewAspectFrame(xalign f32, yalign f32, ratio f32, obeyChild bool) AspectFrame
```

#### `NewBinLayout`

Creates a new `SitBinLayout` instance.

```foundation
fn NewBinLayout() BinLayout
```

#### `NewBitsetEmpty`

Creates a new empty bitset.

```foundation
fn NewBitsetEmpty() Bitset
```

#### `NewBitsetRange`

Creates a bitset with the given range set.

```foundation
fn NewBitsetRange(start u32, nItems u32) Bitset
```

#### `NewBoolFilter`

Creates a new bool filter.

```foundation
fn NewBoolFilter(expression IsExpression) BoolFilter
```

#### `NewBox`

Creates a new box.

```foundation
fn NewBox(orientation Orientation, spacing i32) Box
```

#### `NewBoxLayout`

Creates a new `SitBoxLayout`.

```foundation
fn NewBoxLayout(orientation Orientation) BoxLayout
```

#### `NewBuilder`

Creates a new empty builder object.

```foundation
fn NewBuilder() Builder
```

#### `NewBuilderCScope`

Creates a new `SitBuilderCScope` object to use with future `SitBuilder`
instances.

```foundation
fn NewBuilderCScope() BuilderCScope
```

#### `NewBuilderFromFile`

Parses the UI definition in the file @filename.

```foundation
fn NewBuilderFromFile(filename String) Builder
```

#### `NewBuilderFromResource`

Parses the UI definition at @resource_path.

```foundation
fn NewBuilderFromResource(resourcePath String) Builder
```

#### `NewBuilderFromString`

Parses the UI definition in @string.

```foundation
fn NewBuilderFromString(string String, length isize) Builder
```

#### `NewBuilderListItemFactoryFromResource`

Creates a new `SitBuilderListItemFactory` that instantiates widgets using
data read from the given @resource_path to pass to `SitBuilder`.

```foundation
fn NewBuilderListItemFactoryFromResource(scope IsBuilderScope, resourcePath String) BuilderListItemFactory
```

#### `NewButton`

Creates a new `SitButton` widget.

```foundation
fn NewButton() Button
```

#### `NewButtonFromIconName`

Creates a new button containing an icon from the current icon theme.

```foundation
fn NewButtonFromIconName(iconName String) Button
```

#### `NewButtonWithLabel`

Creates a `SitButton` widget with a `SitLabel` child.

```foundation
fn NewButtonWithLabel(label String) Button
```

#### `NewButtonWithMnemonic`

Creates a new `SitButton` containing a label.

```foundation
fn NewButtonWithMnemonic(label String) Button
```

#### `NewCalendar`

Creates a new calendar, with the current date being selected.

```foundation
fn NewCalendar() Calendar
```

#### `NewCallbackAction`

Creates a shortcut action that runs a handler; the handler tells
whether it handled the shortcut.

```foundation
fn NewCallbackAction($run fn() bool) ShortcutAction
```

#### `NewCenterBox`

Creates a new `SitCenterBox`.

```foundation
fn NewCenterBox() CenterBox
```

#### `NewCenterLayout`

Creates a new `SitCenterLayout`.

```foundation
fn NewCenterLayout() CenterLayout
```

#### `NewChannelValue`

A channel moves items between any threads in the order they were sent.

```foundation
fn NewChannelValue(capacity u32, $itemDestroy fn() void) ChannelValue
```

#### `NewCheckButton`

Creates a new `SitCheckButton`.

```foundation
fn NewCheckButton() CheckButton
```

#### `NewCheckButtonWithLabel`

Creates a new `SitCheckButton` with the given text.

```foundation
fn NewCheckButtonWithLabel(label String) CheckButton
```

#### `NewCheckButtonWithMnemonic`

Creates a new `SitCheckButton` with the given text and a mnemonic.

```foundation
fn NewCheckButtonWithMnemonic(label String) CheckButton
```

#### `NewColorDialog`

Creates a new `SitColorDialog` object.

```foundation
fn NewColorDialog() ColorDialog
```

#### `NewColorDialogButton`

Creates a new `SitColorDialogButton` with the given `SitColorDialog`.

```foundation
fn NewColorDialogButton(dialog IsColorDialog) ColorDialogButton
```

#### `NewColumnView`

Creates a new `SitColumnView`.

```foundation
fn NewColumnView(model IsSelectionModel) ColumnView
```

#### `NewColumnViewColumn`

Creates a new `SitColumnViewColumn` that uses the given @factory for mapping
items to widgets.

```foundation
fn NewColumnViewColumn(title String, factory IsListItemFactory) ColumnViewColumn
```

#### `NewCssProvider`

Returns a newly created `SitCssProvider`.

```foundation
fn NewCssProvider() CssProvider
```

#### `NewCssSection`

Creates a new `SitCssSection` referring to the section in the given `file`
from the `start` location to the `end` location.

```foundation
fn NewCssSection(file IsFile, start CssLocation, end CssLocation) CssSection
```

#### `NewCustomFilter`

Creates a new filter using the given function to filter items.

```foundation
fn NewCustomFilter($matchFunc fn(Object) bool) CustomFilter
```

#### `NewDragIconGetForDrag`

Gets the `SitDragIcon` in use with @drag.

```foundation
fn NewDragIconGetForDrag(drag IsDragOperation) DragIcon
```

#### `NewDragSource`

Creates a new `SitDragSource` object.

```foundation
fn NewDragSource() DragSource
```

#### `NewDrawingArea`

Creates a new drawing area.

```foundation
fn NewDrawingArea() DrawingArea
```

#### `NewDropControllerMotion`

Creates a new event controller that will handle pointer motion events during
drag and drop.

```foundation
fn NewDropControllerMotion() DropControllerMotion
```

#### `NewDropDown`

Creates a new `SitDropDown`.

```foundation
fn NewDropDown(model IsListModel, expression IsExpression) DropDown
```

#### `NewDropDownFromStrings`

Creates a new `SitDropDown` that is populated with the strings.

```foundation
fn NewDropDownFromStrings(strings [String]) DropDown
```

#### `NewDropTarget`

Creates a new `SitDropTarget` object.

```foundation
fn NewDropTarget(typeValue usize, actions u32) DropTarget
```

#### `NewDropTargetAsync`

Creates a new `SitDropTargetAsync` object.

```foundation
fn NewDropTargetAsync(formats IsContentFormats, actions u32) DropTargetAsync
```

#### `NewEditableLabel`

Creates a new `SitEditableLabel` widget.

```foundation
fn NewEditableLabel(str String) EditableLabel
```

#### `NewEmojiChooser`

Creates a new `SitEmojiChooser`.

```foundation
fn NewEmojiChooser() EmojiChooser
```

#### `NewEntry`

Creates a new entry.

```foundation
fn NewEntry() Entry
```

#### `NewEntryBuffer`

Create a new `SitEntryBuffer` object.

```foundation
fn NewEntryBuffer(initialChars String, nInitialChars i32) EntryBuffer
```

#### `NewEntryWithBuffer`

Creates a new entry with the specified text buffer.

```foundation
fn NewEntryWithBuffer(buffer IsEntryBuffer) Entry
```

#### `NewEventControllerFocus`

Creates a new event controller that will handle focus events.

```foundation
fn NewEventControllerFocus() EventControllerFocus
```

#### `NewEventControllerKey`

Creates a new event controller that will handle key events.

```foundation
fn NewEventControllerKey() EventControllerKey
```

#### `NewEventControllerLegacy`

Creates a new legacy event controller.

```foundation
fn NewEventControllerLegacy() EventControllerLegacy
```

#### `NewEventControllerMotion`

Creates a new event controller that will handle motion events.

```foundation
fn NewEventControllerMotion() EventControllerMotion
```

#### `NewEventControllerScroll`

Creates a new event controller that will handle scroll events.

```foundation
fn NewEventControllerScroll(flags u32) EventControllerScroll
```

#### `NewEveryFilter`

Creates a new empty "every" filter.

```foundation
fn NewEveryFilter() EveryFilter
```

#### `NewExpander`

Creates a new expander using @label as the text of the label.

```foundation
fn NewExpander(label String) Expander
```

#### `NewExpanderWithMnemonic`

Creates a new expander using @label as the text of the label.

```foundation
fn NewExpanderWithMnemonic(label String) Expander
```

#### `NewFileDialog`

Creates a new `SitFileDialog` object.

```foundation
fn NewFileDialog() FileDialog
```

#### `NewFileFilter`

Creates a new `SitFileFilter` with no rules added to it.

```foundation
fn NewFileFilter() FileFilter
```

#### `NewFileLauncher`

Creates a new `SitFileLauncher` object.

```foundation
fn NewFileLauncher(file IsFile) FileLauncher
```

#### `NewFilterListModel`

Creates a new `SitFilterListModel` that will filter @model using the given
@filter.

```foundation
fn NewFilterListModel(model IsListModel, filter IsFilter) FilterListModel
```

#### `NewFixed`

Creates a new `SitFixed`.

```foundation
fn NewFixed() Fixed
```

#### `NewFixedLayout`

Creates a new `SitFixedLayout`.

```foundation
fn NewFixedLayout() FixedLayout
```

#### `NewFlattenListModel`

Creates a new `SitFlattenListModel` that flattens @list.

```foundation
fn NewFlattenListModel(model IsListModel) FlattenListModel
```

#### `NewFlowBox`

Creates a `SitFlowBox`.

```foundation
fn NewFlowBox() FlowBox
```

#### `NewFlowBoxChild`

Creates a new `SitFlowBoxChild`.

```foundation
fn NewFlowBoxChild() FlowBoxChild
```

#### `NewFontDialog`

Creates a new `SitFontDialog` object.

```foundation
fn NewFontDialog() FontDialog
```

#### `NewFontDialogButton`

Creates a new `SitFontDialogButton` with the given `SitFontDialog`.

```foundation
fn NewFontDialogButton(dialog IsFontDialog) FontDialogButton
```

#### `NewFrame`

Creates a new `SitFrame`, with optional label @label.

```foundation
fn NewFrame(label String) Frame
```

#### `NewGLArea`

Creates a new `SitGLArea` widget.

```foundation
fn NewGLArea() GLArea
```

#### `NewGestureClick`

Returns a newly created `SitGesture` that recognizes single and multiple
presses.

```foundation
fn NewGestureClick() GestureClick
```

#### `NewGestureDrag`

Returns a newly created `SitGesture` that recognizes drags.

```foundation
fn NewGestureDrag() GestureDrag
```

#### `NewGestureLongPress`

Returns a newly created `SitGesture` that recognizes long presses.

```foundation
fn NewGestureLongPress() GestureLongPress
```

#### `NewGesturePan`

Returns a newly created `SitGesture` that recognizes pan gestures.

```foundation
fn NewGesturePan(orientation Orientation) GesturePan
```

#### `NewGestureRotate`

Returns a newly created `SitGesture` that recognizes 2-touch rotation
gestures.

```foundation
fn NewGestureRotate() GestureRotate
```

#### `NewGestureStylus`

Creates a new `SitGestureStylus`.

```foundation
fn NewGestureStylus() GestureStylus
```

#### `NewGestureSwipe`

Returns a newly created `SitGesture` that recognizes swipes.

```foundation
fn NewGestureSwipe() GestureSwipe
```

#### `NewGestureZoom`

Returns a newly created `SitGesture` that recognizes pinch/zoom gestures.

```foundation
fn NewGestureZoom() GestureZoom
```

#### `NewGraphicsOffload`

Creates a new SitGraphicsOffload widget.

```foundation
fn NewGraphicsOffload(child IsWidget) GraphicsOffload
```

#### `NewGrid`

Creates a new grid widget.

```foundation
fn NewGrid() Grid
```

#### `NewGridLayout`

Creates a new `SitGridLayout`.

```foundation
fn NewGridLayout() GridLayout
```

#### `NewGridView`

Creates a new `SitGridView` that uses the given @factory for mapping items to
widgets.

```foundation
fn NewGridView(model IsSelectionModel, factory IsListItemFactory) GridView
```

#### `NewHeaderBar`

Creates a new `SitHeaderBar` widget.

```foundation
fn NewHeaderBar() HeaderBar
```

#### `NewIMContextSimple`

Creates a new `SitIMContextSimple`.

```foundation
fn NewIMContextSimple() IMContextSimple
```

#### `NewIMMulticontext`

Creates a new `SitIMMulticontext`.

```foundation
fn NewIMMulticontext() IMMulticontext
```

#### `NewIconPaintableForFile`

Creates a `SitIconPaintable` for a file with a given size and scale.

```foundation
fn NewIconPaintableForFile(file IsFile, size i32, scale i32) IconPaintable
```

#### `NewIconTheme`

Creates a new icon theme object.

```foundation
fn NewIconTheme() IconTheme
```

#### `NewImage`

Creates a new empty `SitImage` widget.

```foundation
fn NewImage() Image
```

#### `NewImageFromFile`

Creates a new `SitImage` displaying the file @filename.

```foundation
fn NewImageFromFile(filename String) Image
```

#### `NewImageFromGicon`

Creates a `SitImage` displaying an icon from the current icon theme.

```foundation
fn NewImageFromGicon(icon IsIcon) Image
```

#### `NewImageFromIconName`

Creates a `SitImage` displaying an icon from the current icon theme.

```foundation
fn NewImageFromIconName(iconName String) Image
```

#### `NewImageFromPaintable`

Creates a new `SitImage` displaying @paintable.

```foundation
fn NewImageFromPaintable(paintable IsPaintable) Image
```

#### `NewImageFromResource`

Creates a new `SitImage` displaying the resource file @resource_path.

```foundation
fn NewImageFromResource(resourcePath String) Image
```

#### `NewInscription`

Creates a new `SitInscription` with the given text.

```foundation
fn NewInscription(textValue String) Inscription
```

#### `NewKeyvalTrigger`

Creates a `SitShortcutTrigger` that will trigger whenever the key with the
given @keyval and @modifiers is pressed.

```foundation
fn NewKeyvalTrigger(keyval u32, modifiers u32) KeyvalTrigger
```

#### `NewLabel`

Creates a new label with the given text inside it.

```foundation
fn NewLabel(str String) Label
```

#### `NewLabelWithMnemonic`

Creates a new label with the given text inside it, and a mnemonic.

```foundation
fn NewLabelWithMnemonic(str String) Label
```

#### `NewLevelBar`

Creates a new `SitLevelBar`.

```foundation
fn NewLevelBar() LevelBar
```

#### `NewLevelBarForInterval`

Creates a new `SitLevelBar` for the specified interval.

```foundation
fn NewLevelBarForInterval(minValue f64, maxValue f64) LevelBar
```

#### `NewLinkButton`

Creates a new `SitLinkButton` with the URI as its text.

```foundation
fn NewLinkButton(uri String) LinkButton
```

#### `NewLinkButtonWithLabel`

Creates a new `SitLinkButton` containing a label.

```foundation
fn NewLinkButtonWithLabel(uri String, label String) LinkButton
```

#### `NewListBox`

Creates a new `SitListBox` container.

```foundation
fn NewListBox() ListBox
```

#### `NewListBoxRow`

Creates a new `SitListBoxRow`.

```foundation
fn NewListBoxRow() ListBoxRow
```

#### `NewListView`

Creates a new `SitListView` that uses the given @factory for mapping items to
widgets.

```foundation
fn NewListView(model IsSelectionModel, factory IsListItemFactory) ListView
```

#### `NewMediaControls`

Creates a new `SitMediaControls` managing the @stream passed to it.

```foundation
fn NewMediaControls(stream IsMediaStream) MediaControls
```

#### `NewMediaFile`

Creates a new empty media file.

```foundation
fn NewMediaFile() MediaFile
```

#### `NewMediaFileForFile`

Creates a new media file to play @file.

```foundation
fn NewMediaFileForFile(file IsFile) MediaFile
```

#### `NewMediaFileForFilename`

Creates a new media file for the given filename.

```foundation
fn NewMediaFileForFilename(filename String) MediaFile
```

#### `NewMediaFileForResource`

Creates a new new media file for the given resource.

```foundation
fn NewMediaFileForResource(resourcePath String) MediaFile
```

#### `NewMenuButton`

Creates a new `SitMenuButton` widget with downwards-pointing arrow as the
only child.

```foundation
fn NewMenuButton() MenuButton
```

#### `NewMnemonicTrigger`

Creates a `SitShortcutTrigger` that will trigger whenever the key with the
given @keyval is pressed and mnemonics have been activated.

```foundation
fn NewMnemonicTrigger(keyval u32) MnemonicTrigger
```

#### `NewMultiSelection`

Creates a new selection to handle @model.

```foundation
fn NewMultiSelection(model IsListModel) MultiSelection
```

#### `NewMultiSorter`

Creates a new multi sorter.

```foundation
fn NewMultiSorter() MultiSorter
```

#### `NewNamedAction`

Creates an action that when activated, activates the named action on the
widget.

```foundation
fn NewNamedAction(name String) NamedAction
```

#### `NewNoSelection`

Creates a new selection to handle @model.

```foundation
fn NewNoSelection(model IsListModel) NoSelection
```

#### `NewNotebook`

Creates a new `SitNotebook` widget with no pages.

```foundation
fn NewNotebook() Notebook
```

#### `NewNumericSorter`

Creates a new numeric sorter using the given @expression.

```foundation
fn NewNumericSorter(expression IsExpression) NumericSorter
```

#### `NewObjectExpression`

Creates an expression evaluating to the given `object` with a weak reference.

```foundation
fn NewObjectExpression(object IsObject) ObjectExpression
```

#### `NewOverlay`

Creates a new `SitOverlay`.

```foundation
fn NewOverlay() Overlay
```

#### `NewOverlayLayout`

Creates a new `SitOverlayLayout` instance.

```foundation
fn NewOverlayLayout() OverlayLayout
```

#### `NewPageSetup`

Creates a new `SitPageSetup`.

```foundation
fn NewPageSetup() PageSetup
```

#### `NewPageSetupFromFile`

Reads the page setup from the file @file_name.

```foundation
fn NewPageSetupFromFile(fileName String) Result<PageSetup, Error>
```

#### `NewPageSetupUnixDialog`

Creates a new page setup dialog.

```foundation
fn NewPageSetupUnixDialog(title String, parent IsWindow) PageSetupUnixDialog
```

#### `NewPaned`

Creates a new `SitPaned` widget.

```foundation
fn NewPaned(orientation Orientation) Paned
```

#### `NewPaperSize`

Creates a new `SitPaperSize` object by parsing a [PWG paper name.

```foundation
fn NewPaperSize(name String) PaperSize
```

#### `NewPaperSizeCustom`

Creates a new `SitPaperSize` object with the given parameters.

```foundation
fn NewPaperSizeCustom(name String, displayName String, width f64, height f64, unit Unit) PaperSize
```

#### `NewPaperSizeFromIpp`

Creates a new `SitPaperSize` object by using IPP information.

```foundation
fn NewPaperSizeFromIpp(ippName String, width f64, height f64) PaperSize
```

#### `NewPaperSizeFromPpd`

Creates a new `SitPaperSize` object by using PPD information.

```foundation
fn NewPaperSizeFromPpd(ppdName String, ppdDisplayName String, width f64, height f64) PaperSize
```

#### `NewPasswordEntry`

Creates a `SitPasswordEntry`.

```foundation
fn NewPasswordEntry() PasswordEntry
```

#### `NewPasswordEntryBuffer`

Creates a new `SitEntryBuffer` using secure memory allocations.

```foundation
fn NewPasswordEntryBuffer() PasswordEntryBuffer
```

#### `NewPicture`

Creates a new empty `SitPicture` widget.

```foundation
fn NewPicture() Picture
```

#### `NewPictureForFile`

Creates a new `SitPicture` displaying the given @file.

```foundation
fn NewPictureForFile(file IsFile) Picture
```

#### `NewPictureForFilename`

Creates a new `SitPicture` displaying the file @filename.

```foundation
fn NewPictureForFilename(filename String) Picture
```

#### `NewPictureForPaintable`

Creates a new `SitPicture` displaying @paintable.

```foundation
fn NewPictureForPaintable(paintable IsPaintable) Picture
```

#### `NewPictureForResource`

Creates a new `SitPicture` displaying the resource at @resource_path.

```foundation
fn NewPictureForResource(resourcePath String) Picture
```

#### `NewPopover`

Creates a new `SitPopover`.

```foundation
fn NewPopover() Popover
```

#### `NewPopoverMenuBarFromModel`

Creates a `SitPopoverMenuBar` from a `GMenuModel`.

```foundation
fn NewPopoverMenuBarFromModel(model IsMenuModel) PopoverMenuBar
```

#### `NewPopoverMenuFromModel`

Creates a `SitPopoverMenu` and populates it according to @model.

```foundation
fn NewPopoverMenuFromModel(model IsMenuModel) PopoverMenu
```

#### `NewPopoverMenuFromModelFull`

Creates a `SitPopoverMenu` and populates it according to @model.

```foundation
fn NewPopoverMenuFromModelFull(model IsMenuModel, flags u32) PopoverMenu
```

#### `NewPrintJob`

Creates a new `SitPrintJob`.

```foundation
fn NewPrintJob(title String, printer IsPrinter, settings IsPrintSettings, pageSetup IsPageSetup) PrintJob
```

#### `NewPrintOperation`

Creates a new `SitPrintOperation`.

```foundation
fn NewPrintOperation() PrintOperation
```

#### `NewPrintSettings`

Creates a new `SitPrintSettings` object.

```foundation
fn NewPrintSettings() PrintSettings
```

#### `NewPrintSettingsFromFile`

Reads the print settings from @file_name.

```foundation
fn NewPrintSettingsFromFile(fileName String) Result<PrintSettings, Error>
```

#### `NewPrintUnixDialog`

Creates a new `SitPrintUnixDialog`.

```foundation
fn NewPrintUnixDialog(title String, parent IsWindow) PrintUnixDialog
```

#### `NewProgressBar`

Creates a new `SitProgressBar`.

```foundation
fn NewProgressBar() ProgressBar
```

#### `NewPropertyExpression`

Creates an expression that looks up a property.

```foundation
fn NewPropertyExpression(thisType usize, expression IsExpression, propertyName String) PropertyExpression
```

#### `NewRecentManager`

Creates a new recent manager object.

```foundation
fn NewRecentManager() RecentManager
```

#### `NewRevealer`

Creates a new `SitRevealer`.

```foundation
fn NewRevealer() Revealer
```

#### `NewScale`

Creates a new `SitScale`.

```foundation
fn NewScale(orientation Orientation, adjustment IsAdjustment) Scale
```

#### `NewScaleButton`

Creates a `SitScaleButton`.

```foundation
fn NewScaleButton(min f64, max f64, step f64, icons [String]) ScaleButton
```

#### `NewScaleWithRange`

Creates a new scale widget with a range from @min to @max.

```foundation
fn NewScaleWithRange(orientation Orientation, min f64, max f64, step f64) Scale
```

#### `NewScope`

Calls sit_scope_new.

```foundation
fn NewScope(parent IsScope) Scope
```

#### `NewScrollInfo`

Creates a new scroll info for scrolling an element into view.

```foundation
fn NewScrollInfo() ScrollInfo
```

#### `NewScrollbar`

Creates a new scrollbar with the given orientation.

```foundation
fn NewScrollbar(orientation Orientation, adjustment IsAdjustment) Scrollbar
```

#### `NewScrolledWindow`

Creates a new scrolled window.

```foundation
fn NewScrolledWindow() ScrolledWindow
```

#### `NewSearchBar`

Creates a `SitSearchBar`.

```foundation
fn NewSearchBar() SearchBar
```

#### `NewSearchEntry`

Creates a `SitSearchEntry`.

```foundation
fn NewSearchEntry() SearchEntry
```

#### `NewSeparator`

Creates a new `SitSeparator` with the given orientation.

```foundation
fn NewSeparator(orientation Orientation) Separator
```

#### `NewShortcut`

Creates a new `SitShortcut` that is triggered by @trigger and then activates
@action.

```foundation
fn NewShortcut(trigger IsShortcutTrigger, actionValue IsShortcutAction) Shortcut
```

#### `NewShortcutActionParseString`

Tries to parse the given string into an action.

```foundation
fn NewShortcutActionParseString(string String) ShortcutAction
```

#### `NewShortcutController`

Creates a new shortcut controller.

```foundation
fn NewShortcutController() ShortcutController
```

#### `NewShortcutControllerForModel`

Creates a new shortcut controller that takes its shortcuts from the given
list model.

```foundation
fn NewShortcutControllerForModel(model IsListModel) ShortcutController
```

#### `NewShortcutLabel`

Creates a new `SitShortcutLabel` with @accelerator set.

```foundation
fn NewShortcutLabel(accelerator String) ShortcutLabel
```

#### `NewShortcutTriggerParseString`

Tries to parse the given string into a trigger.

```foundation
fn NewShortcutTriggerParseString(string String) ShortcutTrigger
```

#### `NewSignalAction`

Creates an action that when activated, emits the given action signal on the
provided widget.

```foundation
fn NewSignalAction(signalName String) SignalAction
```

#### `NewSignalListItemFactory`

Creates a new `SitSignalListItemFactory`.

```foundation
fn NewSignalListItemFactory() SignalListItemFactory
```

#### `NewSingleSelection`

Creates a new selection to handle @model.

```foundation
fn NewSingleSelection(model IsListModel) SingleSelection
```

#### `NewSizeGroup`

Create a new `SitSizeGroup`.

```foundation
fn NewSizeGroup(mode SizeGroupMode) SizeGroup
```

#### `NewSliceListModel`

Creates a new slice model.

```foundation
fn NewSliceListModel(model IsListModel, offset u32, size u32) SliceListModel
```

#### `NewSortListModel`

Creates a new sort list model that uses the @sorter to sort @model.

```foundation
fn NewSortListModel(model IsListModel, sorter IsSorter) SortListModel
```

#### `NewSpinButton`

Creates a new `SitSpinButton`.

```foundation
fn NewSpinButton(adjustment IsAdjustment, climbRate f64, digits u32) SpinButton
```

#### `NewSpinButtonWithRange`

Creates a new `SitSpinButton` with the given properties.

```foundation
fn NewSpinButtonWithRange(min f64, max f64, step f64) SpinButton
```

#### `NewSpinner`

Returns a new spinner widget.

```foundation
fn NewSpinner() Spinner
```

#### `NewStack`

Creates a new `SitStack`.

```foundation
fn NewStack() Stack
```

#### `NewStackSidebar`

Creates a new `SitStackSidebar`.

```foundation
fn NewStackSidebar() StackSidebar
```

#### `NewStackSwitcher`

Create a new `SitStackSwitcher`.

```foundation
fn NewStackSwitcher() StackSwitcher
```

#### `NewStream`

A stream carries items pushed from any thread to the main thread, which
receives everything pushed since its last read in one batch.

```foundation
fn NewStream() Stream
```

#### `NewStringFilter`

Creates a new string filter.

```foundation
fn NewStringFilter(expression IsExpression) StringFilter
```

#### `NewStringList`

Creates a new `SitStringList` with the given @strings.

```foundation
fn NewStringList(strings [String]) StringList
```

#### `NewStringObject`

Wraps a string in an object for use with `GListModel`.

```foundation
fn NewStringObject(string String) StringObject
```

#### `NewStringSorter`

Creates a new string sorter that compares items using the given @expression.

```foundation
fn NewStringSorter(expression IsExpression) StringSorter
```

#### `NewSwitch`

Creates a new `SitSwitch` widget.

```foundation
fn NewSwitch() Switch
```

#### `NewText`

Creates a new `SitText`.

```foundation
fn NewText() Text
```

#### `NewTextBuffer`

Creates a new text buffer.

```foundation
fn NewTextBuffer(table IsTextTagTable) TextBuffer
```

#### `NewTextChildAnchor`

Creates a new `SitTextChildAnchor`.

```foundation
fn NewTextChildAnchor() TextChildAnchor
```

#### `NewTextChildAnchorWithReplacement`

Creates a new `SitTextChildAnchor` with the given replacement character.

```foundation
fn NewTextChildAnchorWithReplacement(character String) TextChildAnchor
```

#### `NewTextMark`

Creates a text mark.

```foundation
fn NewTextMark(name String, leftGravity bool) TextMark
```

#### `NewTextTag`

Creates a `SitTextTag`.

```foundation
fn NewTextTag(name String) TextTag
```

#### `NewTextTagTable`

Creates a new `SitTextTagTable`.

```foundation
fn NewTextTagTable() TextTagTable
```

#### `NewTextView`

Creates a new `SitTextView`.

```foundation
fn NewTextView() TextView
```

#### `NewTextViewWithBuffer`

Creates a new `SitTextView` widget displaying the buffer @buffer.

```foundation
fn NewTextViewWithBuffer(buffer IsTextBuffer) TextView
```

#### `NewTextWithBuffer`

Creates a new `SitText` with the specified buffer.

```foundation
fn NewTextWithBuffer(buffer IsEntryBuffer) Text
```

#### `NewToggleButton`

Creates a new toggle button.

```foundation
fn NewToggleButton() ToggleButton
```

#### `NewToggleButtonWithLabel`

Creates a new toggle button with a text label.

```foundation
fn NewToggleButtonWithLabel(label String) ToggleButton
```

#### `NewToggleButtonWithMnemonic`

Creates a new `SitToggleButton` containing a label.

```foundation
fn NewToggleButtonWithMnemonic(label String) ToggleButton
```

#### `NewTreeExpander`

Creates a new `SitTreeExpander`

```foundation
fn NewTreeExpander() TreeExpander
```

#### `NewTreeListRowSorter`

Create a special-purpose sorter that applies the sorting of @sorter to the
levels of a `SitTreeListModel`.

```foundation
fn NewTreeListRowSorter(sorter IsSorter) TreeListRowSorter
```

#### `NewUriLauncher`

Creates a new `SitUriLauncher` object.

```foundation
fn NewUriLauncher(uri String) UriLauncher
```

#### `NewVideo`

Creates a new empty `SitVideo`.

```foundation
fn NewVideo() Video
```

#### `NewVideoForFile`

Creates a `SitVideo` to play back the given @file.

```foundation
fn NewVideoForFile(file IsFile) Video
```

#### `NewVideoForFilename`

Creates a `SitVideo` to play back the given @filename.

```foundation
fn NewVideoForFilename(filename String) Video
```

#### `NewVideoForMediaStream`

Creates a `SitVideo` to play back the given @stream.

```foundation
fn NewVideoForMediaStream(stream IsMediaStream) Video
```

#### `NewVideoForResource`

Creates a `SitVideo` to play back the resource at the given @resource_path.

```foundation
fn NewVideoForResource(resourcePath String) Video
```

#### `NewViewport`

Creates a new `SitViewport`.

```foundation
fn NewViewport(hadjustment IsAdjustment, vadjustment IsAdjustment) Viewport
```

#### `NewWidgetPaintable`

Creates a new widget paintable observing the given widget.

```foundation
fn NewWidgetPaintable(widget IsWidget) WidgetPaintable
```

#### `NewWindow`

Creates a new `SitWindow`.

```foundation
fn NewWindow() Window
```

#### `NewWindowControls`

Creates a new `SitWindowControls`.

```foundation
fn NewWindowControls(side PackType) WindowControls
```

#### `NewWindowGroup`

Creates a new `SitWindowGroup` object.

```foundation
fn NewWindowGroup() WindowGroup
```

#### `NewWindowHandle`

Creates a new `SitWindowHandle`.

```foundation
fn NewWindowHandle() WindowHandle
```

#### `NextSibling`

Returns the next sibling of a widget, or null.

SAFETY: widget must be live; the sibling is borrowed.

```foundation
fn NextSibling(widget *void) *void
```

#### `NoSelectionFrom`

Wraps a native NoSelection, taking its reference when full.

SAFETY: the pointer must be a live NoSelection instance.

```foundation
fn NoSelectionFrom(pointer *void, full bool) NoSelection
```

#### `NoSelectionFromNullable`

Wraps a borrowed native NoSelection that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live NoSelection.

```foundation
fn NoSelectionFromNullable(pointer *void) NoSelection
```

#### `NoSelectionFromOptional`

Wraps a native NoSelection that may be null.

SAFETY: the pointer must be null or a live NoSelection.

```foundation
fn NoSelectionFromOptional(pointer *void, full bool) Option<NoSelection>
```

#### `NoSelectionType`

Returns the registered type of NoSelection.

```foundation
fn NoSelectionType() usize
```

#### `NotebookFrom`

Wraps a native Notebook, taking its reference when full.

SAFETY: the pointer must be a live Notebook instance.

```foundation
fn NotebookFrom(pointer *void, full bool) Notebook
```

#### `NotebookFromNullable`

Wraps a borrowed native Notebook that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Notebook.

```foundation
fn NotebookFromNullable(pointer *void) Notebook
```

#### `NotebookFromOptional`

Wraps a native Notebook that may be null.

SAFETY: the pointer must be null or a live Notebook.

```foundation
fn NotebookFromOptional(pointer *void, full bool) Option<Notebook>
```

#### `NotebookPageFrom`

Wraps a native NotebookPage, taking its reference when full.

SAFETY: the pointer must be a live NotebookPage instance.

```foundation
fn NotebookPageFrom(pointer *void, full bool) NotebookPage
```

#### `NotebookPageFromNullable`

Wraps a borrowed native NotebookPage that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live NotebookPage.

```foundation
fn NotebookPageFromNullable(pointer *void) NotebookPage
```

#### `NotebookPageFromOptional`

Wraps a native NotebookPage that may be null.

SAFETY: the pointer must be null or a live NotebookPage.

```foundation
fn NotebookPageFromOptional(pointer *void, full bool) Option<NotebookPage>
```

#### `NotebookPageType`

Returns the registered type of NotebookPage.

```foundation
fn NotebookPageType() usize
```

#### `NotebookTabFrom`

Returns the NotebookTab for a native value.

```foundation
fn NotebookTabFrom(value i32) NotebookTab
```

#### `NotebookTabValue`

Returns the native value of a NotebookTab.

```foundation
fn NotebookTabValue(value NotebookTab) i32
```

#### `NotebookType`

Returns the registered type of Notebook.

```foundation
fn NotebookType() usize
```

#### `NothingActionFrom`

Wraps a native NothingAction, taking its reference when full.

SAFETY: the pointer must be a live NothingAction instance.

```foundation
fn NothingActionFrom(pointer *void, full bool) NothingAction
```

#### `NothingActionFromNullable`

Wraps a borrowed native NothingAction that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live NothingAction.

```foundation
fn NothingActionFromNullable(pointer *void) NothingAction
```

#### `NothingActionFromOptional`

Wraps a native NothingAction that may be null.

SAFETY: the pointer must be null or a live NothingAction.

```foundation
fn NothingActionFromOptional(pointer *void, full bool) Option<NothingAction>
```

#### `NothingActionGet`

Gets the nothing action.

```foundation
fn NothingActionGet() NothingAction
```

#### `NothingActionType`

Returns the registered type of NothingAction.

```foundation
fn NothingActionType() usize
```

#### `NumberUpLayoutFrom`

Returns the NumberUpLayout for a native value.

```foundation
fn NumberUpLayoutFrom(value i32) NumberUpLayout
```

#### `NumberUpLayoutValue`

Returns the native value of a NumberUpLayout.

```foundation
fn NumberUpLayoutValue(value NumberUpLayout) i32
```

#### `NumericSorterFrom`

Wraps a native NumericSorter, taking its reference when full.

SAFETY: the pointer must be a live NumericSorter instance.

```foundation
fn NumericSorterFrom(pointer *void, full bool) NumericSorter
```

#### `NumericSorterFromNullable`

Wraps a borrowed native NumericSorter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live NumericSorter.

```foundation
fn NumericSorterFromNullable(pointer *void) NumericSorter
```

#### `NumericSorterFromOptional`

Wraps a native NumericSorter that may be null.

SAFETY: the pointer must be null or a live NumericSorter.

```foundation
fn NumericSorterFromOptional(pointer *void, full bool) Option<NumericSorter>
```

#### `NumericSorterType`

Returns the registered type of NumericSorter.

```foundation
fn NumericSorterType() usize
```

#### `ObjectExpressionFrom`

Wraps a native ObjectExpression, taking its reference when full.

SAFETY: the pointer must be a live ObjectExpression instance.

```foundation
fn ObjectExpressionFrom(pointer *void, full bool) ObjectExpression
```

#### `ObjectExpressionFromNullable`

Wraps a borrowed native ObjectExpression that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ObjectExpression.

```foundation
fn ObjectExpressionFromNullable(pointer *void) ObjectExpression
```

#### `ObjectExpressionFromOptional`

Wraps a native ObjectExpression that may be null.

SAFETY: the pointer must be null or a live ObjectExpression.

```foundation
fn ObjectExpressionFromOptional(pointer *void, full bool) Option<ObjectExpression>
```

#### `ObjectExpressionType`

Returns the registered type of ObjectExpression.

```foundation
fn ObjectExpressionType() usize
```

#### `OrderingFrom`

Returns the Ordering for a native value.

```foundation
fn OrderingFrom(value i32) Ordering
```

#### `OrderingValue`

Returns the native value of a Ordering.

```foundation
fn OrderingValue(value Ordering) i32
```

#### `OrientableFrom`

Wraps a native Orientable, taking its reference when full.

SAFETY: the pointer must be a live Orientable instance.

```foundation
fn OrientableFrom(pointer *void, full bool) Orientable
```

#### `OrientableFromNullable`

Wraps a borrowed native Orientable that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Orientable.

```foundation
fn OrientableFromNullable(pointer *void) Orientable
```

#### `OrientableFromOptional`

Wraps a native Orientable that may be null.

SAFETY: the pointer must be null or a live Orientable.

```foundation
fn OrientableFromOptional(pointer *void, full bool) Option<Orientable>
```

#### `OrientableType`

Returns the registered type of Orientable.

```foundation
fn OrientableType() usize
```

#### `OrientationFrom`

Returns the Orientation for a native value.

```foundation
fn OrientationFrom(value i32) Orientation
```

#### `OrientationValue`

Returns the native value of a Orientation.

```foundation
fn OrientationValue(value Orientation) i32
```

#### `OverflowFrom`

Returns the Overflow for a native value.

```foundation
fn OverflowFrom(value i32) Overflow
```

#### `OverflowValue`

Returns the native value of a Overflow.

```foundation
fn OverflowValue(value Overflow) i32
```

#### `OverlayFrom`

Wraps a native Overlay, taking its reference when full.

SAFETY: the pointer must be a live Overlay instance.

```foundation
fn OverlayFrom(pointer *void, full bool) Overlay
```

#### `OverlayFromNullable`

Wraps a borrowed native Overlay that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Overlay.

```foundation
fn OverlayFromNullable(pointer *void) Overlay
```

#### `OverlayFromOptional`

Wraps a native Overlay that may be null.

SAFETY: the pointer must be null or a live Overlay.

```foundation
fn OverlayFromOptional(pointer *void, full bool) Option<Overlay>
```

#### `OverlayLayoutChildFrom`

Wraps a native OverlayLayoutChild, taking its reference when full.

SAFETY: the pointer must be a live OverlayLayoutChild instance.

```foundation
fn OverlayLayoutChildFrom(pointer *void, full bool) OverlayLayoutChild
```

#### `OverlayLayoutChildFromNullable`

Wraps a borrowed native OverlayLayoutChild that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live OverlayLayoutChild.

```foundation
fn OverlayLayoutChildFromNullable(pointer *void) OverlayLayoutChild
```

#### `OverlayLayoutChildFromOptional`

Wraps a native OverlayLayoutChild that may be null.

SAFETY: the pointer must be null or a live OverlayLayoutChild.

```foundation
fn OverlayLayoutChildFromOptional(pointer *void, full bool) Option<OverlayLayoutChild>
```

#### `OverlayLayoutChildType`

Returns the registered type of OverlayLayoutChild.

```foundation
fn OverlayLayoutChildType() usize
```

#### `OverlayLayoutFrom`

Wraps a native OverlayLayout, taking its reference when full.

SAFETY: the pointer must be a live OverlayLayout instance.

```foundation
fn OverlayLayoutFrom(pointer *void, full bool) OverlayLayout
```

#### `OverlayLayoutFromNullable`

Wraps a borrowed native OverlayLayout that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live OverlayLayout.

```foundation
fn OverlayLayoutFromNullable(pointer *void) OverlayLayout
```

#### `OverlayLayoutFromOptional`

Wraps a native OverlayLayout that may be null.

SAFETY: the pointer must be null or a live OverlayLayout.

```foundation
fn OverlayLayoutFromOptional(pointer *void, full bool) Option<OverlayLayout>
```

#### `OverlayLayoutType`

Returns the registered type of OverlayLayout.

```foundation
fn OverlayLayoutType() usize
```

#### `OverlayType`

Returns the registered type of Overlay.

```foundation
fn OverlayType() usize
```

#### `OverlayTypeId`

Returns the GType of SitOverlay.

```foundation
fn OverlayTypeId() usize
```

#### `PackTypeFrom`

Returns the PackType for a native value.

```foundation
fn PackTypeFrom(value i32) PackType
```

#### `PackTypeValue`

Returns the native value of a PackType.

```foundation
fn PackTypeValue(value PackType) i32
```

#### `PageOrientationFrom`

Returns the PageOrientation for a native value.

```foundation
fn PageOrientationFrom(value i32) PageOrientation
```

#### `PageOrientationValue`

Returns the native value of a PageOrientation.

```foundation
fn PageOrientationValue(value PageOrientation) i32
```

#### `PageSetFrom`

Returns the PageSet for a native value.

```foundation
fn PageSetFrom(value i32) PageSet
```

#### `PageSetValue`

Returns the native value of a PageSet.

```foundation
fn PageSetValue(value PageSet) i32
```

#### `PageSetupFrom`

Wraps a native PageSetup, taking its reference when full.

SAFETY: the pointer must be a live PageSetup instance.

```foundation
fn PageSetupFrom(pointer *void, full bool) PageSetup
```

#### `PageSetupFromNullable`

Wraps a borrowed native PageSetup that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PageSetup.

```foundation
fn PageSetupFromNullable(pointer *void) PageSetup
```

#### `PageSetupFromOptional`

Wraps a native PageSetup that may be null.

SAFETY: the pointer must be null or a live PageSetup.

```foundation
fn PageSetupFromOptional(pointer *void, full bool) Option<PageSetup>
```

#### `PageSetupType`

Returns the registered type of PageSetup.

```foundation
fn PageSetupType() usize
```

#### `PageSetupUnixDialogFrom`

Wraps a native PageSetupUnixDialog, taking its reference when full.

SAFETY: the pointer must be a live PageSetupUnixDialog instance.

```foundation
fn PageSetupUnixDialogFrom(pointer *void, full bool) PageSetupUnixDialog
```

#### `PageSetupUnixDialogFromNullable`

Wraps a borrowed native PageSetupUnixDialog that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PageSetupUnixDialog.

```foundation
fn PageSetupUnixDialogFromNullable(pointer *void) PageSetupUnixDialog
```

#### `PageSetupUnixDialogFromOptional`

Wraps a native PageSetupUnixDialog that may be null.

SAFETY: the pointer must be null or a live PageSetupUnixDialog.

```foundation
fn PageSetupUnixDialogFromOptional(pointer *void, full bool) Option<PageSetupUnixDialog>
```

#### `PageSetupUnixDialogType`

Returns the registered type of PageSetupUnixDialog.

```foundation
fn PageSetupUnixDialogType() usize
```

#### `PanDirectionFrom`

Returns the PanDirection for a native value.

```foundation
fn PanDirectionFrom(value i32) PanDirection
```

#### `PanDirectionValue`

Returns the native value of a PanDirection.

```foundation
fn PanDirectionValue(value PanDirection) i32
```

#### `PanedFrom`

Wraps a native Paned, taking its reference when full.

SAFETY: the pointer must be a live Paned instance.

```foundation
fn PanedFrom(pointer *void, full bool) Paned
```

#### `PanedFromNullable`

Wraps a borrowed native Paned that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Paned.

```foundation
fn PanedFromNullable(pointer *void) Paned
```

#### `PanedFromOptional`

Wraps a native Paned that may be null.

SAFETY: the pointer must be null or a live Paned.

```foundation
fn PanedFromOptional(pointer *void, full bool) Option<Paned>
```

#### `PanedType`

Returns the registered type of Paned.

```foundation
fn PanedType() usize
```

#### `PaperSizeFrom`

Wraps a native PaperSize, taking its reference when full.

SAFETY: the pointer must be a live PaperSize instance.

```foundation
fn PaperSizeFrom(pointer *void, full bool) PaperSize
```

#### `PaperSizeFromNullable`

Wraps a borrowed native PaperSize that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PaperSize.

```foundation
fn PaperSizeFromNullable(pointer *void) PaperSize
```

#### `PaperSizeFromOptional`

Wraps a native PaperSize that may be null.

SAFETY: the pointer must be null or a live PaperSize.

```foundation
fn PaperSizeFromOptional(pointer *void, full bool) Option<PaperSize>
```

#### `PaperSizeGetDefault`

Returns the name of the default paper size, which depends on the current
locale.

```foundation
fn PaperSizeGetDefault() String
```

#### `PaperSizeType`

Returns the registered type of PaperSize.

```foundation
fn PaperSizeType() usize
```

#### `ParamSpecExpressionFrom`

Wraps a native ParamSpecExpression, taking its reference when full.

SAFETY: the pointer must be a live ParamSpecExpression instance.

```foundation
fn ParamSpecExpressionFrom(pointer *void, full bool) ParamSpecExpression
```

#### `ParamSpecExpressionFromNullable`

Wraps a borrowed native ParamSpecExpression that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ParamSpecExpression.

```foundation
fn ParamSpecExpressionFromNullable(pointer *void) ParamSpecExpression
```

#### `ParamSpecExpressionFromOptional`

Wraps a native ParamSpecExpression that may be null.

SAFETY: the pointer must be null or a live ParamSpecExpression.

```foundation
fn ParamSpecExpressionFromOptional(pointer *void, full bool) Option<ParamSpecExpression>
```

#### `ParamSpecExpressionType`

Returns the registered type of ParamSpecExpression.

```foundation
fn ParamSpecExpressionType() usize
```

#### `PasswordEntryBufferFrom`

Wraps a native PasswordEntryBuffer, taking its reference when full.

SAFETY: the pointer must be a live PasswordEntryBuffer instance.

```foundation
fn PasswordEntryBufferFrom(pointer *void, full bool) PasswordEntryBuffer
```

#### `PasswordEntryBufferFromNullable`

Wraps a borrowed native PasswordEntryBuffer that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PasswordEntryBuffer.

```foundation
fn PasswordEntryBufferFromNullable(pointer *void) PasswordEntryBuffer
```

#### `PasswordEntryBufferFromOptional`

Wraps a native PasswordEntryBuffer that may be null.

SAFETY: the pointer must be null or a live PasswordEntryBuffer.

```foundation
fn PasswordEntryBufferFromOptional(pointer *void, full bool) Option<PasswordEntryBuffer>
```

#### `PasswordEntryBufferType`

Returns the registered type of PasswordEntryBuffer.

```foundation
fn PasswordEntryBufferType() usize
```

#### `PasswordEntryFrom`

Wraps a native PasswordEntry, taking its reference when full.

SAFETY: the pointer must be a live PasswordEntry instance.

```foundation
fn PasswordEntryFrom(pointer *void, full bool) PasswordEntry
```

#### `PasswordEntryFromNullable`

Wraps a borrowed native PasswordEntry that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PasswordEntry.

```foundation
fn PasswordEntryFromNullable(pointer *void) PasswordEntry
```

#### `PasswordEntryFromOptional`

Wraps a native PasswordEntry that may be null.

SAFETY: the pointer must be null or a live PasswordEntry.

```foundation
fn PasswordEntryFromOptional(pointer *void, full bool) Option<PasswordEntry>
```

#### `PasswordEntryType`

Returns the registered type of PasswordEntry.

```foundation
fn PasswordEntryType() usize
```

#### `PickFlagsDefault`

The Default flag of PickFlags.

```foundation
fn PickFlagsDefault() u32
```

#### `PickFlagsInsensitive`

The Insensitive flag of PickFlags.

```foundation
fn PickFlagsInsensitive() u32
```

#### `PickFlagsNonTargetable`

The NonTargetable flag of PickFlags.

```foundation
fn PickFlagsNonTargetable() u32
```

#### `PictureFrom`

Wraps a native Picture, taking its reference when full.

SAFETY: the pointer must be a live Picture instance.

```foundation
fn PictureFrom(pointer *void, full bool) Picture
```

#### `PictureFromNullable`

Wraps a borrowed native Picture that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Picture.

```foundation
fn PictureFromNullable(pointer *void) Picture
```

#### `PictureFromOptional`

Wraps a native Picture that may be null.

SAFETY: the pointer must be null or a live Picture.

```foundation
fn PictureFromOptional(pointer *void, full bool) Option<Picture>
```

#### `PictureType`

Returns the registered type of Picture.

```foundation
fn PictureType() usize
```

#### `PolicyTypeFrom`

Returns the PolicyType for a native value.

```foundation
fn PolicyTypeFrom(value i32) PolicyType
```

#### `PolicyTypeValue`

Returns the native value of a PolicyType.

```foundation
fn PolicyTypeValue(value PolicyType) i32
```

#### `PopoverFrom`

Wraps a native Popover, taking its reference when full.

SAFETY: the pointer must be a live Popover instance.

```foundation
fn PopoverFrom(pointer *void, full bool) Popover
```

#### `PopoverFromNullable`

Wraps a borrowed native Popover that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Popover.

```foundation
fn PopoverFromNullable(pointer *void) Popover
```

#### `PopoverFromOptional`

Wraps a native Popover that may be null.

SAFETY: the pointer must be null or a live Popover.

```foundation
fn PopoverFromOptional(pointer *void, full bool) Option<Popover>
```

#### `PopoverGetPointingTo`

Fills area, four integers, with the rectangle a popover points at, and
tells whether one was set.

SAFETY: popover must be live and area must hold four integers.

```foundation
fn PopoverGetPointingTo(popover *void, area *i32) bool
```

#### `PopoverMenuBarFrom`

Wraps a native PopoverMenuBar, taking its reference when full.

SAFETY: the pointer must be a live PopoverMenuBar instance.

```foundation
fn PopoverMenuBarFrom(pointer *void, full bool) PopoverMenuBar
```

#### `PopoverMenuBarFromNullable`

Wraps a borrowed native PopoverMenuBar that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PopoverMenuBar.

```foundation
fn PopoverMenuBarFromNullable(pointer *void) PopoverMenuBar
```

#### `PopoverMenuBarFromOptional`

Wraps a native PopoverMenuBar that may be null.

SAFETY: the pointer must be null or a live PopoverMenuBar.

```foundation
fn PopoverMenuBarFromOptional(pointer *void, full bool) Option<PopoverMenuBar>
```

#### `PopoverMenuBarType`

Returns the registered type of PopoverMenuBar.

```foundation
fn PopoverMenuBarType() usize
```

#### `PopoverMenuFlagsNested`

The Nested flag of PopoverMenuFlags.

```foundation
fn PopoverMenuFlagsNested() u32
```

#### `PopoverMenuFlagsSliding`

The Sliding flag of PopoverMenuFlags.

```foundation
fn PopoverMenuFlagsSliding() u32
```

#### `PopoverMenuFrom`

Wraps a native PopoverMenu, taking its reference when full.

SAFETY: the pointer must be a live PopoverMenu instance.

```foundation
fn PopoverMenuFrom(pointer *void, full bool) PopoverMenu
```

#### `PopoverMenuFromNullable`

Wraps a borrowed native PopoverMenu that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PopoverMenu.

```foundation
fn PopoverMenuFromNullable(pointer *void) PopoverMenu
```

#### `PopoverMenuFromOptional`

Wraps a native PopoverMenu that may be null.

SAFETY: the pointer must be null or a live PopoverMenu.

```foundation
fn PopoverMenuFromOptional(pointer *void, full bool) Option<PopoverMenu>
```

#### `PopoverMenuType`

Returns the registered type of PopoverMenu.

```foundation
fn PopoverMenuType() usize
```

#### `PopoverSetPointingTo`

Points a popover at a rectangle of its parent; area holds four
integers: x, y, width and height.

SAFETY: popover must be live and area must hold four integers.

```foundation
fn PopoverSetPointingTo(popover *void, area *i32) void
```

#### `PopoverType`

Returns the registered type of Popover.

```foundation
fn PopoverType() usize
```

#### `PositionTypeFrom`

Returns the PositionType for a native value.

```foundation
fn PositionTypeFrom(value i32) PositionType
```

#### `PositionTypeValue`

Returns the native value of a PositionType.

```foundation
fn PositionTypeValue(value PositionType) i32
```

#### `PrintCapabilitiesCollate`

The Collate flag of PrintCapabilities.

```foundation
fn PrintCapabilitiesCollate() u32
```

#### `PrintCapabilitiesCopies`

The Copies flag of PrintCapabilities.

```foundation
fn PrintCapabilitiesCopies() u32
```

#### `PrintCapabilitiesGeneratePdf`

The GeneratePdf flag of PrintCapabilities.

```foundation
fn PrintCapabilitiesGeneratePdf() u32
```

#### `PrintCapabilitiesGeneratePs`

The GeneratePs flag of PrintCapabilities.

```foundation
fn PrintCapabilitiesGeneratePs() u32
```

#### `PrintCapabilitiesNumberUp`

The NumberUp flag of PrintCapabilities.

```foundation
fn PrintCapabilitiesNumberUp() u32
```

#### `PrintCapabilitiesNumberUpLayout`

The NumberUpLayout flag of PrintCapabilities.

```foundation
fn PrintCapabilitiesNumberUpLayout() u32
```

#### `PrintCapabilitiesPageSet`

The PageSet flag of PrintCapabilities.

```foundation
fn PrintCapabilitiesPageSet() u32
```

#### `PrintCapabilitiesPreview`

The Preview flag of PrintCapabilities.

```foundation
fn PrintCapabilitiesPreview() u32
```

#### `PrintCapabilitiesReverse`

The Reverse flag of PrintCapabilities.

```foundation
fn PrintCapabilitiesReverse() u32
```

#### `PrintCapabilitiesScale`

The Scale flag of PrintCapabilities.

```foundation
fn PrintCapabilitiesScale() u32
```

#### `PrintContextFrom`

Wraps a native PrintContext, taking its reference when full.

SAFETY: the pointer must be a live PrintContext instance.

```foundation
fn PrintContextFrom(pointer *void, full bool) PrintContext
```

#### `PrintContextFromNullable`

Wraps a borrowed native PrintContext that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PrintContext.

```foundation
fn PrintContextFromNullable(pointer *void) PrintContext
```

#### `PrintContextFromOptional`

Wraps a native PrintContext that may be null.

SAFETY: the pointer must be null or a live PrintContext.

```foundation
fn PrintContextFromOptional(pointer *void, full bool) Option<PrintContext>
```

#### `PrintContextType`

Returns the registered type of PrintContext.

```foundation
fn PrintContextType() usize
```

#### `PrintDuplexFrom`

Returns the PrintDuplex for a native value.

```foundation
fn PrintDuplexFrom(value i32) PrintDuplex
```

#### `PrintDuplexValue`

Returns the native value of a PrintDuplex.

```foundation
fn PrintDuplexValue(value PrintDuplex) i32
```

#### `PrintErrorFrom`

Returns the PrintError for a native value.

```foundation
fn PrintErrorFrom(value i32) PrintError
```

#### `PrintErrorValue`

Returns the native value of a PrintError.

```foundation
fn PrintErrorValue(value PrintError) i32
```

#### `PrintJobFrom`

Wraps a native PrintJob, taking its reference when full.

SAFETY: the pointer must be a live PrintJob instance.

```foundation
fn PrintJobFrom(pointer *void, full bool) PrintJob
```

#### `PrintJobFromNullable`

Wraps a borrowed native PrintJob that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PrintJob.

```foundation
fn PrintJobFromNullable(pointer *void) PrintJob
```

#### `PrintJobFromOptional`

Wraps a native PrintJob that may be null.

SAFETY: the pointer must be null or a live PrintJob.

```foundation
fn PrintJobFromOptional(pointer *void, full bool) Option<PrintJob>
```

#### `PrintJobType`

Returns the registered type of PrintJob.

```foundation
fn PrintJobType() usize
```

#### `PrintOperationActionFrom`

Returns the PrintOperationAction for a native value.

```foundation
fn PrintOperationActionFrom(value i32) PrintOperationAction
```

#### `PrintOperationActionValue`

Returns the native value of a PrintOperationAction.

```foundation
fn PrintOperationActionValue(value PrintOperationAction) i32
```

#### `PrintOperationFrom`

Wraps a native PrintOperation, taking its reference when full.

SAFETY: the pointer must be a live PrintOperation instance.

```foundation
fn PrintOperationFrom(pointer *void, full bool) PrintOperation
```

#### `PrintOperationFromNullable`

Wraps a borrowed native PrintOperation that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PrintOperation.

```foundation
fn PrintOperationFromNullable(pointer *void) PrintOperation
```

#### `PrintOperationFromOptional`

Wraps a native PrintOperation that may be null.

SAFETY: the pointer must be null or a live PrintOperation.

```foundation
fn PrintOperationFromOptional(pointer *void, full bool) Option<PrintOperation>
```

#### `PrintOperationPreviewFrom`

Wraps a native PrintOperationPreview, taking its reference when full.

SAFETY: the pointer must be a live PrintOperationPreview instance.

```foundation
fn PrintOperationPreviewFrom(pointer *void, full bool) PrintOperationPreview
```

#### `PrintOperationPreviewFromNullable`

Wraps a borrowed native PrintOperationPreview that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PrintOperationPreview.

```foundation
fn PrintOperationPreviewFromNullable(pointer *void) PrintOperationPreview
```

#### `PrintOperationPreviewFromOptional`

Wraps a native PrintOperationPreview that may be null.

SAFETY: the pointer must be null or a live PrintOperationPreview.

```foundation
fn PrintOperationPreviewFromOptional(pointer *void, full bool) Option<PrintOperationPreview>
```

#### `PrintOperationPreviewType`

Returns the registered type of PrintOperationPreview.

```foundation
fn PrintOperationPreviewType() usize
```

#### `PrintOperationResultFrom`

Returns the PrintOperationResult for a native value.

```foundation
fn PrintOperationResultFrom(value i32) PrintOperationResult
```

#### `PrintOperationResultValue`

Returns the native value of a PrintOperationResult.

```foundation
fn PrintOperationResultValue(value PrintOperationResult) i32
```

#### `PrintOperationType`

Returns the registered type of PrintOperation.

```foundation
fn PrintOperationType() usize
```

#### `PrintPagesFrom`

Returns the PrintPages for a native value.

```foundation
fn PrintPagesFrom(value i32) PrintPages
```

#### `PrintPagesValue`

Returns the native value of a PrintPages.

```foundation
fn PrintPagesValue(value PrintPages) i32
```

#### `PrintQualityFrom`

Returns the PrintQuality for a native value.

```foundation
fn PrintQualityFrom(value i32) PrintQuality
```

#### `PrintQualityValue`

Returns the native value of a PrintQuality.

```foundation
fn PrintQualityValue(value PrintQuality) i32
```

#### `PrintRunPageSetupDialog`

Runs a page setup dialog, letting the user modify the values from
@page_setup.

```foundation
fn PrintRunPageSetupDialog(parent IsWindow, pageSetup IsPageSetup, settings IsPrintSettings) PageSetup
```

#### `PrintRunPageSetupDialogAsync`

Runs a page setup dialog, letting the user modify the values from
@page_setup.

```foundation
fn PrintRunPageSetupDialogAsync(parent IsWindow, pageSetup IsPageSetup, settings IsPrintSettings, $doneCb fn(PageSetup) void) void
```

#### `PrintSettingsFrom`

Wraps a native PrintSettings, taking its reference when full.

SAFETY: the pointer must be a live PrintSettings instance.

```foundation
fn PrintSettingsFrom(pointer *void, full bool) PrintSettings
```

#### `PrintSettingsFromNullable`

Wraps a borrowed native PrintSettings that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PrintSettings.

```foundation
fn PrintSettingsFromNullable(pointer *void) PrintSettings
```

#### `PrintSettingsFromOptional`

Wraps a native PrintSettings that may be null.

SAFETY: the pointer must be null or a live PrintSettings.

```foundation
fn PrintSettingsFromOptional(pointer *void, full bool) Option<PrintSettings>
```

#### `PrintSettingsType`

Returns the registered type of PrintSettings.

```foundation
fn PrintSettingsType() usize
```

#### `PrintStatusFrom`

Returns the PrintStatus for a native value.

```foundation
fn PrintStatusFrom(value i32) PrintStatus
```

#### `PrintStatusValue`

Returns the native value of a PrintStatus.

```foundation
fn PrintStatusValue(value PrintStatus) i32
```

#### `PrintUnixDialogFrom`

Wraps a native PrintUnixDialog, taking its reference when full.

SAFETY: the pointer must be a live PrintUnixDialog instance.

```foundation
fn PrintUnixDialogFrom(pointer *void, full bool) PrintUnixDialog
```

#### `PrintUnixDialogFromNullable`

Wraps a borrowed native PrintUnixDialog that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PrintUnixDialog.

```foundation
fn PrintUnixDialogFromNullable(pointer *void) PrintUnixDialog
```

#### `PrintUnixDialogFromOptional`

Wraps a native PrintUnixDialog that may be null.

SAFETY: the pointer must be null or a live PrintUnixDialog.

```foundation
fn PrintUnixDialogFromOptional(pointer *void, full bool) Option<PrintUnixDialog>
```

#### `PrintUnixDialogType`

Returns the registered type of PrintUnixDialog.

```foundation
fn PrintUnixDialogType() usize
```

#### `PrinterFrom`

Wraps a native Printer, taking its reference when full.

SAFETY: the pointer must be a live Printer instance.

```foundation
fn PrinterFrom(pointer *void, full bool) Printer
```

#### `PrinterFromNullable`

Wraps a borrowed native Printer that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Printer.

```foundation
fn PrinterFromNullable(pointer *void) Printer
```

#### `PrinterFromOptional`

Wraps a native Printer that may be null.

SAFETY: the pointer must be null or a live Printer.

```foundation
fn PrinterFromOptional(pointer *void, full bool) Option<Printer>
```

#### `PrinterType`

Returns the registered type of Printer.

```foundation
fn PrinterType() usize
```

#### `ProgressBarFrom`

Wraps a native ProgressBar, taking its reference when full.

SAFETY: the pointer must be a live ProgressBar instance.

```foundation
fn ProgressBarFrom(pointer *void, full bool) ProgressBar
```

#### `ProgressBarFromNullable`

Wraps a borrowed native ProgressBar that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ProgressBar.

```foundation
fn ProgressBarFromNullable(pointer *void) ProgressBar
```

#### `ProgressBarFromOptional`

Wraps a native ProgressBar that may be null.

SAFETY: the pointer must be null or a live ProgressBar.

```foundation
fn ProgressBarFromOptional(pointer *void, full bool) Option<ProgressBar>
```

#### `ProgressBarType`

Returns the registered type of ProgressBar.

```foundation
fn ProgressBarType() usize
```

#### `PropagationLimitFrom`

Returns the PropagationLimit for a native value.

```foundation
fn PropagationLimitFrom(value i32) PropagationLimit
```

#### `PropagationLimitValue`

Returns the native value of a PropagationLimit.

```foundation
fn PropagationLimitValue(value PropagationLimit) i32
```

#### `PropagationPhaseFrom`

Returns the PropagationPhase for a native value.

```foundation
fn PropagationPhaseFrom(value i32) PropagationPhase
```

#### `PropagationPhaseValue`

Returns the native value of a PropagationPhase.

```foundation
fn PropagationPhaseValue(value PropagationPhase) i32
```

#### `PropertyExpressionFrom`

Wraps a native PropertyExpression, taking its reference when full.

SAFETY: the pointer must be a live PropertyExpression instance.

```foundation
fn PropertyExpressionFrom(pointer *void, full bool) PropertyExpression
```

#### `PropertyExpressionFromNullable`

Wraps a borrowed native PropertyExpression that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live PropertyExpression.

```foundation
fn PropertyExpressionFromNullable(pointer *void) PropertyExpression
```

#### `PropertyExpressionFromOptional`

Wraps a native PropertyExpression that may be null.

SAFETY: the pointer must be null or a live PropertyExpression.

```foundation
fn PropertyExpressionFromOptional(pointer *void, full bool) Option<PropertyExpression>
```

#### `PropertyExpressionType`

Returns the registered type of PropertyExpression.

```foundation
fn PropertyExpressionType() usize
```

#### `QosFrom`

Returns the Qos for a native value.

```foundation
fn QosFrom(value i32) Qos
```

#### `QosValue`

Returns the native value of a Qos.

```foundation
fn QosValue(value Qos) i32
```

#### `QueueAllocate`

Asks SIT to allocate the widget again without measuring it.

SAFETY: widget must be live.

```foundation
fn QueueAllocate(widget *void) void
```

#### `QueueDraw`

Asks SIT to draw a widget again.

SAFETY: widget must be live.

```foundation
fn QueueDraw(widget *void) void
```

#### `QueueResize`

Asks SIT to measure and allocate a widget again.

SAFETY: widget must be live.

```foundation
fn QueueResize(widget *void) void
```

#### `RangeFrom`

Wraps a native Range, taking its reference when full.

SAFETY: the pointer must be a live Range instance.

```foundation
fn RangeFrom(pointer *void, full bool) Range
```

#### `RangeFromNullable`

Wraps a borrowed native Range that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Range.

```foundation
fn RangeFromNullable(pointer *void) Range
```

#### `RangeFromOptional`

Wraps a native Range that may be null.

SAFETY: the pointer must be null or a live Range.

```foundation
fn RangeFromOptional(pointer *void, full bool) Option<Range>
```

#### `RangeType`

Returns the registered type of Range.

```foundation
fn RangeType() usize
```

#### `RecentInfoFrom`

Wraps a native RecentInfo, taking its reference when full.

SAFETY: the pointer must be a live RecentInfo instance.

```foundation
fn RecentInfoFrom(pointer *void, full bool) RecentInfo
```

#### `RecentInfoFromNullable`

Wraps a borrowed native RecentInfo that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live RecentInfo.

```foundation
fn RecentInfoFromNullable(pointer *void) RecentInfo
```

#### `RecentInfoFromOptional`

Wraps a native RecentInfo that may be null.

SAFETY: the pointer must be null or a live RecentInfo.

```foundation
fn RecentInfoFromOptional(pointer *void, full bool) Option<RecentInfo>
```

#### `RecentInfoType`

Returns the registered type of RecentInfo.

```foundation
fn RecentInfoType() usize
```

#### `RecentManagerErrorFrom`

Returns the RecentManagerError for a native value.

```foundation
fn RecentManagerErrorFrom(value i32) RecentManagerError
```

#### `RecentManagerErrorValue`

Returns the native value of a RecentManagerError.

```foundation
fn RecentManagerErrorValue(value RecentManagerError) i32
```

#### `RecentManagerFrom`

Wraps a native RecentManager, taking its reference when full.

SAFETY: the pointer must be a live RecentManager instance.

```foundation
fn RecentManagerFrom(pointer *void, full bool) RecentManager
```

#### `RecentManagerFromNullable`

Wraps a borrowed native RecentManager that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live RecentManager.

```foundation
fn RecentManagerFromNullable(pointer *void) RecentManager
```

#### `RecentManagerFromOptional`

Wraps a native RecentManager that may be null.

SAFETY: the pointer must be null or a live RecentManager.

```foundation
fn RecentManagerFromOptional(pointer *void, full bool) Option<RecentManager>
```

#### `RecentManagerGetDefault`

Gets a unique instance of `SitRecentManager` that you can share in your
application without caring about memory management.

```foundation
fn RecentManagerGetDefault() RecentManager
```

#### `RecentManagerType`

Returns the registered type of RecentManager.

```foundation
fn RecentManagerType() usize
```

#### `ReducedMotionFrom`

Returns the ReducedMotion for a native value.

```foundation
fn ReducedMotionFrom(value i32) ReducedMotion
```

#### `ReducedMotionValue`

Returns the native value of a ReducedMotion.

```foundation
fn ReducedMotionValue(value ReducedMotion) i32
```

#### `RemoveTickCallback`

Removes a callback added with AddTickCallback.

SAFETY: widget must be live.

```foundation
fn RemoveTickCallback(widget *void, id u32) void
```

#### `RetainBitset`

Takes one reference to a native Bitset.

SAFETY: the pointer must be a live Bitset instance.

```foundation
fn RetainBitset(pointer *void) *void
```

#### `RetainCClosureExpression`

Takes one reference to a native CClosureExpression.

SAFETY: the pointer must be a live CClosureExpression instance.

```foundation
fn RetainCClosureExpression(pointer *void) *void
```

#### `RetainClosureExpression`

Takes one reference to a native ClosureExpression.

SAFETY: the pointer must be a live ClosureExpression instance.

```foundation
fn RetainClosureExpression(pointer *void) *void
```

#### `RetainConstantExpression`

Takes one reference to a native ConstantExpression.

SAFETY: the pointer must be a live ConstantExpression instance.

```foundation
fn RetainConstantExpression(pointer *void) *void
```

#### `RetainCssSection`

Takes one reference to a native CssSection.

SAFETY: the pointer must be a live CssSection instance.

```foundation
fn RetainCssSection(pointer *void) *void
```

#### `RetainExpression`

Takes one reference to a native Expression.

SAFETY: the pointer must be a live Expression instance.

```foundation
fn RetainExpression(pointer *void) *void
```

#### `RetainExpressionWatch`

Takes one reference to a native ExpressionWatch.

SAFETY: the pointer must be a live ExpressionWatch instance.

```foundation
fn RetainExpressionWatch(pointer *void) *void
```

#### `RetainObjectExpression`

Takes one reference to a native ObjectExpression.

SAFETY: the pointer must be a live ObjectExpression instance.

```foundation
fn RetainObjectExpression(pointer *void) *void
```

#### `RetainPaperSize`

Takes one reference to a native PaperSize.

SAFETY: the pointer must be a live PaperSize instance.

```foundation
fn RetainPaperSize(pointer *void) *void
```

#### `RetainParamSpecExpression`

Takes one reference to a native ParamSpecExpression.

SAFETY: the pointer must be a live ParamSpecExpression instance.

```foundation
fn RetainParamSpecExpression(pointer *void) *void
```

#### `RetainPropertyExpression`

Takes one reference to a native PropertyExpression.

SAFETY: the pointer must be a live PropertyExpression instance.

```foundation
fn RetainPropertyExpression(pointer *void) *void
```

#### `RetainRecentInfo`

Takes one reference to a native RecentInfo.

SAFETY: the pointer must be a live RecentInfo instance.

```foundation
fn RetainRecentInfo(pointer *void) *void
```

#### `RetainScrollInfo`

Takes one reference to a native ScrollInfo.

SAFETY: the pointer must be a live ScrollInfo instance.

```foundation
fn RetainScrollInfo(pointer *void) *void
```

#### `RetainTryExpression`

Takes one reference to a native TryExpression.

SAFETY: the pointer must be a live TryExpression instance.

```foundation
fn RetainTryExpression(pointer *void) *void
```

#### `RevealerFrom`

Wraps a native Revealer, taking its reference when full.

SAFETY: the pointer must be a live Revealer instance.

```foundation
fn RevealerFrom(pointer *void, full bool) Revealer
```

#### `RevealerFromNullable`

Wraps a borrowed native Revealer that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Revealer.

```foundation
fn RevealerFromNullable(pointer *void) Revealer
```

#### `RevealerFromOptional`

Wraps a native Revealer that may be null.

SAFETY: the pointer must be null or a live Revealer.

```foundation
fn RevealerFromOptional(pointer *void, full bool) Option<Revealer>
```

#### `RevealerTransitionTypeFrom`

Returns the RevealerTransitionType for a native value.

```foundation
fn RevealerTransitionTypeFrom(value i32) RevealerTransitionType
```

#### `RevealerTransitionTypeValue`

Returns the native value of a RevealerTransitionType.

```foundation
fn RevealerTransitionTypeValue(value RevealerTransitionType) i32
```

#### `RevealerType`

Returns the registered type of Revealer.

```foundation
fn RevealerType() usize
```

#### `RgbToHsv`

Converts a color from RGB space to HSV.

```foundation
fn RgbToHsv(r f32, g f32, b f32) RgbToHsvResult
```

#### `RootFrom`

Wraps a native Root, taking its reference when full.

SAFETY: the pointer must be a live Root instance.

```foundation
fn RootFrom(pointer *void, full bool) Root
```

#### `RootFromNullable`

Wraps a borrowed native Root that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Root.

```foundation
fn RootFromNullable(pointer *void) Root
```

#### `RootFromOptional`

Wraps a native Root that may be null.

SAFETY: the pointer must be null or a live Root.

```foundation
fn RootFromOptional(pointer *void, full bool) Option<Root>
```

#### `RootType`

Returns the registered type of Root.

```foundation
fn RootType() usize
```

#### `ScaleButtonFrom`

Wraps a native ScaleButton, taking its reference when full.

SAFETY: the pointer must be a live ScaleButton instance.

```foundation
fn ScaleButtonFrom(pointer *void, full bool) ScaleButton
```

#### `ScaleButtonFromNullable`

Wraps a borrowed native ScaleButton that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ScaleButton.

```foundation
fn ScaleButtonFromNullable(pointer *void) ScaleButton
```

#### `ScaleButtonFromOptional`

Wraps a native ScaleButton that may be null.

SAFETY: the pointer must be null or a live ScaleButton.

```foundation
fn ScaleButtonFromOptional(pointer *void, full bool) Option<ScaleButton>
```

#### `ScaleButtonType`

Returns the registered type of ScaleButton.

```foundation
fn ScaleButtonType() usize
```

#### `ScaleFrom`

Wraps a native Scale, taking its reference when full.

SAFETY: the pointer must be a live Scale instance.

```foundation
fn ScaleFrom(pointer *void, full bool) Scale
```

#### `ScaleFromNullable`

Wraps a borrowed native Scale that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Scale.

```foundation
fn ScaleFromNullable(pointer *void) Scale
```

#### `ScaleFromOptional`

Wraps a native Scale that may be null.

SAFETY: the pointer must be null or a live Scale.

```foundation
fn ScaleFromOptional(pointer *void, full bool) Option<Scale>
```

#### `ScaleSetFormatValueFunc`

Shows the value of a scale as the formatter writes it.

```foundation
fn ScaleSetFormatValueFunc(scale IsScale, $formatter fn(f64) String) void
```

#### `ScaleType`

Returns the registered type of Scale.

```foundation
fn ScaleType() usize
```

#### `ScopeFrom`

Wraps a native Scope, taking its reference when full.

SAFETY: the pointer must be a live Scope instance.

```foundation
fn ScopeFrom(pointer *void, full bool) Scope
```

#### `ScopeFromNullable`

Wraps a borrowed native Scope that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Scope.

```foundation
fn ScopeFromNullable(pointer *void) Scope
```

#### `ScopeFromOptional`

Wraps a native Scope that may be null.

SAFETY: the pointer must be null or a live Scope.

```foundation
fn ScopeFromOptional(pointer *void, full bool) Option<Scope>
```

#### `ScopeType`

Returns the registered type of Scope.

```foundation
fn ScopeType() usize
```

#### `ScrollInfoFrom`

Wraps a native ScrollInfo, taking its reference when full.

SAFETY: the pointer must be a live ScrollInfo instance.

```foundation
fn ScrollInfoFrom(pointer *void, full bool) ScrollInfo
```

#### `ScrollInfoFromNullable`

Wraps a borrowed native ScrollInfo that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ScrollInfo.

```foundation
fn ScrollInfoFromNullable(pointer *void) ScrollInfo
```

#### `ScrollInfoFromOptional`

Wraps a native ScrollInfo that may be null.

SAFETY: the pointer must be null or a live ScrollInfo.

```foundation
fn ScrollInfoFromOptional(pointer *void, full bool) Option<ScrollInfo>
```

#### `ScrollInfoType`

Returns the registered type of ScrollInfo.

```foundation
fn ScrollInfoType() usize
```

#### `ScrollStepFrom`

Returns the ScrollStep for a native value.

```foundation
fn ScrollStepFrom(value i32) ScrollStep
```

#### `ScrollStepValue`

Returns the native value of a ScrollStep.

```foundation
fn ScrollStepValue(value ScrollStep) i32
```

#### `ScrollTypeFrom`

Returns the ScrollType for a native value.

```foundation
fn ScrollTypeFrom(value i32) ScrollType
```

#### `ScrollTypeValue`

Returns the native value of a ScrollType.

```foundation
fn ScrollTypeValue(value ScrollType) i32
```

#### `ScrollableFrom`

Wraps a native Scrollable, taking its reference when full.

SAFETY: the pointer must be a live Scrollable instance.

```foundation
fn ScrollableFrom(pointer *void, full bool) Scrollable
```

#### `ScrollableFromNullable`

Wraps a borrowed native Scrollable that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Scrollable.

```foundation
fn ScrollableFromNullable(pointer *void) Scrollable
```

#### `ScrollableFromOptional`

Wraps a native Scrollable that may be null.

SAFETY: the pointer must be null or a live Scrollable.

```foundation
fn ScrollableFromOptional(pointer *void, full bool) Option<Scrollable>
```

#### `ScrollablePolicyFrom`

Returns the ScrollablePolicy for a native value.

```foundation
fn ScrollablePolicyFrom(value i32) ScrollablePolicy
```

#### `ScrollablePolicyValue`

Returns the native value of a ScrollablePolicy.

```foundation
fn ScrollablePolicyValue(value ScrollablePolicy) i32
```

#### `ScrollableType`

Returns the registered type of Scrollable.

```foundation
fn ScrollableType() usize
```

#### `ScrollbarFrom`

Wraps a native Scrollbar, taking its reference when full.

SAFETY: the pointer must be a live Scrollbar instance.

```foundation
fn ScrollbarFrom(pointer *void, full bool) Scrollbar
```

#### `ScrollbarFromNullable`

Wraps a borrowed native Scrollbar that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Scrollbar.

```foundation
fn ScrollbarFromNullable(pointer *void) Scrollbar
```

#### `ScrollbarFromOptional`

Wraps a native Scrollbar that may be null.

SAFETY: the pointer must be null or a live Scrollbar.

```foundation
fn ScrollbarFromOptional(pointer *void, full bool) Option<Scrollbar>
```

#### `ScrollbarType`

Returns the registered type of Scrollbar.

```foundation
fn ScrollbarType() usize
```

#### `ScrolledWindowFrom`

Wraps a native ScrolledWindow, taking its reference when full.

SAFETY: the pointer must be a live ScrolledWindow instance.

```foundation
fn ScrolledWindowFrom(pointer *void, full bool) ScrolledWindow
```

#### `ScrolledWindowFromNullable`

Wraps a borrowed native ScrolledWindow that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ScrolledWindow.

```foundation
fn ScrolledWindowFromNullable(pointer *void) ScrolledWindow
```

#### `ScrolledWindowFromOptional`

Wraps a native ScrolledWindow that may be null.

SAFETY: the pointer must be null or a live ScrolledWindow.

```foundation
fn ScrolledWindowFromOptional(pointer *void, full bool) Option<ScrolledWindow>
```

#### `ScrolledWindowType`

Returns the registered type of ScrolledWindow.

```foundation
fn ScrolledWindowType() usize
```

#### `SearchBarFrom`

Wraps a native SearchBar, taking its reference when full.

SAFETY: the pointer must be a live SearchBar instance.

```foundation
fn SearchBarFrom(pointer *void, full bool) SearchBar
```

#### `SearchBarFromNullable`

Wraps a borrowed native SearchBar that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SearchBar.

```foundation
fn SearchBarFromNullable(pointer *void) SearchBar
```

#### `SearchBarFromOptional`

Wraps a native SearchBar that may be null.

SAFETY: the pointer must be null or a live SearchBar.

```foundation
fn SearchBarFromOptional(pointer *void, full bool) Option<SearchBar>
```

#### `SearchBarType`

Returns the registered type of SearchBar.

```foundation
fn SearchBarType() usize
```

#### `SearchEntryFrom`

Wraps a native SearchEntry, taking its reference when full.

SAFETY: the pointer must be a live SearchEntry instance.

```foundation
fn SearchEntryFrom(pointer *void, full bool) SearchEntry
```

#### `SearchEntryFromNullable`

Wraps a borrowed native SearchEntry that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SearchEntry.

```foundation
fn SearchEntryFromNullable(pointer *void) SearchEntry
```

#### `SearchEntryFromOptional`

Wraps a native SearchEntry that may be null.

SAFETY: the pointer must be null or a live SearchEntry.

```foundation
fn SearchEntryFromOptional(pointer *void, full bool) Option<SearchEntry>
```

#### `SearchEntryType`

Returns the registered type of SearchEntry.

```foundation
fn SearchEntryType() usize
```

#### `SectionModelFrom`

Wraps a native SectionModel, taking its reference when full.

SAFETY: the pointer must be a live SectionModel instance.

```foundation
fn SectionModelFrom(pointer *void, full bool) SectionModel
```

#### `SectionModelFromNullable`

Wraps a borrowed native SectionModel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SectionModel.

```foundation
fn SectionModelFromNullable(pointer *void) SectionModel
```

#### `SectionModelFromOptional`

Wraps a native SectionModel that may be null.

SAFETY: the pointer must be null or a live SectionModel.

```foundation
fn SectionModelFromOptional(pointer *void, full bool) Option<SectionModel>
```

#### `SectionModelType`

Returns the registered type of SectionModel.

```foundation
fn SectionModelType() usize
```

#### `SelectionModeFrom`

Returns the SelectionMode for a native value.

```foundation
fn SelectionModeFrom(value i32) SelectionMode
```

#### `SelectionModeValue`

Returns the native value of a SelectionMode.

```foundation
fn SelectionModeValue(value SelectionMode) i32
```

#### `SelectionModelFrom`

Wraps a native SelectionModel, taking its reference when full.

SAFETY: the pointer must be a live SelectionModel instance.

```foundation
fn SelectionModelFrom(pointer *void, full bool) SelectionModel
```

#### `SelectionModelFromNullable`

Wraps a borrowed native SelectionModel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SelectionModel.

```foundation
fn SelectionModelFromNullable(pointer *void) SelectionModel
```

#### `SelectionModelFromOptional`

Wraps a native SelectionModel that may be null.

SAFETY: the pointer must be null or a live SelectionModel.

```foundation
fn SelectionModelFromOptional(pointer *void, full bool) Option<SelectionModel>
```

#### `SelectionModelType`

Returns the registered type of SelectionModel.

```foundation
fn SelectionModelType() usize
```

#### `SensitivityTypeFrom`

Returns the SensitivityType for a native value.

```foundation
fn SensitivityTypeFrom(value i32) SensitivityType
```

#### `SensitivityTypeValue`

Returns the native value of a SensitivityType.

```foundation
fn SensitivityTypeValue(value SensitivityType) i32
```

#### `SeparatorFrom`

Wraps a native Separator, taking its reference when full.

SAFETY: the pointer must be a live Separator instance.

```foundation
fn SeparatorFrom(pointer *void, full bool) Separator
```

#### `SeparatorFromNullable`

Wraps a borrowed native Separator that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Separator.

```foundation
fn SeparatorFromNullable(pointer *void) Separator
```

#### `SeparatorFromOptional`

Wraps a native Separator that may be null.

SAFETY: the pointer must be null or a live Separator.

```foundation
fn SeparatorFromOptional(pointer *void, full bool) Option<Separator>
```

#### `SeparatorType`

Returns the registered type of Separator.

```foundation
fn SeparatorType() usize
```

#### `SetBorderWidget`

Makes a widget the one whose border the window draws, and tells
whether the SIT of Sinty did it.

SAFETY: window and frame must be live.

```foundation
fn SetBorderWidget(window *void, frame *void) bool
```

#### `SetDebugFlags`

Sets the SIT debug flags.

```foundation
fn SetDebugFlags(flags u32) void
```

#### `SetLabelFontFile`

Uses a face from a private font file for this label only.

```foundation
fn SetLabelFontFile(label Label, file FontFile, points f64) void
```

#### `SetParent`

Makes a widget the last child of parent.

SAFETY: both must be live and widget must have no parent.

```foundation
fn SetParent(widget *void, parent *void) void
```

#### `SetVisualClip`

Clips the drawing of a widget to a SitRoundedRect, or clears the clip
with null, and tells whether the SIT of Sinty did it.

SAFETY: widget must be live; clip is null or twelve floats.

```foundation
fn SetVisualClip(widget *void, clip *const f32) bool
```

#### `SetVisualOpacity`

Draws a widget with an extra opacity without a new render node, and
tells whether the SIT of Sinty did it.

SAFETY: widget must be live.

```foundation
fn SetVisualOpacity(widget *void, opacity f64) bool
```

#### `SetVisualTransform`

Draws a widget through a transform without moving its layout or
input, and tells whether the SIT of Sinty did it; null clears it.

SAFETY: widget must be live; transform is a SitTransform or null and
stays owned by the caller.

```foundation
fn SetVisualTransform(widget *void, transform *void) bool
```

#### `SetWidgetGlass`

Puts glass behind a widget, or removes it with a null glass, and tells
whether the SIT of Sinty did it. glass holds blur, refraction, bezel,
zoom, saturation and opacity.

SAFETY: widget must be live; glass is null or six floats.

```foundation
fn SetWidgetGlass(widget *void, glass *const f32) bool
```

#### `SettingsFrom`

Wraps a native Settings, taking its reference when full.

SAFETY: the pointer must be a live Settings instance.

```foundation
fn SettingsFrom(pointer *void, full bool) Settings
```

#### `SettingsFromNullable`

Wraps a borrowed native Settings that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Settings.

```foundation
fn SettingsFromNullable(pointer *void) Settings
```

#### `SettingsFromOptional`

Wraps a native Settings that may be null.

SAFETY: the pointer must be null or a live Settings.

```foundation
fn SettingsFromOptional(pointer *void, full bool) Option<Settings>
```

#### `SettingsGetDefault`

Gets the `SitSettings` object for the default display, creating it if
necessary.

```foundation
fn SettingsGetDefault() Option<Settings>
```

#### `SettingsGetForDisplay`

Gets the `SitSettings` object for @display, creating it if necessary.

```foundation
fn SettingsGetForDisplay(displayValue IsDisplay) Settings
```

#### `SettingsHasProperty`

Tells whether the toolkit settings have a property.

```foundation
fn SettingsHasProperty(name String) bool
```

#### `SettingsType`

Returns the registered type of Settings.

```foundation
fn SettingsType() usize
```

#### `ShortcutActionFlagsExclusive`

The Exclusive flag of ShortcutActionFlags.

```foundation
fn ShortcutActionFlagsExclusive() u32
```

#### `ShortcutActionFrom`

Wraps a native ShortcutAction, taking its reference when full.

SAFETY: the pointer must be a live ShortcutAction instance.

```foundation
fn ShortcutActionFrom(pointer *void, full bool) ShortcutAction
```

#### `ShortcutActionFromNullable`

Wraps a borrowed native ShortcutAction that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ShortcutAction.

```foundation
fn ShortcutActionFromNullable(pointer *void) ShortcutAction
```

#### `ShortcutActionFromOptional`

Wraps a native ShortcutAction that may be null.

SAFETY: the pointer must be null or a live ShortcutAction.

```foundation
fn ShortcutActionFromOptional(pointer *void, full bool) Option<ShortcutAction>
```

#### `ShortcutActionType`

Returns the registered type of ShortcutAction.

```foundation
fn ShortcutActionType() usize
```

#### `ShortcutControllerFrom`

Wraps a native ShortcutController, taking its reference when full.

SAFETY: the pointer must be a live ShortcutController instance.

```foundation
fn ShortcutControllerFrom(pointer *void, full bool) ShortcutController
```

#### `ShortcutControllerFromNullable`

Wraps a borrowed native ShortcutController that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ShortcutController.

```foundation
fn ShortcutControllerFromNullable(pointer *void) ShortcutController
```

#### `ShortcutControllerFromOptional`

Wraps a native ShortcutController that may be null.

SAFETY: the pointer must be null or a live ShortcutController.

```foundation
fn ShortcutControllerFromOptional(pointer *void, full bool) Option<ShortcutController>
```

#### `ShortcutControllerType`

Returns the registered type of ShortcutController.

```foundation
fn ShortcutControllerType() usize
```

#### `ShortcutFrom`

Wraps a native Shortcut, taking its reference when full.

SAFETY: the pointer must be a live Shortcut instance.

```foundation
fn ShortcutFrom(pointer *void, full bool) Shortcut
```

#### `ShortcutFromNullable`

Wraps a borrowed native Shortcut that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Shortcut.

```foundation
fn ShortcutFromNullable(pointer *void) Shortcut
```

#### `ShortcutFromOptional`

Wraps a native Shortcut that may be null.

SAFETY: the pointer must be null or a live Shortcut.

```foundation
fn ShortcutFromOptional(pointer *void, full bool) Option<Shortcut>
```

#### `ShortcutLabelFrom`

Wraps a native ShortcutLabel, taking its reference when full.

SAFETY: the pointer must be a live ShortcutLabel instance.

```foundation
fn ShortcutLabelFrom(pointer *void, full bool) ShortcutLabel
```

#### `ShortcutLabelFromNullable`

Wraps a borrowed native ShortcutLabel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ShortcutLabel.

```foundation
fn ShortcutLabelFromNullable(pointer *void) ShortcutLabel
```

#### `ShortcutLabelFromOptional`

Wraps a native ShortcutLabel that may be null.

SAFETY: the pointer must be null or a live ShortcutLabel.

```foundation
fn ShortcutLabelFromOptional(pointer *void, full bool) Option<ShortcutLabel>
```

#### `ShortcutLabelType`

Returns the registered type of ShortcutLabel.

```foundation
fn ShortcutLabelType() usize
```

#### `ShortcutManagerFrom`

Wraps a native ShortcutManager, taking its reference when full.

SAFETY: the pointer must be a live ShortcutManager instance.

```foundation
fn ShortcutManagerFrom(pointer *void, full bool) ShortcutManager
```

#### `ShortcutManagerFromNullable`

Wraps a borrowed native ShortcutManager that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ShortcutManager.

```foundation
fn ShortcutManagerFromNullable(pointer *void) ShortcutManager
```

#### `ShortcutManagerFromOptional`

Wraps a native ShortcutManager that may be null.

SAFETY: the pointer must be null or a live ShortcutManager.

```foundation
fn ShortcutManagerFromOptional(pointer *void, full bool) Option<ShortcutManager>
```

#### `ShortcutManagerType`

Returns the registered type of ShortcutManager.

```foundation
fn ShortcutManagerType() usize
```

#### `ShortcutScopeFrom`

Returns the ShortcutScope for a native value.

```foundation
fn ShortcutScopeFrom(value i32) ShortcutScope
```

#### `ShortcutScopeValue`

Returns the native value of a ShortcutScope.

```foundation
fn ShortcutScopeValue(value ShortcutScope) i32
```

#### `ShortcutTriggerFrom`

Wraps a native ShortcutTrigger, taking its reference when full.

SAFETY: the pointer must be a live ShortcutTrigger instance.

```foundation
fn ShortcutTriggerFrom(pointer *void, full bool) ShortcutTrigger
```

#### `ShortcutTriggerFromNullable`

Wraps a borrowed native ShortcutTrigger that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ShortcutTrigger.

```foundation
fn ShortcutTriggerFromNullable(pointer *void) ShortcutTrigger
```

#### `ShortcutTriggerFromOptional`

Wraps a native ShortcutTrigger that may be null.

SAFETY: the pointer must be null or a live ShortcutTrigger.

```foundation
fn ShortcutTriggerFromOptional(pointer *void, full bool) Option<ShortcutTrigger>
```

#### `ShortcutTriggerType`

Returns the registered type of ShortcutTrigger.

```foundation
fn ShortcutTriggerType() usize
```

#### `ShortcutType`

Returns the registered type of Shortcut.

```foundation
fn ShortcutType() usize
```

#### `ShortcutTypeFrom`

Returns the ShortcutType for a native value.

```foundation
fn ShortcutTypeFrom(value i32) ShortcutType
```

#### `ShortcutTypeValue`

Returns the native value of a ShortcutType.

```foundation
fn ShortcutTypeValue(value ShortcutType) i32
```

#### `ShouldLayout`

Tells whether a widget takes part in layout.

SAFETY: widget must be live.

```foundation
fn ShouldLayout(widget *void) bool
```

#### `SignalActionFrom`

Wraps a native SignalAction, taking its reference when full.

SAFETY: the pointer must be a live SignalAction instance.

```foundation
fn SignalActionFrom(pointer *void, full bool) SignalAction
```

#### `SignalActionFromNullable`

Wraps a borrowed native SignalAction that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SignalAction.

```foundation
fn SignalActionFromNullable(pointer *void) SignalAction
```

#### `SignalActionFromOptional`

Wraps a native SignalAction that may be null.

SAFETY: the pointer must be null or a live SignalAction.

```foundation
fn SignalActionFromOptional(pointer *void, full bool) Option<SignalAction>
```

#### `SignalActionType`

Returns the registered type of SignalAction.

```foundation
fn SignalActionType() usize
```

#### `SignalListItemFactoryFrom`

Wraps a native SignalListItemFactory, taking its reference when full.

SAFETY: the pointer must be a live SignalListItemFactory instance.

```foundation
fn SignalListItemFactoryFrom(pointer *void, full bool) SignalListItemFactory
```

#### `SignalListItemFactoryFromNullable`

Wraps a borrowed native SignalListItemFactory that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SignalListItemFactory.

```foundation
fn SignalListItemFactoryFromNullable(pointer *void) SignalListItemFactory
```

#### `SignalListItemFactoryFromOptional`

Wraps a native SignalListItemFactory that may be null.

SAFETY: the pointer must be null or a live SignalListItemFactory.

```foundation
fn SignalListItemFactoryFromOptional(pointer *void, full bool) Option<SignalListItemFactory>
```

#### `SignalListItemFactoryType`

Returns the registered type of SignalListItemFactory.

```foundation
fn SignalListItemFactoryType() usize
```

#### `SingleSelectionFrom`

Wraps a native SingleSelection, taking its reference when full.

SAFETY: the pointer must be a live SingleSelection instance.

```foundation
fn SingleSelectionFrom(pointer *void, full bool) SingleSelection
```

#### `SingleSelectionFromNullable`

Wraps a borrowed native SingleSelection that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SingleSelection.

```foundation
fn SingleSelectionFromNullable(pointer *void) SingleSelection
```

#### `SingleSelectionFromOptional`

Wraps a native SingleSelection that may be null.

SAFETY: the pointer must be null or a live SingleSelection.

```foundation
fn SingleSelectionFromOptional(pointer *void, full bool) Option<SingleSelection>
```

#### `SingleSelectionType`

Returns the registered type of SingleSelection.

```foundation
fn SingleSelectionType() usize
```

#### `SizeGroupFrom`

Wraps a native SizeGroup, taking its reference when full.

SAFETY: the pointer must be a live SizeGroup instance.

```foundation
fn SizeGroupFrom(pointer *void, full bool) SizeGroup
```

#### `SizeGroupFromNullable`

Wraps a borrowed native SizeGroup that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SizeGroup.

```foundation
fn SizeGroupFromNullable(pointer *void) SizeGroup
```

#### `SizeGroupFromOptional`

Wraps a native SizeGroup that may be null.

SAFETY: the pointer must be null or a live SizeGroup.

```foundation
fn SizeGroupFromOptional(pointer *void, full bool) Option<SizeGroup>
```

#### `SizeGroupModeFrom`

Returns the SizeGroupMode for a native value.

```foundation
fn SizeGroupModeFrom(value i32) SizeGroupMode
```

#### `SizeGroupModeValue`

Returns the native value of a SizeGroupMode.

```foundation
fn SizeGroupModeValue(value SizeGroupMode) i32
```

#### `SizeGroupType`

Returns the registered type of SizeGroup.

```foundation
fn SizeGroupType() usize
```

#### `SizeRequest`

Fills the size request of a widget, -1 where unset.

SAFETY: widget must be live and both outputs must point to an i32.

```foundation
fn SizeRequest(widget *void, width *i32, height *i32) void
```

#### `SizeRequestModeFrom`

Returns the SizeRequestMode for a native value.

```foundation
fn SizeRequestModeFrom(value i32) SizeRequestMode
```

#### `SizeRequestModeValue`

Returns the native value of a SizeRequestMode.

```foundation
fn SizeRequestModeValue(value SizeRequestMode) i32
```

#### `SliceListModelFrom`

Wraps a native SliceListModel, taking its reference when full.

SAFETY: the pointer must be a live SliceListModel instance.

```foundation
fn SliceListModelFrom(pointer *void, full bool) SliceListModel
```

#### `SliceListModelFromNullable`

Wraps a borrowed native SliceListModel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SliceListModel.

```foundation
fn SliceListModelFromNullable(pointer *void) SliceListModel
```

#### `SliceListModelFromOptional`

Wraps a native SliceListModel that may be null.

SAFETY: the pointer must be null or a live SliceListModel.

```foundation
fn SliceListModelFromOptional(pointer *void, full bool) Option<SliceListModel>
```

#### `SliceListModelType`

Returns the registered type of SliceListModel.

```foundation
fn SliceListModelType() usize
```

#### `SnapshotAppendBorder`

Draws a border along a SitRoundedRect with four widths and four SitRGBA.

SAFETY: snapshot must be live; outline is a SitRoundedRect, widths
four floats and colors sixteen.

```foundation
fn SnapshotAppendBorder(snapshot *void, outline *const f32, widths *const f32, colors *const f32) void
```

#### `SnapshotAppendColor`

Fills a rectangle of four floats with a SitRGBA of four floats.

SAFETY: snapshot must be live; color is a SitRGBA and area a
graphene_rect_t.

```foundation
fn SnapshotAppendColor(snapshot *void, color *const f32, area *const f32) void
```

#### `SnapshotAppendGlass`

Draws glass inside a SitRoundedRect of a snapshot and tells whether
the SIT of Sinty did it. glass holds six floats as in SetWidgetGlass.

SAFETY: snapshot must be live; shape holds twelve floats, glass six.

```foundation
fn SnapshotAppendGlass(snapshot *void, shape *const f32, glass *const f32) bool
```

#### `SnapshotAppendInsetShadow`

Draws an inset shadow inside a SitRoundedRect.

SAFETY: snapshot must be live; outline is a SitRoundedRect and color
a SitRGBA.

```foundation
fn SnapshotAppendInsetShadow(snapshot *void, outline *const f32, color *const f32, dx f32, dy f32, spread f32, blur f32) void
```

#### `SnapshotAppendScaledTexture`

Appends a texture with a scaling filter and a destination rectangle.

SAFETY: snapshot must be live throughout the call.

```foundation
fn SnapshotAppendScaledTexture(snapshot *void, texture IsTexture, filter ScalingFilter, bounds [4]f32) void
```

#### `SnapshotChild`

Draws a child of a widget into a snapshot.

SAFETY: all three pointers must be live and child a child of widget.

```foundation
fn SnapshotChild(widget *void, child *void, snapshot *void) void
```

#### `SnapshotPop`

Ends the last push.

SAFETY: snapshot must be a live SitSnapshot.

```foundation
fn SnapshotPop(snapshot *void) void
```

#### `SnapshotPushBlur`

Blurs what follows, until Pop.

SAFETY: snapshot must be a live SitSnapshot.

```foundation
fn SnapshotPushBlur(snapshot *void, radius f64) void
```

#### `SnapshotPushClip`

Clips what follows, until Pop, to a rectangle of four floats.

SAFETY: snapshot must be a live SitSnapshot; area must be a graphene_rect_t.

```foundation
fn SnapshotPushClip(snapshot *void, area *const f32) void
```

#### `SnapshotPushColorMatrix`

Recolours what follows, until Pop, with a 4x4 colour matrix given as
sixteen floats in row order, with no offset.

SAFETY: snapshot must be a live SitSnapshot; values must hold sixteen
floats.

```foundation
fn SnapshotPushColorMatrix(snapshot *void, values *const f32) void
```

#### `SnapshotPushOpacity`

Draws what follows, until Pop, with an opacity.

SAFETY: snapshot must be a live SitSnapshot.

```foundation
fn SnapshotPushOpacity(snapshot *void, opacity f64) void
```

#### `SnapshotPushRoundedClip`

Clips what follows, until Pop, to a SitRoundedRect of twelve floats.

SAFETY: snapshot must be a live SitSnapshot; area must be a SitRoundedRect.

```foundation
fn SnapshotPushRoundedClip(snapshot *void, area *const f32) void
```

#### `SnapshotRestore`

Restores the transform saved last.

SAFETY: snapshot must be a live SitSnapshot.

```foundation
fn SnapshotRestore(snapshot *void) void
```

#### `SnapshotRotate`

Rotates a snapshot by degrees.

SAFETY: snapshot must be a live SitSnapshot.

```foundation
fn SnapshotRotate(snapshot *void, angle f32) void
```

#### `SnapshotSave`

Saves the transform of a snapshot.

SAFETY: snapshot must be a live SitSnapshot.

```foundation
fn SnapshotSave(snapshot *void) void
```

#### `SnapshotScale`

Scales a snapshot.

SAFETY: snapshot must be a live SitSnapshot.

```foundation
fn SnapshotScale(snapshot *void, x f32, y f32) void
```

#### `SnapshotTranslate`

Moves the origin of a snapshot by a point of two floats.

SAFETY: snapshot must be a live SitSnapshot; point must hold two floats.

```foundation
fn SnapshotTranslate(snapshot *void, point *const f32) void
```

#### `SortListModelFrom`

Wraps a native SortListModel, taking its reference when full.

SAFETY: the pointer must be a live SortListModel instance.

```foundation
fn SortListModelFrom(pointer *void, full bool) SortListModel
```

#### `SortListModelFromNullable`

Wraps a borrowed native SortListModel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SortListModel.

```foundation
fn SortListModelFromNullable(pointer *void) SortListModel
```

#### `SortListModelFromOptional`

Wraps a native SortListModel that may be null.

SAFETY: the pointer must be null or a live SortListModel.

```foundation
fn SortListModelFromOptional(pointer *void, full bool) Option<SortListModel>
```

#### `SortListModelType`

Returns the registered type of SortListModel.

```foundation
fn SortListModelType() usize
```

#### `SortTypeFrom`

Returns the SortType for a native value.

```foundation
fn SortTypeFrom(value i32) SortType
```

#### `SortTypeValue`

Returns the native value of a SortType.

```foundation
fn SortTypeValue(value SortType) i32
```

#### `SorterChangeFrom`

Returns the SorterChange for a native value.

```foundation
fn SorterChangeFrom(value i32) SorterChange
```

#### `SorterChangeValue`

Returns the native value of a SorterChange.

```foundation
fn SorterChangeValue(value SorterChange) i32
```

#### `SorterFrom`

Wraps a native Sorter, taking its reference when full.

SAFETY: the pointer must be a live Sorter instance.

```foundation
fn SorterFrom(pointer *void, full bool) Sorter
```

#### `SorterFromNullable`

Wraps a borrowed native Sorter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Sorter.

```foundation
fn SorterFromNullable(pointer *void) Sorter
```

#### `SorterFromOptional`

Wraps a native Sorter that may be null.

SAFETY: the pointer must be null or a live Sorter.

```foundation
fn SorterFromOptional(pointer *void, full bool) Option<Sorter>
```

#### `SorterOrderFrom`

Returns the SorterOrder for a native value.

```foundation
fn SorterOrderFrom(value i32) SorterOrder
```

#### `SorterOrderValue`

Returns the native value of a SorterOrder.

```foundation
fn SorterOrderValue(value SorterOrder) i32
```

#### `SorterType`

Returns the registered type of Sorter.

```foundation
fn SorterType() usize
```

#### `SpinButtonFrom`

Wraps a native SpinButton, taking its reference when full.

SAFETY: the pointer must be a live SpinButton instance.

```foundation
fn SpinButtonFrom(pointer *void, full bool) SpinButton
```

#### `SpinButtonFromNullable`

Wraps a borrowed native SpinButton that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live SpinButton.

```foundation
fn SpinButtonFromNullable(pointer *void) SpinButton
```

#### `SpinButtonFromOptional`

Wraps a native SpinButton that may be null.

SAFETY: the pointer must be null or a live SpinButton.

```foundation
fn SpinButtonFromOptional(pointer *void, full bool) Option<SpinButton>
```

#### `SpinButtonType`

Returns the registered type of SpinButton.

```foundation
fn SpinButtonType() usize
```

#### `SpinButtonUpdatePolicyFrom`

Returns the SpinButtonUpdatePolicy for a native value.

```foundation
fn SpinButtonUpdatePolicyFrom(value i32) SpinButtonUpdatePolicy
```

#### `SpinButtonUpdatePolicyValue`

Returns the native value of a SpinButtonUpdatePolicy.

```foundation
fn SpinButtonUpdatePolicyValue(value SpinButtonUpdatePolicy) i32
```

#### `SpinTypeFrom`

Returns the SpinType for a native value.

```foundation
fn SpinTypeFrom(value i32) SpinType
```

#### `SpinTypeValue`

Returns the native value of a SpinType.

```foundation
fn SpinTypeValue(value SpinType) i32
```

#### `SpinnerFrom`

Wraps a native Spinner, taking its reference when full.

SAFETY: the pointer must be a live Spinner instance.

```foundation
fn SpinnerFrom(pointer *void, full bool) Spinner
```

#### `SpinnerFromNullable`

Wraps a borrowed native Spinner that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Spinner.

```foundation
fn SpinnerFromNullable(pointer *void) Spinner
```

#### `SpinnerFromOptional`

Wraps a native Spinner that may be null.

SAFETY: the pointer must be null or a live Spinner.

```foundation
fn SpinnerFromOptional(pointer *void, full bool) Option<Spinner>
```

#### `SpinnerType`

Returns the registered type of Spinner.

```foundation
fn SpinnerType() usize
```

#### `StackFrom`

Wraps a native Stack, taking its reference when full.

SAFETY: the pointer must be a live Stack instance.

```foundation
fn StackFrom(pointer *void, full bool) Stack
```

#### `StackFromNullable`

Wraps a borrowed native Stack that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Stack.

```foundation
fn StackFromNullable(pointer *void) Stack
```

#### `StackFromOptional`

Wraps a native Stack that may be null.

SAFETY: the pointer must be null or a live Stack.

```foundation
fn StackFromOptional(pointer *void, full bool) Option<Stack>
```

#### `StackPageCount`

Returns how many pages a stack holds.

SAFETY: stack must be a live SitStack.

```foundation
fn StackPageCount(stack *void) u32
```

#### `StackPageFrom`

Wraps a native StackPage, taking its reference when full.

SAFETY: the pointer must be a live StackPage instance.

```foundation
fn StackPageFrom(pointer *void, full bool) StackPage
```

#### `StackPageFromNullable`

Wraps a borrowed native StackPage that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live StackPage.

```foundation
fn StackPageFromNullable(pointer *void) StackPage
```

#### `StackPageFromOptional`

Wraps a native StackPage that may be null.

SAFETY: the pointer must be null or a live StackPage.

```foundation
fn StackPageFromOptional(pointer *void, full bool) Option<StackPage>
```

#### `StackPageNameAt`

Returns the name of a page of a stack, or an empty text.

SAFETY: stack must be a live SitStack.

```foundation
fn StackPageNameAt(stack *void, index u32) String
```

#### `StackPageTitleAt`

Returns the title of a page of a stack, or an empty text.

SAFETY: stack must be a live SitStack.

```foundation
fn StackPageTitleAt(stack *void, index u32) String
```

#### `StackPageType`

Returns the registered type of StackPage.

```foundation
fn StackPageType() usize
```

#### `StackPages`

Returns a new reference on the page model of a stack; the caller
releases it. SIT keeps the model only while someone holds it.

SAFETY: stack must be a live SitStack.

```foundation
fn StackPages(stack *void) *void
```

#### `StackSidebarFrom`

Wraps a native StackSidebar, taking its reference when full.

SAFETY: the pointer must be a live StackSidebar instance.

```foundation
fn StackSidebarFrom(pointer *void, full bool) StackSidebar
```

#### `StackSidebarFromNullable`

Wraps a borrowed native StackSidebar that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live StackSidebar.

```foundation
fn StackSidebarFromNullable(pointer *void) StackSidebar
```

#### `StackSidebarFromOptional`

Wraps a native StackSidebar that may be null.

SAFETY: the pointer must be null or a live StackSidebar.

```foundation
fn StackSidebarFromOptional(pointer *void, full bool) Option<StackSidebar>
```

#### `StackSidebarType`

Returns the registered type of StackSidebar.

```foundation
fn StackSidebarType() usize
```

#### `StackSwitcherFrom`

Wraps a native StackSwitcher, taking its reference when full.

SAFETY: the pointer must be a live StackSwitcher instance.

```foundation
fn StackSwitcherFrom(pointer *void, full bool) StackSwitcher
```

#### `StackSwitcherFromNullable`

Wraps a borrowed native StackSwitcher that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live StackSwitcher.

```foundation
fn StackSwitcherFromNullable(pointer *void) StackSwitcher
```

#### `StackSwitcherFromOptional`

Wraps a native StackSwitcher that may be null.

SAFETY: the pointer must be null or a live StackSwitcher.

```foundation
fn StackSwitcherFromOptional(pointer *void, full bool) Option<StackSwitcher>
```

#### `StackSwitcherType`

Returns the registered type of StackSwitcher.

```foundation
fn StackSwitcherType() usize
```

#### `StackTransitionTypeFrom`

Returns the StackTransitionType for a native value.

```foundation
fn StackTransitionTypeFrom(value i32) StackTransitionType
```

#### `StackTransitionTypeValue`

Returns the native value of a StackTransitionType.

```foundation
fn StackTransitionTypeValue(value StackTransitionType) i32
```

#### `StackType`

Returns the registered type of Stack.

```foundation
fn StackType() usize
```

#### `StateFlagsActive`

The Active flag of StateFlags.

```foundation
fn StateFlagsActive() u32
```

#### `StateFlagsBackdrop`

The Backdrop flag of StateFlags.

```foundation
fn StateFlagsBackdrop() u32
```

#### `StateFlagsChecked`

The Checked flag of StateFlags.

```foundation
fn StateFlagsChecked() u32
```

#### `StateFlagsDirLtr`

The DirLtr flag of StateFlags.

```foundation
fn StateFlagsDirLtr() u32
```

#### `StateFlagsDirRtl`

The DirRtl flag of StateFlags.

```foundation
fn StateFlagsDirRtl() u32
```

#### `StateFlagsDropActive`

The DropActive flag of StateFlags.

```foundation
fn StateFlagsDropActive() u32
```

#### `StateFlagsFocusVisible`

The FocusVisible flag of StateFlags.

```foundation
fn StateFlagsFocusVisible() u32
```

#### `StateFlagsFocusWithin`

The FocusWithin flag of StateFlags.

```foundation
fn StateFlagsFocusWithin() u32
```

#### `StateFlagsFocused`

The Focused flag of StateFlags.

```foundation
fn StateFlagsFocused() u32
```

#### `StateFlagsInconsistent`

The Inconsistent flag of StateFlags.

```foundation
fn StateFlagsInconsistent() u32
```

#### `StateFlagsInsensitive`

The Insensitive flag of StateFlags.

```foundation
fn StateFlagsInsensitive() u32
```

#### `StateFlagsLink`

The Link flag of StateFlags.

```foundation
fn StateFlagsLink() u32
```

#### `StateFlagsNormal`

The Normal flag of StateFlags.

```foundation
fn StateFlagsNormal() u32
```

#### `StateFlagsPrelight`

The Prelight flag of StateFlags.

```foundation
fn StateFlagsPrelight() u32
```

#### `StateFlagsSelected`

The Selected flag of StateFlags.

```foundation
fn StateFlagsSelected() u32
```

#### `StateFlagsVisited`

The Visited flag of StateFlags.

```foundation
fn StateFlagsVisited() u32
```

#### `StreamFrom`

Wraps a native Stream, taking its reference when full.

SAFETY: the pointer must be a live Stream instance.

```foundation
fn StreamFrom(pointer *void, full bool) Stream
```

#### `StreamFromNullable`

Wraps a borrowed native Stream that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Stream.

```foundation
fn StreamFromNullable(pointer *void) Stream
```

#### `StreamFromOptional`

Wraps a native Stream that may be null.

SAFETY: the pointer must be null or a live Stream.

```foundation
fn StreamFromOptional(pointer *void, full bool) Option<Stream>
```

#### `StreamSpawn`

The stream closes when @func returns, with its error if it failed.

```foundation
fn StreamSpawn(scope IsScope, qos Qos, $func fn(Stream, Cancellable) bool) Stream
```

#### `StreamType`

Returns the registered type of Stream.

```foundation
fn StreamType() usize
```

#### `StringFilterFrom`

Wraps a native StringFilter, taking its reference when full.

SAFETY: the pointer must be a live StringFilter instance.

```foundation
fn StringFilterFrom(pointer *void, full bool) StringFilter
```

#### `StringFilterFromNullable`

Wraps a borrowed native StringFilter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live StringFilter.

```foundation
fn StringFilterFromNullable(pointer *void) StringFilter
```

#### `StringFilterFromOptional`

Wraps a native StringFilter that may be null.

SAFETY: the pointer must be null or a live StringFilter.

```foundation
fn StringFilterFromOptional(pointer *void, full bool) Option<StringFilter>
```

#### `StringFilterMatchModeFrom`

Returns the StringFilterMatchMode for a native value.

```foundation
fn StringFilterMatchModeFrom(value i32) StringFilterMatchMode
```

#### `StringFilterMatchModeValue`

Returns the native value of a StringFilterMatchMode.

```foundation
fn StringFilterMatchModeValue(value StringFilterMatchMode) i32
```

#### `StringFilterType`

Returns the registered type of StringFilter.

```foundation
fn StringFilterType() usize
```

#### `StringListFrom`

Wraps a native StringList, taking its reference when full.

SAFETY: the pointer must be a live StringList instance.

```foundation
fn StringListFrom(pointer *void, full bool) StringList
```

#### `StringListFromNullable`

Wraps a borrowed native StringList that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live StringList.

```foundation
fn StringListFromNullable(pointer *void) StringList
```

#### `StringListFromOptional`

Wraps a native StringList that may be null.

SAFETY: the pointer must be null or a live StringList.

```foundation
fn StringListFromOptional(pointer *void, full bool) Option<StringList>
```

#### `StringListType`

Returns the registered type of StringList.

```foundation
fn StringListType() usize
```

#### `StringObjectFrom`

Wraps a native StringObject, taking its reference when full.

SAFETY: the pointer must be a live StringObject instance.

```foundation
fn StringObjectFrom(pointer *void, full bool) StringObject
```

#### `StringObjectFromNullable`

Wraps a borrowed native StringObject that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live StringObject.

```foundation
fn StringObjectFromNullable(pointer *void) StringObject
```

#### `StringObjectFromOptional`

Wraps a native StringObject that may be null.

SAFETY: the pointer must be null or a live StringObject.

```foundation
fn StringObjectFromOptional(pointer *void, full bool) Option<StringObject>
```

#### `StringObjectType`

Returns the registered type of StringObject.

```foundation
fn StringObjectType() usize
```

#### `StringSorterFrom`

Wraps a native StringSorter, taking its reference when full.

SAFETY: the pointer must be a live StringSorter instance.

```foundation
fn StringSorterFrom(pointer *void, full bool) StringSorter
```

#### `StringSorterFromNullable`

Wraps a borrowed native StringSorter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live StringSorter.

```foundation
fn StringSorterFromNullable(pointer *void) StringSorter
```

#### `StringSorterFromOptional`

Wraps a native StringSorter that may be null.

SAFETY: the pointer must be null or a live StringSorter.

```foundation
fn StringSorterFromOptional(pointer *void, full bool) Option<StringSorter>
```

#### `StringSorterType`

Returns the registered type of StringSorter.

```foundation
fn StringSorterType() usize
```

#### `StyleContextAddProviderForDisplay`

Adds a global style provider to @display, which will be used in style
construction for all `SitStyleContexts` under @display.

```foundation
fn StyleContextAddProviderForDisplay(displayValue IsDisplay, provider IsStyleProvider, priority u32) void
```

#### `StyleContextFrom`

Wraps a native StyleContext, taking its reference when full.

SAFETY: the pointer must be a live StyleContext instance.

```foundation
fn StyleContextFrom(pointer *void, full bool) StyleContext
```

#### `StyleContextFromNullable`

Wraps a borrowed native StyleContext that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live StyleContext.

```foundation
fn StyleContextFromNullable(pointer *void) StyleContext
```

#### `StyleContextFromOptional`

Wraps a native StyleContext that may be null.

SAFETY: the pointer must be null or a live StyleContext.

```foundation
fn StyleContextFromOptional(pointer *void, full bool) Option<StyleContext>
```

#### `StyleContextPrintFlagsNone`

The None flag of StyleContextPrintFlags.

```foundation
fn StyleContextPrintFlagsNone() u32
```

#### `StyleContextPrintFlagsRecurse`

The Recurse flag of StyleContextPrintFlags.

```foundation
fn StyleContextPrintFlagsRecurse() u32
```

#### `StyleContextPrintFlagsShowChange`

The ShowChange flag of StyleContextPrintFlags.

```foundation
fn StyleContextPrintFlagsShowChange() u32
```

#### `StyleContextPrintFlagsShowStyle`

The ShowStyle flag of StyleContextPrintFlags.

```foundation
fn StyleContextPrintFlagsShowStyle() u32
```

#### `StyleContextRemoveProviderForDisplay`

Removes @provider from the global style providers list in @display.

```foundation
fn StyleContextRemoveProviderForDisplay(displayValue IsDisplay, provider IsStyleProvider) void
```

#### `StyleContextType`

Returns the registered type of StyleContext.

```foundation
fn StyleContextType() usize
```

#### `StyleProviderFrom`

Wraps a native StyleProvider, taking its reference when full.

SAFETY: the pointer must be a live StyleProvider instance.

```foundation
fn StyleProviderFrom(pointer *void, full bool) StyleProvider
```

#### `StyleProviderFromNullable`

Wraps a borrowed native StyleProvider that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live StyleProvider.

```foundation
fn StyleProviderFromNullable(pointer *void) StyleProvider
```

#### `StyleProviderFromOptional`

Wraps a native StyleProvider that may be null.

SAFETY: the pointer must be null or a live StyleProvider.

```foundation
fn StyleProviderFromOptional(pointer *void, full bool) Option<StyleProvider>
```

#### `StyleProviderType`

Returns the registered type of StyleProvider.

```foundation
fn StyleProviderType() usize
```

#### `SwitchFrom`

Wraps a native Switch, taking its reference when full.

SAFETY: the pointer must be a live Switch instance.

```foundation
fn SwitchFrom(pointer *void, full bool) Switch
```

#### `SwitchFromNullable`

Wraps a borrowed native Switch that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Switch.

```foundation
fn SwitchFromNullable(pointer *void) Switch
```

#### `SwitchFromOptional`

Wraps a native Switch that may be null.

SAFETY: the pointer must be null or a live Switch.

```foundation
fn SwitchFromOptional(pointer *void, full bool) Option<Switch>
```

#### `SwitchType`

Returns the registered type of Switch.

```foundation
fn SwitchType() usize
```

#### `SystemSettingFrom`

Returns the SystemSetting for a native value.

```foundation
fn SystemSettingFrom(value i32) SystemSetting
```

#### `SystemSettingValue`

Returns the native value of a SystemSetting.

```foundation
fn SystemSettingValue(value SystemSetting) i32
```

#### `TestAccessibleAssertionMessageRole`

Prints an assertion message for sit_test_accessible_assert_role().

```foundation
fn TestAccessibleAssertionMessageRole(domain String, file String, line i32, func String, expr String, accessible IsAccessible, expectedRole AccessibleRole, actualRole AccessibleRole) void
```

#### `TestAccessibleHasProperty`

Checks whether the `SitAccessible` has @property set.

```foundation
fn TestAccessibleHasProperty(accessible IsAccessible, property AccessibleProperty) bool
```

#### `TestAccessibleHasRelation`

Checks whether the `SitAccessible` has @relation set.

```foundation
fn TestAccessibleHasRelation(accessible IsAccessible, relation AccessibleRelation) bool
```

#### `TestAccessibleHasRole`

Checks whether the `SitAccessible:accessible-role` of the accessible is
@role.

```foundation
fn TestAccessibleHasRole(accessible IsAccessible, role AccessibleRole) bool
```

#### `TestAccessibleHasState`

Checks whether the `SitAccessible` has @state set.

```foundation
fn TestAccessibleHasState(accessible IsAccessible, state AccessibleState) bool
```

#### `TestRegisterAllTypes`

Force registration of all core SIT object types.

```foundation
fn TestRegisterAllTypes() void
```

#### `TestWidgetWaitForDraw`

Enters the main loop and waits for @widget to be “drawn”.

```foundation
fn TestWidgetWaitForDraw(widget IsWidget) void
```

#### `TextAttributesPointer`

Returns the native attribute list of a text field, null when unset, to
tell whether the field still shows a list set earlier.

```foundation
fn TextAttributesPointer(text IsText) *void
```

#### `TextBufferApplyTag`

Applies a tag between two positions.

```foundation
fn TextBufferApplyTag(buffer IsTextBuffer, tag IsTextTag, start TextIter, end TextIter) void
```

#### `TextBufferApplyTagByName`

Applies the tag with a name between two positions.

```foundation
fn TextBufferApplyTagByName(buffer IsTextBuffer, name String, start TextIter, end TextIter) void
```

#### `TextBufferConnectApplyTagAfter`

Calls a handler after a tag is applied, with the tag and the range.

```foundation
fn TextBufferConnectApplyTagAfter(buffer IsTextBuffer, $handler fn(TextTag, TextIter, TextIter) void) u64
```

#### `TextBufferConnectDeleteRange`

Calls a handler before a range is deleted, with its two ends.

```foundation
fn TextBufferConnectDeleteRange(buffer IsTextBuffer, $handler fn(TextIter, TextIter) void) u64
```

#### `TextBufferConnectInsertText`

Calls a handler before text is inserted, with the position and the text.

```foundation
fn TextBufferConnectInsertText(buffer IsTextBuffer, $handler fn(TextIter, String) void) u64
```

#### `TextBufferConnectRemoveTagAfter`

Calls a handler after a tag is removed, with the tag and the range.

```foundation
fn TextBufferConnectRemoveTagAfter(buffer IsTextBuffer, $handler fn(TextTag, TextIter, TextIter) void) u64
```

#### `TextBufferCreateMark`

Adds an anonymous mark at a position; left gravity keeps it before text
inserted there.

```foundation
fn TextBufferCreateMark(buffer IsTextBuffer, at TextIter, leftGravity bool) TextMark
```

#### `TextBufferDeleteRange`

Deletes the text between two positions.

```foundation
fn TextBufferDeleteRange(buffer IsTextBuffer, start TextIter, end TextIter) void
```

#### `TextBufferEndIter`

Returns the position at the end of a buffer.

```foundation
fn TextBufferEndIter(buffer IsTextBuffer) TextIter
```

#### `TextBufferFrom`

Wraps a native TextBuffer, taking its reference when full.

SAFETY: the pointer must be a live TextBuffer instance.

```foundation
fn TextBufferFrom(pointer *void, full bool) TextBuffer
```

#### `TextBufferFromNullable`

Wraps a borrowed native TextBuffer that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TextBuffer.

```foundation
fn TextBufferFromNullable(pointer *void) TextBuffer
```

#### `TextBufferFromOptional`

Wraps a native TextBuffer that may be null.

SAFETY: the pointer must be null or a live TextBuffer.

```foundation
fn TextBufferFromOptional(pointer *void, full bool) Option<TextBuffer>
```

#### `TextBufferInsertAt`

Inserts text at a position.

```foundation
fn TextBufferInsertAt(buffer IsTextBuffer, at TextIter, value String) void
```

#### `TextBufferIterAtLine`

Returns the start of a line, or nothing past the last line.

```foundation
fn TextBufferIterAtLine(buffer IsTextBuffer, line i32) Option<TextIter>
```

#### `TextBufferIterAtLineOffset`

Returns a character of a line, or nothing when the line or the
character is past the end.

```foundation
fn TextBufferIterAtLineOffset(buffer IsTextBuffer, line i32, offset i32) Option<TextIter>
```

#### `TextBufferIterAtMark`

Returns the position of a mark in a buffer.

```foundation
fn TextBufferIterAtMark(buffer IsTextBuffer, mark IsTextMark) TextIter
```

#### `TextBufferIterAtOffset`

Returns the position of a character offset in a buffer.

```foundation
fn TextBufferIterAtOffset(buffer IsTextBuffer, offset i32) TextIter
```

#### `TextBufferMoveMark`

Moves a mark to a position.

```foundation
fn TextBufferMoveMark(buffer IsTextBuffer, mark IsTextMark, at TextIter) void
```

#### `TextBufferNotifyFlagsAfterDelete`

The AfterDelete flag of TextBufferNotifyFlags.

```foundation
fn TextBufferNotifyFlagsAfterDelete() u32
```

#### `TextBufferNotifyFlagsAfterInsert`

The AfterInsert flag of TextBufferNotifyFlags.

```foundation
fn TextBufferNotifyFlagsAfterInsert() u32
```

#### `TextBufferNotifyFlagsBeforeDelete`

The BeforeDelete flag of TextBufferNotifyFlags.

```foundation
fn TextBufferNotifyFlagsBeforeDelete() u32
```

#### `TextBufferNotifyFlagsBeforeInsert`

The BeforeInsert flag of TextBufferNotifyFlags.

```foundation
fn TextBufferNotifyFlagsBeforeInsert() u32
```

#### `TextBufferPlaceCursor`

Moves the cursor and the selection bound to one position.

```foundation
fn TextBufferPlaceCursor(buffer IsTextBuffer, at TextIter) void
```

#### `TextBufferRangeText`

Returns the text between two positions of a buffer.

```foundation
fn TextBufferRangeText(buffer IsTextBuffer, start TextIter, end TextIter, hidden bool) String
```

#### `TextBufferRemoveAllTags`

Removes every tag between two positions.

```foundation
fn TextBufferRemoveAllTags(buffer IsTextBuffer, start TextIter, end TextIter) void
```

#### `TextBufferRemoveTag`

Removes a tag between two positions.

```foundation
fn TextBufferRemoveTag(buffer IsTextBuffer, tag IsTextTag, start TextIter, end TextIter) void
```

#### `TextBufferSelectRange`

Selects the text between two positions.

```foundation
fn TextBufferSelectRange(buffer IsTextBuffer, insert TextIter, bound TextIter) void
```

#### `TextBufferStartIter`

Returns the position at the start of a buffer.

```foundation
fn TextBufferStartIter(buffer IsTextBuffer) TextIter
```

#### `TextBufferText`

Returns the whole text of a buffer.

```foundation
fn TextBufferText(buffer IsTextBuffer) String
```

#### `TextBufferType`

Returns the registered type of TextBuffer.

```foundation
fn TextBufferType() usize
```

#### `TextChildAnchorFrom`

Wraps a native TextChildAnchor, taking its reference when full.

SAFETY: the pointer must be a live TextChildAnchor instance.

```foundation
fn TextChildAnchorFrom(pointer *void, full bool) TextChildAnchor
```

#### `TextChildAnchorFromNullable`

Wraps a borrowed native TextChildAnchor that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TextChildAnchor.

```foundation
fn TextChildAnchorFromNullable(pointer *void) TextChildAnchor
```

#### `TextChildAnchorFromOptional`

Wraps a native TextChildAnchor that may be null.

SAFETY: the pointer must be null or a live TextChildAnchor.

```foundation
fn TextChildAnchorFromOptional(pointer *void, full bool) Option<TextChildAnchor>
```

#### `TextChildAnchorType`

Returns the registered type of TextChildAnchor.

```foundation
fn TextChildAnchorType() usize
```

#### `TextClearAttributes`

Clears the attributes of a text field.

```foundation
fn TextClearAttributes(text IsText) void
```

#### `TextDirectionFrom`

Returns the TextDirection for a native value.

```foundation
fn TextDirectionFrom(value i32) TextDirection
```

#### `TextDirectionValue`

Returns the native value of a TextDirection.

```foundation
fn TextDirectionValue(value TextDirection) i32
```

#### `TextExtendSelectionFrom`

Returns the TextExtendSelection for a native value.

```foundation
fn TextExtendSelectionFrom(value i32) TextExtendSelection
```

#### `TextExtendSelectionValue`

Returns the native value of a TextExtendSelection.

```foundation
fn TextExtendSelectionValue(value TextExtendSelection) i32
```

#### `TextFrom`

Wraps a native Text, taking its reference when full.

SAFETY: the pointer must be a live Text instance.

```foundation
fn TextFrom(pointer *void, full bool) Text
```

#### `TextFromNullable`

Wraps a borrowed native Text that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Text.

```foundation
fn TextFromNullable(pointer *void) Text
```

#### `TextFromOptional`

Wraps a native Text that may be null.

SAFETY: the pointer must be null or a live Text.

```foundation
fn TextFromOptional(pointer *void, full bool) Option<Text>
```

#### `TextIterBackwardChar`

Moves one character back.

```foundation
fn TextIterBackwardChar(iter TextIter) TextIterStep
```

#### `TextIterBackwardWordStart`

Moves to the previous start of a word.

```foundation
fn TextIterBackwardWordStart(iter TextIter) TextIterStep
```

#### `TextIterChar`

Returns the character at a position, or 0 at the end of the buffer.

```foundation
fn TextIterChar(iter TextIter) u32
```

#### `TextIterCompare`

Orders two positions of one buffer: negative, zero or positive.

```foundation
fn TextIterCompare(first TextIter, second TextIter) i32
```

#### `TextIterEndsLine`

Tells whether a position is before the line break of its line.

```foundation
fn TextIterEndsLine(iter TextIter) bool
```

#### `TextIterEndsWord`

Tells whether a word ends at a position.

```foundation
fn TextIterEndsWord(iter TextIter) bool
```

#### `TextIterEqual`

Tells whether two positions are the same.

```foundation
fn TextIterEqual(first TextIter, second TextIter) bool
```

#### `TextIterForwardChar`

Moves one character forward.

```foundation
fn TextIterForwardChar(iter TextIter) TextIterStep
```

#### `TextIterForwardLine`

Moves to the start of the next line; not done on the last line, which
moves to the end.

```foundation
fn TextIterForwardLine(iter TextIter) TextIterStep
```

#### `TextIterForwardToAnyTagToggle`

Returns the next position where any tag starts or ends.

```foundation
fn TextIterForwardToAnyTagToggle(iter TextIter) Option<TextIter>
```

#### `TextIterForwardToLineEnd`

Moves to the line break of the line; not done when already there.

```foundation
fn TextIterForwardToLineEnd(iter TextIter) TextIterStep
```

#### `TextIterForwardToTagToggle`

Returns the next position where a tag starts or ends.

```foundation
fn TextIterForwardToTagToggle(iter TextIter, tag IsTextTag) Option<TextIter>
```

#### `TextIterForwardWordEnd`

Moves to the next end of a word.

```foundation
fn TextIterForwardWordEnd(iter TextIter) TextIterStep
```

#### `TextIterInRange`

Tells whether a position lies in a range, its start included and its
end excluded.

```foundation
fn TextIterInRange(iter TextIter, start TextIter, end TextIter) bool
```

#### `TextIterInsideWord`

Tells whether a position is inside a word.

```foundation
fn TextIterInsideWord(iter TextIter) bool
```

#### `TextIterLine`

Returns the line of a position, counted from 0.

```foundation
fn TextIterLine(iter TextIter) i32
```

#### `TextIterLineOffset`

Returns the character offset of a position inside its line.

```foundation
fn TextIterLineOffset(iter TextIter) i32
```

#### `TextIterOffset`

Returns the character offset of a position.

```foundation
fn TextIterOffset(iter TextIter) i32
```

#### `TextIterStartsAnyTag`

Tells whether any tag starts at a position.

```foundation
fn TextIterStartsAnyTag(iter TextIter) bool
```

#### `TextIterStartsLine`

Tells whether a position is the start of a line.

```foundation
fn TextIterStartsLine(iter TextIter) bool
```

#### `TextIterStartsTag`

Tells whether a tag starts at a position.

```foundation
fn TextIterStartsTag(iter TextIter, tag IsTextTag) bool
```

#### `TextIterStartsWord`

Tells whether a word starts at a position.

```foundation
fn TextIterStartsWord(iter TextIter) bool
```

#### `TextIterTagLanguage`

Returns the language of the highest priority tag at a position that
sets one, or an empty text when no tag does.

```foundation
fn TextIterTagLanguage(iter TextIter) String
```

#### `TextMarkFrom`

Wraps a native TextMark, taking its reference when full.

SAFETY: the pointer must be a live TextMark instance.

```foundation
fn TextMarkFrom(pointer *void, full bool) TextMark
```

#### `TextMarkFromNullable`

Wraps a borrowed native TextMark that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TextMark.

```foundation
fn TextMarkFromNullable(pointer *void) TextMark
```

#### `TextMarkFromOptional`

Wraps a native TextMark that may be null.

SAFETY: the pointer must be null or a live TextMark.

```foundation
fn TextMarkFromOptional(pointer *void, full bool) Option<TextMark>
```

#### `TextMarkType`

Returns the registered type of TextMark.

```foundation
fn TextMarkType() usize
```

#### `TextSearchFlagsCaseInsensitive`

The CaseInsensitive flag of TextSearchFlags.

```foundation
fn TextSearchFlagsCaseInsensitive() u32
```

#### `TextSearchFlagsTextOnly`

The TextOnly flag of TextSearchFlags.

```foundation
fn TextSearchFlagsTextOnly() u32
```

#### `TextSearchFlagsVisibleOnly`

The VisibleOnly flag of TextSearchFlags.

```foundation
fn TextSearchFlagsVisibleOnly() u32
```

#### `TextSetAttributes`

Sets the attributes a text field draws over its content.

```foundation
fn TextSetAttributes(text IsText, attributes AttrList) void
```

#### `TextTagFrom`

Wraps a native TextTag, taking its reference when full.

SAFETY: the pointer must be a live TextTag instance.

```foundation
fn TextTagFrom(pointer *void, full bool) TextTag
```

#### `TextTagFromNullable`

Wraps a borrowed native TextTag that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TextTag.

```foundation
fn TextTagFromNullable(pointer *void) TextTag
```

#### `TextTagFromOptional`

Wraps a native TextTag that may be null.

SAFETY: the pointer must be null or a live TextTag.

```foundation
fn TextTagFromOptional(pointer *void, full bool) Option<TextTag>
```

#### `TextTagTableFrom`

Wraps a native TextTagTable, taking its reference when full.

SAFETY: the pointer must be a live TextTagTable instance.

```foundation
fn TextTagTableFrom(pointer *void, full bool) TextTagTable
```

#### `TextTagTableFromNullable`

Wraps a borrowed native TextTagTable that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TextTagTable.

```foundation
fn TextTagTableFromNullable(pointer *void) TextTagTable
```

#### `TextTagTableFromOptional`

Wraps a native TextTagTable that may be null.

SAFETY: the pointer must be null or a live TextTagTable.

```foundation
fn TextTagTableFromOptional(pointer *void, full bool) Option<TextTagTable>
```

#### `TextTagTableType`

Returns the registered type of TextTagTable.

```foundation
fn TextTagTableType() usize
```

#### `TextTagType`

Returns the registered type of TextTag.

```foundation
fn TextTagType() usize
```

#### `TextType`

Returns the registered type of Text.

```foundation
fn TextType() usize
```

#### `TextTypeId`

Returns the GType of SitText.

```foundation
fn TextTypeId() usize
```

#### `TextViewFrom`

Wraps a native TextView, taking its reference when full.

SAFETY: the pointer must be a live TextView instance.

```foundation
fn TextViewFrom(pointer *void, full bool) TextView
```

#### `TextViewFromNullable`

Wraps a borrowed native TextView that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TextView.

```foundation
fn TextViewFromNullable(pointer *void) TextView
```

#### `TextViewFromOptional`

Wraps a native TextView that may be null.

SAFETY: the pointer must be null or a live TextView.

```foundation
fn TextViewFromOptional(pointer *void, full bool) Option<TextView>
```

#### `TextViewIterAtLocation`

Returns the position under a point in buffer coordinates, or nothing
when the point is past the text.

```foundation
fn TextViewIterAtLocation(textView IsTextView, x i32, y i32) Option<TextIter>
```

#### `TextViewIterLocation`

Returns the rectangle of the character at a position, in buffer
coordinates; at the end of a line it is as wide as the cursor.

```foundation
fn TextViewIterLocation(textView IsTextView, iter TextIter) Rectangle
```

#### `TextViewLayerFrom`

Returns the TextViewLayer for a native value.

```foundation
fn TextViewLayerFrom(value i32) TextViewLayer
```

#### `TextViewLayerValue`

Returns the native value of a TextViewLayer.

```foundation
fn TextViewLayerValue(value TextViewLayer) i32
```

#### `TextViewLineAtY`

Returns the line at a height in buffer coordinates.

```foundation
fn TextViewLineAtY(textView IsTextView, y i32) TextLineAt
```

#### `TextViewLineYrange`

Returns where the line of a position lies, in buffer coordinates.

```foundation
fn TextViewLineYrange(textView IsTextView, iter TextIter) TextLineSpan
```

#### `TextViewSetTabWidth`

Puts tab stops every so many spaces, in the font of a text view.

```foundation
fn TextViewSetTabWidth(textView IsTextView, chars i32) void
```

#### `TextViewType`

Returns the registered type of TextView.

```foundation
fn TextViewType() usize
```

#### `TextViewTypeId`

Returns the GType of SitTextView.

```foundation
fn TextViewTypeId() usize
```

#### `TextWindowTypeFrom`

Returns the TextWindowType for a native value.

```foundation
fn TextWindowTypeFrom(value i32) TextWindowType
```

#### `TextWindowTypeValue`

Returns the native value of a TextWindowType.

```foundation
fn TextWindowTypeValue(value TextWindowType) i32
```

#### `ToggleButtonFrom`

Wraps a native ToggleButton, taking its reference when full.

SAFETY: the pointer must be a live ToggleButton instance.

```foundation
fn ToggleButtonFrom(pointer *void, full bool) ToggleButton
```

#### `ToggleButtonFromNullable`

Wraps a borrowed native ToggleButton that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ToggleButton.

```foundation
fn ToggleButtonFromNullable(pointer *void) ToggleButton
```

#### `ToggleButtonFromOptional`

Wraps a native ToggleButton that may be null.

SAFETY: the pointer must be null or a live ToggleButton.

```foundation
fn ToggleButtonFromOptional(pointer *void, full bool) Option<ToggleButton>
```

#### `ToggleButtonType`

Returns the registered type of ToggleButton.

```foundation
fn ToggleButtonType() usize
```

#### `TooltipFrom`

Wraps a native Tooltip, taking its reference when full.

SAFETY: the pointer must be a live Tooltip instance.

```foundation
fn TooltipFrom(pointer *void, full bool) Tooltip
```

#### `TooltipFromNullable`

Wraps a borrowed native Tooltip that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Tooltip.

```foundation
fn TooltipFromNullable(pointer *void) Tooltip
```

#### `TooltipFromOptional`

Wraps a native Tooltip that may be null.

SAFETY: the pointer must be null or a live Tooltip.

```foundation
fn TooltipFromOptional(pointer *void, full bool) Option<Tooltip>
```

#### `TooltipType`

Returns the registered type of Tooltip.

```foundation
fn TooltipType() usize
```

#### `TransformScale`

Scales a SIT transform, consuming it, and returns the new one.

SAFETY: transform must be a SitTransform or null; it is consumed.

```foundation
fn TransformScale(transform *void, x f32, y f32) *void
```

#### `TransformTranslate`

Moves a SIT transform by a point of two floats, consuming it.

SAFETY: transform is a SitTransform or null; point holds two floats.

```foundation
fn TransformTranslate(transform *void, point *const f32) *void
```

#### `TransformUnref`

Releases a SIT transform; null is ignored.

SAFETY: transform must be a SitTransform the caller owns, or null.

```foundation
fn TransformUnref(transform *void) void
```

#### `TreeExpanderFrom`

Wraps a native TreeExpander, taking its reference when full.

SAFETY: the pointer must be a live TreeExpander instance.

```foundation
fn TreeExpanderFrom(pointer *void, full bool) TreeExpander
```

#### `TreeExpanderFromNullable`

Wraps a borrowed native TreeExpander that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TreeExpander.

```foundation
fn TreeExpanderFromNullable(pointer *void) TreeExpander
```

#### `TreeExpanderFromOptional`

Wraps a native TreeExpander that may be null.

SAFETY: the pointer must be null or a live TreeExpander.

```foundation
fn TreeExpanderFromOptional(pointer *void, full bool) Option<TreeExpander>
```

#### `TreeExpanderType`

Returns the registered type of TreeExpander.

```foundation
fn TreeExpanderType() usize
```

#### `TreeListModelFrom`

Wraps a native TreeListModel, taking its reference when full.

SAFETY: the pointer must be a live TreeListModel instance.

```foundation
fn TreeListModelFrom(pointer *void, full bool) TreeListModel
```

#### `TreeListModelFromNullable`

Wraps a borrowed native TreeListModel that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TreeListModel.

```foundation
fn TreeListModelFromNullable(pointer *void) TreeListModel
```

#### `TreeListModelFromOptional`

Wraps a native TreeListModel that may be null.

SAFETY: the pointer must be null or a live TreeListModel.

```foundation
fn TreeListModelFromOptional(pointer *void, full bool) Option<TreeListModel>
```

#### `TreeListModelType`

Returns the registered type of TreeListModel.

```foundation
fn TreeListModelType() usize
```

#### `TreeListRowFrom`

Wraps a native TreeListRow, taking its reference when full.

SAFETY: the pointer must be a live TreeListRow instance.

```foundation
fn TreeListRowFrom(pointer *void, full bool) TreeListRow
```

#### `TreeListRowFromNullable`

Wraps a borrowed native TreeListRow that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TreeListRow.

```foundation
fn TreeListRowFromNullable(pointer *void) TreeListRow
```

#### `TreeListRowFromOptional`

Wraps a native TreeListRow that may be null.

SAFETY: the pointer must be null or a live TreeListRow.

```foundation
fn TreeListRowFromOptional(pointer *void, full bool) Option<TreeListRow>
```

#### `TreeListRowSorterFrom`

Wraps a native TreeListRowSorter, taking its reference when full.

SAFETY: the pointer must be a live TreeListRowSorter instance.

```foundation
fn TreeListRowSorterFrom(pointer *void, full bool) TreeListRowSorter
```

#### `TreeListRowSorterFromNullable`

Wraps a borrowed native TreeListRowSorter that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TreeListRowSorter.

```foundation
fn TreeListRowSorterFromNullable(pointer *void) TreeListRowSorter
```

#### `TreeListRowSorterFromOptional`

Wraps a native TreeListRowSorter that may be null.

SAFETY: the pointer must be null or a live TreeListRowSorter.

```foundation
fn TreeListRowSorterFromOptional(pointer *void, full bool) Option<TreeListRowSorter>
```

#### `TreeListRowSorterType`

Returns the registered type of TreeListRowSorter.

```foundation
fn TreeListRowSorterType() usize
```

#### `TreeListRowType`

Returns the registered type of TreeListRow.

```foundation
fn TreeListRowType() usize
```

#### `TryExpressionFrom`

Wraps a native TryExpression, taking its reference when full.

SAFETY: the pointer must be a live TryExpression instance.

```foundation
fn TryExpressionFrom(pointer *void, full bool) TryExpression
```

#### `TryExpressionFromNullable`

Wraps a borrowed native TryExpression that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TryExpression.

```foundation
fn TryExpressionFromNullable(pointer *void) TryExpression
```

#### `TryExpressionFromOptional`

Wraps a native TryExpression that may be null.

SAFETY: the pointer must be null or a live TryExpression.

```foundation
fn TryExpressionFromOptional(pointer *void, full bool) Option<TryExpression>
```

#### `TryExpressionType`

Returns the registered type of TryExpression.

```foundation
fn TryExpressionType() usize
```

#### `UnitFrom`

Returns the Unit for a native value.

```foundation
fn UnitFrom(value i32) Unit
```

#### `UnitValue`

Returns the native value of a Unit.

```foundation
fn UnitValue(value Unit) i32
```

#### `Unparent`

Removes a widget from its parent.

SAFETY: widget must be live and have a parent.

```foundation
fn Unparent(widget *void) void
```

#### `UpdateAccessibleText`

Sets a text property of an accessible, such as the label or the
description a screen reader announces.

```foundation
fn UpdateAccessibleText(accessible IsAccessible, property AccessibleProperty, value String) void
```

#### `UriLauncherFrom`

Wraps a native UriLauncher, taking its reference when full.

SAFETY: the pointer must be a live UriLauncher instance.

```foundation
fn UriLauncherFrom(pointer *void, full bool) UriLauncher
```

#### `UriLauncherFromNullable`

Wraps a borrowed native UriLauncher that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live UriLauncher.

```foundation
fn UriLauncherFromNullable(pointer *void) UriLauncher
```

#### `UriLauncherFromOptional`

Wraps a native UriLauncher that may be null.

SAFETY: the pointer must be null or a live UriLauncher.

```foundation
fn UriLauncherFromOptional(pointer *void, full bool) Option<UriLauncher>
```

#### `UriLauncherType`

Returns the registered type of UriLauncher.

```foundation
fn UriLauncherType() usize
```

#### `VideoFrom`

Wraps a native Video, taking its reference when full.

SAFETY: the pointer must be a live Video instance.

```foundation
fn VideoFrom(pointer *void, full bool) Video
```

#### `VideoFromNullable`

Wraps a borrowed native Video that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Video.

```foundation
fn VideoFromNullable(pointer *void) Video
```

#### `VideoFromOptional`

Wraps a native Video that may be null.

SAFETY: the pointer must be null or a live Video.

```foundation
fn VideoFromOptional(pointer *void, full bool) Option<Video>
```

#### `VideoType`

Returns the registered type of Video.

```foundation
fn VideoType() usize
```

#### `ViewportFrom`

Wraps a native Viewport, taking its reference when full.

SAFETY: the pointer must be a live Viewport instance.

```foundation
fn ViewportFrom(pointer *void, full bool) Viewport
```

#### `ViewportFromNullable`

Wraps a borrowed native Viewport that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Viewport.

```foundation
fn ViewportFromNullable(pointer *void) Viewport
```

#### `ViewportFromOptional`

Wraps a native Viewport that may be null.

SAFETY: the pointer must be null or a live Viewport.

```foundation
fn ViewportFromOptional(pointer *void, full bool) Option<Viewport>
```

#### `ViewportType`

Returns the registered type of Viewport.

```foundation
fn ViewportType() usize
```

#### `WidgetActivateAction`

Runs an action reachable from a widget, such as "clipboard.copy", with
no parameter; tells whether an action with that name was found.

```foundation
fn WidgetActivateAction(widget IsWidget, name String) bool
```

#### `WidgetColor`

Fills color, four floats, with the foreground colour of the widget.

SAFETY: widget must be live and color must hold four floats.

```foundation
fn WidgetColor(widget *void, color *f32) void
```

#### `WidgetComputePoint`

Translates a point from widget coordinates into target coordinates.

SAFETY: point and result must each hold two floats.

```foundation
fn WidgetComputePoint(widget IsWidget, target IsWidget, point *const f32, result *f32) bool
```

#### `WidgetCreatePangoLayout`

Makes a layout of a text in the font and direction of a widget.

```foundation
fn WidgetCreatePangoLayout(widget IsWidget, value String) own Layout
```

#### `WidgetFrameRate`

Returns the current frame rate while the widget has a frame clock.

```foundation
fn WidgetFrameRate(widget IsWidget) Option<f64>
```

#### `WidgetFrom`

Wraps a native Widget, taking its reference when full.

SAFETY: the pointer must be a live Widget instance.

```foundation
fn WidgetFrom(pointer *void, full bool) Widget
```

#### `WidgetFromNullable`

Wraps a borrowed native Widget that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Widget.

```foundation
fn WidgetFromNullable(pointer *void) Widget
```

#### `WidgetFromOptional`

Wraps a native Widget that may be null.

SAFETY: the pointer must be null or a live Widget.

```foundation
fn WidgetFromOptional(pointer *void, full bool) Option<Widget>
```

#### `WidgetGetDefaultDirection`

Obtains the default reading direction.

```foundation
fn WidgetGetDefaultDirection() TextDirection
```

#### `WidgetHeight`

Returns the allocated height of a widget.

SAFETY: widget must be live.

```foundation
fn WidgetHeight(widget *void) i32
```

#### `WidgetOrigin`

Returns the origin in target coordinates when the widgets share a hierarchy.

```foundation
fn WidgetOrigin(widget IsWidget, target IsWidget) Option<WidgetPoint>
```

#### `WidgetPaintableFrom`

Wraps a native WidgetPaintable, taking its reference when full.

SAFETY: the pointer must be a live WidgetPaintable instance.

```foundation
fn WidgetPaintableFrom(pointer *void, full bool) WidgetPaintable
```

#### `WidgetPaintableFromNullable`

Wraps a borrowed native WidgetPaintable that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live WidgetPaintable.

```foundation
fn WidgetPaintableFromNullable(pointer *void) WidgetPaintable
```

#### `WidgetPaintableFromOptional`

Wraps a native WidgetPaintable that may be null.

SAFETY: the pointer must be null or a live WidgetPaintable.

```foundation
fn WidgetPaintableFromOptional(pointer *void, full bool) Option<WidgetPaintable>
```

#### `WidgetPaintableType`

Returns the registered type of WidgetPaintable.

```foundation
fn WidgetPaintableType() usize
```

#### `WidgetSetDefaultDirection`

Sets the default reading direction for widgets.

```foundation
fn WidgetSetDefaultDirection(dir TextDirection) void
```

#### `WidgetTextLayout`

Creates a text layout with the widget's current font and rendering context.

```foundation
fn WidgetTextLayout(widget IsWidget, value String) Option<own Layout>
```

#### `WidgetType`

Returns the registered type of Widget.

```foundation
fn WidgetType() usize
```

#### `WidgetTypeId`

Returns the GType of SitWidget.

```foundation
fn WidgetTypeId() usize
```

#### `WidgetVisible`

Tells whether a widget is set visible.

SAFETY: widget must be live.

```foundation
fn WidgetVisible(widget *void) bool
```

#### `WidgetWidth`

Returns the allocated width of a widget.

SAFETY: widget must be live.

```foundation
fn WidgetWidth(widget *void) i32
```

#### `WindowControlsFrom`

Wraps a native WindowControls, taking its reference when full.

SAFETY: the pointer must be a live WindowControls instance.

```foundation
fn WindowControlsFrom(pointer *void, full bool) WindowControls
```

#### `WindowControlsFromNullable`

Wraps a borrowed native WindowControls that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live WindowControls.

```foundation
fn WindowControlsFromNullable(pointer *void) WindowControls
```

#### `WindowControlsFromOptional`

Wraps a native WindowControls that may be null.

SAFETY: the pointer must be null or a live WindowControls.

```foundation
fn WindowControlsFromOptional(pointer *void, full bool) Option<WindowControls>
```

#### `WindowControlsType`

Returns the registered type of WindowControls.

```foundation
fn WindowControlsType() usize
```

#### `WindowFocus`

Returns the widget that has the keyboard focus inside a window.

```foundation
fn WindowFocus(window IsWindow) Option<Widget>
```

#### `WindowFrom`

Wraps a native Window, taking its reference when full.

SAFETY: the pointer must be a live Window instance.

```foundation
fn WindowFrom(pointer *void, full bool) Window
```

#### `WindowFromNullable`

Wraps a borrowed native Window that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Window.

```foundation
fn WindowFromNullable(pointer *void) Window
```

#### `WindowFromOptional`

Wraps a native Window that may be null.

SAFETY: the pointer must be null or a live Window.

```foundation
fn WindowFromOptional(pointer *void, full bool) Option<Window>
```

#### `WindowGetDefaultIconName`

Returns the fallback icon name for windows.

```foundation
fn WindowGetDefaultIconName() String
```

#### `WindowGetToplevels`

Returns the list of all existing toplevel windows.

```foundation
fn WindowGetToplevels() ListModel
```

#### `WindowGravityFrom`

Returns the WindowGravity for a native value.

```foundation
fn WindowGravityFrom(value i32) WindowGravity
```

#### `WindowGravityValue`

Returns the native value of a WindowGravity.

```foundation
fn WindowGravityValue(value WindowGravity) i32
```

#### `WindowGroupFrom`

Wraps a native WindowGroup, taking its reference when full.

SAFETY: the pointer must be a live WindowGroup instance.

```foundation
fn WindowGroupFrom(pointer *void, full bool) WindowGroup
```

#### `WindowGroupFromNullable`

Wraps a borrowed native WindowGroup that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live WindowGroup.

```foundation
fn WindowGroupFromNullable(pointer *void) WindowGroup
```

#### `WindowGroupFromOptional`

Wraps a native WindowGroup that may be null.

SAFETY: the pointer must be null or a live WindowGroup.

```foundation
fn WindowGroupFromOptional(pointer *void, full bool) Option<WindowGroup>
```

#### `WindowGroupType`

Returns the registered type of WindowGroup.

```foundation
fn WindowGroupType() usize
```

#### `WindowHandleFrom`

Wraps a native WindowHandle, taking its reference when full.

SAFETY: the pointer must be a live WindowHandle instance.

```foundation
fn WindowHandleFrom(pointer *void, full bool) WindowHandle
```

#### `WindowHandleFromNullable`

Wraps a borrowed native WindowHandle that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live WindowHandle.

```foundation
fn WindowHandleFromNullable(pointer *void) WindowHandle
```

#### `WindowHandleFromOptional`

Wraps a native WindowHandle that may be null.

SAFETY: the pointer must be null or a live WindowHandle.

```foundation
fn WindowHandleFromOptional(pointer *void, full bool) Option<WindowHandle>
```

#### `WindowHandleType`

Returns the registered type of WindowHandle.

```foundation
fn WindowHandleType() usize
```

#### `WindowSetAutoStartupNotification`

Sets whether the window should request startup notification.

```foundation
fn WindowSetAutoStartupNotification(setting bool) void
```

#### `WindowSetDefaultIconName`

Sets an icon to be used as fallback.

```foundation
fn WindowSetDefaultIconName(name String) void
```

#### `WindowSetInteractiveDebugging`

Opens or closes the [interactive
debugger](running.html#interactive-debugging).

```foundation
fn WindowSetInteractiveDebugging(enable bool) void
```

#### `WindowType`

Returns the registered type of Window.

```foundation
fn WindowType() usize
```

#### `WindowTypeId`

Returns the GType of SitWindow.

```foundation
fn WindowTypeId() usize
```

#### `WrapModeFrom`

Returns the WrapMode for a native value.

```foundation
fn WrapModeFrom(value i32) WrapMode
```

#### `WrapModeValue`

Returns the native value of a WrapMode.

```foundation
fn WrapModeValue(value WrapMode) i32
```
