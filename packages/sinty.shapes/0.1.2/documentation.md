# Foundation API Reference

## Package `sinty.shapes`

### Types

#### `Arrangement`

```foundation
struct Arrangement
```

Implements: `Handle<Arrangement>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Arrangement
```

###### `Epsilon`

```foundation
fn Epsilon(self) f64
```

###### `EvenOdd`

```foundation
fn EvenOdd(self) List<bool>
```

###### `Faces`

```foundation
fn Faces(self) List<ArrangementFace>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Inputs`

```foundation
fn Inputs(self) List<List<CurveEdge>>
```

###### `IntersectAll`

```foundation
fn IntersectAll(self) void
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LeftSets`

```foundation
fn LeftSets(self) List<String>
```

###### `LineCuts`

```foundation
fn LineCuts(self, curve CurveEdge, line CurveEdge) void
```

###### `Membership`

```foundation
fn Membership(self, p Point) List<bool>
```

###### `Nudge`

```foundation
fn Nudge(self) f64
```

###### `OpenPieces`

```foundation
fn OpenPieces(self, source i32) List<PathData>
```

###### `Pair`

```foundation
fn Pair(self, left CurveEdge, right CurveEdge) void
```

###### `Pieces`

```foundation
fn Pieces(self) List<CurveEdge>
```

###### `Region`

```foundation
fn Region(self, predicate RegionPredicate) PathData
```

###### `RightSets`

```foundation
fn RightSets(self) List<String>
```

###### `Same`

```foundation
fn Same(self, other Arrangement) bool
```

###### `SetEpsilon`

```foundation
fn SetEpsilon(self, value f64) void
```

###### `SetEvenOdd`

```foundation
fn SetEvenOdd(self, value List<bool>) void
```

###### `SetInputs`

```foundation
fn SetInputs(self, value List<List<CurveEdge>>) void
```

###### `SetLeftSets`

```foundation
fn SetLeftSets(self, value List<String>) void
```

###### `SetNudge`

```foundation
fn SetNudge(self, value f64) void
```

###### `SetPieces`

```foundation
fn SetPieces(self, value List<CurveEdge>) void
```

###### `SetRightSets`

```foundation
fn SetRightSets(self, value List<String>) void
```

###### `SplitAndClassify`

```foundation
fn SplitAndClassify(self) void
```

###### `Trace`

```foundation
fn Trace(self, kept List<CurveEdge>) PathData
```

#### `ArrangementFace`

```foundation
struct ArrangementFace
```

Implements: `Handle<ArrangementFace>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ArrangementFace
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Inside`

```foundation
fn Inside(self) List<bool>
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Path`

```foundation
fn Path(self) PathData
```

###### `Same`

```foundation
fn Same(self, other ArrangementFace) bool
```

###### `Sample`

```foundation
fn Sample(self) Point
```

###### `SetInside`

```foundation
fn SetInside(self, value List<bool>) void
```

###### `SetPath`

```foundation
fn SetPath(self, value PathData) void
```

###### `SetSample`

```foundation
fn SetSample(self, value Point) void
```

###### `Signature`

```foundation
fn Signature(self) String
```

###### `Topmost`

```foundation
fn Topmost(self) i32
```

#### `Bezier`

```foundation
struct Bezier
```

Fields:

- `P0 Point`
- `P1 Point`
- `P2 Point`
- `P3 Point`

##### Methods

###### `AngleAt`

```foundation
fn AngleAt(self, t f64) f64
```

###### `At`

```foundation
fn At(self, t f64) Point
```

###### `Derivative`

```foundation
fn Derivative(self, t f64) Point
```

###### `Flatten`

```foundation
fn Flatten(self, tolerance f64) List<Point>
```

###### `Length`

```foundation
fn Length(self, tolerance f64) f64
```

###### `LengthTo`

```foundation
fn LengthTo(self, t f64, tolerance f64) f64
```

###### `NearestT`

```foundation
fn NearestT(self, px f64, py f64) f64
```

###### `Reversed`

```foundation
fn Reversed(self) Bezier
```

###### `Split`

```foundation
fn Split(self, t f64, &left Bezier, &right Bezier) void
```

###### `Sub`

```foundation
fn Sub(self, t0 f64, t1 f64) Bezier
```

###### `TAtLength`

```foundation
fn TAtLength(self, len f64) f64
```

#### `BitmapTrace`

```foundation
struct BitmapTrace
```

Implements: `Handle<BitmapTrace>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) BitmapTrace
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
fn Same(self, other BitmapTrace) bool
```

#### `CurveBoolean`

```foundation
struct CurveBoolean
```

Implements: `Handle<CurveBoolean>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) CurveBoolean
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
fn Same(self, other CurveBoolean) bool
```

#### `CurveEdge`

```foundation
struct CurveEdge
```

Implements: `Handle<CurveEdge>`.

##### Methods

###### `AddExtremum`

```foundation
fn AddExtremum(self, t f64) void
```

###### `At`

```foundation
fn At(self, t f64) Point
```

###### `Clone`

```foundation
fn Clone(self) CurveEdge
```

###### `Cut`

```foundation
fn Cut(self, t f64) void
```

###### `Cuts`

```foundation
fn Cuts(self) List<f64>
```

###### `End`

```foundation
fn End(self) Point
```

###### `Hull`

```foundation
fn Hull(self) Rect
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsCurve`

```foundation
fn IsCurve(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Length`

```foundation
fn Length(self) f64
```

###### `Monotone`

```foundation
fn Monotone(self) List<f64>
```

