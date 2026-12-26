# Foundation API Reference

## Package `sinty.printing`

### Types

#### `CallbackSource`

```foundation
struct CallbackSource
```

Implements: `Handle<CallbackSource>`.

##### Methods

###### `Base`

/ Returns the source as any code that prints takes it.

```foundation
fn Base(self) PageSource
```

###### `Clone`

```foundation
fn Clone(self) CallbackSource
```

###### `Format`

```foundation
fn Format(self) PageFormat
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Paginate`

```foundation
fn Paginate(self, formatValue PageFormat) Result<i32, Fault>
```

###### `PaginateFunc`

```foundation
fn PaginateFunc(self) PaginateFunc
```

###### `RenderFunc`

```foundation
fn RenderFunc(self) RenderPageFunc
```

###### `RenderPage`

```foundation
fn RenderPage(self, cr Canvas, index i32) void
```

###### `Same`

```foundation
fn Same(self, other CallbackSource) bool
```

###### `SetFormat`

```foundation
fn SetFormat(self, value PageFormat) void
```

###### `SetPaginateFunc`

```foundation
fn SetPaginateFunc(self, value PaginateFunc) void
```

###### `SetRenderFunc`

```foundation
fn SetRenderFunc(self, value RenderPageFunc) void
```

#### `CupsBackend`

```foundation
struct CupsBackend
```

Implements: `Handle<CupsBackend>`.

##### Methods

###### `AddDiscovered`

```foundation
fn AddDiscovered(self, device DiscoveredPrinter, name String) Result<bool, Fault>
```

###### `AddPrinter`

```foundation
fn AddPrinter(self, name String, uri String, info String, location String, driver Option<String>) Result<bool, Fault>
```

###### `Admin`

```foundation
fn Admin(self, op IppOperation, name String) IppRequest
```

###### `Clone`

```foundation
fn Clone(self) CupsBackend
```

###### `Discover`

```foundation
fn Discover(self, cancellable Cancellable) Result<List<DiscoveredPrinter>, Fault>
```

###### `Features`

```foundation
fn Features(self) i32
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

###### `LegacyDrivers`

```foundation
fn LegacyDrivers(self) Result<List<LegacyDriver>, Fault>
```

###### `RemovePrinter`

```foundation
fn RemovePrinter(self, name String) Result<bool, Fault>
```

###### `Run`

```foundation
fn Run(self, req IppRequest) Result<bool, Fault>
```

###### `Same`

```foundation
fn Same(self, other CupsBackend) bool
```

###### `SetDefault`

```foundation
fn SetDefault(self, name String) Result<bool, Fault>
```

###### `SetDefaultOptions`

```foundation
fn SetDefaultOptions(self, name String, options JobOptions) Result<bool, Fault>
```

###### `SetInfo`

```foundation
fn SetInfo(self, name String, info String, location String) Result<bool, Fault>
```

###### `SetPaused`

```foundation
fn SetPaused(self, name String, paused bool) Result<bool, Fault>
```

###### `SetShared`

```foundation
fn SetShared(self, name String, shared bool) Result<bool, Fault>
```

#### `DiscoveredPrinter`

```foundation
struct DiscoveredPrinter
```

Implements: `Handle<DiscoveredPrinter>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DiscoveredPrinter
```

###### `Driverless`

```foundation
fn Driverless(self) bool
```

###### `IconName`

```foundation
fn IconName(self) String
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

###### `Location`

```foundation
fn Location(self) String
```

###### `MakeModel`

```foundation
fn MakeModel(self) String
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Same`

```foundation
fn Same(self, other DiscoveredPrinter) bool
```

###### `SetDriverless`

```foundation
fn SetDriverless(self, value bool) void
```

###### `SetKey`

```foundation
fn SetKey(self, value String) void
```

###### `SetLocation`

```foundation
fn SetLocation(self, value String) void
```

###### `SetMakeModel`

```foundation
fn SetMakeModel(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetSource`

```foundation
fn SetSource(self, value String) void
```

###### `SetUri`

```foundation
fn SetUri(self, value String) void
```

###### `Source`

```foundation
fn Source(self) String
```

###### `Uri`

```foundation
fn Uri(self) String
```

#### `ExtraOption`

```foundation
struct ExtraOption
```

Implements: `Handle<ExtraOption>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) ExtraOption
```

###### `DefaultValue`

```foundation
fn DefaultValue(self) String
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

###### `Name`

```foundation
fn Name(self) String
```

###### `Same`

```foundation
fn Same(self, other ExtraOption) bool
```

###### `SetDefaultValue`

```foundation
fn SetDefaultValue(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetTag`

```foundation
fn SetTag(self, value String) void
```

###### `SetValues`

```foundation
fn SetValues(self, value List<String>) void
```

###### `Tag`

```foundation
fn Tag(self) String
```

###### `Values`

```foundation
fn Values(self) List<String>
```

#### `ExtraOptions`

```foundation
struct ExtraOptions
```

Implements: `Handle<ExtraOptions>`.

##### Methods

###### `Add`

```foundation
fn Add(self, key String, kind ExtraKind, title String, subtitle Option<String>) ExtraSetting
```

###### `AddChoice`

```foundation
fn AddChoice(self, key String, title String, ids List<String>, labels List<String>, active String) ExtraSetting
```

###### `AddNote`

```foundation
fn AddNote(self, key String, title String, text String) ExtraSetting
```

###### `AddNumber`

```foundation
fn AddNumber(self, key String, title String, subtitle Option<String>, min f64, max f64, step f64, current f64, digits i32) ExtraSetting
```

###### `AddSwitch`

```foundation
fn AddSwitch(self, key String, title String, subtitle Option<String>, active bool) ExtraSetting
```

###### `Clone`

```foundation
fn Clone(self) ExtraOptions
```

###### `Description`

```foundation
fn Description(self) String
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `EmitChanged`

```foundation
fn EmitChanged(self, key String, reflow bool) void
```

###### `Find`

```foundation
fn Find(self, key String) ExtraSetting
```

###### `ForgetChanged`

```foundation
fn ForgetChanged(self, id u64) void
```

###### `GetBool`

```foundation
fn GetBool(self, key String) bool
```

###### `GetChoice`

```foundation
fn GetChoice(self, key String) String
```

###### `GetNumber`

```foundation
fn GetNumber(self, key String) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `IsVisible`

```foundation
fn IsVisible(self, key String) bool
```

###### `Items`

```foundation
fn Items(self) List<ExtraSetting>
```

###### `List`

```foundation
fn List(self) List<ExtraSetting>
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn(String, bool) void) u64
```

###### `Reset`

```foundation
fn Reset(self) void
```

###### `Restore`

```foundation
fn Restore(self, from Map<String, Variant>) void
```

###### `Same`

```foundation
fn Same(self, other ExtraOptions) bool
```

###### `SetBool`

```foundation
fn SetBool(self, key String, v bool) void
```

###### `SetChoice`

```foundation
fn SetChoice(self, key String, id String) void
```

###### `SetDescription`

```foundation
fn SetDescription(self, value String) void
```

###### `SetList`

```foundation
fn SetList(self, value List<ExtraSetting>) void
```

###### `SetNumber`

```foundation
fn SetNumber(self, key String, v f64) void
```

###### `SetTitle`

```foundation
fn SetTitle(self, value String) void
```

###### `SetValue`

```foundation
fn SetValue(self, key String, v Variant) bool
```

###### `ShowWhen`

```foundation
fn ShowWhen(self, key String, dependsKey String, valuesValue List<String>) void
```

###### `Store`

```foundation
fn Store(self, into Map<String, Variant>) void
```

###### `Title`

```foundation
fn Title(self) String
```

#### `ExtraSetting`

```foundation
struct ExtraSetting
```

Implements: `Handle<ExtraSetting>`.

##### Methods

###### `Accepts`

```foundation
fn Accepts(self, v Variant) bool
```

###### `ChoiceIds`

```foundation
fn ChoiceIds(self) List<String>
```

###### `ChoiceIndex`

```foundation
fn ChoiceIndex(self) i32
```

###### `ChoiceLabels`

```foundation
fn ChoiceLabels(self) List<String>
```

###### `Clone`

```foundation
fn Clone(self) ExtraSetting
```

###### `DefaultValue`

```foundation
fn DefaultValue(self) Variant
```

###### `DependsKey`

```foundation
fn DependsKey(self) String
```

###### `DependsValues`

```foundation
fn DependsValues(self) List<String>
```

###### `Digits`

```foundation
fn Digits(self) i32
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

###### `Kind`

```foundation
fn Kind(self) ExtraKind
```

###### `Max`

```foundation
fn Max(self) f64
```

###### `Min`

```foundation
fn Min(self) f64
```

###### `Reflow`

```foundation
fn Reflow(self) bool
```

###### `Same`

```foundation
fn Same(self, other ExtraSetting) bool
```

###### `SetChoiceIds`

```foundation
fn SetChoiceIds(self, value List<String>) void
```

###### `SetChoiceLabels`

```foundation
fn SetChoiceLabels(self, value List<String>) void
```

###### `SetDefaultValue`

```foundation
fn SetDefaultValue(self, value Variant) void
```

###### `SetDependsKey`

```foundation
fn SetDependsKey(self, value String) void
```

###### `SetDependsValues`

```foundation
fn SetDependsValues(self, value List<String>) void
```

###### `SetDigits`

```foundation
fn SetDigits(self, value i32) void
```

###### `SetKey`

```foundation
fn SetKey(self, value String) void
```

###### `SetKind`

```foundation
fn SetKind(self, value ExtraKind) void
```

###### `SetMax`

```foundation
fn SetMax(self, value f64) void
```

###### `SetMin`

```foundation
fn SetMin(self, value f64) void
```

###### `SetReflow`

```foundation
fn SetReflow(self, value bool) void
```

###### `SetStep`

```foundation
fn SetStep(self, value f64) void
```

###### `SetSubtitle`

```foundation
fn SetSubtitle(self, value String) void
```

###### `SetTitle`

```foundation
fn SetTitle(self, value String) void
```

###### `SetValue`

```foundation
fn SetValue(self, value Variant) void
```

###### `Step`

```foundation
fn Step(self) f64
```

###### `Subtitle`

```foundation
fn Subtitle(self) String
```

###### `Title`

```foundation
fn Title(self) String
```

###### `Value`

```foundation
fn Value(self) Variant
```

#### `InkBar`

```foundation
struct InkBar
```

Implements: `Handle<InkBar>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) InkBar
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Marker`

```foundation
fn Marker(self) Marker
```

###### `RoundedLarge`

```foundation
fn RoundedLarge(self) bool
```

###### `Same`

```foundation
fn Same(self, other InkBar) bool
```

###### `SetMarker`

```foundation
fn SetMarker(self, value Marker) void
```

###### `SetRoundedLarge`

```foundation
fn SetRoundedLarge(self, value bool) void
```

###### `Snapshot`

```foundation
fn Snapshot(self, snapshot Snapshot) void
```

#### `InkLevels`

```foundation
struct InkLevels
```

Implements: `Handle<InkLevels>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) InkLevels
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Large`

```foundation
fn Large(self) bool
```

###### `LargeRow`

```foundation
fn LargeRow(self, m Marker) WidgetRef
```

###### `Same`

```foundation
fn Same(self, other InkLevels) bool
```

###### `SetLarge`

```foundation
fn SetLarge(self, value bool) void
```

###### `SetMarkers`

```foundation
fn SetMarkers(self, markers List<Marker>) void
```

###### `SmallBar`

```foundation
fn SmallBar(self, m Marker) WidgetRef
```

#### `IppGroup`

```foundation
struct IppGroup
```

Implements: `Handle<IppGroup>`.

##### Methods

###### `Boolean`

```foundation
fn Boolean(self, key String, fallback bool) bool
```

###### `Clone`

```foundation
fn Clone(self) IppGroup
```

###### `Collections`

```foundation
fn Collections(self, key String) List<IppGroup>
```

###### `Dict`

```foundation
fn Dict(self) VariantDict
```

###### `Has`

```foundation
fn Has(self, key String) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Integer`

```foundation
fn Integer(self, key String, fallback i32) i32
```

###### `Ints`

```foundation
fn Ints(self, key String) List<i32>
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Keys`

```foundation
fn Keys(self) List<String>
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Raw`

```foundation
fn Raw(self, key String) Variant
```

###### `Same`

```foundation
fn Same(self, other IppGroup) bool
```

###### `SetDict`

```foundation
fn SetDict(self, value VariantDict) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetSource`

```foundation
fn SetSource(self, value Variant) void
```

###### `Source`

```foundation
fn Source(self) Variant
```

###### `Str`

```foundation
fn Str(self, key String) Option<String>
```

###### `Strs`

```foundation
fn Strs(self, key String) List<String>
```

###### `Time`

```foundation
fn Time(self, key String) i64
```

#### `IppRequest`

```foundation
struct IppRequest
```

Implements: `Handle<IppRequest>`.

##### Methods

###### `Add`

```foundation
fn Add(self, group String, tag String, name String, valueValue Variant) IppRequest
```

###### `Attrs`

```foundation
fn Attrs(self) VariantBuilder
```

###### `Clone`

```foundation
fn Clone(self) IppRequest
```

###### `DocumentPath`

```foundation
fn DocumentPath(self) Option<String>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `JobAttr`

```foundation
fn JobAttr(self, tag String, name String, valueValue Variant) IppRequest
```

###### `Operation`

```foundation
fn Operation(self) IppOperation
```

###### `OperationAttr`

```foundation
fn OperationAttr(self, tag String, name String, valueValue Variant) IppRequest
```

###### `PrinterAttr`

```foundation
fn PrinterAttr(self, tag String, name String, valueValue Variant) IppRequest
```

###### `PrinterUri`

```foundation
fn PrinterUri(self, valueValue String) IppRequest
```

###### `Requested`

```foundation
fn Requested(self, names List<String>) IppRequest
```

###### `Resource`

```foundation
fn Resource(self) String
```

###### `Same`

```foundation
fn Same(self, other IppRequest) bool
```

###### `Send`

/ Sends the request on a worker and pauses the running work until the answer is there.

```foundation
fn Send(self, cancellable Cancellable) Result<IppResponse, Fault>
```

###### `SendSync`

/ Sends the request and blocks until the answer is there.

```foundation
fn SendSync(self) Result<IppResponse, Fault>
```

###### `SetAttrs`

```foundation
fn SetAttrs(self, value VariantBuilder) void
```

###### `SetDocumentPath`

```foundation
fn SetDocumentPath(self, value Option<String>) void
```

###### `SetOperation`

```foundation
fn SetOperation(self, value IppOperation) void
```

###### `SetResource`

```foundation
fn SetResource(self, value String) void
```

###### `SetUri`

```foundation
fn SetUri(self, value Option<String>) void
```

###### `Uri`

```foundation
fn Uri(self) Option<String>
```

###### `User`

```foundation
fn User(self) IppRequest
```

#### `IppResponse`

```foundation
struct IppResponse
```

Implements: `Handle<IppResponse>`.

##### Methods

###### `Check`

```foundation
fn Check(self) Result<bool, Fault>
```

###### `Clone`

```foundation
fn Clone(self) IppResponse
```

###### `First`

```foundation
fn First(self, name String) IppGroup
```

###### `Groups`

```foundation
fn Groups(self) List<IppGroup>
```

###### `GroupsOf`

```foundation
fn GroupsOf(self, name String) List<IppGroup>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Message`

```foundation
fn Message(self) String
```

###### `Ok`

```foundation
fn Ok(self) bool
```

###### `Same`

```foundation
fn Same(self, other IppResponse) bool
```

###### `SetGroups`

```foundation
fn SetGroups(self, value List<IppGroup>) void
```

###### `SetMessage`

```foundation
fn SetMessage(self, value String) void
```

###### `SetStatus`

```foundation
fn SetStatus(self, value i32) void
```

###### `Status`

```foundation
fn Status(self) i32
```

#### `JobInfo`

```foundation
struct JobInfo
```

Implements: `Handle<JobInfo>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) JobInfo
```

###### `Completed`

```foundation
fn Completed(self) i64
```

###### `Created`

```foundation
fn Created(self) i64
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

