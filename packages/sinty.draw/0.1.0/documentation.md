# Foundation API Reference

## Package `sinty.draw`

### Types

#### `AutoLayout`

```foundation
struct AutoLayout
```

Implements: `Handle<AutoLayout>`.

##### Methods

###### `Breadth`

```foundation
fn Breadth(self, n AutoLayoutNode, horizontal bool) f64
```

###### `BuildTree`

```foundation
fn BuildTree(self, root AutoLayoutNode, visited Set<AutoLayoutNode>) void
```

###### `ById`

```foundation
fn ById(self) Map<String, AutoLayoutNode>
```

###### `Circle`

```foundation
fn Circle(self) void
```

###### `Clone`

```foundation
fn Clone(self) AutoLayout
```

###### `DepthSize`

```foundation
fn DepthSize(self, n AutoLayoutNode, horizontal bool) f64
```

###### `DfsCycles`

```foundation
fn DfsCycles(self, n AutoLayoutNode, stateValue Map<AutoLayoutNode, i32>, reversed Set<String>) void
```

###### `Force`

```foundation
fn Force(self) void
```

###### `Grid`

```foundation
fn Grid(self) void
```

###### `Hgap`

```foundation
fn Hgap(self) f64
```

###### `Hierarchical`

```foundation
fn Hierarchical(self, horizontal bool) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Measure`

```foundation
fn Measure(self, n AutoLayoutNode, horizontal bool) void
```

###### `Nodes`

```foundation
fn Nodes(self) List<AutoLayoutNode>
```

###### `Place`

```foundation
fn Place(self, n AutoLayoutNode, start f64, levelPos f64, horizontal bool) void
```

###### `RemoveOverlaps`

```foundation
fn RemoveOverlaps(self) void
```

###### `Reorder`

```foundation
fn Reorder(self, layer List<AutoLayoutNode>, adj Map<AutoLayoutNode, List<AutoLayoutNode>>) void
```

###### `Roots`

```foundation
fn Roots(self) List<AutoLayoutNode>
```

###### `Run`

```foundation
fn Run(self, page Page, selection List<Item>, kind LayoutKind) bool
```

###### `Same`

```foundation
fn Same(self, other AutoLayout) bool
```

###### `SetById`

```foundation
fn SetById(self, value Map<String, AutoLayoutNode>) void
```

###### `SetHgap`

```foundation
fn SetHgap(self, value f64) void
```

###### `SetNodes`

```foundation
fn SetNodes(self, value List<AutoLayoutNode>) void
```

###### `SetVgap`

```foundation
fn SetVgap(self, value f64) void
```

###### `Topo`

```foundation
fn Topo(self, outs Map<AutoLayoutNode, List<AutoLayoutNode>>, ins Map<AutoLayoutNode, List<AutoLayoutNode>>) List<AutoLayoutNode>
```

###### `Tree`

```foundation
fn Tree(self, horizontal bool) void
```

###### `Vgap`

```foundation
fn Vgap(self) f64
```

###### `WalkOrder`

```foundation
fn WalkOrder(self, n AutoLayoutNode, order List<AutoLayoutNode>, seen Set<AutoLayoutNode>) void
```

#### `AutoLayoutNode`

```foundation
struct AutoLayoutNode
```

Implements: `Handle<AutoLayoutNode>`.

##### Methods

###### `Children`

```foundation
fn Children(self) List<AutoLayoutNode>
```

###### `Clone`

```foundation
fn Clone(self) AutoLayoutNode
```

###### `H`

```foundation
fn H(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Index`

```foundation
fn Index(self) i32
```

###### `Ins`

```foundation
fn Ins(self) List<AutoLayoutNode>
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Layer`

```foundation
fn Layer(self) i32
```

###### `Order`

```foundation
fn Order(self) f64
```

###### `Outs`

```foundation
fn Outs(self) List<AutoLayoutNode>
```

###### `Same`

```foundation
fn Same(self, other AutoLayoutNode) bool
```

###### `SetChildren`

```foundation
fn SetChildren(self, value List<AutoLayoutNode>) void
```

###### `SetH`

```foundation
fn SetH(self, value f64) void
```

###### `SetIndex`

```foundation
fn SetIndex(self, value i32) void
```

###### `SetIns`

```foundation
fn SetIns(self, value List<AutoLayoutNode>) void
```

###### `SetLayer`

```foundation
fn SetLayer(self, value i32) void
```

###### `SetOrder`

```foundation
fn SetOrder(self, value f64) void
```

###### `SetOuts`

```foundation
fn SetOuts(self, value List<AutoLayoutNode>) void
```

###### `SetShape`

```foundation
fn SetShape(self, value Shape) void
```

###### `SetSubtree`

```foundation
fn SetSubtree(self, value f64) void
```

###### `SetW`

```foundation
fn SetW(self, value f64) void
```

###### `SetX`

```foundation
fn SetX(self, value f64) void
```

###### `SetY`

```foundation
fn SetY(self, value f64) void
```

###### `Shape`

```foundation
fn Shape(self) Shape
```

###### `Subtree`

```foundation
fn Subtree(self) f64
```

###### `W`

```foundation
fn W(self) f64
```

###### `X`

```foundation
fn X(self) f64
```

###### `Y`

```foundation
fn Y(self) f64
```

#### `BrushSettings`

```foundation
struct BrushSettings
```

Implements: `Handle<BrushSettings>`.

##### Methods

###### `AlphaAt`

```foundation
fn AlphaAt(self, pressure f64) f64
```

###### `Clone`

```foundation
fn Clone(self) BrushSettings
```

###### `Composite`

```foundation
fn Composite(self) CanvasOperator
```

###### `Copy`

```foundation
fn Copy(self) BrushSettings
```

###### `DabMode`

```foundation
fn DabMode(self) DabMode
```

###### `Flow`

```foundation
fn Flow(self) f64
```

###### `Gamma`

```foundation
fn Gamma(self) f64
```

###### `Hardness`

```foundation
fn Hardness(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Kind`

```foundation
fn Kind(self) BrushKind
```

###### `MinOpacity`

```foundation
fn MinOpacity(self) f64
```

###### `MinSize`

```foundation
fn MinSize(self) f64
```

###### `Opacity`

```foundation
fn Opacity(self) f64
```

###### `PressureOpacity`

```foundation
fn PressureOpacity(self) bool
```

###### `PressureSize`

```foundation
fn PressureSize(self) bool
```

###### `Same`

```foundation
fn Same(self, other BrushSettings) bool
```

###### `SetFlow`

```foundation
fn SetFlow(self, value f64) void
```

###### `SetGamma`

```foundation
fn SetGamma(self, value f64) void
```

###### `SetHardness`

```foundation
fn SetHardness(self, value f64) void
```

###### `SetKind`

```foundation
fn SetKind(self, value BrushKind) void
```

###### `SetMinOpacity`

```foundation
fn SetMinOpacity(self, value f64) void
```

###### `SetMinSize`

```foundation
fn SetMinSize(self, value f64) void
```

###### `SetOpacity`

```foundation
fn SetOpacity(self, value f64) void
```

###### `SetPressureOpacity`

```foundation
fn SetPressureOpacity(self, value bool) void
```

###### `SetPressureSize`

```foundation
fn SetPressureSize(self, value bool) void
```

###### `SetSize`

```foundation
fn SetSize(self, value f64) void
```

###### `SetSmoothing`

```foundation
fn SetSmoothing(self, value f64) void
```

###### `SetSpacing`

```foundation
fn SetSpacing(self, value f64) void
```

###### `Size`

```foundation
fn Size(self) f64
```

###### `SizeAt`

```foundation
fn SizeAt(self, pressure f64) f64
```

###### `Smoothing`

```foundation
fn Smoothing(self) f64
```

###### `Spacing`

```foundation
fn Spacing(self) f64
```

###### `StepAt`

```foundation
fn StepAt(self, pressure f64) f64
```

#### `Callback`

```foundation
struct Callback
```

Implements: `Handle<Callback>`.

##### Methods

###### `Call`

```foundation
fn Call(self) void
```

###### `Clone`

```foundation
fn Clone(self) Callback
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Callback) bool
```

#### `Cell`

```foundation
struct Cell
```

Implements: `Handle<Cell>`.

##### Methods

###### `BaseName`

```foundation
fn BaseName(self) String
```

###### `Children`

```foundation
fn Children(self) List<Cell>
```

###### `Clone`

```foundation
fn Clone(self) Cell
```

###### `Connectable`

```foundation
fn Connectable(self) bool
```

###### `Consumed`

```foundation
fn Consumed(self) bool
```

###### `Edge`

```foundation
fn Edge(self) bool
```

###### `Fields`

```foundation
fn Fields(self) List<DataField>
```

###### `Flags`

```foundation
fn Flags(self) Set<String>
```

###### `Get`

```foundation
fn Get(self, key String) Option<String>
```

###### `H`

```foundation
fn H(self) f64
```

###### `HasSp`

```foundation
fn HasSp(self) bool
```

###### `HasTp`

```foundation
fn HasTp(self) bool
```

###### `HasX`

```foundation
fn HasX(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Link`

```foundation
fn Link(self) String
```

###### `Num`

```foundation
fn Num(self, key String, fallback f64) f64
```

###### `On`

```foundation
fn On(self, key String) bool
```

###### `Parent`

```foundation
fn Parent(self) String
```

###### `Points`

```foundation
fn Points(self) List<Point>
```

###### `Relative`

```foundation
fn Relative(self) bool
```

###### `Same`

```foundation
fn Same(self, other Cell) bool
```

###### `SetBaseName`

```foundation
fn SetBaseName(self, value String) void
```

###### `SetChildren`

```foundation
fn SetChildren(self, value List<Cell>) void
```

###### `SetConnectable`

```foundation
fn SetConnectable(self, value bool) void
```

###### `SetConsumed`

```foundation
fn SetConsumed(self, value bool) void
```

###### `SetEdge`

```foundation
fn SetEdge(self, value bool) void
```

###### `SetFields`

```foundation
fn SetFields(self, value List<DataField>) void
```

###### `SetFlags`

```foundation
fn SetFlags(self, value Set<String>) void
```

###### `SetH`

```foundation
fn SetH(self, value f64) void
```

###### `SetHasSp`

```foundation
fn SetHasSp(self, value bool) void
```

###### `SetHasTp`

```foundation
fn SetHasTp(self, value bool) void
```

###### `SetHasX`

```foundation
fn SetHasX(self, value bool) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetLink`

```foundation
fn SetLink(self, value String) void
```

###### `SetParent`

```foundation
fn SetParent(self, value String) void
```

###### `SetPoints`

```foundation
fn SetPoints(self, value List<Point>) void
```

###### `SetRelative`

```foundation
fn SetRelative(self, value bool) void
```

###### `SetSource`

```foundation
fn SetSource(self, value String) void
```

###### `SetSp`

```foundation
fn SetSp(self, value Point) void
```

###### `SetStyle`

```foundation
fn SetStyle(self, value Map<String, String>) void
```

###### `SetTarget`

```foundation
fn SetTarget(self, value String) void
```

###### `SetTp`

```foundation
fn SetTp(self, value Point) void
```

###### `SetValue`

```foundation
fn SetValue(self, value String) void
```

###### `SetVertex`

```foundation
fn SetVertex(self, value bool) void
```

###### `SetVisible`

```foundation
fn SetVisible(self, value bool) void
```

###### `SetW`

```foundation
fn SetW(self, value f64) void
```

###### `SetX`

```foundation
fn SetX(self, value f64) void
```

###### `SetY`

```foundation
fn SetY(self, value f64) void
```

###### `ShapeName`

```foundation
fn ShapeName(self) String
```

###### `Source`

```foundation
fn Source(self) String
```

###### `Sp`

```foundation
fn Sp(self) Point
```

###### `Style`

```foundation
fn Style(self) Map<String, String>
```

###### `Target`

```foundation
fn Target(self) String
```

###### `Tp`

```foundation
fn Tp(self) Point
```

###### `Value`

```foundation
fn Value(self) String
```

###### `Vertex`

```foundation
fn Vertex(self) bool
```

###### `Visible`

```foundation
fn Visible(self) bool
```

###### `W`

```foundation
fn W(self) f64
```

###### `X`

```foundation
fn X(self) f64
```

###### `Y`

```foundation
fn Y(self) f64
```

#### `CfbEntry`

```foundation
struct CfbEntry
```

Implements: `Handle<CfbEntry>`.

##### Methods

###### `Child`

```foundation
fn Child(self) u32
```

###### `Clone`

```foundation
fn Clone(self) CfbEntry
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Kind`

```foundation
fn Kind(self) i32
```

###### `Left`

```foundation
fn Left(self) u32
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Right`

```foundation
fn Right(self) u32
```

###### `Same`

```foundation
fn Same(self, other CfbEntry) bool
```

###### `SetChild`

```foundation
fn SetChild(self, value u32) void
```

###### `SetKind`

```foundation
fn SetKind(self, value i32) void
```

###### `SetLeft`

```foundation
fn SetLeft(self, value u32) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetRight`

```foundation
fn SetRight(self, value u32) void
```

###### `SetSize`

```foundation
fn SetSize(self, value u64) void
```

###### `SetStart`

```foundation
fn SetStart(self, value u32) void
```

###### `Size`

```foundation
fn Size(self) u64
```

###### `Start`

```foundation
fn Start(self) u32
```

#### `CloudService`

```foundation
struct CloudService
```

Implements: `Handle<CloudService>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) CloudService
```

###### `Glyph`

```foundation
fn Glyph(self) String
```

###### `Group`

```foundation
fn Group(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Key`

```foundation
fn Key(self) String
```

###### `Keywords`

```foundation
fn Keywords(self) String
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Same`

```foundation
fn Same(self, other CloudService) bool
```

###### `SetGlyph`

```foundation
fn SetGlyph(self, value String) void
```

###### `SetGroup`

```foundation
fn SetGroup(self, value String) void
```

###### `SetKey`

```foundation
fn SetKey(self, value String) void
```

###### `SetKeywords`

```foundation
fn SetKeywords(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

#### `ColorSampler`

```foundation
struct ColorSampler
```

Implements: `Handle<ColorSampler>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ColorSampler
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other ColorSampler) bool
```

#### `Comment`

```foundation
struct Comment
```

Implements: `Handle<Comment>`.

##### Methods

###### `Author`

```foundation
fn Author(self) String
```

###### `Clone`

```foundation
fn Clone(self) Comment
```

###### `Copy`

```foundation
fn Copy(self) Comment
```

###### `Find`

```foundation
fn Find(self, cid String) Comment
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `Initials`

```foundation
fn Initials(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `ItemId`

```foundation
fn ItemId(self) String
```

###### `Replies`

```foundation
fn Replies(self) List<Comment>
```

###### `Resolved`

```foundation
fn Resolved(self) bool
```

###### `Same`

```foundation
fn Same(self, other Comment) bool
```

###### `SetAuthor`

```foundation
fn SetAuthor(self, value String) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetInitials`

```foundation
fn SetInitials(self, value String) void
```

###### `SetItemId`

```foundation
fn SetItemId(self, value String) void
```

###### `SetReplies`

```foundation
fn SetReplies(self, value List<Comment>) void
```

###### `SetResolved`

```foundation
fn SetResolved(self, value bool) void
```

###### `SetText`

```foundation
fn SetText(self, value String) void
```

###### `SetTime`

```foundation
fn SetTime(self, value i64) void
```

###### `SetX`

```foundation
fn SetX(self, value f64) void
```

###### `SetY`

```foundation
fn SetY(self, value f64) void
```

###### `Text`

```foundation
fn Text(self) String
```

###### `Time`

```foundation
fn Time(self) i64
```

###### `X`

```foundation
fn X(self) f64
```

###### `Y`

```foundation
fn Y(self) f64
```

#### `CompoundFile`

```foundation
struct CompoundFile
```

Implements: `Handle<CompoundFile>`.

##### Methods

###### `Chain`

```foundation
fn Chain(self, start u32, size u64) Octets
```

###### `Clone`

```foundation
fn Clone(self) CompoundFile
```

###### `Cutoff`

```foundation
fn Cutoff(self) u32
```

###### `Data`

```foundation
fn Data(self) Octets
```

###### `Entries`

```foundation
fn Entries(self) List<CfbEntry>
```

###### `Fat`

```foundation
fn Fat(self) List<u32>
```

###### `Find`

```foundation
fn Find(self, name String) CfbEntry
```

###### `Has`

```foundation
fn Has(self, name String) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `MiniChain`

```foundation
fn MiniChain(self, start u32, size u64) Octets
```

###### `MiniSize`

```foundation
fn MiniSize(self) i32
```

###### `Minifat`

```foundation
fn Minifat(self) List<u32>
```

###### `Ministream`

```foundation
fn Ministream(self) Octets
```

###### `Read`

```foundation
fn Read(self, name String) Octets
```

###### `ReadEntry`

```foundation
fn ReadEntry(self, e CfbEntry) Octets
```

###### `Same`

```foundation
fn Same(self, other CompoundFile) bool
```

###### `SectorOffset`

```foundation
fn SectorOffset(self, s u32) i64
```

###### `SectorSize`

```foundation
fn SectorSize(self) i32
```

###### `SetCutoff`

```foundation
fn SetCutoff(self, value u32) void
```

###### `SetData`

```foundation
fn SetData(self, value Octets) void
```

###### `SetEntries`

```foundation
fn SetEntries(self, value List<CfbEntry>) void
```

###### `SetFat`

```foundation
fn SetFat(self, value List<u32>) void
```

###### `SetMiniSize`

```foundation
fn SetMiniSize(self, value i32) void
```

###### `SetMinifat`

```foundation
fn SetMinifat(self, value List<u32>) void
```

###### `SetMinistream`

```foundation
fn SetMinistream(self, value Octets) void
```

###### `SetSectorSize`

```foundation
fn SetSectorSize(self, value i32) void
```

###### `U16`

```foundation
fn U16(self, o i64) i32
```

###### `U32`

```foundation
fn U32(self, o i64) u32
```

#### `Connector`

```foundation
struct Connector
```

Implements: `Handle<Connector>`.

Fields:

- `Base Item`

##### Methods

###### `Bounds`

```foundation
fn Bounds(self) Rect
```

###### `Clone`

```foundation
fn Clone(self) Connector
```

###### `Dst`

```foundation
fn Dst(self) Endpoint
```

###### `Duplicate`

```foundation
fn Duplicate(self) Item
```

###### `Hit`

```foundation
fn Hit(self, px f64, py f64, tolerance f64) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Jumps`

```foundation
fn Jumps(self) bool
```

###### `LabelPoint`

```foundation
fn LabelPoint(self) Point
```

###### `LabelPos`

```foundation
fn LabelPos(self) f64
```

###### `MoveBy`

```foundation
fn MoveBy(self, dx f64, dy f64) void
```

###### `Path`

```foundation
fn Path(self) PathData
```

###### `Points`

```foundation
fn Points(self) List<Point>
```

###### `Route`

```foundation
fn Route(self) RouteKind
```

###### `Same`

```foundation
fn Same(self, other Connector) bool
```

###### `SetDst`

```foundation
fn SetDst(self, value Endpoint) void
```

###### `SetJumps`

```foundation
fn SetJumps(self, value bool) void
```

###### `SetLabelPos`

```foundation
fn SetLabelPos(self, value f64) void
```

###### `SetPoints`

```foundation
fn SetPoints(self, value List<Point>) void
```

###### `SetRoute`

```foundation
fn SetRoute(self, value RouteKind) void
```

###### `SetSrc`

```foundation
fn SetSrc(self, value Endpoint) void
```

###### `SetWaypoints`

```foundation
fn SetWaypoints(self, value List<Point>) void
```

###### `Src`

```foundation
fn Src(self) Endpoint
```

###### `Waypoints`

```foundation
fn Waypoints(self) List<Point>
```

#### `CssRule`

```foundation
struct CssRule
```

Implements: `Handle<CssRule>`.

##### Methods

###### `Classes`

```foundation
fn Classes(self) List<String>
```

###### `Clone`

```foundation
fn Clone(self) CssRule
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Order`

```foundation
fn Order(self) i32
```

###### `Props`

```foundation
fn Props(self) Map<String, String>
```

###### `Same`

```foundation
fn Same(self, other CssRule) bool
```

###### `SetClasses`

```foundation
fn SetClasses(self, value List<String>) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetOrder`

```foundation
fn SetOrder(self, value i32) void
```

###### `SetProps`

```foundation
fn SetProps(self, value Map<String, String>) void
```

###### `SetSpec`

```foundation
fn SetSpec(self, value i32) void
```

###### `SetTag`

```foundation
fn SetTag(self, value String) void
```

###### `Spec`

```foundation
fn Spec(self) i32
```

###### `Tag`

```foundation
fn Tag(self) String
```

#### `CsvTable`

```foundation
struct CsvTable
```

Implements: `Handle<CsvTable>`.

##### Methods

###### `Cell`

```foundation
fn Cell(self, row List<String>, colValue i32) String
```

###### `Clone`

```foundation
fn Clone(self) CsvTable
```

###### `Column`

```foundation
fn Column(self, name String) i32
```

###### `Header`

```foundation
fn Header(self) List<String>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Rows`

```foundation
fn Rows(self) List<List<String>>
```

###### `Same`

```foundation
fn Same(self, other CsvTable) bool
```

###### `SetHeader`

```foundation
fn SetHeader(self, value List<String>) void
```

###### `SetRows`

```foundation
fn SetRows(self, value List<List<String>>) void
```

#### `Ctx`

```foundation
struct Ctx
```

Implements: `Handle<Ctx>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Ctx
```

###### `Depth`

```foundation
fn Depth(self) i32
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `M`

```foundation
fn M(self) Matrix
```

###### `Opacity`

```foundation
fn Opacity(self) f64
```

###### `Props`

```foundation
fn Props(self) Map<String, String>
```

###### `Same`

```foundation
fn Same(self, other Ctx) bool
```

###### `SetDepth`

```foundation
fn SetDepth(self, value i32) void
```

###### `SetM`

```foundation
fn SetM(self, value Matrix) void
```

###### `SetOpacity`

```foundation
fn SetOpacity(self, value f64) void
```

###### `SetProps`

```foundation
fn SetProps(self, value Map<String, String>) void
```

#### `Dab`

```foundation
struct Dab
```

Fields:

- `X f64`
- `Y f64`
- `Radius f64`
- `Alpha f64`

#### `DataField`

```foundation
struct DataField
```

Implements: `Handle<DataField>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DataField
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Key`

```foundation
fn Key(self) String
```

###### `Same`

```foundation
fn Same(self, other DataField) bool
```

###### `SetKey`

```foundation
fn SetKey(self, value String) void
```

###### `SetValue`

```foundation
fn SetValue(self, value String) void
```

###### `Value`

```foundation
fn Value(self) String
```

#### `DataGraphic`

```foundation
struct DataGraphic
```

Implements: `Handle<DataGraphic>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DataGraphic
```

###### `Copy`

```foundation
fn Copy(self) DataGraphic
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Items`

```foundation
fn Items(self) List<DataGraphicItem>
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Same`

```foundation
fn Same(self, other DataGraphic) bool
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetItems`

```foundation
fn SetItems(self, value List<DataGraphicItem>) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

#### `DataGraphicItem`

```foundation
struct DataGraphicItem
```

Implements: `Handle<DataGraphicItem>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DataGraphicItem
```

###### `Color`

```foundation
fn Color(self) String
```

###### `Copy`

```foundation
fn Copy(self) DataGraphicItem
```

###### `Field`

```foundation
fn Field(self) String
```

###### `IconSet`

```foundation
fn IconSet(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Kind`

```foundation
fn Kind(self) String
```

###### `Max`

```foundation
fn Max(self) f64
```

###### `Min`

```foundation
fn Min(self) f64
```

###### `Position`

```foundation
fn Position(self) String
```

###### `Rules`

```foundation
fn Rules(self) List<DataGraphicRule>
```

###### `Same`

```foundation
fn Same(self, other DataGraphicItem) bool
```

###### `SetColor`

```foundation
fn SetColor(self, value String) void
```

###### `SetField`

```foundation
fn SetField(self, value String) void
```

###### `SetIconSet`

```foundation
fn SetIconSet(self, value String) void
```

###### `SetKind`

```foundation
fn SetKind(self, value String) void
```

###### `SetMax`

```foundation
fn SetMax(self, value f64) void
```

###### `SetMin`

```foundation
fn SetMin(self, value f64) void
```

###### `SetPosition`

```foundation
fn SetPosition(self, value String) void
```

###### `SetRules`

```foundation
fn SetRules(self, value List<DataGraphicRule>) void
```

#### `DataGraphicRule`

```foundation
struct DataGraphicRule
```

Implements: `Handle<DataGraphicRule>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DataGraphicRule
```

###### `Color`

```foundation
fn Color(self) String
```

###### `Copy`

```foundation
fn Copy(self) DataGraphicRule
```

###### `Icon`

```foundation
fn Icon(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Op`

```foundation
fn Op(self) String
```

###### `Same`

```foundation
fn Same(self, other DataGraphicRule) bool
```

###### `SetColor`

```foundation
fn SetColor(self, value String) void
```

###### `SetIcon`

```foundation
fn SetIcon(self, value String) void
```

###### `SetOp`

```foundation
fn SetOp(self, value String) void
```

###### `SetValue`

```foundation
fn SetValue(self, value String) void
```

###### `Value`

```foundation
fn Value(self) String
```

#### `DataGraphics`

```foundation
struct DataGraphics
```

Implements: `Handle<DataGraphics>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DataGraphics
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other DataGraphics) bool
```

#### `DataImport`

```foundation
struct DataImport
```

Implements: `Handle<DataImport>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DataImport
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other DataImport) bool
```

#### `DataSource`

```foundation
struct DataSource
```

Implements: `Handle<DataSource>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DataSource
```

###### `Copy`

```foundation
fn Copy(self) DataSource
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `KeyColumn`

```foundation
fn KeyColumn(self) String
```

###### `Kind`

```foundation
fn Kind(self) String
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Path`

```foundation
fn Path(self) String
```

###### `Query`

```foundation
fn Query(self) String
```

###### `Refreshed`

```foundation
fn Refreshed(self) i64
```

###### `Same`

```foundation
fn Same(self, other DataSource) bool
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetKeyColumn`

```foundation
fn SetKeyColumn(self, value String) void
```

###### `SetKind`

```foundation
fn SetKind(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetPath`

```foundation
fn SetPath(self, value String) void
```

###### `SetQuery`

```foundation
fn SetQuery(self, value String) void
```

###### `SetRefreshed`

```foundation
fn SetRefreshed(self, value i64) void
```

###### `SetSheet`

```foundation
fn SetSheet(self, value String) void
```

###### `SetTable`

```foundation
fn SetTable(self, value CsvTable) void
```

###### `Sheet`

```foundation
fn Sheet(self) String
```

###### `Table`

```foundation
fn Table(self) CsvTable
```

#### `DataSources`

```foundation
struct DataSources
```

Implements: `Handle<DataSources>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DataSources
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other DataSources) bool
```

#### `Document`

```foundation
struct Document
```

Implements: `Handle<Document>`.

##### Methods

###### `AddItem`

```foundation
fn AddItem(self, item Item, index i32) void
```

###### `AddPage`

```foundation
fn AddPage(self, index i32, name Option<String>) Page
```

###### `Align`

```foundation
fn Align(self, sel List<Item>, kind AlignKind, reference Option<Rect>) void
```

###### `AssignContainer`

```foundation
fn AssignContainer(self, s Shape) void
```

###### `BackgroundOf`

```foundation
fn BackgroundOf(self, p Page) Page
```

###### `Begin`

```foundation
fn Begin(self, label String) void
```

###### `CanRedo`

```foundation
fn CanRedo(self) bool
```

###### `CanUndo`

```foundation
fn CanUndo(self) bool
```

###### `Cancel`

```foundation
fn Cancel(self) void
```

###### `ClearHistory`

```foundation
fn ClearHistory(self) void
```

###### `Clone`

```foundation
fn Clone(self) Document
```

###### `CloneWithNewIds`

```foundation
fn CloneWithNewIds(self, src List<Item>) List<Item>
```

###### `Commit`

```foundation
fn Commit(self) void
```

###### `CustomTheme`

```foundation
fn CustomTheme(self) Theme
```

###### `DataGraphics`

```foundation
fn DataGraphics(self) List<DataGraphic>
```

###### `DataSources`

```foundation
fn DataSources(self) List<DataSource>
```

###### `DeleteItems`

```foundation
fn DeleteItems(self, sel List<Item>) void
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `Distribute`

```foundation
fn Distribute(self, sel List<Item>, horizontal bool) void
```

###### `DuplicatePage`

```foundation
fn DuplicatePage(self, src Page) Page
```

###### `Edit`

```foundation
fn Edit(self, label String, cb Callback) void
```

###### `EmitChanged`

```foundation
fn EmitChanged(self) void
```

###### `EmitNotice`

```foundation
fn EmitNotice(self, property String) void
```

###### `EmitPagesChanged`

```foundation
fn EmitPagesChanged(self) void
```

###### `EmitRestored`

```foundation
fn EmitRestored(self, selection List<String>) void
```

###### `EnsureIds`

```foundation
fn EnsureIds(self) void
```

###### `FindGraphic`

```foundation
fn FindGraphic(self, id String) DataGraphic
```

###### `FindPage`

```foundation
fn FindPage(self, id String) Page
```

###### `FindSource`

```foundation
fn FindSource(self, id String) DataSource
```

###### `FindText`

```foundation
fn FindText(self, needle String, caseSensitive bool, allPages bool, &inPages List<Page>) List<Item>
```

###### `FlipItem`

```foundation
fn FlipItem(self, it Item, horizontal bool, r Rect, around bool) void
```

###### `FlipItems`

```foundation
fn FlipItems(self, sel List<Item>, horizontal bool) void
```

###### `ForegroundPages`

```foundation
fn ForegroundPages(self) List<Page>
```

###### `ForgetChanged`

```foundation
fn ForgetChanged(self, id u64) void
```

###### `ForgetNotice`

```foundation
fn ForgetNotice(self, id u64) void
```

###### `ForgetPagesChanged`

```foundation
fn ForgetPagesChanged(self, id u64) void
```

###### `ForgetRestored`

```foundation
fn ForgetRestored(self, id u64) void
```

###### `GridSize`

```foundation
fn GridSize(self) f64
```

###### `Group`

```foundation
fn Group(self, sel List<Item>) Group
```

###### `History`

```foundation
fn History(self) List<Snapshot>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IgnoredIssues`

```foundation
fn IgnoredIssues(self) Set<String>
```

###### `InEdit`

```foundation
fn InEdit(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LinkBackgrounds`

```foundation
fn LinkBackgrounds(self) void
```

###### `LiveTag`

```foundation
fn LiveTag(self) String
```

###### `MarkSaved`

```foundation
fn MarkSaved(self, p String) void
```

###### `MatchSize`

```foundation
fn MatchSize(self, sel List<Item>, width bool, height bool, reference Shape) void
```

###### `MembersRecursive`

```foundation
fn MembersRecursive(self, container Shape) List<Shape>
```

###### `MergePending`

```foundation
fn MergePending(self) void
```

###### `Modified`

```foundation
fn Modified(self) bool
```

###### `MoveItems`

```foundation
fn MoveItems(self, sel List<Item>, dx f64, dy f64) void
```

###### `NewId`

```foundation
fn NewId(self, prefix String) String
```

###### `NewPageId`

```foundation
fn NewPageId(self) String
```

###### `NextId`

```foundation
fn NextId(self) i32
```

###### `NotifyChanged`

```foundation
fn NotifyChanged(self) void
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn() void) u64
```

###### `OnNotice`

```foundation
fn OnNotice(self, $handler fn(String) void) u64
```

###### `OnNotify`

/ Calls the handler each time this property is set.

```foundation
fn OnNotify(self, name String, $handler fn() void) u64
```

###### `OnPagesChanged`

```foundation
fn OnPagesChanged(self, $handler fn() void) u64
```

###### `OnRestored`

```foundation
fn OnRestored(self, $handler fn(List<String>) void) u64
```

###### `Page`

```foundation
fn Page(self) Page
```

###### `PageIndex`

```foundation
fn PageIndex(self) i32
```

###### `Pages`

```foundation
fn Pages(self) List<Page>
```

###### `Path`

```foundation
fn Path(self) Option<String>
```

###### `Pending`

```foundation
fn Pending(self) Snapshot
```

###### `Redo`

```foundation
fn Redo(self) void
```

###### `RedoLabel`

```foundation
fn RedoLabel(self) String
```

###### `RedoStack`

```foundation
fn RedoStack(self) List<Snapshot>
```

###### `Reorder`

```foundation
fn Reorder(self, sel List<Item>, mode i32) void
```

###### `ReplaceText`

```foundation
fn ReplaceText(self, needle String, replacement String, caseSensitive bool, allPages bool) i32
```

###### `Restore`

```foundation
fn Restore(self, s Snapshot) void
```

###### `RestoreHistory`

```foundation
fn RestoreHistory(self, history Variant) Result<bool, Fault>
```

###### `RevertPending`

```foundation
fn RevertPending(self) void
```

###### `RotateItem`

```foundation
fn RotateItem(self, it Item, degrees f64, cx f64, cy f64, around bool) void
```

###### `RotateItems`

```foundation
fn RotateItems(self, sel List<Item>, degrees f64) void
```

###### `Same`

```foundation
fn Same(self, other Document) bool
```

###### `SaveHistory`

```foundation
fn SaveHistory(self) Variant
```

###### `SaveSnapshots`

```foundation
fn SaveSnapshots(self, list List<Snapshot>) Variant
```

###### `ScaleItems`

```foundation
fn ScaleItems(self, sel List<Item>, from Rect, to Rect) void
```

###### `SelectionHint`

```foundation
fn SelectionHint(self) List<String>
```

###### `SetCustomTheme`

```foundation
fn SetCustomTheme(self, value Theme) void
```

###### `SetDataGraphics`

```foundation
fn SetDataGraphics(self, value List<DataGraphic>) void
```

###### `SetDataSources`

```foundation
fn SetDataSources(self, value List<DataSource>) void
```

###### `SetGridSize`

```foundation
fn SetGridSize(self, value f64) void
```

###### `SetIgnoredIssues`

```foundation
fn SetIgnoredIssues(self, value Set<String>) void
```

###### `SetLiveTag`

```foundation
fn SetLiveTag(self, value String) void
```

###### `SetModified`

```foundation
fn SetModified(self, value bool) void
```

###### `SetNextId`

```foundation
fn SetNextId(self, value i32) void
```

###### `SetPageIndex`

```foundation
fn SetPageIndex(self, value i32) void
```

###### `SetPages`

```foundation
fn SetPages(self, value List<Page>) void
```

###### `SetPath`

```foundation
fn SetPath(self, value Option<String>) void
```

###### `SetPending`

```foundation
fn SetPending(self, value Snapshot) void
```

###### `SetRedoStack`

```foundation
fn SetRedoStack(self, value List<Snapshot>) void
```

###### `SetSelectionHint`

```foundation
fn SetSelectionHint(self, value List<String>) void
```

###### `SetThemeId`

```foundation
fn SetThemeId(self, value String) void
```

###### `SetThemeVariant`

```foundation
fn SetThemeVariant(self, value i32) void
```

###### `SetTitle`

```foundation
fn SetTitle(self, value String) void
```

###### `SetUndoStack`

```foundation
fn SetUndoStack(self, value List<Snapshot>) void
```

###### `SetUnits`

```foundation
fn SetUnits(self, value String) void
```

###### `SetValidationRules`

```foundation
fn SetValidationRules(self, value String) void
```

###### `SplitConnector`

```foundation
fn SplitConnector(self, s Shape, tolerance f64) bool
```

###### `SyncIds`

```foundation
fn SyncIds(self) void
```

###### `TakeSnapshot`

```foundation
fn TakeSnapshot(self, label String) Snapshot
```

###### `Theme`

```foundation
fn Theme(self) Theme
```

###### `ThemeId`

```foundation
fn ThemeId(self) String
```

###### `ThemeVariant`

```foundation
fn ThemeVariant(self) i32
```

###### `Title`

```foundation
fn Title(self) String
```

###### `Undo`

```foundation
fn Undo(self) void
```

###### `UndoLabel`

```foundation
fn UndoLabel(self) String
```

###### `UndoStack`

```foundation
fn UndoStack(self) List<Snapshot>
```

###### `Ungroup`

```foundation
fn Ungroup(self, sel List<Item>) List<Item>
```

###### `Units`

```foundation
fn Units(self) String
```

###### `ValidationRules`

```foundation
fn ValidationRules(self) String
```

#### `DrawLiveSync`

```foundation
struct DrawLiveSync
```

Implements: `Handle<DrawLiveSync>`.

##### Methods

###### `Apply`

```foundation
fn Apply(self, accepted Map<String, Option<String>>) void
```

###### `Applying`

```foundation
fn Applying(self) bool
```

###### `ChangeJson`

```foundation
fn ChangeJson(self, key String, valueValue Option<String>) Object
```

###### `Clock`

```foundation
fn Clock(self) i64
```

###### `Clone`

```foundation
fn Clone(self) DrawLiveSync
```

###### `ConflictsLost`

```foundation
fn ConflictsLost(self) i32
```

###### `Detach`

```foundation
fn Detach(self) void
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `Doc`

```foundation
fn Doc(self) Document
```

###### `EmitApplied`

```foundation
fn EmitApplied(self) void
```

###### `EmitOutgoing`

```foundation
fn EmitOutgoing(self, message Object) void
```

###### `ForgetApplied`

```foundation
fn ForgetApplied(self, id u64) void
```

###### `ForgetOutgoing`

```foundation
fn ForgetOutgoing(self, id u64) void
```

###### `Handler`

```foundation
fn Handler(self) u64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LoadStamps`

```foundation
fn LoadStamps(self, st Object) void
```

###### `OnApplied`

```foundation
fn OnApplied(self, $handler fn() void) u64
```

###### `OnChanged`

```foundation
fn OnChanged(self) void
```

###### `OnOutgoing`

```foundation
fn OnOutgoing(self, $handler fn(Object) void) u64
```

###### `Peer`

```foundation
fn Peer(self) String
```

###### `Queued`

```foundation
fn Queued(self) List<Object>
```

###### `Receive`

```foundation
fn Receive(self, m Object) void
```

###### `Same`

```foundation
fn Same(self, other DrawLiveSync) bool
```

###### `SetApplying`

```foundation
fn SetApplying(self, value bool) void
```

###### `SetClock`

```foundation
fn SetClock(self, value i64) void
```

###### `SetConflictsLost`

```foundation
fn SetConflictsLost(self, value i32) void
```

###### `SetDoc`

```foundation
fn SetDoc(self, value Document) void
```

###### `SetHandler`

```foundation
fn SetHandler(self, value u64) void
```

###### `SetPeer`

```foundation
fn SetPeer(self, value String) void
```

###### `SetQueued`

```foundation
fn SetQueued(self, value List<Object>) void
```

###### `SetStamps`

```foundation
fn SetStamps(self, value Map<String, LiveStamp>) void
```

###### `SetState`

```foundation
fn SetState(self, value Map<String, String>) void
```

###### `Snapshot`

```foundation
fn Snapshot(self) Object
```

###### `Stamps`

```foundation
fn Stamps(self) Map<String, LiveStamp>
```

###### `State`

```foundation
fn State(self) Map<String, String>
```

#### `DrawingMerge`

```foundation
struct DrawingMerge
```

Implements: `Handle<DrawingMerge>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DrawingMerge
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other DrawingMerge) bool
```

#### `Drawio`

```foundation
struct Drawio
```

Implements: `Handle<Drawio>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Drawio
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Drawio) bool
```

#### `Edge`

```foundation
struct Edge
```

Implements: `Handle<Edge>`.

##### Methods

###### `A`

```foundation
fn A(self) Point
```

###### `B`

```foundation
fn B(self) Point
```

###### `Clone`

```foundation
fn Clone(self) Edge
```

###### `FromA`

```foundation
fn FromA(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Edge) bool
```

###### `SetA`

```foundation
fn SetA(self, value Point) void
```

###### `SetB`

```foundation
fn SetB(self, value Point) void
```

###### `SetFromA`

```foundation
fn SetFromA(self, value bool) void
```

###### `SetUsed`

```foundation
fn SetUsed(self, value bool) void
```

###### `Used`

```foundation
fn Used(self) bool
```

#### `End`

```foundation
struct End
```

Fields:

- `P Point`
- `Dir Point`
- `Box Rect`
- `HasBox bool`
- `Id String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) End
```

#### `Endpoint`

```foundation
struct Endpoint
```

Implements: `Handle<Endpoint>`.

##### Methods

###### `Attached`

```foundation
fn Attached(self) bool
```

###### `Clone`

```foundation
fn Clone(self) Endpoint
```

###### `Copy`

```foundation
fn Copy(self) Endpoint
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `ItemId`

```foundation
fn ItemId(self) String
```

###### `Port`

```foundation
fn Port(self) i32
```

###### `Same`

```foundation
fn Same(self, other Endpoint) bool
```

###### `SetItemId`

```foundation
fn SetItemId(self, value String) void
```

###### `SetPort`

```foundation
fn SetPort(self, value i32) void
```

###### `SetX`

```foundation
fn SetX(self, value f64) void
```

###### `SetY`

```foundation
fn SetY(self, value f64) void
```

###### `X`

```foundation
fn X(self) f64
```

###### `Y`

```foundation
fn Y(self) f64
```

#### `EnhancedGeometry`

```foundation
struct EnhancedGeometry
```

Implements: `Handle<EnhancedGeometry>`.

##### Methods

###### `BuildPath`

```foundation
fn BuildPath(self, epath String, w f64, h f64) PathData
```

###### `Busy`

```foundation
fn Busy(self) Set<String>
```

###### `Cache`

```foundation
fn Cache(self) Map<String, f64>
```

###### `Clone`

```foundation
fn Clone(self) EnhancedGeometry
```

###### `Equation`

```foundation
fn Equation(self, name String) f64
```

###### `Equations`

```foundation
fn Equations(self) Map<String, String>
```

###### `Eval`

```foundation
fn Eval(self, formula String) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Identifier`

```foundation
fn Identifier(self, id String) f64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Modifier`

```foundation
fn Modifier(self, i i32) f64
```

###### `Modifiers`

```foundation
fn Modifiers(self) List<f64>
```

###### `Param`

```foundation
fn Param(self, tok String) f64
```

###### `Same`

```foundation
fn Same(self, other EnhancedGeometry) bool
```

###### `SetBusy`

```foundation
fn SetBusy(self, value Set<String>) void
```

###### `SetCache`

```foundation
fn SetCache(self, value Map<String, f64>) void
```

###### `SetEquations`

```foundation
fn SetEquations(self, value Map<String, String>) void
```

###### `SetModifiers`

```foundation
fn SetModifiers(self, value List<f64>) void
```

###### `SetVb`

```foundation
fn SetVb(self, value Rect) void
```

###### `Vb`

```foundation
fn Vb(self) Rect
```

###### `X`

```foundation
fn X(self, v f64, k f64) f64
```

###### `Y`

```foundation
fn Y(self, v f64, k f64) f64
```

#### `Entry`

```foundation
struct Entry
```

Implements: `Handle<Entry>`.

##### Methods

###### `Background`

```foundation
fn Background(self) Option<String>
```

###### `Blend`

```foundation
fn Blend(self) BlendMode
```

###### `Clone`

```foundation
fn Clone(self) Entry
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Locked`

```foundation
fn Locked(self) bool
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Opacity`

```foundation
fn Opacity(self) f64
```

###### `Same`

```foundation
fn Same(self, other Entry) bool
```

###### `SetBackground`

```foundation
fn SetBackground(self, value Option<String>) void
```

###### `SetBlend`

```foundation
fn SetBlend(self, value BlendMode) void
```

###### `SetLocked`

```foundation
fn SetLocked(self, value bool) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetOpacity`

```foundation
fn SetOpacity(self, value f64) void
```

###### `SetSrc`

```foundation
fn SetSrc(self, value String) void
```

###### `SetVisible`

```foundation
fn SetVisible(self, value bool) void
```

###### `SetX`

```foundation
fn SetX(self, value f64) void
```

###### `SetY`

```foundation
fn SetY(self, value f64) void
```

###### `Src`

```foundation
fn Src(self) String
```

###### `Visible`

```foundation
fn Visible(self) bool
```

###### `X`

```foundation
fn X(self) f64
```

###### `Y`

```foundation
fn Y(self) f64
```

#### `Export`

```foundation
struct Export
```

Implements: `Handle<Export>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Export
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Export) bool
```

#### `FloatingSelection`

```foundation
struct FloatingSelection
```

Implements: `Handle<FloatingSelection>`.

##### Methods

###### `Angle`

```foundation
fn Angle(self) f64
```

###### `Bh`

```foundation
fn Bh(self) i32
```

###### `Bw`

```foundation
fn Bw(self) i32
```

###### `Center`

```foundation
fn Center(self) Point
```

###### `Clone`

```foundation
fn Clone(self) FloatingSelection
```

###### `Contains`

```foundation
fn Contains(self, px f64, py f64) bool
```

###### `Corners`

```foundation
fn Corners(self) List<Point>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Map`

```foundation
fn Map(self, lx f64, ly f64) Point
```

###### `Matrix`

```foundation
fn Matrix(self) Matrix
```

###### `Outlines`

```foundation
fn Outlines(self) List<PathData>
```

###### `Ox`

```foundation
fn Ox(self) i32
```

###### `Oy`

```foundation
fn Oy(self) i32
```

###### `Paint`

```foundation
fn Paint(self, cr Canvas, opacity f64) void
```

###### `Pixels`

```foundation
fn Pixels(self) Picture
```

###### `Region`

```foundation
fn Region(self) Picture
```

###### `Rendered`

```foundation
fn Rendered(self, &x i32, &y i32) Picture
```

###### `Same`

```foundation
fn Same(self, other FloatingSelection) bool
```

###### `Selection`

```foundation
fn Selection(self, w i32, h i32) RasterSelection
```

###### `SetAngle`

```foundation
fn SetAngle(self, value f64) void
```

###### `SetBh`

```foundation
fn SetBh(self, value i32) void
```

###### `SetBw`

```foundation
fn SetBw(self, value i32) void
```

###### `SetOutlines`

```foundation
fn SetOutlines(self, value List<PathData>) void
```

###### `SetOx`

```foundation
fn SetOx(self, value i32) void
```

###### `SetOy`

```foundation
fn SetOy(self, value i32) void
```

###### `SetPixels`

```foundation
fn SetPixels(self, value Picture) void
```

###### `SetRegion`

```foundation
fn SetRegion(self, value Picture) void
```

###### `SetSx`

```foundation
fn SetSx(self, value f64) void
```

###### `SetSy`

```foundation
fn SetSy(self, value f64) void
```

###### `SetTx`

```foundation
fn SetTx(self, value f64) void
```

###### `SetTy`

```foundation
fn SetTy(self, value f64) void
```

###### `Stamp`

```foundation
fn Stamp(self, layer Picture) void
```

###### `Sx`

```foundation
fn Sx(self) f64
```

###### `Sy`

```foundation
fn Sy(self) f64
```

###### `Tx`

```foundation
fn Tx(self) f64
```

###### `Ty`

```foundation
fn Ty(self) f64
```

#### `FloodFill`

```foundation
struct FloodFill
```

Implements: `Handle<FloodFill>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) FloodFill
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other FloodFill) bool
```

#### `Flow`

```foundation
struct Flow
```

Implements: `Handle<Flow>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Flow
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Incoming`

```foundation
fn Incoming(self) List<Connector>
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Outgoing`

```foundation
fn Outgoing(self) List<Connector>
```

###### `Same`

```foundation
fn Same(self, other Flow) bool
```

###### `SetIncoming`

```foundation
fn SetIncoming(self, value List<Connector>) void
```

###### `SetOutgoing`

```foundation
fn SetOutgoing(self, value List<Connector>) void
```

#### `Flush`

```foundation
struct Flush
```

Implements: `Handle<Flush>`.

##### Methods

###### `Call`

```foundation
fn Call(self) void
```

###### `Clone`

```foundation
fn Clone(self) Flush
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Flush) bool
```

#### `Formats`

```foundation
struct Formats
```

Implements: `Handle<Formats>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Formats
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Formats) bool
```

#### `FormulaParser`

```foundation
struct FormulaParser
```

Implements: `Handle<FormulaParser>`.

##### Methods

###### `Call`

```foundation
fn Call(self, f String, a List<f64>) f64
```

###### `Clone`

```foundation
fn Clone(self) FormulaParser
```

###### `Expr`

```foundation
fn Expr(self) f64
```

###### `Factor`

```foundation
fn Factor(self) f64
```

###### `Geo`

```foundation
fn Geo(self) EnhancedGeometry
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Parse`

```foundation
fn Parse(self) f64
```

###### `Pos`

```foundation
fn Pos(self) i32
```

###### `S`

```foundation
fn S(self) String
```

###### `Same`

```foundation
fn Same(self, other FormulaParser) bool
```

###### `SetGeo`

```foundation
fn SetGeo(self, value EnhancedGeometry) void
```

###### `SetPos`

```foundation
fn SetPos(self, value i32) void
```

###### `SetS`

```foundation
fn SetS(self, value String) void
```

###### `Term`

```foundation
fn Term(self) f64
```

###### `Ws`

```foundation
fn Ws(self) void
```

#### `GanttShape`

```foundation
struct GanttShape
```

Implements: `Handle<GanttShape>`.

Fields:

- `Base Shape`

##### Methods

###### `BarColor`

```foundation
fn BarColor(self) String
```

###### `Clone`

```foundation
fn Clone(self) GanttShape
```

###### `DayWidth`

```foundation
fn DayWidth(self, days i32) f64
```

###### `DoneColor`

```foundation
fn DoneColor(self) String
```

###### `DrawContent`

```foundation
fn DrawContent(self, cr Canvas) void
```

###### `Duplicate`

```foundation
fn Duplicate(self) Item
```

###### `FitHeight`

```foundation
fn FitHeight(self) void
```

###### `Geometry`

```foundation
fn Geometry(self) Geometry
```

###### `HasChildren`

```foundation
fn HasChildren(self, index i32) bool
```

###### `HeaderHeight`

```foundation
fn HeaderHeight(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `MilestoneColor`

```foundation
fn MilestoneColor(self) String
```

###### `NameWidth`

```foundation
fn NameWidth(self) f64
```

###### `Range`

```foundation
fn Range(self, &first Date, &last Date) bool
```

###### `ReadExtra`

```foundation
fn ReadExtra(self, n Node) void
```

###### `RowHeight`

```foundation
fn RowHeight(self) f64
```

###### `Same`

```foundation
fn Same(self, other GanttShape) bool
```

###### `Scale`

```foundation
fn Scale(self) String
```

###### `Schedule`

```foundation
fn Schedule(self) void
```

###### `SetBarColor`

```foundation
fn SetBarColor(self, value String) void
```

###### `SetDoneColor`

```foundation
fn SetDoneColor(self, value String) void
```

###### `SetHeaderHeight`

```foundation
fn SetHeaderHeight(self, value f64) void
```

###### `SetMilestoneColor`

```foundation
fn SetMilestoneColor(self, value String) void
```

###### `SetNameWidth`

```foundation
fn SetNameWidth(self, value f64) void
```

###### `SetRowHeight`

```foundation
fn SetRowHeight(self, value f64) void
```

###### `SetScale`

```foundation
fn SetScale(self, value String) void
```

###### `SetTasks`

```foundation
fn SetTasks(self, value List<GanttTask>) void
```

###### `Tasks`

```foundation
fn Tasks(self) List<GanttTask>
```

###### `Text`

```foundation
fn Text(self, cr Canvas, t String, x f64, y f64, maxw f64, bold bool, size f64) void
```

###### `TotalDays`

```foundation
fn TotalDays(self) i32
```

###### `WriteExtra`

```foundation
fn WriteExtra(self, w XmlWriter) void
```

#### `GanttTask`

```foundation
struct GanttTask
```

Implements: `Handle<GanttTask>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) GanttTask
```

###### `Copy`

```foundation
fn Copy(self) GanttTask
```

###### `Dependencies`

```foundation
fn Dependencies(self) List<i32>
```

###### `Depends`

```foundation
fn Depends(self) String
```

###### `Duration`

```foundation
fn Duration(self) i32
```

###### `FinishDate`

```foundation
fn FinishDate(self) Date
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Level`

```foundation
fn Level(self) i32
```

###### `Milestone`

```foundation
fn Milestone(self) bool
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Progress`

```foundation
fn Progress(self) f64
```

###### `Resource`

```foundation
fn Resource(self) String
```

###### `Same`

```foundation
fn Same(self, other GanttTask) bool
```

###### `SetDepends`

```foundation
fn SetDepends(self, value String) void
```

###### `SetDuration`

```foundation
fn SetDuration(self, value i32) void
```

###### `SetLevel`

```foundation
fn SetLevel(self, value i32) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetProgress`

```foundation
fn SetProgress(self, value f64) void
```

###### `SetResource`

```foundation
fn SetResource(self, value String) void
```

###### `SetStart`

```foundation
fn SetStart(self, value String) void
```

###### `Start`

```foundation
fn Start(self) String
```

###### `StartDate`

```foundation
fn StartDate(self) Date
```

#### `GeomPart`

```foundation
struct GeomPart
```

Implements: `Handle<GeomPart>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) GeomPart
```

###### `Color`

```foundation
fn Color(self) Option<String>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Mode`

```foundation
fn Mode(self) PartMode
```

###### `Path`

```foundation
fn Path(self) PathData
```

###### `ResolveColor`

```foundation
fn ResolveColor(self, st Style) Option<String>
```

###### `Same`

```foundation
fn Same(self, other GeomPart) bool
```

###### `SetColor`

```foundation
fn SetColor(self, value Option<String>) void
```

###### `SetMode`

```foundation
fn SetMode(self, value PartMode) void
```

###### `SetPath`

```foundation
fn SetPath(self, value PathData) void
```

#### `Geometry`

```foundation
struct Geometry
```

Implements: `Handle<Geometry>`.

##### Methods

###### `Add`

```foundation
fn Add(self, p PathData, mode PartMode, color Option<String>) void
```

###### `Clone`

```foundation
fn Clone(self) Geometry
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Parts`

```foundation
fn Parts(self) List<GeomPart>
```

###### `Same`

```foundation
fn Same(self, other Geometry) bool
```

###### `SetParts`

```foundation
fn SetParts(self, value List<GeomPart>) void
```

###### `SetTextRect`

```foundation
fn SetTextRect(self, value Rect) void
```

###### `TextRect`

```foundation
fn TextRect(self) Rect
```

#### `Group`

```foundation
struct Group
```

Implements: `Handle<Group>`.

Fields:

- `Base Item`

##### Methods

###### `Bounds`

```foundation
fn Bounds(self) Rect
```

###### `Children`

```foundation
fn Children(self) List<Item>
```

###### `Clone`

```foundation
fn Clone(self) Group
```

###### `Collect`

```foundation
fn Collect(self, into List<Item>) void
```

###### `Duplicate`

```foundation
fn Duplicate(self) Item
```

###### `Hit`

```foundation
fn Hit(self, px f64, py f64, tolerance f64) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `MoveBy`

```foundation
fn MoveBy(self, dx f64, dy f64) void
```

###### `Same`

```foundation
fn Same(self, other Group) bool
```

###### `SetChildren`

```foundation
fn SetChildren(self, value List<Item>) void
```

#### `HtmlExport`

```foundation
struct HtmlExport
```

Implements: `Handle<HtmlExport>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) HtmlExport
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other HtmlExport) bool
```

#### `ImageShape`

```foundation
struct ImageShape
```

Implements: `Handle<ImageShape>`.

Fields:

- `Base Shape`

##### Methods

###### `Bytes`

```foundation
fn Bytes(self) Octets
```

###### `Cache`

```foundation
fn Cache(self) Picture
```

###### `Clone`

```foundation
fn Clone(self) ImageShape
```

###### `Duplicate`

```foundation
fn Duplicate(self) Item
```

###### `Extension`

```foundation
fn Extension(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Mime`

```foundation
fn Mime(self) String
```

###### `PixelHeight`

```foundation
fn PixelHeight(self) i32
```

###### `PixelWidth`

```foundation
fn PixelWidth(self) i32
```

###### `Same`

```foundation
fn Same(self, other ImageShape) bool
```

###### `SetBytes`

```foundation
fn SetBytes(self, value Octets) void
```

###### `SetCache`

```foundation
fn SetCache(self, value Picture) void
```

###### `SetMime`

```foundation
fn SetMime(self, value String) void
```

###### `SetPixelHeight`

```foundation
fn SetPixelHeight(self, value i32) void
```

###### `SetPixelWidth`

```foundation
fn SetPixelWidth(self, value i32) void
```

#### `Item`

```foundation
struct Item
```

Implements: `Handle<Item>`.

##### Methods

###### `AltText`

```foundation
fn AltText(self) String
```

###### `AltTitle`

```foundation
fn AltTitle(self) String
```

###### `AsConnector`

```foundation
fn AsConnector(self) Connector
```

###### `AsGanttShape`

```foundation
fn AsGanttShape(self) GanttShape
```

###### `AsGroup`

```foundation
fn AsGroup(self) Group
```

###### `AsImageShape`

```foundation
fn AsImageShape(self) ImageShape
```

###### `AsPathShape`

```foundation
fn AsPathShape(self) PathShape
```

###### `AsRasterItem`

```foundation
fn AsRasterItem(self) RasterItem
```

###### `AsShape`

```foundation
fn AsShape(self) Shape
```

###### `AsSheetShape`

```foundation
fn AsSheetShape(self) SheetShape
```

###### `AsTableShape`

```foundation
fn AsTableShape(self) TableShape
```

###### `Bounds`

```foundation
fn Bounds(self) Rect
```

###### `Clone`

```foundation
fn Clone(self) Item
```

###### `ContainerId`

```foundation
fn ContainerId(self) String
```

###### `CopyBase`

```foundation
fn CopyBase(self, dst Item) void
```

###### `DataGraphic`

```foundation
fn DataGraphic(self) String
```

###### `DataKey`

```foundation
fn DataKey(self) String
```

###### `DataSource`

```foundation
fn DataSource(self) String
```

###### `DisplayText`

```foundation
fn DisplayText(self) String
```

###### `Duplicate`

```foundation
fn Duplicate(self) Item
```

###### `Fields`

```foundation
fn Fields(self) List<DataField>
```

###### `GetField`

```foundation
fn GetField(self, key String) Option<String>
```

###### `HasRichText`

```foundation
fn HasRichText(self) bool
```

###### `Hit`

```foundation
fn Hit(self, px f64, py f64, tolerance f64) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsConnector`

```foundation
fn IsConnector(self) bool
```

###### `IsGanttShape`

```foundation
fn IsGanttShape(self) bool
```

###### `IsGroup`

```foundation
fn IsGroup(self) bool
```

###### `IsImageShape`

```foundation
fn IsImageShape(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `IsPathShape`

```foundation
fn IsPathShape(self) bool
```

###### `IsPlainShape`

/ Whether the item is a shape of no special sort.

```foundation
fn IsPlainShape(self) bool
```

###### `IsRasterItem`

```foundation
fn IsRasterItem(self) bool
```

###### `IsShape`

```foundation
fn IsShape(self) bool
```

###### `IsSheetShape`

```foundation
fn IsSheetShape(self) bool
```

###### `IsTableShape`

```foundation
fn IsTableShape(self) bool
```

###### `LayerId`

```foundation
fn LayerId(self) String
```

###### `Link`

```foundation
fn Link(self) String
```

###### `Locked`

```foundation
fn Locked(self) bool
```

###### `Markup`

```foundation
fn Markup(self) String
```

###### `MoveBy`

```foundation
fn MoveBy(self, dx f64, dy f64) void
```

###### `Name`

```foundation
fn Name(self) String
```

###### `RemoveField`

```foundation
fn RemoveField(self, key String) void
```

###### `RichRuns`

```foundation
fn RichRuns(self) List<TextRun>
```

###### `Same`

```foundation
fn Same(self, other Item) bool
```

###### `SetAltText`

```foundation
fn SetAltText(self, value String) void
```

###### `SetAltTitle`

```foundation
fn SetAltTitle(self, value String) void
```

###### `SetContainerId`

```foundation
fn SetContainerId(self, value String) void
```

###### `SetDataGraphic`

```foundation
fn SetDataGraphic(self, value String) void
```

###### `SetDataKey`

```foundation
fn SetDataKey(self, value String) void
```

###### `SetDataSource`

```foundation
fn SetDataSource(self, value String) void
```

###### `SetField`

```foundation
fn SetField(self, key String, valueValue String) void
```

###### `SetFields`

```foundation
fn SetFields(self, value List<DataField>) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetLayerId`

```foundation
fn SetLayerId(self, value String) void
```

###### `SetLink`

```foundation
fn SetLink(self, value String) void
```

###### `SetLocked`

```foundation
fn SetLocked(self, value bool) void
```

###### `SetMarkup`

```foundation
fn SetMarkup(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetSheet`

```foundation
fn SetSheet(self, value ShapeSheet) void
```

###### `SetStyle`

```foundation
fn SetStyle(self, value Style) void
```

###### `SetText`

```foundation
fn SetText(self, value String) void
```

###### `Sheet`

```foundation
fn Sheet(self) ShapeSheet
```

###### `SortName`

/ Names the concrete kind of the item.

```foundation
fn SortName(self) String
```

###### `Style`

```foundation
fn Style(self) Style
```

###### `Text`

```foundation
fn Text(self) String
```

#### `JumpMap`

```foundation
struct JumpMap
```

Implements: `Handle<JumpMap>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) JumpMap
```

###### `GetJumps`

```foundation
fn GetJumps(self, c Connector) List<JumpPoint>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Map`

```foundation
fn Map(self) Map<Connector, List<JumpPoint>>
```

###### `Same`

```foundation
fn Same(self, other JumpMap) bool
```

###### `SetMap`

```foundation
fn SetMap(self, value Map<Connector, List<JumpPoint>>) void
```

###### `SetSize`

```foundation
fn SetSize(self, value f64) void
```

###### `SetStyle`

```foundation
fn SetStyle(self, value JumpStyle) void
```

###### `Size`

```foundation
fn Size(self) f64
```

###### `Style`

```foundation
fn Style(self) JumpStyle
```

###### `Total`

```foundation
fn Total(self) i32
```

#### `JumpPoint`

```foundation
struct JumpPoint
```

Implements: `Handle<JumpPoint>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) JumpPoint
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `P`

```foundation
fn P(self) Point
```

###### `Same`

```foundation
fn Same(self, other JumpPoint) bool
```

###### `Seg`

```foundation
fn Seg(self) i32
```

###### `SetP`

```foundation
fn SetP(self, value Point) void
```

###### `SetSeg`

```foundation
fn SetSeg(self, value i32) void
```

###### `SetT`

```foundation
fn SetT(self, value f64) void
```

###### `T`

```foundation
fn T(self) f64
```

#### `KeyFunc`

```foundation
struct KeyFunc
```

Implements: `Handle<KeyFunc>`.

##### Methods

###### `Call`

```foundation
fn Call(self, it Item) String
```

###### `Clone`

```foundation
fn Clone(self) KeyFunc
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other KeyFunc) bool
```

#### `Layer`

```foundation
struct Layer
```

Implements: `Handle<Layer>`.

##### Methods

###### `Blend`

```foundation
fn Blend(self) BlendMode
```

###### `Clone`

```foundation
fn Clone(self) Layer
```

###### `Copy`

```foundation
fn Copy(self) Layer
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Locked`

```foundation
fn Locked(self) bool
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Opacity`

```foundation
fn Opacity(self) f64
```

###### `Printable`

```foundation
fn Printable(self) bool
```

###### `Raster`

```foundation
fn Raster(self) bool
```

###### `Same`

```foundation
fn Same(self, other Layer) bool
```

###### `SetBlend`

```foundation
fn SetBlend(self, value BlendMode) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetLocked`

```foundation
fn SetLocked(self, value bool) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetOpacity`

```foundation
fn SetOpacity(self, value f64) void
```

###### `SetPrintable`

```foundation
fn SetPrintable(self, value bool) void
```

###### `SetRaster`

```foundation
fn SetRaster(self, value bool) void
```

###### `SetVisible`

```foundation
fn SetVisible(self, value bool) void
```

###### `Visible`

```foundation
fn Visible(self) bool
```

#### `LibCategory`

```foundation
struct LibCategory
```

Implements: `Handle<LibCategory>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) LibCategory
```

###### `Group`

```foundation
fn Group(self) String
```

###### `Icon`

```foundation
fn Icon(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Same`

```foundation
fn Same(self, other LibCategory) bool
```

###### `SetGroup`

```foundation
fn SetGroup(self, value String) void
```

###### `SetIcon`

```foundation
fn SetIcon(self, value String) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetUser`

```foundation
fn SetUser(self, value bool) void
```

###### `User`

```foundation
fn User(self) bool
```

#### `LibEntry`

```foundation
struct LibEntry
```

Implements: `Handle<LibEntry>`.

##### Methods

###### `Category`

```foundation
fn Category(self) String
```

###### `Clone`

```foundation
fn Clone(self) LibEntry
```

###### `H`

```foundation
fn H(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Keywords`

```foundation
fn Keywords(self) String
```

###### `Kind`

```foundation
fn Kind(self) String
```

###### `Master`

```foundation
fn Master(self) StencilMaster
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Same`

```foundation
fn Same(self, other LibEntry) bool
```

###### `SetCategory`

```foundation
fn SetCategory(self, value String) void
```

###### `SetH`

```foundation
fn SetH(self, value f64) void
```

###### `SetKeywords`

```foundation
fn SetKeywords(self, value String) void
```

###### `SetKind`

```foundation
fn SetKind(self, value String) void
```

###### `SetMaster`

```foundation
fn SetMaster(self, value StencilMaster) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetW`

```foundation
fn SetW(self, value f64) void
```

###### `W`

```foundation
fn W(self) f64
```

#### `LineJumps`

```foundation
struct LineJumps
```

Implements: `Handle<LineJumps>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) LineJumps
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other LineJumps) bool
```

#### `LiveStamp`

```foundation
struct LiveStamp
```

Implements: `Handle<LiveStamp>`.

##### Methods

###### `Clock`

```foundation
fn Clock(self) i64
```

###### `Clone`

```foundation
fn Clone(self) LiveStamp
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `NewerThan`

```foundation
fn NewerThan(self, c i64, p String) bool
```

###### `Peer`

```foundation
fn Peer(self) String
```

###### `Same`

```foundation
fn Same(self, other LiveStamp) bool
```

###### `SetClock`

```foundation
fn SetClock(self, value i64) void
```

###### `SetPeer`

```foundation
fn SetPeer(self, value String) void
```

#### `MergeResult`

```foundation
struct MergeResult
```

Implements: `Handle<MergeResult>`.

##### Methods

###### `Added`

```foundation
fn Added(self) i32
```

###### `AddedIds`

```foundation
fn AddedIds(self) Set<String>
```

###### `Changed`

```foundation
fn Changed(self) i32
```

###### `ChangedIds`

```foundation
fn ChangedIds(self) Set<String>
```

###### `Clone`

```foundation
fn Clone(self) MergeResult
```

###### `Comments`

```foundation
fn Comments(self) i32
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Pages`

```foundation
fn Pages(self) i32
```

###### `Removed`

```foundation
fn Removed(self) i32
```

###### `Same`

```foundation
fn Same(self, other MergeResult) bool
```

###### `SetAdded`

```foundation
fn SetAdded(self, value i32) void
```

###### `SetAddedIds`

```foundation
fn SetAddedIds(self, value Set<String>) void
```

###### `SetChanged`

```foundation
fn SetChanged(self, value i32) void
```

###### `SetChangedIds`

```foundation
fn SetChangedIds(self, value Set<String>) void
```

###### `SetComments`

```foundation
fn SetComments(self, value i32) void
```

###### `SetPages`

```foundation
fn SetPages(self, value i32) void
```

###### `SetRemoved`

```foundation
fn SetRemoved(self, value i32) void
```

###### `Total`

```foundation
fn Total(self) i32
```

#### `NativeFormat`

```foundation
struct NativeFormat
```

Implements: `Handle<NativeFormat>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) NativeFormat
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other NativeFormat) bool
```

#### `OdfPending`

```foundation
struct OdfPending
```

Implements: `Handle<OdfPending>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) OdfPending
```

###### `Conn`

```foundation
fn Conn(self) Connector
```

###### `EndGlue`

```foundation
fn EndGlue(self) i32
```

###### `EndRef`

```foundation
fn EndRef(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other OdfPending) bool
```

###### `SetConn`

```foundation
fn SetConn(self, value Connector) void
```

###### `SetEndGlue`

```foundation
fn SetEndGlue(self, value i32) void
```

###### `SetEndRef`

```foundation
fn SetEndRef(self, value String) void
```

###### `SetStartGlue`

```foundation
fn SetStartGlue(self, value i32) void
```

###### `SetStartRef`

```foundation
fn SetStartRef(self, value String) void
```

###### `StartGlue`

```foundation
fn StartGlue(self) i32
```

###### `StartRef`

```foundation
fn StartRef(self) String
```

#### `Odg`

```foundation
struct Odg
```

Implements: `Handle<Odg>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Odg
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Odg) bool
```

#### `OdgPicture`

```foundation
struct OdgPicture
```

Implements: `Handle<OdgPicture>`.

##### Methods

###### `Bytes`

```foundation
fn Bytes(self) Octets
```

###### `Clone`

```foundation
fn Clone(self) OdgPicture
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Mime`

```foundation
fn Mime(self) String
```

###### `Path`

```foundation
fn Path(self) String
```

###### `Same`

```foundation
fn Same(self, other OdgPicture) bool
```

###### `SetBytes`

```foundation
fn SetBytes(self, value Octets) void
```

###### `SetMime`

```foundation
fn SetMime(self, value String) void
```

###### `SetPath`

```foundation
fn SetPath(self, value String) void
```

#### `OdgReader`

```foundation
struct OdgReader
```

Implements: `Handle<OdgReader>`.

##### Methods

###### `ApplyProps`

```foundation
fn ApplyProps(self, st Style, p Map<String, String>, line bool) void
```

###### `ApplyTextProps`

```foundation
fn ApplyTextProps(self, st Style, p Map<String, String>) void
```

###### `ArrowFor`

```foundation
fn ArrowFor(self, name Option<String>) ArrowKind
```

###### `Clone`

```foundation
fn Clone(self) OdgReader
```

###### `ColStyles`

```foundation
fn ColStyles(self) Map<String, Node>
```

###### `CollectParagraphs`

```foundation
fn CollectParagraphs(self, n Node, sb Writer, &first bool) void
```

###### `CollectProps`

```foundation
fn CollectProps(self, st Node, into Map<String, String>, family Map<String, Node>, depth i32) void
```

###### `CurPage`

```foundation
fn CurPage(self) Page
```

###### `DashFor`

```foundation
fn DashFor(self, name Option<String>) DashKind
```

###### `Dashes`

```foundation
fn Dashes(self) Map<String, Node>
```

###### `DefaultGraphic`

```foundation
fn DefaultGraphic(self) Node
```

###### `Doc`

```foundation
fn Doc(self) Document
```

###### `Emit`

```foundation
fn Emit(self, sb Writer, t String) void
```

###### `FontFaces`

```foundation
fn FontFaces(self) Map<String, String>
```

###### `Gradients`

```foundation
fn Gradients(self) Map<String, Node>
```

###### `GraphicProps`

```foundation
fn GraphicProps(self, name Option<String>) Map<String, String>
```

###### `GraphicStyles`

```foundation
fn GraphicStyles(self) Map<String, Node>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `ImageBytes`

```foundation
fn ImageBytes(self, im Node) Octets
```

###### `IndexStyle`

```foundation
fn IndexStyle(self, st Node) void
```

###### `IndexStyles`

```foundation
fn IndexStyles(self, root Node) void
```

###### `InlineText`

```foundation
fn InlineText(self, n Node, sb Writer) void
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LayerMap`

```foundation
fn LayerMap(self) Map<String, String>
```

###### `LayerNodes`

```foundation
fn LayerNodes(self) List<Node>
```

###### `MasterPages`

```foundation
fn MasterPages(self) Map<String, Node>
```

###### `MergeStyle`

```foundation
fn MergeStyle(self, props Map<String, String>, family Map<String, Node>, name Option<String>) void
```

###### `NewItemId`

```foundation
fn NewItemId(self) String
```

###### `PageLayouts`

```foundation
fn PageLayouts(self) Map<String, Node>
```

###### `PageStyles`

```foundation
fn PageStyles(self) Map<String, Node>
```

###### `ParaStyles`

```foundation
fn ParaStyles(self) Map<String, Node>
```

###### `Pending`

```foundation
fn Pending(self) List<OdfPending>
```

###### `Place`

```foundation
fn Place(self, n Node, s Shape, w f64, h f64) void
```

###### `Read`

```foundation
fn Read(self, content String, styles Option<String>) Result<Document, Fault>
```

###### `ReadCommon`

```foundation
fn ReadCommon(self, n Node, it Item, line bool) void
```

###### `ReadConnector`

```foundation
fn ReadConnector(self, n Node) Item
```

###### `ReadCustom`

```foundation
fn ReadCustom(self, n Node) Item
```

###### `ReadElement`

```foundation
fn ReadElement(self, n Node) Item
```

###### `ReadEllipse`

```foundation
fn ReadEllipse(self, n Node) Item
```

###### `ReadFrame`

```foundation
fn ReadFrame(self, n Node) Item
```

###### `ReadGroup`

```foundation
fn ReadGroup(self, n Node) Item
```

###### `ReadLine`

```foundation
fn ReadLine(self, n Node) Item
```

###### `ReadNativeBox`

```foundation
fn ReadNativeBox(self, n Node, s Shape) bool
```

###### `ReadNativePath`

```foundation
fn ReadNativePath(self, n Node, ps PathShape) bool
```

###### `ReadPage`

```foundation
fn ReadPage(self, pn Node, index i32) void
```

###### `ReadPath`

```foundation
fn ReadPath(self, n Node) Item
```

###### `ReadPoly`

```foundation
fn ReadPoly(self, n Node) Item
```

###### `ReadRect`

```foundation
fn ReadRect(self, n Node) Item
```

###### `ReadRuns`

```foundation
fn ReadRuns(self, n Node, baseStyle Style) List<TextRun>
```

###### `ReadTable`

```foundation
fn ReadTable(self, frame Node, table Node, w f64, h f64) Item
```

###### `ReadText`

```foundation
fn ReadText(self, n Node) String
```

###### `RefIds`

```foundation
fn RefIds(self) Map<String, String>
```

###### `RowStyles`

```foundation
fn RowStyles(self) Map<String, Node>
```

###### `RunBase`

```foundation
fn RunBase(self) Style
```

###### `RunProps`

```foundation
fn RunProps(self) Map<String, String>
```

###### `RunSink`

```foundation
fn RunSink(self) List<TextRun>
```

###### `Same`

```foundation
fn Same(self, other OdgReader) bool
```

###### `SetColStyles`

```foundation
fn SetColStyles(self, value Map<String, Node>) void
```

###### `SetCurPage`

```foundation
fn SetCurPage(self, value Page) void
```

###### `SetDashes`

```foundation
fn SetDashes(self, value Map<String, Node>) void
```

###### `SetDefaultGraphic`

```foundation
fn SetDefaultGraphic(self, value Node) void
```

###### `SetDoc`

```foundation
fn SetDoc(self, value Document) void
```

###### `SetFontFaces`

```foundation
fn SetFontFaces(self, value Map<String, String>) void
```

###### `SetGradients`

```foundation
fn SetGradients(self, value Map<String, Node>) void
```

###### `SetGraphicStyles`

```foundation
fn SetGraphicStyles(self, value Map<String, Node>) void
```

###### `SetLayerMap`

```foundation
fn SetLayerMap(self, value Map<String, String>) void
```

###### `SetLayerNodes`

```foundation
fn SetLayerNodes(self, value List<Node>) void
```

###### `SetMasterPages`

```foundation
fn SetMasterPages(self, value Map<String, Node>) void
```

###### `SetPageLayouts`

```foundation
fn SetPageLayouts(self, value Map<String, Node>) void
```

###### `SetPageStyles`

```foundation
fn SetPageStyles(self, value Map<String, Node>) void
```

###### `SetParaStyles`

```foundation
fn SetParaStyles(self, value Map<String, Node>) void
```

###### `SetPending`

```foundation
fn SetPending(self, value List<OdfPending>) void
```

###### `SetRefIds`

```foundation
fn SetRefIds(self, value Map<String, String>) void
```

###### `SetRowStyles`

```foundation
fn SetRowStyles(self, value Map<String, Node>) void
```

###### `SetRunBase`

```foundation
fn SetRunBase(self, value Style) void
```

###### `SetRunProps`

```foundation
fn SetRunProps(self, value Map<String, String>) void
```

###### `SetRunSink`

```foundation
fn SetRunSink(self, value List<TextRun>) void
```

###### `SetSpanFree`

```foundation
fn SetSpanFree(self, value bool) void
```

###### `SetTextStyles`

```foundation
fn SetTextStyles(self, value Map<String, Node>) void
```

###### `SetZip`

```foundation
fn SetZip(self, value ZipReader) void
```

###### `ShapeNode`

```foundation
fn ShapeNode(self, n Node) Node
```

###### `SpanFree`

```foundation
fn SpanFree(self) bool
```

###### `StyleFor`

```foundation
fn StyleFor(self, n Node, line bool) Style
```

###### `TextStyles`

```foundation
fn TextStyles(self) Map<String, Node>
```

###### `ToLocal`

```foundation
fn ToLocal(self, p PathData, vb Rect, w f64, h f64) void
```

###### `ViewBox`

```foundation
fn ViewBox(self, n Node, w f64, h f64) Rect
```

###### `Zip`

```foundation
fn Zip(self) ZipReader
```

#### `OdgWriter`

```foundation
struct OdgWriter
```

Implements: `Handle<OdgWriter>`.

##### Methods

###### `Autos`

```foundation
fn Autos(self) Writer
```

###### `Body`

```foundation
fn Body(self) XmlWriter
```

###### `BoxAttrs`

```foundation
fn BoxAttrs(self, s Shape) void
```

###### `Build`

```foundation
fn Build(self) void
```

###### `Clone`

```foundation
fn Clone(self) OdgWriter
```

###### `ColStyle`

```foundation
fn ColStyle(self, width f64) String
```

###### `ColStyles`

```foundation
fn ColStyles(self) Map<String, String>
```

###### `Common`

```foundation
fn Common(self) Writer
```

###### `CommonAttrs`

```foundation
fn CommonAttrs(self, p Page, it Item) void
```

###### `ContentXml`

```foundation
fn ContentXml(self) String
```

###### `Dashes`

```foundation
fn Dashes(self) Set<String>
```

###### `Doc`

```foundation
fn Doc(self) Document
```

###### `Flat`

```foundation
fn Flat(self) bool
```

###### `FlatXml`

```foundation
fn FlatXml(self) String
```

###### `GradientName`

```foundation
fn GradientName(self, st Style) String
```

###### `GradientNames`

```foundation
fn GradientNames(self) Map<String, String>
```

###### `GraphicNames`

```foundation
fn GraphicNames(self) Map<String, String>
```

###### `GraphicStyle`

```foundation
fn GraphicStyle(self, st Style, line bool) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdAttrs`

```foundation
fn IdAttrs(self, it Item) void
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LayerName`

```foundation
fn LayerName(self, p Page, it Item) String
```

###### `LayerNames`

```foundation
fn LayerNames(self) List<String>
```

###### `LayerSet`

```foundation
fn LayerSet(self) String
```

###### `LayoutMasters`

```foundation
fn LayoutMasters(self) Map<String, String>
```

###### `ManifestXml`

```foundation
fn ManifestXml(self) String
```

###### `Markers`

```foundation
fn Markers(self) Set<String>
```

###### `MasterFor`

```foundation
fn MasterFor(self, p Page) String
```

###### `MasterStyles`

```foundation
fn MasterStyles(self) String
```

###### `Masters`

```foundation
fn Masters(self) Writer
```

###### `MetaInner`

```foundation
fn MetaInner(self) String
```

###### `MetaXml`

```foundation
fn MetaXml(self) String
```

###### `PageStyle`

```foundation
fn PageStyle(self, p Page) String
```

###### `PageStyles`

```foundation
fn PageStyles(self) Map<String, String>
```

###### `ParaNames`

```foundation
fn ParaNames(self) Map<String, String>
```

###### `ParaStyle`

```foundation
fn ParaStyle(self, st Style) String
```

###### `PicCount`

```foundation
fn PicCount(self) i32
```

###### `Pictures`

```foundation
fn Pictures(self) List<OdgPicture>
```

###### `RowStyle`

```foundation
fn RowStyle(self, height f64) String
```

###### `RowStyles`

```foundation
fn RowStyles(self) Map<String, String>
```

###### `Same`

```foundation
fn Same(self, other OdgWriter) bool
```

###### `SetAutos`

```foundation
fn SetAutos(self, value Writer) void
```

###### `SetBody`

```foundation
fn SetBody(self, value XmlWriter) void
```

###### `SetColStyles`

```foundation
fn SetColStyles(self, value Map<String, String>) void
```

###### `SetCommon`

```foundation
fn SetCommon(self, value Writer) void
```

###### `SetDashes`

```foundation
fn SetDashes(self, value Set<String>) void
```

###### `SetDoc`

```foundation
fn SetDoc(self, value Document) void
```

###### `SetFlat`

```foundation
fn SetFlat(self, value bool) void
```

###### `SetGradientNames`

```foundation
fn SetGradientNames(self, value Map<String, String>) void
```

###### `SetGraphicNames`

```foundation
fn SetGraphicNames(self, value Map<String, String>) void
```

###### `SetLayerNames`

```foundation
fn SetLayerNames(self, value List<String>) void
```

###### `SetLayoutMasters`

```foundation
fn SetLayoutMasters(self, value Map<String, String>) void
```

###### `SetMarkers`

```foundation
fn SetMarkers(self, value Set<String>) void
```

###### `SetMasters`

```foundation
fn SetMasters(self, value Writer) void
```

###### `SetPageStyles`

```foundation
fn SetPageStyles(self, value Map<String, String>) void
```

###### `SetParaNames`

```foundation
fn SetParaNames(self, value Map<String, String>) void
```

###### `SetPicCount`

```foundation
fn SetPicCount(self, value i32) void
```

###### `SetPictures`

```foundation
fn SetPictures(self, value List<OdgPicture>) void
```

###### `SetRowStyles`

```foundation
fn SetRowStyles(self, value Map<String, String>) void
```

###### `SetSpanNames`

```foundation
fn SetSpanNames(self, value Map<String, String>) void
```

###### `SetStyleAutos`

```foundation
fn SetStyleAutos(self, value Writer) void
```

###### `ShapeNative`

```foundation
fn ShapeNative(self, s Shape) void
```

###### `SpanNames`

```foundation
fn SpanNames(self) Map<String, String>
```

###### `SpanStyle`

```foundation
fn SpanStyle(self, st Style, r TextRun) String
```

###### `StyleAutos`

```foundation
fn StyleAutos(self) Writer
```

###### `StyleAutosBlock`

```foundation
fn StyleAutosBlock(self) String
```

###### `StylesBlock`

```foundation
fn StylesBlock(self) String
```

###### `StylesXml`

```foundation
fn StylesXml(self) String
```

###### `WriteCommonDefs`

```foundation
fn WriteCommonDefs(self) void
```

###### `WriteConnector`

```foundation
fn WriteConnector(self, p Page, c Connector) void
```

###### `WriteCustom`

```foundation
fn WriteCustom(self, p Page, s Shape) void
```

###### `WriteImage`

```foundation
fn WriteImage(self, p Page, img ImageShape) void
```

###### `WriteItem`

```foundation
fn WriteItem(self, p Page, it Item) void
```

###### `WriteLine`

```foundation
fn WriteLine(self, line String) void
```

###### `WritePage`

```foundation
fn WritePage(self, p Page) void
```

###### `WritePath`

```foundation
fn WritePath(self, p Page, s PathShape) void
```

###### `WriteTable`

```foundation
fn WriteTable(self, p Page, t TableShape) void
```

###### `WriteText`

```foundation
fn WriteText(self, text String, st Style, withStyle bool, always bool, runs List<TextRun>) void
```

#### `Ora`

```foundation
struct Ora
```

Implements: `Handle<Ora>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Ora
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Ora) bool
```

#### `Page`

```foundation
struct Page
```

Implements: `Handle<Page>`.

##### Methods

###### `ActiveLayer`

```foundation
fn ActiveLayer(self) String
```

###### `AllItems`

```foundation
fn AllItems(self) List<Item>
```

###### `BackPage`

```foundation
fn BackPage(self) String
```

###### `BackRef`

```foundation
fn BackRef(self) Page
```

###### `Background`

```foundation
fn Background(self) String
```

###### `Clone`

```foundation
fn Clone(self) Page
```

###### `Comments`

```foundation
fn Comments(self) List<Comment>
```

###### `Connectors`

```foundation
fn Connectors(self) List<Connector>
```

###### `ConnectorsOf`

```foundation
fn ConnectorsOf(self, itemId String) List<Connector>
```

###### `ContentBounds`

```foundation
fn ContentBounds(self) Rect
```

###### `Duplicate`

```foundation
fn Duplicate(self) Page
```

###### `Find`

```foundation
fn Find(self, id String) Item
```

###### `FindLayer`

```foundation
fn FindLayer(self, id String) Layer
```

###### `FromWorld`

```foundation
fn FromWorld(self, v f64) f64
```

###### `GraphicsRef`

```foundation
fn GraphicsRef(self) List<DataGraphic>
```

###### `Guides`

```foundation
fn Guides(self) List<PageGuide>
```

###### `HasScale`

```foundation
fn HasScale(self) bool
```

###### `Height`

```foundation
fn Height(self) f64
```

###### `Hit`

```foundation
fn Hit(self, x f64, y f64, tolerance f64) Item
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsBackground`

```foundation
fn IsBackground(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `ItemLocked`

```foundation
fn ItemLocked(self, item Item) bool
```

###### `ItemPrintable`

```foundation
fn ItemPrintable(self, item Item) bool
```

###### `ItemVisible`

```foundation
fn ItemVisible(self, item Item) bool
```

###### `Items`

```foundation
fn Items(self) List<Item>
```

###### `JumpSize`

```foundation
fn JumpSize(self) f64
```

###### `JumpStyle`

```foundation
fn JumpStyle(self) JumpStyle
```

###### `JumpsVertical`

```foundation
fn JumpsVertical(self) bool
```

###### `LayerOf`

```foundation
fn LayerOf(self, item Item) Layer
```

###### `Layers`

```foundation
fn Layers(self) List<Layer>
```

###### `ListOf`

```foundation
fn ListOf(self, item Item) List<Item>
```

###### `MembersOf`

```foundation
fn MembersOf(self, container Shape) List<Shape>
```

###### `Name`

```foundation
fn Name(self) String
```

###### `ParentOf`

```foundation
fn ParentOf(self, item Item) Group
```

###### `PrintTilesX`

```foundation
fn PrintTilesX(self) i32
```

###### `PrintTilesY`

```foundation
fn PrintTilesY(self) i32
```

###### `PrintZoom`

```foundation
fn PrintZoom(self) f64
```

###### `Remove`

```foundation
fn Remove(self, item Item) void
```

###### `Same`

```foundation
fn Same(self, other Page) bool
```

###### `ScalePaper`

```foundation
fn ScalePaper(self) f64
```

###### `ScalePaperUnits`

```foundation
fn ScalePaperUnits(self) String
```

###### `ScaleRatio`

```foundation
fn ScaleRatio(self) f64
```

###### `ScaleUnits`

```foundation
fn ScaleUnits(self) String
```

###### `ScaleWorld`

```foundation
fn ScaleWorld(self) f64
```

###### `SetActiveLayer`

```foundation
fn SetActiveLayer(self, value String) void
```

###### `SetBackPage`

```foundation
fn SetBackPage(self, value String) void
```

###### `SetBackRef`

```foundation
fn SetBackRef(self, value Page) void
```

###### `SetBackground`

```foundation
fn SetBackground(self, value String) void
```

###### `SetComments`

```foundation
fn SetComments(self, value List<Comment>) void
```

###### `SetGraphicsRef`

```foundation
fn SetGraphicsRef(self, value List<DataGraphic>) void
```

###### `SetGuides`

```foundation
fn SetGuides(self, value List<PageGuide>) void
```

###### `SetHeight`

```foundation
fn SetHeight(self, value f64) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetIsBackground`

```foundation
fn SetIsBackground(self, value bool) void
```

###### `SetItems`

```foundation
fn SetItems(self, value List<Item>) void
```

###### `SetJumpSize`

```foundation
fn SetJumpSize(self, value f64) void
```

###### `SetJumpStyle`

```foundation
fn SetJumpStyle(self, value JumpStyle) void
```

###### `SetJumpsVertical`

```foundation
fn SetJumpsVertical(self, value bool) void
```

###### `SetLayers`

```foundation
fn SetLayers(self, value List<Layer>) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetPrintTilesX`

```foundation
fn SetPrintTilesX(self, value i32) void
```

###### `SetPrintTilesY`

```foundation
fn SetPrintTilesY(self, value i32) void
```

###### `SetPrintZoom`

```foundation
fn SetPrintZoom(self, value f64) void
```

###### `SetScalePaper`

```foundation
fn SetScalePaper(self, value f64) void
```

###### `SetScalePaperUnits`

```foundation
fn SetScalePaperUnits(self, value String) void
```

###### `SetScaleUnits`

```foundation
fn SetScaleUnits(self, value String) void
```

###### `SetScaleWorld`

```foundation
fn SetScaleWorld(self, value f64) void
```

###### `SetSnippets`

```foundation
fn SetSnippets(self, value List<Snippet>) void
```

###### `SetWidth`

```foundation
fn SetWidth(self, value f64) void
```

###### `Snippets`

```foundation
fn Snippets(self) List<Snippet>
```

###### `ToWorld`

```foundation
fn ToWorld(self, px f64) f64
```

###### `TopLevel`

```foundation
fn TopLevel(self, item Item) Item
```

###### `Width`

```foundation
fn Width(self) f64
```

#### `PageGuide`

```foundation
struct PageGuide
```

Implements: `Handle<PageGuide>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PageGuide
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Pos`

```foundation
fn Pos(self) f64
```

###### `Same`

```foundation
fn Same(self, other PageGuide) bool
```

###### `SetPos`

```foundation
fn SetPos(self, value f64) void
```

###### `SetVertical`

```foundation
fn SetVertical(self, value bool) void
```

###### `Vertical`

```foundation
fn Vertical(self) bool
```

#### `PathBoolean`

```foundation
struct PathBoolean
```

Implements: `Handle<PathBoolean>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PathBoolean
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other PathBoolean) bool
```

#### `PathData`

```foundation
struct PathData
```

Implements: `Handle<PathData>`.

##### Methods

###### `AddEllipse`

```foundation
fn AddEllipse(self, cx f64, cy f64, rx f64, ry f64) void
```

###### `AddPolygon`

```foundation
fn AddPolygon(self, pts List<Point>, closed bool) void
```

###### `AddRoundRect`

```foundation
fn AddRoundRect(self, x f64, y f64, w f64, h f64, r f64) void
```

###### `Append`

```foundation
fn Append(self, other PathData) void
```

###### `ArcTo`

```foundation
fn ArcTo(self, cx f64, cy f64, rx f64, ry f64, a1 f64, a2 f64, connect bool) void
```

###### `Bounds`

```foundation
fn Bounds(self) Rect
```

###### `Clone`

```foundation
fn Clone(self) PathData
```

###### `Close`

```foundation
fn Close(self) void
```

###### `Contains`

```foundation
fn Contains(self, px f64, py f64, evenOdd bool) bool
```

###### `ControlBounds`

```foundation
fn ControlBounds(self) Rect
```

###### `Copy`

```foundation
fn Copy(self) PathData
```

###### `CurveTo`

```foundation
fn CurveTo(self, x1 f64, y1 f64, x2 f64, y2 f64, x f64, y f64) void
```

###### `DistanceTo`

```foundation
fn DistanceTo(self, px f64, py f64) f64
```

###### `Flatten`

```foundation
fn Flatten(self, tolerance f64) List<Polygon>
```

###### `HasClosedSubpath`

```foundation
fn HasClosedSubpath(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsEmpty`

```foundation
fn IsEmpty(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LineTo`

```foundation
fn LineTo(self, x f64, y f64) void
```

###### `MoveTo`

```foundation
fn MoveTo(self, x f64, y f64) void
```

###### `NodeCount`

```foundation
fn NodeCount(self) i32
```

###### `Reverse`

```foundation
fn Reverse(self) void
```

###### `Same`

```foundation
fn Same(self, other PathData) bool
```

###### `Scale`

```foundation
fn Scale(self, sx f64, sy f64) void
```

###### `Segs`

```foundation
fn Segs(self) List<PathSeg>
```

###### `SetSegs`

```foundation
fn SetSegs(self, value List<PathSeg>) void
```

###### `SplitSubpaths`

```foundation
fn SplitSubpaths(self) List<PathData>
```

###### `SvgArc`

```foundation
fn SvgArc(self, x1 f64, y1 f64, rx f64, ry f64, angle f64, large bool, sweep bool, x2 f64, y2 f64) void
```

###### `ToCairo`

```foundation
fn ToCairo(self, cr Canvas) void
```

###### `ToSvg`

```foundation
fn ToSvg(self, decimals i32) String
```

###### `Transform`

```foundation
fn Transform(self, m Matrix) void
```

###### `Transformed`

```foundation
fn Transformed(self, m Matrix) PathData
```

###### `Translate`

```foundation
fn Translate(self, dx f64, dy f64) void
```

#### `PathScanner`

```foundation
struct PathScanner
```

Implements: `Handle<PathScanner>`.

##### Methods

###### `AtEnd`

```foundation
fn AtEnd(self) bool
```

###### `Clone`

```foundation
fn Clone(self) PathScanner
```

###### `Flag`

```foundation
fn Flag(self, &v f64) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Number`

```foundation
fn Number(self, &v f64) bool
```

###### `Peek`

```foundation
fn Peek(self) u8
```

###### `Pos`

```foundation
fn Pos(self) i32
```

###### `Same`

```foundation
fn Same(self, other PathScanner) bool
```

###### `SetPos`

```foundation
fn SetPos(self, value i32) void
```

###### `SetSrc`

```foundation
fn SetSrc(self, value String) void
```

###### `SkipWs`

```foundation
fn SkipWs(self) void
```

###### `Src`

```foundation
fn Src(self) String
```

#### `PathSeg`

```foundation
struct PathSeg
```

Implements: `Handle<PathSeg>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PathSeg
```

###### `Copy`

```foundation
fn Copy(self) PathSeg
```

###### `HandleMode`

```foundation
fn HandleMode(self) HandleMode
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Kind`

```foundation
fn Kind(self) SegKind
```

###### `Same`

```foundation
fn Same(self, other PathSeg) bool
```

###### `SetHandleMode`

```foundation
fn SetHandleMode(self, value HandleMode) void
```

###### `SetKind`

```foundation
fn SetKind(self, value SegKind) void
```

###### `SetX`

```foundation
fn SetX(self, value f64) void
```

###### `SetX1`

```foundation
fn SetX1(self, value f64) void
```

###### `SetX2`

```foundation
fn SetX2(self, value f64) void
```

###### `SetY`

```foundation
fn SetY(self, value f64) void
```

###### `SetY1`

```foundation
fn SetY1(self, value f64) void
```

###### `SetY2`

```foundation
fn SetY2(self, value f64) void
```

###### `X`

```foundation
fn X(self) f64
```

###### `X1`

```foundation
fn X1(self) f64
```

###### `X2`

```foundation
fn X2(self) f64
```

###### `Y`

```foundation
fn Y(self) f64
```

###### `Y1`

```foundation
fn Y1(self) f64
```

###### `Y2`

```foundation
fn Y2(self) f64
```

#### `PathShape`

```foundation
struct PathShape
```

Implements: `Handle<PathShape>`.

Fields:

- `Base Shape`

##### Methods

###### `Clone`

```foundation
fn Clone(self) PathShape
```

###### `Duplicate`

```foundation
fn Duplicate(self) Item
```

###### `Geometry`

```foundation
fn Geometry(self) Geometry
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsClosed`

```foundation
fn IsClosed(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LocalPath`

```foundation
fn LocalPath(self) PathData
```

###### `NaturalH`

```foundation
fn NaturalH(self) f64
```

###### `NaturalW`

```foundation
fn NaturalW(self) f64
```

###### `Normalize`

```foundation
fn Normalize(self) void
```

###### `PagePath`

```foundation
fn PagePath(self) PathData
```

###### `Path`

```foundation
fn Path(self) PathData
```

###### `Same`

```foundation
fn Same(self, other PathShape) bool
```

###### `SetNaturalH`

```foundation
fn SetNaturalH(self, value f64) void
```

###### `SetNaturalW`

```foundation
fn SetNaturalW(self, value f64) void
```

###### `SetPagePath`

```foundation
fn SetPagePath(self, pagePath PathData) void
```

###### `SetPath`

```foundation
fn SetPath(self, value PathData) void
```

#### `Pixels`

```foundation
struct Pixels
```

Implements: `Handle<Pixels>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Pixels
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Pixels) bool
```

#### `Point`

```foundation
struct Point
```

Fields:

- `X f64`
- `Y f64`

##### Methods

###### `Distance`

```foundation
fn Distance(self, o Point) f64
```

#### `Polygon`

```foundation
struct Polygon
```

Implements: `Handle<Polygon>`.

##### Methods

###### `Add`

```foundation
fn Add(self, x f64, y f64) void
```

###### `Area`

```foundation
fn Area(self) f64
```

###### `Clone`

```foundation
fn Clone(self) Polygon
```

###### `Closed`

```foundation
fn Closed(self) bool
```

###### `DropLast`

```foundation
fn DropLast(self) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Length`

```foundation
fn Length(self) f64
```

###### `Pts`

```foundation
fn Pts(self) List<Point>
```

###### `Same`

```foundation
fn Same(self, other Polygon) bool
```

###### `SetClosed`

```foundation
fn SetClosed(self, value bool) void
```

###### `SetPts`

```foundation
fn SetPts(self, value List<Point>) void
```

#### `Pptx`

```foundation
struct Pptx
```

Implements: `Handle<Pptx>`.

##### Methods

###### `AddMedia`

```foundation
fn AddMedia(self, data Octets, ext String) String
```

###### `AppProps`

```foundation
fn AppProps(self, slides i32) String
```

###### `Area`

```foundation
fn Area(self) Rect
```

###### `Build`

```foundation
fn Build(self, doc Document, slides List<PptxSlide>) Result<Octets, Fault>
```

###### `Clone`

```foundation
fn Clone(self) Pptx
```

###### `ColorEl`

```foundation
fn ColorEl(self, c String, opacity f64) void
```

###### `ContentTypes`

```foundation
fn ContentTypes(self, slides i32) String
```

###### `CoreProps`

```foundation
fn CoreProps(self, doc Document) String
```

###### `CustGeom`

```foundation
fn CustGeom(self, geo Geometry, sw f64, sh f64, parts List<GeomPart>) void
```

###### `Effects`

```foundation
fn Effects(self, st Style) void
```

###### `EmptyTreeOpen`

```foundation
fn EmptyTreeOpen(self) void
```

###### `Emu`

```foundation
fn Emu(self, px f64) String
```

###### `Ex`

```foundation
fn Ex(self, x f64) String
```

###### `Ey`

```foundation
fn Ey(self, y f64) String
```

###### `FillEl`

```foundation
fn FillEl(self, st Style, overrideColor Option<String>) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `K`

```foundation
fn K(self) f64
```

###### `Layout`

```foundation
fn Layout(self) String
```

###### `LayoutRels`

```foundation
fn LayoutRels(self) String
```

###### `LineEl`

```foundation
fn LineEl(self, st Style, arrows bool) void
```

###### `Master`

```foundation
fn Master(self) String
```

###### `MasterRels`

```foundation
fn MasterRels(self) String
```

###### `Media`

```foundation
fn Media(self) List<Octets>
```

###### `MediaExt`

```foundation
fn MediaExt(self) List<String>
```

###### `NativeShapes`

```foundation
fn NativeShapes(self) i32
```

###### `NeedsPicture`

```foundation
fn NeedsPicture(self, it Item) bool
```

###### `NextShape`

```foundation
fn NextShape(self) i32
```

###### `Nv`

```foundation
fn Nv(self, tag String, prTag String, it Item, fallback String) void
```

###### `Ox`

```foundation
fn Ox(self) f64
```

###### `Oy`

```foundation
fn Oy(self) f64
```

###### `Page`

```foundation
fn Page(self) Page
```

###### `PathEl`

```foundation
fn PathEl(self, path PathData, pw f64, ph f64, fill String, stroke bool, sx f64, sy f64, dx f64, dy f64) void
```

###### `Pic`

```foundation
fn Pic(self, it Item, rid String, r Rect, rotation f64, fh bool, fv bool) void
```

###### `PictureFallback`

```foundation
fn PictureFallback(self, it Item) void
```

###### `PictureShapes`

```foundation
fn PictureShapes(self) i32
```

###### `Presentation`

```foundation
fn Presentation(self, slides i32) String
```

###### `PresentationRels`

```foundation
fn PresentationRels(self, slides i32) String
```

###### `Pt`

```foundation
fn Pt(self, x f64, y f64) void
```

###### `RootRels`

```foundation
fn RootRels(self) String
```

###### `RunProps`

```foundation
fn RunProps(self, tag String, st Style, r TextRun) void
```

###### `Same`

```foundation
fn Same(self, other Pptx) bool
```

###### `SetArea`

```foundation
fn SetArea(self, value Rect) void
```

###### `SetK`

```foundation
fn SetK(self, value f64) void
```

###### `SetMedia`

```foundation
fn SetMedia(self, value List<Octets>) void
```

###### `SetMediaExt`

```foundation
fn SetMediaExt(self, value List<String>) void
```

###### `SetNativeShapes`

```foundation
fn SetNativeShapes(self, value i32) void
```

###### `SetNextShape`

```foundation
fn SetNextShape(self, value i32) void
```

###### `SetOx`

```foundation
fn SetOx(self, value f64) void
```

###### `SetOy`

```foundation
fn SetOy(self, value f64) void
```

###### `SetPage`

```foundation
fn SetPage(self, value Page) void
```

###### `SetPictureShapes`

```foundation
fn SetPictureShapes(self, value i32) void
```

###### `SetSlideRels`

```foundation
fn SetSlideRels(self, value List<String>) void
```

###### `SetW`

```foundation
fn SetW(self, value XmlWriter) void
```

###### `SlideRels`

```foundation
fn SlideRels(self) List<String>
```

###### `Solid`

```foundation
fn Solid(self, c String, opacity f64) void
```

###### `TextBody`

```foundation
fn TextBody(self, it Item, text String, st Style, insetBox Option<Rect>, boxW f64, boxH f64, lineLabel bool) void
```

###### `TextBox`

```foundation
fn TextBox(self, it Item, text String, st Style, r Rect, label bool) void
```

###### `Theme`

```foundation
fn Theme(self) String
```

###### `W`

```foundation
fn W(self) XmlWriter
```

###### `WriteConnector`

```foundation
fn WriteConnector(self, c Connector) void
```

###### `WriteGroup`

```foundation
fn WriteGroup(self, g Group) void
```

###### `WriteImage`

```foundation
fn WriteImage(self, img ImageShape) void
```

###### `WriteItem`

```foundation
fn WriteItem(self, it Item) void
```

###### `WritePageItems`

```foundation
fn WritePageItems(self, p Page) void
```

###### `WriteShape`

```foundation
fn WriteShape(self, s Shape) void
```

###### `WriteSlide`

```foundation
fn WriteSlide(self, s PptxSlide) String
```

###### `WriteTable`

```foundation
fn WriteTable(self, t TableShape) void
```

###### `Xfrm`

```foundation
fn Xfrm(self, tag String, s Shape) void
```

#### `PptxSlide`

```foundation
struct PptxSlide
```

Implements: `Handle<PptxSlide>`.

##### Methods

###### `Area`

```foundation
fn Area(self) Rect
```

###### `Clone`

```foundation
fn Clone(self) PptxSlide
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Page`

```foundation
fn Page(self) Page
```

###### `Same`

```foundation
fn Same(self, other PptxSlide) bool
```

###### `SetArea`

```foundation
fn SetArea(self, value Rect) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetPage`

```foundation
fn SetPage(self, value Page) void
```

#### `ProcessMap`

```foundation
struct ProcessMap
```

Implements: `Handle<ProcessMap>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ProcessMap
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdCol`

```foundation
fn IdCol(self) i32
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LabelCol`

```foundation
fn LabelCol(self) i32
```

###### `LaneCol`

```foundation
fn LaneCol(self) i32
```

###### `NextCol`

```foundation
fn NextCol(self) i32
```

###### `Same`

```foundation
fn Same(self, other ProcessMap) bool
```

###### `SetIdCol`

```foundation
fn SetIdCol(self, value i32) void
```

###### `SetLabelCol`

```foundation
fn SetLabelCol(self, value i32) void
```

###### `SetLaneCol`

```foundation
fn SetLaneCol(self, value i32) void
```

###### `SetNextCol`

```foundation
fn SetNextCol(self, value i32) void
```

###### `SetTextCol`

```foundation
fn SetTextCol(self, value i32) void
```

###### `SetTypeCol`

```foundation
fn SetTypeCol(self, value i32) void
```

###### `TextCol`

```foundation
fn TextCol(self) i32
```

###### `TypeCol`

```foundation
fn TypeCol(self) i32
```

#### `Raster`

```foundation
struct Raster
```

Implements: `Handle<Raster>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Raster
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Raster) bool
```

#### `RasterItem`

```foundation
struct RasterItem
```

Implements: `Handle<RasterItem>`.

Fields:

- `Base ImageShape`

##### Methods

###### `Clone`

```foundation
fn Clone(self) RasterItem
```

###### `Detach`

```foundation
fn Detach(self) void
```

###### `Dirty`

```foundation
fn Dirty(self) bool
```

###### `Duplicate`

```foundation
fn Duplicate(self) Item
```

###### `FromPixel`

```foundation
fn FromPixel(self, qx f64, qy f64) Point
```

###### `Hit`

```foundation
fn Hit(self, px f64, py f64, tolerance f64) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `PixelH`

```foundation
fn PixelH(self) i32
```

###### `PixelScale`

```foundation
fn PixelScale(self) f64
```

###### `PixelW`

```foundation
fn PixelW(self) i32
```

###### `Pixels`

```foundation
fn Pixels(self) Picture
```

###### `Same`

```foundation
fn Same(self, other RasterItem) bool
```

###### `SetDirty`

```foundation
fn SetDirty(self, value bool) void
```

###### `SetSurface`

```foundation
fn SetSurface(self, value Picture) void
```

###### `Surface`

```foundation
fn Surface(self) Picture
```

###### `Sync`

```foundation
fn Sync(self) void
```

###### `ToPixel`

```foundation
fn ToPixel(self, px f64, py f64) Point
```

#### `RasterSelection`

```foundation
struct RasterSelection
```

Implements: `Handle<RasterSelection>`.

##### Methods

###### `At`

```foundation
fn At(self, x i32, y i32) u8
```

###### `Bounds`

```foundation
fn Bounds(self, &bx i32, &by i32, &bw i32, &bh i32) bool
```

###### `Bytes`

```foundation
fn Bytes(self) Octets
```

###### `ClearPixels`

```foundation
fn ClearPixels(self, layer Picture) void
```

###### `Clone`

```foundation
fn Clone(self) RasterSelection
```

###### `Combine`

```foundation
fn Combine(self, path PathData, op SelectOp) void
```

###### `Copy`

```foundation
fn Copy(self) RasterSelection
```

###### `Extract`

```foundation
fn Extract(self, layer Picture, &bx i32, &by i32) Picture
```

###### `H`

```foundation
fn H(self) i32
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Invert`

```foundation
fn Invert(self) void
```

###### `IsEmpty`

```foundation
fn IsEmpty(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Mask`

```foundation
fn Mask(self) Picture
```

###### `Outlines`

```foundation
fn Outlines(self) List<PathData>
```

###### `Same`

```foundation
fn Same(self, other RasterSelection) bool
```

###### `SelectAll`

```foundation
fn SelectAll(self) void
```

###### `SetH`

```foundation
fn SetH(self, value i32) void
```

###### `SetMask`

```foundation
fn SetMask(self, value Picture) void
```

###### `SetOutlines`

```foundation
fn SetOutlines(self, value List<PathData>) void
```

###### `SetW`

```foundation
fn SetW(self, value i32) void
```

###### `W`

```foundation
fn W(self) i32
```

#### `Rect`

```foundation
struct Rect
```

Fields:

- `X f64`
- `Y f64`
- `W f64`
- `H f64`

##### Methods

###### `Contains`

```foundation
fn Contains(self, px f64, py f64) bool
```

###### `ContainsRect`

```foundation
fn ContainsRect(self, o Rect) bool
```

###### `Cx`

```foundation
fn Cx(self) f64
```

###### `Cy`

```foundation
fn Cy(self) f64
```

###### `Include`

```foundation
fn Include(self, px f64, py f64) Rect
```

###### `Inflate`

```foundation
fn Inflate(self, d f64) Rect
```

###### `Intersects`

```foundation
fn Intersects(self, o Rect) bool
```

###### `IsEmpty`

```foundation
fn IsEmpty(self) bool
```

###### `Union`

```foundation
fn Union(self, o Rect) Rect
```

###### `X2`

```foundation
fn X2(self) f64
```

###### `Y2`

```foundation
fn Y2(self) f64
```

#### `RefreshResult`

```foundation
struct RefreshResult
```

Implements: `Handle<RefreshResult>`.

##### Methods

###### `Added`

```foundation
fn Added(self) i32
```

###### `Clone`

```foundation
fn Clone(self) RefreshResult
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Missing`

```foundation
fn Missing(self) i32
```

###### `Removed`

```foundation
fn Removed(self) i32
```

###### `Same`

```foundation
fn Same(self, other RefreshResult) bool
```

###### `SetAdded`

```foundation
fn SetAdded(self, value i32) void
```

###### `SetMissing`

```foundation
fn SetMissing(self, value i32) void
```

###### `SetRemoved`

```foundation
fn SetRemoved(self, value i32) void
```

###### `SetUnchanged`

```foundation
fn SetUnchanged(self, value i32) void
```

###### `SetUpdated`

```foundation
fn SetUpdated(self, value i32) void
```

###### `Unchanged`

```foundation
fn Unchanged(self) i32
```

###### `Updated`

```foundation
fn Updated(self) i32
```

#### `RenderOptions`

```foundation
struct RenderOptions
```

Implements: `Handle<RenderOptions>`.

##### Methods

###### `Background`

```foundation
fn Background(self) bool
```

###### `Clone`

```foundation
fn Clone(self) RenderOptions
```

###### `Decorations`

```foundation
fn Decorations(self) bool
```

###### `Doc`

```foundation
fn Doc(self) Document
```

###### `DrawHiddenText`

```foundation
fn DrawHiddenText(self) bool
```

###### `EditingId`

```foundation
fn EditingId(self) Option<String>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Jumps`

```foundation
fn Jumps(self) JumpMap
```

###### `Print`

```foundation
fn Print(self) bool
```

###### `Same`

```foundation
fn Same(self, other RenderOptions) bool
```

###### `SetBackground`

```foundation
fn SetBackground(self, value bool) void
```

###### `SetDecorations`

```foundation
fn SetDecorations(self, value bool) void
```

###### `SetDoc`

```foundation
fn SetDoc(self, value Document) void
```

###### `SetDrawHiddenText`

```foundation
fn SetDrawHiddenText(self, value bool) void
```

###### `SetEditingId`

```foundation
fn SetEditingId(self, value Option<String>) void
```

###### `SetJumps`

```foundation
fn SetJumps(self, value JumpMap) void
```

###### `SetPrint`

```foundation
fn SetPrint(self, value bool) void
```

###### `SetSpelling`

```foundation
fn SetSpelling(self, value bool) void
```

###### `Spelling`

```foundation
fn Spelling(self) bool
```

#### `Renderer`

```foundation
struct Renderer
```

Implements: `Handle<Renderer>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Renderer
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Renderer) bool
```

#### `Rgba`

```foundation
struct Rgba
```

Fields:

- `R f64`
- `G f64`
- `B f64`
- `A f64`

##### Methods

###### `Apply`

```foundation
fn Apply(self, cr Canvas, opacity f64) void
```

#### `Router`

```foundation
struct Router
```

Implements: `Handle<Router>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Router
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Router) bool
```

#### `RouterNode`

```foundation
struct RouterNode
```

Implements: `Handle<RouterNode>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) RouterNode
```

###### `Dir`

```foundation
fn Dir(self) i32
```

###### `F`

```foundation
fn F(self) f64
```

###### `G`

```foundation
fn G(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Prev`

```foundation
fn Prev(self) RouterNode
```

###### `Same`

```foundation
fn Same(self, other RouterNode) bool
```

###### `SetDir`

```foundation
fn SetDir(self, value i32) void
```

###### `SetF`

```foundation
fn SetF(self, value f64) void
```

###### `SetG`

```foundation
fn SetG(self, value f64) void
```

###### `SetPrev`

```foundation
fn SetPrev(self, value RouterNode) void
```

###### `SetXi`

```foundation
fn SetXi(self, value i32) void
```

###### `SetYi`

```foundation
fn SetYi(self, value i32) void
```

###### `Xi`

```foundation
fn Xi(self) i32
```

###### `Yi`

```foundation
fn Yi(self) i32
```

#### `Shape`

```foundation
struct Shape
```

Implements: `Handle<Shape>`.

Fields:

- `Base Item`

##### Methods

###### `Bounds`

```foundation
fn Bounds(self) Rect
```

###### `Box`

```foundation
fn Box(self) Rect
```

###### `CalloutTarget`

```foundation
fn CalloutTarget(self) String
```

###### `Clone`

```foundation
fn Clone(self) Shape
```

###### `CopyShape`

```foundation
fn CopyShape(self, dst Shape) void
```

###### `CustomPorts`

```foundation
fn CustomPorts(self) List<Point>
```

###### `Cx`

```foundation
fn Cx(self) f64
```

###### `Cy`

```foundation
fn Cy(self) f64
```

###### `Duplicate`

```foundation
fn Duplicate(self) Item
```

###### `FlipH`

```foundation
fn FlipH(self) bool
```

###### `FlipV`

```foundation
fn FlipV(self) bool
```

###### `Geometry`

```foundation
fn Geometry(self) Geometry
```

###### `H`

```foundation
fn H(self) f64
```

###### `Hit`

```foundation
fn Hit(self, px f64, py f64, tolerance f64) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsContainer`

```foundation
fn IsContainer(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Kind`

```foundation
fn Kind(self) String
```

###### `MoveBy`

```foundation
fn MoveBy(self, dx f64, dy f64) void
```

###### `Outline`

```foundation
fn Outline(self) PathData
```

###### `PageOutline`

```foundation
fn PageOutline(self) PathData
```

###### `PortDirection`

```foundation
fn PortDirection(self, i i32) Point
```

###### `PortPoint`

```foundation
fn PortPoint(self, i i32) Point
```

###### `Ports`

```foundation
fn Ports(self) List<Point>
```

###### `Rotation`

```foundation
fn Rotation(self) f64
```

###### `Same`

```foundation
fn Same(self, other Shape) bool
```

###### `SetBounds`

```foundation
fn SetBounds(self, r Rect) void
```

###### `SetCalloutTarget`

```foundation
fn SetCalloutTarget(self, value String) void
```

###### `SetCustomPorts`

```foundation
fn SetCustomPorts(self, value List<Point>) void
```

###### `SetFlipH`

```foundation
fn SetFlipH(self, value bool) void
```

###### `SetFlipV`

```foundation
fn SetFlipV(self, value bool) void
```

###### `SetH`

```foundation
fn SetH(self, value f64) void
```

###### `SetKind`

```foundation
fn SetKind(self, value String) void
```

###### `SetRotation`

```foundation
fn SetRotation(self, value f64) void
```

###### `SetW`

```foundation
fn SetW(self, value f64) void
```

###### `SetX`

```foundation
fn SetX(self, value f64) void
```

###### `SetY`

```foundation
fn SetY(self, value f64) void
```

###### `ToLocal`

```foundation
fn ToLocal(self, px f64, py f64) Point
```

###### `ToPage`

```foundation
fn ToPage(self, lx f64, ly f64) Point
```

###### `Transform`

```foundation
fn Transform(self) Matrix
```

###### `W`

```foundation
fn W(self) f64
```

###### `X`

```foundation
fn X(self) f64
```

###### `Y`

```foundation
fn Y(self) f64
```

#### `ShapeLibrary`

```foundation
struct ShapeLibrary
```

Implements: `Handle<ShapeLibrary>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ShapeLibrary
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other ShapeLibrary) bool
```

#### `ShapeOps`

```foundation
struct ShapeOps
```

Implements: `Handle<ShapeOps>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ShapeOps
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other ShapeOps) bool
```

#### `ShapeReport`

```foundation
struct ShapeReport
```

Implements: `Handle<ShapeReport>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ShapeReport
```

###### `Header`

```foundation
fn Header(self) List<String>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Rows`

```foundation
fn Rows(self) List<List<String>>
```

###### `Same`

```foundation
fn Same(self, other ShapeReport) bool
```

###### `SetHeader`

```foundation
fn SetHeader(self, value List<String>) void
```

###### `SetRows`

```foundation
fn SetRows(self, value List<List<String>>) void
```

###### `SetSummaryRows`

```foundation
fn SetSummaryRows(self, value Set<i32>) void
```

###### `SetTitle`

```foundation
fn SetTitle(self, value String) void
```

###### `SummaryRows`

```foundation
fn SummaryRows(self) Set<i32>
```

###### `Title`

```foundation
fn Title(self) String
```

###### `ToCsv`

```foundation
fn ToCsv(self) String
```

###### `ToHtml`

```foundation
fn ToHtml(self) String
```

###### `ToTable`

```foundation
fn ToTable(self) TableShape
```

#### `ShapeSheet`

```foundation
struct ShapeSheet
```

Implements: `Handle<ShapeSheet>`.

##### Methods

###### `Cells`

```foundation
fn Cells(self) List<SheetCell>
```

###### `Clone`

```foundation
fn Clone(self) ShapeSheet
```

###### `Copy`

```foundation
fn Copy(self) ShapeSheet
```

###### `EnsureSection`

```foundation
fn EnsureSection(self, name String, ix i32) SheetSection
```

###### `GetCell`

```foundation
fn GetCell(self, n String) SheetCell
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsEmpty`

```foundation
fn IsEmpty(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Nested`

```foundation
fn Nested(self) bool
```

###### `Ppi`

```foundation
fn Ppi(self) f64
```

###### `Same`

```foundation
fn Same(self, other ShapeSheet) bool
```

###### `Section`

```foundation
fn Section(self, name String, ix i32) SheetSection
```

###### `Sections`

```foundation
fn Sections(self) List<SheetSection>
```

###### `SectionsNamed`

```foundation
fn SectionsNamed(self, name String) List<SheetSection>
```

###### `SetCell`

```foundation
fn SetCell(self, n String, valueValue String, formula Option<String>, unit Option<String>) SheetCell
```

###### `SetCells`

```foundation
fn SetCells(self, value List<SheetCell>) void
```

###### `SetNested`

```foundation
fn SetNested(self, value bool) void
```

###### `SetPpi`

```foundation
fn SetPpi(self, value f64) void
```

###### `SetSections`

```foundation
fn SetSections(self, value List<SheetSection>) void
```

###### `SetSheetId`

```foundation
fn SetSheetId(self, value i32) void
```

###### `SheetId`

```foundation
fn SheetId(self) i32
```

###### `Write`

```foundation
fn Write(self, w XmlWriter) void
```

#### `SheetCell`

```foundation
struct SheetCell
```

Implements: `Handle<SheetCell>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) SheetCell
```

###### `Copy`

```foundation
fn Copy(self) SheetCell
```

###### `Formula`

```foundation
fn Formula(self) Option<String>
```

###### `HasFormula`

```foundation
fn HasFormula(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Inherited`

```foundation
fn Inherited(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Number`

```foundation
fn Number(self, fallback f64) f64
```

###### `Same`

```foundation
fn Same(self, other SheetCell) bool
```

###### `SetFormula`

```foundation
fn SetFormula(self, value Option<String>) void
```

###### `SetInherited`

```foundation
fn SetInherited(self, value bool) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetUnit`

```foundation
fn SetUnit(self, value Option<String>) void
```

###### `SetValue`

```foundation
fn SetValue(self, value String) void
```

###### `Unit`

```foundation
fn Unit(self) Option<String>
```

###### `Value`

```foundation
fn Value(self) String
```

#### `SheetContext`

```foundation
struct SheetContext
```

Implements: `Handle<SheetContext>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) SheetContext
```

###### `Depth`

```foundation
fn Depth(self) i32
```

###### `EvaluateAll`

```foundation
fn EvaluateAll(self) bool
```

###### `HOverride`

```foundation
fn HOverride(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Item`

```foundation
fn Item(self) Item
```

###### `Memo`

```foundation
fn Memo(self) Map<String, SheetValue>
```

###### `Page`

```foundation
fn Page(self) Page
```

###### `Ppi`

```foundation
fn Ppi(self) f64
```

###### `Same`

```foundation
fn Same(self, other SheetContext) bool
```

###### `SetDepth`

```foundation
fn SetDepth(self, value i32) void
```

###### `SetEvaluateAll`

```foundation
fn SetEvaluateAll(self, value bool) void
```

###### `SetHOverride`

```foundation
fn SetHOverride(self, value f64) void
```

###### `SetItem`

```foundation
fn SetItem(self, value Item) void
```

###### `SetMemo`

```foundation
fn SetMemo(self, value Map<String, SheetValue>) void
```

###### `SetPage`

```foundation
fn SetPage(self, value Page) void
```

###### `SetSheet`

```foundation
fn SetSheet(self, value ShapeSheet) void
```

###### `SetVisiting`

```foundation
fn SetVisiting(self, value Set<String>) void
```

###### `SetWOverride`

```foundation
fn SetWOverride(self, value f64) void
```

###### `Sheet`

```foundation
fn Sheet(self) ShapeSheet
```

###### `Visiting`

```foundation
fn Visiting(self) Set<String>
```

###### `WOverride`

```foundation
fn WOverride(self) f64
```

#### `SheetEval`

```foundation
struct SheetEval
```

Implements: `Handle<SheetEval>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) SheetEval
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other SheetEval) bool
```

#### `SheetFormulaParser`

```foundation
struct SheetFormulaParser
```

Implements: `Handle<SheetFormulaParser>`.

##### Methods

###### `Accept`

```foundation
fn Accept(self, tok String) bool
```

###### `Add`

```foundation
fn Add(self) SheetNode
```

###### `Bin`

```foundation
fn Bin(self, op String, a SheetNode, b SheetNode) SheetNode
```

###### `Clone`

```foundation
fn Clone(self) SheetFormulaParser
```

###### `Concat`

```foundation
fn Concat(self) SheetNode
```

###### `Expr`

```foundation
fn Expr(self) SheetNode
```

###### `Failed`

```foundation
fn Failed(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Mul`

```foundation
fn Mul(self) SheetNode
```

###### `Pos`

```foundation
fn Pos(self) i32
```

###### `Power`

```foundation
fn Power(self) SheetNode
```

###### `Primary`

```foundation
fn Primary(self) SheetNode
```

###### `S`

```foundation
fn S(self) String
```

###### `Same`

```foundation
fn Same(self, other SheetFormulaParser) bool
```

###### `SetFailed`

```foundation
fn SetFailed(self, value bool) void
```

###### `SetPos`

```foundation
fn SetPos(self, value i32) void
```

###### `SetS`

```foundation
fn SetS(self, value String) void
```

###### `Unary`

```foundation
fn Unary(self) SheetNode
```

###### `Ws`

```foundation
fn Ws(self) void
```

#### `SheetNode`

```foundation
struct SheetNode
```

Implements: `Handle<SheetNode>`.

##### Methods

###### `Args`

```foundation
fn Args(self) List<SheetNode>
```

###### `Clone`

```foundation
fn Clone(self) SheetNode
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Kind`

```foundation
fn Kind(self) SheetNodeKind
```

###### `Num`

```foundation
fn Num(self) f64
```

###### `Same`

```foundation
fn Same(self, other SheetNode) bool
```

###### `SetArgs`

```foundation
fn SetArgs(self, value List<SheetNode>) void
```

###### `SetKind`

```foundation
fn SetKind(self, value SheetNodeKind) void
```

###### `SetNum`

```foundation
fn SetNum(self, value f64) void
```

###### `SetText`

```foundation
fn SetText(self, value String) void
```

###### `Text`

```foundation
fn Text(self) String
```

#### `SheetRow`

```foundation
struct SheetRow
```

Implements: `Handle<SheetRow>`.

##### Methods

###### `Cells`

```foundation
fn Cells(self) List<SheetCell>
```

###### `Clone`

```foundation
fn Clone(self) SheetRow
```

###### `Copy`

```foundation
fn Copy(self) SheetRow
```

###### `Deleted`

```foundation
fn Deleted(self) bool
```

###### `GetCell`

```foundation
fn GetCell(self, n String) SheetCell
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Ix`

```foundation
fn Ix(self) i32
```

###### `Kind`

```foundation
fn Kind(self) Option<String>
```

###### `Name`

```foundation
fn Name(self) Option<String>
```

###### `Same`

```foundation
fn Same(self, other SheetRow) bool
```

###### `SetCell`

```foundation
fn SetCell(self, n String, valueValue String, formula Option<String>, unit Option<String>) SheetCell
```

###### `SetCells`

```foundation
fn SetCells(self, value List<SheetCell>) void
```

###### `SetDeleted`

```foundation
fn SetDeleted(self, value bool) void
```

###### `SetIx`

```foundation
fn SetIx(self, value i32) void
```

###### `SetKind`

```foundation
fn SetKind(self, value Option<String>) void
```

###### `SetName`

```foundation
fn SetName(self, value Option<String>) void
```

#### `SheetSection`

```foundation
struct SheetSection
```

Implements: `Handle<SheetSection>`.

##### Methods

###### `Cells`

```foundation
fn Cells(self) List<SheetCell>
```

###### `Clone`

```foundation
fn Clone(self) SheetSection
```

###### `Copy`

```foundation
fn Copy(self) SheetSection
```

###### `GetCell`

```foundation
fn GetCell(self, n String) SheetCell
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Ix`

```foundation
fn Ix(self) i32
```

###### `Name`

```foundation
fn Name(self) String
```

###### `RowAt`

```foundation
fn RowAt(self, ix i32) SheetRow
```

###### `RowNamed`

```foundation
fn RowNamed(self, n String) SheetRow
```

###### `Rows`

```foundation
fn Rows(self) List<SheetRow>
```

###### `Same`

```foundation
fn Same(self, other SheetSection) bool
```

###### `SetCells`

```foundation
fn SetCells(self, value List<SheetCell>) void
```

###### `SetIx`

```foundation
fn SetIx(self, value i32) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetRows`

```foundation
fn SetRows(self, value List<SheetRow>) void
```

#### `SheetShape`

```foundation
struct SheetShape
```

Implements: `Handle<SheetShape>`.

Fields:

- `Base Shape`

##### Methods

###### `Clone`

```foundation
fn Clone(self) SheetShape
```

###### `Duplicate`

```foundation
fn Duplicate(self) Item
```

###### `Geometry`

```foundation
fn Geometry(self) Geometry
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other SheetShape) bool
```

#### `SheetValue`

```foundation
struct SheetValue
```

Implements: `Handle<SheetValue>`.

##### Methods

###### `AsBool`

```foundation
fn AsBool(self) bool
```

###### `AsNumber`

```foundation
fn AsNumber(self) f64
```

###### `AsString`

```foundation
fn AsString(self) String
```

###### `Clone`

```foundation
fn Clone(self) SheetValue
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `IsText`

```foundation
fn IsText(self) bool
```

###### `Num`

```foundation
fn Num(self) f64
```

###### `Same`

```foundation
fn Same(self, other SheetValue) bool
```

###### `SetIsText`

```foundation
fn SetIsText(self, value bool) void
```

###### `SetNum`

```foundation
fn SetNum(self, value f64) void
```

###### `SetStr`

```foundation
fn SetStr(self, value String) void
```

###### `Str`

```foundation
fn Str(self) String
```

#### `Snapshot`

```foundation
struct Snapshot
```

Implements: `Handle<Snapshot>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Snapshot
```

###### `DataGraphics`

```foundation
fn DataGraphics(self) List<DataGraphic>
```

###### `DataSources`

```foundation
fn DataSources(self) List<DataSource>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Label`

```foundation
fn Label(self) String
```

###### `Mergeable`

```foundation
fn Mergeable(self) bool
```

###### `PageIndex`

```foundation
fn PageIndex(self) i32
```

###### `Pages`

```foundation
fn Pages(self) List<Page>
```

###### `Same`

```foundation
fn Same(self, other Snapshot) bool
```

###### `Selection`

```foundation
fn Selection(self) List<String>
```

###### `SetDataGraphics`

```foundation
fn SetDataGraphics(self, value List<DataGraphic>) void
```

###### `SetDataSources`

```foundation
fn SetDataSources(self, value List<DataSource>) void
```

###### `SetLabel`

```foundation
fn SetLabel(self, value String) void
```

###### `SetMergeable`

```foundation
fn SetMergeable(self, value bool) void
```

###### `SetPageIndex`

```foundation
fn SetPageIndex(self, value i32) void
```

###### `SetPages`

```foundation
fn SetPages(self, value List<Page>) void
```

###### `SetSelection`

```foundation
fn SetSelection(self, value List<String>) void
```

###### `SetThemeId`

```foundation
fn SetThemeId(self, value String) void
```

###### `SetThemeVariant`

```foundation
fn SetThemeVariant(self, value i32) void
```

###### `SetTime`

```foundation
fn SetTime(self, value i64) void
```

###### `ThemeId`

```foundation
fn ThemeId(self) String
```

###### `ThemeVariant`

```foundation
fn ThemeVariant(self) i32
```

###### `Time`

```foundation
fn Time(self) i64
```

#### `Snippet`

```foundation
struct Snippet
```

Implements: `Handle<Snippet>`.

##### Methods

###### `Area`

```foundation
fn Area(self) Rect
```

###### `Clone`

```foundation
fn Clone(self) Snippet
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Same`

```foundation
fn Same(self, other Snippet) bool
```

###### `SetArea`

```foundation
fn SetArea(self, value Rect) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

#### `SpellFunc`

```foundation
struct SpellFunc
```

Implements: `Handle<SpellFunc>`.

##### Methods

###### `Call`

```foundation
fn Call(self, word String) bool
```

###### `Clone`

```foundation
fn Clone(self) SpellFunc
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other SpellFunc) bool
```

#### `Stabilizer`

```foundation
struct Stabilizer
```

Implements: `Handle<Stabilizer>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Stabilizer
```

###### `Factor`

```foundation
fn Factor(self) f64
```

###### `Finish`

```foundation
fn Finish(self) List<Point>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Pressure`

```foundation
fn Pressure(self) f64
```

###### `Push`

```foundation
fn Push(self, x f64, y f64, p f64, &ox f64, &oy f64, &op f64) void
```

###### `Rp`

```foundation
fn Rp(self) f64
```

###### `Rx`

```foundation
fn Rx(self) f64
```

###### `Ry`

```foundation
fn Ry(self) f64
```

###### `Same`

```foundation
fn Same(self, other Stabilizer) bool
```

###### `SetRp`

```foundation
fn SetRp(self, value f64) void
```

###### `SetRx`

```foundation
fn SetRx(self, value f64) void
```

###### `SetRy`

```foundation
fn SetRy(self, value f64) void
```

###### `SetSp`

```foundation
fn SetSp(self, value f64) void
```

###### `SetStarted`

```foundation
fn SetStarted(self, value bool) void
```

###### `SetStrength`

```foundation
fn SetStrength(self, value f64) void
```

###### `SetSx`

```foundation
fn SetSx(self, value f64) void
```

###### `SetSy`

```foundation
fn SetSy(self, value f64) void
```

###### `Sp`

```foundation
fn Sp(self) f64
```

###### `Started`

```foundation
fn Started(self) bool
```

###### `Strength`

```foundation
fn Strength(self) f64
```

###### `Sx`

```foundation
fn Sx(self) f64
```

###### `Sy`

```foundation
fn Sy(self) f64
```

#### `StencilDef`

```foundation
struct StencilDef
```

Implements: `Handle<StencilDef>`.

##### Methods

###### `ApplyDefaults`

```foundation
fn ApplyDefaults(self, st Style) void
```

###### `AsContainer`

```foundation
fn AsContainer(self) StencilDef
```

###### `Aspect`

```foundation
fn Aspect(self) bool
```

###### `Below`

```foundation
fn Below(self) bool
```

###### `Box`

```foundation
fn Box(self, vw f64, vh f64) StencilDef
```

###### `Build`

```foundation
fn Build(self, w f64, h f64, st Style) Geometry
```

###### `Category`

```foundation
fn Category(self) String
```

###### `Clone`

```foundation
fn Clone(self) StencilDef
```

###### `Container`

```foundation
fn Container(self) bool
```

###### `Dark`

```foundation
fn Dark(self, d String) StencilDef
```

###### `Defaults`

```foundation
fn Defaults(self, serializedStyle String) StencilDef
```

###### `Entry`

```foundation
fn Entry(self) LibEntry
```

###### `Fill`

```foundation
fn Fill(self, d String) StencilDef
```

###### `Glyph`

```foundation
fn Glyph(self, d String, color String) StencilDef
```

###### `GlyphLine`

```foundation
fn GlyphLine(self, d String, color String) StencilDef
```

###### `H`

```foundation
fn H(self) f64
```

###### `Icon`

```foundation
fn Icon(self) StencilDef
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Ink`

```foundation
fn Ink(self, d String, color String) StencilDef
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Keywords`

```foundation
fn Keywords(self) String
```

###### `Kind`

```foundation
fn Kind(self) String
```

###### `Label`

```foundation
fn Label(self, x f64, y f64, w f64, h f64) StencilDef
```

###### `LabelBelow`

```foundation
fn LabelBelow(self) StencilDef
```

###### `Line`

```foundation
fn Line(self, d String) StencilDef
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Part`

```foundation
fn Part(self, d String, mode PartMode, color Option<String>, fixed bool) StencilDef
```

###### `Parts`

```foundation
fn Parts(self) List<StencilPart>
```

###### `Placement`

```foundation
fn Placement(self, w f64, h f64, fixed bool) Matrix
```

###### `Port`

```foundation
fn Port(self, x f64, y f64) StencilDef
```

###### `Ports`

```foundation
fn Ports(self) List<Point>
```

###### `PortsBox`

```foundation
fn PortsBox(self) StencilDef
```

###### `PortsEight`

```foundation
fn PortsEight(self) StencilDef
```

###### `RealSize`

```foundation
fn RealSize(self, size String) StencilDef
```

###### `Same`

```foundation
fn Same(self, other StencilDef) bool
```

###### `SetAspect`

```foundation
fn SetAspect(self, value bool) void
```

###### `SetBelow`

```foundation
fn SetBelow(self, value bool) void
```

###### `SetCategory`

```foundation
fn SetCategory(self, value String) void
```

###### `SetContainer`

```foundation
fn SetContainer(self, value bool) void
```

###### `SetH`

```foundation
fn SetH(self, value f64) void
```

###### `SetKeywords`

```foundation
fn SetKeywords(self, value String) void
```

###### `SetKind`

```foundation
fn SetKind(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetParts`

```foundation
fn SetParts(self, value List<StencilPart>) void
```

###### `SetPorts`

```foundation
fn SetPorts(self, value List<Point>) void
```

###### `SetStyle`

```foundation
fn SetStyle(self, value String) void
```

###### `SetTextBox`

```foundation
fn SetTextBox(self, value List<f64>) void
```

###### `SetTextDefault`

```foundation
fn SetTextDefault(self, value String) void
```

###### `SetVh`

```foundation
fn SetVh(self, value f64) void
```

###### `SetVw`

```foundation
fn SetVw(self, value f64) void
```

###### `SetW`

```foundation
fn SetW(self, value f64) void
```

###### `SetWorldSize`

```foundation
fn SetWorldSize(self, value String) void
```

###### `Shade`

```foundation
fn Shade(self, d String) StencilDef
```

###### `Solid`

```foundation
fn Solid(self, d String, color String) StencilDef
```

###### `Style`

```foundation
fn Style(self) String
```

###### `Text`

```foundation
fn Text(self, t String) StencilDef
```

###### `TextBox`

```foundation
fn TextBox(self) List<f64>
```

###### `TextDefault`

```foundation
fn TextDefault(self) String
```

###### `Vh`

```foundation
fn Vh(self) f64
```

###### `Vw`

```foundation
fn Vw(self) f64
```

###### `W`

```foundation
fn W(self) f64
```

###### `WorldSize`

```foundation
fn WorldSize(self) String
```

#### `StencilImport`

```foundation
struct StencilImport
```

Implements: `Handle<StencilImport>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilImport
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilImport) bool
```

#### `StencilKit`

```foundation
struct StencilKit
```

Implements: `Handle<StencilKit>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilKit
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilKit) bool
```

#### `StencilMaster`

```foundation
struct StencilMaster
```

Implements: `Handle<StencilMaster>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilMaster
```

###### `H`

```foundation
fn H(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Items`

```foundation
fn Items(self) List<Item>
```

###### `Keywords`

```foundation
fn Keywords(self) String
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Same`

```foundation
fn Same(self, other StencilMaster) bool
```

###### `SetH`

```foundation
fn SetH(self, value f64) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetKeywords`

```foundation
fn SetKeywords(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetW`

```foundation
fn SetW(self, value f64) void
```

###### `SetXml`

```foundation
fn SetXml(self, value String) void
```

###### `W`

```foundation
fn W(self) f64
```

###### `Xml`

```foundation
fn Xml(self) String
```

#### `StencilPart`

```foundation
struct StencilPart
```

Implements: `Handle<StencilPart>`.

##### Methods

###### `Cache`

```foundation
fn Cache(self) PathData
```

###### `Clone`

```foundation
fn Clone(self) StencilPart
```

###### `Color`

```foundation
fn Color(self) Option<String>
```

###### `D`

```foundation
fn D(self) String
```

###### `FixedAspect`

```foundation
fn FixedAspect(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Mode`

```foundation
fn Mode(self) PartMode
```

###### `Path`

```foundation
fn Path(self) PathData
```

###### `Same`

```foundation
fn Same(self, other StencilPart) bool
```

###### `SetCache`

```foundation
fn SetCache(self, value PathData) void
```

###### `SetColor`

```foundation
fn SetColor(self, value Option<String>) void
```

###### `SetD`

```foundation
fn SetD(self, value String) void
```

###### `SetFixedAspect`

```foundation
fn SetFixedAspect(self, value bool) void
```

###### `SetMode`

```foundation
fn SetMode(self, value PartMode) void
```

#### `Stencils`

```foundation
struct Stencils
```

Implements: `Handle<Stencils>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Stencils
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Stencils) bool
```

#### `StencilsBpmn`

```foundation
struct StencilsBpmn
```

Implements: `Handle<StencilsBpmn>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsBpmn
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsBpmn) bool
```

#### `StencilsBusiness`

```foundation
struct StencilsBusiness
```

Implements: `Handle<StencilsBusiness>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsBusiness
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsBusiness) bool
```

#### `StencilsBusinessExtra`

```foundation
struct StencilsBusinessExtra
```

Implements: `Handle<StencilsBusinessExtra>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsBusinessExtra
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsBusinessExtra) bool
```

#### `StencilsCloud`

```foundation
struct StencilsCloud
```

Implements: `Handle<StencilsCloud>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsCloud
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsCloud) bool
```

#### `StencilsDatabase`

```foundation
struct StencilsDatabase
```

Implements: `Handle<StencilsDatabase>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsDatabase
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsDatabase) bool
```

#### `StencilsElectrical`

```foundation
struct StencilsElectrical
```

Implements: `Handle<StencilsElectrical>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsElectrical
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsElectrical) bool
```

#### `StencilsEngineering`

```foundation
struct StencilsEngineering
```

Implements: `Handle<StencilsEngineering>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsEngineering
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsEngineering) bool
```

#### `StencilsEngineeringExtra`

```foundation
struct StencilsEngineeringExtra
```

Implements: `Handle<StencilsEngineeringExtra>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsEngineeringExtra
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsEngineeringExtra) bool
```

#### `StencilsGeneral`

```foundation
struct StencilsGeneral
```

Implements: `Handle<StencilsGeneral>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsGeneral
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsGeneral) bool
```

#### `StencilsGeneralExtra`

```foundation
struct StencilsGeneralExtra
```

Implements: `Handle<StencilsGeneralExtra>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsGeneralExtra
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsGeneralExtra) bool
```

#### `StencilsNetwork`

```foundation
struct StencilsNetwork
```

Implements: `Handle<StencilsNetwork>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsNetwork
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsNetwork) bool
```

#### `StencilsPlans`

```foundation
struct StencilsPlans
```

Implements: `Handle<StencilsPlans>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsPlans
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsPlans) bool
```

#### `StencilsPlansExtra`

```foundation
struct StencilsPlansExtra
```

Implements: `Handle<StencilsPlansExtra>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsPlansExtra
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsPlansExtra) bool
```

#### `StencilsSchedule`

```foundation
struct StencilsSchedule
```

Implements: `Handle<StencilsSchedule>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsSchedule
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsSchedule) bool
```

#### `StencilsUml`

```foundation
struct StencilsUml
```

Implements: `Handle<StencilsUml>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StencilsUml
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other StencilsUml) bool
```

#### `StrokeEngine`

```foundation
struct StrokeEngine
```

Implements: `Handle<StrokeEngine>`.

##### Methods

###### `Alpha`

```foundation
fn Alpha(self) Octets
```

###### `BasePixels`

```foundation
fn BasePixels(self) Picture
```

###### `Begin`

```foundation
fn Begin(self, x f64, y f64, pressure f64) void
```

###### `Bounds`

```foundation
fn Bounds(self, &x i32, &y i32, &bw i32, &bh i32) bool
```

###### `Brush`

```foundation
fn Brush(self) BrushSettings
```

###### `Bx0`

```foundation
fn Bx0(self) i32
```

###### `Bx1`

```foundation
fn Bx1(self) i32
```

###### `By0`

```foundation
fn By0(self) i32
```

###### `By1`

```foundation
fn By1(self) i32
```

###### `Clone`

```foundation
fn Clone(self) StrokeEngine
```

###### `Color`

```foundation
fn Color(self) Rgba
```

###### `Compose`

```foundation
fn Compose(self) void
```

###### `DabAt`

```foundation
fn DabAt(self, x f64, y f64, p f64) void
```

###### `DabCount`

```foundation
fn DabCount(self) i32
```

###### `Dabs`

```foundation
fn Dabs(self) List<Dab>
```

###### `Dx0`

```foundation
fn Dx0(self) i32
```

###### `Dx1`

```foundation
fn Dx1(self) i32
```

###### `Dy0`

```foundation
fn Dy0(self) i32
```

###### `Dy1`

```foundation
fn Dy1(self) i32
```

###### `Finish`

```foundation
fn Finish(self) void
```

###### `H`

```foundation
fn H(self) i32
```

###### `HasDirty`

```foundation
fn HasDirty(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LineTo`

```foundation
fn LineTo(self, x f64, y f64, pressure f64) void
```

###### `Lp`

```foundation
fn Lp(self) f64
```

###### `Lx`

```foundation
fn Lx(self) f64
```

###### `Ly`

```foundation
fn Ly(self) f64
```

###### `Mask`

```foundation
fn Mask(self) Picture
```

###### `MaskAt`

```foundation
fn MaskAt(self, x i32, y i32) f64
```

###### `Record`

```foundation
fn Record(self) bool
```

###### `ResetDirty`

```foundation
fn ResetDirty(self) void
```

###### `Residual`

```foundation
fn Residual(self) f64
```

###### `Same`

```foundation
fn Same(self, other StrokeEngine) bool
```

###### `Selection`

```foundation
fn Selection(self) Octets
```

###### `SetAlpha`

```foundation
fn SetAlpha(self, value Octets) void
```

###### `SetBasePixels`

```foundation
fn SetBasePixels(self, value Picture) void
```

###### `SetBrush`

```foundation
fn SetBrush(self, value BrushSettings) void
```

###### `SetBx0`

```foundation
fn SetBx0(self, value i32) void
```

###### `SetBx1`

```foundation
fn SetBx1(self, value i32) void
```

###### `SetBy0`

```foundation
fn SetBy0(self, value i32) void
```

###### `SetBy1`

```foundation
fn SetBy1(self, value i32) void
```

###### `SetColor`

```foundation
fn SetColor(self, value Rgba) void
```

###### `SetDabCount`

```foundation
fn SetDabCount(self, value i32) void
```

###### `SetDabs`

```foundation
fn SetDabs(self, value List<Dab>) void
```

###### `SetDx0`

```foundation
fn SetDx0(self, value i32) void
```

###### `SetDx1`

```foundation
fn SetDx1(self, value i32) void
```

###### `SetDy0`

```foundation
fn SetDy0(self, value i32) void
```

###### `SetDy1`

```foundation
fn SetDy1(self, value i32) void
```

###### `SetH`

```foundation
fn SetH(self, value i32) void
```

###### `SetLp`

```foundation
fn SetLp(self, value f64) void
```

###### `SetLx`

```foundation
fn SetLx(self, value f64) void
```

###### `SetLy`

```foundation
fn SetLy(self, value f64) void
```

###### `SetMask`

```foundation
fn SetMask(self, value Picture) void
```

###### `SetRecord`

```foundation
fn SetRecord(self, value bool) void
```

###### `SetResidual`

```foundation
fn SetResidual(self, value f64) void
```

###### `SetSelection`

```foundation
fn SetSelection(self, value Octets) void
```

###### `SetStarted`

```foundation
fn SetStarted(self, value bool) void
```

###### `SetTarget`

```foundation
fn SetTarget(self, value Picture) void
```

###### `SetW`

```foundation
fn SetW(self, value i32) void
```

###### `Stamp`

```foundation
fn Stamp(self, cx f64, cy f64, radius f64, a f64) void
```

###### `Started`

```foundation
fn Started(self) bool
```

###### `Target`

```foundation
fn Target(self) Picture
```

###### `Tick`

```foundation
fn Tick(self, seconds f64) void
```

###### `W`

```foundation
fn W(self) i32
```

#### `Style`

```foundation
struct Style
```

Implements: `Handle<Style>`.

##### Methods

###### `ApplySerialized`

```foundation
fn ApplySerialized(self, text String) void
```

###### `ArrowEnd`

```foundation
fn ArrowEnd(self) ArrowKind
```

###### `ArrowSize`

```foundation
fn ArrowSize(self) f64
```

###### `ArrowStart`

```foundation
fn ArrowStart(self) ArrowKind
```

###### `Assign`

```foundation
fn Assign(self, o Style) void
```

###### `AssignAppearance`

```foundation
fn AssignAppearance(self, o Style, includeArrows bool) void
```

###### `Bold`

```foundation
fn Bold(self) bool
```

###### `Clone`

```foundation
fn Clone(self) Style
```

###### `Copy`

```foundation
fn Copy(self) Style
```

###### `CornerRadius`

```foundation
fn CornerRadius(self) f64
```

###### `Dash`

```foundation
fn Dash(self) DashKind
```

###### `Equals`

```foundation
fn Equals(self, o Style) bool
```

###### `Fill`

```foundation
fn Fill(self) String
```

###### `Fill2`

```foundation
fn Fill2(self) String
```

###### `FillKind`

```foundation
fn FillKind(self) FillKind
```

###### `FontFamily`

```foundation
fn FontFamily(self) String
```

###### `FontSize`

```foundation
fn FontSize(self) f64
```

###### `GradientAngle`

```foundation
fn GradientAngle(self) f64
```

###### `Halign`

```foundation
fn Halign(self) TextHAlign
```

###### `HasFill`

```foundation
fn HasFill(self) bool
```

###### `HasStroke`

```foundation
fn HasStroke(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Italic`

```foundation
fn Italic(self) bool
```

###### `Opacity`

```foundation
fn Opacity(self) f64
```

###### `QuickColor`

```foundation
fn QuickColor(self) i32
```

###### `QuickStyle`

```foundation
fn QuickStyle(self) i32
```

###### `Same`

```foundation
fn Same(self, other Style) bool
```

###### `Serialize`

```foundation
fn Serialize(self) String
```

###### `SetArrowEnd`

```foundation
fn SetArrowEnd(self, value ArrowKind) void
```

###### `SetArrowSize`

```foundation
fn SetArrowSize(self, value f64) void
```

###### `SetArrowStart`

```foundation
fn SetArrowStart(self, value ArrowKind) void
```

###### `SetBold`

```foundation
fn SetBold(self, value bool) void
```

###### `SetCornerRadius`

```foundation
fn SetCornerRadius(self, value f64) void
```

###### `SetDash`

```foundation
fn SetDash(self, value DashKind) void
```

###### `SetFill`

```foundation
fn SetFill(self, value String) void
```

###### `SetFill2`

```foundation
fn SetFill2(self, value String) void
```

###### `SetFillKind`

```foundation
fn SetFillKind(self, value FillKind) void
```

###### `SetFontFamily`

```foundation
fn SetFontFamily(self, value String) void
```

###### `SetFontSize`

```foundation
fn SetFontSize(self, value f64) void
```

###### `SetGradientAngle`

```foundation
fn SetGradientAngle(self, value f64) void
```

###### `SetHalign`

```foundation
fn SetHalign(self, value TextHAlign) void
```

###### `SetItalic`

```foundation
fn SetItalic(self, value bool) void
```

###### `SetKey`

```foundation
fn SetKey(self, k String, v String) void
```

###### `SetOpacity`

```foundation
fn SetOpacity(self, value f64) void
```

###### `SetQuickColor`

```foundation
fn SetQuickColor(self, value i32) void
```

###### `SetQuickStyle`

```foundation
fn SetQuickStyle(self, value i32) void
```

###### `SetShadow`

```foundation
fn SetShadow(self, value bool) void
```

###### `SetShadowBlur`

```foundation
fn SetShadowBlur(self, value f64) void
```

###### `SetShadowColor`

```foundation
fn SetShadowColor(self, value String) void
```

###### `SetShadowDx`

```foundation
fn SetShadowDx(self, value f64) void
```

###### `SetShadowDy`

```foundation
fn SetShadowDy(self, value f64) void
```

###### `SetStrike`

```foundation
fn SetStrike(self, value bool) void
```

###### `SetStroke`

```foundation
fn SetStroke(self, value String) void
```

###### `SetStrokeWidth`

```foundation
fn SetStrokeWidth(self, value f64) void
```

###### `SetTextColor`

```foundation
fn SetTextColor(self, value String) void
```

###### `SetThemeFont`

```foundation
fn SetThemeFont(self, value bool) void
```

###### `SetUnderline`

```foundation
fn SetUnderline(self, value bool) void
```

###### `SetValign`

```foundation
fn SetValign(self, value TextVAlign) void
```

###### `SetWrap`

```foundation
fn SetWrap(self, value bool) void
```

###### `Shadow`

```foundation
fn Shadow(self) bool
```

###### `ShadowBlur`

```foundation
fn ShadowBlur(self) f64
```

###### `ShadowColor`

```foundation
fn ShadowColor(self) String
```

###### `ShadowDx`

```foundation
fn ShadowDx(self) f64
```

###### `ShadowDy`

```foundation
fn ShadowDy(self) f64
```

###### `Strike`

```foundation
fn Strike(self) bool
```

###### `Stroke`

```foundation
fn Stroke(self) String
```

###### `StrokeWidth`

```foundation
fn StrokeWidth(self) f64
```

###### `TextColor`

```foundation
fn TextColor(self) String
```

###### `ThemeFont`

```foundation
fn ThemeFont(self) bool
```

###### `Underline`

```foundation
fn Underline(self) bool
```

###### `Valign`

```foundation
fn Valign(self) TextVAlign
```

###### `Wrap`

```foundation
fn Wrap(self) bool
```

#### `StyleOut`

```foundation
struct StyleOut
```

Implements: `Handle<StyleOut>`.

##### Methods

###### `Add`

```foundation
fn Add(self, key String, valueValue String) void
```

###### `Clone`

```foundation
fn Clone(self) StyleOut
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Keys`

```foundation
fn Keys(self) Set<String>
```

###### `Raw`

```foundation
fn Raw(self, fragment String) void
```

###### `Same`

```foundation
fn Same(self, other StyleOut) bool
```

###### `Sb`

```foundation
fn Sb(self) Writer
```

###### `SetKeys`

```foundation
fn SetKeys(self, value Set<String>) void
```

###### `SetSb`

```foundation
fn SetSb(self, value Writer) void
```

###### `Str`

```foundation
fn Str(self) String
```

#### `SvgDocumentWriter`

```foundation
struct SvgDocumentWriter
```

Implements: `Handle<SvgDocumentWriter>`.

##### Methods

###### `Call`

```foundation
fn Call(self, document Document) Result<String, Fault>
```

###### `Clone`

```foundation
fn Clone(self) SvgDocumentWriter
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other SvgDocumentWriter) bool
```

#### `SvgLoader`

```foundation
struct SvgLoader
```

Implements: `Handle<SvgLoader>`.

##### Methods

###### `Call`

```foundation
fn Call(self, text String) Result<Document, Fault>
```

###### `Clone`

```foundation
fn Clone(self) SvgLoader
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other SvgLoader) bool
```

#### `SvgReader`

```foundation
struct SvgReader
```

Implements: `Handle<SvgReader>`.

##### Methods

###### `AddEllipse`

```foundation
fn AddEllipse(self, n Node, ctx Ctx, outItems List<Item>) void
```

###### `AddImage`

```foundation
fn AddImage(self, n Node, ctx Ctx, outItems List<Item>) void
```

###### `AddPath`

```foundation
fn AddPath(self, local PathData, ctx Ctx, outItems List<Item>) void
```

###### `AddRect`

```foundation
fn AddRect(self, n Node, ctx Ctx, outItems List<Item>) void
```

###### `AddText`

```foundation
fn AddText(self, n Node, ctx Ctx, outItems List<Item>) void
```

###### `ApplyGradient`

```foundation
fn ApplyGradient(self, st Style, id String, alpha f64) bool
```

###### `ChildCtx`

```foundation
fn ChildCtx(self, n Node, parent Ctx, &hidden bool) Ctx
```

###### `Clone`

```foundation
fn Clone(self) SvgReader
```

###### `CollectStyles`

```foundation
fn CollectStyles(self, n Node) void
```

###### `CollectText`

```foundation
fn CollectText(self, n Node, ctx Ctx, cur Writer, lines List<String>, segs List<TextSeg>, segLines List<List<TextSeg>>) void
```

###### `GradientWithStops`

```foundation
fn GradientWithStops(self, g Node) Node
```

###### `Height`

```foundation
fn Height(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Ids`

```foundation
fn Ids(self) Map<String, Node>
```

###### `Index`

```foundation
fn Index(self, n Node) void
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `MakeStyle`

```foundation
fn MakeStyle(self, ctx Ctx, closed bool) Style
```

###### `Marker`

```foundation
fn Marker(self, v Option<String>) ArrowKind
```

###### `Matches`

```foundation
fn Matches(self, r CssRule, n Node) bool
```

###### `OwnProps`

```foundation
fn OwnProps(self, n Node, parent Ctx) Map<String, String>
```

###### `ParseCss`

```foundation
fn ParseCss(self, text String) void
```

###### `Process`

```foundation
fn Process(self, n Node, parent Ctx, outItems List<Item>) void
```

###### `ProcessChildren`

```foundation
fn ProcessChildren(self, n Node, ctx Ctx, outItems List<Item>) void
```

###### `RasterLayers`

```foundation
fn RasterLayers(self) List<Layer>
```

###### `Read`

```foundation
fn Read(self, text String) Result<List<Item>, Fault>
```

###### `ResolveColor`

```foundation
fn ResolveColor(self, raw String, ctx Ctx) String
```

###### `RichMarkup`

```foundation
fn RichMarkup(self, segLines List<List<TextSeg>>, lines List<String>, st Style, sc f64) String
```

###### `Rules`

```foundation
fn Rules(self) List<CssRule>
```

###### `RunFor`

```foundation
fn RunFor(self, seg TextSeg, st Style, text String, sc f64) TextRun
```

###### `Same`

```foundation
fn Same(self, other SvgReader) bool
```

###### `SetHeight`

```foundation
fn SetHeight(self, value f64) void
```

###### `SetIds`

```foundation
fn SetIds(self, value Map<String, Node>) void
```

###### `SetRasterLayers`

```foundation
fn SetRasterLayers(self, value List<Layer>) void
```

###### `SetRules`

```foundation
fn SetRules(self, value List<CssRule>) void
```

###### `SetWidth`

```foundation
fn SetWidth(self, value f64) void
```

###### `StopColor`

```foundation
fn StopColor(self, s Node, extra f64) String
```

###### `Viewport`

```foundation
fn Viewport(self, n Node, root bool) Matrix
```

###### `Width`

```foundation
fn Width(self) f64
```

#### `SvgWriter`

```foundation
struct SvgWriter
```

Implements: `Handle<SvgWriter>`.

##### Methods

###### `Build`

```foundation
fn Build(self, page Page, area Rect, background bool, only List<Item>) String
```

###### `Clone`

```foundation
fn Clone(self) SvgWriter
```

###### `DefId`

```foundation
fn DefId(self) i32
```

###### `Defs`

```foundation
fn Defs(self) Writer
```

###### `Digits`

```foundation
fn Digits(self, fallback i32) i32
```

###### `FontAttrs`

```foundation
fn FontAttrs(self, st Style) void
```

###### `Gradient`

```foundation
fn Gradient(self, st Style, box Rect) Option<String>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `MatrixAttr`

```foundation
fn MatrixAttr(self, m Matrix) String
```

###### `NextId`

```foundation
fn NextId(self, prefix String) String
```

###### `Page`

```foundation
fn Page(self) Page
```

###### `PaintAttrs`

```foundation
fn PaintAttrs(self, prop String, color String) void
```

###### `Precision`

```foundation
fn Precision(self) i32
```

###### `RasterAttrs`

```foundation
fn RasterAttrs(self, r RasterItem) void
```

###### `RunAttrs`

```foundation
fn RunAttrs(self, st Style, r TextRun) void
```

###### `Same`

```foundation
fn Same(self, other SvgWriter) bool
```

###### `SetDefId`

```foundation
fn SetDefId(self, value i32) void
```

###### `SetDefs`

```foundation
fn SetDefs(self, value Writer) void
```

###### `SetPage`

```foundation
fn SetPage(self, value Page) void
```

###### `SetPrecision`

```foundation
fn SetPrecision(self, value i32) void
```

###### `SetW`

```foundation
fn SetW(self, value XmlWriter) void
```

###### `ShadowFilter`

```foundation
fn ShadowFilter(self, st Style) String
```

###### `StrokeAttrs`

```foundation
fn StrokeAttrs(self, st Style) void
```

###### `W`

```foundation
fn W(self) XmlWriter
```

###### `WriteArrow`

```foundation
fn WriteArrow(self, tip Point, dir Point, k ArrowKind, st Style) void
```

###### `WriteArrows`

```foundation
fn WriteArrows(self, p PathData, st Style) void
```

###### `WriteBackground`

```foundation
fn WriteBackground(self, p Page, depth i32) void
```

###### `WriteConnector`

```foundation
fn WriteConnector(self, c Connector) void
```

###### `WriteItem`

```foundation
fn WriteItem(self, it Item) void
```

###### `WriteItemBody`

```foundation
fn WriteItemBody(self, it Item) void
```

###### `WriteShape`

```foundation
fn WriteShape(self, s Shape) void
```

###### `WriteShapeText`

```foundation
fn WriteShapeText(self, s Shape, geo Geometry) void
```

###### `WriteTable`

```foundation
fn WriteTable(self, t TableShape) void
```

###### `WriteTextBlock`

```foundation
fn WriteTextBlock(self, st Style, block TextBlock, x f64, y f64, width f64, runs List<TextRun>) void
```

#### `Swimlanes`

```foundation
struct Swimlanes
```

Implements: `Handle<Swimlanes>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Swimlanes
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Swimlanes) bool
```

#### `SyncConflict`

```foundation
struct SyncConflict
```

Implements: `Handle<SyncConflict>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) SyncConflict
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `ItemId`

```foundation
fn ItemId(self) String
```

###### `Label`

```foundation
fn Label(self) String
```

###### `Page`

```foundation
fn Page(self) String
```

###### `Same`

```foundation
fn Same(self, other SyncConflict) bool
```

###### `SetItemId`

```foundation
fn SetItemId(self, value String) void
```

###### `SetLabel`

```foundation
fn SetLabel(self, value String) void
```

###### `SetPage`

```foundation
fn SetPage(self, value String) void
```

#### `SyncReport`

```foundation
struct SyncReport
```

Implements: `Handle<SyncReport>`.

##### Methods

###### `Added`

```foundation
fn Added(self) i32
```

###### `Changed`

```foundation
fn Changed(self) i32
```

###### `Clone`

```foundation
fn Clone(self) SyncReport
```

###### `Comments`

```foundation
fn Comments(self) i32
```

###### `Conflicts`

```foundation
fn Conflicts(self) List<SyncConflict>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Pages`

```foundation
fn Pages(self) i32
```

###### `Pulled`

```foundation
fn Pulled(self) i32
```

###### `RemoteChanged`

```foundation
fn RemoteChanged(self) bool
```

###### `Removed`

```foundation
fn Removed(self) i32
```

###### `Same`

```foundation
fn Same(self, other SyncReport) bool
```

###### `SetAdded`

```foundation
fn SetAdded(self, value i32) void
```

###### `SetChanged`

```foundation
fn SetChanged(self, value i32) void
```

###### `SetComments`

```foundation
fn SetComments(self, value i32) void
```

###### `SetConflicts`

```foundation
fn SetConflicts(self, value List<SyncConflict>) void
```

###### `SetPages`

```foundation
fn SetPages(self, value i32) void
```

###### `SetRemoteChanged`

```foundation
fn SetRemoteChanged(self, value bool) void
```

###### `SetRemoved`

```foundation
fn SetRemoved(self, value i32) void
```

###### `SetUploaded`

```foundation
fn SetUploaded(self, value bool) void
```

###### `Uploaded`

```foundation
fn Uploaded(self) bool
```

#### `TableShape`

```foundation
struct TableShape
```

Implements: `Handle<TableShape>`.

Fields:

- `Base Shape`

##### Methods

###### `CellAt`

```foundation
fn CellAt(self, lx f64, ly f64, &row i32, &colValue i32) bool
```

###### `Cells`

```foundation
fn Cells(self) List<String>
```

###### `Clone`

```foundation
fn Clone(self) TableShape
```

###### `ColFracs`

```foundation
fn ColFracs(self) List<f64>
```

###### `ColX`

```foundation
fn ColX(self, c i32) f64
```

###### `Cols`

```foundation
fn Cols(self) i32
```

###### `Duplicate`

```foundation
fn Duplicate(self) Item
```

###### `Geometry`

```foundation
fn Geometry(self) Geometry
```

###### `GetCell`

```foundation
fn GetCell(self, r i32, c i32) String
```

###### `HeaderFill`

```foundation
fn HeaderFill(self) String
```

###### `HeaderRow`

```foundation
fn HeaderRow(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `ResizeGrid`

```foundation
fn ResizeGrid(self, nrows i32, ncols i32) void
```

###### `RowFracs`

```foundation
fn RowFracs(self) List<f64>
```

###### `RowY`

```foundation
fn RowY(self, r i32) f64
```

###### `Rows`

```foundation
fn Rows(self) i32
```

###### `Same`

```foundation
fn Same(self, other TableShape) bool
```

###### `SetCell`

```foundation
fn SetCell(self, r i32, c i32, v String) void
```

###### `SetCells`

```foundation
fn SetCells(self, value List<String>) void
```

###### `SetColFracs`

```foundation
fn SetColFracs(self, value List<f64>) void
```

###### `SetCols`

```foundation
fn SetCols(self, value i32) void
```

###### `SetHeaderFill`

```foundation
fn SetHeaderFill(self, value String) void
```

###### `SetHeaderRow`

```foundation
fn SetHeaderRow(self, value bool) void
```

###### `SetRowFracs`

```foundation
fn SetRowFracs(self, value List<f64>) void
```

###### `SetRows`

```foundation
fn SetRows(self, value i32) void
```

#### `TechGlyphs`

```foundation
struct TechGlyphs
```

Implements: `Handle<TechGlyphs>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) TechGlyphs
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other TechGlyphs) bool
```

#### `TechPen`

```foundation
struct TechPen
```

Implements: `Handle<TechPen>`.

##### Methods

###### `A`

```foundation
fn A(self, rx f64, ry f64, large bool, sweep bool, u f64, v f64) TechPen
```

###### `Arc`

```foundation
fn Arc(self, cu f64, cv f64, r f64, a1 f64, a2 f64) TechPen
```

###### `Arrow`

```foundation
fn Arrow(self, u1 f64, v1 f64, u2 f64, v2 f64, head f64) TechPen
```

###### `C`

```foundation
fn C(self, u1 f64, v1 f64, u2 f64, v2 f64, u f64, v f64) TechPen
```

###### `Circle`

```foundation
fn Circle(self, cu f64, cv f64, r f64) TechPen
```

###### `Clone`

```foundation
fn Clone(self) TechPen
```

###### `Ellipse`

```foundation
fn Ellipse(self, cu f64, cv f64, rx f64, ry f64) TechPen
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `K`

```foundation
fn K(self) f64
```

###### `L`

```foundation
fn L(self, u f64, v f64) TechPen
```

###### `Line`

```foundation
fn Line(self, u1 f64, v1 f64, u2 f64, v2 f64) TechPen
```

###### `M`

```foundation
fn M(self, u f64, v f64) TechPen
```

###### `Ox`

```foundation
fn Ox(self) f64
```

###### `Oy`

```foundation
fn Oy(self) f64
```

###### `Poly`

```foundation
fn Poly(self, p List<f64>, close bool) TechPen
```

###### `Pt`

```foundation
fn Pt(self, u f64, v f64) void
```

###### `Q`

```foundation
fn Q(self, u1 f64, v1 f64, u f64, v f64) TechPen
```

###### `Rect`

```foundation
fn Rect(self, u f64, v f64, w f64, h f64) TechPen
```

###### `Regular`

```foundation
fn Regular(self, cu f64, cv f64, r f64, count i32, start f64) TechPen
```

###### `Round`

```foundation
fn Round(self, u f64, v f64, w f64, h f64, r f64) TechPen
```

###### `Same`

```foundation
fn Same(self, other TechPen) bool
```

###### `Sb`

```foundation
fn Sb(self) Writer
```

###### `SetK`

```foundation
fn SetK(self, value f64) void
```

###### `SetOx`

```foundation
fn SetOx(self, value f64) void
```

###### `SetOy`

```foundation
fn SetOy(self, value f64) void
```

###### `SetSb`

```foundation
fn SetSb(self, value Writer) void
```

###### `Star`

```foundation
fn Star(self, cu f64, cv f64, r1 f64, r2 f64, count i32, start f64) TechPen
```

###### `Str`

```foundation
fn Str(self) String
```

###### `Z`

```foundation
fn Z(self) TechPen
```

###### `Zigzag`

```foundation
fn Zigzag(self, u1 f64, v f64, u2 f64, teeth i32, amp f64) TechPen
```

#### `TemplateInfo`

```foundation
struct TemplateInfo
```

Implements: `Handle<TemplateInfo>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) TemplateInfo
```

###### `Description`

```foundation
fn Description(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Same`

```foundation
fn Same(self, other TemplateInfo) bool
```

###### `SetDescription`

```foundation
fn SetDescription(self, value String) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

#### `Templates`

```foundation
struct Templates
```

Implements: `Handle<Templates>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Templates
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Templates) bool
```

#### `TextBlock`

```foundation
struct TextBlock
```

Implements: `Handle<TextBlock>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) TextBlock
```

###### `Height`

```foundation
fn Height(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Lines`

```foundation
fn Lines(self) List<TextLine>
```

###### `Same`

```foundation
fn Same(self, other TextBlock) bool
```

###### `SetHeight`

```foundation
fn SetHeight(self, value f64) void
```

###### `SetLines`

```foundation
fn SetLines(self, value List<TextLine>) void
```

###### `SetWidth`

```foundation
fn SetWidth(self, value f64) void
```

###### `Width`

```foundation
fn Width(self) f64
```

#### `TextLine`

```foundation
struct TextLine
```

Implements: `Handle<TextLine>`.

##### Methods

###### `Baseline`

```foundation
fn Baseline(self) f64
```

###### `Clone`

```foundation
fn Clone(self) TextLine
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other TextLine) bool
```

###### `SetBaseline`

```foundation
fn SetBaseline(self, value f64) void
```

###### `SetStart`

```foundation
fn SetStart(self, value i32) void
```

###### `SetText`

```foundation
fn SetText(self, value String) void
```

###### `SetWidth`

```foundation
fn SetWidth(self, value f64) void
```

###### `SetX`

```foundation
fn SetX(self, value f64) void
```

###### `Start`

```foundation
fn Start(self) i32
```

###### `Text`

```foundation
fn Text(self) String
```

###### `Width`

```foundation
fn Width(self) f64
```

###### `X`

```foundation
fn X(self) f64
```

#### `TextRun`

```foundation
struct TextRun
```

Implements: `Handle<TextRun>`.

##### Methods

###### `Big`

```foundation
fn Big(self) bool
```

###### `Bold`

```foundation
fn Bold(self) bool
```

###### `Clone`

```foundation
fn Clone(self) TextRun
```

###### `Color`

```foundation
fn Color(self) String
```

###### `CopyFormat`

```foundation
fn CopyFormat(self, text String) TextRun
```

###### `EffBold`

```foundation
fn EffBold(self, st Style) bool
```

###### `EffColor`

```foundation
fn EffColor(self, st Style) String
```

###### `EffFamily`

```foundation
fn EffFamily(self, st Style) String
```

###### `EffItalic`

```foundation
fn EffItalic(self, st Style) bool
```

###### `EffSize`

```foundation
fn EffSize(self, st Style) f64
```

###### `EffStrike`

```foundation
fn EffStrike(self, st Style) bool
```

###### `EffUnderline`

```foundation
fn EffUnderline(self, st Style) bool
```

###### `Family`

```foundation
fn Family(self) String
```

###### `FormatKey`

```foundation
fn FormatKey(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `IsPlain`

```foundation
fn IsPlain(self) bool
```

###### `Italic`

```foundation
fn Italic(self) bool
```

###### `Same`

```foundation
fn Same(self, other TextRun) bool
```

###### `SameFormat`

```foundation
fn SameFormat(self, o TextRun) bool
```

###### `SetBig`

```foundation
fn SetBig(self, value bool) void
```

###### `SetBold`

```foundation
fn SetBold(self, value bool) void
```

###### `SetColor`

```foundation
fn SetColor(self, value String) void
```

###### `SetFamily`

```foundation
fn SetFamily(self, value String) void
```

###### `SetItalic`

```foundation
fn SetItalic(self, value bool) void
```

###### `SetSize`

```foundation
fn SetSize(self, value f64) void
```

###### `SetStrike`

```foundation
fn SetStrike(self, value bool) void
```

###### `SetText`

```foundation
fn SetText(self, value String) void
```

###### `SetUnderline`

```foundation
fn SetUnderline(self, value bool) void
```

###### `Size`

```foundation
fn Size(self) f64
```

###### `Strike`

```foundation
fn Strike(self) bool
```

###### `Text`

```foundation
fn Text(self) String
```

###### `Underline`

```foundation
fn Underline(self) bool
```

#### `TextSeg`

```foundation
struct TextSeg
```

Implements: `Handle<TextSeg>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) TextSeg
```

###### `Ctx`

```foundation
fn Ctx(self) Ctx
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other TextSeg) bool
```

###### `SetCtx`

```foundation
fn SetCtx(self, value Ctx) void
```

###### `SetText`

```foundation
fn SetText(self, value String) void
```

###### `Text`

```foundation
fn Text(self) String
```

#### `Theme`

```foundation
struct Theme
```

Implements: `Handle<Theme>`.

##### Methods

###### `Accents`

```foundation
fn Accents(self) List<String>
```

###### `Apply`

```foundation
fn Apply(self, st Style, connector bool) void
```

###### `Background`

```foundation
fn Background(self) String
```

###### `Clone`

```foundation
fn Clone(self) Theme
```

###### `ColorAt`

```foundation
fn ColorAt(self, index i32) String
```

###### `Copy`

```foundation
fn Copy(self) Theme
```

###### `Dark`

```foundation
fn Dark(self) String
```

###### `Effects`

```foundation
fn Effects(self) i32
```

###### `Font`

```foundation
fn Font(self) String
```

###### `HeadingFont`

```foundation
fn HeadingFont(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Light`

```foundation
fn Light(self) String
```

###### `Line`

```foundation
fn Line(self) String
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Palette`

```foundation
fn Palette(self) List<String>
```

###### `Same`

```foundation
fn Same(self, other Theme) bool
```

###### `SetAccents`

```foundation
fn SetAccents(self, value List<String>) void
```

###### `SetBackground`

```foundation
fn SetBackground(self, value String) void
```

###### `SetDark`

```foundation
fn SetDark(self, value String) void
```

###### `SetEffects`

```foundation
fn SetEffects(self, value i32) void
```

###### `SetFont`

```foundation
fn SetFont(self, value String) void
```

###### `SetHeadingFont`

```foundation
fn SetHeadingFont(self, value String) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetLight`

```foundation
fn SetLight(self, value String) void
```

###### `SetLine`

```foundation
fn SetLine(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetVariantIndex`

```foundation
fn SetVariantIndex(self, value i32) void
```

###### `TextOn`

```foundation
fn TextOn(self, fill String) String
```

###### `Tint`

```foundation
fn Tint(self, c String, t f64) String
```

###### `Variant`

```foundation
fn Variant(self, v i32) Theme
```

###### `VariantIndex`

```foundation
fn VariantIndex(self) i32
```

#### `ThreeWayMerge`

```foundation
struct ThreeWayMerge
```

Implements: `Handle<ThreeWayMerge>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ThreeWayMerge
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other ThreeWayMerge) bool
```

#### `UserStencil`

```foundation
struct UserStencil
```

Implements: `Handle<UserStencil>`.

##### Methods

###### `BuiltinCustom`

```foundation
fn BuiltinCustom(self) bool
```

###### `Clone`

```foundation
fn Clone(self) UserStencil
```

###### `Find`

```foundation
fn Find(self, masterId String) StencilMaster
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Masters`

```foundation
fn Masters(self) List<StencilMaster>
```

###### `Name`

```foundation
fn Name(self) String
```

###### `NewMasterId`

```foundation
fn NewMasterId(self) String
```

###### `Path`

```foundation
fn Path(self) String
```

###### `Same`

```foundation
fn Same(self, other UserStencil) bool
```

###### `Serialize`

```foundation
fn Serialize(self) String
```

###### `SetBuiltinCustom`

```foundation
fn SetBuiltinCustom(self, value bool) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetMasters`

```foundation
fn SetMasters(self, value List<StencilMaster>) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetPath`

```foundation
fn SetPath(self, value String) void
```

#### `UserStencils`

```foundation
struct UserStencils
```

Implements: `Handle<UserStencils>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) UserStencils
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other UserStencils) bool
```

#### `VCell`

```foundation
struct VCell
```

Implements: `Handle<VCell>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) VCell
```

###### `F`

```foundation
fn F(self) Option<String>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Inherit`

```foundation
fn Inherit(self) VCell
```

###### `Inherited`

```foundation
fn Inherited(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `MasterFormula`

```foundation
fn MasterFormula(self) bool
```

###### `Over`

```foundation
fn Over(self, master VCell) VCell
```

###### `Same`

```foundation
fn Same(self, other VCell) bool
```

###### `SetF`

```foundation
fn SetF(self, value Option<String>) void
```

###### `SetInherited`

```foundation
fn SetInherited(self, value bool) void
```

###### `SetMasterFormula`

```foundation
fn SetMasterFormula(self, value bool) void
```

###### `SetU`

```foundation
fn SetU(self, value Option<String>) void
```

###### `SetV`

```foundation
fn SetV(self, value Option<String>) void
```

###### `U`

```foundation
fn U(self) Option<String>
```

###### `V`

```foundation
fn V(self) Option<String>
```

#### `VFrame`

```foundation
struct VFrame
```

Implements: `Handle<VFrame>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) VFrame
```

###### `Fx`

```foundation
fn Fx(self, px f64) f64
```

###### `Fy`

```foundation
fn Fy(self, py f64) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Ox`

```foundation
fn Ox(self) f64
```

###### `OyBottom`

```foundation
fn OyBottom(self) f64
```

###### `Ppi`

```foundation
fn Ppi(self) f64
```

###### `Same`

```foundation
fn Same(self, other VFrame) bool
```

###### `SetOx`

```foundation
fn SetOx(self, value f64) void
```

###### `SetOyBottom`

```foundation
fn SetOyBottom(self, value f64) void
```

###### `SetPpi`

```foundation
fn SetPpi(self, value f64) void
```

#### `VMaster`

```foundation
struct VMaster
```

Implements: `Handle<VMaster>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) VMaster
```

###### `Connector`

```foundation
fn Connector(self) bool
```

###### `H`

```foundation
fn H(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) i32
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Kind`

```foundation
fn Kind(self) String
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Same`

```foundation
fn Same(self, other VMaster) bool
```

###### `SetConnector`

```foundation
fn SetConnector(self, value bool) void
```

###### `SetH`

```foundation
fn SetH(self, value f64) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value i32) void
```

###### `SetKind`

```foundation
fn SetKind(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetSignature`

```foundation
fn SetSignature(self, value List<f64>) void
```

###### `SetSource`

```foundation
fn SetSource(self, value StencilMaster) void
```

###### `SetW`

```foundation
fn SetW(self, value f64) void
```

###### `Signature`

```foundation
fn Signature(self) List<f64>
```

###### `Source`

```foundation
fn Source(self) StencilMaster
```

###### `W`

```foundation
fn W(self) f64
```

#### `VRow`

```foundation
struct VRow
```

Implements: `Handle<VRow>`.

##### Methods

###### `Cells`

```foundation
fn Cells(self) Map<String, VCell>
```

###### `Clone`

```foundation
fn Clone(self) VRow
```

###### `Copy`

```foundation
fn Copy(self) VRow
```

###### `Del`

```foundation
fn Del(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Ix`

```foundation
fn Ix(self) i32
```

###### `Key`

```foundation
fn Key(self) String
```

###### `N`

```foundation
fn N(self) Option<String>
```

###### `Same`

```foundation
fn Same(self, other VRow) bool
```

###### `SetCells`

```foundation
fn SetCells(self, value Map<String, VCell>) void
```

###### `SetDel`

```foundation
fn SetDel(self, value bool) void
```

###### `SetIx`

```foundation
fn SetIx(self, value i32) void
```

###### `SetKey`

```foundation
fn SetKey(self, value String) void
```

###### `SetN`

```foundation
fn SetN(self, value Option<String>) void
```

###### `SetT`

```foundation
fn SetT(self, value Option<String>) void
```

###### `T`

```foundation
fn T(self) Option<String>
```

#### `VSection`

```foundation
struct VSection
```

Implements: `Handle<VSection>`.

##### Methods

###### `Cells`

```foundation
fn Cells(self) Map<String, VCell>
```

###### `Clone`

```foundation
fn Clone(self) VSection
```

###### `Copy`

```foundation
fn Copy(self) VSection
```

###### `CopyInherited`

```foundation
fn CopyInherited(self) VSection
```

###### `Del`

```foundation
fn Del(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Ix`

```foundation
fn Ix(self) i32
```

###### `Key`

```foundation
fn Key(self) String
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Row`

```foundation
fn Row(self, k String) VRow
```

###### `Rows`

```foundation
fn Rows(self) List<VRow>
```

###### `Same`

```foundation
fn Same(self, other VSection) bool
```

###### `SetCells`

```foundation
fn SetCells(self, value Map<String, VCell>) void
```

###### `SetDel`

```foundation
fn SetDel(self, value bool) void
```

###### `SetIx`

```foundation
fn SetIx(self, value i32) void
```

###### `SetKey`

```foundation
fn SetKey(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetRows`

```foundation
fn SetRows(self, value List<VRow>) void
```

#### `VSheet`

```foundation
struct VSheet
```

Implements: `Handle<VSheet>`.

##### Methods

###### `Cells`

```foundation
fn Cells(self) Map<String, VCell>
```

###### `Children`

```foundation
fn Children(self) List<VSheet>
```

###### `Clone`

```foundation
fn Clone(self) VSheet
```

###### `CpIx`

```foundation
fn CpIx(self) List<i32>
```

###### `CpText`

```foundation
fn CpText(self) List<String>
```

###### `Data1`

```foundation
fn Data1(self) Option<String>
```

###### `Data2`

```foundation
fn Data2(self) Option<String>
```

###### `FillStyle`

```foundation
fn FillStyle(self) Option<String>
```

###### `ForeignRel`

```foundation
fn ForeignRel(self) Option<String>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) i32
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LineStyle`

```foundation
fn LineStyle(self) Option<String>
```

###### `Master`

```foundation
fn Master(self) i32
```

###### `MasterName`

```foundation
fn MasterName(self) String
```

###### `MasterShape`

```foundation
fn MasterShape(self) i32
```

###### `Name`

```foundation
fn Name(self) String
```

###### `NameU`

```foundation
fn NameU(self) String
```

###### `Same`

```foundation
fn Same(self, other VSheet) bool
```

###### `Section`

```foundation
fn Section(self, key String) VSection
```

###### `Sections`

```foundation
fn Sections(self) List<VSection>
```

###### `SectionsNamed`

```foundation
fn SectionsNamed(self, name String) List<VSection>
```

###### `SetCells`

```foundation
fn SetCells(self, value Map<String, VCell>) void
```

###### `SetChildren`

```foundation
fn SetChildren(self, value List<VSheet>) void
```

###### `SetCpIx`

```foundation
fn SetCpIx(self, value List<i32>) void
```

###### `SetCpText`

```foundation
fn SetCpText(self, value List<String>) void
```

###### `SetData1`

```foundation
fn SetData1(self, value Option<String>) void
```

###### `SetData2`

```foundation
fn SetData2(self, value Option<String>) void
```

###### `SetFillStyle`

```foundation
fn SetFillStyle(self, value Option<String>) void
```

###### `SetForeignRel`

```foundation
fn SetForeignRel(self, value Option<String>) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value i32) void
```

###### `SetLineStyle`

```foundation
fn SetLineStyle(self, value Option<String>) void
```

###### `SetMaster`

```foundation
fn SetMaster(self, value i32) void
```

###### `SetMasterName`

```foundation
fn SetMasterName(self, value String) void
```

###### `SetMasterShape`

```foundation
fn SetMasterShape(self, value i32) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetNameU`

```foundation
fn SetNameU(self, value String) void
```

###### `SetSections`

```foundation
fn SetSections(self, value List<VSection>) void
```

###### `SetText`

```foundation
fn SetText(self, value Option<String>) void
```

###### `SetTextStyle`

```foundation
fn SetTextStyle(self, value Option<String>) void
```

###### `SetType`

```foundation
fn SetType(self, value String) void
```

###### `SetTypeAttr`

```foundation
fn SetTypeAttr(self, value Option<String>) void
```

###### `Text`

```foundation
fn Text(self) Option<String>
```

###### `TextStyle`

```foundation
fn TextStyle(self) Option<String>
```

###### `Type`

```foundation
fn Type(self) String
```

###### `TypeAttr`

```foundation
fn TypeAttr(self) Option<String>
```

#### `ValidationIssue`

```foundation
struct ValidationIssue
```

Implements: `Handle<ValidationIssue>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ValidationIssue
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `ItemId`

```foundation
fn ItemId(self) String
```

###### `Key`

```foundation
fn Key(self) String
```

###### `Message`

```foundation
fn Message(self) String
```

###### `PageId`

```foundation
fn PageId(self) String
```

###### `Rule`

```foundation
fn Rule(self) String
```

###### `RuleSet`

```foundation
fn RuleSet(self) String
```

###### `Same`

```foundation
fn Same(self, other ValidationIssue) bool
```

###### `SetItemId`

```foundation
fn SetItemId(self, value String) void
```

###### `SetMessage`

```foundation
fn SetMessage(self, value String) void
```

###### `SetPageId`

```foundation
fn SetPageId(self, value String) void
```

###### `SetRule`

```foundation
fn SetRule(self, value String) void
```

###### `SetRuleSet`

```foundation
fn SetRuleSet(self, value String) void
```

###### `SetSeverity`

```foundation
fn SetSeverity(self, value IssueSeverity) void
```

###### `Severity`

```foundation
fn Severity(self) IssueSeverity
```

#### `Validator`

```foundation
struct Validator
```

Implements: `Handle<Validator>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Validator
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Validator) bool
```

#### `VdxParser`

```foundation
struct VdxParser
```

Implements: `Handle<VdxParser>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) VdxParser
```

###### `Color`

```foundation
fn Color(self, v Option<String>, fallback String) String
```

###### `Colors`

```foundation
fn Colors(self) Map<String, String>
```

###### `Faces`

```foundation
fn Faces(self) Map<String, String>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Model`

```foundation
fn Model(self) VsdModel
```

###### `Read`

```foundation
fn Read(self, root Node) void
```

###### `ReadProps`

```foundation
fn ReadProps(self, n Node, p VsdProps) void
```

###### `ReadShapes`

```foundation
fn ReadShapes(self, container Node, page VsdPage, parent u32) void
```

###### `Same`

```foundation
fn Same(self, other VdxParser) bool
```

###### `SetColors`

```foundation
fn SetColors(self, value Map<String, String>) void
```

###### `SetFaces`

```foundation
fn SetFaces(self, value Map<String, String>) void
```

###### `SetModel`

```foundation
fn SetModel(self, value VsdModel) void
```

#### `Vsd`

```foundation
struct Vsd
```

Implements: `Handle<Vsd>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Vsd
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Vsd) bool
```

#### `VsdBuf`

```foundation
struct VsdBuf
```

Implements: `Handle<VsdBuf>`.

##### Methods

###### `AtEnd`

```foundation
fn AtEnd(self) bool
```

###### `Bytes`

```foundation
fn Bytes(self, n i64) Octets
```

###### `Clone`

```foundation
fn Clone(self) VsdBuf
```

###### `D`

```foundation
fn D(self) Octets
```

###### `Dbl`

```foundation
fn Dbl(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Length`

```foundation
fn Length(self) i64
```

###### `Pos`

```foundation
fn Pos(self) i64
```

###### `Remaining`

```foundation
fn Remaining(self) i64
```

###### `S16`

```foundation
fn S16(self) i32
```

###### `S32`

```foundation
fn S32(self) i32
```

###### `Same`

```foundation
fn Same(self, other VsdBuf) bool
```

###### `Seek`

```foundation
fn Seek(self, p i64) void
```

###### `SetD`

```foundation
fn SetD(self, value Octets) void
```

###### `SetPos`

```foundation
fn SetPos(self, value i64) void
```

###### `Skip`

```foundation
fn Skip(self, n i64) void
```

###### `U16`

```foundation
fn U16(self) u32
```

###### `U32`

```foundation
fn U32(self) u32
```

###### `U8`

```foundation
fn U8(self) u8
```

#### `VsdBuilder`

```foundation
struct VsdBuilder
```

Implements: `Handle<VsdBuilder>`.

##### Methods

###### `ApplyStyle`

```foundation
fn ApplyStyle(self, s VsdShape, master VsdShape, st Style, oneD bool) void
```

###### `Attach`

```foundation
fn Attach(self, e Endpoint, target u32) void
```

###### `BuildConnector`

```foundation
fn BuildConnector(self, s VsdShape, master VsdShape, xf VsdShape, parent Matrix, local Matrix) Connector
```

###### `BuildItem`

```foundation
fn BuildItem(self, s VsdShape, owner VsdPage, parent Matrix, scope VsdPage) Item
```

###### `BuildPage`

```foundation
fn BuildPage(self, vp VsdPage, id String) Page
```

###### `BuildPath`

```foundation
fn BuildPath(self, g VsdGeom, owner VsdShape, w f64, h f64) PathData
```

###### `BuildShape`

```foundation
fn BuildShape(self, s VsdShape, master VsdShape, xf VsdShape, local Matrix) Shape
```

###### `Clone`

```foundation
fn Clone(self) VsdBuilder
```

###### `ConnectorShapes`

```foundation
fn ConnectorShapes(self) List<VsdShape>
```

###### `Document`

```foundation
fn Document(self) Result<Document, Fault>
```

###### `Geometry`

```foundation
fn Geometry(self, s VsdShape, master VsdShape, xf VsdShape, &fromMaster bool) List<GeomPart>
```

###### `GlueNear`

```foundation
fn GlueNear(self, e Endpoint, c Connector) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Items`

```foundation
fn Items(self) Map<u32, Item>
```

###### `LayerPage`

```foundation
fn LayerPage(self) VsdPage
```

###### `Layers`

```foundation
fn Layers(self) List<Layer>
```

###### `LocalMatrix`

```foundation
fn LocalMatrix(self, x VsdShape) Matrix
```

###### `M`

```foundation
fn M(self) VsdModel
```

###### `MasterOf`

```foundation
fn MasterOf(self, s VsdShape, scope VsdPage) VsdShape
```

###### `PageH`

```foundation
fn PageH(self) f64
```

###### `PageNo`

```foundation
fn PageNo(self) i32
```

###### `PagePoint`

```foundation
fn PagePoint(self, parent Matrix, x f64, y f64) Point
```

###### `Prefix`

```foundation
fn Prefix(self) String
```

###### `Prop`

```foundation
fn Prop(self, s VsdShape, master VsdShape, kind i32) VsdProps
```

###### `Same`

```foundation
fn Same(self, other VsdBuilder) bool
```

###### `SetConnectorShapes`

```foundation
fn SetConnectorShapes(self, value List<VsdShape>) void
```

###### `SetItems`

```foundation
fn SetItems(self, value Map<u32, Item>) void
```

###### `SetLayerPage`

```foundation
fn SetLayerPage(self, value VsdPage) void
```

###### `SetLayers`

```foundation
fn SetLayers(self, value List<Layer>) void
```

###### `SetM`

```foundation
fn SetM(self, value VsdModel) void
```

###### `SetPageH`

```foundation
fn SetPageH(self, value f64) void
```

###### `SetPageNo`

```foundation
fn SetPageNo(self, value i32) void
```

###### `SetPrefix`

```foundation
fn SetPrefix(self, value String) void
```

###### `Stencil`

```foundation
fn Stencil(self) Result<UserStencil, Fault>
```

###### `StyleProp`

```foundation
fn StyleProp(self, id u32, kind i32, depth i32) VsdProps
```

###### `ToPx`

```foundation
fn ToPx(self) Matrix
```

#### `VsdConnect`

```foundation
struct VsdConnect
```

Implements: `Handle<VsdConnect>`.

##### Methods

###### `Begin`

```foundation
fn Begin(self) bool
```

###### `Clone`

```foundation
fn Clone(self) VsdConnect
```

###### `From`

```foundation
fn From(self) u32
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other VsdConnect) bool
```

###### `SetBegin`

```foundation
fn SetBegin(self, value bool) void
```

###### `SetFrom`

```foundation
fn SetFrom(self, value u32) void
```

###### `SetTo`

```foundation
fn SetTo(self, value u32) void
```

###### `To`

```foundation
fn To(self) u32
```

#### `VsdGeom`

```foundation
struct VsdGeom
```

Implements: `Handle<VsdGeom>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) VsdGeom
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `NoFill`

```foundation
fn NoFill(self) bool
```

###### `NoLine`

```foundation
fn NoLine(self) bool
```

###### `NoShow`

```foundation
fn NoShow(self) bool
```

###### `Order`

```foundation
fn Order(self) List<u32>
```

###### `Ordered`

```foundation
fn Ordered(self) List<VsdRow>
```

###### `Rows`

```foundation
fn Rows(self) List<VsdRow>
```

###### `Same`

```foundation
fn Same(self, other VsdGeom) bool
```

###### `SetNoFill`

```foundation
fn SetNoFill(self, value bool) void
```

###### `SetNoLine`

```foundation
fn SetNoLine(self, value bool) void
```

###### `SetNoShow`

```foundation
fn SetNoShow(self, value bool) void
```

###### `SetOrder`

```foundation
fn SetOrder(self, value List<u32>) void
```

###### `SetRows`

```foundation
fn SetRows(self, value List<VsdRow>) void
```

#### `VsdLayer`

```foundation
struct VsdLayer
```

Implements: `Handle<VsdLayer>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) VsdLayer
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) u32
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Printable`

```foundation
fn Printable(self) bool
```

###### `Same`

```foundation
fn Same(self, other VsdLayer) bool
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value u32) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetPrintable`

```foundation
fn SetPrintable(self, value bool) void
```

###### `SetVisible`

```foundation
fn SetVisible(self, value bool) void
```

###### `Visible`

```foundation
fn Visible(self) bool
```

#### `VsdModel`

```foundation
struct VsdModel
```

Implements: `Handle<VsdModel>`.

##### Methods

###### `BuildDocument`

```foundation
fn BuildDocument(self) Result<Document, Fault>
```

###### `BuildStencil`

```foundation
fn BuildStencil(self) Result<UserStencil, Fault>
```

###### `Clone`

```foundation
fn Clone(self) VsdModel
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Master`

```foundation
fn Master(self, id u32) VsdPage
```

###### `Masters`

```foundation
fn Masters(self) List<VsdPage>
```

###### `Pages`

```foundation
fn Pages(self) List<VsdPage>
```

###### `Same`

```foundation
fn Same(self, other VsdModel) bool
```

###### `SetMasters`

```foundation
fn SetMasters(self, value List<VsdPage>) void
```

###### `SetPages`

```foundation
fn SetPages(self, value List<VsdPage>) void
```

###### `SetStyles`

```foundation
fn SetStyles(self, value Map<u32, VsdShape>) void
```

###### `SetVersion`

```foundation
fn SetVersion(self, value i32) void
```

###### `Styles`

```foundation
fn Styles(self) Map<u32, VsdShape>
```

###### `Version`

```foundation
fn Version(self) i32
```

#### `VsdPage`

```foundation
struct VsdPage
```

Implements: `Handle<VsdPage>`.

##### Methods

###### `BackId`

```foundation
fn BackId(self) u32
```

###### `Background`

```foundation
fn Background(self) bool
```

###### `ChildrenOf`

```foundation
fn ChildrenOf(self, g VsdShape) List<VsdShape>
```

###### `Clone`

```foundation
fn Clone(self) VsdPage
```

###### `Connects`

```foundation
fn Connects(self) List<VsdConnect>
```

###### `Find`

```foundation
fn Find(self, id u32) VsdShape
```

###### `First`

```foundation
fn First(self) VsdShape
```

###### `Height`

```foundation
fn Height(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) u32
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `IsTop`

```foundation
fn IsTop(self, s VsdShape) bool
```

###### `Layers`

```foundation
fn Layers(self) List<VsdLayer>
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Order`

```foundation
fn Order(self) List<u32>
```

###### `Same`

```foundation
fn Same(self, other VsdPage) bool
```

###### `SetBackId`

```foundation
fn SetBackId(self, value u32) void
```

###### `SetBackground`

```foundation
fn SetBackground(self, value bool) void
```

###### `SetConnects`

```foundation
fn SetConnects(self, value List<VsdConnect>) void
```

###### `SetHeight`

```foundation
fn SetHeight(self, value f64) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value u32) void
```

###### `SetLayers`

```foundation
fn SetLayers(self, value List<VsdLayer>) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetOrder`

```foundation
fn SetOrder(self, value List<u32>) void
```

###### `SetShapes`

```foundation
fn SetShapes(self, value List<VsdShape>) void
```

###### `SetWidth`

```foundation
fn SetWidth(self, value f64) void
```

###### `Shapes`

```foundation
fn Shapes(self) List<VsdShape>
```

###### `SortBy`

```foundation
fn SortBy(self, list List<VsdShape>, ids List<u32>) List<VsdShape>
```

###### `Top`

```foundation
fn Top(self) List<VsdShape>
```

###### `Width`

```foundation
fn Width(self) f64
```

#### `VsdParser`

```foundation
struct VsdParser
```

Implements: `Handle<VsdParser>`.

##### Methods

###### `AddRow`

```foundation
fn AddRow(self, r VsdRow) void
```

###### `ChunkHeader`

```foundation
fn ChunkHeader(self, b VsdBuf) bool
```

###### `Clone`

```foundation
fn Clone(self) VsdParser
```

###### `ColorFromIndex`

```foundation
fn ColorFromIndex(self, idx u32) String
```

###### `Colors`

```foundation
fn Colors(self) List<String>
```

###### `Cur`

```foundation
fn Cur(self) VsdShape
```

###### `CurGeom`

```foundation
fn CurGeom(self) VsdGeom
```

###### `CurLevel`

```foundation
fn CurLevel(self) u32
```

###### `CurRole`

```foundation
fn CurRole(self) i32
```

###### `CurShapeId`

```foundation
fn CurShapeId(self) u32
```

###### `Decompress`

```foundation
fn Decompress(self, offset u32, length u32, compressed bool) Octets
```

###### `Depth`

```foundation
fn Depth(self) i32
```

###### `Doc`

```foundation
fn Doc(self) Octets
```

###### `Flush`

```foundation
fn Flush(self) void
```

###### `Fonts`

```foundation
fn Fonts(self) Map<u32, String>
```

###### `Geom`

```foundation
fn Geom(self) VsdGeom
```

###### `GetUint`

```foundation
fn GetUint(self, b VsdBuf) u32
```

###### `HId`

```foundation
fn HId(self) u32
```

###### `HLen`

```foundation
fn HLen(self) i64
```

###### `HLevel`

```foundation
fn HLevel(self) u32
```

###### `HList`

```foundation
fn HList(self) u32
```

###### `HTrailer`

```foundation
fn HTrailer(self) i64
```

###### `HType`

```foundation
fn HType(self) u32
```

###### `HUnknown`

```foundation
fn HUnknown(self) u32
```

###### `HandleBlob`

```foundation
fn HandleBlob(self, b VsdBuf, shift i32, level u32) void
```

###### `HandleChunk`

```foundation
fn HandleChunk(self, b VsdBuf) void
```

###### `HandleChunks`

```foundation
fn HandleChunks(self, b VsdBuf, level u32) void
```

###### `HandleRecords`

```foundation
fn HandleRecords(self, b VsdBuf) void
```

###### `HandleStream`

```foundation
fn HandleStream(self, ptr VsdPtr, idx i32, level u32) void
```

###### `HandleStreams`

```foundation
fn HandleStreams(self, b VsdBuf, ptrType u32, shift i32, level u32) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `InStyles`

```foundation
fn InStyles(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LevelChange`

```foundation
fn LevelChange(self, level u32) void
```

###### `Model`

```foundation
fn Model(self) VsdModel
```

###### `NameFor`

```foundation
fn NameFor(self, idx u32, level u32) String
```

###### `NameMaps`

```foundation
fn NameMaps(self) Map<u32, Map<u32, String>>
```

###### `Names`

```foundation
fn Names(self) Map<u32, String>
```

###### `Page`

```foundation
fn Page(self) VsdPage
```

###### `PageName`

```foundation
fn PageName(self) String
```

###### `Parse`

```foundation
fn Parse(self) Result<bool, Fault>
```

###### `ReadChar`

```foundation
fn ReadChar(self, b VsdBuf) void
```

###### `ReadFill`

```foundation
fn ReadFill(self, b VsdBuf) void
```

###### `ReadLine`

```foundation
fn ReadLine(self, b VsdBuf) void
```

###### `ReadMisc`

```foundation
fn ReadMisc(self, b VsdBuf, start i64) void
```

###### `ReadNameIdx`

```foundation
fn ReadNameIdx(self, b VsdBuf) void
```

###### `ReadNurbs`

```foundation
fn ReadNurbs(self, b VsdBuf, start i64) void
```

###### `ReadOrder`

```foundation
fn ReadOrder(self, b VsdBuf) List<u32>
```

###### `ReadPointer`

```foundation
fn ReadPointer(self, b VsdBuf) VsdPtr
```

###### `ReadPolyline`

```foundation
fn ReadPolyline(self, b VsdBuf, start i64) void
```

###### `ReadShape`

```foundation
fn ReadShape(self, b VsdBuf) void
```

###### `ReadShapeData`

```foundation
fn ReadShapeData(self, b VsdBuf) void
```

###### `ReadTextBytes`

```foundation
fn ReadTextBytes(self, b VsdBuf, n i64) String
```

###### `Same`

```foundation
fn Same(self, other VsdParser) bool
```

###### `SetColors`

```foundation
fn SetColors(self, value List<String>) void
```

###### `SetCur`

```foundation
fn SetCur(self, value VsdShape) void
```

###### `SetCurGeom`

```foundation
fn SetCurGeom(self, value VsdGeom) void
```

###### `SetCurLevel`

```foundation
fn SetCurLevel(self, value u32) void
```

###### `SetCurRole`

```foundation
fn SetCurRole(self, value i32) void
```

###### `SetCurShapeId`

```foundation
fn SetCurShapeId(self, value u32) void
```

###### `SetDepth`

```foundation
fn SetDepth(self, value i32) void
```

###### `SetDoc`

```foundation
fn SetDoc(self, value Octets) void
```

###### `SetFonts`

```foundation
fn SetFonts(self, value Map<u32, String>) void
```

###### `SetHId`

```foundation
fn SetHId(self, value u32) void
```

###### `SetHLen`

```foundation
fn SetHLen(self, value i64) void
```

###### `SetHLevel`

```foundation
fn SetHLevel(self, value u32) void
```

###### `SetHList`

```foundation
fn SetHList(self, value u32) void
```

###### `SetHTrailer`

```foundation
fn SetHTrailer(self, value i64) void
```

###### `SetHType`

```foundation
fn SetHType(self, value u32) void
```

###### `SetHUnknown`

```foundation
fn SetHUnknown(self, value u32) void
```

###### `SetInStyles`

```foundation
fn SetInStyles(self, value bool) void
```

###### `SetModel`

```foundation
fn SetModel(self, value VsdModel) void
```

###### `SetNameMaps`

```foundation
fn SetNameMaps(self, value Map<u32, Map<u32, String>>) void
```

###### `SetNames`

```foundation
fn SetNames(self, value Map<u32, String>) void
```

###### `SetPage`

```foundation
fn SetPage(self, value VsdPage) void
```

###### `SetPageName`

```foundation
fn SetPageName(self, value String) void
```

###### `SetShapeLevel`

```foundation
fn SetShapeLevel(self, value u32) void
```

###### `SetStreamCount`

```foundation
fn SetStreamCount(self, value i32) void
```

###### `SetVersion`

```foundation
fn SetVersion(self, value i32) void
```

###### `SetVisited`

```foundation
fn SetVisited(self, value Set<u32>) void
```

###### `ShapeLevel`

```foundation
fn ShapeLevel(self) u32
```

###### `StreamCount`

```foundation
fn StreamCount(self) i32
```

###### `Version`

```foundation
fn Version(self) i32
```

###### `Visited`

```foundation
fn Visited(self) Set<u32>
```

#### `VsdPolyData`

```foundation
struct VsdPolyData
```

Implements: `Handle<VsdPolyData>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) VsdPolyData
```

###### `Degree`

```foundation
fn Degree(self) i32
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Knots`

```foundation
fn Knots(self) List<f64>
```

###### `LastKnot`

```foundation
fn LastKnot(self) f64
```

###### `Nurbs`

```foundation
fn Nurbs(self) bool
```

###### `Pts`

```foundation
fn Pts(self) List<f64>
```

###### `Same`

```foundation
fn Same(self, other VsdPolyData) bool
```

###### `SetDegree`

```foundation
fn SetDegree(self, value i32) void
```

###### `SetKnots`

```foundation
fn SetKnots(self, value List<f64>) void
```

###### `SetLastKnot`

```foundation
fn SetLastKnot(self, value f64) void
```

###### `SetNurbs`

```foundation
fn SetNurbs(self, value bool) void
```

###### `SetPts`

```foundation
fn SetPts(self, value List<f64>) void
```

###### `SetWeights`

```foundation
fn SetWeights(self, value List<f64>) void
```

###### `SetXtype`

```foundation
fn SetXtype(self, value i32) void
```

###### `SetYtype`

```foundation
fn SetYtype(self, value i32) void
```

###### `Weights`

```foundation
fn Weights(self) List<f64>
```

###### `Xtype`

```foundation
fn Xtype(self) i32
```

###### `Ytype`

```foundation
fn Ytype(self) i32
```

#### `VsdProps`

```foundation
struct VsdProps
```

Implements: `Handle<VsdProps>`.

##### Methods

###### `Align`

```foundation
fn Align(self) i32
```

###### `ArrowSize`

```foundation
fn ArrowSize(self) f64
```

###### `BeginArrow`

```foundation
fn BeginArrow(self) i32
```

###### `CharStyle`

```foundation
fn CharStyle(self) i32
```

###### `Clone`

```foundation
fn Clone(self) VsdProps
```

###### `EndArrow`

```foundation
fn EndArrow(self) i32
```

###### `FillBg`

```foundation
fn FillBg(self) String
```

###### `FillColor`

```foundation
fn FillColor(self) String
```

###### `FillPattern`

```foundation
fn FillPattern(self) i32
```

###### `FillTrans`

```foundation
fn FillTrans(self) f64
```

###### `Font`

```foundation
fn Font(self) String
```

###### `FontSize`

```foundation
fn FontSize(self) f64
```

###### `HasBlock`

```foundation
fn HasBlock(self) bool
```

###### `HasChar`

```foundation
fn HasChar(self) bool
```

###### `HasFill`

```foundation
fn HasFill(self) bool
```

###### `HasLine`

```foundation
fn HasLine(self) bool
```

###### `HasPara`

```foundation
fn HasPara(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LineColor`

```foundation
fn LineColor(self) String
```

###### `LinePattern`

```foundation
fn LinePattern(self) i32
```

###### `LineTrans`

```foundation
fn LineTrans(self) f64
```

###### `LineWidth`

```foundation
fn LineWidth(self) f64
```

###### `Rounding`

```foundation
fn Rounding(self) f64
```

###### `Same`

```foundation
fn Same(self, other VsdProps) bool
```

###### `SetAlign`

```foundation
fn SetAlign(self, value i32) void
```

###### `SetArrowSize`

```foundation
fn SetArrowSize(self, value f64) void
```

###### `SetBeginArrow`

```foundation
fn SetBeginArrow(self, value i32) void
```

###### `SetCharStyle`

```foundation
fn SetCharStyle(self, value i32) void
```

###### `SetEndArrow`

```foundation
fn SetEndArrow(self, value i32) void
```

###### `SetFillBg`

```foundation
fn SetFillBg(self, value String) void
```

###### `SetFillColor`

```foundation
fn SetFillColor(self, value String) void
```

###### `SetFillPattern`

```foundation
fn SetFillPattern(self, value i32) void
```

###### `SetFillTrans`

```foundation
fn SetFillTrans(self, value f64) void
```

###### `SetFont`

```foundation
fn SetFont(self, value String) void
```

###### `SetFontSize`

```foundation
fn SetFontSize(self, value f64) void
```

###### `SetHasBlock`

```foundation
fn SetHasBlock(self, value bool) void
```

###### `SetHasChar`

```foundation
fn SetHasChar(self, value bool) void
```

###### `SetHasFill`

```foundation
fn SetHasFill(self, value bool) void
```

###### `SetHasLine`

```foundation
fn SetHasLine(self, value bool) void
```

###### `SetHasPara`

```foundation
fn SetHasPara(self, value bool) void
```

###### `SetLineColor`

```foundation
fn SetLineColor(self, value String) void
```

###### `SetLinePattern`

```foundation
fn SetLinePattern(self, value i32) void
```

###### `SetLineTrans`

```foundation
fn SetLineTrans(self, value f64) void
```

###### `SetLineWidth`

```foundation
fn SetLineWidth(self, value f64) void
```

###### `SetRounding`

```foundation
fn SetRounding(self, value f64) void
```

###### `SetShadowColor`

```foundation
fn SetShadowColor(self, value String) void
```

###### `SetShadowPattern`

```foundation
fn SetShadowPattern(self, value i32) void
```

###### `SetStrike`

```foundation
fn SetStrike(self, value bool) void
```

###### `SetTextColor`

```foundation
fn SetTextColor(self, value String) void
```

###### `SetTextTrans`

```foundation
fn SetTextTrans(self, value f64) void
```

###### `SetValign`

```foundation
fn SetValign(self, value i32) void
```

###### `ShadowColor`

```foundation
fn ShadowColor(self) String
```

###### `ShadowPattern`

```foundation
fn ShadowPattern(self) i32
```

###### `Strike`

```foundation
fn Strike(self) bool
```

###### `TextColor`

```foundation
fn TextColor(self) String
```

###### `TextTrans`

```foundation
fn TextTrans(self) f64
```

###### `Valign`

```foundation
fn Valign(self) i32
```

#### `VsdPtr`

```foundation
struct VsdPtr
```

Implements: `Handle<VsdPtr>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) VsdPtr
```

###### `Format`

```foundation
fn Format(self) u32
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Length`

```foundation
fn Length(self) u32
```

###### `Offset`

```foundation
fn Offset(self) u32
```

###### `Same`

```foundation
fn Same(self, other VsdPtr) bool
```

###### `SetFormat`

```foundation
fn SetFormat(self, value u32) void
```

###### `SetLength`

```foundation
fn SetLength(self, value u32) void
```

###### `SetOffset`

```foundation
fn SetOffset(self, value u32) void
```

###### `SetType`

```foundation
fn SetType(self, value u32) void
```

###### `Type`

```foundation
fn Type(self) u32
```

#### `VsdRow`

```foundation
struct VsdRow
```

Implements: `Handle<VsdRow>`.

##### Methods

###### `A`

```foundation
fn A(self) f64
```

###### `B`

```foundation
fn B(self) f64
```

###### `C`

```foundation
fn C(self) f64
```

###### `Clone`

```foundation
fn Clone(self) VsdRow
```

###### `D`

```foundation
fn D(self) f64
```

###### `DataId`

```foundation
fn DataId(self) u32
```

###### `Degree`

```foundation
fn Degree(self) i32
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) u32
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Kind`

```foundation
fn Kind(self) i32
```

###### `Knot`

```foundation
fn Knot(self) f64
```

###### `KnotPrev`

```foundation
fn KnotPrev(self) f64
```

###### `Knots`

```foundation
fn Knots(self) List<f64>
```

###### `Pts`

```foundation
fn Pts(self) List<f64>
```

###### `Same`

```foundation
fn Same(self, other VsdRow) bool
```

###### `SetA`

```foundation
fn SetA(self, value f64) void
```

###### `SetB`

```foundation
fn SetB(self, value f64) void
```

###### `SetC`

```foundation
fn SetC(self, value f64) void
```

###### `SetD`

```foundation
fn SetD(self, value f64) void
```

###### `SetDataId`

```foundation
fn SetDataId(self, value u32) void
```

###### `SetDegree`

```foundation
fn SetDegree(self, value i32) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value u32) void
```

###### `SetKind`

```foundation
fn SetKind(self, value i32) void
```

###### `SetKnot`

```foundation
fn SetKnot(self, value f64) void
```

###### `SetKnotPrev`

```foundation
fn SetKnotPrev(self, value f64) void
```

###### `SetKnots`

```foundation
fn SetKnots(self, value List<f64>) void
```

###### `SetPts`

```foundation
fn SetPts(self, value List<f64>) void
```

###### `SetWeight`

```foundation
fn SetWeight(self, value f64) void
```

###### `SetWeightPrev`

```foundation
fn SetWeightPrev(self, value f64) void
```

###### `SetWeights`

```foundation
fn SetWeights(self, value List<f64>) void
```

###### `SetX`

```foundation
fn SetX(self, value f64) void
```

###### `SetXtype`

```foundation
fn SetXtype(self, value i32) void
```

###### `SetY`

```foundation
fn SetY(self, value f64) void
```

###### `SetYtype`

```foundation
fn SetYtype(self, value i32) void
```

###### `Weight`

```foundation
fn Weight(self) f64
```

###### `WeightPrev`

```foundation
fn WeightPrev(self) f64
```

###### `Weights`

```foundation
fn Weights(self) List<f64>
```

###### `X`

```foundation
fn X(self) f64
```

###### `Xtype`

```foundation
fn Xtype(self) i32
```

###### `Y`

```foundation
fn Y(self) f64
```

###### `Ytype`

```foundation
fn Ytype(self) i32
```

#### `VsdShape`

```foundation
struct VsdShape
```

Implements: `Handle<VsdShape>`.

##### Methods

###### `Angle`

```foundation
fn Angle(self) f64
```

###### `BeginId`

```foundation
fn BeginId(self) u32
```

###### `Bx`

```foundation
fn Bx(self) f64
```

###### `By`

```foundation
fn By(self) f64
```

###### `Clone`

```foundation
fn Clone(self) VsdShape
```

###### `Data`

```foundation
fn Data(self) Map<u32, VsdPolyData>
```

###### `EndId`

```foundation
fn EndId(self) u32
```

###### `Ex`

```foundation
fn Ex(self) f64
```

###### `Ey`

```foundation
fn Ey(self) f64
```

###### `Fields`

```foundation
fn Fields(self) List<DataField>
```

###### `FillStyle`

```foundation
fn FillStyle(self) u32
```

###### `FlipX`

```foundation
fn FlipX(self) bool
```

###### `FlipY`

```foundation
fn FlipY(self) bool
```

###### `Foreign`

```foundation
fn Foreign(self) Octets
```

###### `ForeignFormat`

```foundation
fn ForeignFormat(self) i32
```

###### `ForeignType`

```foundation
fn ForeignType(self) i32
```

###### `Geoms`

```foundation
fn Geoms(self) List<VsdGeom>
```

###### `HasXform`

```foundation
fn HasXform(self) bool
```

###### `Height`

```foundation
fn Height(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) u32
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Layers`

```foundation
fn Layers(self) String
```

###### `LineStyle`

```foundation
fn LineStyle(self) u32
```

###### `Link`

```foundation
fn Link(self) String
```

###### `LocX`

```foundation
fn LocX(self) f64
```

###### `LocY`

```foundation
fn LocY(self) f64
```

###### `MasterPage`

```foundation
fn MasterPage(self) u32
```

###### `MasterShape`

```foundation
fn MasterShape(self) u32
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Names`

```foundation
fn Names(self) Map<u32, String>
```

###### `OneD`

```foundation
fn OneD(self) bool
```

###### `Order`

```foundation
fn Order(self) List<u32>
```

###### `Parent`

```foundation
fn Parent(self) u32
```

###### `PinX`

```foundation
fn PinX(self) f64
```

###### `PinY`

```foundation
fn PinY(self) f64
```

###### `Props`

```foundation
fn Props(self) VsdProps
```

###### `Same`

```foundation
fn Same(self, other VsdShape) bool
```

###### `SetAngle`

```foundation
fn SetAngle(self, value f64) void
```

###### `SetBeginId`

```foundation
fn SetBeginId(self, value u32) void
```

###### `SetBx`

```foundation
fn SetBx(self, value f64) void
```

###### `SetBy`

```foundation
fn SetBy(self, value f64) void
```

###### `SetData`

```foundation
fn SetData(self, value Map<u32, VsdPolyData>) void
```

###### `SetEndId`

```foundation
fn SetEndId(self, value u32) void
```

###### `SetEx`

```foundation
fn SetEx(self, value f64) void
```

###### `SetEy`

```foundation
fn SetEy(self, value f64) void
```

###### `SetFields`

```foundation
fn SetFields(self, value List<DataField>) void
```

###### `SetFillStyle`

```foundation
fn SetFillStyle(self, value u32) void
```

###### `SetFlipX`

```foundation
fn SetFlipX(self, value bool) void
```

###### `SetFlipY`

```foundation
fn SetFlipY(self, value bool) void
```

###### `SetForeign`

```foundation
fn SetForeign(self, value Octets) void
```

###### `SetForeignFormat`

```foundation
fn SetForeignFormat(self, value i32) void
```

###### `SetForeignType`

```foundation
fn SetForeignType(self, value i32) void
```

###### `SetGeoms`

```foundation
fn SetGeoms(self, value List<VsdGeom>) void
```

###### `SetHasXform`

```foundation
fn SetHasXform(self, value bool) void
```

###### `SetHeight`

```foundation
fn SetHeight(self, value f64) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value u32) void
```

###### `SetLayers`

```foundation
fn SetLayers(self, value String) void
```

###### `SetLineStyle`

```foundation
fn SetLineStyle(self, value u32) void
```

###### `SetLink`

```foundation
fn SetLink(self, value String) void
```

###### `SetLocX`

```foundation
fn SetLocX(self, value f64) void
```

###### `SetLocY`

```foundation
fn SetLocY(self, value f64) void
```

###### `SetMasterPage`

```foundation
fn SetMasterPage(self, value u32) void
```

###### `SetMasterShape`

```foundation
fn SetMasterShape(self, value u32) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetNames`

```foundation
fn SetNames(self, value Map<u32, String>) void
```

###### `SetOneD`

```foundation
fn SetOneD(self, value bool) void
```

###### `SetOrder`

```foundation
fn SetOrder(self, value List<u32>) void
```

###### `SetParent`

```foundation
fn SetParent(self, value u32) void
```

###### `SetPinX`

```foundation
fn SetPinX(self, value f64) void
```

###### `SetPinY`

```foundation
fn SetPinY(self, value f64) void
```

###### `SetProps`

```foundation
fn SetProps(self, value VsdProps) void
```

###### `SetText`

```foundation
fn SetText(self, value Option<String>) void
```

###### `SetTextStyle`

```foundation
fn SetTextStyle(self, value u32) void
```

###### `SetType`

```foundation
fn SetType(self, value u32) void
```

###### `SetWidth`

```foundation
fn SetWidth(self, value f64) void
```

###### `Text`

```foundation
fn Text(self) Option<String>
```

###### `TextStyle`

```foundation
fn TextStyle(self) u32
```

###### `Type`

```foundation
fn Type(self) u32
```

###### `Width`

```foundation
fn Width(self) f64
```

#### `Vsdx`

```foundation
struct Vsdx
```

Implements: `Handle<Vsdx>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Vsdx
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other Vsdx) bool
```

#### `VsdxReader`

```foundation
struct VsdxReader
```

Implements: `Handle<VsdxReader>`.

##### Methods

###### `ApplyConnect`

```foundation
fn ApplyConnect(self, cn Node) void
```

###### `BackRefs`

```foundation
fn BackRefs(self) Map<Page, String>
```

###### `BuildConnector`

```foundation
fn BuildConnector(self, s VSheet, parent Matrix, local Matrix) Connector
```

###### `BuildGroup`

```foundation
fn BuildGroup(self, s VSheet, local Matrix) Group
```

###### `BuildItem`

```foundation
fn BuildItem(self, s VSheet, parent Matrix) Item
```

###### `BuildOwn`

```foundation
fn BuildOwn(self, s VSheet, parent Matrix) Item
```

###### `BuildShape`

```foundation
fn BuildShape(self, s VSheet, local Matrix) Shape
```

###### `BuildStencilMasters`

```foundation
fn BuildStencilMasters(self) void
```

###### `Clone`

```foundation
fn Clone(self) VsdxReader
```

###### `ColorValue`

```foundation
fn ColorValue(self, n Node) String
```

###### `Doc`

```foundation
fn Doc(self) Document
```

###### `GetCell`

```foundation
fn GetCell(self, s VSheet, name String) VCell
```

###### `HasUser`

```foundation
fn HasUser(self, s VSheet, name String) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdMap`

```foundation
fn IdMap(self) Map<i32, Item>
```

###### `ImportContext`

```foundation
fn ImportContext(self, sh ShapeSheet) SheetContext
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LastSheet`

```foundation
fn LastSheet(self) ShapeSheet
```

###### `LayerIds`

```foundation
fn LayerIds(self) List<String>
```

###### `LocalMatrix`

```foundation
fn LocalMatrix(self, s VSheet) Matrix
```

###### `MasterDisplay`

```foundation
fn MasterDisplay(self) Map<i32, String>
```

###### `MasterHeight`

```foundation
fn MasterHeight(self) Map<i32, f64>
```

###### `MasterHidden`

```foundation
fn MasterHidden(self) Set<i32>
```

###### `MasterNames`

```foundation
fn MasterNames(self) Map<i32, String>
```

###### `MasterOrder`

```foundation
fn MasterOrder(self) List<i32>
```

###### `MasterPrompt`

```foundation
fn MasterPrompt(self) Map<i32, String>
```

###### `Masters`

```foundation
fn Masters(self) Map<i32, VSheet>
```

###### `Nesting`

```foundation
fn Nesting(self) i32
```

###### `Num`

```foundation
fn Num(self, s VSheet, name String, fallback f64) f64
```

###### `OnlyEllipse`

```foundation
fn OnlyEllipse(self, s VSheet) bool
```

###### `OwnFile`

```foundation
fn OwnFile(self) bool
```

###### `OwnGeometry`

```foundation
fn OwnGeometry(self, s VSheet, local Matrix) PathShape
```

###### `OwnTheme`

```foundation
fn OwnTheme(self) String
```

###### `OwnVariant`

```foundation
fn OwnVariant(self) i32
```

###### `PackageTitle`

```foundation
fn PackageTitle(self) String
```

###### `Page`

```foundation
fn Page(self) Page
```

###### `PageDir`

```foundation
fn PageDir(self) String
```

###### `PageH`

```foundation
fn PageH(self) f64
```

###### `PagePoint`

```foundation
fn PagePoint(self, parent Matrix, x f64, y f64) Point
```

###### `PageRelTargets`

```foundation
fn PageRelTargets(self) Map<String, String>
```

###### `Ppi`

```foundation
fn Ppi(self) f64
```

###### `Read`

```foundation
fn Read(self) Result<Document, Fault>
```

###### `ReadComments`

```foundation
fn ReadComments(self, part String) void
```

###### `ReadFields`

```foundation
fn ReadFields(self, s VSheet, it Item) void
```

###### `ReadGuide`

```foundation
fn ReadGuide(self, s VSheet) void
```

###### `ReadLayer`

```foundation
fn ReadLayer(self, s VSheet, it Item) void
```

###### `ReadLink`

```foundation
fn ReadLink(self, s VSheet, it Item) void
```

###### `ReadMasters`

```foundation
fn ReadMasters(self, part String) Result<bool, Fault>
```

###### `ReadPage`

```foundation
fn ReadPage(self, pn Node, psheet VSheet, part String) Result<bool, Fault>
```

###### `ReadPageJumps`

```foundation
fn ReadPageJumps(self, psheet VSheet) void
```

###### `ReadPageScale`

```foundation
fn ReadPageScale(self, psheet VSheet) void
```

###### `ReadPorts`

```foundation
fn ReadPorts(self, sh ShapeSheet, shape Shape) void
```

###### `ReadQuickStyle`

```foundation
fn ReadQuickStyle(self, s VSheet, st Style) void
```

###### `ReadRels`

```foundation
fn ReadRels(self, part String, &byType Map<String, String>) Result<Map<String, String>, Fault>
```

###### `ReadStyle`

```foundation
fn ReadStyle(self, s VSheet, st Style, oneD bool) void
```

###### `ReadTheme`

```foundation
fn ReadTheme(self, part String) void
```

###### `Register`

```foundation
fn Register(self, s VSheet, it Item) void
```

###### `RemapSheetRefs`

```foundation
fn RemapSheetRefs(self, f String) String
```

###### `ResolveMaster`

```foundation
fn ResolveMaster(self, local VSheet, parentMaster VSheet) VSheet
```

###### `RichMarkup`

```foundation
fn RichMarkup(self, s VSheet, st Style, text String) String
```

###### `Same`

```foundation
fn Same(self, other VsdxReader) bool
```

###### `SectionCell`

```foundation
fn SectionCell(self, s VSheet, section String, name String) VCell
```

###### `SetBackRefs`

```foundation
fn SetBackRefs(self, value Map<Page, String>) void
```

###### `SetDoc`

```foundation
fn SetDoc(self, value Document) void
```

###### `SetIdMap`

```foundation
fn SetIdMap(self, value Map<i32, Item>) void
```

###### `SetLastSheet`

```foundation
fn SetLastSheet(self, value ShapeSheet) void
```

###### `SetLayerIds`

```foundation
fn SetLayerIds(self, value List<String>) void
```

###### `SetMasterDisplay`

```foundation
fn SetMasterDisplay(self, value Map<i32, String>) void
```

###### `SetMasterHeight`

```foundation
fn SetMasterHeight(self, value Map<i32, f64>) void
```

###### `SetMasterHidden`

```foundation
fn SetMasterHidden(self, value Set<i32>) void
```

###### `SetMasterNames`

```foundation
fn SetMasterNames(self, value Map<i32, String>) void
```

###### `SetMasterOrder`

```foundation
fn SetMasterOrder(self, value List<i32>) void
```

###### `SetMasterPrompt`

```foundation
fn SetMasterPrompt(self, value Map<i32, String>) void
```

###### `SetMasters`

```foundation
fn SetMasters(self, value Map<i32, VSheet>) void
```

###### `SetNesting`

```foundation
fn SetNesting(self, value i32) void
```

###### `SetOwnFile`

```foundation
fn SetOwnFile(self, value bool) void
```

###### `SetOwnTheme`

```foundation
fn SetOwnTheme(self, value String) void
```

###### `SetOwnVariant`

```foundation
fn SetOwnVariant(self, value i32) void
```

###### `SetPackageTitle`

```foundation
fn SetPackageTitle(self, value String) void
```

###### `SetPage`

```foundation
fn SetPage(self, value Page) void
```

###### `SetPageDir`

```foundation
fn SetPageDir(self, value String) void
```

###### `SetPageH`

```foundation
fn SetPageH(self, value f64) void
```

###### `SetPageRelTargets`

```foundation
fn SetPageRelTargets(self, value Map<String, String>) void
```

###### `SetPpi`

```foundation
fn SetPpi(self, value f64) void
```

###### `SetSheetMap`

```foundation
fn SetSheetMap(self, value Map<i32, VSheet>) void
```

###### `SetSheetMaps`

```foundation
fn SetSheetMaps(self, value List<Map<i32, i32>>) void
```

###### `SetStencilMasters`

```foundation
fn SetStencilMasters(self, value List<StencilMaster>) void
```

###### `SetStencilMode`

```foundation
fn SetStencilMode(self, value bool) void
```

###### `SetStyles`

```foundation
fn SetStyles(self, value Map<String, VSheet>) void
```

###### `SetTheme`

```foundation
fn SetTheme(self, value Theme) void
```

###### `SetVisioPages`

```foundation
fn SetVisioPages(self, value Map<String, Page>) void
```

###### `SetZip`

```foundation
fn SetZip(self, value ZipReader) void
```

###### `SheetCell`

```foundation
fn SheetCell(self, name String, c VCell) SheetCell
```

###### `SheetMap`

```foundation
fn SheetMap(self) Map<i32, VSheet>
```

###### `SheetMaps`

```foundation
fn SheetMaps(self) List<Map<i32, i32>>
```

###### `StencilMasters`

```foundation
fn StencilMasters(self) List<StencilMaster>
```

###### `StencilMode`

```foundation
fn StencilMode(self) bool
```

###### `StyleCell`

```foundation
fn StyleCell(self, styleId Option<String>, name String, kind String, depth i32) VCell
```

###### `Styles`

```foundation
fn Styles(self) Map<String, VSheet>
```

###### `Theme`

```foundation
fn Theme(self) Theme
```

###### `ToPx`

```foundation
fn ToPx(self) Matrix
```

###### `ToSheet`

```foundation
fn ToSheet(self, s VSheet) ShapeSheet
```

###### `User`

```foundation
fn User(self, s VSheet, name String) String
```

###### `VisioPages`

```foundation
fn VisioPages(self) Map<String, Page>
```

###### `Zip`

```foundation
fn Zip(self) ZipReader
```

#### `VsdxWriter`

```foundation
struct VsdxWriter
```

Implements: `Handle<VsdxWriter>`.

##### Methods

###### `AddCommentEntry`

```foundation
fn AddCommentEntry(self, c Comment, pageIndex i32) void
```

###### `AppXml`

```foundation
fn AppXml(self) String
```

###### `AssignIds`

```foundation
fn AssignIds(self, items List<Item>) void
```

###### `AuthorIndex`

```foundation
fn AuthorIndex(self, name String) i32
```

###### `BeginSheet`

```foundation
fn BeginSheet(self, w XmlWriter, it Item, typeValue String, name String, master VMaster) void
```

###### `CharacterRow`

```foundation
fn CharacterRow(self, w XmlWriter, ix i32, st Style, r TextRun) void
```

###### `Clone`

```foundation
fn Clone(self) VsdxWriter
```

###### `CollectComments`

```foundation
fn CollectComments(self, pageIndex i32) void
```

###### `CollectMasters`

```foundation
fn CollectMasters(self) void
```

###### `CommentAuthors`

```foundation
fn CommentAuthors(self) List<String>
```

###### `CommentCount`

```foundation
fn CommentCount(self) i32
```

###### `CommentEntries`

```foundation
fn CommentEntries(self) Writer
```

###### `CommentsXml`

```foundation
fn CommentsXml(self) String
```

###### `ConnectRow`

```foundation
fn ConnectRow(self, sb Writer, c Connector, e Endpoint, begin bool) void
```

###### `ContentTypes`

```foundation
fn ContentTypes(self) String
```

###### `CoreFormula`

```foundation
fn CoreFormula(self, name String) Option<String>
```

###### `CoreXml`

```foundation
fn CoreXml(self) String
```

###### `CurSheet`

```foundation
fn CurSheet(self) ShapeSheet
```

###### `Doc`

```foundation
fn Doc(self) Document
```

###### `DocumentRels`

```foundation
fn DocumentRels(self) String
```

###### `DocumentXml`

```foundation
fn DocumentXml(self) String
```

###### `EnsureMaster`

```foundation
fn EnsureMaster(self, kind String, connector bool) VMaster
```

###### `GeomRowF`

```foundation
fn GeomRowF(self, w XmlWriter, t String, ix i32, x f64, y f64, wpx f64, hpx f64, formulas bool) void
```

###### `HyperlinkSection`

```foundation
fn HyperlinkSection(self, w XmlWriter, it Item) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Ids`

```foundation
fn Ids(self) Map<Item, i32>
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LayerIndex`

```foundation
fn LayerIndex(self, it Item) i32
```

###### `MasterByKind`

```foundation
fn MasterByKind(self) Map<String, VMaster>
```

###### `MasterXml`

```foundation
fn MasterXml(self, m VMaster) String
```

###### `Masters`

```foundation
fn Masters(self) List<VMaster>
```

###### `MediaCount`

```foundation
fn MediaCount(self) i32
```

###### `MediaExts`

```foundation
fn MediaExts(self) Set<String>
```

###### `NextSheet`

```foundation
fn NextSheet(self) i32
```

###### `Page`

```foundation
fn Page(self) Page
```

###### `PageMasters`

```foundation
fn PageMasters(self) Set<VMaster>
```

###### `PageRels`

```foundation
fn PageRels(self) List<String>
```

###### `PageXml`

```foundation
fn PageXml(self) String
```

###### `PagesRels`

```foundation
fn PagesRels(self) String
```

###### `PagesXml`

```foundation
fn PagesXml(self) String
```

###### `Ppi`

```foundation
fn Ppi(self) f64
```

###### `RootRels`

```foundation
fn RootRels(self) String
```

###### `Same`

```foundation
fn Same(self, other VsdxWriter) bool
```

###### `SetCommentAuthors`

```foundation
fn SetCommentAuthors(self, value List<String>) void
```

###### `SetCommentCount`

```foundation
fn SetCommentCount(self, value i32) void
```

###### `SetCommentEntries`

```foundation
fn SetCommentEntries(self, value Writer) void
```

###### `SetCurSheet`

```foundation
fn SetCurSheet(self, value ShapeSheet) void
```

###### `SetDoc`

```foundation
fn SetDoc(self, value Document) void
```

###### `SetIds`

```foundation
fn SetIds(self, value Map<Item, i32>) void
```

###### `SetMasterByKind`

```foundation
fn SetMasterByKind(self, value Map<String, VMaster>) void
```

###### `SetMasters`

```foundation
fn SetMasters(self, value List<VMaster>) void
```

###### `SetMediaCount`

```foundation
fn SetMediaCount(self, value i32) void
```

###### `SetMediaExts`

```foundation
fn SetMediaExts(self, value Set<String>) void
```

###### `SetNextSheet`

```foundation
fn SetNextSheet(self, value i32) void
```

###### `SetPage`

```foundation
fn SetPage(self, value Page) void
```

###### `SetPageMasters`

```foundation
fn SetPageMasters(self, value Set<VMaster>) void
```

###### `SetPageRels`

```foundation
fn SetPageRels(self, value List<String>) void
```

###### `SetPpi`

```foundation
fn SetPpi(self, value f64) void
```

###### `SetStencil`

```foundation
fn SetStencil(self, value UserStencil) void
```

###### `SetZip`

```foundation
fn SetZip(self, value ZipWriter) void
```

###### `SheetCells`

```foundation
fn SheetCells(self, w XmlWriter) void
```

###### `SheetName`

```foundation
fn SheetName(self, it Item, fallback String) String
```

###### `SheetSections`

```foundation
fn SheetSections(self, w XmlWriter, it Item, withGeometry bool, withConnections bool) void
```

###### `Stencil`

```foundation
fn Stencil(self) UserStencil
```

###### `StyleCells`

```foundation
fn StyleCells(self, w XmlWriter, st Style, oneD bool) void
```

###### `TextElement`

```foundation
fn TextElement(self, w XmlWriter, it Item) void
```

###### `TextSections`

```foundation
fn TextSections(self, w XmlWriter, st Style, withGrad bool, it Item) void
```

###### `ThemeXml`

```foundation
fn ThemeXml(self, t Theme) String
```

###### `WindowsXml`

```foundation
fn WindowsXml(self) String
```

###### `Write`

```foundation
fn Write(self) Result<Octets, Fault>
```

###### `WriteCommonUser`

```foundation
fn WriteCommonUser(self, w XmlWriter, it Item, kind String) void
```

###### `WriteConnector`

```foundation
fn WriteConnector(self, w XmlWriter, c Connector, f VFrame) void
```

###### `WriteConnectorMaster`

```foundation
fn WriteConnectorMaster(self, w XmlWriter, m VMaster) void
```

###### `WriteGeometry`

```foundation
fn WriteGeometry(self, w XmlWriter, parts List<GeomPart>, wpx f64, hpx f64, formulas bool) void
```

###### `WriteGroup`

```foundation
fn WriteGroup(self, w XmlWriter, g Group, f VFrame) void
```

###### `WriteGuide`

```foundation
fn WriteGuide(self, w XmlWriter, g PageGuide, f VFrame) void
```

###### `WriteItem`

```foundation
fn WriteItem(self, w XmlWriter, it Item, f VFrame) void
```

###### `WriteMasters`

```foundation
fn WriteMasters(self) Result<bool, Fault>
```

###### `WriteShape`

```foundation
fn WriteShape(self, w XmlWriter, s Shape, f VFrame) void
```

###### `WriteShapeMaster`

```foundation
fn WriteShapeMaster(self, w XmlWriter, m VMaster) void
```

###### `WriteStencil`

```foundation
fn WriteStencil(self) Result<Octets, Fault>
```

###### `WriteStencilMaster`

```foundation
fn WriteStencilMaster(self, w XmlWriter, m VMaster) void
```

###### `WriteTable`

```foundation
fn WriteTable(self, w XmlWriter, t TableShape, f VFrame) void
```

###### `XformCells`

```foundation
fn XformCells(self, w XmlWriter, f VFrame, cx f64, cy f64, wpx f64, hpx f64, rotation f64, fh bool, fv bool) void
```

###### `Zip`

```foundation
fn Zip(self) ZipWriter
```

#### `XmlWriter`

```foundation
struct XmlWriter
```

Implements: `Handle<XmlWriter>`.

##### Methods

###### `Attr`

```foundation
fn Attr(self, name String, valueValue Option<String>) XmlWriter
```

###### `AttrNum`

```foundation
fn AttrNum(self, name String, valueValue f64, decimals i32) XmlWriter
```

###### `Clone`

```foundation
fn Clone(self) XmlWriter
```

###### `CloseOpen`

```foundation
fn CloseOpen(self) void
```

###### `Element`

```foundation
fn Element(self, name String, textValue Option<String>) XmlWriter
```

###### `End`

```foundation
fn End(self) XmlWriter
```

###### `Finish`

```foundation
fn Finish(self) String
```

###### `HadChildren`

```foundation
fn HadChildren(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Indent`

```foundation
fn Indent(self) void
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Pretty`

```foundation
fn Pretty(self) bool
```

###### `Raw`

```foundation
fn Raw(self, t String) XmlWriter
```

###### `Same`

```foundation
fn Same(self, other XmlWriter) bool
```

###### `Sb`

```foundation
fn Sb(self) Writer
```

###### `SetHadChildren`

```foundation
fn SetHadChildren(self, value bool) void
```

###### `SetPretty`

```foundation
fn SetPretty(self, value bool) void
```

###### `SetSb`

```foundation
fn SetSb(self, value Writer) void
```

###### `SetStack`

```foundation
fn SetStack(self, value List<String>) void
```

###### `SetTagOpen`

```foundation
fn SetTagOpen(self, value bool) void
```

###### `SetTextInside`

```foundation
fn SetTextInside(self, value List<bool>) void
```

###### `Stack`

```foundation
fn Stack(self) List<String>
```

###### `Start`

```foundation
fn Start(self, name String) XmlWriter
```

###### `TagOpen`

```foundation
fn TagOpen(self) bool
```

###### `Text`

```foundation
fn Text(self, t String) XmlWriter
```

###### `TextInside`

```foundation
fn TextInside(self) List<bool>
```

#### `ZipReader`

/ Reads the files of a ZIP archive.

```foundation
struct ZipReader
```

##### Methods

###### `Clone`

```foundation
fn Clone(self) ZipReader
```

###### `Has`

```foundation
fn Has(self, name String) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Names`

```foundation
fn Names(self) Set<String>
```

###### `Read`

```foundation
fn Read(self, name String) Result<Octets, Fault>
```

###### `ReadText`

```foundation
fn ReadText(self, name String) Result<Option<String>, Fault>
```

###### `Same`

```foundation
fn Same(self, other ZipReader) bool
```

#### `ZipWriter`

/ Builds a ZIP archive.

```foundation
struct ZipWriter
```

##### Methods

###### `Add`

```foundation
fn Add(self, name String, content Octets, compress bool) Result<bool, Fault>
```

###### `AddText`

```foundation
fn AddText(self, name String, text String, compress bool) Result<bool, Fault>
```

###### `Clone`

```foundation
fn Clone(self) ZipWriter
```

###### `Finish`

```foundation
fn Finish(self) Octets
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other ZipWriter) bool
```

### Enums

#### `AlignKind`

```foundation
enum AlignKind
```

Variants:

- `Left`
- `Center`
- `Right`
- `Top`
- `Middle`
- `Bottom`

#### `ArrowKind`

```foundation
enum ArrowKind
```

Variants:

- `None`
- `Triangle`
- `Open`
- `Stealth`
- `Diamond`
- `DiamondOpen`
- `Circle`
- `CircleOpen`
- `Bar`
- `TriangleOpen`
- `CrowsFoot`
- `One`

#### `BlendMode`

```foundation
enum BlendMode
```

Variants:

- `Normal`
- `Multiply`
- `Screen`
- `Overlay`
- `Darken`
- `Lighten`
- `ColorDodge`
- `ColorBurn`
- `HardLight`
- `SoftLight`
- `Difference`

#### `BoolOp`

```foundation
enum BoolOp
```

Variants:

- `Union`
- `Subtract`
- `Intersect`
- `Exclude`

#### `BrushKind`

```foundation
enum BrushKind
```

Variants:

- `Pencil`
- `Brush`
- `Airbrush`
- `Marker`
- `Eraser`

#### `ConflictPolicy`

```foundation
enum ConflictPolicy
```

Variants:

- `KeepLocal`
- `TakeRemote`
- `KeepBoth`

#### `DabMode`

```foundation
enum DabMode
```

Variants:

- `Max`
- `Accumulate`

#### `DashKind`

```foundation
enum DashKind
```

Variants:

- `Solid`
- `Dash`
- `Dot`
- `DashDot`
- `LongDash`
- `DashDotDot`

#### `FileKind`

```foundation
enum FileKind
```

Variants:

- `Odg`
- `Fodg`
- `Vsdx`
- `Drawio`
- `Svg`
- `Native`
- `Image`
- `Ora`
- `Vsd`
- `Unknown`

#### `FillKind`

```foundation
enum FillKind
```

Variants:

- `None`
- `Solid`
- `Linear`
- `Radial`

#### `HandleMode`

```foundation
enum HandleMode
```

Variants:

- `Auto`
- `Corner`
- `Smooth`
- `Symmetric`

#### `IssueSeverity`

```foundation
enum IssueSeverity
```

Variants:

- `Error`
- `Warning`

#### `JumpStyle`

```foundation
enum JumpStyle
```

Variants:

- `None`
- `Arc`
- `Gap`
- `Square`

#### `LayoutKind`

```foundation
enum LayoutKind
```

Variants:

- `TreeDown`
- `TreeRight`
- `Hierarchical`
- `HierarchicalRight`
- `Force`
- `Circle`
- `Grid`

#### `PartMode`

```foundation
enum PartMode
```

Variants:

- `FillStroke`
- `FillOnly`
- `Stroke`
- `FillDark`
- `FillShade`

#### `QuickStyle`

```foundation
enum QuickStyle
```

Variants:

- `Subtle`
- `Refined`
- `Balanced`
- `Moderate`
- `Focused`
- `Intense`
- `Outline`

#### `Role`

```foundation
enum Role
```

Variants:

- `Other`
- `FlowStep`
- `FlowDecision`
- `FlowTerminator`
- `BpmnStart`
- `BpmnIntermediate`
- `BpmnEnd`
- `BpmnActivity`
- `BpmnGateway`
- `BpmnEventGateway`
- `BpmnPool`
- `BpmnLane`
- `BpmnData`
- `BpmnArtifact`
- `UmlClass`
- `UmlActor`
- `UmlUsecase`
- `UmlInitial`
- `UmlFinal`
- `UmlActivityNode`
- `UmlState`
- `UmlInitialState`

#### `RouteKind`

```foundation
enum RouteKind
```

Variants:

- `Straight`
- `Orthogonal`
- `Curved`

#### `SegKind`

```foundation
enum SegKind
```

Variants:

- `Move`
- `Line`
- `Curve`
- `Close`

#### `SelectOp`

```foundation
enum SelectOp
```

Variants:

- `Replace`
- `Add`
- `Subtract`

#### `SheetNodeKind`

```foundation
enum SheetNodeKind
```

Variants:

- `Num`
- `Str`
- `Ref`
- `Call`
- `Bin`
- `Neg`
- `Pct`

#### `TextHAlign`

```foundation
enum TextHAlign
```

Variants:

- `Left`
- `Center`
- `Right`

#### `TextVAlign`

```foundation
enum TextVAlign
```

Variants:

- `Top`
- `Middle`
- `Bottom`

### Functions

#### `AlignKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn AlignKindOf(value i32) AlignKind
```

#### `Alpha`

```foundation
fn Alpha(s String) f64
```

#### `AnyFormat`

```foundation
fn AnyFormat(runs List<TextRun>) bool
```

#### `Apply`

```foundation
fn Apply(layout TextLayout, runs List<TextRun>) void
```

#### `ArrowKindAll`

```foundation
fn ArrowKindAll() List<ArrowKind>
```

#### `ArrowKindFromId`

```foundation
fn ArrowKindFromId(s String) ArrowKind
```

#### `ArrowKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn ArrowKindOf(value i32) ArrowKind
```

#### `Attr`

```foundation
fn Attr(n Node, name String, nsHref Option<String>) Option<String>
```

#### `AttrDouble`

```foundation
fn AttrDouble(n Node, name String, fallback f64, nsHref Option<String>) f64
```

#### `AttrOr`

```foundation
fn AttrOr(n Node, name String, fallback String, nsHref Option<String>) String
```

#### `AutoLayoutApply`

```foundation
fn AutoLayoutApply(page Page, selection List<Item>, kind LayoutKind, hgap f64, vgap f64) bool
```

#### `BlendModeAll`

```foundation
fn BlendModeAll() List<BlendMode>
```

#### `BlendModeFromId`

```foundation
fn BlendModeFromId(id Option<String>) BlendMode
```

#### `BlendModeOf`

/ Returns the value with a number, or the first one.

```foundation
fn BlendModeOf(value i32) BlendMode
```

#### `BoolOpOf`

/ Returns the value with a number, or the first one.

```foundation
fn BoolOpOf(value i32) BoolOp
```

#### `BrushKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn BrushKindOf(value i32) BrushKind
```

#### `Business`

```foundation
fn Business() String
```

#### `Child`

```foundation
fn Child(n Node, name String, nsHref Option<String>) Node
```

#### `Children`

```foundation
fn Children(n Node, name Option<String>, nsHref Option<String>) List<Node>
```

#### `Cloud`

```foundation
fn Cloud() String
```

#### `Cm`

```foundation
fn Cm(px f64) String
```

#### `ColorSamplerSample`

```foundation
fn ColorSamplerSample(page Page, x f64, y f64) Rgba
```

#### `ColorSamplerSampleSurface`

```foundation
fn ColorSamplerSampleSurface(s Picture, x i32, y i32) Rgba
```

#### `ColorsParse`

```foundation
fn ColorsParse(s Option<String>, &c Rgba) bool
```

#### `CommentAuthorName`

```foundation
fn CommentAuthorName() String
```

#### `CommentCreate`

```foundation
fn CommentCreate(text String) Comment
```

#### `CommentCurrentAuthor`

```foundation
fn CommentCurrentAuthor() String
```

#### `CommentInitialsOf`

```foundation
fn CommentInitialsOf(name String) String
```

#### `CompoundFileEnd`

```foundation
fn CompoundFileEnd() u32
```

#### `CompoundFileFree`

```foundation
fn CompoundFileFree() u32
```

#### `CompoundFileLe32`

```foundation
fn CompoundFileLe32(d Octets, o i32) u32
```

#### `ConflictPolicyOf`

/ Returns the value with a number, or the first one.

```foundation
fn ConflictPolicyOf(value i32) ConflictPolicy
```

#### `CsvTableDetectDelimiter`

```foundation
fn CsvTableDetectDelimiter(text String) u8
```

#### `CsvTableParse`

```foundation
fn CsvTableParse(raw String, hasHeader bool) CsvTable
```

#### `Custom`

```foundation
fn Custom() String
```

#### `DabModeOf`

/ Returns the value with a number, or the first one.

```foundation
fn DabModeOf(value i32) DabMode
```

#### `DashKindFromId`

```foundation
fn DashKindFromId(s String) DashKind
```

#### `DashKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn DashKindOf(value i32) DashKind
```

#### `DataGraphicsAnchor`

```foundation
fn DataGraphicsAnchor(b Rect, pos String, w f64, h f64) Point
```

#### `DataGraphicsDrawIcon`

```foundation
fn DataGraphicsDrawIcon(cr Canvas, set String, idx i32, x f64, y f64, sz f64) void
```

#### `DataGraphicsDrawItem`

```foundation
fn DataGraphicsDrawItem(cr Canvas, it Item, g DataGraphic) void
```

#### `DataGraphicsDrawPage`

```foundation
fn DataGraphicsDrawPage(cr Canvas, page Page) void
```

#### `DataGraphicsFillOverride`

```foundation
fn DataGraphicsFillOverride(page Page, it Item) Option<String>
```

#### `DataGraphicsGraphicOf`

```foundation
fn DataGraphicsGraphicOf(page Page, it Item) DataGraphic
```

#### `DataGraphicsIconIndex`

```foundation
fn DataGraphicsIconIndex(gi DataGraphicItem, valueValue String) i32
```

#### `DataGraphicsIconSetLabel`

```foundation
fn DataGraphicsIconSetLabel(id String) String
```

#### `DataGraphicsIconSets`

```foundation
fn DataGraphicsIconSets() List<String>
```

#### `DataGraphicsKindLabel`

```foundation
fn DataGraphicsKindLabel(id String) String
```

#### `DataGraphicsKinds`

```foundation
fn DataGraphicsKinds() List<String>
```

#### `DataGraphicsMatches`

```foundation
fn DataGraphicsMatches(r DataGraphicRule, valueValue String) bool
```

#### `DataGraphicsNum`

```foundation
fn DataGraphicsNum(s String, &v f64) bool
```

#### `DataGraphicsPositionLabel`

```foundation
fn DataGraphicsPositionLabel(id String) String
```

#### `DataGraphicsPositions`

```foundation
fn DataGraphicsPositions() List<String>
```

#### `DataImportJoin`

```foundation
fn DataImportJoin(sep String, parts List<String>) String
```

#### `DataImportLinkTable`

```foundation
fn DataImportLinkTable(page Page, table CsvTable, keyCol i32) i32
```

#### `DataImportOrgChart`

```foundation
fn DataImportOrgChart(doc Document, table CsvTable, idCol i32, parentCol i32, nameCol i32, titleCol i32, x0 f64, y0 f64) List<Item>
```

#### `DataImportQuote`

```foundation
fn DataImportQuote(s String) String
```

#### `DataImportShapesFromTable`

```foundation
fn DataImportShapesFromTable(doc Document, table CsvTable, kind String, textTemplate String, x0 f64, y0 f64) List<Item>
```

#### `DataImportToCsv`

```foundation
fn DataImportToCsv(items List<Item>) String
```

#### `DataImportToCsvTable`

```foundation
fn DataImportToCsvTable(t CsvTable) String
```

#### `DataSourcesApplyRow`

```foundation
fn DataSourcesApplyRow(it Item, t CsvTable, row List<String>) void
```

#### `DataSourcesAutoLink`

```foundation
fn DataSourcesAutoLink(page Page, d DataSource) i32
```

#### `DataSourcesBuildProcess`

```foundation
fn DataSourcesBuildProcess(doc Document, d DataSource, m ProcessMap, x0 f64, y0 f64) List<Item>
```

#### `DataSourcesColumnIndex`

```foundation
fn DataSourcesColumnIndex(cellref String) i32
```

#### `DataSourcesConnectProcess`

```foundation
fn DataSourcesConnectProcess(doc Document, d DataSource, m ProcessMap, byId Map<String, Shape>, items List<Item>) void
```

#### `DataSourcesKindForPath`

```foundation
fn DataSourcesKindForPath(path String) String
```

#### `DataSourcesKindForType`

```foundation
fn DataSourcesKindForType(typeValue String) String
```

#### `DataSourcesKindLabel`

```foundation
fn DataSourcesKindLabel(kind String) String
```

#### `DataSourcesLinkItem`

```foundation
fn DataSourcesLinkItem(it Item, d DataSource, row List<String>) void
```

#### `DataSourcesLoad`

```foundation
fn DataSourcesLoad(d DataSource) Result<CsvTable, Fault>
```

#### `DataSourcesNewId`

```foundation
fn DataSourcesNewId(doc Document) String
```

#### `DataSourcesReadOds`

```foundation
fn DataSourcesReadOds(path String, sheet String) Result<CsvTable, Fault>
```

#### `DataSourcesReadSqlite`

```foundation
fn DataSourcesReadSqlite(path String, query String) Result<CsvTable, Fault>
```

#### `DataSourcesReadXlsx`

```foundation
fn DataSourcesReadXlsx(path String, sheet String) Result<CsvTable, Fault>
```

#### `DataSourcesRefresh`

```foundation
fn DataSourcesRefresh(doc Document, d DataSource) Result<RefreshResult, Fault>
```

#### `DataSourcesRowFor`

```foundation
fn DataSourcesRowFor(t CsvTable, keyCol i32, key String) List<String>
```

#### `DataSourcesRowsToTable`

```foundation
fn DataSourcesRowsToTable(rows List<List<String>>) CsvTable
```

#### `DataSourcesSheets`

```foundation
fn DataSourcesSheets(path String) Result<List<String>, Fault>
```

#### `DataSourcesSourceItems`

```foundation
fn DataSourcesSourceItems(p Page, d DataSource) List<Item>
```

#### `DataSourcesSyncOrg`

```foundation
fn DataSourcesSyncOrg(doc Document, page Page, d DataSource, r RefreshResult) void
```

#### `DataSourcesSyncProcess`

```foundation
fn DataSourcesSyncProcess(doc Document, page Page, d DataSource, r RefreshResult) void
```

#### `DataSourcesUnlink`

```foundation
fn DataSourcesUnlink(it Item) void
```

#### `DataSourcesXlsxSheetPath`

```foundation
fn DataSourcesXlsxSheetPath(zip ZipReader, sheet String) Result<String, Fault>
```

#### `Dc`

```foundation
fn Dc() String
```

#### `DocumentLoadSnapshots`

```foundation
fn DocumentLoadSnapshots(list Variant) Result<List<Snapshot>, Fault>
```

#### `DocumentNormalizeAngle`

```foundation
fn DocumentNormalizeAngle(a f64) f64
```

#### `DocumentRemapIds`

```foundation
fn DocumentRemapIds(items List<Item>, map Map<String, String>) void
```

#### `DocumentReplaceIn`

```foundation
fn DocumentReplaceIn(text String, needle String, replacement String, caseSensitive bool, &count i32) String
```

#### `DocumentRotatePoint`

```foundation
fn DocumentRotatePoint(&x f64, &y f64, cx f64, cy f64, a f64) void
```

#### `DocumentRotatedQuarter`

```foundation
fn DocumentRotatedQuarter(r f64) bool
```

#### `DocumentScaleItem`

```foundation
fn DocumentScaleItem(it Item, from Rect, to Rect, sx f64, sy f64) void
```

#### `DocumentSelectionBounds`

```foundation
fn DocumentSelectionBounds(sel List<Item>) Rect
```

#### `DocumentUndoLimit`

```foundation
fn DocumentUndoLimit() i32
```

#### `Draw`

```foundation
fn Draw() String
```

#### `DrawLiveSyncAddPageKeys`

```foundation
fn DrawLiveSyncAddPageKeys(map Map<String, String>, p Page) void
```

#### `DrawLiveSyncDocumentFrom`

```foundation
fn DrawLiveSyncDocumentFrom(st Object) Result<Document, Fault>
```

#### `DrawLiveSyncHeaderOf`

```foundation
fn DrawLiveSyncHeaderOf(d Document) String
```

#### `DrawLiveSyncItemKey`

```foundation
fn DrawLiveSyncItemKey(page String, item String) String
```

#### `DrawLiveSyncJoinIds`

```foundation
fn DrawLiveSyncJoinIds(ids List<String>) String
```

#### `DrawLiveSyncKeysOf`

```foundation
fn DrawLiveSyncKeysOf(d Document) Map<String, String>
```

#### `DrawLiveSyncMapFrom`

```foundation
fn DrawLiveSyncMapFrom(st Object) Map<String, String>
```

#### `DrawLiveSyncMaterialize`

```foundation
fn DrawLiveSyncMaterialize(headerTarget Document, pages List<Page>, map Map<String, String>, changed Set<String>, all bool) void
```

#### `DrawLiveSyncPageHeaderOf`

```foundation
fn DrawLiveSyncPageHeaderOf(p Page) String
```

#### `DrawLiveSyncParseItem`

```foundation
fn DrawLiveSyncParseItem(xml String) Item
```

#### `DrawLiveSyncParsePageHeader`

```foundation
fn DrawLiveSyncParsePageHeader(xml String) Page
```

#### `DrawLiveSyncPatchSnapshot`

```foundation
fn DrawLiveSyncPatchSnapshot(s Snapshot, accepted Map<String, Option<String>>) void
```

#### `DrawLiveSyncSplitIds`

```foundation
fn DrawLiveSyncSplitIds(s Option<String>) List<String>
```

#### `DrawingMergeApply`

```foundation
fn DrawingMergeApply(ours Document, theirs Document, r MergeResult) void
```

#### `DrawingMergeCompare`

```foundation
fn DrawingMergeCompare(ours Document, theirs Document) MergeResult
```

#### `DrawingMergeMatchPage`

```foundation
fn DrawingMergeMatchPage(doc Document, p Page) Page
```

#### `DrawingMergeSignature`

```foundation
fn DrawingMergeSignature(it Item) String
```

#### `DrawioAddPort`

```foundation
fn DrawioAddPort(so StyleOut, page Page, e Endpoint, prefix String) void
```

#### `DrawioApplyTextStyle`

```foundation
fn DrawioApplyTextStyle(st Style, c Cell) void
```

#### `DrawioApplyVertexStyle`

```foundation
fn DrawioApplyVertexStyle(s Shape, c Cell) void
```

#### `DrawioArrowFrom`

```foundation
fn DrawioArrowFrom(name String, fill bool) ArrowKind
```

#### `DrawioArrowStyle`

```foundation
fn DrawioArrowStyle(so StyleOut, st Style) void
```

#### `DrawioArrowTo`

```foundation
fn DrawioArrowTo(k ArrowKind, &name String, &fill bool) void
```

#### `DrawioCloseCell`

```foundation
fn DrawioCloseCell(w XmlWriter, it Item) void
```

#### `DrawioColor`

```foundation
fn DrawioColor(v Option<String>, fallback String) String
```

#### `DrawioCopyFields`

```foundation
fn DrawioCopyFields(c Cell, it Item) void
```

#### `DrawioDashFrom`

```foundation
fn DrawioDashFrom(c Cell) DashKind
```

#### `DrawioDecodeEntities`

```foundation
fn DrawioDecodeEntities(s String) String
```

#### `DrawioDeflate`

```foundation
fn DrawioDeflate(xml String) Result<String, Fault>
```

#### `DrawioGeometry`

```foundation
fn DrawioGeometry(w XmlWriter, x f64, y f64, wd f64, ht f64) void
```

#### `DrawioHandle`

```foundation
fn DrawioHandle(page Page, c Cell, into List<Item>, ox f64, oy f64, layer String, container String, map Map<String, Cell>, items Map<String, Item>) void
```

#### `DrawioHex`

```foundation
fn DrawioHex(c String) String
```

#### `DrawioHtmlValue`

```foundation
fn DrawioHtmlValue(c Cell) String
```

#### `DrawioInflate`

```foundation
fn DrawioInflate(b64 String) Result<String, Fault>
```

#### `DrawioLoad`

```foundation
fn DrawioLoad(text String) Result<Document, Fault>
```

#### `DrawioLoadModel`

```foundation
fn DrawioLoadModel(doc Document, model Node, name String, id String) void
```

#### `DrawioMakeConnector`

```foundation
fn DrawioMakeConnector(c Cell, ox f64, oy f64, map Map<String, Cell>) Connector
```

#### `DrawioMakeShape`

```foundation
fn DrawioMakeShape(c Cell, kind String, ox f64, oy f64) Shape
```

#### `DrawioMakeTable`

```foundation
fn DrawioMakeTable(c Cell, ox f64, oy f64) Shape
```

#### `DrawioNearestPort`

```foundation
fn DrawioNearestPort(target Cell, px f64, py f64) i32
```

#### `DrawioOpenCell`

```foundation
fn DrawioOpenCell(w XmlWriter, it Item, valueValue String, style String, parent String, vertex bool) void
```

#### `DrawioParseStyle`

```foundation
fn DrawioParseStyle(c Cell, s String) void
```

#### `DrawioPathSvg`

```foundation
fn DrawioPathSvg(ps PathShape) String
```

#### `DrawioPct`

```foundation
fn DrawioPct(c String) String
```

#### `DrawioReadCell`

```foundation
fn DrawioReadCell(n Node, wrapper Node) Cell
```

#### `DrawioResolveKind`

```foundation
fn DrawioResolveKind(c Cell) String
```

#### `DrawioSafeKey`

```foundation
fn DrawioSafeKey(k String) String
```

#### `DrawioSave`

```foundation
fn DrawioSave(doc Document) Result<String, Fault>
```

#### `DrawioShapeStyle`

```foundation
fn DrawioShapeStyle(kind String) String
```

#### `DrawioStripHtml`

```foundation
fn DrawioStripHtml(s String) String
```

#### `DrawioStrokeStyle`

```foundation
fn DrawioStrokeStyle(so StyleOut, st Style) void
```

#### `DrawioSwapBox`

```foundation
fn DrawioSwapBox(s Shape) void
```

#### `DrawioTextStyle`

```foundation
fn DrawioTextStyle(so StyleOut, st Style) void
```

#### `DrawioVertexStyle`

```foundation
fn DrawioVertexStyle(s Shape) String
```

#### `DrawioWithOpacity`

```foundation
fn DrawioWithOpacity(colValue String, pct f64) String
```

#### `DrawioWriteConnector`

```foundation
fn DrawioWriteConnector(w XmlWriter, page Page, c Connector, parent String, ox f64, oy f64) void
```

#### `DrawioWriteItem`

```foundation
fn DrawioWriteItem(w XmlWriter, page Page, it Item, parent String, ox f64, oy f64) void
```

#### `DrawioWriteTable`

```foundation
fn DrawioWriteTable(w XmlWriter, t TableShape, parent String, ox f64, oy f64) void
```

#### `Engineering`

```foundation
fn Engineering() String
```

#### `ExportAddLinks`

```foundation
fn ExportAddLinks(cr Canvas, doc Document, pages List<Page>, p Page) void
```

#### `ExportPageTarget`

```foundation
fn ExportPageTarget(doc Document, pages List<Page>, link String) Option<String>
```

#### `ExportPdf`

```foundation
fn ExportPdf(doc Document, path String, allPages bool, fitContent bool) Result<bool, Fault>
```

#### `ExportPng`

```foundation
fn ExportPng(page Page, path String, area Rect, scale f64, transparent bool, only List<Item>) Result<bool, Fault>
```

#### `ExportPngBytes`

```foundation
fn ExportPngBytes(surf Picture) Octets
```

#### `ExportRenderArea`

```foundation
fn ExportRenderArea(page Page, area Rect, scale f64, transparent bool, only List<Item>) Picture
```

#### `FileKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn FileKindOf(value i32) FileKind
```

#### `FillKindFromId`

```foundation
fn FillKindFromId(s String) FillKind
```

#### `FillKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn FillKindOf(value i32) FillKind
```

#### `Find`

```foundation
fn Find(n Node, name String, nsHref Option<String>) Node
```

#### `FloatingSelectionFromPixels`

```foundation
fn FloatingSelectionFromPixels(src Picture, ox i32, oy i32) FloatingSelection
```

#### `FloatingSelectionLift`

```foundation
fn FloatingSelectionLift(layer Picture, sel RasterSelection) FloatingSelection
```

#### `FloodFillApply`

```foundation
fn FloodFillApply(target Picture, region Octets, color Rgba) i32
```

#### `FloodFillFill`

```foundation
fn FloodFillFill(source Picture, target Picture, x i32, y i32, color Rgba, tolerance i32, selection Octets) i32
```

#### `FloodFillFillable`

```foundation
fn FloodFillFillable(s Picture, x i32, y i32, w i32, seed u32, tol i32, done Octets, sel Octets) bool
```

#### `FloodFillMatches`

```foundation
fn FloodFillMatches(a u32, b u32, tolerance i32) bool
```

#### `FloodFillRegion`

```foundation
fn FloodFillRegion(source Picture, sx i32, sy i32, tolerance i32, selection Octets) Octets
```

#### `FmtSize`

```foundation
fn FmtSize(v f64) String
```

#### `Fo`

```foundation
fn Fo() String
```

#### `FormatsAsText`

```foundation
fn FormatsAsText(data Octets) String
```

#### `FormatsImageItem`

```foundation
fn FormatsImageItem(data Octets, x f64, y f64) ImageShape
```

#### `FormatsKindForPath`

```foundation
fn FormatsKindForPath(path String) FileKind
```

#### `FormatsLoad`

```foundation
fn FormatsLoad(path String) Result<Document, Fault>
```

#### `FormatsLoadData`

```foundation
fn FormatsLoadData(data Octets, path String) Result<Document, Fault>
```

#### `FormatsOpenSuffixes`

```foundation
fn FormatsOpenSuffixes() List<String>
```

#### `FormatsSave`

```foundation
fn FormatsSave(doc Document, path String) Result<bool, Fault>
```

#### `FormatsSniff`

```foundation
fn FormatsSniff(data Octets, path String) FileKind
```

#### `FormatsSvgLoader`

```foundation
fn FormatsSvgLoader() SvgLoader
```

#### `FormatsSvgWriter`

```foundation
fn FormatsSvgWriter() SvgDocumentWriter
```

#### `FormatsWriteAtomic`

```foundation
fn FormatsWriteAtomic(path String, data Octets) Result<bool, Fault>
```

#### `FormulaParserArg`

```foundation
fn FormulaParserArg(a List<f64>, i i32) f64
```

#### `GanttShapeFormatDate`

```foundation
fn GanttShapeFormatDate(d Date) String
```

#### `GanttShapeMonthName`

```foundation
fn GanttShapeMonthName(m i32) String
```

#### `GanttShapeParseDate`

```foundation
fn GanttShapeParseDate(s String) Date
```

#### `GanttShapeSample`

```foundation
fn GanttShapeSample() GanttShape
```

#### `General`

```foundation
fn General() String
```

#### `HandleModeOf`

/ Returns the value with a number, or the first one.

```foundation
fn HandleModeOf(value i32) HandleMode
```

#### `Hex2`

```foundation
fn Hex2(h String, i i32) i32
```

#### `HtmlExportEsc`

```foundation
fn HtmlExportEsc(s String) String
```

#### `HtmlExportJson`

```foundation
fn HtmlExportJson(s String) String
```

#### `HtmlExportWrite`

```foundation
fn HtmlExportWrite(doc Document) String
```

#### `ImageShapeSniffMime`

```foundation
fn ImageShapeSniffMime(d Octets) String
```

#### `Inches`

```foundation
fn Inches(px f64) String
```

#### `Is`

```foundation
fn Is(n Node, name String, nsHref Option<String>) bool
```

#### `IsNone`

```foundation
fn IsNone(s Option<String>) bool
```

#### `IssueSeverityOf`

/ Returns the value with a number, or the first one.

```foundation
fn IssueSeverityOf(value i32) IssueSeverity
```

#### `JumpStyleFromId`

```foundation
fn JumpStyleFromId(s String) JumpStyle
```

#### `JumpStyleOf`

/ Returns the value with a number, or the first one.

```foundation
fn JumpStyleOf(value i32) JumpStyle
```

#### `Label`

```foundation
fn Label(id String) String
```

#### `LayoutKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn LayoutKindOf(value i32) LayoutKind
```

#### `LineJumpsBox`

```foundation
fn LineJumpsBox(pts List<Point>) Rect
```

#### `LineJumpsCompute`

```foundation
fn LineJumpsCompute(page Page) JumpMap
```

#### `LineJumpsHorizontal`

```foundation
fn LineJumpsHorizontal(a Point, b Point) bool
```

#### `LineJumpsJumpedPath`

```foundation
fn LineJumpsJumpedPath(c Connector, jumps List<JumpPoint>, style JumpStyle, radius f64) PathData
```

#### `LineJumpsVertical`

```foundation
fn LineJumpsVertical(a Point, b Point) bool
```

#### `Local`

```foundation
fn Local(n Node) String
```

#### `Luminance`

```foundation
fn Luminance(s String) f64
```

#### `Manifest`

```foundation
fn Manifest() String
```

#### `MarkupFrom`

```foundation
fn MarkupFrom(runs List<TextRun>, text String) String
```

#### `Meta`

```foundation
fn Meta() String
```

#### `Mime`

```foundation
fn Mime() String
```

#### `Mix`

```foundation
fn Mix(a String, b String, t f64) String
```

#### `MmPer`

```foundation
fn MmPer(unit String) f64
```

#### `NamedColor`

```foundation
fn NamedColor(n String) Option<String>
```

#### `NativeFormatFracs`

```foundation
fn NativeFormatFracs(v List<f64>) String
```

#### `NativeFormatMime`

```foundation
fn NativeFormatMime() String
```

#### `NativeFormatNs`

```foundation
fn NativeFormatNs() String
```

#### `NativeFormatParseDocument`

```foundation
fn NativeFormatParseDocument(text String) Result<Document, Fault>
```

#### `NativeFormatParseFracs`

```foundation
fn NativeFormatParseFracs(s Option<String>, n i32) List<f64>
```

#### `NativeFormatParseItems`

```foundation
fn NativeFormatParseItems(text String) Result<List<Item>, Fault>
```

#### `NativeFormatPointsFromString`

```foundation
fn NativeFormatPointsFromString(s Option<String>) List<Point>
```

#### `NativeFormatPointsToString`

```foundation
fn NativeFormatPointsToString(pts List<Point>) String
```

#### `NativeFormatReadComment`

```foundation
fn NativeFormatReadComment(n Node) Comment
```

#### `NativeFormatReadCommon`

```foundation
fn NativeFormatReadCommon(n Node, it Item) void
```

#### `NativeFormatReadItem`

```foundation
fn NativeFormatReadItem(n Node) Item
```

#### `NativeFormatSerializeDocument`

```foundation
fn NativeFormatSerializeDocument(doc Document) String
```

#### `NativeFormatSerializeItems`

```foundation
fn NativeFormatSerializeItems(items List<Item>) String
```

#### `NativeFormatWriteComment`

```foundation
fn NativeFormatWriteComment(w XmlWriter, c Comment) void
```

#### `NativeFormatWriteCommon`

```foundation
fn NativeFormatWriteCommon(w XmlWriter, it Item) void
```

#### `NativeFormatWriteItem`

```foundation
fn NativeFormatWriteItem(w XmlWriter, it Item) void
```

#### `NativeFormatWritePage`

```foundation
fn NativeFormatWritePage(w XmlWriter, p Page) void
```

#### `NativeFormatWriteTail`

```foundation
fn NativeFormatWriteTail(w XmlWriter, it Item) void
```

#### `Network`

```foundation
fn Network() String
```

#### `NewAutoLayout`

```foundation
fn NewAutoLayout() AutoLayout
```

#### `NewAutoLayoutNode`

```foundation
fn NewAutoLayoutNode() AutoLayoutNode
```

#### `NewBrushSettings`

```foundation
fn NewBrushSettings(kind BrushKind) BrushSettings
```

#### `NewCallback`

```foundation
fn NewCallback($run fn() void) Callback
```

#### `NewCell`

```foundation
fn NewCell() Cell
```

#### `NewCfbEntry`

```foundation
fn NewCfbEntry() CfbEntry
```

#### `NewCloudService`

```foundation
fn NewCloudService(key String, name String, keywords String, group String, glyph String) CloudService
```

#### `NewColorSampler`

```foundation
fn NewColorSampler() ColorSampler
```

#### `NewComment`

```foundation
fn NewComment() Comment
```

#### `NewCompoundFile`

```foundation
fn NewCompoundFile(data Octets) Result<CompoundFile, Fault>
```

#### `NewConnector`

```foundation
fn NewConnector() Connector
```

#### `NewCssRule`

```foundation
fn NewCssRule() CssRule
```

#### `NewCsvTable`

```foundation
fn NewCsvTable() CsvTable
```

#### `NewCtx`

```foundation
fn NewCtx() Ctx
```

#### `NewDab`

```foundation
fn NewDab(x f64, y f64, radius f64, alpha f64) Dab
```

#### `NewDataField`

```foundation
fn NewDataField(key String, valueValue String) DataField
```

#### `NewDataGraphic`

```foundation
fn NewDataGraphic() DataGraphic
```

#### `NewDataGraphicItem`

```foundation
fn NewDataGraphicItem() DataGraphicItem
```

#### `NewDataGraphicRule`

```foundation
fn NewDataGraphicRule() DataGraphicRule
```

#### `NewDataGraphics`

```foundation
fn NewDataGraphics() DataGraphics
```

#### `NewDataImport`

```foundation
fn NewDataImport() DataImport
```

#### `NewDataSource`

```foundation
fn NewDataSource() DataSource
```

#### `NewDataSources`

```foundation
fn NewDataSources() DataSources
```

#### `NewDocument`

```foundation
fn NewDocument() Document
```

#### `NewDrawLiveSync`

```foundation
fn NewDrawLiveSync(doc Document, peer String) DrawLiveSync
```

#### `NewDrawingMerge`

```foundation
fn NewDrawingMerge() DrawingMerge
```

#### `NewDrawio`

```foundation
fn NewDrawio() Drawio
```

#### `NewEdge`

```foundation
fn NewEdge(a Point, b Point, fromA bool) Edge
```

#### `NewEndpoint`

```foundation
fn NewEndpoint(x f64, y f64) Endpoint
```

#### `NewEnhancedGeometry`

```foundation
fn NewEnhancedGeometry(geo Node) EnhancedGeometry
```

#### `NewEnhancedGeometrySimple`

```foundation
fn NewEnhancedGeometrySimple(viewBox Rect, mods List<f64>, eqs Map<String, String>) EnhancedGeometry
```

#### `NewEntry`

```foundation
fn NewEntry() Entry
```

#### `NewExport`

```foundation
fn NewExport() Export
```

#### `NewFloatingSelection`

```foundation
fn NewFloatingSelection() FloatingSelection
```

#### `NewFloodFill`

```foundation
fn NewFloodFill() FloodFill
```

#### `NewFlow`

```foundation
fn NewFlow() Flow
```

#### `NewFlush`

```foundation
fn NewFlush($run fn() void) Flush
```

#### `NewFormats`

```foundation
fn NewFormats() Formats
```

#### `NewFormulaParser`

```foundation
fn NewFormulaParser(s String, geo EnhancedGeometry) FormulaParser
```

#### `NewGanttShape`

```foundation
fn NewGanttShape() GanttShape
```

#### `NewGanttTask`

```foundation
fn NewGanttTask() GanttTask
```

#### `NewGeomPart`

```foundation
fn NewGeomPart(path PathData, mode PartMode, color Option<String>) GeomPart
```

#### `NewGeometry`

```foundation
fn NewGeometry() Geometry
```

#### `NewGroup`

```foundation
fn NewGroup() Group
```

#### `NewHtmlExport`

```foundation
fn NewHtmlExport() HtmlExport
```

#### `NewImageShape`

```foundation
fn NewImageShape() ImageShape
```

#### `NewJumpMap`

```foundation
fn NewJumpMap() JumpMap
```

#### `NewJumpPoint`

```foundation
fn NewJumpPoint(seg i32, t f64, p Point) JumpPoint
```

#### `NewKeyFunc`

```foundation
fn NewKeyFunc($run fn(Item) String) KeyFunc
```

#### `NewLayer`

```foundation
fn NewLayer(id String, name String) Layer
```

#### `NewLibCategory`

```foundation
fn NewLibCategory(id String, name String, icon String, group String) LibCategory
```

#### `NewLibEntry`

```foundation
fn NewLibEntry(category String, kind String, name String, w f64, h f64, keywords String) LibEntry
```

#### `NewLineJumps`

```foundation
fn NewLineJumps() LineJumps
```

#### `NewLiveStamp`

```foundation
fn NewLiveStamp(clock i64, peer String) LiveStamp
```

#### `NewMergeResult`

```foundation
fn NewMergeResult() MergeResult
```

#### `NewNativeFormat`

```foundation
fn NewNativeFormat() NativeFormat
```

#### `NewOdfPending`

```foundation
fn NewOdfPending() OdfPending
```

#### `NewOdg`

```foundation
fn NewOdg() Odg
```

#### `NewOdgPicture`

```foundation
fn NewOdgPicture() OdgPicture
```

#### `NewOdgReader`

```foundation
fn NewOdgReader() OdgReader
```

#### `NewOdgWriter`

```foundation
fn NewOdgWriter(doc Document, flat bool) OdgWriter
```

#### `NewOra`

```foundation
fn NewOra() Ora
```

#### `NewPage`

```foundation
fn NewPage(name String) Page
```

#### `NewPageGuide`

```foundation
fn NewPageGuide(vertical bool, pos f64) PageGuide
```

#### `NewPathBoolean`

```foundation
fn NewPathBoolean() PathBoolean
```

#### `NewPathData`

```foundation
fn NewPathData() PathData
```

#### `NewPathDataEllipse`

```foundation
fn NewPathDataEllipse(cx f64, cy f64, rx f64, ry f64) PathData
```

#### `NewPathDataRect`

```foundation
fn NewPathDataRect(x f64, y f64, w f64, h f64) PathData
```

#### `NewPathDataRoundRect`

```foundation
fn NewPathDataRoundRect(x f64, y f64, w f64, h f64, r f64) PathData
```

#### `NewPathScanner`

```foundation
fn NewPathScanner(s String) PathScanner
```

#### `NewPathSeg`

```foundation
fn NewPathSeg(kind SegKind, x f64, y f64) PathSeg
```

#### `NewPathShape`

```foundation
fn NewPathShape() PathShape
```

#### `NewPixels`

```foundation
fn NewPixels() Pixels
```

#### `NewPoint`

```foundation
fn NewPoint(x f64, y f64) Point
```

#### `NewPolygon`

```foundation
fn NewPolygon() Polygon
```

#### `NewPptx`

```foundation
fn NewPptx() Pptx
```

#### `NewPptxSlide`

```foundation
fn NewPptxSlide(page Page, area Rect, name String) PptxSlide
```

#### `NewProcessMap`

```foundation
fn NewProcessMap() ProcessMap
```

#### `NewRaster`

```foundation
fn NewRaster() Raster
```

#### `NewRasterItem`

```foundation
fn NewRasterItem() RasterItem
```

#### `NewRasterItemBlank`

```foundation
fn NewRasterItemBlank(pw i32, ph i32, x f64, y f64) RasterItem
```

#### `NewRasterItemFromSurface`

```foundation
fn NewRasterItemFromSurface(s Picture, x f64, y f64) RasterItem
```

#### `NewRasterSelection`

```foundation
fn NewRasterSelection(w i32, h i32) RasterSelection
```

#### `NewRect`

```foundation
fn NewRect(x f64, y f64, w f64, h f64) Rect
```

#### `NewRectEmpty`

```foundation
fn NewRectEmpty() Rect
```

#### `NewRefreshResult`

```foundation
fn NewRefreshResult() RefreshResult
```

#### `NewRenderOptions`

```foundation
fn NewRenderOptions() RenderOptions
```

#### `NewRenderer`

```foundation
fn NewRenderer() Renderer
```

#### `NewRgba`

```foundation
fn NewRgba(r f64, g f64, b f64, a f64) Rgba
```

#### `NewRouter`

```foundation
fn NewRouter() Router
```

#### `NewRouterNode`

```foundation
fn NewRouterNode() RouterNode
```

#### `NewShape`

```foundation
fn NewShape(kind String, x f64, y f64, w f64, h f64) Shape
```

#### `NewShapeLibrary`

```foundation
fn NewShapeLibrary() ShapeLibrary
```

#### `NewShapeOps`

```foundation
fn NewShapeOps() ShapeOps
```

#### `NewShapeReport`

```foundation
fn NewShapeReport() ShapeReport
```

#### `NewShapeSheet`

```foundation
fn NewShapeSheet() ShapeSheet
```

#### `NewSheetCell`

```foundation
fn NewSheetCell(name String, valueValue String, formula Option<String>, unit Option<String>) SheetCell
```

#### `NewSheetContext`

```foundation
fn NewSheetContext(sheet ShapeSheet, item Item, page Page) SheetContext
```

#### `NewSheetEval`

```foundation
fn NewSheetEval() SheetEval
```

#### `NewSheetFormulaParser`

```foundation
fn NewSheetFormulaParser(s String) SheetFormulaParser
```

#### `NewSheetNode`

```foundation
fn NewSheetNode(kind SheetNodeKind) SheetNode
```

#### `NewSheetRow`

```foundation
fn NewSheetRow() SheetRow
```

#### `NewSheetSection`

```foundation
fn NewSheetSection(name String, ix i32) SheetSection
```

#### `NewSheetShape`

```foundation
fn NewSheetShape() SheetShape
```

#### `NewSheetValue`

```foundation
fn NewSheetValue() SheetValue
```

#### `NewSheetValueNumber`

```foundation
fn NewSheetValueNumber(v f64) SheetValue
```

#### `NewSheetValueText`

```foundation
fn NewSheetValueText(s String) SheetValue
```

#### `NewSnapshot`

```foundation
fn NewSnapshot() Snapshot
```

#### `NewSnippet`

```foundation
fn NewSnippet(name String, area Rect) Snippet
```

#### `NewSpellFunc`

```foundation
fn NewSpellFunc($run fn(String) bool) SpellFunc
```

#### `NewStabilizer`

```foundation
fn NewStabilizer(strength f64) Stabilizer
```

#### `NewStencilDef`

```foundation
fn NewStencilDef(category String, kind String, name String, w f64, h f64, keywords String) StencilDef
```

#### `NewStencilImport`

```foundation
fn NewStencilImport() StencilImport
```

#### `NewStencilKit`

```foundation
fn NewStencilKit() StencilKit
```

#### `NewStencilMaster`

```foundation
fn NewStencilMaster() StencilMaster
```

#### `NewStencilPart`

```foundation
fn NewStencilPart(d String, mode PartMode, color Option<String>, fixedAspect bool) StencilPart
```

#### `NewStencils`

```foundation
fn NewStencils() Stencils
```

#### `NewStencilsBpmn`

```foundation
fn NewStencilsBpmn() StencilsBpmn
```

#### `NewStencilsBusiness`

```foundation
fn NewStencilsBusiness() StencilsBusiness
```

#### `NewStencilsBusinessExtra`

```foundation
fn NewStencilsBusinessExtra() StencilsBusinessExtra
```

#### `NewStencilsCloud`

```foundation
fn NewStencilsCloud() StencilsCloud
```

#### `NewStencilsDatabase`

```foundation
fn NewStencilsDatabase() StencilsDatabase
```

#### `NewStencilsElectrical`

```foundation
fn NewStencilsElectrical() StencilsElectrical
```

#### `NewStencilsEngineering`

```foundation
fn NewStencilsEngineering() StencilsEngineering
```

#### `NewStencilsEngineeringExtra`

```foundation
fn NewStencilsEngineeringExtra() StencilsEngineeringExtra
```

#### `NewStencilsGeneral`

```foundation
fn NewStencilsGeneral() StencilsGeneral
```

#### `NewStencilsGeneralExtra`

```foundation
fn NewStencilsGeneralExtra() StencilsGeneralExtra
```

#### `NewStencilsNetwork`

```foundation
fn NewStencilsNetwork() StencilsNetwork
```

#### `NewStencilsPlans`

```foundation
fn NewStencilsPlans() StencilsPlans
```

#### `NewStencilsPlansExtra`

```foundation
fn NewStencilsPlansExtra() StencilsPlansExtra
```

#### `NewStencilsSchedule`

```foundation
fn NewStencilsSchedule() StencilsSchedule
```

#### `NewStencilsUml`

```foundation
fn NewStencilsUml() StencilsUml
```

#### `NewStrokeEngine`

```foundation
fn NewStrokeEngine(target Picture, brush BrushSettings, color Rgba, selection Octets) StrokeEngine
```

#### `NewStyle`

```foundation
fn NewStyle() Style
```

#### `NewStyleOut`

```foundation
fn NewStyleOut() StyleOut
```

#### `NewSvgDocumentWriter`

```foundation
fn NewSvgDocumentWriter($run fn(Document) Result<String, Fault>) SvgDocumentWriter
```

#### `NewSvgLoader`

```foundation
fn NewSvgLoader($run fn(String) Result<Document, Fault>) SvgLoader
```

#### `NewSvgReader`

```foundation
fn NewSvgReader() SvgReader
```

#### `NewSvgWriter`

```foundation
fn NewSvgWriter() SvgWriter
```

#### `NewSwimlanes`

```foundation
fn NewSwimlanes() Swimlanes
```

#### `NewSyncConflict`

```foundation
fn NewSyncConflict(page String, itemId String, label String) SyncConflict
```

#### `NewSyncReport`

```foundation
fn NewSyncReport() SyncReport
```

#### `NewTableShape`

```foundation
fn NewTableShape(rows i32, cols i32) TableShape
```

#### `NewTechGlyphs`

```foundation
fn NewTechGlyphs() TechGlyphs
```

#### `NewTechPen`

```foundation
fn NewTechPen(x f64, y f64, size f64) TechPen
```

#### `NewTemplateInfo`

```foundation
fn NewTemplateInfo(id String, name String, description String) TemplateInfo
```

#### `NewTemplates`

```foundation
fn NewTemplates() Templates
```

#### `NewTextBlock`

```foundation
fn NewTextBlock() TextBlock
```

#### `NewTextLine`

```foundation
fn NewTextLine(text String, x f64, baseline f64, width f64) TextLine
```

#### `NewTextRun`

```foundation
fn NewTextRun(text String) TextRun
```

#### `NewTextSeg`

```foundation
fn NewTextSeg(text String, ctx Ctx) TextSeg
```

#### `NewTheme`

```foundation
fn NewTheme(id String, name String) Theme
```

#### `NewThreeWayMerge`

```foundation
fn NewThreeWayMerge() ThreeWayMerge
```

#### `NewUserStencil`

```foundation
fn NewUserStencil() UserStencil
```

#### `NewUserStencils`

```foundation
fn NewUserStencils() UserStencils
```

#### `NewVCell`

```foundation
fn NewVCell() VCell
```

#### `NewVFrame`

```foundation
fn NewVFrame(ox f64, oyBottom f64, ppi f64) VFrame
```

#### `NewVMaster`

```foundation
fn NewVMaster() VMaster
```

#### `NewVRow`

```foundation
fn NewVRow() VRow
```

#### `NewVSection`

```foundation
fn NewVSection() VSection
```

#### `NewVSheet`

```foundation
fn NewVSheet() VSheet
```

#### `NewValidationIssue`

```foundation
fn NewValidationIssue(ruleSet String, rule String, page Page, item Item, message String, severity IssueSeverity) ValidationIssue
```

#### `NewValidator`

```foundation
fn NewValidator() Validator
```

#### `NewVdxParser`

```foundation
fn NewVdxParser() VdxParser
```

#### `NewVsd`

```foundation
fn NewVsd() Vsd
```

#### `NewVsdBuf`

```foundation
fn NewVsdBuf(d Octets) VsdBuf
```

#### `NewVsdBuilder`

```foundation
fn NewVsdBuilder(m VsdModel) VsdBuilder
```

#### `NewVsdConnect`

```foundation
fn NewVsdConnect() VsdConnect
```

#### `NewVsdGeom`

```foundation
fn NewVsdGeom() VsdGeom
```

#### `NewVsdLayer`

```foundation
fn NewVsdLayer() VsdLayer
```

#### `NewVsdModel`

```foundation
fn NewVsdModel() VsdModel
```

#### `NewVsdPage`

```foundation
fn NewVsdPage() VsdPage
```

#### `NewVsdParser`

```foundation
fn NewVsdParser(doc Octets) VsdParser
```

#### `NewVsdPolyData`

```foundation
fn NewVsdPolyData() VsdPolyData
```

#### `NewVsdProps`

```foundation
fn NewVsdProps() VsdProps
```

#### `NewVsdPtr`

```foundation
fn NewVsdPtr() VsdPtr
```

#### `NewVsdRow`

```foundation
fn NewVsdRow() VsdRow
```

#### `NewVsdShape`

```foundation
fn NewVsdShape() VsdShape
```

#### `NewVsdx`

```foundation
fn NewVsdx() Vsdx
```

#### `NewVsdxReader`

```foundation
fn NewVsdxReader(data Octets) Result<VsdxReader, Fault>
```

#### `NewVsdxWriter`

```foundation
fn NewVsdxWriter(doc Document) VsdxWriter
```

#### `NewVsdxWriterForStencil`

```foundation
fn NewVsdxWriterForStencil(st UserStencil) VsdxWriter
```

#### `NewXmlWriter`

```foundation
fn NewXmlWriter(declaration bool, pretty bool) XmlWriter
```

#### `NewZipReader`

```foundation
fn NewZipReader(data Octets) Result<ZipReader, Fault>
```

#### `NewZipWriter`

```foundation
fn NewZipWriter() ZipWriter
```

#### `NoAutoLayout`

```foundation
fn NoAutoLayout() AutoLayout
```

#### `NoAutoLayoutNode`

```foundation
fn NoAutoLayoutNode() AutoLayoutNode
```

#### `NoBrushSettings`

```foundation
fn NoBrushSettings() BrushSettings
```

#### `NoCallback`

```foundation
fn NoCallback() Callback
```

#### `NoCell`

```foundation
fn NoCell() Cell
```

#### `NoCfbEntry`

```foundation
fn NoCfbEntry() CfbEntry
```

#### `NoCloudService`

```foundation
fn NoCloudService() CloudService
```

#### `NoColorSampler`

```foundation
fn NoColorSampler() ColorSampler
```

#### `NoComment`

```foundation
fn NoComment() Comment
```

#### `NoCompoundFile`

```foundation
fn NoCompoundFile() CompoundFile
```

#### `NoConnector`

```foundation
fn NoConnector() Connector
```

#### `NoCssRule`

```foundation
fn NoCssRule() CssRule
```

#### `NoCsvTable`

```foundation
fn NoCsvTable() CsvTable
```

#### `NoCtx`

```foundation
fn NoCtx() Ctx
```

#### `NoDataField`

```foundation
fn NoDataField() DataField
```

#### `NoDataGraphic`

```foundation
fn NoDataGraphic() DataGraphic
```

#### `NoDataGraphicItem`

```foundation
fn NoDataGraphicItem() DataGraphicItem
```

#### `NoDataGraphicRule`

```foundation
fn NoDataGraphicRule() DataGraphicRule
```

#### `NoDataGraphics`

```foundation
fn NoDataGraphics() DataGraphics
```

#### `NoDataImport`

```foundation
fn NoDataImport() DataImport
```

#### `NoDataSource`

```foundation
fn NoDataSource() DataSource
```

#### `NoDataSources`

```foundation
fn NoDataSources() DataSources
```

#### `NoDocument`

```foundation
fn NoDocument() Document
```

#### `NoDrawLiveSync`

```foundation
fn NoDrawLiveSync() DrawLiveSync
```

#### `NoDrawingMerge`

```foundation
fn NoDrawingMerge() DrawingMerge
```

#### `NoDrawio`

```foundation
fn NoDrawio() Drawio
```

#### `NoEdge`

```foundation
fn NoEdge() Edge
```

#### `NoEndpoint`

```foundation
fn NoEndpoint() Endpoint
```

#### `NoEnhancedGeometry`

```foundation
fn NoEnhancedGeometry() EnhancedGeometry
```

#### `NoEntry`

```foundation
fn NoEntry() Entry
```

#### `NoExport`

```foundation
fn NoExport() Export
```

#### `NoFloatingSelection`

```foundation
fn NoFloatingSelection() FloatingSelection
```

#### `NoFloodFill`

```foundation
fn NoFloodFill() FloodFill
```

#### `NoFlow`

```foundation
fn NoFlow() Flow
```

#### `NoFlush`

```foundation
fn NoFlush() Flush
```

#### `NoFormats`

```foundation
fn NoFormats() Formats
```

#### `NoFormulaParser`

```foundation
fn NoFormulaParser() FormulaParser
```

#### `NoGanttShape`

```foundation
fn NoGanttShape() GanttShape
```

#### `NoGanttTask`

```foundation
fn NoGanttTask() GanttTask
```

#### `NoGeomPart`

```foundation
fn NoGeomPart() GeomPart
```

#### `NoGeometry`

```foundation
fn NoGeometry() Geometry
```

#### `NoGroup`

```foundation
fn NoGroup() Group
```

#### `NoHtmlExport`

```foundation
fn NoHtmlExport() HtmlExport
```

#### `NoImageShape`

```foundation
fn NoImageShape() ImageShape
```

#### `NoItem`

```foundation
fn NoItem() Item
```

#### `NoJumpMap`

```foundation
fn NoJumpMap() JumpMap
```

#### `NoJumpPoint`

```foundation
fn NoJumpPoint() JumpPoint
```

#### `NoKeyFunc`

```foundation
fn NoKeyFunc() KeyFunc
```

#### `NoLayer`

```foundation
fn NoLayer() Layer
```

#### `NoLibCategory`

```foundation
fn NoLibCategory() LibCategory
```

#### `NoLibEntry`

```foundation
fn NoLibEntry() LibEntry
```

#### `NoLineJumps`

```foundation
fn NoLineJumps() LineJumps
```

#### `NoLiveStamp`

```foundation
fn NoLiveStamp() LiveStamp
```

#### `NoMergeResult`

```foundation
fn NoMergeResult() MergeResult
```

#### `NoNativeFormat`

```foundation
fn NoNativeFormat() NativeFormat
```

#### `NoOdfPending`

```foundation
fn NoOdfPending() OdfPending
```

#### `NoOdg`

```foundation
fn NoOdg() Odg
```

#### `NoOdgPicture`

```foundation
fn NoOdgPicture() OdgPicture
```

#### `NoOdgReader`

```foundation
fn NoOdgReader() OdgReader
```

#### `NoOdgWriter`

```foundation
fn NoOdgWriter() OdgWriter
```

#### `NoOra`

```foundation
fn NoOra() Ora
```

#### `NoPage`

```foundation
fn NoPage() Page
```

#### `NoPageGuide`

```foundation
fn NoPageGuide() PageGuide
```

#### `NoPathBoolean`

```foundation
fn NoPathBoolean() PathBoolean
```

#### `NoPathData`

```foundation
fn NoPathData() PathData
```

#### `NoPathScanner`

```foundation
fn NoPathScanner() PathScanner
```

#### `NoPathSeg`

```foundation
fn NoPathSeg() PathSeg
```

#### `NoPathShape`

```foundation
fn NoPathShape() PathShape
```

#### `NoPixels`

```foundation
fn NoPixels() Pixels
```

#### `NoPolygon`

```foundation
fn NoPolygon() Polygon
```

#### `NoPptx`

```foundation
fn NoPptx() Pptx
```

#### `NoPptxSlide`

```foundation
fn NoPptxSlide() PptxSlide
```

#### `NoProcessMap`

```foundation
fn NoProcessMap() ProcessMap
```

#### `NoRaster`

```foundation
fn NoRaster() Raster
```

#### `NoRasterItem`

```foundation
fn NoRasterItem() RasterItem
```

#### `NoRasterSelection`

```foundation
fn NoRasterSelection() RasterSelection
```

#### `NoRefreshResult`

```foundation
fn NoRefreshResult() RefreshResult
```

#### `NoRenderOptions`

```foundation
fn NoRenderOptions() RenderOptions
```

#### `NoRenderer`

```foundation
fn NoRenderer() Renderer
```

#### `NoRouter`

```foundation
fn NoRouter() Router
```

#### `NoRouterNode`

```foundation
fn NoRouterNode() RouterNode
```

#### `NoShape`

```foundation
fn NoShape() Shape
```

#### `NoShapeLibrary`

```foundation
fn NoShapeLibrary() ShapeLibrary
```

#### `NoShapeOps`

```foundation
fn NoShapeOps() ShapeOps
```

#### `NoShapeReport`

```foundation
fn NoShapeReport() ShapeReport
```

#### `NoShapeSheet`

```foundation
fn NoShapeSheet() ShapeSheet
```

#### `NoSheetCell`

```foundation
fn NoSheetCell() SheetCell
```

#### `NoSheetContext`

```foundation
fn NoSheetContext() SheetContext
```

#### `NoSheetEval`

```foundation
fn NoSheetEval() SheetEval
```

#### `NoSheetFormulaParser`

```foundation
fn NoSheetFormulaParser() SheetFormulaParser
```

#### `NoSheetNode`

```foundation
fn NoSheetNode() SheetNode
```

#### `NoSheetRow`

```foundation
fn NoSheetRow() SheetRow
```

#### `NoSheetSection`

```foundation
fn NoSheetSection() SheetSection
```

#### `NoSheetShape`

```foundation
fn NoSheetShape() SheetShape
```

#### `NoSheetValue`

```foundation
fn NoSheetValue() SheetValue
```

#### `NoSnapshot`

```foundation
fn NoSnapshot() Snapshot
```

#### `NoSnippet`

```foundation
fn NoSnippet() Snippet
```

#### `NoSpellFunc`

```foundation
fn NoSpellFunc() SpellFunc
```

#### `NoStabilizer`

```foundation
fn NoStabilizer() Stabilizer
```

#### `NoStencilDef`

```foundation
fn NoStencilDef() StencilDef
```

#### `NoStencilImport`

```foundation
fn NoStencilImport() StencilImport
```

#### `NoStencilKit`

```foundation
fn NoStencilKit() StencilKit
```

#### `NoStencilMaster`

```foundation
fn NoStencilMaster() StencilMaster
```

#### `NoStencilPart`

```foundation
fn NoStencilPart() StencilPart
```

#### `NoStencils`

```foundation
fn NoStencils() Stencils
```

#### `NoStencilsBpmn`

```foundation
fn NoStencilsBpmn() StencilsBpmn
```

#### `NoStencilsBusiness`

```foundation
fn NoStencilsBusiness() StencilsBusiness
```

#### `NoStencilsBusinessExtra`

```foundation
fn NoStencilsBusinessExtra() StencilsBusinessExtra
```

#### `NoStencilsCloud`

```foundation
fn NoStencilsCloud() StencilsCloud
```

#### `NoStencilsDatabase`

```foundation
fn NoStencilsDatabase() StencilsDatabase
```

#### `NoStencilsElectrical`

```foundation
fn NoStencilsElectrical() StencilsElectrical
```

#### `NoStencilsEngineering`

```foundation
fn NoStencilsEngineering() StencilsEngineering
```

#### `NoStencilsEngineeringExtra`

```foundation
fn NoStencilsEngineeringExtra() StencilsEngineeringExtra
```

#### `NoStencilsGeneral`

```foundation
fn NoStencilsGeneral() StencilsGeneral
```

#### `NoStencilsGeneralExtra`

```foundation
fn NoStencilsGeneralExtra() StencilsGeneralExtra
```

#### `NoStencilsNetwork`

```foundation
fn NoStencilsNetwork() StencilsNetwork
```

#### `NoStencilsPlans`

```foundation
fn NoStencilsPlans() StencilsPlans
```

#### `NoStencilsPlansExtra`

```foundation
fn NoStencilsPlansExtra() StencilsPlansExtra
```

#### `NoStencilsSchedule`

```foundation
fn NoStencilsSchedule() StencilsSchedule
```

#### `NoStencilsUml`

```foundation
fn NoStencilsUml() StencilsUml
```

#### `NoStrokeEngine`

```foundation
fn NoStrokeEngine() StrokeEngine
```

#### `NoStyle`

```foundation
fn NoStyle() Style
```

#### `NoStyleOut`

```foundation
fn NoStyleOut() StyleOut
```

#### `NoSvgDocumentWriter`

```foundation
fn NoSvgDocumentWriter() SvgDocumentWriter
```

#### `NoSvgLoader`

```foundation
fn NoSvgLoader() SvgLoader
```

#### `NoSvgReader`

```foundation
fn NoSvgReader() SvgReader
```

#### `NoSvgWriter`

```foundation
fn NoSvgWriter() SvgWriter
```

#### `NoSwimlanes`

```foundation
fn NoSwimlanes() Swimlanes
```

#### `NoSyncConflict`

```foundation
fn NoSyncConflict() SyncConflict
```

#### `NoSyncReport`

```foundation
fn NoSyncReport() SyncReport
```

#### `NoTableShape`

```foundation
fn NoTableShape() TableShape
```

#### `NoTechGlyphs`

```foundation
fn NoTechGlyphs() TechGlyphs
```

#### `NoTechPen`

```foundation
fn NoTechPen() TechPen
```

#### `NoTemplateInfo`

```foundation
fn NoTemplateInfo() TemplateInfo
```

#### `NoTemplates`

```foundation
fn NoTemplates() Templates
```

#### `NoTextBlock`

```foundation
fn NoTextBlock() TextBlock
```

#### `NoTextLine`

```foundation
fn NoTextLine() TextLine
```

#### `NoTextRun`

```foundation
fn NoTextRun() TextRun
```

#### `NoTextSeg`

```foundation
fn NoTextSeg() TextSeg
```

#### `NoTheme`

```foundation
fn NoTheme() Theme
```

#### `NoThreeWayMerge`

```foundation
fn NoThreeWayMerge() ThreeWayMerge
```

#### `NoUserStencil`

```foundation
fn NoUserStencil() UserStencil
```

#### `NoUserStencils`

```foundation
fn NoUserStencils() UserStencils
```

#### `NoVCell`

```foundation
fn NoVCell() VCell
```

#### `NoVFrame`

```foundation
fn NoVFrame() VFrame
```

#### `NoVMaster`

```foundation
fn NoVMaster() VMaster
```

#### `NoVRow`

```foundation
fn NoVRow() VRow
```

#### `NoVSection`

```foundation
fn NoVSection() VSection
```

#### `NoVSheet`

```foundation
fn NoVSheet() VSheet
```

#### `NoValidationIssue`

```foundation
fn NoValidationIssue() ValidationIssue
```

#### `NoValidator`

```foundation
fn NoValidator() Validator
```

#### `NoVdxParser`

```foundation
fn NoVdxParser() VdxParser
```

#### `NoVsd`

```foundation
fn NoVsd() Vsd
```

#### `NoVsdBuf`

```foundation
fn NoVsdBuf() VsdBuf
```

#### `NoVsdBuilder`

```foundation
fn NoVsdBuilder() VsdBuilder
```

#### `NoVsdConnect`

```foundation
fn NoVsdConnect() VsdConnect
```

#### `NoVsdGeom`

```foundation
fn NoVsdGeom() VsdGeom
```

#### `NoVsdLayer`

```foundation
fn NoVsdLayer() VsdLayer
```

#### `NoVsdModel`

```foundation
fn NoVsdModel() VsdModel
```

#### `NoVsdPage`

```foundation
fn NoVsdPage() VsdPage
```

#### `NoVsdParser`

```foundation
fn NoVsdParser() VsdParser
```

#### `NoVsdPolyData`

```foundation
fn NoVsdPolyData() VsdPolyData
```

#### `NoVsdProps`

```foundation
fn NoVsdProps() VsdProps
```

#### `NoVsdPtr`

```foundation
fn NoVsdPtr() VsdPtr
```

#### `NoVsdRow`

```foundation
fn NoVsdRow() VsdRow
```

#### `NoVsdShape`

```foundation
fn NoVsdShape() VsdShape
```

#### `NoVsdx`

```foundation
fn NoVsdx() Vsdx
```

#### `NoVsdxReader`

```foundation
fn NoVsdxReader() VsdxReader
```

#### `NoVsdxWriter`

```foundation
fn NoVsdxWriter() VsdxWriter
```

#### `NoXmlWriter`

```foundation
fn NoXmlWriter() XmlWriter
```

#### `NoZipReader`

```foundation
fn NoZipReader() ZipReader
```

#### `NoZipWriter`

```foundation
fn NoZipWriter() ZipWriter
```

#### `Normalize`

```foundation
fn Normalize(runs List<TextRun>) List<TextRun>
```

#### `Ns`

```foundation
fn Ns(n Node) Option<String>
```

#### `OdfNsText`

```foundation
fn OdfNsText() String
```

#### `OdgDec`

```foundation
fn OdgDec(s String) String
```

#### `OdgDecodeFields`

```foundation
fn OdgDecodeFields(s String, into List<DataField>) void
```

#### `OdgDecodeLayers`

```foundation
fn OdgDecodeLayers(s String, into List<Layer>) void
```

#### `OdgEnc`

```foundation
fn OdgEnc(s String) String
```

#### `OdgEncodeFields`

```foundation
fn OdgEncodeFields(fields List<DataField>) String
```

#### `OdgEncodeLayers`

```foundation
fn OdgEncodeLayers(layers List<Layer>) String
```

#### `OdgKindToOdf`

```foundation
fn OdgKindToOdf(kind String) String
```

#### `OdgLoad`

```foundation
fn OdgLoad(data Octets) Result<Document, Fault>
```

#### `OdgLoadFlat`

```foundation
fn OdgLoadFlat(text String) Result<Document, Fault>
```

#### `OdgNcname`

```foundation
fn OdgNcname(id String) String
```

#### `OdgOdfToKind`

```foundation
fn OdgOdfToKind(typeValue String) Option<String>
```

#### `OdgParseTransform`

```foundation
fn OdgParseTransform(t String) Matrix
```

#### `OdgReaderA`

```foundation
fn OdgReaderA(n Node, ns String, name String) Option<String>
```

#### `OdgReaderFirstDesc`

```foundation
fn OdgReaderFirstDesc(n Node, name String, ns String) Node
```

#### `OdgReaderLen`

```foundation
fn OdgReaderLen(n Node, ns String, name String, fallback f64) f64
```

#### `OdgReaderParseTransform`

```foundation
fn OdgReaderParseTransform(t String) Matrix
```

#### `OdgReaderPercent`

```foundation
fn OdgReaderPercent(v String) f64
```

#### `OdgReaderWithAlpha`

```foundation
fn OdgReaderWithAlpha(hex String, alpha f64) String
```

#### `OdgSave`

```foundation
fn OdgSave(doc Document) Result<Octets, Fault>
```

#### `OdgSaveFlat`

```foundation
fn OdgSaveFlat(doc Document) Result<String, Fault>
```

#### `OdgWriterCm`

```foundation
fn OdgWriterCm(px f64) String
```

#### `OdgWriterDashName`

```foundation
fn OdgWriterDashName(d DashKind) String
```

#### `OdgWriterFracs`

```foundation
fn OdgWriterFracs(v List<f64>) String
```

#### `OdgWriterMarkerName`

```foundation
fn OdgWriterMarkerName(k ArrowKind) String
```

#### `OdgWriterNsDecl`

```foundation
fn OdgWriterNsDecl() String
```

#### `OdgWriterNum`

```foundation
fn OdgWriterNum(v f64, d i32) String
```

#### `Office`

```foundation
fn Office() String
```

#### `OraCollect`

```foundation
fn OraCollect(stack Node, into List<Entry>) void
```

#### `OraFlattenedLayers`

```foundation
fn OraFlattenedLayers(page Page) List<String>
```

#### `OraLoad`

```foundation
fn OraLoad(data Octets) Result<Document, Fault>
```

#### `OraMime`

```foundation
fn OraMime() String
```

#### `OraSave`

```foundation
fn OraSave(doc Document, which Page) Result<Octets, Fault>
```

#### `OraThumbnail`

```foundation
fn OraThumbnail(src Picture, max i32) Picture
```

#### `Order`

```foundation
fn Order() List<String>
```

#### `PageFindIn`

```foundation
fn PageFindIn(list List<Item>, id String) Item
```

#### `PageParentIn`

```foundation
fn PageParentIn(list List<Item>, item Item) Group
```

#### `ParseLength`

```foundation
fn ParseLength(s Option<String>, fallback f64) f64
```

#### `PartModeOf`

/ Returns the value with a number, or the first one.

```foundation
fn PartModeOf(value i32) PartMode
```

#### `PathBooleanApply`

```foundation
fn PathBooleanApply(pa PathData, pb PathData, op BoolOp) PathData
```

#### `PathBooleanArea`

```foundation
fn PathBooleanArea(p PathData) f64
```

#### `PathBooleanChain`

```foundation
fn PathBooleanChain(edges List<Edge>) PathData
```

#### `PathBooleanClosedPolys`

```foundation
fn PathBooleanClosedPolys(p PathData) List<Polygon>
```

#### `PathBooleanEdgesOf`

```foundation
fn PathBooleanEdgesOf(polys List<Polygon>, fromA bool) List<Edge>
```

#### `PathBooleanEps`

```foundation
fn PathBooleanEps() f64
```

#### `PathBooleanIntersect`

```foundation
fn PathBooleanIntersect(a Point, b Point, c Point, d Point, &t f64, &u f64) bool
```

#### `PathBooleanPkey`

```foundation
fn PathBooleanPkey(p Point) String
```

#### `PathBooleanProject`

```foundation
fn PathBooleanProject(a Point, b Point, p Point) f64
```

#### `PathBooleanResultIn`

```foundation
fn PathBooleanResultIn(op BoolOp, ina bool, inb bool) bool
```

#### `PathBooleanSimplify`

```foundation
fn PathBooleanSimplify(pts List<Point>) List<Point>
```

#### `PathBooleanSplit`

```foundation
fn PathBooleanSplit(edges List<Edge>, others List<Edge>) List<Edge>
```

#### `PathBooleanWinding`

```foundation
fn PathBooleanWinding(polys List<Polygon>, px f64, py f64) i32
```

#### `PathDataBezierPoint`

```foundation
fn PathDataBezierPoint(x0 f64, y0 f64, x1 f64, y1 f64, x2 f64, y2 f64, x3 f64, y3 f64, t f64) Point
```

#### `PathDataCross`

```foundation
fn PathDataCross(a Point, b Point, px f64, py f64) f64
```

#### `PathDataFmt`

```foundation
fn PathDataFmt(v f64, decimals i32) String
```

#### `PathDataFromPolygons`

```foundation
fn PathDataFromPolygons(polys List<Polygon>) PathData
```

#### `PathDataKappa`

```foundation
fn PathDataKappa() f64
```

#### `PathDataParseSvg`

```foundation
fn PathDataParseSvg(d String) PathData
```

#### `PathDataSegmentDistance`

```foundation
fn PathDataSegmentDistance(a Point, b Point, px f64, py f64) f64
```

#### `PathDataVecAngle`

```foundation
fn PathDataVecAngle(ux f64, uy f64, vx f64, vy f64) f64
```

#### `PixelsBlank`

```foundation
fn PixelsBlank(w i32, h i32) Picture
```

#### `PixelsCopy`

```foundation
fn PixelsCopy(src Picture) Picture
```

#### `PixelsDecode`

```foundation
fn PixelsDecode(data Octets) Picture
```

#### `PixelsFromPixbuf`

```foundation
fn PixelsFromPixbuf(pix Picture) Picture
```

#### `PixelsGet`

```foundation
fn PixelsGet(surf Picture, x i32, y i32) u32
```

#### `PixelsJpeg`

```foundation
fn PixelsJpeg(surf Picture, quality i32) Result<Octets, Fault>
```

#### `PixelsPack`

```foundation
fn PixelsPack(c Rgba) u32
```

#### `PixelsPng`

```foundation
fn PixelsPng(surf Picture) Octets
```

#### `PixelsSet`

```foundation
fn PixelsSet(surf Picture, x i32, y i32, v u32) void
```

#### `PixelsToPixbuf`

```foundation
fn PixelsToPixbuf(surf Picture, keepAlpha bool) Picture
```

#### `PixelsUnpack`

```foundation
fn PixelsUnpack(v u32) Rgba
```

#### `PlainText`

```foundation
fn PlainText(runs List<TextRun>) String
```

#### `Plans`

```foundation
fn Plans() String
```

#### `PptxArrowName`

```foundation
fn PptxArrowName(a ArrowKind) Option<String>
```

#### `PptxDashName`

```foundation
fn PptxDashName(d DashKind) String
```

#### `PptxEmptyTree`

```foundation
fn PptxEmptyTree(x XmlWriter) void
```

#### `PptxHex6`

```foundation
fn PptxHex6(c String) String
```

#### `PptxNsA`

```foundation
fn PptxNsA() String
```

#### `PptxNsP`

```foundation
fn PptxNsP() String
```

#### `PptxNsPkg`

```foundation
fn PptxNsPkg() String
```

#### `PptxNsR`

```foundation
fn PptxNsR() String
```

#### `PptxPartFill`

```foundation
fn PptxPartFill(m PartMode) String
```

#### `PptxRelImage`

```foundation
fn PptxRelImage() String
```

#### `PptxRelLayout`

```foundation
fn PptxRelLayout() String
```

#### `PptxRelMaster`

```foundation
fn PptxRelMaster() String
```

#### `PptxRelSlide`

```foundation
fn PptxRelSlide() String
```

#### `PptxRelTheme`

```foundation
fn PptxRelTheme() String
```

#### `PptxRelsWriter`

```foundation
fn PptxRelsWriter() XmlWriter
```

#### `PptxSave`

```foundation
fn PptxSave(doc Document, slides List<PptxSlide>) Result<Octets, Fault>
```

#### `PptxSlideH`

```foundation
fn PptxSlideH() i64
```

#### `PptxSlideW`

```foundation
fn PptxSlideW() i64
```

#### `PptxSlidesFor`

```foundation
fn PptxSlidesFor(doc Document, snippetsOnly bool) List<PptxSlide>
```

#### `ProcessMapGuess`

```foundation
fn ProcessMapGuess(t CsvTable) ProcessMap
```

#### `Put`

```foundation
fn Put(list TextAttributes, at Attribute, s u32, e u32) void
```

#### `PxPerCm`

```foundation
fn PxPerCm() f64
```

#### `PxPerIn`

```foundation
fn PxPerIn() f64
```

#### `PxPerMm`

```foundation
fn PxPerMm() f64
```

#### `PxPerPt`

```foundation
fn PxPerPt() f64
```

#### `QuickStyleAll`

```foundation
fn QuickStyleAll() List<QuickStyle>
```

#### `QuickStyleOf`

/ Returns the value with a number, or the first one.

```foundation
fn QuickStyleOf(value i32) QuickStyle
```

#### `RasterAddLayer`

```foundation
fn RasterAddLayer(doc Document, page Page, name Option<String>, content RasterItem, index i32) Layer
```

#### `RasterFromImage`

```foundation
fn RasterFromImage(data Octets) Result<Document, Fault>
```

#### `RasterHasRaster`

```foundation
fn RasterHasRaster(page Page) bool
```

#### `RasterIsPainting`

```foundation
fn RasterIsPainting(doc Document) bool
```

#### `RasterItemFor`

```foundation
fn RasterItemFor(page Page, layerId String) RasterItem
```

#### `RasterNewLayerId`

```foundation
fn RasterNewLayerId(page Page) String
```

#### `RasterNewPainting`

```foundation
fn RasterNewPainting(w i32, h i32, background String) Document
```

#### `RasterNextLayerName`

```foundation
fn RasterNextLayerName(page Page) String
```

#### `RasterRemoveLayer`

```foundation
fn RasterRemoveLayer(page Page, layer Layer) void
```

#### `RasterRenderLayer`

```foundation
fn RasterRenderLayer(page Page, layer Layer) Picture
```

#### `RasterSelectionEllipsePath`

```foundation
fn RasterSelectionEllipsePath(x0 f64, y0 f64, x1 f64, y1 f64) PathData
```

#### `RasterSelectionLassoPath`

```foundation
fn RasterSelectionLassoPath(pts List<Point>) PathData
```

#### `RasterSelectionRectPath`

```foundation
fn RasterSelectionRectPath(x0 f64, y0 f64, x1 f64, y1 f64) PathData
```

#### `RasterSortItems`

```foundation
fn RasterSortItems(page Page) void
```

#### `RectFromPoints`

```foundation
fn RectFromPoints(x1 f64, y1 f64, x2 f64, y2 f64) Rect
```

#### `RendererArrowLength`

```foundation
fn RendererArrowLength(k ArrowKind, st Style) f64
```

#### `RendererArrowPath`

```foundation
fn RendererArrowPath(tip Point, dir Point, k ArrowKind, st Style, &filled bool, &closed bool) PathData
```

#### `RendererCachedLayout`

```foundation
fn RendererCachedLayout(cr Canvas, st Style, text String, width f64, wrap bool) TextLayout
```

#### `RendererConnectorLabelRect`

```foundation
fn RendererConnectorLabelRect(cr Canvas, c Connector) Rect
```

#### `RendererDrawArrow`

```foundation
fn RendererDrawArrow(cr Canvas, tip Point, dir Point, k ArrowKind, st Style, op f64) void
```

#### `RendererDrawBackgroundPages`

```foundation
fn RendererDrawBackgroundPages(cr Canvas, page Page, opts RenderOptions, depth i32) void
```

#### `RendererDrawCalloutLeaders`

```foundation
fn RendererDrawCalloutLeaders(cr Canvas, page Page) void
```

#### `RendererDrawCompartments`

```foundation
fn RendererDrawCompartments(cr Canvas, s Shape, text String, tc Rgba) void
```

#### `RendererDrawConnector`

```foundation
fn RendererDrawConnector(cr Canvas, c Connector, opts RenderOptions) void
```

#### `RendererDrawConnectorLabel`

```foundation
fn RendererDrawConnectorLabel(cr Canvas, c Connector) void
```

#### `RendererDrawDecorations`

```foundation
fn RendererDrawDecorations(cr Canvas, page Page, opts RenderOptions) void
```

#### `RendererDrawGroupText`

```foundation
fn RendererDrawGroupText(cr Canvas, g Group) void
```

#### `RendererDrawImage`

```foundation
fn RendererDrawImage(cr Canvas, img ImageShape, op f64) void
```

#### `RendererDrawItem`

```foundation
fn RendererDrawItem(cr Canvas, it Item, opts RenderOptions) void
```

#### `RendererDrawItems`

```foundation
fn RendererDrawItems(cr Canvas, items List<Item>, opts RenderOptions) void
```

#### `RendererDrawOrgPhoto`

```foundation
fn RendererDrawOrgPhoto(cr Canvas, s Shape) void
```

#### `RendererDrawOrgText`

```foundation
fn RendererDrawOrgText(cr Canvas, s Shape, text String, r Rect, tc Rgba) void
```

#### `RendererDrawPage`

```foundation
fn RendererDrawPage(cr Canvas, page Page, opts RenderOptions) void
```

#### `RendererDrawPageItems`

```foundation
fn RendererDrawPageItems(cr Canvas, page Page, opts RenderOptions) void
```

#### `RendererDrawPathArrows`

```foundation
fn RendererDrawPathArrows(cr Canvas, p PathData, st Style, op f64) void
```

#### `RendererDrawRaster`

```foundation
fn RendererDrawRaster(cr Canvas, r RasterItem, opacity f64, blend BlendMode) void
```

#### `RendererDrawShadow`

```foundation
fn RendererDrawShadow(cr Canvas, st Style, paths List<PathData>, closed bool) void
```

#### `RendererDrawShape`

```foundation
fn RendererDrawShape(cr Canvas, s Shape, opts RenderOptions) void
```

#### `RendererDrawShapeText`

```foundation
fn RendererDrawShapeText(cr Canvas, s Shape, geo Geometry) void
```

#### `RendererDrawTable`

```foundation
fn RendererDrawTable(cr Canvas, t TableShape, op f64) void
```

#### `RendererDrawThumbnail`

```foundation
fn RendererDrawThumbnail(cr Canvas, page Page, width f64, height f64, contentOnly bool) void
```

#### `RendererEndTangent`

```foundation
fn RendererEndTangent(p PathData, atStart bool, &tip Point, &dir Point) void
```

#### `RendererFillPattern`

```foundation
fn RendererFillPattern(st Style, box Rect) Ink
```

#### `RendererFontFor`

```foundation
fn RendererFontFor(st Style) FontSpec
```

#### `RendererItemLayout`

```foundation
fn RendererItemLayout(cr Canvas, it Item, st Style, text String, width f64, wrap bool) TextLayout
```

#### `RendererLayoutCache`

```foundation
fn RendererLayoutCache() Map<String, TextLayout>
```

#### `RendererLayoutCacheLimit`

```foundation
fn RendererLayoutCacheLimit() i32
```

#### `RendererMakeLayout`

```foundation
fn RendererMakeLayout(cr Canvas, st Style, text String, width f64, wrap bool) TextLayout
```

#### `RendererPhotoPath`

```foundation
fn RendererPhotoPath(it Item) Option<String>
```

#### `RendererPhotos`

```foundation
fn RendererPhotos() Map<String, Picture>
```

#### `RendererPixbufFor`

```foundation
fn RendererPixbufFor(img ImageShape) Picture
```

#### `RendererSetStroke`

```foundation
fn RendererSetStroke(cr Canvas, st Style, opacity f64) void
```

#### `RendererShadeColor`

```foundation
fn RendererShadeColor(st Style) String
```

#### `RendererShorten`

```foundation
fn RendererShorten(p PathData, startCut f64, endCut f64) PathData
```

#### `RendererSpeller`

```foundation
fn RendererSpeller() SpellFunc
```

#### `RendererTextMatrix`

```foundation
fn RendererTextMatrix(s Shape) Matrix
```

#### `RendererTextRectFor`

```foundation
fn RendererTextRectFor(s Shape, geo Geometry) Rect
```

#### `RendererUnderlineMisspelled`

```foundation
fn RendererUnderlineMisspelled(cr Canvas, layout TextLayout, text String, x f64, y f64) void
```

#### `RgbHex`

```foundation
fn RgbHex(s String) String
```

#### `RichRunsParse`

```foundation
fn RichRunsParse(markup String) List<TextRun>
```

#### `RoleOf`

/ Returns the value with a number, or the first one.

```foundation
fn RoleOf(value i32) Role
```

#### `RouteKindFromId`

```foundation
fn RouteKindFromId(s String) RouteKind
```

#### `RouteKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn RouteKindOf(value i32) RouteKind
```

#### `RouterAnchorOf`

```foundation
fn RouterAnchorOf(page Page, e Endpoint) Point
```

#### `RouterBendCost`

```foundation
fn RouterBendCost() f64
```

#### `RouterCollectObstacles`

```foundation
fn RouterCollectObstacles(page Page, c Connector, s End, d End) List<Rect>
```

#### `RouterDirIndex`

```foundation
fn RouterDirIndex(dx f64, dy f64) i32
```

#### `RouterElbow`

```foundation
fn RouterElbow(a Point, a1 Point, b1 Point, b Point, adir Point) List<Point>
```

#### `RouterElbowThrough`

```foundation
fn RouterElbowThrough(s End, d End, waypoints List<Point>) List<Point>
```

#### `RouterIndexOf`

```foundation
fn RouterIndexOf(arr List<f64>, v f64) i32
```

#### `RouterMargin`

```foundation
fn RouterMargin() f64
```

#### `RouterMaxObstacles`

```foundation
fn RouterMaxObstacles() i32
```

#### `RouterOrthogonal`

```foundation
fn RouterOrthogonal(s End, d End, obstacles List<Rect>) List<Point>
```

#### `RouterPerimeter`

```foundation
fn RouterPerimeter(s Shape, toward Point) Point
```

#### `RouterPerimeterRect`

```foundation
fn RouterPerimeterRect(b Rect, toward Point) Point
```

#### `RouterResolve`

```foundation
fn RouterResolve(page Page, e Endpoint, toward Point, kind RouteKind) End
```

#### `RouterRound2`

```foundation
fn RouterRound2(v f64) f64
```

#### `RouterRoute`

```foundation
fn RouterRoute(page Page, c Connector) void
```

#### `RouterRouteAll`

```foundation
fn RouterRouteAll(page Page) void
```

#### `RouterRouteAttached`

```foundation
fn RouterRouteAttached(page Page, ids List<String>) void
```

#### `RouterSegIntersect`

```foundation
fn RouterSegIntersect(a Point, b Point, c Point, d Point, &t f64, &u f64) bool
```

#### `RouterSideDir`

```foundation
fn RouterSideDir(b Rect, p Point) Point
```

#### `RouterSimplify`

```foundation
fn RouterSimplify(pts List<Point>) List<Point>
```

#### `RouterSmooth`

```foundation
fn RouterSmooth(pts List<Point>) PathData
```

#### `RouterStrictlyInside`

```foundation
fn RouterStrictlyInside(r Rect, p Point) bool
```

#### `RouterStub`

```foundation
fn RouterStub(e End) Point
```

#### `Schedule`

```foundation
fn Schedule() String
```

#### `SegKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn SegKindOf(value i32) SegKind
```

#### `SelectOpOf`

/ Returns the value with a number, or the first one.

```foundation
fn SelectOpOf(value i32) SelectOp
```

#### `SetCommentAuthorName`

```foundation
fn SetCommentAuthorName(fresh String) void
```

#### `SetFormatsSvgLoader`

```foundation
fn SetFormatsSvgLoader(fresh SvgLoader) void
```

#### `SetFormatsSvgWriter`

```foundation
fn SetFormatsSvgWriter(fresh SvgDocumentWriter) void
```

#### `SetRendererLayoutCache`

```foundation
fn SetRendererLayoutCache(fresh Map<String, TextLayout>) void
```

#### `SetRendererPhotos`

```foundation
fn SetRendererPhotos(fresh Map<String, Picture>) void
```

#### `SetRendererSpeller`

```foundation
fn SetRendererSpeller(fresh SpellFunc) void
```

#### `SetShapeLibraryCategoriesValue`

```foundation
fn SetShapeLibraryCategoriesValue(fresh List<LibCategory>) void
```

#### `SetShapeLibraryEntriesValue`

```foundation
fn SetShapeLibraryEntriesValue(fresh List<LibEntry>) void
```

#### `SetShapeLibraryIndex`

```foundation
fn SetShapeLibraryIndex(fresh Map<String, LibEntry>) void
```

#### `SetSheetEvalCache`

```foundation
fn SetSheetEvalCache(fresh Map<String, SheetNode>) void
```

#### `SetSheetEvalFailedMarker`

```foundation
fn SetSheetEvalFailedMarker(fresh SheetNode) void
```

#### `SetStencilsCategoriesValue`

```foundation
fn SetStencilsCategoriesValue(fresh List<LibCategory>) void
```

#### `SetStencilsCloudServices`

```foundation
fn SetStencilsCloudServices(fresh List<CloudService>) void
```

#### `SetStencilsCurrent`

```foundation
fn SetStencilsCurrent(fresh String) void
```

#### `SetStencilsDefs`

```foundation
fn SetStencilsDefs(fresh List<StencilDef>) void
```

#### `SetStencilsIndex`

```foundation
fn SetStencilsIndex(fresh Map<String, StencilDef>) void
```

#### `SetThemeAll`

```foundation
fn SetThemeAll(fresh List<Theme>) void
```

#### `SetUserStencilsDirOverride`

```foundation
fn SetUserStencilsDirOverride(fresh Option<String>) void
```

#### `SetUserStencilsList`

```foundation
fn SetUserStencilsList(fresh List<UserStencil>) void
```

#### `ShapeLibraryAllEntries`

```foundation
fn ShapeLibraryAllEntries() List<LibEntry>
```

#### `ShapeLibraryApplyDefaults`

```foundation
fn ShapeLibraryApplyDefaults(s Shape) void
```

#### `ShapeLibraryBuild`

```foundation
fn ShapeLibraryBuild(kind String, w f64, h f64, st Style) Geometry
```

#### `ShapeLibraryCategories`

```foundation
fn ShapeLibraryCategories() List<LibCategory>
```

#### `ShapeLibraryCategoriesValue`

```foundation
fn ShapeLibraryCategoriesValue() List<LibCategory>
```

#### `ShapeLibraryDefaultText`

```foundation
fn ShapeLibraryDefaultText(kind String) String
```

#### `ShapeLibraryDisplayName`

```foundation
fn ShapeLibraryDisplayName(kind String) String
```

#### `ShapeLibraryEntries`

```foundation
fn ShapeLibraryEntries() List<LibEntry>
```

#### `ShapeLibraryEntriesValue`

```foundation
fn ShapeLibraryEntriesValue() List<LibEntry>
```

#### `ShapeLibraryFind`

```foundation
fn ShapeLibraryFind(kind String) LibEntry
```

#### `ShapeLibraryIndex`

```foundation
fn ShapeLibraryIndex() Map<String, LibEntry>
```

#### `ShapeLibraryIsContainer`

```foundation
fn ShapeLibraryIsContainer(kind String) bool
```

#### `ShapeLibraryLine`

```foundation
fn ShapeLibraryLine(x1 f64, y1 f64, x2 f64, y2 f64) PathData
```

#### `ShapeLibraryPoly`

```foundation
fn ShapeLibraryPoly(w f64, h f64, xy List<f64>, closed bool) PathData
```

#### `ShapeLibraryPorts`

```foundation
fn ShapeLibraryPorts(kind String, w f64, h f64) List<Point>
```

#### `ShapeLibraryRegular`

```foundation
fn ShapeLibraryRegular(w f64, h f64, n i32, start f64) PathData
```

#### `ShapeLibraryStar`

```foundation
fn ShapeLibraryStar(w f64, h f64, n i32, inner f64) PathData
```

#### `ShapeLibraryTextBelow`

```foundation
fn ShapeLibraryTextBelow(kind String) bool
```

#### `ShapeLibraryUnit`

```foundation
fn ShapeLibraryUnit(d String, w f64, h f64) PathData
```

#### `ShapeOpsCombine`

```foundation
fn ShapeOpsCombine(shapes List<Shape>) PathData
```

#### `ShapeOpsEmptyArea`

```foundation
fn ShapeOpsEmptyArea(p PathData) bool
```

#### `ShapeOpsFragment`

```foundation
fn ShapeOpsFragment(shapes List<Shape>) List<PathData>
```

#### `ShapeOpsJoin`

```foundation
fn ShapeOpsJoin(shapes List<Shape>) PathData
```

#### `ShapeOpsOffset`

```foundation
fn ShapeOpsOffset(s Shape, d f64) PathData
```

#### `ShapeOpsOutlineOf`

```foundation
fn ShapeOpsOutlineOf(s Shape) PathData
```

#### `ShapeOpsTrim`

```foundation
fn ShapeOpsTrim(shapes List<Shape>) List<PathData>
```

#### `ShapeReportBuild`

```foundation
fn ShapeReportBuild(items List<Item>, withText bool, withType bool, fields List<String>, group String, totals bool) ShapeReport
```

#### `ShapeReportFmt`

```foundation
fn ShapeReportFmt(v f64) String
```

#### `ShapeReportNumber`

```foundation
fn ShapeReportNumber(s String, &v f64) bool
```

#### `ShapeSheetRead`

```foundation
fn ShapeSheetRead(node Node) ShapeSheet
```

#### `ShapeSheetReadCell`

```foundation
fn ShapeSheetReadCell(n Node) SheetCell
```

#### `ShapeSheetRecalcPage`

```foundation
fn ShapeSheetRecalcPage(page Page) void
```

#### `ShapeSheetWriteCell`

```foundation
fn ShapeSheetWriteCell(w XmlWriter, c SheetCell) void
```

#### `SheetEvalAddEllipse`

```foundation
fn SheetEvalAddEllipse(p PathData, x f64, y f64, a f64, b f64, c f64, d f64) void
```

#### `SheetEvalApproximate`

```foundation
fn SheetEvalApproximate(f String) bool
```

#### `SheetEvalArc3`

```foundation
fn SheetEvalArc3(p PathData, sx f64, sy f64, mx f64, my f64, ex f64, ey f64) void
```

#### `SheetEvalArg`

```foundation
fn SheetEvalArg(n SheetNode, i i32, ctx SheetContext) SheetValue
```

#### `SheetEvalBinary`

```foundation
fn SheetEvalBinary(op String, a SheetValue, b SheetValue) SheetValue
```

#### `SheetEvalCache`

```foundation
fn SheetEvalCache() Map<String, SheetNode>
```

#### `SheetEvalCall`

```foundation
fn SheetEvalCall(n SheetNode, ctx SheetContext) SheetValue
```

#### `SheetEvalCellNumber`

```foundation
fn SheetEvalCellNumber(ctx SheetContext, sec SheetSection, row SheetRow, name String, fallback f64) f64
```

#### `SheetEvalCloseIf`

```foundation
fn SheetEvalCloseIf(p PathData, cx f64, cy f64, sx f64, sy f64, started bool) void
```

#### `SheetEvalControlPoints`

```foundation
fn SheetEvalControlPoints(s Shape) List<Point>
```

#### `SheetEvalCore`

```foundation
fn SheetEvalCore(ctx SheetContext, name String) SheetValue
```

#### `SheetEvalEllArc`

```foundation
fn SheetEvalEllArc(p PathData, sx f64, sy f64, ax f64, ay f64, ex f64, ey f64, angle f64, ratio f64) void
```

#### `SheetEvalEnsureStart`

```foundation
fn SheetEvalEnsureStart(p PathData, &started bool, cx f64, cy f64, &sx f64, &sy f64) void
```

#### `SheetEvalEval`

```foundation
fn SheetEvalEval(n SheetNode, ctx SheetContext) SheetValue
```

#### `SheetEvalEvalCell`

```foundation
fn SheetEvalEvalCell(ctx SheetContext, cell SheetCell, key String) SheetValue
```

#### `SheetEvalEvaluate`

```foundation
fn SheetEvalEvaluate(formula String, ctx SheetContext) SheetValue
```

#### `SheetEvalFailedMarker`

```foundation
fn SheetEvalFailedMarker() SheetNode
```

#### `SheetEvalFormulaNumbers`

```foundation
fn SheetEvalFormulaNumbers(f Option<String>) List<f64>
```

#### `SheetEvalGeometry`

```foundation
fn SheetEvalGeometry(s SheetShape) Geometry
```

#### `SheetEvalGeometryParts`

```foundation
fn SheetEvalGeometryParts(ctx SheetContext, w f64, h f64, ppi f64) List<GeomPart>
```

#### `SheetEvalHslHex`

```foundation
fn SheetEvalHslHex(h f64, s f64, l f64) String
```

#### `SheetEvalIsSmartFormula`

```foundation
fn SheetEvalIsSmartFormula(f Option<String>) bool
```

#### `SheetEvalMoveControl`

```foundation
fn SheetEvalMoveControl(s Shape, index i32, pageX f64, pageY f64) void
```

#### `SheetEvalNarg`

```foundation
fn SheetEvalNarg(n SheetNode, i i32, ctx SheetContext, fallback f64) f64
```

#### `SheetEvalNeedsSheetShape`

```foundation
fn SheetEvalNeedsSheetShape(sheet ShapeSheet) bool
```

#### `SheetEvalNorm`

```foundation
fn SheetEvalNorm(a f64) f64
```

#### `SheetEvalNum`

```foundation
fn SheetEvalNum(v SheetValue, fallback f64) f64
```

#### `SheetEvalNumber`

```foundation
fn SheetEvalNumber(v f64) SheetValue
```

#### `SheetEvalPageCell`

```foundation
fn SheetEvalPageCell(ctx SheetContext, cell String) SheetValue
```

#### `SheetEvalParseColor`

```foundation
fn SheetEvalParseColor(v SheetValue, &c Rgba) bool
```

#### `SheetEvalParsed`

```foundation
fn SheetEvalParsed(formula String) SheetNode
```

#### `SheetEvalParses`

```foundation
fn SheetEvalParses(formula String) bool
```

#### `SheetEvalProportional`

```foundation
fn SheetEvalProportional(f Option<String>, dim String, v f64, size f64) Option<String>
```

#### `SheetEvalRawFormula`

```foundation
fn SheetEvalRawFormula(r SheetRow, name String) Option<String>
```

#### `SheetEvalRecalcItem`

```foundation
fn SheetEvalRecalcItem(it Item, page Page) void
```

#### `SheetEvalRecalcPage`

```foundation
fn SheetEvalRecalcPage(page Page) void
```

#### `SheetEvalResolve`

```foundation
fn SheetEvalResolve(ctx SheetContext, name String) SheetValue
```

#### `SheetEvalRowCell`

```foundation
fn SheetEvalRowCell(ctx SheetContext, sec SheetSection, row SheetRow, cell String) SheetValue
```

#### `SheetEvalSectionNumber`

```foundation
fn SheetEvalSectionNumber(ctx SheetContext, sec SheetSection, name String, fallback f64) f64
```

#### `SheetEvalSectionPath`

```foundation
fn SheetEvalSectionPath(ctx SheetContext, sec SheetSection, w f64, h f64) PathData
```

#### `SheetEvalSetIfPlain`

```foundation
fn SheetEvalSetIfPlain(sh ShapeSheet, name String, v f64) bool
```

#### `SheetEvalShapeOf`

```foundation
fn SheetEvalShapeOf(ctx SheetContext) Shape
```

#### `SheetEvalSplitIndex`

```foundation
fn SheetEvalSplitIndex(token String, &letters String, &number i32) bool
```

#### `SheetEvalWriteControl`

```foundation
fn SheetEvalWriteControl(r SheetRow, name String, v f64, dim String, size f64) void
```

#### `SheetFormulaParserIdentChar`

```foundation
fn SheetFormulaParserIdentChar(c u8) bool
```

#### `SheetFormulaParserParse`

```foundation
fn SheetFormulaParserParse(formula String) SheetNode
```

#### `SheetFormulaParserUnitFactor`

```foundation
fn SheetFormulaParserUnitFactor(u String, &ok bool) f64
```

#### `SheetNodeKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn SheetNodeKindOf(value i32) SheetNodeKind
```

#### `SheetValueFromCell`

```foundation
fn SheetValueFromCell(v String) SheetValue
```

#### `Slice`

```foundation
fn Slice(runs List<TextRun>, start i32, len i32) List<TextRun>
```

#### `Software`

```foundation
fn Software() String
```

#### `SplitLines`

```foundation
fn SplitLines(runs List<TextRun>) List<List<TextRun>>
```

#### `StencilImportFromSvgFiles`

```foundation
fn StencilImportFromSvgFiles(paths List<String>, name String) Result<UserStencil, Fault>
```

#### `StencilImportIsMxlibrary`

```foundation
fn StencilImportIsMxlibrary(data Octets) bool
```

#### `StencilImportJsonText`

```foundation
fn StencilImportJsonText(text String) Result<String, Fault>
```

#### `StencilImportLoad`

```foundation
fn StencilImportLoad(data Octets, path String) Result<UserStencil, Fault>
```

#### `StencilImportLoadMxlibrary`

```foundation
fn StencilImportLoadMxlibrary(text String) Result<UserStencil, Fault>
```

#### `StencilKitArc`

```foundation
fn StencilKitArc(cx f64, cy f64, rx f64, ry f64, a1 f64, a2 f64) String
```

#### `StencilKitArcTo`

```foundation
fn StencilKitArcTo(cx f64, cy f64, rx f64, ry f64, a1 f64, a2 f64) String
```

#### `StencilKitCircle`

```foundation
fn StencilKitCircle(cx f64, cy f64, r f64) String
```

#### `StencilKitDashedEllipse`

```foundation
fn StencilKitDashedEllipse(cx f64, cy f64, rx f64, ry f64, segments i32) String
```

#### `StencilKitDashedLine`

```foundation
fn StencilKitDashedLine(x1 f64, y1 f64, x2 f64, y2 f64, dash f64, gap f64) String
```

#### `StencilKitDashedRect`

```foundation
fn StencilKitDashedRect(x f64, y f64, w f64, h f64, dash f64, gap f64) String
```

#### `StencilKitEllipse`

```foundation
fn StencilKitEllipse(cx f64, cy f64, rx f64, ry f64) String
```

#### `StencilKitEllipseRev`

```foundation
fn StencilKitEllipseRev(cx f64, cy f64, rx f64, ry f64) String
```

#### `StencilKitEnvelopeBody`

```foundation
fn StencilKitEnvelopeBody(x f64, y f64, w f64, h f64) String
```

#### `StencilKitEnvelopeFlap`

```foundation
fn StencilKitEnvelopeFlap(x f64, y f64, w f64, h f64) String
```

#### `StencilKitLine`

```foundation
fn StencilKitLine(x1 f64, y1 f64, x2 f64, y2 f64) String
```

#### `StencilKitLines`

```foundation
fn StencilKitLines(segs List<f64>) String
```

#### `StencilKitN`

```foundation
fn StencilKitN(v f64) String
```

#### `StencilKitOrient`

```foundation
fn StencilKitOrient(xy List<f64>, mode i32, size f64) List<f64>
```

#### `StencilKitPointsRegular`

```foundation
fn StencilKitPointsRegular(count i32, cx f64, cy f64, rx f64, ry f64, startDeg f64) List<f64>
```

#### `StencilKitPoly`

```foundation
fn StencilKitPoly(xy List<f64>, closed bool) String
```

#### `StencilKitRect`

```foundation
fn StencilKitRect(x f64, y f64, w f64, h f64) String
```

#### `StencilKitRectRev`

```foundation
fn StencilKitRectRev(x f64, y f64, w f64, h f64) String
```

#### `StencilKitRegular`

```foundation
fn StencilKitRegular(count i32, cx f64, cy f64, rx f64, ry f64, startDeg f64) String
```

#### `StencilKitRing`

```foundation
fn StencilKitRing(cx f64, cy f64, ro f64, ri f64) String
```

#### `StencilKitRotate`

```foundation
fn StencilKitRotate(xy List<f64>, deg f64, cx f64, cy f64, scale f64) List<f64>
```

#### `StencilKitRrect`

```foundation
fn StencilKitRrect(x f64, y f64, w f64, h f64, r f64) String
```

#### `StencilKitStar`

```foundation
fn StencilKitStar(count i32, cx f64, cy f64, rx f64, ry f64, inner f64, startDeg f64) String
```

#### `StencilMasterFromItems`

```foundation
fn StencilMasterFromItems(name String, items List<Item>) StencilMaster
```

#### `StencilsAll`

```foundation
fn StencilsAll() List<StencilDef>
```

#### `StencilsBpmnActivities`

```foundation
fn StencilsBpmnActivities() void
```

#### `StencilsBpmnAddEvent`

```foundation
fn StencilsBpmnAddEvent(typeValue String, m String) void
```

#### `StencilsBpmnAddMarker`

```foundation
fn StencilsBpmnAddMarker(d StencilDef, m String, filled bool) void
```

#### `StencilsBpmnBoundary`

```foundation
fn StencilsBpmnBoundary() String
```

#### `StencilsBpmnBoundaryNi`

```foundation
fn StencilsBpmnBoundaryNi() String
```

#### `StencilsBpmnCatch`

```foundation
fn StencilsBpmnCatch() String
```

#### `StencilsBpmnChoreography`

```foundation
fn StencilsBpmnChoreography() void
```

#### `StencilsBpmnData`

```foundation
fn StencilsBpmnData() void
```

#### `StencilsBpmnDocPage`

```foundation
fn StencilsBpmnDocPage() String
```

#### `StencilsBpmnEnd`

```foundation
fn StencilsBpmnEnd() String
```

#### `StencilsBpmnEventName`

```foundation
fn StencilsBpmnEventName(typeValue String, m String) String
```

#### `StencilsBpmnEvents`

```foundation
fn StencilsBpmnEvents() void
```

#### `StencilsBpmnGateways`

```foundation
fn StencilsBpmnGateways() void
```

#### `StencilsBpmnGear`

```foundation
fn StencilsBpmnGear(cx f64, cy f64, r f64) String
```

#### `StencilsBpmnMarkerName`

```foundation
fn StencilsBpmnMarkerName(m String) String
```

#### `StencilsBpmnPools`

```foundation
fn StencilsBpmnPools() void
```

#### `StencilsBpmnRegister`

```foundation
fn StencilsBpmnRegister() void
```

#### `StencilsBpmnStart`

```foundation
fn StencilsBpmnStart() String
```

#### `StencilsBpmnStartNi`

```foundation
fn StencilsBpmnStartNi() String
```

#### `StencilsBpmnTask`

```foundation
fn StencilsBpmnTask(kind String, name String, keywords String) StencilDef
```

#### `StencilsBpmnThrow`

```foundation
fn StencilsBpmnThrow() String
```

#### `StencilsBusinessAvatar`

```foundation
fn StencilsBusinessAvatar(x f64, y f64, s f64) String
```

#### `StencilsBusinessCrossfunctional`

```foundation
fn StencilsBusinessCrossfunctional() void
```

#### `StencilsBusinessDfd`

```foundation
fn StencilsBusinessDfd() void
```

#### `StencilsBusinessEpc`

```foundation
fn StencilsBusinessEpc() void
```

#### `StencilsBusinessExtraChart`

```foundation
fn StencilsBusinessExtraChart(kind String, name String, kw String) StencilDef
```

#### `StencilsBusinessExtraColor`

```foundation
fn StencilsBusinessExtraColor(i i32) String
```

#### `StencilsBusinessExtraDiagram`

```foundation
fn StencilsBusinessExtraDiagram(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsBusinessExtraDiagramValue`

```foundation
fn StencilsBusinessExtraDiagramValue() String
```

#### `StencilsBusinessExtraDigits`

```foundation
fn StencilsBusinessExtraDigits(t String, x f64, y f64, h f64) String
```

#### `StencilsBusinessExtraField`

```foundation
fn StencilsBusinessExtraField(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsBusinessExtraFire`

```foundation
fn StencilsBusinessExtraFire(kind String, name String, kw String, glyph String) void
```

#### `StencilsBusinessExtraFlame`

```foundation
fn StencilsBusinessExtraFlame(x f64, y f64, s f64) String
```

#### `StencilsBusinessExtraMandatory`

```foundation
fn StencilsBusinessExtraMandatory(kind String, name String, kw String, glyph String) void
```

#### `StencilsBusinessExtraN`

```foundation
fn StencilsBusinessExtraN(v f64) String
```

#### `StencilsBusinessExtraPalette`

```foundation
fn StencilsBusinessExtraPalette() List<String>
```

#### `StencilsBusinessExtraPen`

```foundation
fn StencilsBusinessExtraPen() TechPen
```

#### `StencilsBusinessExtraPerson`

```foundation
fn StencilsBusinessExtraPerson(x f64, y f64, s f64) String
```

#### `StencilsBusinessExtraProhibition`

```foundation
fn StencilsBusinessExtraProhibition(kind String, name String, kw String, glyph String) void
```

#### `StencilsBusinessExtraRegister`

```foundation
fn StencilsBusinessExtraRegister() void
```

#### `StencilsBusinessExtraRegisterCharts`

```foundation
fn StencilsBusinessExtraRegisterCharts() void
```

#### `StencilsBusinessExtraRegisterDiagrams`

```foundation
fn StencilsBusinessExtraRegisterDiagrams() void
```

#### `StencilsBusinessExtraRegisterSafety`

```foundation
fn StencilsBusinessExtraRegisterSafety() void
```

#### `StencilsBusinessExtraRegisterSports`

```foundation
fn StencilsBusinessExtraRegisterSports() void
```

#### `StencilsBusinessExtraRegisterTraffic`

```foundation
fn StencilsBusinessExtraRegisterTraffic() void
```

#### `StencilsBusinessExtraRoundSign`

```foundation
fn StencilsBusinessExtraRoundSign(kind String, name String, kw String, glyph String, blue bool) void
```

#### `StencilsBusinessExtraSafe`

```foundation
fn StencilsBusinessExtraSafe(kind String, name String, kw String, glyph String) void
```

#### `StencilsBusinessExtraSign`

```foundation
fn StencilsBusinessExtraSign(kind String, name String, kw String) StencilDef
```

#### `StencilsBusinessExtraTraffic`

```foundation
fn StencilsBusinessExtraTraffic(kind String, name String, kw String) StencilDef
```

#### `StencilsBusinessExtraTrafficText`

```foundation
fn StencilsBusinessExtraTrafficText(kind String, name String, kw String) StencilDef
```

#### `StencilsBusinessExtraTriSign`

```foundation
fn StencilsBusinessExtraTriSign(kind String, name String, kw String, glyph String) void
```

#### `StencilsBusinessExtraWarning`

```foundation
fn StencilsBusinessExtraWarning(kind String, name String, kw String, glyph String) void
```

#### `StencilsBusinessExtraWedge`

```foundation
fn StencilsBusinessExtraWedge(cx f64, cy f64, ro f64, ri f64, a1 f64, a2 f64) String
```

#### `StencilsBusinessFactory`

```foundation
fn StencilsBusinessFactory() String
```

#### `StencilsBusinessFlowchart`

```foundation
fn StencilsBusinessFlowchart() void
```

#### `StencilsBusinessIdef0`

```foundation
fn StencilsBusinessIdef0() void
```

#### `StencilsBusinessN`

```foundation
fn StencilsBusinessN(v f64) String
```

#### `StencilsBusinessOrg`

```foundation
fn StencilsBusinessOrg() void
```

#### `StencilsBusinessOrgCard`

```foundation
fn StencilsBusinessOrgCard(kind String, name String, keywords String, textDefault String) StencilDef
```

#### `StencilsBusinessRegister`

```foundation
fn StencilsBusinessRegister() void
```

#### `StencilsBusinessShoulders`

```foundation
fn StencilsBusinessShoulders(x f64, y f64, s f64) String
```

#### `StencilsBusinessTqm`

```foundation
fn StencilsBusinessTqm() void
```

#### `StencilsBusinessValueStream`

```foundation
fn StencilsBusinessValueStream() void
```

#### `StencilsBusinessWorkflow`

```foundation
fn StencilsBusinessWorkflow() void
```

#### `StencilsCategories`

```foundation
fn StencilsCategories() List<LibCategory>
```

#### `StencilsCategoriesValue`

```foundation
fn StencilsCategoriesValue() List<LibCategory>
```

#### `StencilsCategory`

```foundation
fn StencilsCategory(id String, name String, icon String, group String) void
```

#### `StencilsCloudAdd`

```foundation
fn StencilsCloudAdd(key String, name String, keywords String, group String, glyph String) void
```

#### `StencilsCloudAws`

```foundation
fn StencilsCloudAws(s CloudService) void
```

#### `StencilsCloudAwsColor`

```foundation
fn StencilsCloudAwsColor(group String) String
```

#### `StencilsCloudAzure`

```foundation
fn StencilsCloudAzure(s CloudService) void
```

#### `StencilsCloudAzureColor`

```foundation
fn StencilsCloudAzureColor(group String) String
```

#### `StencilsCloudFillServices`

```foundation
fn StencilsCloudFillServices() void
```

#### `StencilsCloudGcp`

```foundation
fn StencilsCloudGcp(s CloudService) void
```

#### `StencilsCloudGcpColor`

```foundation
fn StencilsCloudGcpColor(group String) String
```

#### `StencilsCloudGroupShape`

```foundation
fn StencilsCloudGroupShape(kind String, name String, keywords String, glyph String, style String) void
```

#### `StencilsCloudGroups`

```foundation
fn StencilsCloudGroups(prefix String, suffix String, accent String, tint String) void
```

#### `StencilsCloudRegister`

```foundation
fn StencilsCloudRegister() void
```

#### `StencilsCloudServices`

```foundation
fn StencilsCloudServices() List<CloudService>
```

#### `StencilsCurrent`

```foundation
fn StencilsCurrent() String
```

#### `StencilsDatabaseChen`

```foundation
fn StencilsDatabaseChen() void
```

#### `StencilsDatabaseObjects`

```foundation
fn StencilsDatabaseObjects() void
```

#### `StencilsDatabaseRegister`

```foundation
fn StencilsDatabaseRegister() void
```

#### `StencilsDatabaseTable`

```foundation
fn StencilsDatabaseTable(kind String, name String, keywords String, rows i32, keys bool) StencilDef
```

#### `StencilsDatabaseTables`

```foundation
fn StencilsDatabaseTables() void
```

#### `StencilsDefs`

```foundation
fn StencilsDefs() List<StencilDef>
```

#### `StencilsElectricalAndBody`

```foundation
fn StencilsElectricalAndBody() String
```

#### `StencilsElectricalArrowsIn`

```foundation
fn StencilsElectricalArrowsIn(x f64, y f64) String
```

#### `StencilsElectricalArrowsOut`

```foundation
fn StencilsElectricalArrowsOut(x f64, y f64) String
```

#### `StencilsElectricalBlock`

```foundation
fn StencilsElectricalBlock(kind String, name String, kw String, label String, w f64, h f64, left i32, right i32) StencilDef
```

#### `StencilsElectricalCirclePart`

```foundation
fn StencilsElectricalCirclePart(kind String, name String, kw String, letter String) void
```

#### `StencilsElectricalDiodeAt`

```foundation
fn StencilsElectricalDiodeAt(x f64, y f64, dx f64, dy f64, s f64) String
```

#### `StencilsElectricalDip`

```foundation
fn StencilsElectricalDip(kind String, name String, pins i32) void
```

#### `StencilsElectricalFlipflop`

```foundation
fn StencilsElectricalFlipflop(kind String, name String, kw String, label String, inputs String) void
```

#### `StencilsElectricalGate`

```foundation
fn StencilsElectricalGate(kind String, name String, kw String, body String, outX f64, bubble bool, inputs i32) StencilDef
```

#### `StencilsElectricalHumps`

```foundation
fn StencilsElectricalHumps(x0 f64, y f64, count i32, r f64) String
```

#### `StencilsElectricalIec`

```foundation
fn StencilsElectricalIec(kind String, name String, kw String, label String, bubble bool, inputs i32) StencilDef
```

#### `StencilsElectricalInk`

```foundation
fn StencilsElectricalInk() String
```

#### `StencilsElectricalMosfet`

```foundation
fn StencilsElectricalMosfet(kind String, name String, kw String, n bool) void
```

#### `StencilsElectricalOpamp`

```foundation
fn StencilsElectricalOpamp(kind String, name String, kw String, extra String) void
```

#### `StencilsElectricalOrBody`

```foundation
fn StencilsElectricalOrBody(dx f64) String
```

#### `StencilsElectricalPart`

```foundation
fn StencilsElectricalPart(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsElectricalPen`

```foundation
fn StencilsElectricalPen() TechPen
```

#### `StencilsElectricalRegister`

```foundation
fn StencilsElectricalRegister() void
```

#### `StencilsElectricalRegisterBuilding`

```foundation
fn StencilsElectricalRegisterBuilding() void
```

#### `StencilsElectricalRegisterComponents`

```foundation
fn StencilsElectricalRegisterComponents() void
```

#### `StencilsElectricalRegisterLogic`

```foundation
fn StencilsElectricalRegisterLogic() void
```

#### `StencilsElectricalSource`

```foundation
fn StencilsElectricalSource(kind String, name String, kw String, glyph String) void
```

#### `StencilsElectricalSymbol`

```foundation
fn StencilsElectricalSymbol(kind String, name String, kw String, body String, label String) StencilDef
```

#### `StencilsElectricalTransistor`

```foundation
fn StencilsElectricalTransistor(kind String, name String, kw String, npn bool) void
```

#### `StencilsElectricalTwo`

```foundation
fn StencilsElectricalTwo(kind String, name String, kw String, body String) StencilDef
```

#### `StencilsElectricalTwoGap`

```foundation
fn StencilsElectricalTwoGap(kind String, name String, kw String, a f64, b f64, body String) StencilDef
```

#### `StencilsElectricalVhumps`

```foundation
fn StencilsElectricalVhumps(x f64, y0 f64, count i32, r f64, right bool) String
```

#### `StencilsEngineeringAndGate`

```foundation
fn StencilsEngineeringAndGate() String
```

#### `StencilsEngineeringBowtie`

```foundation
fn StencilsEngineeringBowtie(x f64, y f64, w f64, h f64) String
```

#### `StencilsEngineeringBubble`

```foundation
fn StencilsEngineeringBubble(kind String, name String, kw String, text String, mode i32) void
```

#### `StencilsEngineeringExtraActuator`

```foundation
fn StencilsEngineeringExtraActuator(act String, x f64, left bool) String
```

#### `StencilsEngineeringExtraArrowsIn`

```foundation
fn StencilsEngineeringExtraArrowsIn(x f64, y f64) String
```

#### `StencilsEngineeringExtraArrowsOut`

```foundation
fn StencilsEngineeringExtraArrowsOut(x f64, y f64) String
```

#### `StencilsEngineeringExtraCircled`

```foundation
fn StencilsEngineeringExtraCircled(kind String, name String, kw String, letter String, w f64) StencilDef
```

#### `StencilsEngineeringExtraContact`

```foundation
fn StencilsEngineeringExtraContact(kind String, name String, kw String, closed bool, actuator String) StencilDef
```

#### `StencilsEngineeringExtraDiode`

```foundation
fn StencilsEngineeringExtraDiode(kind String, name String, kw String, extra String) StencilDef
```

#### `StencilsEngineeringExtraInk`

```foundation
fn StencilsEngineeringExtraInk() String
```

#### `StencilsEngineeringExtraPart`

```foundation
fn StencilsEngineeringExtraPart() String
```

#### `StencilsEngineeringExtraPen`

```foundation
fn StencilsEngineeringExtraPen() TechPen
```

#### `StencilsEngineeringExtraPositionFlow`

```foundation
fn StencilsEngineeringExtraPositionFlow(pattern String, x f64) String
```

#### `StencilsEngineeringExtraRegister`

```foundation
fn StencilsEngineeringExtraRegister() void
```

#### `StencilsEngineeringExtraRegisterElectrical`

```foundation
fn StencilsEngineeringExtraRegisterElectrical() void
```

#### `StencilsEngineeringExtraRegisterFluidPower`

```foundation
fn StencilsEngineeringExtraRegisterFluidPower() void
```

#### `StencilsEngineeringExtraRegisterHvac`

```foundation
fn StencilsEngineeringExtraRegisterHvac() void
```

#### `StencilsEngineeringExtraRegisterLab`

```foundation
fn StencilsEngineeringExtraRegisterLab() void
```

#### `StencilsEngineeringExtraRegisterPlumbing`

```foundation
fn StencilsEngineeringExtraRegisterPlumbing() void
```

#### `StencilsEngineeringExtraSym`

```foundation
fn StencilsEngineeringExtraSym(kind String, name String, w f64, h f64, kw String, style String) StencilDef
```

#### `StencilsEngineeringExtraTri`

```foundation
fn StencilsEngineeringExtraTri(x f64, y f64, right bool) String
```

#### `StencilsEngineeringExtraTwo`

```foundation
fn StencilsEngineeringExtraTwo(kind String, name String, kw String, body String) StencilDef
```

#### `StencilsEngineeringExtraValve`

```foundation
fn StencilsEngineeringExtraValve(bodyId String, bodyName String, positions List<String>, portCount i32, left String, right String, actId String, actName String) void
```

#### `StencilsEngineeringFt`

```foundation
fn StencilsEngineeringFt(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsEngineeringFtGate`

```foundation
fn StencilsEngineeringFtGate(kind String, name String, kw String, body String) StencilDef
```

#### `StencilsEngineeringLines`

```foundation
fn StencilsEngineeringLines(x f64, y f64, w f64, step f64, count i32) String
```

#### `StencilsEngineeringMech`

```foundation
fn StencilsEngineeringMech(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsEngineeringOrGate`

```foundation
fn StencilsEngineeringOrGate() String
```

#### `StencilsEngineeringPen`

```foundation
fn StencilsEngineeringPen() TechPen
```

#### `StencilsEngineeringPid`

```foundation
fn StencilsEngineeringPid(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsEngineeringPidValue`

```foundation
fn StencilsEngineeringPidValue() String
```

#### `StencilsEngineeringRegister`

```foundation
fn StencilsEngineeringRegister() void
```

#### `StencilsEngineeringRegisterFaultTree`

```foundation
fn StencilsEngineeringRegisterFaultTree() void
```

#### `StencilsEngineeringRegisterMechanical`

```foundation
fn StencilsEngineeringRegisterMechanical() void
```

#### `StencilsEngineeringRegisterPid`

```foundation
fn StencilsEngineeringRegisterPid() void
```

#### `StencilsEngineeringRegisterWireframe`

```foundation
fn StencilsEngineeringRegisterWireframe() void
```

#### `StencilsEngineeringUi`

```foundation
fn StencilsEngineeringUi(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsEngineeringUiValue`

```foundation
fn StencilsEngineeringUiValue() String
```

#### `StencilsEngineeringValve`

```foundation
fn StencilsEngineeringValve(kind String, name String, kw String) StencilDef
```

#### `StencilsEnsure`

```foundation
fn StencilsEnsure() void
```

#### `StencilsFind`

```foundation
fn StencilsFind(kind String) StencilDef
```

#### `StencilsGeneralArrowVariants`

```foundation
fn StencilsGeneralArrowVariants(kind String, name String, keywords String, xy List<f64>, w f64, h f64, lbl List<f64>) void
```

#### `StencilsGeneralArrows`

```foundation
fn StencilsGeneralArrows() void
```

#### `StencilsGeneralBasic`

```foundation
fn StencilsGeneralBasic() void
```

#### `StencilsGeneralBrainstorm`

```foundation
fn StencilsGeneralBrainstorm() void
```

#### `StencilsGeneralCallouts`

```foundation
fn StencilsGeneralCallouts() void
```

#### `StencilsGeneralCircularArrow`

```foundation
fn StencilsGeneralCircularArrow() String
```

#### `StencilsGeneralCurvedArrow`

```foundation
fn StencilsGeneralCurvedArrow(mode i32) String
```

#### `StencilsGeneralExtraAtom`

```foundation
fn StencilsGeneralExtraAtom(kind String, name String, symbol String, color String) void
```

#### `StencilsGeneralExtraChem`

```foundation
fn StencilsGeneralExtraChem(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsGeneralExtraGeo`

```foundation
fn StencilsGeneralExtraGeo(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsGeneralExtraGlyph`

```foundation
fn StencilsGeneralExtraGlyph(id String, x f64, y f64, size f64) String
```

#### `StencilsGeneralExtraHexagon`

```foundation
fn StencilsGeneralExtraHexagon(cx f64, cy f64, r f64) String
```

#### `StencilsGeneralExtraKeys`

```foundation
fn StencilsGeneralExtraKeys() String
```

#### `StencilsGeneralExtraPen`

```foundation
fn StencilsGeneralExtraPen() TechPen
```

#### `StencilsGeneralExtraRegister`

```foundation
fn StencilsGeneralExtraRegister() void
```

#### `StencilsGeneralExtraRegisterAgile`

```foundation
fn StencilsGeneralExtraRegisterAgile() void
```

#### `StencilsGeneralExtraRegisterChemistry`

```foundation
fn StencilsGeneralExtraRegisterChemistry() void
```

#### `StencilsGeneralExtraRegisterIcons`

```foundation
fn StencilsGeneralExtraRegisterIcons() void
```

#### `StencilsGeneralExtraRegisterMath`

```foundation
fn StencilsGeneralExtraRegisterMath() void
```

#### `StencilsGeneralExtraRegisterMobile`

```foundation
fn StencilsGeneralExtraRegisterMobile() void
```

#### `StencilsGeneralExtraRegisterTelecom`

```foundation
fn StencilsGeneralExtraRegisterTelecom() void
```

#### `StencilsGeneralExtraTel`

```foundation
fn StencilsGeneralExtraTel(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsGeneralExtraUi`

```foundation
fn StencilsGeneralExtraUi(kind String, name String, w f64, h f64, kw String, style String) StencilDef
```

#### `StencilsGeneralInfographic`

```foundation
fn StencilsGeneralInfographic() void
```

#### `StencilsGeneralMindmap`

```foundation
fn StencilsGeneralMindmap() void
```

#### `StencilsGeneralN`

```foundation
fn StencilsGeneralN(v f64) String
```

#### `StencilsGeneralRegister`

```foundation
fn StencilsGeneralRegister() void
```

#### `StencilsIndex`

```foundation
fn StencilsIndex() Map<String, StencilDef>
```

#### `StencilsNetworkBoxDevice`

```foundation
fn StencilsNetworkBoxDevice(kind String, name String, w f64, h f64, kw String, glyph String) void
```

#### `StencilsNetworkDevice`

```foundation
fn StencilsNetworkDevice(kind String, name String, w f64, h f64, kw String) StencilDef
```

#### `StencilsNetworkLinkShape`

```foundation
fn StencilsNetworkLinkShape(kind String, name String, kw String, d String, defaults String) void
```

#### `StencilsNetworkOutlets`

```foundation
fn StencilsNetworkOutlets() String
```

#### `StencilsNetworkPen`

```foundation
fn StencilsNetworkPen() TechPen
```

#### `StencilsNetworkRackCabinet`

```foundation
fn StencilsNetworkRackCabinet(kind String, name String, units i32) void
```

#### `StencilsNetworkRackUnit`

```foundation
fn StencilsNetworkRackUnit(kind String, name String, units i32, kw String, style String) void
```

#### `StencilsNetworkRackW`

```foundation
fn StencilsNetworkRackW() f64
```

#### `StencilsNetworkRegister`

```foundation
fn StencilsNetworkRegister() void
```

#### `StencilsNetworkServer`

```foundation
fn StencilsNetworkServer(kind String, name String, kw String, glyph String) void
```

#### `StencilsNetworkUnit`

```foundation
fn StencilsNetworkUnit() f64
```

#### `StencilsPlansBed`

```foundation
fn StencilsPlansBed(kind String, name String, w f64) void
```

#### `StencilsPlansChair`

```foundation
fn StencilsPlansChair(x f64, y f64, s f64, rot f64) String
```

#### `StencilsPlansExtraChairAt`

```foundation
fn StencilsPlansExtraChairAt(x f64, y f64, s f64, rot f64) String
```

#### `StencilsPlansExtraFp`

```foundation
fn StencilsPlansExtraFp(kind String, name String, w f64, h f64, kw String, factor f64, style String) StencilDef
```

#### `StencilsPlansExtraFurniture`

```foundation
fn StencilsPlansExtraFurniture() String
```

#### `StencilsPlansExtraG`

```foundation
fn StencilsPlansExtraG(id String) String
```

#### `StencilsPlansExtraGarden`

```foundation
fn StencilsPlansExtraGarden(kind String, name String, w f64, h f64, kw String, style String) StencilDef
```

#### `StencilsPlansExtraGreen`

```foundation
fn StencilsPlansExtraGreen() String
```

#### `StencilsPlansExtraPen`

```foundation
fn StencilsPlansExtraPen() TechPen
```

#### `StencilsPlansExtraPlan`

```foundation
fn StencilsPlansExtraPlan() f64
```

#### `StencilsPlansExtraPoi`

```foundation
fn StencilsPlansExtraPoi(kind String, name String, kw String, glyph String, color String) StencilDef
```

#### `StencilsPlansExtraRectTable`

```foundation
fn StencilsPlansExtraRectTable(seats i32) void
```

#### `StencilsPlansExtraRegister`

```foundation
fn StencilsPlansExtraRegister() void
```

#### `StencilsPlansExtraRegisterFurniture`

```foundation
fn StencilsPlansExtraRegisterFurniture() void
```

#### `StencilsPlansExtraRegisterGarden`

```foundation
fn StencilsPlansExtraRegisterGarden() void
```

#### `StencilsPlansExtraRegisterPoi`

```foundation
fn StencilsPlansExtraRegisterPoi() void
```

#### `StencilsPlansExtraRoundTable`

```foundation
fn StencilsPlansExtraRoundTable(seats i32) void
```

#### `StencilsPlansExtraSite`

```foundation
fn StencilsPlansExtraSite() f64
```

#### `StencilsPlansFp`

```foundation
fn StencilsPlansFp(kind String, name String, w f64, h f64, kw String, factor f64, style String) StencilDef
```

#### `StencilsPlansFurniture`

```foundation
fn StencilsPlansFurniture() String
```

#### `StencilsPlansMapSign`

```foundation
fn StencilsPlansMapSign(kind String, name String, kw String, color String, glyphPath String, text String) StencilDef
```

#### `StencilsPlansPen`

```foundation
fn StencilsPlansPen() TechPen
```

#### `StencilsPlansPlan`

```foundation
fn StencilsPlansPlan() f64
```

#### `StencilsPlansRegister`

```foundation
fn StencilsPlansRegister() void
```

#### `StencilsPlansRegisterFloor`

```foundation
fn StencilsPlansRegisterFloor() void
```

#### `StencilsPlansRegisterMaps`

```foundation
fn StencilsPlansRegisterMaps() void
```

#### `StencilsPlansRegisterSite`

```foundation
fn StencilsPlansRegisterSite() void
```

#### `StencilsPlansRoad`

```foundation
fn StencilsPlansRoad(kind String, name String, kw String) StencilDef
```

#### `StencilsPlansSite`

```foundation
fn StencilsPlansSite() f64
```

#### `StencilsPlansTree`

```foundation
fn StencilsPlansTree(kind String, name String, kw String, body String) void
```

#### `StencilsPlansWall`

```foundation
fn StencilsPlansWall() String
```

#### `StencilsSchedulePert`

```foundation
fn StencilsSchedulePert() void
```

#### `StencilsScheduleRegister`

```foundation
fn StencilsScheduleRegister() void
```

#### `StencilsScheduleTicks`

```foundation
fn StencilsScheduleTicks(x0 f64, x1 f64, y0 f64, y1 f64, count i32) String
```

#### `StencilsScheduleTimeline`

```foundation
fn StencilsScheduleTimeline() void
```

#### `StencilsShape`

```foundation
fn StencilsShape(kind String, name String, w f64, h f64, keywords String) StencilDef
```

#### `StencilsUmlActivityDiagram`

```foundation
fn StencilsUmlActivityDiagram() void
```

#### `StencilsUmlClassDiagram`

```foundation
fn StencilsUmlClassDiagram() void
```

#### `StencilsUmlClassifier`

```foundation
fn StencilsUmlClassifier(kind String, name String, keywords String, textDefault String, three bool) StencilDef
```

#### `StencilsUmlComponentDiagram`

```foundation
fn StencilsUmlComponentDiagram() void
```

#### `StencilsUmlComponentIcon`

```foundation
fn StencilsUmlComponentIcon(x f64, y f64) String
```

#### `StencilsUmlCompositeDiagram`

```foundation
fn StencilsUmlCompositeDiagram() void
```

#### `StencilsUmlFragmentTab`

```foundation
fn StencilsUmlFragmentTab(w f64) String
```

#### `StencilsUmlLifelineIcon`

```foundation
fn StencilsUmlLifelineIcon(kind String, name String, keywords String) StencilDef
```

#### `StencilsUmlRegister`

```foundation
fn StencilsUmlRegister() void
```

#### `StencilsUmlSequenceDiagram`

```foundation
fn StencilsUmlSequenceDiagram() void
```

#### `StencilsUmlStateDiagram`

```foundation
fn StencilsUmlStateDiagram() void
```

#### `StencilsUmlStickFigure`

```foundation
fn StencilsUmlStickFigure(cx f64, top f64, h f64) String
```

#### `StencilsUmlUsecaseDiagram`

```foundation
fn StencilsUmlUsecaseDiagram() void
```

#### `StencilsUseCategory`

```foundation
fn StencilsUseCategory(id String) void
```

#### `StrokeEngineCoverage`

```foundation
fn StrokeEngineCoverage(d f64, radius f64, hardness f64, aliased bool) f64
```

#### `Style`

```foundation
fn Style() String
```

#### `StyleAdd`

```foundation
fn StyleAdd(b Writer, k String, v String) void
```

#### `StyleDeserialize`

```foundation
fn StyleDeserialize(text String) Style
```

#### `Svg`

```foundation
fn Svg() String
```

#### `SvgReaderAlphaHex`

```foundation
fn SvgReaderAlphaHex(color String, alpha f64) String
```

#### `SvgReaderAssignIds`

```foundation
fn SvgReaderAssignIds(items List<Item>, doc Document) void
```

#### `SvgReaderAxisAligned`

```foundation
fn SvgReaderAxisAligned(m Matrix) bool
```

#### `SvgReaderCleanFamily`

```foundation
fn SvgReaderCleanFamily(f String) String
```

#### `SvgReaderCoord`

```foundation
fn SvgReaderCoord(v Option<String>, fallback f64) f64
```

#### `SvgReaderCopySegs`

```foundation
fn SvgReaderCopySegs(segs List<TextSeg>) List<TextSeg>
```

#### `SvgReaderDashFrom`

```foundation
fn SvgReaderDashFrom(v Option<String>, width f64) DashKind
```

#### `SvgReaderImportItems`

```foundation
fn SvgReaderImportItems(text String, doc Document) Result<List<Item>, Fault>
```

#### `SvgReaderInherited`

```foundation
fn SvgReaderInherited() List<String>
```

#### `SvgReaderIsPercent`

```foundation
fn SvgReaderIsPercent(s Option<String>) bool
```

#### `SvgReaderLength`

```foundation
fn SvgReaderLength(s Option<String>, fallback f64) f64
```

#### `SvgReaderLoad`

```foundation
fn SvgReaderLoad(text String) Result<Document, Fault>
```

#### `SvgReaderNumbers`

```foundation
fn SvgReaderNumbers(s Option<String>) List<f64>
```

#### `SvgReaderParseDecls`

```foundation
fn SvgReaderParseDecls(s String) Map<String, String>
```

#### `SvgReaderParseFraction`

```foundation
fn SvgReaderParseFraction(v Option<String>, fallback f64) f64
```

#### `SvgReaderParseTransform`

```foundation
fn SvgReaderParseTransform(s Option<String>) Matrix
```

#### `SvgReaderPlaceBox`

```foundation
fn SvgReaderPlaceBox(s Shape, m Matrix, x f64, y f64, w f64, h f64) bool
```

#### `SvgReaderPresentation`

```foundation
fn SvgReaderPresentation() List<String>
```

#### `SvgReaderScaleOf`

```foundation
fn SvgReaderScaleOf(m Matrix) f64
```

#### `SvgReaderSimilarity`

```foundation
fn SvgReaderSimilarity(m Matrix) bool
```

#### `SvgReaderUrlId`

```foundation
fn SvgReaderUrlId(v String) Option<String>
```

#### `SvgWriterContentArea`

```foundation
fn SvgWriterContentArea(page Page, only List<Item>, margin f64) Rect
```

#### `SvgWriterMeasure`

```foundation
fn SvgWriterMeasure(st Style, text String, width f64, wrap bool, runs List<TextRun>) TextBlock
```

#### `SvgWriterPageArea`

```foundation
fn SvgWriterPageArea(page Page) Rect
```

#### `SvgWriterWritePage`

```foundation
fn SvgWriterWritePage(page Page, area Rect, background bool, only List<Item>, precision i32) String
```

#### `SwimlanesAddLane`

```foundation
fn SwimlanesAddLane(doc Document, pool Shape, index i32, title String) Shape
```

#### `SwimlanesAddPhase`

```foundation
fn SwimlanesAddPhase(doc Document, pool Shape, title String) Shape
```

#### `SwimlanesContents`

```foundation
fn SwimlanesContents(doc Document, container Shape) List<Item>
```

#### `SwimlanesFitPool`

```foundation
fn SwimlanesFitPool(page Page, pool Shape) void
```

#### `SwimlanesHeader`

```foundation
fn SwimlanesHeader() f64
```

#### `SwimlanesInsert`

```foundation
fn SwimlanesInsert(doc Document, x f64, y f64, verticalLayout bool, count i32, poolTitle String) Shape
```

#### `SwimlanesIsLane`

```foundation
fn SwimlanesIsLane(s Shape) bool
```

#### `SwimlanesIsPhase`

```foundation
fn SwimlanesIsPhase(s Shape) bool
```

#### `SwimlanesIsPool`

```foundation
fn SwimlanesIsPool(s Shape) bool
```

#### `SwimlanesLaneOffset`

```foundation
fn SwimlanesLaneOffset(page Page, pool Shape) f64
```

#### `SwimlanesLanes`

```foundation
fn SwimlanesLanes(page Page, pool Shape) List<Shape>
```

#### `SwimlanesMakeLane`

```foundation
fn SwimlanesMakeLane(doc Document, pool Shape, title String) Shape
```

#### `SwimlanesMoveLane`

```foundation
fn SwimlanesMoveLane(doc Document, lane Shape, delta i32) bool
```

#### `SwimlanesPhaseHeader`

```foundation
fn SwimlanesPhaseHeader() f64
```

#### `SwimlanesPhases`

```foundation
fn SwimlanesPhases(page Page, pool Shape) List<Shape>
```

#### `SwimlanesPoolFor`

```foundation
fn SwimlanesPoolFor(page Page, s Shape) Shape
```

#### `SwimlanesRemoveLane`

```foundation
fn SwimlanesRemoveLane(doc Document, lane Shape) void
```

#### `SwimlanesSetOrientation`

```foundation
fn SwimlanesSetOrientation(doc Document, pool Shape, toVertical bool) void
```

#### `SwimlanesVertical`

```foundation
fn SwimlanesVertical(pool Shape) bool
```

#### `Table`

```foundation
fn Table() String
```

#### `TechGlyphsDraw`

```foundation
fn TechGlyphsDraw(id String, x f64, y f64, s f64) String
```

#### `TechPenN`

```foundation
fn TechPenN(v f64) String
```

#### `TemplatesAdd`

```foundation
fn TemplatesAdd(d Document, kind String, x f64, y f64, text String, fill Option<String>, w f64, h f64) Shape
```

#### `TemplatesBpmn`

```foundation
fn TemplatesBpmn() Document
```

#### `TemplatesBuild`

```foundation
fn TemplatesBuild(id String) Document
```

#### `TemplatesCffVertical`

```foundation
fn TemplatesCffVertical() Document
```

#### `TemplatesCircuit`

```foundation
fn TemplatesCircuit() Document
```

#### `TemplatesCloud`

```foundation
fn TemplatesCloud(p String) Document
```

#### `TemplatesCloudPipeline`

```foundation
fn TemplatesCloudPipeline() Document
```

#### `TemplatesContain`

```foundation
fn TemplatesContain(d Document, box Shape, members List<Shape>) void
```

#### `TemplatesEr`

```foundation
fn TemplatesEr() Document
```

#### `TemplatesFaultTree`

```foundation
fn TemplatesFaultTree() Document
```

#### `TemplatesFinish`

```foundation
fn TemplatesFinish(d Document, title String) Document
```

#### `TemplatesFloorPlan`

```foundation
fn TemplatesFloorPlan() Document
```

#### `TemplatesFlowchart`

```foundation
fn TemplatesFlowchart() Document
```

#### `TemplatesGantt`

```foundation
fn TemplatesGantt() Document
```

#### `TemplatesLink`

```foundation
fn TemplatesLink(d Document, a Item, b Item, label String, route RouteKind, srcPort i32, dstPort i32) Connector
```

#### `TemplatesList`

```foundation
fn TemplatesList() List<TemplateInfo>
```

#### `TemplatesLogic`

```foundation
fn TemplatesLogic() Document
```

#### `TemplatesMindmap`

```foundation
fn TemplatesMindmap() Document
```

#### `TemplatesNetwork`

```foundation
fn TemplatesNetwork() Document
```

#### `TemplatesNetworkDetail`

```foundation
fn TemplatesNetworkDetail() Document
```

#### `TemplatesOrg`

```foundation
fn TemplatesOrg() Document
```

#### `TemplatesPid`

```foundation
fn TemplatesPid() Document
```

#### `TemplatesPut`

```foundation
fn TemplatesPut(d Document, kind String, x f64, y f64, text String) Shape
```

#### `TemplatesRack`

```foundation
fn TemplatesRack() Document
```

#### `TemplatesSequence`

```foundation
fn TemplatesSequence() Document
```

#### `TemplatesSwimlanes`

```foundation
fn TemplatesSwimlanes() Document
```

#### `TemplatesTable`

```foundation
fn TemplatesTable(d Document, x f64, y f64, title String, rows List<String>) TableShape
```

#### `TemplatesToBack`

```foundation
fn TemplatesToBack(d Document, s Shape) void
```

#### `TemplatesUml`

```foundation
fn TemplatesUml() Document
```

#### `TemplatesWireframe`

```foundation
fn TemplatesWireframe() Document
```

#### `TextHAlignFromId`

```foundation
fn TextHAlignFromId(s String) TextHAlign
```

#### `TextHAlignOf`

/ Returns the value with a number, or the first one.

```foundation
fn TextHAlignOf(value i32) TextHAlign
```

#### `TextVAlignFromId`

```foundation
fn TextVAlignFromId(s String) TextVAlign
```

#### `TextVAlignOf`

/ Returns the value with a number, or the first one.

```foundation
fn TextVAlignOf(value i32) TextVAlign
```

#### `ThemeAll`

```foundation
fn ThemeAll() List<Theme>
```

#### `ThemeApplyDocument`

```foundation
fn ThemeApplyDocument(doc Document) void
```

#### `ThemeBuiltin`

```foundation
fn ThemeBuiltin() List<Theme>
```

#### `ThemeFind`

```foundation
fn ThemeFind(id String, variant i32) Theme
```

#### `ThemeMake`

```foundation
fn ThemeMake(id String, name String, dark String, line String, accents List<String>, font String, effects i32) Theme
```

#### `ThemeShade`

```foundation
fn ThemeShade(c String, t f64) String
```

#### `ThemeStyleNewItem`

```foundation
fn ThemeStyleNewItem(doc Document, it Item) void
```

#### `ThemeVariantLabels`

```foundation
fn ThemeVariantLabels() List<String>
```

#### `ThreeWayMergeApplyTheirs`

```foundation
fn ThreeWayMergeApplyTheirs(op Page, tp Page, o Item, t Item, r SyncReport) void
```

#### `ThreeWayMergeFindPage`

```foundation
fn ThreeWayMergeFindPage(d Document, id String) Page
```

#### `ThreeWayMergeFindTop`

```foundation
fn ThreeWayMergeFindTop(p Page, id String) Item
```

#### `ThreeWayMergeLabelOf`

```foundation
fn ThreeWayMergeLabelOf(it Item) String
```

#### `ThreeWayMergeMerge`

```foundation
fn ThreeWayMergeMerge(baseDoc Document, ours Document, theirs Document, policy ConflictPolicy) SyncReport
```

#### `ThreeWayMergeMergePage`

```foundation
fn ThreeWayMergeMergePage(bp Page, op Page, tp Page, policy ConflictPolicy, r SyncReport) void
```

#### `ThreeWayMergePageSig`

```foundation
fn ThreeWayMergePageSig(p Page) String
```

#### `ThreeWayMergeSig`

```foundation
fn ThreeWayMergeSig(it Item) String
```

#### `ToHex`

```foundation
fn ToHex(c Rgba, withAlpha bool) String
```

#### `ToMarkup`

```foundation
fn ToMarkup(runs List<TextRun>) String
```

#### `UserStencilParse`

```foundation
fn UserStencilParse(text String) Result<UserStencil, Fault>
```

#### `UserStencilsCategories`

```foundation
fn UserStencilsCategories() List<LibCategory>
```

#### `UserStencilsCreate`

```foundation
fn UserStencilsCreate(name String) UserStencil
```

#### `UserStencilsDir`

```foundation
fn UserStencilsDir() String
```

#### `UserStencilsDirOverride`

```foundation
fn UserStencilsDirOverride() Option<String>
```

#### `UserStencilsEntries`

```foundation
fn UserStencilsEntries() List<LibEntry>
```

#### `UserStencilsFind`

```foundation
fn UserStencilsFind(id String) UserStencil
```

#### `UserStencilsFindEntry`

```foundation
fn UserStencilsFindEntry(kind String) LibEntry
```

#### `UserStencilsFindMaster`

```foundation
fn UserStencilsFindMaster(kind String) StencilMaster
```

#### `UserStencilsImportFile`

```foundation
fn UserStencilsImportFile(path String) Result<UserStencil, Fault>
```

#### `UserStencilsImportSvgFiles`

```foundation
fn UserStencilsImportSvgFiles(paths List<String>) Result<UserStencil, Fault>
```

#### `UserStencilsKindFor`

```foundation
fn UserStencilsKindFor(s UserStencil, m StencilMaster) String
```

#### `UserStencilsList`

```foundation
fn UserStencilsList() List<UserStencil>
```

#### `UserStencilsMyShapes`

```foundation
fn UserStencilsMyShapes() UserStencil
```

#### `UserStencilsMyShapesValue`

```foundation
fn UserStencilsMyShapesValue() String
```

#### `UserStencilsReload`

```foundation
fn UserStencilsReload() void
```

#### `UserStencilsRemove`

```foundation
fn UserStencilsRemove(s UserStencil) void
```

#### `UserStencilsSave`

```foundation
fn UserStencilsSave(s UserStencil) Result<bool, Fault>
```

#### `UserStencilsSplitKind`

```foundation
fn UserStencilsSplitKind(kind String, &stencilId String, &masterId String) bool
```

#### `UserStencilsStencils`

```foundation
fn UserStencilsStencils() List<UserStencil>
```

#### `UserStencilsUniqueId`

```foundation
fn UserStencilsUniqueId(baseName String) String
```

#### `ValidatorActiveSets`

```foundation
fn ValidatorActiveSets(doc Document) List<String>
```

#### `ValidatorBpmn`

```foundation
fn ValidatorBpmn(page Page, map Map<String, Flow>, list List<ValidationIssue>) void
```

#### `ValidatorConnectors`

```foundation
fn ValidatorConnectors(page Page, list List<ValidationIssue>, set String) void
```

#### `ValidatorDetect`

```foundation
fn ValidatorDetect(doc Document) List<String>
```

#### `ValidatorFlowOf`

```foundation
fn ValidatorFlowOf(map Map<String, Flow>, it Item) Flow
```

#### `ValidatorFlowchart`

```foundation
fn ValidatorFlowchart(page Page, map Map<String, Flow>, list List<ValidationIssue>) void
```

#### `ValidatorFlows`

```foundation
fn ValidatorFlows(page Page) Map<String, Flow>
```

#### `ValidatorIsMessageFlow`

```foundation
fn ValidatorIsMessageFlow(c Connector) bool
```

#### `ValidatorLabel`

```foundation
fn ValidatorLabel(s Shape) String
```

#### `ValidatorPoolOf`

```foundation
fn ValidatorPoolOf(page Page, s Shape) Shape
```

#### `ValidatorReversed`

```foundation
fn ValidatorReversed(c Connector) bool
```

#### `ValidatorRole`

```foundation
fn ValidatorRole(s Shape) Role
```

#### `ValidatorRuleSetLabel`

```foundation
fn ValidatorRuleSetLabel(id String) String
```

#### `ValidatorRuleSets`

```foundation
fn ValidatorRuleSets() List<String>
```

#### `ValidatorRun`

```foundation
fn ValidatorRun(doc Document, sets List<String>) List<ValidationIssue>
```

#### `ValidatorUml`

```foundation
fn ValidatorUml(page Page, map Map<String, Flow>, list List<ValidationIssue>) void
```

#### `VdxParserCell`

```foundation
fn VdxParserCell(n Node, name String) Option<String>
```

#### `VdxParserFormulaNumbers`

```foundation
fn VdxParserFormulaNumbers(f Option<String>) List<f64>
```

#### `VdxParserIdAttr`

```foundation
fn VdxParserIdAttr(n Node, name String) u32
```

#### `VdxParserNum`

```foundation
fn VdxParserNum(s Option<String>, fallback f64) f64
```

#### `VdxParserParse`

```foundation
fn VdxParserParse(text String) Result<VsdModel, Fault>
```

#### `VsdAnsi`

```foundation
fn VsdAnsi(bytes Octets) String
```

#### `VsdBuilderAddEllipse`

```foundation
fn VsdBuilderAddEllipse(p PathData, x f64, y f64, a f64, b f64, c f64, d f64) void
```

#### `VsdBuilderArc3`

```foundation
fn VsdBuilderArc3(p PathData, sx f64, sy f64, mx f64, my f64, ex f64, ey f64) void
```

#### `VsdBuilderCleanText`

```foundation
fn VsdBuilderCleanText(t Option<String>) String
```

#### `VsdBuilderCloseIf`

```foundation
fn VsdBuilderCloseIf(p PathData, cx f64, cy f64, sx f64, sy f64, started bool) void
```

#### `VsdBuilderDecompose`

```foundation
fn VsdBuilderDecompose(a Matrix, shape Shape) void
```

#### `VsdBuilderEllArc`

```foundation
fn VsdBuilderEllArc(p PathData, sx f64, sy f64, ax f64, ay f64, ex f64, ey f64, angle f64, ratio f64) void
```

#### `VsdBuilderEnsureStart`

```foundation
fn VsdBuilderEnsureStart(p PathData, &started bool, cx f64, cy f64, &sx f64, &sy f64) void
```

#### `VsdBuilderImageBytes`

```foundation
fn VsdBuilderImageBytes(data Octets, typeValue i32, formatValue i32) Octets
```

#### `VsdBuilderIsBox`

```foundation
fn VsdBuilderIsBox(p PathData, w f64, h f64) bool
```

#### `VsdBuilderKindForMaster`

```foundation
fn VsdBuilderKindForMaster(name String) Option<String>
```

#### `VsdBuilderMul`

```foundation
fn VsdBuilderMul(a Matrix, b Matrix) Matrix
```

#### `VsdBuilderNorm`

```foundation
fn VsdBuilderNorm(a f64) f64
```

#### `VsdBuilderNurbs`

```foundation
fn VsdBuilderNurbs(p PathData, sx f64, sy f64, ctrl List<f64>, knotsIn List<f64>, weightsIn List<f64>, degree i32, ex f64, ey f64) void
```

#### `VsdBuilderWithAlpha`

```foundation
fn VsdBuilderWithAlpha(c String, trans f64) String
```

#### `VsdIsXml`

```foundation
fn VsdIsXml(data Octets) bool
```

#### `VsdLoad`

```foundation
fn VsdLoad(data Octets) Result<Document, Fault>
```

#### `VsdLoadStencil`

```foundation
fn VsdLoadStencil(data Octets) Result<UserStencil, Fault>
```

#### `VsdNone`

```foundation
fn VsdNone() u32
```

#### `VsdParse`

```foundation
fn VsdParse(data Octets) Result<VsdModel, Fault>
```

#### `VsdParserHex`

```foundation
fn VsdParserHex(r u32, g u32, b u32) String
```

#### `VsdUtf16`

```foundation
fn VsdUtf16(bytes Octets) String
```

#### `VsdVersionOf`

```foundation
fn VsdVersionOf(data Octets) i32
```

#### `VsdxArrowFromVisio`

```foundation
fn VsdxArrowFromVisio(v i32) ArrowKind
```

#### `VsdxArrowToVisio`

```foundation
fn VsdxArrowToVisio(k ArrowKind) i32
```

#### `VsdxContentTypeFor`

```foundation
fn VsdxContentTypeFor(ext String) String
```

#### `VsdxDashFromVisio`

```foundation
fn VsdxDashFromVisio(v i32) DashKind
```

#### `VsdxDashToVisio`

```foundation
fn VsdxDashToVisio(d DashKind) i32
```

#### `VsdxLoad`

```foundation
fn VsdxLoad(data Octets) Result<Document, Fault>
```

#### `VsdxLoadStencil`

```foundation
fn VsdxLoadStencil(data Octets) Result<UserStencil, Fault>
```

#### `VsdxNs`

```foundation
fn VsdxNs() String
```

#### `VsdxNsR`

```foundation
fn VsdxNsR() String
```

#### `VsdxNsRel`

```foundation
fn VsdxNsRel() String
```

#### `VsdxNum`

```foundation
fn VsdxNum(v f64) String
```

#### `VsdxReaderCleanText`

```foundation
fn VsdxReaderCleanText(t Option<String>) String
```

#### `VsdxReaderCollectMasterIds`

```foundation
fn VsdxReaderCollectMasterIds(s VSheet, map Map<i32, i32>) void
```

#### `VsdxReaderColor`

```foundation
fn VsdxReaderColor(c VCell) Option<String>
```

#### `VsdxReaderCv`

```foundation
fn VsdxReaderCv(r VRow, n String, fallback f64) f64
```

#### `VsdxReaderDecompose`

```foundation
fn VsdxReaderDecompose(a Matrix, shape Shape) void
```

#### `VsdxReaderDirOf`

```foundation
fn VsdxReaderDirOf(path String) String
```

#### `VsdxReaderIsBox`

```foundation
fn VsdxReaderIsBox(p PathData, w f64, h f64) bool
```

#### `VsdxReaderIsNumber`

```foundation
fn VsdxReaderIsNumber(v Option<String>) bool
```

#### `VsdxReaderKindForCell`

```foundation
fn VsdxReaderKindForCell(name String) String
```

#### `VsdxReaderKindForMaster`

```foundation
fn VsdxReaderKindForMaster(name String) Option<String>
```

#### `VsdxReaderMerge`

```foundation
fn VsdxReaderMerge(local VSheet, master VSheet) VSheet
```

#### `VsdxReaderMul`

```foundation
fn VsdxReaderMul(a Matrix, b Matrix) Matrix
```

#### `VsdxReaderNv`

```foundation
fn VsdxReaderNv(c VCell, fallback f64) f64
```

#### `VsdxReaderReadCell`

```foundation
fn VsdxReaderReadCell(n Node) VCell
```

#### `VsdxReaderReadCps`

```foundation
fn VsdxReaderReadCps(n Node, s VSheet, ix i32) i32
```

#### `VsdxReaderReadEndpoint`

```foundation
fn VsdxReaderReadEndpoint(v String, e Endpoint) void
```

#### `VsdxReaderReadSection`

```foundation
fn VsdxReaderReadSection(n Node) VSection
```

#### `VsdxReaderReadSheet`

```foundation
fn VsdxReaderReadSheet(n Node) VSheet
```

#### `VsdxReaderRelsPath`

```foundation
fn VsdxReaderRelsPath(part String) String
```

#### `VsdxReaderResolve`

```foundation
fn VsdxReaderResolve(baseDir String, target String) String
```

#### `VsdxReaderStripGeometry`

```foundation
fn VsdxReaderStripGeometry(sh ShapeSheet) void
```

#### `VsdxReaderSv`

```foundation
fn VsdxReaderSv(c VCell) Option<String>
```

#### `VsdxReaderUnitId`

```foundation
fn VsdxReaderUnitId(u Option<String>) String
```

#### `VsdxReaderUnitInches`

```foundation
fn VsdxReaderUnitInches(u Option<String>) f64
```

#### `VsdxReaderWithAlpha`

```foundation
fn VsdxReaderWithAlpha(c String, trans f64) String
```

#### `VsdxSave`

```foundation
fn VsdxSave(doc Document) Result<Octets, Fault>
```

#### `VsdxSaveStencil`

```foundation
fn VsdxSaveStencil(stencil UserStencil) Result<Octets, Fault>
```

#### `VsdxWriterAltData`

```foundation
fn VsdxWriterAltData(w XmlWriter, it Item) void
```

#### `VsdxWriterCell`

```foundation
fn VsdxWriterCell(w XmlWriter, n String, v String, u Option<String>) void
```

#### `VsdxWriterCellF`

```foundation
fn VsdxWriterCellF(w XmlWriter, n String, v f64, f Option<String>, u Option<String>) void
```

#### `VsdxWriterCellNum`

```foundation
fn VsdxWriterCellNum(w XmlWriter, n String, v f64, u Option<String>) void
```

#### `VsdxWriterColorValue`

```foundation
fn VsdxWriterColorValue(c String, &trans f64) String
```

#### `VsdxWriterFracFormula`

```foundation
fn VsdxWriterFracFormula(dim String, frac f64) String
```

#### `VsdxWriterGeomRow`

```foundation
fn VsdxWriterGeomRow(w XmlWriter, t String, ix i32, x f64, y f64) void
```

#### `VsdxWriterGuidFor`

```foundation
fn VsdxWriterGuidFor(seed String) String
```

#### `VsdxWriterMasterKind`

```foundation
fn VsdxWriterMasterKind(it Item) bool
```

#### `VsdxWriterPagePpi`

```foundation
fn VsdxWriterPagePpi(p Page) f64
```

#### `VsdxWriterRel`

```foundation
fn VsdxWriterRel(id String, typeValue String, target String) String
```

#### `VsdxWriterRelMaster`

```foundation
fn VsdxWriterRelMaster(id String, master i32) String
```

#### `VsdxWriterRescaled`

```foundation
fn VsdxWriterRescaled(src ShapeSheet, targetPpi f64) ShapeSheet
```

#### `VsdxWriterRunFormats`

```foundation
fn VsdxWriterRunFormats(runs List<TextRun>) List<TextRun>
```

#### `VsdxWriterSameSignature`

```foundation
fn VsdxWriterSameSignature(a List<f64>, b List<f64>) bool
```

#### `VsdxWriterScaleCell`

```foundation
fn VsdxWriterScaleCell(r SheetRow, name String, k f64) void
```

#### `VsdxWriterSheetEmitted`

```foundation
fn VsdxWriterSheetEmitted(n String) bool
```

#### `VsdxWriterSignature`

```foundation
fn VsdxWriterSignature(parts List<GeomPart>, w f64, h f64) List<f64>
```

#### `VsdxWriterUnitCode`

```foundation
fn VsdxWriterUnitCode(u String) String
```

#### `VsdxWriterUserRow`

```foundation
fn VsdxWriterUserRow(w XmlWriter, n String, v String) void
```

#### `VsdxWriterWriteSheetCell`

```foundation
fn VsdxWriterWriteSheetCell(w XmlWriter, c SheetCell) void
```

#### `VsdxWriterWriteSheetSection`

```foundation
fn VsdxWriterWriteSheetSection(w XmlWriter, sec SheetSection) void
```

#### `Xlink`

```foundation
fn Xlink() String
```

#### `Xml`

```foundation
fn Xml() String
```

#### `XmlUtilParse`

```foundation
fn XmlUtilParse(text String) Result<Document, Fault>
```

#### `XmlUtilText`

```foundation
fn XmlUtilText(n Node) String
```

#### `XmlWriterEscape`

```foundation
fn XmlWriterEscape(s String, attributeValue bool) String
```

#### `ZeroDab`

```foundation
fn ZeroDab() Dab
```

#### `ZeroEnd`

```foundation
fn ZeroEnd() End
```

#### `ZeroPoint`

```foundation
fn ZeroPoint() Point
```

#### `ZeroRect`

```foundation
fn ZeroRect() Rect
```

#### `ZeroRgba`

```foundation
fn ZeroRgba() Rgba
```