###### `Part`

```foundation
fn Part(self, a f64, b f64) CurveEdge
```

###### `Reversed`

```foundation
fn Reversed(self) CurveEdge
```

###### `Same`

```foundation
fn Same(self, other CurveEdge) bool
```

###### `Second`

```foundation
fn Second(self, t f64) Point
```

###### `Segment`

```foundation
fn Segment(self) PathSeg
```

###### `SetCuts`

```foundation
fn SetCuts(self, value List<f64>) void
```

###### `SetMonotone`

```foundation
fn SetMonotone(self, value List<f64>) void
```

###### `SetSegment`

```foundation
fn SetSegment(self, value PathSeg) void
```

###### `SetSource`

```foundation
fn SetSource(self, value i32) void
```

###### `SetStart`

```foundation
fn SetStart(self, value Point) void
```

###### `SetUsed`

```foundation
fn SetUsed(self, value bool) void
```

###### `Source`

```foundation
fn Source(self) i32
```

###### `Start`

```foundation
fn Start(self) Point
```

###### `Tangent`

```foundation
fn Tangent(self, t f64) Point
```

###### `Used`

```foundation
fn Used(self) bool
```

###### `Winding`

```foundation
fn Winding(self, p Point) i32
```

#### `CurveFit`

```foundation
struct CurveFit
```

Implements: `Handle<CurveFit>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) CurveFit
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
fn Same(self, other CurveFit) bool
```

#### `CurveOffset`

```foundation
struct CurveOffset
```

Implements: `Handle<CurveOffset>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) CurveOffset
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
fn Same(self, other CurveOffset) bool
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

#### `HalfEdge`

```foundation
struct HalfEdge
```

Implements: `Handle<HalfEdge>`.

##### Methods

###### `Angle`

```foundation
fn Angle(self) f64
```

###### `Clone`

```foundation
fn Clone(self) HalfEdge
```

###### `Component`

```foundation
fn Component(self) i32
```

###### `Curve`

```foundation
fn Curve(self) CurveEdge
```

###### `From`

```foundation
fn From(self) i32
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
fn Same(self, other HalfEdge) bool
```

###### `SetAngle`

```foundation
fn SetAngle(self, value f64) void
```

###### `SetComponent`

```foundation
fn SetComponent(self, value i32) void
```

###### `SetCurve`

```foundation
fn SetCurve(self, value CurveEdge) void
```

###### `SetFrom`

```foundation
fn SetFrom(self, value i32) void
```

###### `SetTo`

```foundation
fn SetTo(self, value i32) void
```

###### `SetTwin`

```foundation
fn SetTwin(self, value HalfEdge) void
```

###### `SetUsed`

```foundation
fn SetUsed(self, value bool) void
```

###### `To`

```foundation
fn To(self) i32
```

###### `Twin`

/ Returns the same piece walked the other way; the pair does not keep itself.

```foundation
fn Twin(self) HalfEdge
```

###### `Used`

```foundation
fn Used(self) bool
```

#### `Hits`

```foundation
struct Hits
```

Implements: `Handle<Hits>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Hits
```

###### `Descend`

```foundation
fn Descend(self, a CurveEdge, b CurveEdge, a0 f64, a1 f64, b0 f64, b1 f64, depth i32) void
```

###### `Epsilon`

```foundation
fn Epsilon(self) f64
```

###### `Find`

```foundation
fn Find(self) void
```

###### `First`

```foundation
fn First(self) CurveEdge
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
fn Same(self, other Hits) bool
```

###### `Second`

```foundation
fn Second(self) CurveEdge
```

###### `SetEpsilon`

```foundation
fn SetEpsilon(self, value f64) void
```

###### `SetFirst`

```foundation
fn SetFirst(self, value CurveEdge) void
```

###### `SetSecond`

```foundation
fn SetSecond(self, value CurveEdge) void
```

###### `SetVisited`

```foundation
fn SetVisited(self, value i32) void
```

###### `Visited`

```foundation
fn Visited(self) i32
```

#### `LiveCorners`

```foundation
struct LiveCorners
```

Implements: `Handle<LiveCorners>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) LiveCorners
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
fn Same(self, other LiveCorners) bool
```

#### `MapFunc`

```foundation
struct MapFunc
```

Implements: `Handle<MapFunc>`.

##### Methods

###### `Call`

```foundation
fn Call(self, p Point) Point
```

###### `Clone`

```foundation
fn Clone(self) MapFunc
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
fn Same(self, other MapFunc) bool
```

#### `Offset`

```foundation
struct Offset
```

Implements: `Handle<Offset>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Offset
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
fn Same(self, other Offset) bool
```

#### `OffsetEdge`

```foundation
struct OffsetEdge
```

Implements: `Handle<OffsetEdge>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) OffsetEdge
```

###### `EndCorner`

```foundation
fn EndCorner(self) CornerStyle
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Pts`

```foundation
fn Pts(self) List<Point>
```

###### `Same`

```foundation
fn Same(self, other OffsetEdge) bool
```

###### `SetEndCorner`

```foundation
fn SetEndCorner(self, value CornerStyle) void
```

###### `SetPts`

```foundation
fn SetPts(self, value List<Point>) void
```

###### `SetWidth`

```foundation
fn SetWidth(self, value f64) void
```

###### `Width`

```foundation
fn Width(self) f64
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

#### `PathHit`

```foundation
struct PathHit
```

Implements: `Handle<PathHit>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PathHit
```

###### `Distance`