###### `PagesDone`

```foundation
fn PagesDone(self) i32
```

###### `PagesTotal`

```foundation
fn PagesTotal(self) i32
```

###### `Printer`

```foundation
fn Printer(self) String
```

###### `Reasons`

```foundation
fn Reasons(self) List<String>
```

###### `Same`

```foundation
fn Same(self, other JobInfo) bool
```

###### `SetCompleted`

```foundation
fn SetCompleted(self, value i64) void
```

###### `SetCreated`

```foundation
fn SetCreated(self, value i64) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value i32) void
```

###### `SetPagesDone`

```foundation
fn SetPagesDone(self, value i32) void
```

###### `SetPagesTotal`

```foundation
fn SetPagesTotal(self, value i32) void
```

###### `SetPrinter`

```foundation
fn SetPrinter(self, value String) void
```

###### `SetReasons`

```foundation
fn SetReasons(self, value List<String>) void
```

###### `SetSizeKb`

```foundation
fn SetSizeKb(self, value i32) void
```

###### `SetState`

```foundation
fn SetState(self, value JobState) void
```

###### `SetStateMessage`

```foundation
fn SetStateMessage(self, value String) void
```

###### `SetTitle`

```foundation
fn SetTitle(self, value String) void
```

###### `SetUser`

```foundation
fn SetUser(self, value String) void
```

###### `SizeKb`

```foundation
fn SizeKb(self) i32
```

###### `State`

```foundation
fn State(self) JobState
```

###### `StateMessage`

```foundation
fn StateMessage(self) String
```

###### `Title`

```foundation
fn Title(self) String
```

###### `User`

```foundation
fn User(self) String
```

#### `JobOptions`

```foundation
struct JobOptions
```

Implements: `Handle<JobOptions>`.

##### Methods

###### `AddJobAttributes`

```foundation
fn AddJobAttributes(self, req IppRequest, caps PrinterCapabilities) IppRequest
```

###### `AppOptions`

```foundation
fn AppOptions(self) Map<String, Variant>
```

###### `Apply`

```foundation
fn Apply(self, dict Variant) void
```

###### `ApplyDefaults`

```foundation
fn ApplyDefaults(self, caps PrinterCapabilities) void
```

###### `Booklet`

```foundation
fn Booklet(self) bool
```

###### `Borders`

```foundation
fn Borders(self) bool
```

###### `Clone`

```foundation
fn Clone(self) JobOptions
```

###### `Collate`

```foundation
fn Collate(self) bool
```

###### `Copies`

```foundation
fn Copies(self) i32
```

###### `Copy`

```foundation
fn Copy(self) JobOptions
```

###### `Duplex`

```foundation
fn Duplex(self) Duplex
```

###### `Duplexed`

```foundation
fn Duplexed(self) bool
```

###### `Extras`

```foundation
fn Extras(self) Map<String, String>
```

###### `Footer`

```foundation
fn Footer(self) String
```

###### `FromGtkSettings`

/ Takes over what the settings of a print portal request say.

```foundation
fn FromGtkSettings(self, s PrintSettings) void
```

###### `Geometry`

```foundation
fn Geometry(self, &widthPt f64, &heightPt f64) void
```

###### `Grayscale`

```foundation
fn Grayscale(self) bool
```

###### `Header`

```foundation
fn Header(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Landscape`

```foundation
fn Landscape(self) bool
```

###### `MarginBottom`

```foundation
fn MarginBottom(self) f64
```

###### `MarginLeft`

```foundation
fn MarginLeft(self) f64
```

###### `MarginRight`

```foundation
fn MarginRight(self) f64
```

###### `MarginTop`

```foundation
fn MarginTop(self) f64
```

###### `Margins`

```foundation
fn Margins(self) MarginsMode
```

###### `MarginsPt`

```foundation
fn MarginsPt(self, caps PrinterCapabilities, &top f64, &bottom f64, &left f64, &right f64) void
```

###### `Media`

```foundation
fn Media(self) String
```

###### `MediaSource`

```foundation
fn MediaSource(self) String
```

###### `MediaType`

```foundation
fn MediaType(self) String
```

###### `NupOrder`

```foundation
fn NupOrder(self) NupOrder
```

###### `NupOrderToGtk`

```foundation
fn NupOrderToGtk(self) NumberUpLayout
```

###### `OutputFormat`

```foundation
fn OutputFormat(self) OutputFormat
```

###### `OutputPath`

```foundation
fn OutputPath(self) String
```

###### `PageSet`

```foundation
fn PageSet(self) PageSet
```

###### `PagesPerSheet`

```foundation
fn PagesPerSheet(self) i32
```

###### `Printer`

```foundation
fn Printer(self) String
```

###### `Quality`

```foundation
fn Quality(self) i32
```

###### `RangeMode`

```foundation
fn RangeMode(self) RangeMode
```

###### `Ranges`

```foundation
fn Ranges(self) String
```

###### `Reverse`

```foundation
fn Reverse(self) bool
```

###### `Same`

```foundation
fn Same(self, other JobOptions) bool
```

###### `Scale`

```foundation
fn Scale(self) i32
```

###### `ScaleMode`

```foundation
fn ScaleMode(self) ScaleMode
```

###### `SetAppOptions`

```foundation
fn SetAppOptions(self, value Map<String, Variant>) void
```

###### `SetBooklet`

```foundation
fn SetBooklet(self, value bool) void
```

###### `SetBorders`

```foundation
fn SetBorders(self, value bool) void
```

###### `SetCollate`

```foundation
fn SetCollate(self, value bool) void
```

###### `SetCopies`

```foundation
fn SetCopies(self, value i32) void
```

###### `SetDuplex`

```foundation
fn SetDuplex(self, value Duplex) void
```

###### `SetExtras`

```foundation
fn SetExtras(self, value Map<String, String>) void
```

###### `SetFooter`

```foundation
fn SetFooter(self, value String) void
```

###### `SetGrayscale`

```foundation
fn SetGrayscale(self, value bool) void
```

###### `SetHeader`

```foundation
fn SetHeader(self, value String) void
```

###### `SetLandscape`

```foundation
fn SetLandscape(self, value bool) void
```

###### `SetMarginBottom`

```foundation
fn SetMarginBottom(self, value f64) void
```

###### `SetMarginLeft`

```foundation
fn SetMarginLeft(self, value f64) void
```

###### `SetMarginRight`

```foundation
fn SetMarginRight(self, value f64) void
```

###### `SetMarginTop`

```foundation
fn SetMarginTop(self, value f64) void
```

###### `SetMargins`

```foundation
fn SetMargins(self, value MarginsMode) void
```

###### `SetMedia`

```foundation
fn SetMedia(self, value String) void
```

###### `SetMediaSource`

```foundation
fn SetMediaSource(self, value String) void
```

###### `SetMediaType`

```foundation
fn SetMediaType(self, value String) void
```

###### `SetNupOrder`

```foundation
fn SetNupOrder(self, value NupOrder) void
```

###### `SetOutputFormat`

```foundation
fn SetOutputFormat(self, value OutputFormat) void
```

###### `SetOutputPath`

```foundation
fn SetOutputPath(self, value String) void
```

###### `SetPageSet`

```foundation
fn SetPageSet(self, value PageSet) void
```

###### `SetPagesPerSheet`

```foundation
fn SetPagesPerSheet(self, value i32) void
```

###### `SetPrinter`

```foundation
fn SetPrinter(self, value String) void
```

###### `SetQuality`

```foundation
fn SetQuality(self, value i32) void
```

###### `SetRangeMode`

```foundation
fn SetRangeMode(self, value RangeMode) void
```

###### `SetRanges`

```foundation
fn SetRanges(self, value String) void
```

###### `SetReverse`

```foundation
fn SetReverse(self, value bool) void
```

###### `SetScale`

```foundation
fn SetScale(self, value i32) void
```

###### `SetScaleMode`

```foundation
fn SetScaleMode(self, value ScaleMode) void
```

###### `SetWatermark`

```foundation
fn SetWatermark(self, value String) void
```

###### `SetWatermarkOpacity`

```foundation
fn SetWatermarkOpacity(self, value i32) void
```

###### `ToGtkSettings`

/ Returns the options as the settings the print portal gives to applications that render the document themselves.

```foundation
fn ToGtkSettings(self) PrintSettings
```

###### `ToVariant`

```foundation
fn ToVariant(self, includeTransient bool) Variant
```

###### `Watermark`

```foundation
fn Watermark(self) String
```

###### `WatermarkOpacity`

```foundation
fn WatermarkOpacity(self) i32
```

#### `JobWatcher`

```foundation
struct JobWatcher
```

Implements: `Handle<JobWatcher>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) JobWatcher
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
fn Same(self, other JobWatcher) bool
```

###### `Watch`

```foundation
fn Watch(self, printer Printer, jobId i32, title String) void
```

#### `LayoutSpec`

```foundation
struct LayoutSpec
```

Implements: `Handle<LayoutSpec>`.

##### Methods

###### `Booklet`

```foundation
fn Booklet(self) bool
```

###### `Clone`

```foundation
fn Clone(self) LayoutSpec
```

###### `Gutter`

```foundation
fn Gutter(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Order`

```foundation
fn Order(self) NupOrder
```

###### `PageHeight`

```foundation
fn PageHeight(self) f64
```

###### `PageSet`

```foundation
fn PageSet(self) PageSet
```

###### `PageWidth`

```foundation
fn PageWidth(self) f64
```

###### `PagesPerSheet`

```foundation
fn PagesPerSheet(self) i32
```

###### `Reverse`

```foundation
fn Reverse(self) bool
```

###### `Same`

```foundation
fn Same(self, other LayoutSpec) bool
```

###### `ScaleMode`

```foundation
fn ScaleMode(self) ScaleMode
```

###### `ScalePercent`

```foundation
fn ScalePercent(self) f64
```

###### `SetBooklet`

```foundation
fn SetBooklet(self, value bool) void
```

###### `SetGutter`

```foundation
fn SetGutter(self, value f64) void
```

###### `SetOrder`

```foundation
fn SetOrder(self, value NupOrder) void
```

###### `SetPageHeight`

```foundation
fn SetPageHeight(self, value f64) void
```

###### `SetPageSet`

```foundation
fn SetPageSet(self, value PageSet) void
```

###### `SetPageWidth`

```foundation
fn SetPageWidth(self, value f64) void
```

###### `SetPagesPerSheet`

```foundation
fn SetPagesPerSheet(self, value i32) void
```

###### `SetReverse`

```foundation
fn SetReverse(self, value bool) void
```

###### `SetScaleMode`

```foundation
fn SetScaleMode(self, value ScaleMode) void
```

###### `SetScalePercent`

```foundation
fn SetScalePercent(self, value f64) void
```

###### `SetSheetHeight`

```foundation
fn SetSheetHeight(self, value f64) void
```

###### `SetSheetWidth`

```foundation
fn SetSheetWidth(self, value f64) void
```

###### `SheetHeight`

```foundation
fn SheetHeight(self) f64
```

###### `SheetWidth`

```foundation
fn SheetWidth(self) f64
```

#### `LegacyDriver`

```foundation
struct LegacyDriver
```

Implements: `Handle<LegacyDriver>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) LegacyDriver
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

###### `Make`

```foundation
fn Make(self) String
```

###### `MakeModel`

```foundation
fn MakeModel(self) String
```

###### `Same`

```foundation
fn Same(self, other LegacyDriver) bool
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetMake`

```foundation
fn SetMake(self, value String) void
```

###### `SetMakeModel`

```foundation
fn SetMakeModel(self, value String) void
```

#### `Marker`

```foundation
struct Marker
```

Implements: `Handle<Marker>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Marker
```

###### `Color`

```foundation
fn Color(self) String
```

###### `HighLevel`

```foundation
fn HighLevel(self) i32
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Known`

```foundation
fn Known(self) bool
```

###### `Level`

```foundation
fn Level(self) i32
```

###### `Low`

```foundation
fn Low(self) bool
```

###### `LowLevel`

```foundation
fn LowLevel(self) i32
```

###### `MarkerType`

```foundation
fn MarkerType(self) String
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Rgba`

```foundation
fn Rgba(self) Rgba
```

###### `Same`

```foundation
fn Same(self, other Marker) bool
```

###### `SetColor`

```foundation
fn SetColor(self, value String) void
```

###### `SetHighLevel`

```foundation
fn SetHighLevel(self, value i32) void
```

###### `SetLevel`

```foundation
fn SetLevel(self, value i32) void
```

###### `SetLowLevel`

```foundation
fn SetLowLevel(self, value i32) void
```

###### `SetMarkerType`

```foundation
fn SetMarkerType(self, value String) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

#### `MediaSize`

```foundation
struct MediaSize
```

Implements: `Handle<MediaSize>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) MediaSize
```

###### `HeightMm`

```foundation
fn HeightMm(self) f64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Keyword`

```foundation
fn Keyword(self) String
```

###### `Label`

```foundation
fn Label(self) String
```

###### `Same`

```foundation
fn Same(self, other MediaSize) bool
```

###### `SetHeightMm`

```foundation
fn SetHeightMm(self, value f64) void
```

###### `SetKeyword`

```foundation
fn SetKeyword(self, value String) void
```

###### `SetWidthMm`

```foundation
fn SetWidthMm(self, value f64) void
```

###### `WidthMm`

```foundation
fn WidthMm(self) f64
```

#### `OperationFactory`

```foundation
struct OperationFactory
```

Implements: `Handle<OperationFactory>`.

##### Methods

###### `Call`

```foundation
fn Call(self) PrintOperation
```

###### `Clone`

```foundation
fn Clone(self) OperationFactory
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
fn Same(self, other OperationFactory) bool
```

#### `OperationSource`

```foundation
struct OperationSource
```

Implements: `Handle<OperationSource>`.

##### Methods

###### `Base`

/ Returns the source as any code that prints takes it.

```foundation
fn Base(self) PageSource
```

###### `CanReflow`

```foundation
fn CanReflow(self) bool
```

###### `Clone`

```foundation
fn Clone(self) OperationSource
```

###### `Factory`

```foundation
fn Factory(self) OperationFactory
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LastOperation`