```foundation
fn Distance(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Point`

```foundation
fn Point(self) Point
```

###### `Same`

```foundation
fn Same(self, other PathHit) bool
```

###### `Segment`

```foundation
fn Segment(self) i32
```

###### `SetDistance`

```foundation
fn SetDistance(self, value f64) void
```

###### `SetPoint`

```foundation
fn SetPoint(self, value Point) void
```

###### `SetSegment`

```foundation
fn SetSegment(self, value i32) void
```

###### `SetT`

```foundation
fn SetT(self, value f64) void
```

###### `T`

```foundation
fn T(self) f64
```

#### `PathOps`

```foundation
struct PathOps
```

Implements: `Handle<PathOps>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PathOps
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
fn Same(self, other PathOps) bool
```

#### `PathSample`

```foundation
struct PathSample
```

Fields:

- `Point Point`
- `Angle f64`
- `Distance f64`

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
fn Src(self) Text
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

#### `PathSimplify`

```foundation
struct PathSimplify
```

Implements: `Handle<PathSimplify>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PathSimplify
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
fn Same(self, other PathSimplify) bool
```

#### `PlanarFace`

```foundation
struct PlanarFace
```

Implements: `Handle<PlanarFace>`.

##### Methods

###### `Area`

```foundation
fn Area(self) f64
```

###### `Clone`

```foundation
fn Clone(self) PlanarFace
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Path`

```foundation
fn Path(self) PathData
```

###### `Same`

```foundation
fn Same(self, other PlanarFace) bool
```

###### `Sample`

```foundation
fn Sample(self) Point
```

###### `SetArea`

```foundation
fn SetArea(self, value f64) void
```

###### `SetPath`

```foundation
fn SetPath(self, value PathData) void
```

###### `SetSample`

```foundation
fn SetSample(self, value Point) void
```

#### `PlanarFaces`

```foundation
struct PlanarFaces
```

Implements: `Handle<PlanarFaces>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PlanarFaces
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
fn Same(self, other PlanarFaces) bool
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

#### `PolyOps`

```foundation
struct PolyOps
```

Implements: `Handle<PolyOps>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PolyOps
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
fn Same(self, other PolyOps) bool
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

#### `RegionPredicate`

```foundation
struct RegionPredicate
```

Implements: `Handle<RegionPredicate>`.

##### Methods

###### `Call`

```foundation
fn Call(self, inside List<bool>) bool
```

###### `Clone`

```foundation
fn Clone(self) RegionPredicate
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
fn Same(self, other RegionPredicate) bool
```

#### `ResponseCurve`

```foundation
struct ResponseCurve
```

Implements: `Handle<ResponseCurve>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ResponseCurve
```

###### `Copy`

```foundation
fn Copy(self) ResponseCurve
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
fn Map(self, v f64) f64
```

###### `Same`

```foundation
fn Same(self, other ResponseCurve) bool
```

###### `SetX1`

```foundation
fn SetX1(self, value f64) void
```

###### `SetX2`

```foundation
fn SetX2(self, value f64) void
```

###### `SetY1`

```foundation
fn SetY1(self, value f64) void
```

###### `SetY2`

```foundation
fn SetY2(self, value f64) void
```

###### `ToString`

```foundation
fn ToString(self) String
```

###### `X1`

```foundation
fn X1(self) f64
```

###### `X2`

```foundation
fn X2(self) f64
```

###### `Y1`

```foundation
fn Y1(self) f64
```

###### `Y2`

```foundation
fn Y2(self) f64
```

#### `Smoother`

```foundation
struct Smoother
```

Implements: `Handle<Smoother>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Smoother
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Push`

```foundation
fn Push(self, s StrokeSample) StrokeSample
```

###### `Same`

```foundation
fn Same(self, other Smoother) bool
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

#### `StrokeOutline`

```foundation
struct StrokeOutline
```

Implements: `Handle<StrokeOutline>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) StrokeOutline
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
fn Same(self, other StrokeOutline) bool
```

#### `StrokeSample`

```foundation
struct StrokeSample
```

Fields:

- `X f64`
- `Y f64`
- `Pressure f64`
- `TiltX f64`
- `TiltY f64`
- `Time f64`

##### Methods

###### `Tilt`

```foundation
fn Tilt(self) f64
```

#### `TraceLayer`

```foundation
struct TraceLayer
```

Implements: `Handle<TraceLayer>`.

##### Methods

###### `B`

```foundation
fn B(self) f64
```

###### `Clone`

```foundation
fn Clone(self) TraceLayer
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

###### `Path`

```foundation
fn Path(self) PathData
```

###### `Pixels`

```foundation
fn Pixels(self) i32
```

###### `R`

```foundation
fn R(self) f64
```

###### `Same`

```foundation
fn Same(self, other TraceLayer) bool
```

###### `SetB`

```foundation
fn SetB(self, value f64) void
```

###### `SetG`

```foundation
fn SetG(self, value f64) void
```

###### `SetPath`

```foundation
fn SetPath(self, value PathData) void
```

###### `SetPixels`

```foundation
fn SetPixels(self, value i32) void
```

###### `SetR`

```foundation
fn SetR(self, value f64) void
```

#### `TraceOptions`

```foundation
struct TraceOptions
```

Implements: `Handle<TraceOptions>`.

##### Methods

###### `Accuracy`

```foundation
fn Accuracy(self) f64
```

###### `Clone`

```foundation
fn Clone(self) TraceOptions
```

###### `Colors`

```foundation
fn Colors(self) i32
```

###### `Corner`

```foundation
fn Corner(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IgnoreWhite`

```foundation
fn IgnoreWhite(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Mode`

```foundation
fn Mode(self) String
```

###### `Noise`

```foundation
fn Noise(self) f64
```

###### `Same`

```foundation
fn Same(self, other TraceOptions) bool
```

###### `SetAccuracy`

```foundation
fn SetAccuracy(self, value f64) void
```

###### `SetColors`

```foundation
fn SetColors(self, value i32) void
```

###### `SetCorner`

```foundation
fn SetCorner(self, value f64) void
```

###### `SetIgnoreWhite`

```foundation
fn SetIgnoreWhite(self, value bool) void
```

###### `SetMode`

```foundation
fn SetMode(self, value String) void
```

###### `SetNoise`

```foundation
fn SetNoise(self, value f64) void
```

###### `SetStraight`

```foundation
fn SetStraight(self, value bool) void
```

###### `SetThreshold`

```foundation
fn SetThreshold(self, value i32) void
```

###### `Straight`

```foundation
fn Straight(self) bool
```

###### `Threshold`

```foundation
fn Threshold(self) i32
```

#### `Warp`

```foundation
struct Warp
```

Implements: `Handle<Warp>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Warp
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
fn Same(self, other Warp) bool
```

#### `WidthPoint`

```foundation
struct WidthPoint
```

Implements: `Handle<WidthPoint>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) WidthPoint
```

###### `Copy`

```foundation
fn Copy(self) WidthPoint
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Left`

```foundation
fn Left(self) f64
```

###### `Right`

```foundation
fn Right(self) f64
```

###### `Same`

```foundation
fn Same(self, other WidthPoint) bool
```

###### `SetLeft`

```foundation
fn SetLeft(self, value f64) void
```

###### `SetRight`

```foundation
fn SetRight(self, value f64) void
```

###### `SetT`

```foundation
fn SetT(self, value f64) void
```

###### `T`

```foundation
fn T(self) f64
```

### Enums

#### `BoolOp`

```foundation
enum BoolOp
```

Variants:

- `Union`
- `Subtract`
- `Intersect`
- `Exclude`

#### `CapKind`

```foundation
enum CapKind
```

Variants:

- `Butt`
- `Round`
- `Square`

#### `CornerKind`

```foundation
enum CornerKind
```

Variants:

- `Round`
- `Inverted`
- `Chamfer`

#### `CornerStyle`

```foundation
enum CornerStyle
```

Variants:

- `Intersect`
- `Square`
- `Bevel`
- `Round`

#### `JoinKind`

```foundation
enum JoinKind
```

Variants:

- `Miter`
- `Round`
- `Bevel`

#### `PathfinderOp`

```foundation
enum PathfinderOp
```

Variants:

- `Union`
- `Subtract`
- `Intersect`
- `Exclude`
- `Divide`
- `Trim`
- `Merge`
- `Crop`
- `Outline`
- `MinusBack`

#### `SegKind`

```foundation
enum SegKind
```

Variants:

- `Move`
- `Line`
- `Curve`
- `Close`

#### `StrokeAlign`

```foundation
enum StrokeAlign
```

Variants:

- `Center`
- `Inside`
- `Outside`

#### `WarpStyle`

```foundation
enum WarpStyle
```

Variants:

- `Arc`
- `ArcLower`
- `ArcUpper`
- `Arch`
- `Bulge`
- `ShellLower`
- `ShellUpper`
- `Flag`
- `Wave`
- `Fish`
- `Rise`
- `Fisheye`
- `Inflate`
- `Squeeze`
- `Twist`

### Functions

#### `ArrangementComponents`

```foundation
fn ArrangementComponents(path PathData) List<PathData>
```

#### `ArrangementDecode`

```foundation
fn ArrangementDecode(key String) List<bool>
```

#### `ArrangementEncode`

```foundation
fn ArrangementEncode(set List<bool>) String
```

#### `ArrangementInteriorPoint`

```foundation
fn ArrangementInteriorPoint(path PathData) Point
```

#### `ArrangementSame`

```foundation
fn ArrangementSame(a CurveEdge, b CurveEdge, eps f64) bool
```

#### `ArrangementSegIntersect`

```foundation
fn ArrangementSegIntersect(a Point, b Point, c Point, d Point, &ta f64, &tb f64) bool
```

#### `AtLength`

```foundation
fn AtLength(pts List<Point>, len f64, &angle f64) Point
```

#### `BezierLerp`

```foundation
fn BezierLerp(a Point, b Point, t f64) Point
```

#### `BitmapTraceAddEdge`

```foundation
fn BitmapTraceAddEdge(next Map<i32, List<i32>>, a i32, b i32, &count i32) void
```

#### `BitmapTraceCloseRing`

```foundation
fn BitmapTraceCloseRing(pts List<Point>) List<Point>
```

#### `BitmapTraceContours`

```foundation
fn BitmapTraceContours(mask List<bool>, width i32, height i32, opts TraceOptions) PathData
```

#### `BitmapTraceD2`

```foundation
fn BitmapTraceD2(s Doubles, i i32, c Doubles, j i32) f64
```

#### `BitmapTraceDirOf`

```foundation
fn BitmapTraceDirOf(a i32, b i32, vw i32) i32
```

#### `BitmapTraceQuantize`

```foundation
fn BitmapTraceQuantize(rgba Octets, width i32, height i32, stride i32, k i32, labels List<i32>) Doubles
```

#### `BitmapTraceSmoothLoop`