```foundation
fn LastOperation(self) PrintOperation
```

###### `Op`

```foundation
fn Op(self) PrintOperation
```

###### `Pages`

```foundation
fn Pages(self) List<Picture>
```

###### `Paginate`

```foundation
fn Paginate(self, formatValue PageFormat) Result<i32, Fault>
```

###### `Parent`

```foundation
fn Parent(self) Option<Window>
```

###### `ReadOperation`

```foundation
fn ReadOperation(self, o PrintOperation) void
```

###### `RenderPage`

```foundation
fn RenderPage(self, cr Canvas, index i32) void
```

###### `Same`

```foundation
fn Same(self, other OperationSource) bool
```

###### `SetFactory`

```foundation
fn SetFactory(self, value OperationFactory) void
```

###### `SetLastOperation`

```foundation
fn SetLastOperation(self, value PrintOperation) void
```

###### `SetOp`

```foundation
fn SetOp(self, value PrintOperation) void
```

###### `SetPages`

```foundation
fn SetPages(self, value List<Picture>) void
```

###### `SetParent`

```foundation
fn SetParent(self, value Option<Window>) void
```

###### `SetUsed`

```foundation
fn SetUsed(self, value bool) void
```

###### `Used`

```foundation
fn Used(self) bool
```

#### `PageFormat`

```foundation
struct PageFormat
```

Implements: `Handle<PageFormat>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PageFormat
```

###### `ContentHeight`

```foundation
fn ContentHeight(self) f64
```

###### `ContentWidth`

```foundation
fn ContentWidth(self) f64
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

###### `Landscape`

```foundation
fn Landscape(self) bool
```

###### `MarginBottom`

```foundation
fn MarginBottom(self) f64
```

###### `MarginLeft`

```foundation
fn MarginLeft(self) f64
```

###### `MarginRight`

```foundation
fn MarginRight(self) f64
```

###### `MarginTop`

```foundation
fn MarginTop(self) f64
```

###### `Media`

```foundation
fn Media(self) String
```

###### `Same`

```foundation
fn Same(self, other PageFormat) bool
```

###### `SameLayout`

```foundation
fn SameLayout(self, other PageFormat) bool
```

###### `SetHeight`

```foundation
fn SetHeight(self, value f64) void
```

###### `SetLandscape`

```foundation
fn SetLandscape(self, value bool) void
```

###### `SetMarginBottom`

```foundation
fn SetMarginBottom(self, value f64) void
```

###### `SetMarginLeft`

```foundation
fn SetMarginLeft(self, value f64) void
```

###### `SetMarginRight`

```foundation
fn SetMarginRight(self, value f64) void
```

###### `SetMarginTop`

```foundation
fn SetMarginTop(self, value f64) void
```

###### `SetMedia`

```foundation
fn SetMedia(self, value String) void
```

###### `SetWidth`

```foundation
fn SetWidth(self, value f64) void
```

###### `ToPageSetup`

```foundation
fn ToPageSetup(self) PageSetup
```

###### `Width`

```foundation
fn Width(self) f64
```

#### `PageRange`

/ A run of pages, counted from zero, both ends included.

```foundation
struct PageRange
```

Fields:

- `Start i32`
- `End i32`

#### `PageSetup`

/ The paper, its orientation and its margins, which are in points.

```foundation
struct PageSetup
```

Implements: `Handle<PageSetup>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PageSetup
```

###### `GetBottomMargin`

```foundation
fn GetBottomMargin(self) f64
```

###### `GetLeftMargin`

```foundation
fn GetLeftMargin(self) f64
```

###### `GetOrientation`

```foundation
fn GetOrientation(self) PageOrientation
```

###### `GetPaperSize`

```foundation
fn GetPaperSize(self) Paper
```

###### `GetRightMargin`

```foundation
fn GetRightMargin(self) f64
```

###### `GetTopMargin`

```foundation
fn GetTopMargin(self) f64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other PageSetup) bool
```

###### `SetMargins`

```foundation
fn SetMargins(self, top f64, bottom f64, left f64, right f64) void
```

###### `SetOrientation`

```foundation
fn SetOrientation(self, value PageOrientation) void
```

###### `SetPaperSize`

```foundation
fn SetPaperSize(self, value Paper) void
```

###### `ToVariant`

/ Returns the setup as the dictionary the print portal passes on.

```foundation
fn ToVariant(self) Variant
```

#### `PageSetupDialog`

```foundation
struct PageSetupDialog
```

Implements: `Handle<PageSetupDialog>`.

##### Methods

###### `Applied`

```foundation
fn Applied(self) bool
```

###### `Build`

```foundation
fn Build(self) void
```

###### `Clone`

```foundation
fn Clone(self) PageSetupDialog
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `EmitFinished`

```foundation
fn EmitFinished(self, applied bool) void
```

###### `ForgetFinished`

```foundation
fn ForgetFinished(self, id u64) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LandscapeBtn`

```foundation
fn LandscapeBtn(self) ToggleButton
```

###### `MarginRows`

```foundation
fn MarginRows(self) List<SpinRow>
```

###### `MarginsDrop`

```foundation
fn MarginsDrop(self) ChoiceButton
```

###### `OnFinished`

```foundation
fn OnFinished(self, $handler fn(bool) void) u64
```

###### `Options`

```foundation
fn Options(self) JobOptions
```

###### `PaperDrop`

```foundation
fn PaperDrop(self) ChoiceButton
```

###### `PaperKeys`

```foundation
fn PaperKeys(self) List<String>
```

###### `Same`

```foundation
fn Same(self, other PageSetupDialog) bool
```

###### `SetApplied`

```foundation
fn SetApplied(self, value bool) void
```

###### `SetLandscapeBtn`

```foundation
fn SetLandscapeBtn(self, value ToggleButton) void
```

###### `SetMarginRows`

```foundation
fn SetMarginRows(self, value List<SpinRow>) void
```

###### `SetMarginsDrop`

```foundation
fn SetMarginsDrop(self, value ChoiceButton) void
```

###### `SetOptions`

```foundation
fn SetOptions(self, value JobOptions) void
```

###### `SetPaperDrop`

```foundation
fn SetPaperDrop(self, value ChoiceButton) void
```

###### `SetPaperKeys`

```foundation
fn SetPaperKeys(self, value List<String>) void
```

###### `SyncMargins`

```foundation
fn SyncMargins(self) void
```

#### `PageSource`

```foundation
struct PageSource
```

Implements: `Handle<PageSource>`.

##### Methods

###### `AsCallbackSource`

```foundation
fn AsCallbackSource(self) CallbackSource
```

###### `AsOperationSource`

```foundation
fn AsOperationSource(self) OperationSource
```

###### `AsSampleSource`

```foundation
fn AsSampleSource(self) SampleSource
```

###### `AsSnapshotSource`

```foundation
fn AsSnapshotSource(self) SnapshotSource
```

###### `AsTextBufferSource`

```foundation
fn AsTextBufferSource(self) TextBufferSource
```

###### `CanReflow`

```foundation
fn CanReflow(self) bool
```

###### `Clone`

```foundation
fn Clone(self) PageSource
```

###### `CurrentPage`

```foundation
fn CurrentPage(self) i32
```

###### `DocumentPages`

```foundation
fn DocumentPages(self) i32
```

###### `ExtraOptions`

```foundation
fn ExtraOptions(self) ExtraOptions
```

###### `HasSelection`

```foundation
fn HasSelection(self) bool
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `ImposesPages`

```foundation
fn ImposesPages(self) bool
```

###### `IsCallbackSource`

```foundation
fn IsCallbackSource(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `IsOperationSource`

```foundation
fn IsOperationSource(self) bool
```

###### `IsSampleSource`

```foundation
fn IsSampleSource(self) bool
```

###### `IsSnapshotSource`

```foundation
fn IsSnapshotSource(self) bool
```

###### `IsTextBufferSource`

```foundation
fn IsTextBufferSource(self) bool
```

###### `PageHeight`

```foundation
fn PageHeight(self) f64
```

###### `PageSelection`

```foundation
fn PageSelection(self) List<i32>
```

###### `PageWidth`

```foundation
fn PageWidth(self) f64
```

###### `Paginate`

```foundation
fn Paginate(self, formatValue PageFormat) Result<i32, Fault>
```

###### `PrintSelection`

```foundation
fn PrintSelection(self) bool
```

###### `RenderPage`

```foundation
fn RenderPage(self, cr Canvas, index i32) void
```

###### `RouteCanReflow`

/ Lets a subclass say whether a new page format changes its layout.

```foundation
fn RouteCanReflow(self, $call fn(PageSource) bool) void
```

###### `RouteImposesPages`

/ Lets a subclass say whether it arranges several pages on a sheet itself.

```foundation
fn RouteImposesPages(self, $call fn(PageSource) bool) void
```

###### `RoutePaginate`

/ Lets a subclass lay the document out.

```foundation
fn RoutePaginate(self, $call fn(PageSource, PageFormat) Result<i32, Fault>) void
```

###### `RouteRenderPage`

/ Lets a subclass draw a page.

```foundation
fn RouteRenderPage(self, $call fn(PageSource, Canvas, i32) void) void
```

###### `Same`

```foundation
fn Same(self, other PageSource) bool
```

###### `SetCurrentPage`

```foundation
fn SetCurrentPage(self, value i32) void
```

###### `SetDocumentPages`

```foundation
fn SetDocumentPages(self, value i32) void
```

###### `SetExtraOptions`

```foundation
fn SetExtraOptions(self, value ExtraOptions) void
```

###### `SetHasSelection`

```foundation
fn SetHasSelection(self, value bool) void
```

###### `SetPageHeight`

```foundation
fn SetPageHeight(self, value f64) void
```

###### `SetPageSelection`

```foundation
fn SetPageSelection(self, value List<i32>) void
```

###### `SetPageWidth`

```foundation
fn SetPageWidth(self, value f64) void
```

###### `SetPrintSelection`

```foundation
fn SetPrintSelection(self, value bool) void
```

###### `SetTitle`

```foundation
fn SetTitle(self, value String) void
```

###### `Title`

```foundation
fn Title(self) String
```

#### `PaginateFunc`

```foundation
struct PaginateFunc
```

Implements: `Handle<PaginateFunc>`.

##### Methods

###### `Call`

```foundation
fn Call(self, formatValue PageFormat) i32
```

###### `Clone`

```foundation
fn Clone(self) PaginateFunc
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
fn Same(self, other PaginateFunc) bool
```

#### `Paper`

```foundation
struct Paper
```

Fields:

- `Name String`
- `DisplayName String`
- `Width f64`
- `Height f64`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Paper
```

#### `Paragraph`

```foundation
struct Paragraph
```

Implements: `Handle<Paragraph>`.

##### Methods

###### `Above`

```foundation
fn Above(self) f64
```

###### `Below`

```foundation
fn Below(self) f64
```

###### `Clone`

```foundation
fn Clone(self) Paragraph
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Layout`

```foundation
fn Layout(self) TextLayout
```

###### `Left`

```foundation
fn Left(self) f64
```

###### `Same`

```foundation
fn Same(self, other Paragraph) bool
```

###### `SetAbove`

```foundation
fn SetAbove(self, value f64) void
```

###### `SetBelow`

```foundation
fn SetBelow(self, value f64) void
```

###### `SetLayout`

```foundation
fn SetLayout(self, value TextLayout) void
```

###### `SetLeft`

```foundation
fn SetLeft(self, value f64) void
```

#### `Placement`

```foundation
struct Placement
```

Fields:

- `Page i32`
- `X f64`
- `Y f64`
- `Width f64`
- `Height f64`
- `Rotated bool`
- `Scale f64`

#### `PresetStore`

```foundation
struct PresetStore
```

Implements: `Handle<PresetStore>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PresetStore
```

###### `DeletePreset`

```foundation
fn DeletePreset(self, name String) Result<bool, Fault>
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `EmitChanged`

```foundation
fn EmitChanged(self) void
```

###### `ForgetChanged`

```foundation
fn ForgetChanged(self, id u64) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `LastUsed`

```foundation
fn LastUsed(self, appId String) JobOptions
```

###### `ListPresets`

```foundation
fn ListPresets(self) List<String>
```

###### `Load`

```foundation
fn Load(self) KeyFile
```

###### `LoadPreset`

```foundation
fn LoadPreset(self, name String) JobOptions
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn() void) u64
```

###### `Path`

```foundation
fn Path(self) String
```

###### `Read`

```foundation
fn Read(self, kf KeyFile, group String) JobOptions
```

###### `Remember`

```foundation
fn Remember(self, appId String, options JobOptions) void
```

###### `Same`

```foundation
fn Same(self, other PresetStore) bool
```

###### `SavePreset`

```foundation
fn SavePreset(self, name String, options JobOptions) Result<bool, Fault>
```

###### `SetPath`

```foundation
fn SetPath(self, value String) void
```

###### `Store`

```foundation
fn Store(self, kf KeyFile) Result<bool, Fault>
```

#### `PreviewStage`

```foundation
struct PreviewStage
```

Implements: `Handle<PreviewStage>`.

##### Methods

###### `ApplySides`

```foundation
fn ApplySides(self, renderer SheetRenderer, sides List<SheetSide>) void
```

###### `Bubble`

```foundation
fn Bubble(self, icon String, tip String) Button
```

###### `Clone`

```foundation
fn Clone(self) PreviewStage
```

###### `Current`

```foundation
fn Current(self) i32
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `EmitSideChanged`

```foundation
fn EmitSideChanged(self, index i32) void
```

###### `FitZoom`

```foundation
fn FitZoom(self) f64
```

###### `ForgetSideChanged`

```foundation
fn ForgetSideChanged(self, id u64) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `MessagePage`

```foundation
fn MessagePage(self) StatusPage
```

###### `NextBtn`

```foundation
fn NextBtn(self) Button
```

###### `OnSideChanged`

```foundation
fn OnSideChanged(self, $handler fn(i32) void) u64
```

###### `Position`

```foundation
fn Position(self) Label
```

###### `PrevBtn`

```foundation
fn PrevBtn(self) Button
```

###### `Renderer`

```foundation
fn Renderer(self) SheetRenderer
```

###### `Same`

```foundation
fn Same(self, other PreviewStage) bool
```

###### `Scroller`

```foundation
fn Scroller(self) ScrolledWindow
```

###### `SetCurrent`

```foundation
fn SetCurrent(self, value i32) void
```

###### `SetLoading`

```foundation
fn SetLoading(self) void
```

###### `SetMessage`

```foundation
fn SetMessage(self, title String, description String) void
```

###### `SetMessagePage`

```foundation
fn SetMessagePage(self, value StatusPage) void
```

###### `SetNextBtn`

```foundation
fn SetNextBtn(self, value Button) void
```

###### `SetPosition`

```foundation
fn SetPosition(self, value Label) void
```

###### `SetPrevBtn`

```foundation
fn SetPrevBtn(self, value Button) void
```

###### `SetRenderer`

```foundation
fn SetRenderer(self, value SheetRenderer) void
```

###### `SetScroller`

```foundation
fn SetScroller(self, value ScrolledWindow) void
```

###### `SetSides`

```foundation
fn SetSides(self, value List<SheetSide>) void
```

###### `SetStack`

```foundation
fn SetStack(self, value Stack) void
```

###### `SetThumbScroller`

```foundation
fn SetThumbScroller(self, value ScrolledWindow) void
```

###### `SetThumbs`

```foundation
fn SetThumbs(self, value Box) void
```

###### `SetView`

```foundation
fn SetView(self, value SheetView) void
```

###### `SetZoom`

```foundation
fn SetZoom(self, z f64) void
```

###### `SetZoomLabel`

```foundation
fn SetZoomLabel(self, value Button) void
```

###### `ShowSide`

```foundation
fn ShowSide(self, index i32) void
```

###### `Sides`

```foundation
fn Sides(self) List<SheetSide>
```

###### `Stack`

```foundation
fn Stack(self) Stack
```

###### `StepZoom`

```foundation
fn StepZoom(self, dir i32) void
```

###### `ThumbScroller`

```foundation
fn ThumbScroller(self) ScrolledWindow
```

###### `Thumbs`

```foundation
fn Thumbs(self) Box
```

###### `View`

```foundation
fn View(self) SheetView
```

###### `ZoomLabel`

```foundation
fn ZoomLabel(self) Button
```

#### `PrintContext`

/ The page a print operation is drawing on, measured in points inside the margins.

```foundation
struct PrintContext
```

Implements: `Handle<PrintContext>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PrintContext
```

###### `GetHeight`

/ Returns the height of the printable area.

```foundation
fn GetHeight(self) f64
```

###### `GetPageSetup`

/ Returns the paper and the margins.

```foundation
fn GetPageSetup(self) PageSetup
```

###### `GetWidth`

/ Returns the width of the printable area.

```foundation
fn GetWidth(self) f64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Same`

```foundation
fn Same(self, other PrintContext) bool
```

#### `PrintDialog`

```foundation
struct PrintDialog
```

Implements: `Handle<PrintDialog>`.

##### Methods

###### `AddNearby`

```foundation
fn AddNearby(self, d DiscoveredPrinter) void
```

###### `AdvancedRow`

```foundation
fn AdvancedRow(self) ExpanderRow
```

###### `AdvancedRows`

```foundation
fn AdvancedRows(self) List<WidgetRef>
```

###### `AppId`

```foundation
fn AppId(self) String
```

###### `ApplyOnly`

```foundation
fn ApplyOnly(self) bool
```

###### `Banner`

```foundation
fn Banner(self) Banner
```

###### `BookletRow`

```foundation
fn BookletRow(self) SwitchRow
```

###### `BordersRow`

```foundation
fn BordersRow(self) SwitchRow
```

###### `Build`

```foundation
fn Build(self) void
```

###### `BuildDevice`

```foundation
fn BuildDevice(self) PreferencesGroup
```

###### `BuildExtras`

```foundation
fn BuildExtras(self, extras ExtraOptions) WidgetRef
```

###### `BuildLayout`

```foundation
fn BuildLayout(self) WidgetRef
```

###### `BuildMore`

```foundation
fn BuildMore(self) WidgetRef
```

###### `BuildOutput`

```foundation
fn BuildOutput(self) PreferencesGroup
```

###### `BuildPages`

```foundation
fn BuildPages(self) WidgetRef
```

###### `BuildPresets`

```foundation
fn BuildPresets(self) WidgetRef
```

###### `Busy`

```foundation
fn Busy(self) bool
```

###### `Capabilities`

```foundation
fn Capabilities(self) PrinterCapabilities
```

###### `ChoosePath`

```foundation
fn ChoosePath(self, png bool) Option<String>
```

###### `Clone`

```foundation
fn Clone(self) PrintDialog
```

###### `CollateRow`

```foundation
fn CollateRow(self) SwitchRow
```

###### `ColorDrop`

```foundation
fn ColorDrop(self) ChoiceButton
```

###### `ColorRow`

```foundation
fn ColorRow(self) ActionRow
```

###### `Confirm`

```foundation
fn Confirm(self) void
```

###### `CopiesRow`

```foundation
fn CopiesRow(self) SpinRow
```

###### `DeviceGroup`

```foundation
fn DeviceGroup(self) PreferencesGroup
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `DocumentSelection`

```foundation
fn DocumentSelection(self, src PageSource, &problem Option<String>) List<i32>
```

###### `Drop`

```foundation
fn Drop(self, labels List<String>, accessible String) ChoiceButton
```

###### `DuplexDrop`

```foundation
fn DuplexDrop(self) ChoiceButton
```

###### `DuplexRow`

```foundation
fn DuplexRow(self) ActionRow
```

###### `EmitFinished`

```foundation
fn EmitFinished(self, result DialogResult) void
```

###### `ExtraRows`

```foundation
fn ExtraRows(self) Map<String, WidgetRef>
```

###### `ExtrasGroup`

```foundation
fn ExtrasGroup(self) Option<PreferencesGroup>
```

###### `FillPresets`

```foundation
fn FillPresets(self) void
```

###### `Finish`

```foundation
fn Finish(self) void
```

###### `FooterDrop`

```foundation
fn FooterDrop(self) ChoiceButton
```

###### `FooterTemplate`

```foundation
fn FooterTemplate(self, i u32) String
```

###### `ForgetFinished`

```foundation
fn ForgetFinished(self, id u64) void
```

###### `FormatDrop`

```foundation
fn FormatDrop(self) ChoiceButton
```

###### `Generation`

```foundation
fn Generation(self) i32
```

###### `HeaderDrop`

```foundation
fn HeaderDrop(self) ChoiceButton
```

###### `HeaderTemplate`

```foundation
fn HeaderTemplate(self, i u32) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Impose`

```foundation
fn Impose(self, formatValue PageFormat) void
```

###### `IndexOf`