```foundation
fn BitmapTraceSmoothLoop(loop List<Point>, opts TraceOptions) PathData
```

#### `BitmapTraceTrace`

```foundation
fn BitmapTraceTrace(rgba Octets, width i32, height i32, stride i32, opts TraceOptions) List<TraceLayer>
```

#### `BoolOpOf`

/ Returns the value with a number, or the first one.

```foundation
fn BoolOpOf(value i32) BoolOp
```

#### `CapKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn CapKindOf(value i32) CapKind
```

#### `Cm`

```foundation
fn Cm(px f64) String
```

#### `CornerKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn CornerKindOf(value i32) CornerKind
```

#### `CornerStyleFromId`

```foundation
fn CornerStyleFromId(id Option<String>) CornerStyle
```

#### `CornerStyleOf`

/ Returns the value with a number, or the first one.

```foundation
fn CornerStyleOf(value i32) CornerStyle
```

#### `CurveBooleanApply`

```foundation
fn CurveBooleanApply(first PathData, second PathData, op BoolOp, firstEvenOdd bool, secondEvenOdd bool) PathData
```

#### `CurveBooleanCombine`

```foundation
fn CurveBooleanCombine(paths List<PathData>, op BoolOp) PathData
```

#### `CurveBooleanUniteAll`

```foundation
fn CurveBooleanUniteAll(paths List<PathData>) PathData
```

#### `CurveFitChordParams`

```foundation
fn CurveFitChordParams(pts List<Point>, first i32, last i32) Doubles
```

#### `CurveFitDot`

```foundation
fn CurveFitDot(a Point, b Point) f64
```

#### `CurveFitFit`

```foundation
fn CurveFitFit(pts List<Point>, error f64) List<Bezier>
```

#### `CurveFitFitCubic`

```foundation
fn CurveFitFitCubic(pts List<Point>, first i32, last i32, t1 Point, t2 Point, error f64, result List<Bezier>, depth i32) void
```

#### `CurveFitGenerate`

```foundation
fn CurveFitGenerate(pts List<Point>, first i32, last i32, u Doubles, t1 Point, t2 Point) Bezier
```

#### `CurveFitMaxError`

```foundation
fn CurveFitMaxError(pts List<Point>, first i32, last i32, bz Bezier, u Doubles, &split i32) f64
```

#### `CurveFitReparam`

```foundation
fn CurveFitReparam(pts List<Point>, first i32, last i32, u Doubles, bz Bezier) void
```

#### `CurveFitSub`

```foundation
fn CurveFitSub(a Point, b Point) Point
```

#### `CurveFitUnit`

```foundation
fn CurveFitUnit(v Point) Point
```

#### `CurveOffsetCap`

```foundation
fn CurveOffsetCap(path PathData, center Point, from Point, to Point, tangent Point, radius f64, kind CapKind) void
```

#### `CurveOffsetClean`

```foundation
fn CurveOffsetClean(path PathData) PathData
```

#### `CurveOffsetContourEdges`

```foundation
fn CurveOffsetContourEdges(contour PathData) List<CurveEdge>
```

#### `CurveOffsetDash`

```foundation
fn CurveOffsetDash(source PathData, pattern Doubles, phase f64) PathData
```

#### `CurveOffsetFit`

```foundation
fn CurveOffsetFit(path PathData, e CurveEdge, d f64, a f64, b f64, depth i32) void
```

#### `CurveOffsetJoin`

```foundation
fn CurveOffsetJoin(path PathData, prev CurveEdge, next CurveEdge, d f64, kind JoinKind, limit f64) void
```

#### `CurveOffsetNormalDerivative`

```foundation
fn CurveOffsetNormalDerivative(e CurveEdge, t f64, d f64) Point
```

#### `CurveOffsetNormalPoint`

```foundation
fn CurveOffsetNormalPoint(e CurveEdge, t f64, d f64) Point
```

#### `CurveOffsetOffset`

```foundation
fn CurveOffsetOffset(source PathData, amount f64, kind JoinKind, limit f64) PathData
```

#### `CurveOffsetProfileAt`

```foundation
fn CurveOffsetProfileAt(profile List<WidthPoint>, t f64, left bool) f64
```

#### `CurveOffsetSide`

```foundation
fn CurveOffsetSide(segs List<CurveEdge>, closed bool, d f64, kind JoinKind, limit f64) PathData
```

#### `CurveOffsetStroke`

```foundation
fn CurveOffsetStroke(source PathData, width f64, kind JoinKind, ends CapKind, limit f64, align StrokeAlign) PathData
```

#### `CurveOffsetSubPath`

```foundation
fn CurveOffsetSubPath(contour PathData, from f64, to f64) PathData
```

#### `CurveOffsetUnit`

```foundation
fn CurveOffsetUnit(p Point) Point
```

#### `CurveOffsetVariable`

```foundation
fn CurveOffsetVariable(source PathData, width f64, profile List<WidthPoint>, ends CapKind) PathData
```

#### `Inches`

```foundation
fn Inches(px f64) String
```

#### `JoinKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn JoinKindOf(value i32) JoinKind
```

#### `Length`

```foundation
fn Length(pts List<Point>, closed bool) f64
```

#### `LiveCornersApply`

```foundation
fn LiveCornersApply(source PathData, radii Map<i32, f64>, kinds Map<i32, i32>, uniform f64, uniformKind CornerKind) PathData
```

#### `MmPer`

```foundation
fn MmPer(unit String) f64
```

#### `NewArrangement`

```foundation
fn NewArrangement(paths List<PathData>, rules List<bool>, closeOpen bool) Arrangement
```

#### `NewArrangementFace`

```foundation
fn NewArrangementFace(path PathData, inside List<bool>, sample Point) ArrangementFace
```

#### `NewBezier`

```foundation
fn NewBezier(p0 Point, p1 Point, p2 Point, p3 Point) Bezier
```

#### `NewBezierLine`

```foundation
fn NewBezierLine(a Point, b Point) Bezier
```

#### `NewBitmapTrace`

```foundation
fn NewBitmapTrace() BitmapTrace
```

#### `NewCurveBoolean`

```foundation
fn NewCurveBoolean() CurveBoolean
```

#### `NewCurveEdge`

```foundation
fn NewCurveEdge(start Point, segment PathSeg) CurveEdge
```

#### `NewCurveFit`

```foundation
fn NewCurveFit() CurveFit
```

#### `NewCurveOffset`

```foundation
fn NewCurveOffset() CurveOffset
```

#### `NewEdge`

```foundation
fn NewEdge(a Point, b Point, fromA bool) Edge
```

#### `NewHalfEdge`

```foundation
fn NewHalfEdge() HalfEdge
```

#### `NewHits`

```foundation
fn NewHits(first CurveEdge, second CurveEdge, epsilon f64) Hits
```

#### `NewLiveCorners`

```foundation
fn NewLiveCorners() LiveCorners
```

#### `NewMapFunc`

```foundation
fn NewMapFunc($run fn(Point) Point) MapFunc
```

#### `NewOffset`

```foundation
fn NewOffset() Offset
```

#### `NewOffsetEdge`

```foundation
fn NewOffsetEdge(pts List<Point>, width f64) OffsetEdge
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