```foundation
fn IndexOf(self, list List<String>, v String) u32
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `JobId`

```foundation
fn JobId(self) i32
```

###### `LandscapeBtn`

```foundation
fn LandscapeBtn(self) ToggleButton
```

###### `LastSelection`

```foundation
fn LastSelection(self) List<i32>
```

###### `LoadPrinters`

```foundation
fn LoadPrinters(self) void
```

###### `MarginRows`

```foundation
fn MarginRows(self) List<SpinRow>
```

###### `MarginsDrop`

```foundation
fn MarginsDrop(self) ChoiceButton
```

###### `NPages`

```foundation
fn NPages(self) i32
```

###### `NativeWindow`

/ Returns the window of the dialog, for a caller that shows it itself.

```foundation
fn NativeWindow(self) Option<Window>
```

###### `NupActionRow`

```foundation
fn NupActionRow(self) ActionRow
```

###### `NupDrop`

```foundation
fn NupDrop(self) ChoiceButton
```

###### `OnChanged`

```foundation
fn OnChanged(self, reflow bool) void
```

###### `OnFinished`

```foundation
fn OnFinished(self, $handler fn(DialogResult) void) u64
```

###### `OpenDialog`

/ Shows the dialog.

```foundation
fn OpenDialog(self) void
```

###### `Options`

```foundation
fn Options(self) JobOptions
```

###### `OrderDrop`

```foundation
fn OrderDrop(self) ChoiceButton
```

###### `OrderRow`

```foundation
fn OrderRow(self) ActionRow
```

###### `OrientationIcon`

```foundation
fn OrientationIcon(self, landscape bool) WidgetRef
```

###### `OutputGroup`

```foundation
fn OutputGroup(self) PreferencesGroup
```

###### `PagesetDrop`

```foundation
fn PagesetDrop(self) ChoiceButton
```

###### `PaginatedFormat`

```foundation
fn PaginatedFormat(self) PageFormat
```

###### `PaperDrop`

```foundation
fn PaperDrop(self) ChoiceButton
```

###### `PaperKeys`

```foundation
fn PaperKeys(self) List<String>
```

###### `PendingReflow`

```foundation
fn PendingReflow(self) bool
```

###### `Picker`

```foundation
fn Picker(self) PrinterPicker
```

###### `PortraitBtn`

```foundation
fn PortraitBtn(self) ToggleButton
```

###### `PresetDrop`

```foundation
fn PresetDrop(self) ChoiceButton
```

###### `PresetNames`

```foundation
fn PresetNames(self) List<String>
```

###### `PrintButton`

```foundation
fn PrintButton(self) Button
```

###### `Printer`

```foundation
fn Printer(self) Printer
```

###### `QualityDrop`

```foundation
fn QualityDrop(self) ChoiceButton
```

###### `QualityRow`

```foundation
fn QualityRow(self) ActionRow
```

###### `QualityValues`

```foundation
fn QualityValues(self) List<i32>
```

###### `RangeDrop`

```foundation
fn RangeDrop(self) ChoiceButton
```

###### `RangeEntry`

```foundation
fn RangeEntry(self) EntryRow
```

###### `RangeModes`

```foundation
fn RangeModes(self) List<RangeMode>
```

###### `ReadWidgets`

```foundation
fn ReadWidgets(self) void
```

###### `RebuildAdvanced`

```foundation
fn RebuildAdvanced(self, caps PrinterCapabilities) void
```

###### `Refresh`

```foundation
fn Refresh(self, reflow bool) void
```

###### `Renderer`

```foundation
fn Renderer(self) SheetRenderer
```

###### `Result`

```foundation
fn Result(self) DialogResult
```

###### `ReverseRow`

```foundation
fn ReverseRow(self) SwitchRow
```

###### `RowWith`

```foundation
fn RowWith(self, g PreferencesGroup, title String, suffix WidgetRef, subtitle Option<String>) ActionRow
```

###### `Same`

```foundation
fn Same(self, other PrintDialog) bool
```

###### `SavePreset`

```foundation
fn SavePreset(self, anchor WidgetRef) void
```

###### `SaveToFile`

```foundation
fn SaveToFile(self) void
```

###### `SavedFiles`

```foundation
fn SavedFiles(self) List<String>
```

###### `ScaleActionRow`

```foundation
fn ScaleActionRow(self) ActionRow
```

###### `ScaleDrop`

```foundation
fn ScaleDrop(self) ChoiceButton
```

###### `ScaleRow`

```foundation
fn ScaleRow(self) SpinRow
```

###### `Schedule`

```foundation
fn Schedule(self, reflow bool) void
```

###### `SelectPrinter`

```foundation
fn SelectPrinter(self, p Printer) void
```

###### `SelectedPages`

```foundation
fn SelectedPages(self, &problem Option<String>) List<i32>
```

###### `SelectionHint`

```foundation
fn SelectionHint(self) ActionRow
```

###### `SendToPrinter`

```foundation
fn SendToPrinter(self) void
```

###### `SetAdvancedRow`

```foundation
fn SetAdvancedRow(self, value ExpanderRow) void
```

###### `SetAdvancedRows`

```foundation
fn SetAdvancedRows(self, value List<WidgetRef>) void
```

###### `SetAppId`

```foundation
fn SetAppId(self, value String) void
```

###### `SetApplyOnly`

```foundation
fn SetApplyOnly(self, value bool) void
```

###### `SetBanner`

```foundation
fn SetBanner(self, value Banner) void
```

###### `SetBookletRow`

```foundation
fn SetBookletRow(self, value SwitchRow) void
```

###### `SetBordersRow`

```foundation
fn SetBordersRow(self, value SwitchRow) void
```

###### `SetBusy`

```foundation
fn SetBusy(self, value bool) void
```

###### `SetCapabilities`

```foundation
fn SetCapabilities(self, value PrinterCapabilities) void
```

###### `SetCollateRow`

```foundation
fn SetCollateRow(self, value SwitchRow) void
```

###### `SetColorDrop`

```foundation
fn SetColorDrop(self, value ChoiceButton) void
```

###### `SetColorRow`

```foundation
fn SetColorRow(self, value ActionRow) void
```

###### `SetCopiesRow`

```foundation
fn SetCopiesRow(self, value SpinRow) void
```

###### `SetDeviceGroup`

```foundation
fn SetDeviceGroup(self, value PreferencesGroup) void
```

###### `SetDuplexDrop`

```foundation
fn SetDuplexDrop(self, value ChoiceButton) void
```

###### `SetDuplexRow`

```foundation
fn SetDuplexRow(self, value ActionRow) void
```

###### `SetExtraRows`

```foundation
fn SetExtraRows(self, value Map<String, WidgetRef>) void
```

###### `SetExtrasGroup`

```foundation
fn SetExtrasGroup(self, value Option<PreferencesGroup>) void
```

###### `SetFooterDrop`

```foundation
fn SetFooterDrop(self, value ChoiceButton) void
```

###### `SetFormatDrop`

```foundation
fn SetFormatDrop(self, value ChoiceButton) void
```

###### `SetGeneration`

```foundation
fn SetGeneration(self, value i32) void
```

###### `SetHeaderDrop`

```foundation
fn SetHeaderDrop(self, value ChoiceButton) void
```

###### `SetJobId`

```foundation
fn SetJobId(self, value i32) void
```

###### `SetLandscapeBtn`

```foundation
fn SetLandscapeBtn(self, value ToggleButton) void
```

###### `SetLastSelection`

```foundation
fn SetLastSelection(self, value List<i32>) void
```

###### `SetMarginRows`

```foundation
fn SetMarginRows(self, value List<SpinRow>) void
```

###### `SetMarginsDrop`

```foundation
fn SetMarginsDrop(self, value ChoiceButton) void
```

###### `SetNPages`

```foundation
fn SetNPages(self, value i32) void
```

###### `SetNupActionRow`

```foundation
fn SetNupActionRow(self, value ActionRow) void
```

###### `SetNupDrop`

```foundation
fn SetNupDrop(self, value ChoiceButton) void
```

###### `SetOptions`

```foundation
fn SetOptions(self, value JobOptions) void
```

###### `SetOrderDrop`

```foundation
fn SetOrderDrop(self, value ChoiceButton) void
```

###### `SetOrderRow`

```foundation
fn SetOrderRow(self, value ActionRow) void
```

###### `SetOutputGroup`

```foundation
fn SetOutputGroup(self, value PreferencesGroup) void
```

###### `SetPagesetDrop`

```foundation
fn SetPagesetDrop(self, value ChoiceButton) void
```

###### `SetPaginatedFormat`

```foundation
fn SetPaginatedFormat(self, value PageFormat) void
```

###### `SetPaperDrop`

```foundation
fn SetPaperDrop(self, value ChoiceButton) void
```

###### `SetPaperKeys`

```foundation
fn SetPaperKeys(self, value List<String>) void
```

###### `SetPendingReflow`

```foundation
fn SetPendingReflow(self, value bool) void
```

###### `SetPicker`

```foundation
fn SetPicker(self, value PrinterPicker) void
```

###### `SetPortraitBtn`

```foundation
fn SetPortraitBtn(self, value ToggleButton) void
```

###### `SetPresetDrop`

```foundation
fn SetPresetDrop(self, value ChoiceButton) void
```

###### `SetPresetNames`

```foundation
fn SetPresetNames(self, value List<String>) void
```

###### `SetPrintButton`

```foundation
fn SetPrintButton(self, value Button) void
```

###### `SetPrinter`

```foundation
fn SetPrinter(self, value Printer) void
```

###### `SetQualityDrop`

```foundation
fn SetQualityDrop(self, value ChoiceButton) void
```

###### `SetQualityRow`

```foundation
fn SetQualityRow(self, value ActionRow) void
```

###### `SetQualityValues`

```foundation
fn SetQualityValues(self, value List<i32>) void
```

###### `SetRangeDrop`

```foundation
fn SetRangeDrop(self, value ChoiceButton) void
```

###### `SetRangeEntry`

```foundation
fn SetRangeEntry(self, value EntryRow) void
```

###### `SetRangeModes`

```foundation
fn SetRangeModes(self, value List<RangeMode>) void
```

###### `SetRenderer`

```foundation
fn SetRenderer(self, value SheetRenderer) void
```

###### `SetResult`

```foundation
fn SetResult(self, value DialogResult) void
```

###### `SetReverseRow`

```foundation
fn SetReverseRow(self, value SwitchRow) void
```

###### `SetSavedFiles`

```foundation
fn SetSavedFiles(self, value List<String>) void
```

###### `SetScaleActionRow`

```foundation
fn SetScaleActionRow(self, value ActionRow) void
```

###### `SetScaleDrop`

```foundation
fn SetScaleDrop(self, value ChoiceButton) void
```

###### `SetScaleRow`

```foundation
fn SetScaleRow(self, value SpinRow) void
```

###### `SetSelectionHint`

```foundation
fn SetSelectionHint(self, value ActionRow) void
```

###### `SetSides`

```foundation
fn SetSides(self, value List<SheetSide>) void
```

###### `SetSource`

```foundation
fn SetSource(self, value PageSource) void
```

###### `SetSourceDirty`

```foundation
fn SetSourceDirty(self, value bool) void
```

###### `SetSourceDrop`

```foundation
fn SetSourceDrop(self, value ChoiceButton) void
```

###### `SetSourceKeys`

```foundation
fn SetSourceKeys(self, value List<String>) void
```

###### `SetSourceRow`

```foundation
fn SetSourceRow(self, value ActionRow) void
```

###### `SetStage`

```foundation
fn SetStage(self, value PreviewStage) void
```

###### `SetSummary`

```foundation
fn SetSummary(self, value Label) void
```

###### `SetSyncing`

```foundation
fn SetSyncing(self, value bool) void
```

###### `SetTypeDrop`

```foundation
fn SetTypeDrop(self, value ChoiceButton) void
```

###### `SetTypeKeys`

```foundation
fn SetTypeKeys(self, value List<String>) void
```

###### `SetTypeRow`

```foundation
fn SetTypeRow(self, value ActionRow) void
```

###### `SetUpdateSource`

```foundation
fn SetUpdateSource(self, value u32) void
```

###### `SetWatermarkOpacity`

```foundation
fn SetWatermarkOpacity(self, value SpinRow) void
```

###### `SetWatermarkRow`

```foundation
fn SetWatermarkRow(self, value EntryRow) void
```

###### `ShowError`

```foundation
fn ShowError(self, title String, message String) void
```

###### `ShowWarning`

```foundation
fn ShowWarning(self, message String) void
```

###### `Sides`

```foundation
fn Sides(self) List<SheetSide>
```

###### `Source`

```foundation
fn Source(self) PageSource
```

###### `SourceDirty`

```foundation
fn SourceDirty(self) bool
```

###### `SourceDrop`

```foundation
fn SourceDrop(self) ChoiceButton
```

###### `SourceKeys`

```foundation
fn SourceKeys(self) List<String>
```

###### `SourceRow`

```foundation
fn SourceRow(self) ActionRow
```

###### `Stage`

```foundation
fn Stage(self) PreviewStage
```

###### `Summary`

```foundation
fn Summary(self) Label
```

###### `SyncDeviceLists`

```foundation
fn SyncDeviceLists(self) void
```

###### `SyncWidgets`

```foundation
fn SyncWidgets(self) void
```

###### `Syncing`

```foundation
fn Syncing(self) bool
```

###### `TypeDrop`

```foundation
fn TypeDrop(self) ChoiceButton
```

###### `TypeKeys`

```foundation
fn TypeKeys(self) List<String>
```

###### `TypeRow`

```foundation
fn TypeRow(self) ActionRow
```

###### `UpdateExtraVisibility`

```foundation
fn UpdateExtraVisibility(self) void
```

###### `UpdateSource`

```foundation
fn UpdateSource(self) u32
```

###### `UpdateSummary`

```foundation
fn UpdateSummary(self) void
```

###### `UpdateVisibility`

```foundation
fn UpdateVisibility(self) void
```

###### `WatermarkOpacity`

```foundation
fn WatermarkOpacity(self) SpinRow
```

###### `WatermarkRow`

```foundation
fn WatermarkRow(self) EntryRow
```

#### `PrintOperation`

/ A document that is laid out once and then drawn page by page.

```foundation
struct PrintOperation
```

Implements: `Handle<PrintOperation>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PrintOperation
```

###### `CurrentPage`

```foundation
fn CurrentPage(self) i32
```

###### `DefaultPageSetup`

```foundation
fn DefaultPageSetup(self) PageSetup
```

###### `HasSelection`

```foundation
fn HasSelection(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `JobName`

```foundation
fn JobName(self) String
```

###### `NPages`

```foundation
fn NPages(self) i32
```

###### `OnBeginPrint`

/ Sets the work done before the first page, where the document can say how many pages it has.

```foundation
fn OnBeginPrint(self, $handler fn(PrintContext) void) void
```

###### `OnDrawPage`

/ Sets the drawing of one page, with the origin at the top left of the printable area.

```foundation
fn OnDrawPage(self, $handler fn(PrintContext, Canvas, i32) void) void
```

###### `OnEndPrint`

/ Sets the work done after the last page.

```foundation
fn OnEndPrint(self, $handler fn(PrintContext) void) void
```

###### `OnPaginate`

/ Sets the step that lays the document out; it runs again until it returns true.

```foundation
fn OnPaginate(self, $handler fn(PrintContext) bool) void
```

###### `PrintSettings`

```foundation
fn PrintSettings(self) PrintSettings
```

###### `Same`

```foundation
fn Same(self, other PrintOperation) bool
```

###### `SetCurrentPage`

```foundation
fn SetCurrentPage(self, value i32) void
```

###### `SetDefaultPageSetup`

```foundation
fn SetDefaultPageSetup(self, value PageSetup) void
```

###### `SetHasSelection`

```foundation
fn SetHasSelection(self, value bool) void
```

###### `SetJobName`

```foundation
fn SetJobName(self, value String) void
```

###### `SetNPages`

```foundation
fn SetNPages(self, value i32) void
```

###### `SetPrintSettings`

```foundation
fn SetPrintSettings(self, value PrintSettings) void
```

#### `PrintSettings`

/ What the user chose, as the words applications and the print portal exchange.

```foundation
struct PrintSettings
```

Implements: `Handle<PrintSettings>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PrintSettings
```

###### `Get`

```foundation
fn Get(self, key String) Option<String>
```

###### `GetBool`

```foundation
fn GetBool(self, key String, fallback bool) bool
```

###### `GetCollate`

```foundation
fn GetCollate(self) bool
```

###### `GetDouble`

```foundation
fn GetDouble(self, key String, fallback f64) f64
```

###### `GetDuplex`

```foundation
fn GetDuplex(self) PrintDuplex
```

###### `GetInt`

```foundation
fn GetInt(self, key String, fallback i32) i32
```

###### `GetNCopies`

```foundation
fn GetNCopies(self) i32
```

###### `GetNumberUp`

```foundation
fn GetNumberUp(self) i32
```

###### `GetNumberUpLayout`

```foundation
fn GetNumberUpLayout(self) NumberUpLayout
```

###### `GetOrientation`

```foundation
fn GetOrientation(self) PageOrientation
```

###### `GetPageRanges`

```foundation
fn GetPageRanges(self) List<PageRange>
```

###### `GetPageSet`

```foundation
fn GetPageSet(self) PageSet
```

###### `GetPaperSize`

```foundation
fn GetPaperSize(self) Option<Paper>
```

###### `GetPrintPages`

```foundation
fn GetPrintPages(self) PrintPages
```

###### `GetPrinter`

```foundation
fn GetPrinter(self) Option<String>
```

###### `GetQuality`

/ Returns "low", "normal", "high" or "draft".

```foundation
fn GetQuality(self) String
```

###### `GetReverse`

```foundation
fn GetReverse(self) bool
```

###### `GetScale`

```foundation
fn GetScale(self) f64
```

###### `GetUseColor`

```foundation
fn GetUseColor(self) bool
```

###### `HasKey`

```foundation
fn HasKey(self, key String) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Keys`

```foundation
fn Keys(self) List<String>
```

###### `Same`

```foundation
fn Same(self, other PrintSettings) bool
```

###### `Set`

```foundation
fn Set(self, key String, value String) void
```

###### `SetBool`

```foundation
fn SetBool(self, key String, value bool) void
```

###### `SetCollate`

```foundation
fn SetCollate(self, value bool) void
```

###### `SetDefaultSource`

```foundation
fn SetDefaultSource(self, value String) void
```

###### `SetDouble`

```foundation
fn SetDouble(self, key String, value f64) void
```

###### `SetDuplex`

```foundation
fn SetDuplex(self, value PrintDuplex) void
```

###### `SetInt`

```foundation
fn SetInt(self, key String, value i32) void
```

###### `SetMediaType`

```foundation
fn SetMediaType(self, value String) void
```

###### `SetNCopies`

```foundation
fn SetNCopies(self, value i32) void
```

###### `SetNumberUp`

```foundation
fn SetNumberUp(self, value i32) void
```

###### `SetNumberUpLayout`

```foundation
fn SetNumberUpLayout(self, value NumberUpLayout) void
```

###### `SetOrientation`

```foundation
fn SetOrientation(self, value PageOrientation) void
```

###### `SetPageRanges`

```foundation
fn SetPageRanges(self, ranges List<PageRange>) void
```

###### `SetPageSet`

```foundation
fn SetPageSet(self, value PageSet) void
```

###### `SetPaperSize`

```foundation
fn SetPaperSize(self, paper Paper) void
```

###### `SetPrintPages`

```foundation
fn SetPrintPages(self, value PrintPages) void
```

###### `SetPrinter`

```foundation
fn SetPrinter(self, value String) void
```

###### `SetQuality`

```foundation
fn SetQuality(self, value String) void
```

###### `SetReverse`

```foundation
fn SetReverse(self, value bool) void
```

###### `SetScale`

```foundation
fn SetScale(self, value f64) void
```

###### `SetUseColor`

```foundation
fn SetUseColor(self, value bool) void
```

###### `ToVariant`

/ Returns the settings as a dictionary of texts.

```foundation
fn ToVariant(self) Variant
```

###### `Unset`

```foundation
fn Unset(self, key String) void
```

#### `Printer`

```foundation
struct Printer
```

Implements: `Handle<Printer>`.

##### Methods

###### `Accepting`

```foundation
fn Accepting(self) bool
```

###### `AttentionReason`

```foundation
fn AttentionReason(self) Option<String>
```

###### `Clone`

```foundation
fn Clone(self) Printer
```

###### `DeviceUri`

```foundation
fn DeviceUri(self) String
```

###### `DisplayName`

```foundation
fn DisplayName(self) String
```

###### `HasReason`

```foundation
fn HasReason(self, prefix String) bool
```

###### `IconName`

```foundation
fn IconName(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Info`

```foundation
fn Info(self) String
```

###### `IsDefault`

```foundation
fn IsDefault(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `IsPdf`

```foundation
fn IsPdf(self) bool
```

###### `Kind`

```foundation
fn Kind(self) PrinterKind
```

###### `Location`

```foundation
fn Location(self) String
```

###### `LowSupplies`

```foundation
fn LowSupplies(self) bool
```

###### `MakeModel`

```foundation
fn MakeModel(self) String
```

###### `Markers`

```foundation
fn Markers(self) List<Marker>
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Offline`

```foundation
fn Offline(self) bool
```

###### `PrinterType`

```foundation
fn PrinterType(self) i32
```

###### `PrinterUri`

```foundation
fn PrinterUri(self) String
```

###### `QueuedJobs`

```foundation
fn QueuedJobs(self) i32
```

###### `Remote`

```foundation
fn Remote(self) bool
```

###### `Same`

```foundation
fn Same(self, other Printer) bool
```

###### `SetAccepting`

```foundation
fn SetAccepting(self, value bool) void
```

###### `SetDeviceUri`

```foundation
fn SetDeviceUri(self, value String) void
```

###### `SetInfo`

```foundation
fn SetInfo(self, value String) void
```

###### `SetIsDefault`

```foundation
fn SetIsDefault(self, value bool) void
```

###### `SetLocation`

```foundation
fn SetLocation(self, value String) void
```

###### `SetMakeModel`

```foundation
fn SetMakeModel(self, value String) void
```

###### `SetMarkers`

```foundation
fn SetMarkers(self, value List<Marker>) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetPrinterType`

```foundation
fn SetPrinterType(self, value i32) void
```

###### `SetPrinterUri`

```foundation
fn SetPrinterUri(self, value String) void
```

###### `SetQueuedJobs`

```foundation
fn SetQueuedJobs(self, value i32) void
```

###### `SetRemote`

```foundation
fn SetRemote(self, value bool) void
```

###### `SetShared`

```foundation
fn SetShared(self, value bool) void
```

###### `SetState`

```foundation
fn SetState(self, value i32) void
```

###### `SetStateMessage`

```foundation
fn SetStateMessage(self, value String) void
```

###### `SetStateReasons`

```foundation
fn SetStateReasons(self, value List<String>) void
```

###### `SetTemporary`

```foundation
fn SetTemporary(self, value bool) void
```

###### `Shared`

```foundation
fn Shared(self) bool
```

###### `State`

```foundation
fn State(self) i32
```

###### `StateMessage`

```foundation
fn StateMessage(self) String
```

###### `StateReasons`

```foundation
fn StateReasons(self) List<String>
```

###### `Status`

```foundation
fn Status(self) PrinterStatus
```

###### `StatusText`

```foundation
fn StatusText(self) String
```

###### `Temporary`

```foundation
fn Temporary(self) bool
```

#### `PrinterBackend`

```foundation
struct PrinterBackend
```

Implements: `Handle<PrinterBackend>`.

##### Methods

###### `AddDiscovered`

```foundation
fn AddDiscovered(self, device DiscoveredPrinter, name String) Result<bool, Fault>
```

###### `AddPrinter`

```foundation
fn AddPrinter(self, name String, uri String, info String, location String, driver Option<String>) Result<bool, Fault>
```

###### `AsCupsBackend`

```foundation
fn AsCupsBackend(self) CupsBackend
```

###### `AsTorchioBackend`

```foundation
fn AsTorchioBackend(self) TorchioBackend
```

###### `Can`

```foundation
fn Can(self, feature i32) bool
```

###### `CancelJob`

```foundation
fn CancelJob(self, jobId i32) Result<bool, Fault>
```

###### `Capabilities`

```foundation
fn Capabilities(self, name String) Result<PrinterCapabilities, Fault>
```

###### `Clone`

```foundation
fn Clone(self) PrinterBackend
```

###### `DefaultPrinter`

```foundation
fn DefaultPrinter(self) Option<String>
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `Discover`

```foundation
fn Discover(self, cancellable Cancellable) Result<List<DiscoveredPrinter>, Fault>
```

###### `EmitPrintersChanged`

```foundation
fn EmitPrintersChanged(self) void
```

###### `Features`

```foundation
fn Features(self) i32
```

###### `FillMarkers`

```foundation
fn FillMarkers(self, p Printer) void
```

###### `ForgetPrintersChanged`

```foundation
fn ForgetPrintersChanged(self, id u64) void
```

###### `GetPrinter`

```foundation
fn GetPrinter(self, name String) Result<Printer, Fault>
```

###### `HoldJob`

```foundation
fn HoldJob(self, jobId i32) Result<bool, Fault>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `IsCupsBackend`

```foundation
fn IsCupsBackend(self) bool
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `IsTorchioBackend`

```foundation
fn IsTorchioBackend(self) bool
```

###### `JobOperation`

```foundation
fn JobOperation(self, op IppOperation, jobId i32) Result<bool, Fault>
```

###### `LegacyDrivers`

```foundation
fn LegacyDrivers(self) Result<List<LegacyDriver>, Fault>
```

###### `ListJobs`

```foundation
fn ListJobs(self, printer Option<String>, completed bool) Result<List<JobInfo>, Fault>
```

###### `ListPrinters`

```foundation
fn ListPrinters(self) Result<List<Printer>, Fault>
```

###### `OnPrintersChanged`

```foundation
fn OnPrintersChanged(self, $handler fn() void) u64
```

###### `Probe`

```foundation
fn Probe(self, uri String) Result<IppGroup, Fault>
```

###### `ReleaseJob`

```foundation
fn ReleaseJob(self, jobId i32) Result<bool, Fault>
```

###### `RemovePrinter`

```foundation
fn RemovePrinter(self, name String) Result<bool, Fault>
```

###### `Same`

```foundation
fn Same(self, other PrinterBackend) bool
```

###### `SetDefault`

```foundation
fn SetDefault(self, name String) Result<bool, Fault>
```

###### `SetDefaultOptions`

```foundation
fn SetDefaultOptions(self, name String, options JobOptions) Result<bool, Fault>
```

###### `SetInfo`

```foundation
fn SetInfo(self, name String, info String, location String) Result<bool, Fault>
```

###### `SetPaused`

```foundation
fn SetPaused(self, name String, paused bool) Result<bool, Fault>
```

###### `SetShared`

```foundation
fn SetShared(self, name String, shared bool) Result<bool, Fault>
```

###### `Submit`

```foundation
fn Submit(self, printer String, document String, title String, options JobOptions, caps PrinterCapabilities, formatValue String) Result<i32, Fault>
```

#### `PrinterCapabilities`

```foundation
struct PrinterCapabilities
```

Implements: `Handle<PrinterCapabilities>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PrinterCapabilities
```

###### `ColorDefault`

```foundation
fn ColorDefault(self) String
```

###### `ColorModes`

```foundation
fn ColorModes(self) List<String>
```

###### `CopiesMax`

```foundation
fn CopiesMax(self) i32
```

###### `Extras`

```foundation
fn Extras(self) List<ExtraOption>
```

###### `FindMedia`

```foundation
fn FindMedia(self, keyword String) MediaSize
```

###### `Formats`

```foundation
fn Formats(self) List<String>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `MarginsMm100`

```foundation
fn MarginsMm100(self) List<i32>
```

###### `Media`

```foundation
fn Media(self) List<MediaSize>
```

###### `MediaDefault`

```foundation
fn MediaDefault(self) String
```

###### `MediaTypeDefault`

```foundation
fn MediaTypeDefault(self) String
```

###### `MediaTypes`

```foundation
fn MediaTypes(self) List<String>
```

###### `OutputBins`

```foundation
fn OutputBins(self) List<String>
```

###### `Qualities`

```foundation
fn Qualities(self) List<i32>
```

###### `QualityDefault`

```foundation
fn QualityDefault(self) i32
```

###### `Same`

```foundation
fn Same(self, other PrinterCapabilities) bool
```

###### `SetColorDefault`

```foundation
fn SetColorDefault(self, value String) void
```

###### `SetColorModes`

```foundation
fn SetColorModes(self, value List<String>) void
```

###### `SetCopiesMax`

```foundation
fn SetCopiesMax(self, value i32) void
```

###### `SetExtras`

```foundation
fn SetExtras(self, value List<ExtraOption>) void
```

###### `SetFormats`

```foundation
fn SetFormats(self, value List<String>) void
```

###### `SetMarginsMm100`

```foundation
fn SetMarginsMm100(self, value List<i32>) void
```

###### `SetMedia`

```foundation
fn SetMedia(self, value List<MediaSize>) void
```

###### `SetMediaDefault`

```foundation
fn SetMediaDefault(self, value String) void
```

###### `SetMediaTypeDefault`

```foundation
fn SetMediaTypeDefault(self, value String) void
```

###### `SetMediaTypes`

```foundation
fn SetMediaTypes(self, value List<String>) void
```

###### `SetOutputBins`

```foundation
fn SetOutputBins(self, value List<String>) void
```

###### `SetQualities`

```foundation
fn SetQualities(self, value List<i32>) void
```

###### `SetQualityDefault`

```foundation
fn SetQualityDefault(self, value i32) void
```

###### `SetSides`

```foundation
fn SetSides(self, value List<String>) void
```

###### `SetSidesDefault`

```foundation
fn SetSidesDefault(self, value String) void
```

###### `SetSourceDefault`

```foundation
fn SetSourceDefault(self, value String) void
```

###### `SetSources`

```foundation
fn SetSources(self, value List<String>) void
```

###### `Sides`

```foundation
fn Sides(self) List<String>
```

###### `SidesDefault`

```foundation
fn SidesDefault(self) String
```

###### `SourceDefault`

```foundation
fn SourceDefault(self) String
```

###### `Sources`

```foundation
fn Sources(self) List<String>
```

###### `SupportsColor`

```foundation
fn SupportsColor(self) bool
```

###### `SupportsDuplex`

```foundation
fn SupportsDuplex(self) bool
```

#### `PrinterCard`

```foundation
struct PrinterCard
```

Implements: `Handle<PrinterCard>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) PrinterCard
```

###### `DefaultStar`

```foundation
fn DefaultStar(self) Image
```

###### `Dot`

```foundation
fn Dot(self) Box
```

###### `Icon`

```foundation
fn Icon(self) Image
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Inks`

```foundation
fn Inks(self) InkLevels
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Location`

```foundation
fn Location(self) Label
```

###### `NameLabel`

```foundation
fn NameLabel(self) Label
```

###### `Printer`

```foundation
fn Printer(self) Printer
```

###### `Same`

```foundation
fn Same(self, other PrinterCard) bool
```

###### `SetDefaultStar`

```foundation
fn SetDefaultStar(self, value Image) void
```

###### `SetDot`

```foundation
fn SetDot(self, value Box) void
```

###### `SetIcon`

```foundation
fn SetIcon(self, value Image) void
```

###### `SetInks`

```foundation
fn SetInks(self, value InkLevels) void
```

###### `SetLocation`

```foundation
fn SetLocation(self, value Label) void
```

###### `SetNameLabel`

```foundation
fn SetNameLabel(self, value Label) void
```

###### `SetPrinter`

```foundation
fn SetPrinter(self, value Printer) void
```

###### `SetStatusLabel`

```foundation
fn SetStatusLabel(self, value Label) void
```

###### `StatusLabel`

```foundation
fn StatusLabel(self) Label
```

###### `Update`

```foundation
fn Update(self, p Printer) void
```

#### `PrinterPicker`

```foundation
struct PrinterPicker
```

Implements: `Handle<PrinterPicker>`.

##### Methods

###### `ApplyPrinters`

```foundation
fn ApplyPrinters(self, printers List<Printer>, selectedName Option<String>) void
```

###### `Button`

```foundation
fn Button(self) Button
```

###### `Cards`

```foundation
fn Cards(self) List<PrinterCard>
```

###### `Choose`

```foundation
fn Choose(self, p Printer) void
```

###### `Clone`

```foundation
fn Clone(self) PrinterPicker
```

###### `CurrentBox`

```foundation
fn CurrentBox(self) Box
```

###### `CurrentCard`

```foundation
fn CurrentCard(self) PrinterCard
```

###### `CurrentName`

```foundation
fn CurrentName(self) String
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `Discover`

```foundation
fn Discover(self, head Box) void
```

###### `Discovered`

```foundation
fn Discovered(self) bool
```

###### `DiscoveryEnabled`

```foundation
fn DiscoveryEnabled(self) bool
```

###### `EmitAddRequested`

```foundation
fn EmitAddRequested(self, device DiscoveredPrinter) void
```

###### `EmitSelected`

```foundation
fn EmitSelected(self, printer Printer) void
```

###### `ForgetAddRequested`

```foundation
fn ForgetAddRequested(self, id u64) void
```

###### `ForgetSelected`

```foundation
fn ForgetSelected(self, id u64) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `List`

```foundation
fn List(self) ListBox
```

###### `Nearby`

```foundation
fn Nearby(self) ListBox
```

###### `NearbySpinner`

```foundation
fn NearbySpinner(self) Spinner
```

###### `NearbyTitle`

```foundation
fn NearbyTitle(self) Label
```

###### `OnAddRequested`

```foundation
fn OnAddRequested(self, $handler fn(DiscoveredPrinter) void) u64
```

###### `OnSelected`

```foundation
fn OnSelected(self, $handler fn(Printer) void) u64
```

###### `Popover`

```foundation
fn Popover(self) Popover
```

###### `Printers`

```foundation
fn Printers(self) List<Printer>
```

###### `RefreshPrinter`

```foundation
fn RefreshPrinter(self, p Printer) void
```

###### `Same`

```foundation
fn Same(self, other PrinterPicker) bool
```

###### `Scroller`

```foundation
fn Scroller(self) ScrolledWindow
```

###### `SetButton`

```foundation
fn SetButton(self, value Button) void
```

###### `SetCurrentBox`

```foundation
fn SetCurrentBox(self, value Box) void
```

###### `SetCurrentCard`

```foundation
fn SetCurrentCard(self, value PrinterCard) void
```

###### `SetCurrentName`

```foundation
fn SetCurrentName(self, value String) void
```

###### `SetDiscovered`

```foundation
fn SetDiscovered(self, value bool) void
```

###### `SetDiscoveryEnabled`

```foundation
fn SetDiscoveryEnabled(self, value bool) void
```

###### `SetList`

```foundation
fn SetList(self, value ListBox) void
```

###### `SetNearby`

```foundation
fn SetNearby(self, value ListBox) void
```

###### `SetNearbySpinner`

```foundation
fn SetNearbySpinner(self, value Spinner) void
```

###### `SetNearbyTitle`

```foundation
fn SetNearbyTitle(self, value Label) void
```

###### `SetPopover`

```foundation
fn SetPopover(self, value Popover) void
```

###### `SetPrinters`

```foundation
fn SetPrinters(self, value List<Printer>) void
```

###### `SetScroller`

```foundation
fn SetScroller(self, value ScrolledWindow) void
```

###### `ShowCurrent`

```foundation
fn ShowCurrent(self, p Printer) void
```

#### `RenderPageFunc`

```foundation
struct RenderPageFunc
```

Implements: `Handle<RenderPageFunc>`.

##### Methods

###### `Call`

```foundation
fn Call(self, cr Canvas, page i32, formatValue PageFormat) void
```

###### `Clone`

```foundation
fn Clone(self) RenderPageFunc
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
fn Same(self, other RenderPageFunc) bool
```

#### `SampleSource`

```foundation
struct SampleSource
```

Implements: `Handle<SampleSource>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) SampleSource
```

###### `Format`

```foundation
fn Format(self) PageFormat
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Paginate`

```foundation
fn Paginate(self, formatValue PageFormat) Result<i32, Fault>
```

###### `RenderPage`

```foundation
fn RenderPage(self, cr Canvas, index i32) void
```

###### `Same`

```foundation
fn Same(self, other SampleSource) bool
```

###### `SetFormat`

```foundation
fn SetFormat(self, value PageFormat) void
```

#### `SheetRenderer`

```foundation
struct SheetRenderer
```

Implements: `Handle<SheetRenderer>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) SheetRenderer
```

###### `DrawPageDecorations`

```foundation
fn DrawPageDecorations(self, cr Canvas, page i32) void
```

###### `DrawSide`

```foundation
fn DrawSide(self, cr Canvas, side SheetSide, preview bool) void
```

###### `DrawWatermark`

```foundation
fn DrawWatermark(self, cr Canvas, side SheetSide) void
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Options`

```foundation
fn Options(self) JobOptions
```

###### `Same`

```foundation
fn Same(self, other SheetRenderer) bool
```

###### `SetOptions`

```foundation
fn SetOptions(self, value JobOptions) void
```

###### `SetSource`

```foundation
fn SetSource(self, value PageSource) void
```

###### `SetTotalPages`

```foundation
fn SetTotalPages(self, value i32) void
```

###### `SetWhen`

```foundation
fn SetWhen(self, value DateTime) void
```

###### `Source`

```foundation
fn Source(self) PageSource
```

###### `TotalPages`

```foundation
fn TotalPages(self) i32
```

###### `When`

```foundation
fn When(self) DateTime
```

###### `WritePdf`

```foundation
fn WritePdf(self, path String, sides List<SheetSide>) Result<bool, Fault>
```

###### `WritePng`

```foundation
fn WritePng(self, path String, sides List<SheetSide>, dpi f64) Result<List<String>, Fault>
```

#### `SheetSide`

```foundation
struct SheetSide
```

Implements: `Handle<SheetSide>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) SheetSide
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

###### `Placements`

```foundation
fn Placements(self) List<Placement>
```

###### `Same`

```foundation
fn Same(self, other SheetSide) bool
```

###### `SetHeight`

```foundation
fn SetHeight(self, value f64) void
```

###### `SetPlacements`

```foundation
fn SetPlacements(self, value List<Placement>) void
```

###### `SetWidth`

```foundation
fn SetWidth(self, value f64) void
```

###### `Width`

```foundation
fn Width(self) f64
```

#### `SheetView`

```foundation
struct SheetView
```

Implements: `Handle<SheetView>`.

##### Methods

###### `Cache`

```foundation
fn Cache(self) Picture
```

###### `CacheH`

```foundation
fn CacheH(self) i32
```

###### `CacheScale`

```foundation
fn CacheScale(self) i32
```

###### `CacheW`

```foundation
fn CacheW(self) i32
```

###### `Clone`

```foundation
fn Clone(self) SheetView
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `EmitNotice`

```foundation
fn EmitNotice(self, property String) void
```

###### `ForgetNotice`

```foundation
fn ForgetNotice(self, id u64) void
```

###### `GetRequestMode`

```foundation
fn GetRequestMode(self) SizeRequestMode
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
fn Measure(self, orientation Orientation, forSize i32, &minimum i32, &natural i32, &minimumBaseline i32, &naturalBaseline i32) void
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