#### `NewPathHit`

```foundation
fn NewPathHit(segment i32, t f64, point Point, distance f64) PathHit
```

#### `NewPathOps`

```foundation
fn NewPathOps() PathOps
```

#### `NewPathScanner`

```foundation
fn NewPathScanner(s String) PathScanner
```

#### `NewPathSeg`

```foundation
fn NewPathSeg(kind SegKind, x f64, y f64) PathSeg
```

#### `NewPathSimplify`

```foundation
fn NewPathSimplify() PathSimplify
```

#### `NewPlanarFace`

```foundation
fn NewPlanarFace(path PathData, sample Point, area f64) PlanarFace
```

#### `NewPlanarFaces`

```foundation
fn NewPlanarFaces() PlanarFaces
```

#### `NewPoint`

```foundation
fn NewPoint(x f64, y f64) Point
```

#### `NewPolyOps`

```foundation
fn NewPolyOps() PolyOps
```

#### `NewPolygon`

```foundation
fn NewPolygon() Polygon
```

#### `NewRect`

```foundation
fn NewRect(x f64, y f64, w f64, h f64) Rect
```

#### `NewRectEmpty`

```foundation
fn NewRectEmpty() Rect
```

#### `NewRegionPredicate`

```foundation
fn NewRegionPredicate($run fn(List<bool>) bool) RegionPredicate
```

#### `NewResponseCurve`

```foundation
fn NewResponseCurve(x1 f64, y1 f64, x2 f64, y2 f64) ResponseCurve
```

#### `NewSmoother`

```foundation
fn NewSmoother(strength f64) Smoother
```

#### `NewStrokeOutline`

```foundation
fn NewStrokeOutline() StrokeOutline
```

#### `NewStrokeSample`

```foundation
fn NewStrokeSample(x f64, y f64, pressure f64, tiltX f64, tiltY f64, time f64) StrokeSample
```

#### `NewTraceLayer`

```foundation
fn NewTraceLayer(r f64, g f64, b f64) TraceLayer
```

#### `NewTraceOptions`

```foundation
fn NewTraceOptions() TraceOptions
```

#### `NewWarp`

```foundation
fn NewWarp() Warp
```

#### `NewWidthPoint`

```foundation
fn NewWidthPoint(t f64, left f64, right f64) WidthPoint
```

#### `NoArrangement`

```foundation
fn NoArrangement() Arrangement
```

#### `NoArrangementFace`

```foundation
fn NoArrangementFace() ArrangementFace
```

#### `NoBitmapTrace`

```foundation
fn NoBitmapTrace() BitmapTrace
```

#### `NoCurveBoolean`

```foundation
fn NoCurveBoolean() CurveBoolean
```

#### `NoCurveEdge`

```foundation
fn NoCurveEdge() CurveEdge
```

#### `NoCurveFit`

```foundation
fn NoCurveFit() CurveFit
```

#### `NoCurveOffset`

```foundation
fn NoCurveOffset() CurveOffset
```

#### `NoEdge`

```foundation
fn NoEdge() Edge
```

#### `NoHalfEdge`

```foundation
fn NoHalfEdge() HalfEdge
```

#### `NoHits`

```foundation
fn NoHits() Hits
```

#### `NoLiveCorners`

```foundation
fn NoLiveCorners() LiveCorners
```

#### `NoMapFunc`

```foundation
fn NoMapFunc() MapFunc
```

#### `NoOffset`

```foundation
fn NoOffset() Offset
```

#### `NoOffsetEdge`

```foundation
fn NoOffsetEdge() OffsetEdge
```

#### `NoPathBoolean`

```foundation
fn NoPathBoolean() PathBoolean
```

#### `NoPathData`

```foundation
fn NoPathData() PathData
```

#### `NoPathHit`

```foundation
fn NoPathHit() PathHit
```

#### `NoPathOps`

```foundation
fn NoPathOps() PathOps
```

#### `NoPathScanner`

```foundation
fn NoPathScanner() PathScanner
```

#### `NoPathSeg`

```foundation
fn NoPathSeg() PathSeg
```

#### `NoPathSimplify`

```foundation
fn NoPathSimplify() PathSimplify
```

#### `NoPlanarFace`

```foundation
fn NoPlanarFace() PlanarFace
```

#### `NoPlanarFaces`

```foundation
fn NoPlanarFaces() PlanarFaces
```

#### `NoPolyOps`

```foundation
fn NoPolyOps() PolyOps
```

#### `NoPolygon`

```foundation
fn NoPolygon() Polygon
```

#### `NoRegionPredicate`

```foundation
fn NoRegionPredicate() RegionPredicate
```

#### `NoResponseCurve`

```foundation
fn NoResponseCurve() ResponseCurve
```

#### `NoSmoother`

```foundation
fn NoSmoother() Smoother
```

#### `NoStrokeOutline`

```foundation
fn NoStrokeOutline() StrokeOutline
```

#### `NoTraceLayer`

```foundation
fn NoTraceLayer() TraceLayer
```

#### `NoTraceOptions`

```foundation
fn NoTraceOptions() TraceOptions
```

#### `NoWarp`

```foundation
fn NoWarp() Warp
```

#### `NoWidthPoint`

```foundation
fn NoWidthPoint() WidthPoint
```

#### `OffsetClosed`

```foundation
fn OffsetClosed(edges List<OffsetEdge>) List<Point>
```

#### `OffsetJoin`

```foundation
fn OffsetJoin(a0 Point, a1 Point, b0 Point, b1 Point, corner Point, wa f64, wb f64, style CornerStyle) List<Point>
```

#### `OffsetNormal`

```foundation
fn OffsetNormal(a Point, b Point, &nx f64, &ny f64) bool
```

#### `OffsetPolyline`

```foundation
fn OffsetPolyline(pts List<Point>, d f64) List<Point>
```

#### `ParseLength`

```foundation
fn ParseLength(s Option<String>, fallback f64) f64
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

#### `PathOpsAllClosed`

```foundation
fn PathOpsAllClosed(path PathData) bool
```

#### `PathOpsAnchors`

```foundation
fn PathOpsAnchors(path PathData) List<i32>
```

#### `PathOpsArc`

```foundation
fn PathOpsArc(path PathData, center Point, from Point, to Point, angle f64) void
```

#### `PathOpsCleanup`

```foundation
fn PathOpsCleanup(path PathData) PathData
```

#### `PathOpsContains`

```foundation
fn PathOpsContains(path PathData, p Point, evenOdd bool) bool
```

#### `PathOpsContourClosed`

```foundation
fn PathOpsContourClosed(contour PathData) bool
```

#### `PathOpsContours`

```foundation
fn PathOpsContours(path PathData) List<PathData>
```

#### `PathOpsEdges`

```foundation
fn PathOpsEdges(path PathData, includeOpenClosing bool) List<CurveEdge>
```

#### `PathOpsFromBeziers`

```foundation
fn PathOpsFromBeziers(curves List<Bezier>, closed bool) PathData
```

#### `PathOpsInsertPoint`

```foundation
fn PathOpsInsertPoint(path PathData, segment i32, t f64) PathData
```

#### `PathOpsJoin`

```foundation
fn PathOpsJoin(a PathData, b PathData, snap f64) PathData
```

#### `PathOpsLength`

```foundation
fn PathOpsLength(path PathData) f64
```

#### `PathOpsLineHits`

```foundation
fn PathOpsLineHits(path PathData, a Point, b Point) List<PathHit>
```

#### `PathOpsMapPoints`

```foundation
fn PathOpsMapPoints(source PathData, f MapFunc, tolerance f64) PathData
```

#### `PathOpsMix`

```foundation
fn PathOpsMix(a Point, b Point, t f64) Point
```

#### `PathOpsNearest`

```foundation
fn PathOpsNearest(path PathData, p Point, radius f64) PathHit
```

#### `PathOpsPointAt`

```foundation
fn PathOpsPointAt(path PathData, distance f64, &point Point, &angle f64) bool
```

#### `PathOpsPolygonPath`

```foundation
fn PathOpsPolygonPath(pts List<Point>, closed bool) PathData
```

#### `PathOpsPortion`

```foundation
fn PathOpsPortion(start Point, edge PathSeg, a f64, b f64) PathSeg
```

#### `PathOpsPrevNext`

```foundation
fn PathOpsPrevNext(path PathData, anchor i32, &incoming i32, &outgoing i32) void
```

#### `PathOpsRemoveAnchor`

```foundation
fn PathOpsRemoveAnchor(path PathData, index i32) PathData
```

#### `PathOpsReversed`

```foundation
fn PathOpsReversed(path PathData) PathData
```

#### `PathOpsSample`

```foundation
fn PathOpsSample(path PathData, step f64, includeClosing bool) List<PathSample>
```

#### `PathOpsSegPoint`

```foundation
fn PathOpsSegPoint(start Point, edge PathSeg, t f64) Point
```

#### `PathOpsSegTangent`

```foundation
fn PathOpsSegTangent(start Point, s PathSeg, t f64) Point
```

#### `PathOpsSide`

```foundation
fn PathOpsSide(p Point, a Point, b Point) f64
```

#### `PathOpsSignedArea`

```foundation
fn PathOpsSignedArea(path PathData) f64
```

#### `PathOpsSplit`

```foundation
fn PathOpsSplit(path PathData, cuts List<PathHit>, closeRegions bool) List<PathData>
```

#### `PathOpsTightBounds`

```foundation
fn PathOpsTightBounds(path PathData) Rect
```

#### `PathOpsWinding`

```foundation
fn PathOpsWinding(edges List<CurveEdge>, p Point) i32
```

#### `PathSimplifyAnchorCount`

```foundation
fn PathSimplifyAnchorCount(path PathData) i32
```

#### `PathSimplifySimplify`

```foundation
fn PathSimplifySimplify(source PathData, tolerance f64, cornerAngle f64, straight bool) PathData
```

#### `PathfinderOpOf`

/ Returns the value with a number, or the first one.

```foundation
fn PathfinderOpOf(value i32) PathfinderOp
```

#### `PlanarFacesCompute`

```foundation
fn PlanarFacesCompute(paths List<PathData>) List<PlanarFace>
```

#### `PlanarFacesFaceAt`

```foundation
fn PlanarFacesFaceAt(faces List<PlanarFace>, p Point) PlanarFace
```

#### `PlanarFacesVertex`

```foundation
fn PlanarFacesVertex(points List<Point>, p Point, snap f64) i32
```

#### `PolyOpsCatmull`

```foundation
fn PolyOpsCatmull(pts List<Point>, closed bool, tension f64) PathData
```

#### `PolyOpsRdp`

```foundation
fn PolyOpsRdp(pts List<Point>, a i32, b i32, tol f64, keep List<bool>) void
```

#### `PolyOpsSimplify`

```foundation
fn PolyOpsSimplify(pts List<Point>, tolerance f64) List<Point>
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