###### `Refresh`

```foundation
fn Refresh(self) void
```

###### `Renderer`

```foundation
fn Renderer(self) SheetRenderer
```

###### `Same`

```foundation
fn Same(self, other SheetView) bool
```

###### `SetCache`

```foundation
fn SetCache(self, value Picture) void
```

###### `SetCacheH`

```foundation
fn SetCacheH(self, value i32) void
```

###### `SetCacheScale`

```foundation
fn SetCacheScale(self, value i32) void
```

###### `SetCacheW`

```foundation
fn SetCacheW(self, value i32) void
```

###### `SetRenderer`

```foundation
fn SetRenderer(self, value SheetRenderer) void
```

###### `SetSide`

```foundation
fn SetSide(self, value SheetSide) void
```

###### `SetThumbnail`

```foundation
fn SetThumbnail(self, value bool) void
```

###### `SetZoom`

```foundation
fn SetZoom(self, value f64) void
```

###### `SheetRect`

```foundation
fn SheetRect(self, &x f64, &y f64, &w f64, &h f64) void
```

###### `Side`

```foundation
fn Side(self) SheetSide
```

###### `Snapshot`

```foundation
fn Snapshot(self, snapshot Snapshot) void
```

###### `Thumbnail`

```foundation
fn Thumbnail(self) bool
```

###### `Zoom`

```foundation
fn Zoom(self) f64
```

#### `Slice`

```foundation
struct Slice
```

Fields:

- `Paragraph i32`
- `FirstLine i32`
- `LastLine i32`
- `Y f64`

#### `SnapshotSource`

```foundation
struct SnapshotSource
```

Implements: `Handle<SnapshotSource>`.

##### Methods

###### `Base`

/ Returns the source as any code that prints takes it.

```foundation
fn Base(self) PageSource
```

###### `Clone`

```foundation
fn Clone(self) SnapshotSource
```

###### `Cuts`

```foundation
fn Cuts(self) List<i32>
```

###### `Format`

```foundation
fn Format(self) PageFormat
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Paginate`

```foundation
fn Paginate(self, formatValue PageFormat) Result<i32, Fault>
```

###### `PixelsPerPoint`

```foundation
fn PixelsPerPoint(self) f64
```

###### `RenderPage`

```foundation
fn RenderPage(self, cr Canvas, index i32) void
```

###### `RenderStrip`

```foundation
fn RenderStrip(self, cssWidth i32, resolution f64) Result<Picture, Fault>
```

###### `Resolution`

```foundation
fn Resolution(self) f64
```

###### `RouteRenderStrip`

/ Lets a subclass draw the whole document as one strip, some pixels of a style sheet wide.

```foundation
fn RouteRenderStrip(self, $call fn(SnapshotSource, i32, f64) Result<Picture, Fault>) void
```

###### `Same`

```foundation
fn Same(self, other SnapshotSource) bool
```

###### `Serial`

```foundation
fn Serial(self) i32
```

###### `SetCuts`

```foundation
fn SetCuts(self, value List<i32>) void
```

###### `SetFormat`

```foundation
fn SetFormat(self, value PageFormat) void
```

###### `SetPixelsPerPoint`

```foundation
fn SetPixelsPerPoint(self, value f64) void
```

###### `SetResolution`

```foundation
fn SetResolution(self, value f64) void
```

###### `SetSerial`

```foundation
fn SetSerial(self, value i32) void
```

###### `SetSlices`

```foundation
fn SetSlices(self, value Map<i32, Picture>) void
```

###### `SetStrip`

```foundation
fn SetStrip(self, value Picture) void
```

###### `Slices`

```foundation
fn Slices(self) Map<i32, Picture>
```

###### `Strip`

```foundation
fn Strip(self) Picture
```

#### `SourceFunc`

```foundation
struct SourceFunc
```

Implements: `Handle<SourceFunc>`.

##### Methods

###### `Call`

```foundation
fn Call(self) bool
```

###### `Clone`

```foundation
fn Clone(self) SourceFunc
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
fn Same(self, other SourceFunc) bool
```

#### `TextBufferSource`

```foundation
struct TextBufferSource
```

Implements: `Handle<TextBufferSource>`.

##### Methods

###### `AddTagAttrs`

```foundation
fn AddTagAttrs(self, list TextAttributes, style TextTagStyle, a u32, b u32) void
```

###### `Base`

/ Returns the source as any code that prints takes it.

```foundation
fn Base(self) PageSource
```

###### `Buffer`

```foundation
fn Buffer(self) TextBuffer
```

###### `BuildParagraph`

```foundation
fn BuildParagraph(self, cr Canvas, start TextIter, end TextIter, width f64) Paragraph
```

###### `Clone`

```foundation
fn Clone(self) TextBufferSource
```

###### `Flow`

```foundation
fn Flow(self) void
```

###### `Font`

```foundation
fn Font(self) String
```

###### `Format`

```foundation
fn Format(self) PageFormat
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `Insert`

```foundation
fn Insert(self, list TextAttributes, attr Attribute, a u32, b u32) void
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Pages`

```foundation
fn Pages(self) List<List<Slice>>
```

###### `Paginate`

```foundation
fn Paginate(self, formatValue PageFormat) Result<i32, Fault>
```

###### `Paragraphs`

```foundation
fn Paragraphs(self) List<Paragraph>
```

###### `RenderPage`

```foundation
fn RenderPage(self, cr Canvas, index i32) void
```

###### `Same`

```foundation
fn Same(self, other TextBufferSource) bool
```

###### `SetBuffer`

```foundation
fn SetBuffer(self, value TextBuffer) void
```

###### `SetFont`

```foundation
fn SetFont(self, value String) void
```

###### `SetFormat`

```foundation
fn SetFormat(self, value PageFormat) void
```

###### `SetPages`

```foundation
fn SetPages(self, value List<List<Slice>>) void
```

###### `SetParagraphs`

```foundation
fn SetParagraphs(self, value List<Paragraph>) void
```

#### `TorchioBackend`

```foundation
struct TorchioBackend
```

Implements: `Handle<TorchioBackend>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) TorchioBackend
```

###### `Features`

```foundation
fn Features(self) i32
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

###### `LegacyDrivers`

```foundation
fn LegacyDrivers(self) Result<List<LegacyDriver>, Fault>
```

###### `Same`

```foundation
fn Same(self, other TorchioBackend) bool
```

###### `SetShared`

```foundation
fn SetShared(self, name String, shared bool) Result<bool, Fault>
```

### Enums

#### `DialogResult`

```foundation
enum DialogResult
```

Variants:

- `Cancelled`
- `Printed`
- `Saved`
- `Applied`

#### `Duplex`

```foundation
enum Duplex
```

Variants:

- `OneSided`
- `LongEdge`
- `ShortEdge`

#### `ExtraKind`

```foundation
enum ExtraKind
```

Variants:

- `Switch`
- `Choice`
- `Number`
- `Note`

#### `IppOperation`

```foundation
enum IppOperation
```

Variants:

- `PrintJob`
- `ValidateJob`
- `CreateJob`
- `SendDocument`
- `CancelJob`
- `GetJobAttributes`
- `GetJobs`
- `GetPrinterAttributes`
- `HoldJob`
- `ReleaseJob`
- `RestartJob`
- `PausePrinter`
- `ResumePrinter`
- `PurgeJobs`
- `CupsGetDefault`
- `CupsGetPrinters`
- `CupsAddModifyPrinter`
- `CupsDeletePrinter`
- `CupsAcceptJobs`
- `CupsRejectJobs`
- `CupsSetDefault`
- `CupsGetDevices`

#### `JobState`

```foundation
enum JobState
```

Variants:

- `Pending`
- `Held`
- `Processing`
- `Stopped`
- `Canceled`
- `Aborted`
- `Completed`

#### `MarginsMode`

```foundation
enum MarginsMode
```

Variants:

- `Default`
- `None`
- `Minimum`
- `Custom`

#### `NumberUpLayout`

/ The order of several pages on one sheet: the first two letters say how the first row runs.

```foundation
enum NumberUpLayout
```

Variants:

- `Lrtb`
- `Lrbt`
- `Rltb`
- `Rlbt`
- `Tblr`
- `Tbrl`
- `Btlr`
- `Btrl`

#### `NupOrder`

```foundation
enum NupOrder
```

Variants:

- `LeftRightTopBottom`
- `RightLeftTopBottom`
- `TopBottomLeftRight`
- `TopBottomRightLeft`

#### `OutputFormat`

```foundation
enum OutputFormat
```

Variants:

- `Pdf`
- `Png`

#### `PageOrientation`

/ How a page lies on the paper.

```foundation
enum PageOrientation
```

Variants:

- `Portrait`
- `Landscape`
- `ReversePortrait`
- `ReverseLandscape`

#### `PageSet`

```foundation
enum PageSet
```

Variants:

- `All`
- `Odd`
- `Even`

#### `PrintDuplex`

/ Which way the second side of a sheet is turned.

```foundation
enum PrintDuplex
```

Variants:

- `Simplex`
- `Horizontal`
- `Vertical`

#### `PrintOperationResult`

/ How a print run ended.

```foundation
enum PrintOperationResult
```

Variants:

- `Error`
- `Apply`
- `Cancel`
- `InProgress`

#### `PrintPages`

/ Which pages the user wants.

```foundation
enum PrintPages
```

Variants:

- `All`
- `Current`
- `Selection`
- `Ranges`

#### `PrinterKind`

```foundation
enum PrinterKind
```

Variants:

- `Generic`
- `Laser`
- `Inkjet`
- `Label`
- `Printer3d`
- `Multifunction`
- `Network`
- `Pdf`

#### `PrinterStatus`

```foundation
enum PrinterStatus
```

Variants:

- `Ready`
- `Printing`
- `Paused`
- `Offline`
- `Attention`
- `Rejecting`

#### `RangeMode`

```foundation
enum RangeMode
```

Variants:

- `All`
- `Current`
- `Selection`
- `Custom`

#### `ScaleMode`

```foundation
enum ScaleMode
```

Variants:

- `Fit`
- `Actual`
- `Custom`

### Functions

#### `AppIdentifier`

/ Names the application whose print settings are kept.

```foundation
fn AppIdentifier() String
```

#### `BestMatch`

```foundation
fn BestMatch(wanted String, available List<MediaSize>) Option<String>
```

#### `Booklet`

```foundation
fn Booklet(pages List<i32>, spec LayoutSpec) List<SheetSide>
```

#### `BookletOrder`

```foundation
fn BookletOrder(nPages i32) List<i32>
```

#### `BuildPageSource`

/ Runs the constructor of the base class.

```foundation
fn BuildPageSource(made PageSource) void
```

#### `BuildSnapshotSource`

/ Runs the constructor of the base class.

```foundation
fn BuildSnapshotSource(made SnapshotSource) void
```

#### `CellPosition`

```foundation
fn CellPosition(k i32, cols i32, rows i32, order NupOrder, &colValue i32, &row i32) void
```

#### `Common`

```foundation
fn Common() List<String>
```

#### `CustomPaper`

/ Makes a paper of any size.

```foundation
fn CustomPaper(name String, displayName String, width f64, height f64) Paper
```

#### `DefaultKeyword`

```foundation
fn DefaultKeyword() String
```

#### `DialogResultOf`

/ Returns the value with a number, or the first one.

```foundation
fn DialogResultOf(value i32) DialogResult
```

#### `DuplexFromKeyword`

```foundation
fn DuplexFromKeyword(k String) Duplex
```

#### `DuplexOf`

/ Returns the value with a number, or the first one.

```foundation
fn DuplexOf(value i32) Duplex
```

#### `ExpandTemplate`

```foundation
fn ExpandTemplate(template String, title String, page i32, pages i32, whenValue DateTime) String
```