#### `Rdp`

```foundation
fn Rdp(pts List<Point>, a i32, b i32, tol f64, keep List<bool>) void
```

#### `RectFromPoints`

```foundation
fn RectFromPoints(x1 f64, y1 f64, x2 f64, y2 f64) Rect
```

#### `Resample`

```foundation
fn Resample(pts List<Point>, spacing f64) List<Point>
```

#### `ResponseCurveCubic`

```foundation
fn ResponseCurveCubic(a f64, b f64, c f64, d f64, t f64) f64
```

#### `ResponseCurveParse`

```foundation
fn ResponseCurveParse(s Option<String>) ResponseCurve
```

#### `Reversed`

```foundation
fn Reversed(pts List<Point>) List<Point>
```

#### `SegKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn SegKindOf(value i32) SegKind
```

#### `SegmentIntersection`

```foundation
fn SegmentIntersection(a Point, b Point, c Point, d Point, &hit Point, &t f64, &u f64) bool
```

#### `SignedArea`

```foundation
fn SignedArea(pts List<Point>) f64
```

#### `Simplify`

```foundation
fn Simplify(pts List<Point>, tolerance f64) List<Point>
```

#### `SmoothCatmullRom`

```foundation
fn SmoothCatmullRom(pts List<Point>, steps i32) List<Point>
```

#### `StrokeAlignOf`

/ Returns the value with a number, or the first one.

```foundation
fn StrokeAlignOf(value i32) StrokeAlign
```

#### `StrokeOutlineBuild`

```foundation
fn StrokeOutlineBuild(centers List<Point>, widths Doubles, roundCaps bool) List<Point>
```

#### `StrokeOutlineCap`

```foundation
fn StrokeOutlineCap(c Point, from Point, to Point, r f64) List<Point>
```

#### `StrokeOutlineToPath`

```foundation
fn StrokeOutlineToPath(outline List<Point>) PathData
```

#### `WarpHomography`

```foundation
fn WarpHomography(src List<Point>, dst List<Point>) Doubles
```

#### `WarpMesh`

```foundation
fn WarpMesh(grid List<Point>, rows i32, cols i32, box Rect, p Point) Point
```

#### `WarpPreset`

```foundation
fn WarpPreset(style WarpStyle, box Rect, p Point, bend f64, hdist f64, vdist f64, vertical bool) Point
```

#### `WarpProject`

```foundation
fn WarpProject(h Doubles, p Point) Point
```

#### `WarpPuckerBloat`

```foundation
fn WarpPuckerBloat(source PathData, amount f64) PathData
```

#### `WarpRoughen`

```foundation
fn WarpRoughen(source PathData, size f64, detail i32, smooth bool, seed u32) PathData
```

#### `WarpStyleFromId`

```foundation
fn WarpStyleFromId(id String) WarpStyle
```

#### `WarpStyleIds`

```foundation
fn WarpStyleIds() List<String>
```

#### `WarpStyleOf`

/ Returns the value with a number, or the first one.

```foundation
fn WarpStyleOf(value i32) WarpStyle
```

#### `WarpTwist`

```foundation
fn WarpTwist(source PathData, degrees f64) PathData
```

#### `WarpZigzag`

```foundation
fn WarpZigzag(source PathData, size f64, ridges i32, smooth bool) PathData
```

#### `ZeroBezier`

```foundation
fn ZeroBezier() Bezier
```

#### `ZeroPathSample`

```foundation
fn ZeroPathSample() PathSample
```

#### `ZeroPoint`

```foundation
fn ZeroPoint() Point
```

#### `ZeroRect`

```foundation
fn ZeroRect() Rect
```

#### `ZeroStrokeSample`

```foundation
fn ZeroStrokeSample() StrokeSample
```