#### `ExtraKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn ExtraKindOf(value i32) ExtraKind
```

#### `Format`

```foundation
fn Format(pages List<i32>) String
```

#### `FreshPageSource`

/ Makes the base of a source defined in another package; its routes say what it does.

```foundation
fn FreshPageSource() PageSource
```

#### `FreshSnapshotSource`

/ Makes the base of a snapshot source defined in another package.

```foundation
fn FreshSnapshotSource() SnapshotSource
```

#### `FromKeyword`

```foundation
fn FromKeyword(keyword String) MediaSize
```

#### `Grid`

```foundation
fn Grid(n i32, sheetW f64, sheetH f64, pageW f64, pageH f64, &cols i32, &rows i32, &rotated bool) void
```

#### `Humanize`

```foundation
fn Humanize(keyword String) String
```

#### `Impose`

```foundation
fn Impose(pages List<i32>, spec LayoutSpec) List<SheetSide>
```

#### `IppOperationOf`

/ Returns the value with a number, or the first one.

```foundation
fn IppOperationOf(value i32) IppOperation
```

#### `IppRequestServer`

```foundation
fn IppRequestServer() String
```

#### `JobOptionsTransient`

```foundation
fn JobOptionsTransient() List<String>
```

#### `JobStateOf`

/ Returns the value with a number, or the first one.

```foundation
fn JobStateOf(value i32) JobState
```

#### `JobWatcherGetDefault`

```foundation
fn JobWatcherGetDefault() JobWatcher
```

#### `JobWatcherInstance`

```foundation
fn JobWatcherInstance() JobWatcher
```

#### `JobWatcherServiceId`

```foundation
fn JobWatcherServiceId() String
```

#### `JobWatcherServicePath`

```foundation
fn JobWatcherServicePath() String
```

#### `KeywordForPaper`

```foundation
fn KeywordForPaper(paper Paper) String
```

#### `Label`

```foundation
fn Label(keyword String, widthMm f64, heightMm f64) String
```

#### `MarginsModeOf`

/ Returns the value with a number, or the first one.

```foundation
fn MarginsModeOf(value i32) MarginsMode
```

#### `NewCallbackSource`

```foundation
fn NewCallbackSource(title String, paginate PaginateFunc, render RenderPageFunc) CallbackSource
```

#### `NewCupsBackend`

```foundation
fn NewCupsBackend() CupsBackend
```

#### `NewDiscoveredPrinter`

```foundation
fn NewDiscoveredPrinter() DiscoveredPrinter
```

#### `NewExtraOption`

```foundation
fn NewExtraOption(name String) ExtraOption
```

#### `NewExtraOptions`

```foundation
fn NewExtraOptions(title String, description String) ExtraOptions
```

#### `NewExtraSetting`

```foundation
fn NewExtraSetting(key String, kind ExtraKind, title String) ExtraSetting
```

#### `NewInkBar`

```foundation
fn NewInkBar(marker Marker, large bool) InkBar
```

#### `NewInkLevels`

```foundation
fn NewInkLevels(large bool) InkLevels
```

#### `NewIppGroup`

```foundation
fn NewIppGroup(valueValue Variant) IppGroup
```

#### `NewIppGroupFromDict`

```foundation
fn NewIppGroupFromDict(valueValue Variant) IppGroup
```

#### `NewIppRequest`

```foundation
fn NewIppRequest(operation IppOperation) IppRequest
```

#### `NewIppResponse`

```foundation
fn NewIppResponse(reply Variant) IppResponse
```

#### `NewJobInfo`

```foundation
fn NewJobInfo() JobInfo
```

#### `NewJobOptions`

```foundation
fn NewJobOptions() JobOptions
```

#### `NewJobWatcher`

```foundation
fn NewJobWatcher() JobWatcher
```

#### `NewLayoutSpec`

```foundation
fn NewLayoutSpec() LayoutSpec
```

#### `NewLegacyDriver`

```foundation
fn NewLegacyDriver() LegacyDriver
```

#### `NewMarker`

```foundation
fn NewMarker() Marker
```

#### `NewMediaSize`

```foundation
fn NewMediaSize(keyword String, widthMm f64, heightMm f64) MediaSize
```

#### `NewOperationFactory`

```foundation
fn NewOperationFactory($run fn() PrintOperation) OperationFactory
```

#### `NewOperationSource`

```foundation
fn NewOperationSource(op PrintOperation, parent Option<Window>) OperationSource
```

#### `NewOperationSourceWithFactory`

```foundation
fn NewOperationSourceWithFactory(factory OperationFactory, parent Option<Window>) OperationSource
```

#### `NewPageFormat`

```foundation
fn NewPageFormat() PageFormat
```

#### `NewPageRanges`

/ A paper size; distances are in millimetres.
/ Makes an empty list of page ranges.

```foundation
fn NewPageRanges() List<PageRange>
```

#### `NewPageSetup`

/ Makes a setup with the default paper, upright, with margins of a quarter of an inch.

```foundation
fn NewPageSetup() PageSetup
```

#### `NewPageSetupDialog`

```foundation
fn NewPageSetupDialog(parent Option<Window>, initial JobOptions) PageSetupDialog
```

#### `NewPaginateFunc`

```foundation
fn NewPaginateFunc($run fn(PageFormat) i32) PaginateFunc
```

#### `NewParagraph`

```foundation
fn NewParagraph() Paragraph
```

#### `NewPresetStore`

```foundation
fn NewPresetStore(path String) PresetStore
```

#### `NewPreviewStage`

```foundation
fn NewPreviewStage() PreviewStage
```

#### `NewPrintDialog`

```foundation
fn NewPrintDialog(parent Option<Window>, source PageSource, initial JobOptions, appId String) PrintDialog
```

#### `NewPrintOperation`

```foundation
fn NewPrintOperation() PrintOperation
```

#### `NewPrintSettings`

```foundation
fn NewPrintSettings() PrintSettings
```

#### `NewPrinter`

```foundation
fn NewPrinter() Printer
```

#### `NewPrinterCapabilities`

```foundation
fn NewPrinterCapabilities() PrinterCapabilities
```

#### `NewPrinterCard`

```foundation
fn NewPrinterCard(printer Printer, iconSize i32) PrinterCard
```

#### `NewPrinterPicker`

```foundation
fn NewPrinterPicker() PrinterPicker
```

#### `NewRenderPageFunc`

```foundation
fn NewRenderPageFunc($run fn(Canvas, i32, PageFormat) void) RenderPageFunc
```

#### `NewSampleSource`

```foundation
fn NewSampleSource() SampleSource
```

#### `NewSheetRenderer`

```foundation
fn NewSheetRenderer(source PageSource, options JobOptions) SheetRenderer
```

#### `NewSheetSide`

```foundation
fn NewSheetSide() SheetSide
```

#### `NewSheetView`

```foundation
fn NewSheetView(thumbnail bool) SheetView
```

#### `NewSourceFunc`

```foundation
fn NewSourceFunc($run fn() bool) SourceFunc
```

#### `NewTextBufferSource`

```foundation
fn NewTextBufferSource(buffer TextBuffer, title String) TextBufferSource
```

#### `NewTorchioBackend`

```foundation
fn NewTorchioBackend() TorchioBackend
```

#### `NoCallbackSource`

```foundation
fn NoCallbackSource() CallbackSource
```

#### `NoCupsBackend`

```foundation
fn NoCupsBackend() CupsBackend
```

#### `NoDiscoveredPrinter`

```foundation
fn NoDiscoveredPrinter() DiscoveredPrinter
```

#### `NoExtraOption`

```foundation
fn NoExtraOption() ExtraOption
```

#### `NoExtraOptions`

```foundation
fn NoExtraOptions() ExtraOptions
```

#### `NoExtraSetting`

```foundation
fn NoExtraSetting() ExtraSetting
```

#### `NoInkBar`

```foundation
fn NoInkBar() InkBar
```

#### `NoInkLevels`

```foundation
fn NoInkLevels() InkLevels
```

#### `NoIppGroup`

```foundation
fn NoIppGroup() IppGroup
```

#### `NoIppRequest`

```foundation
fn NoIppRequest() IppRequest
```

#### `NoIppResponse`

```foundation
fn NoIppResponse() IppResponse
```

#### `NoJobInfo`

```foundation
fn NoJobInfo() JobInfo
```

#### `NoJobOptions`

```foundation
fn NoJobOptions() JobOptions
```

#### `NoJobWatcher`

```foundation
fn NoJobWatcher() JobWatcher
```

#### `NoLayoutSpec`

```foundation
fn NoLayoutSpec() LayoutSpec
```

#### `NoLegacyDriver`

```foundation
fn NoLegacyDriver() LegacyDriver
```

#### `NoMarker`

```foundation
fn NoMarker() Marker
```

#### `NoMediaSize`

```foundation
fn NoMediaSize() MediaSize
```

#### `NoOperationFactory`

```foundation
fn NoOperationFactory() OperationFactory
```

#### `NoOperationSource`

```foundation
fn NoOperationSource() OperationSource
```

#### `NoPageFormat`

```foundation
fn NoPageFormat() PageFormat
```

#### `NoPageSetup`

```foundation
fn NoPageSetup() PageSetup
```

#### `NoPageSetupDialog`

```foundation
fn NoPageSetupDialog() PageSetupDialog
```

#### `NoPageSource`

```foundation
fn NoPageSource() PageSource
```

#### `NoPaginateFunc`

```foundation
fn NoPaginateFunc() PaginateFunc
```

#### `NoParagraph`

```foundation
fn NoParagraph() Paragraph
```

#### `NoPresetStore`

```foundation
fn NoPresetStore() PresetStore
```

#### `NoPreviewStage`

```foundation
fn NoPreviewStage() PreviewStage
```

#### `NoPrintDialog`

```foundation
fn NoPrintDialog() PrintDialog
```

#### `NoPrintOperation`

```foundation
fn NoPrintOperation() PrintOperation
```

#### `NoPrintSettings`

```foundation
fn NoPrintSettings() PrintSettings
```

#### `NoPrinter`

```foundation
fn NoPrinter() Printer
```

#### `NoPrinterBackend`

```foundation
fn NoPrinterBackend() PrinterBackend
```

#### `NoPrinterCapabilities`

```foundation
fn NoPrinterCapabilities() PrinterCapabilities
```

#### `NoPrinterCard`

```foundation
fn NoPrinterCard() PrinterCard
```

#### `NoPrinterPicker`

```foundation
fn NoPrinterPicker() PrinterPicker
```

#### `NoRenderPageFunc`

```foundation
fn NoRenderPageFunc() RenderPageFunc
```

#### `NoSampleSource`

```foundation
fn NoSampleSource() SampleSource
```

#### `NoSheetRenderer`

```foundation
fn NoSheetRenderer() SheetRenderer
```

#### `NoSheetSide`

```foundation
fn NoSheetSide() SheetSide
```

#### `NoSheetView`

```foundation
fn NoSheetView() SheetView
```

#### `NoSnapshotSource`

```foundation
fn NoSnapshotSource() SnapshotSource
```

#### `NoSourceFunc`

```foundation
fn NoSourceFunc() SourceFunc
```

#### `NoTextBufferSource`

```foundation
fn NoTextBufferSource() TextBufferSource
```

#### `NoTorchioBackend`

```foundation
fn NoTorchioBackend() TorchioBackend
```

#### `Nup`

```foundation
fn Nup(pages List<i32>, spec LayoutSpec) List<SheetSide>
```

#### `NupOrderOf`

/ Returns the value with a number, or the first one.

```foundation
fn NupOrderOf(value i32) NupOrder
```

#### `OutputFormatOf`

/ Returns the value with a number, or the first one.

```foundation
fn OutputFormatOf(value i32) OutputFormat
```

#### `PageFormatFromOptions`

```foundation
fn PageFormatFromOptions(o JobOptions, caps PrinterCapabilities) PageFormat
```

#### `PageSetOf`

/ Returns the value with a number, or the first one.

```foundation
fn PageSetOf(value i32) PageSet
```

#### `PageSetup`

```foundation
fn PageSetup(window Option<Window>) PageSetup
```

#### `PageSetupFrom`

/ Reads a setup from the dictionary the print portal passes on.

```foundation
fn PageSetupFrom(dict Variant) PageSetup
```

#### `PagesPerSheet`

```foundation
fn PagesPerSheet() List<i32>
```

#### `PaperNamed`

/ Finds a paper by its name, with or without the size at the end; the default one when nothing is known of it.

```foundation
fn PaperNamed(name String) Paper
```

#### `PaperSize`

```foundation
fn PaperSize(keyword String) Paper
```

#### `Parse`

```foundation
fn Parse(text String, nPages i32) Result<List<i32>, Fault>
```

#### `ParseNumber`

```foundation
fn ParseNumber(s String) Result<i32, Fault>
```

#### `PhysicalSheets`

```foundation
fn PhysicalSheets(sides i32, duplex bool, copies i32) i32
```

#### `PresetStoreGetDefault`

```foundation
fn PresetStoreGetDefault() PresetStore
```

#### `PresetStoreInstance`

```foundation
fn PresetStoreInstance() PresetStore
```

#### `PreviewStageZooms`

```foundation
fn PreviewStageZooms() List<f64>
```

#### `PrintDialogEnsureStyle`

```foundation
fn PrintDialogEnsureStyle() void
```

#### `PrintDialogFooterTemplates`

```foundation
fn PrintDialogFooterTemplates() List<String>
```

#### `PrintDialogHeaderTemplates`

```foundation
fn PrintDialogHeaderTemplates() List<String>
```

#### `PrintDialogSamePages`

```foundation
fn PrintDialogSamePages(a List<i32>, b List<i32>) bool
```

#### `PrintDialogStyleReady`

```foundation
fn PrintDialogStyleReady() bool
```

#### `PrintSettingsFrom`

/ Reads the settings from a dictionary of texts.

```foundation
fn PrintSettingsFrom(dict Variant) PrintSettings
```

#### `PrinterBackendCapabilitiesFrom`

```foundation
fn PrinterBackendCapabilitiesFrom(g IppGroup) PrinterCapabilities
```

#### `PrinterBackendCapsAttrs`

```foundation
fn PrinterBackendCapsAttrs() List<String>
```

#### `PrinterBackendGetDefault`

```foundation
fn PrinterBackendGetDefault() PrinterBackend
```

#### `PrinterBackendHandled`

```foundation
fn PrinterBackendHandled() List<String>
```

#### `PrinterBackendInstance`

```foundation
fn PrinterBackendInstance() PrinterBackend
```

#### `PrinterBackendMarkersFrom`

```foundation
fn PrinterBackendMarkersFrom(g IppGroup) List<Marker>
```

#### `PrinterBackendPrinterAttrs`

```foundation
fn PrinterBackendPrinterAttrs() List<String>
```

#### `PrinterBackendPrinterFrom`

```foundation
fn PrinterBackendPrinterFrom(g IppGroup) Printer
```

#### `PrinterBackendQueueUri`

```foundation
fn PrinterBackendQueueUri(name String) String
```

#### `PrinterBackendSanitizeName`

```foundation
fn PrinterBackendSanitizeName(display String) String
```

#### `PrinterCapabilitiesForPdf`

```foundation
fn PrinterCapabilitiesForPdf() PrinterCapabilities
```

#### `PrinterKindGuess`

```foundation
fn PrinterKindGuess(makeModel String, info String, uri String) PrinterKind
```

#### `PrinterKindOf`

/ Returns the value with a number, or the first one.

```foundation
fn PrinterKindOf(value i32) PrinterKind
```

#### `PrinterPdfPrinter`

```foundation
fn PrinterPdfPrinter() String
```

#### `PrinterPickerOpenPrinterSettings`

```foundation
fn PrinterPickerOpenPrinterSettings() void
```

#### `PrinterSaveAsPdf`

```foundation
fn PrinterSaveAsPdf() Printer
```

#### `PrinterStatusOf`

/ Returns the value with a number, or the first one.

```foundation
fn PrinterStatusOf(value i32) PrinterStatus
```

#### `QualityLabel`

```foundation
fn QualityLabel(q i32) String
```

#### `RangeModeOf`

/ Returns the value with a number, or the first one.

```foundation
fn RangeModeOf(value i32) RangeMode
```

#### `Run`

/ Shows the print dialog for a print operation; Apply when the document was printed or saved.

```foundation
fn Run(window Option<Window>, op PrintOperation) PrintOperationResult
```

#### `RunCallbacks`

```foundation
fn RunCallbacks(window Option<Window>, title String, paginate PaginateFunc, render RenderPageFunc, currentPage i32, hasSelection bool) DialogResult
```

#### `RunSource`

```foundation
fn RunSource(window Option<Window>, source PageSource, initial JobOptions) DialogResult
```

#### `RunWithFactory`

/ Like Run, with a factory that makes a fresh operation whenever the page format changes, so that text reflows.

```foundation
fn RunWithFactory(window Option<Window>, factory OperationFactory) PrintOperationResult
```

#### `ScaleModeOf`

/ Returns the value with a number, or the first one.

```foundation
fn ScaleModeOf(value i32) ScaleMode
```

#### `SetJobWatcherInstance`

```foundation
fn SetJobWatcherInstance(fresh JobWatcher) void
```

#### `SetPresetStoreInstance`

```foundation
fn SetPresetStoreInstance(fresh PresetStore) void
```

#### `SetPrintDialogStyleReady`

```foundation
fn SetPrintDialogStyleReady(fresh bool) void
```

#### `SetPrinterBackendInstance`

```foundation
fn SetPrinterBackendInstance(fresh PrinterBackend) void
```

#### `SnapshotSourceCssPxPerPoint`

```foundation
fn SnapshotSourceCssPxPerPoint() f64
```

#### `SnapshotSourcePageBreaks`

```foundation
fn SnapshotSourcePageBreaks(surface Picture, pagePx i32, search i32) List<i32>
```

#### `SnapshotSourceSurfaceFromTexture`

```foundation
fn SnapshotSourceSurfaceFromTexture(texture Texture) Picture
```

#### `SnapshotSourceUniformRow`

```foundation
fn SnapshotSourceUniformRow(surface Picture, y i32) bool
```

#### `Trim`

```foundation
fn Trim(v f64) String
```

#### `Write`

```foundation
fn Write(printer Printer, path String) Result<String, Fault>
```

#### `ZeroPlacement`

```foundation
fn ZeroPlacement() Placement
```

#### `ZeroSlice`

```foundation
fn ZeroSlice() Slice
```
