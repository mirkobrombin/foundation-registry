# Foundation API Reference

## Package `sinty.print`

### Types

#### `Capabilities`

Holds what a destination can do, from its printer attributes.

```foundation
struct Capabilities
```

Fields:

- `Media Vec<MediaSize>`

  Holds the paper sizes.
- `MediaDefault String`

  Holds the default paper size keyword.
- `Sides Vec<String>`

  Holds the sides keywords.
- `SidesDefault String`

  Holds the default sides keyword.
- `ColorModes Vec<String>`

  Holds the colour mode keywords.
- `ColorDefault String`

  Holds the default colour mode keyword.
- `Qualities Vec<i32>`

  Holds the qualities: 3 draft, 4 normal, 5 high.
- `QualityDefault i32`

  Holds the default quality.
- `Sources Vec<String>`

  Holds the paper source keywords.
- `SourceDefault String`

  Holds the default paper source keyword.
- `MediaTypes Vec<String>`

  Holds the paper type keywords.
- `MediaTypeDefault String`

  Holds the default paper type keyword.
- `OutputBins Vec<String>`

  Holds the output tray keywords.
- `Formats Vec<String>`

  Holds the document MIME types the printer takes.
- `CopiesMax i32`

  Holds the most copies one job can ask for.
- `Margins Vec<i32>`

  The smallest margin of each side, in hundredths of a millimetre.
- `Extras Vec<ExtraOption>`

  Holds the other choices the printer offers.

##### Methods

###### `FindMedia`

Finds a paper size by name.

```foundation
fn FindMedia(self, keyword String) Option<MediaSize>
```

###### `SupportsColor`

Tells whether the destination prints in colour.

```foundation
fn SupportsColor(self) bool
```

###### `SupportsDuplex`

Tells whether the destination prints on both sides.

```foundation
fn SupportsDuplex(self) bool
```

#### `DecodedIpp`

Decodes an IPP message; Next tells where the document after it begins.

```foundation
struct DecodedIpp
```

Fields:

- `Message IppMessage`

  Holds the decoded message.
- `Next u64`

  Holds the byte offset after the message.

#### `DeviceAddress`

Holds where a device address points.

```foundation
struct DeviceAddress
```

Fields:

- `Host String`

  Holds the host name or address.
- `Port u16`

  Holds the port.
- `Secure bool`

  Tells whether the device speaks TLS.
- `Resource String`

  Holds the HTTP path of the printer.

#### `DiscoveredPrinter`

Holds a device that has no queue yet.

```foundation
struct DiscoveredPrinter
```

Implements: `Cloner<DiscoveredPrinter>`.

Fields:

- `Uri String`

  Holds the device URI a queue would print to.
- `Name String`

  Holds the name the device gives itself.
- `MakeModel String`

  Holds the make and model the device reports.
- `Location String`

  Holds where the device says it is.
- `Driverless bool`

  Tells whether the device prints without a driver.
- `Usb bool`

  Tells whether the device is attached over USB.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) DiscoveredPrinter
```

###### `Icon`

Returns the icon name of the device.

```foundation
fn Icon(self) String
```

#### `ExtraChoice`

Holds one extra option and the value chosen for it.

```foundation
struct ExtraChoice
```

Implements: `Cloner<ExtraChoice>`.

Fields:

- `Name String`

  Holds the attribute name.
- `Value String`

  Holds the chosen value.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ExtraChoice
```

#### `ExtraOption`

Holds an option a printer offers beyond the standard set.

```foundation
struct ExtraOption
```

Implements: `Cloner<ExtraOption>`.

Fields:

- `Name String`

  Holds the attribute name.
- `Values Vec<String>`

  Holds the values the printer supports.
- `DefaultValue String`

  Holds the value the printer uses by default.
- `Tag u64`

  Holds the IPP value tag the choice is sent with.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ExtraOption
```

#### `FinishedJob`

/ A watched job that finished, with the queue it was in.

```foundation
struct FinishedJob
```

Fields:

- `Job JobInfo`
- `Printer String`

#### `InkLevels`

Supply levels as coloured bars, one per marker, in the colours the
printer reports.

```foundation
struct InkLevels
```

Fields:

- `Root Box`

  Holds the bars.

##### Methods

###### `SetMarkers`

Shows the supplies of a printer.

```foundation
fn SetMarkers(self, markers Vec<Marker>) void
```

#### `IppAttribute`

Holds one named entry and its values, in order.

```foundation
struct IppAttribute
```

Implements: `Cloner<IppAttribute>`.

Fields:

- `Name String`

  Holds the attribute name.
- `Values Vec<IppValue>`

  Holds the values, one for a single-value attribute.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) IppAttribute
```

#### `IppGroup`

Holds the attributes of a group, or the members of a collection.

```foundation
struct IppGroup
```

Implements: `Cloner<IppGroup>`.

Fields:

- `Tag u64`

  Holds the delimiter tag that starts the group.
- `Attributes Vec<IppAttribute>`

  Holds the attributes in the order they were read or added.

##### Methods

###### `Add`

Adds an entry with one value.

```foundation
fn Add(&self, name String, $value IppValue) void
```

###### `AddAll`

Adds an entry with several values.

```foundation
fn AddAll(&self, name String, $values Vec<IppValue>) void
```

###### `Boolean`

Returns the first value of an entry as a truth value.

```foundation
fn Boolean(self, name String, fallback bool) bool
```

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) IppGroup
```

###### `Collections`

Returns the pool indexes of the collections an entry holds.

```foundation
fn Collections(self, name String) Vec<i32>
```

###### `Find`

Finds an entry by name.

```foundation
fn Find(self, name String) Option<IppAttribute>
```

###### `Has`

Tells whether an entry is present.

```foundation
fn Has(self, name String) bool
```

###### `Integer`

Returns the first value of an entry as a number.

```foundation
fn Integer(self, name String, fallback i32) i32
```

###### `Integers`

Returns every value of an entry as a number.

```foundation
fn Integers(self, name String) Vec<i32>
```

###### `Text`

Returns the first value of an entry as text, or empty.

```foundation
fn Text(self, name String) String
```

###### `Texts`

Returns every value of an entry as text.

```foundation
fn Texts(self, name String) Vec<String>
```

#### `IppMessage`

Holds one IPP request or response.

```foundation
struct IppMessage
```

Fields:

- `Code u64`

  The operation of a request, or the status of a response.
- `RequestId u32`

  Pairs a response with its request.
- `Groups Vec<IppGroup>`

  The entry groups, in order.
- `Pool Vec<IppGroup>`

  The members of every collection, addressed by the index a
  collection value carries.

##### Methods

###### `AddCollection`

Adds a collection to the pool and returns a value that refers to it.

```foundation
fn AddCollection(&self, $members IppGroup) IppValue
```

###### `All`

Returns every group with this tag.

```foundation
fn All(self, tag u64) Vec<IppGroup>
```

###### `Collection`

Returns the members of a collection.

```foundation
fn Collection(self, index i32) IppGroup
```

###### `First`

Returns the first group with this tag.

```foundation
fn First(self, tag u64) Option<IppGroup>
```

###### `Group`

Returns the group with this tag, adding it when missing.

```foundation
fn Group(&self, tag u64) i32
```

###### `Put`

Adds an entry with one value to the group with this tag.

```foundation
fn Put(&self, tag u64, name String, $value IppValue) void
```

###### `PutAll`

Adds an entry with several values to the group with this tag.

```foundation
fn PutAll(&self, tag u64, name String, $values Vec<IppValue>) void
```

###### `Succeeded`

Tells whether a response reports success.

```foundation
fn Succeeded(self) bool
```

#### `IppValue`

Holds one value of an entry. Which fields matter depends on Tag:
Text for text, names, keywords and opaque bytes; Number for integers,
enumerations and booleans; Number and Upper for ranges and resolutions,
with Units for the resolution unit; Number as the pool index for
collections.

```foundation
struct IppValue
```

Implements: `Cloner<IppValue>`.

Fields:

- `Tag u64`

  Holds the IPP value tag.
- `Text String`

  Holds the value of a text, name, keyword or URI tag.
- `Number i32`

  Holds an integer, an enum, a range start or a horizontal resolution.
- `Upper i32`

  Holds a range end or a vertical resolution.
- `Units u64`

  Holds the units of a resolution: 3 per inch, 4 per centimetre.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) IppValue
```

#### `JobInfo`

Holds one print job.

```foundation
struct JobInfo
```

Implements: `Cloner<JobInfo>`.

Fields:

- `Id i32`

  Holds the job id.
- `Title String`

  Holds the document title.
- `Printer String`

  Holds the queue name.
- `User String`

  Holds the name of who sent the job.
- `State JobState`

  Holds where the job is.
- `Reasons Vec<String>`

  Holds the reasons the service gives for the state.
- `StateMessage String`

  Holds the state message the service reports.
- `PagesDone i32`

  Holds the number of pages printed so far.
- `PagesTotal i32`

  Holds the number of pages in the job, or 0 when unknown.
- `Created i64`

  Holds when the job was sent, in Unix seconds.
- `Completed i64`

  Holds when the job ended, in Unix seconds, or 0.
- `SizeKb i32`

  Holds the document size in kilobytes.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) JobInfo
```

#### `JobOptions`

Holds everything chosen in the print dialog.

```foundation
struct JobOptions
```

Fields:

- `Printer String`

  Holds the queue name.
- `Copies i32`

  Holds the number of copies.
- `Collate bool`

  Tells whether copies come out in page order.
- `Range RangeMode`

  Holds which pages to print.
- `Ranges String`

  Holds the pages to print, such as 1-3,7, for a custom range.
- `Reverse bool`

  Tells whether pages come out last first.
- `Landscape bool`

  Tells whether pages are turned sideways.
- `Media String`

  Holds the paper size keyword, or empty for the default.
- `Scale i32`

  Holds the scale in percent.
- `PagesPerSheet i32`

  Holds how many pages go on one sheet.
- `Borders bool`

  Tells whether pages on one sheet get a border.
- `Duplex Duplex`

  Holds which sides are printed.
- `Grayscale bool`

  Tells whether to print without colour.
- `Quality i32`

  Holds the quality: 3 draft, 4 normal, 5 high.
- `MediaSource String`

  Holds the paper source keyword, or empty.
- `MediaType String`

  Holds the paper type keyword, or empty.
- `Margins MarginsMode`

  Holds how margins are chosen.
- `MarginTop f64`

  Holds the top margin in millimetres for custom margins.
- `MarginBottom f64`

  Holds the bottom margin in millimetres for custom margins.
- `MarginLeft f64`

  Holds the left margin in millimetres for custom margins.
- `MarginRight f64`

  Holds the right margin in millimetres for custom margins.
- `Booklet bool`

  Tells whether pages are arranged to fold into a booklet.
- `Extras Vec<ExtraChoice>`

  Holds the choices for the other printer options.

##### Methods

###### `AddJobAttributes`

Adds the job template attributes for the document, which is already
imposed: page selection, pages per sheet and orientation are done.

```foundation
fn AddJobAttributes(self, &message IppMessage, known Option<Capabilities>) void
```

###### `ApplyDefaults`

Makes the choices fit what the destination can do.

```foundation
fn ApplyDefaults(&self, capabilities Capabilities, fallback String) void
```

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) JobOptions
```

###### `Duplexed`

Tells whether the job prints on both sides.

```foundation
fn Duplexed(self) bool
```

###### `Geometry`

Returns the page size in points, turned for landscape.

```foundation
fn Geometry(self, fallback String) PageGeometry
```

###### `MarginsIn`

Returns the margins in points.

```foundation
fn MarginsIn(self, smallest Vec<i32>) PageMargins
```

#### `LegacyDriver`

Describes a legacy driver a queue can use.

```foundation
struct LegacyDriver
```

Implements: `Cloner<LegacyDriver>`.

Fields:

- `Id String`

  Holds the driver name the print service knows it by.
- `MakeModel String`

  Holds the printer make and model the driver is for.
- `Make String`

  Holds the printer make.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) LegacyDriver
```

#### `Marker`

Holds one ink or toner supply of a printer.

```foundation
struct Marker
```

Implements: `Cloner<Marker>`.

Fields:

- `Name String`

  Holds the supply name, such as Black Toner.
- `Color String`

  Holds the supply colour as #rrggbb, or empty.
- `Level i32`

  Holds the level in percent, or a negative value when unknown.
- `LowLevel i32`

  Holds the level in percent under which the supply is low.
- `HighLevel i32`

  Holds the level in percent over which the supply is full.
- `Kind String`

  Holds the supply type, such as toner or ink.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Marker
```

###### `Known`

Tells whether the printer reports how full the supply is.

```foundation
fn Known(self) bool
```

###### `Low`

Tells whether the supply is running out.

```foundation
fn Low(self) bool
```

#### `MediaSize`

Holds a paper size by its PWG 5101.1 name and its size in millimetres.

```foundation
struct MediaSize
```

Implements: `Cloner<MediaSize>`.

Fields:

- `Keyword String`

  Holds the PWG media name, such as iso_a4_210x297mm.
- `Width f64`

  Holds the width in millimetres.
- `Height f64`

  Holds the height in millimetres.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) MediaSize
```

###### `Label`

Returns the readable name of the size.

```foundation
fn Label(self) String
```

#### `PageGeometry`

Holds a size in points.

```foundation
struct PageGeometry
```

Fields:

- `Width f64`

  Holds the width in points.
- `Height f64`

  Holds the height in points.

#### `PageMargins`

Holds the four margins in points.

```foundation
struct PageMargins
```

Fields:

- `Top f64`

  Holds the top margin in points.
- `Bottom f64`

  Holds the bottom margin in points.
- `Left f64`

  Holds the left margin in points.
- `Right f64`

  Holds the right margin in points.

#### `PrintError`

Describes a failed print request.

```foundation
struct PrintError
```

Fields:

- `Kind PrintFailure`

  Holds what went wrong.
- `Message String`

  Holds a translated message to show.

#### `PrintMonitor`

/ Follows jobs and printers by polling the print service. A watched job
/ is reported once when it finishes, and a printer when it starts needing
/ the person, such as running out of paper or running low on supplies.

```foundation
struct PrintMonitor
```

Fields:

- `JobInterval u32`

  / Holds the seconds between two looks at the watched jobs.
- `PrinterInterval u32`

  / Holds the seconds between two looks at the printers.

##### Methods

###### `Clone`

/ Another handle to the same monitor.

```foundation
fn Clone(self) PrintMonitor
```

###### `HasJobs`

/ Tells whether a watched job has not finished yet.

```foundation
fn HasJobs(self) bool
```

###### `OnJobFinished`

/ Connects a handler run once for each watched job that finishes.

```foundation
fn OnJobFinished(self, $handler fn(FinishedJob) void) void
```

###### `OnPrinterAttention`

/ Connects a handler run when a printer starts needing the person.

```foundation
fn OnPrinterAttention(self, $handler fn(PrinterAttention) void) void
```

###### `OnPrintersUpdated`

/ Connects a handler run with every list of printers read.

```foundation
fn OnPrintersUpdated(self, $handler fn(Vec<Printer>) void) void
```

###### `Start`

/ Starts looking at the printers.

```foundation
fn Start(self) void
```

###### `Stop`

/ Stops looking at the printers and the jobs.

```foundation
fn Stop(self) void
```

###### `Watch`

/ Follows a job until it finishes.

```foundation
fn Watch(self, printer String, id i32, title String) void
```

#### `PrintRequest`

Holds a request ready to send: the message and the HTTP resource.

```foundation
struct PrintRequest
```

Fields:

- `Message IppMessage`

  Holds the IPP message to send.
- `Resource String`

  Holds the HTTP path the message is posted to.

#### `Printer`

Holds one print queue as the print service reports it.

```foundation
struct Printer
```

Implements: `Cloner<Printer>`.

Fields:

- `Name String`

  Holds the queue name.
- `Info String`

  Holds the name people gave the queue.
- `Location String`

  Holds where the printer is.
- `MakeModel String`

  Holds the make and model.
- `DeviceUri String`

  Holds the URI of the device the queue prints to.
- `PrinterUri String`

  Holds the IPP URI of the queue.
- `State i32`

  Holds the IPP printer state: 3 idle, 4 printing, 5 stopped.
- `Reasons Vec<String>`

  Holds the state reasons the service reports.
- `StateMessage String`

  Holds the state message the service reports.
- `Default bool`

  Tells whether the queue is the default one.
- `Accepting bool`

  Tells whether the queue takes new jobs.
- `Shared bool`

  Tells whether the queue is shared on the network.
- `Remote bool`

  Tells whether the queue lives on another computer.
- `QueuedJobs i32`

  Holds the number of jobs waiting.
- `Temporary bool`

  Tells whether the print service made the queue on demand.
- `Markers Vec<Marker>`

  Holds the supplies the printer reports.

##### Methods

###### `AttentionReason`

Returns what keeps the printer from printing, or empty.

```foundation
fn AttentionReason(self) String
```

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Printer
```

###### `DisplayName`

Returns the name people see.

```foundation
fn DisplayName(self) String
```

###### `HasReason`

Tells whether a state reason starts with prefix.

```foundation
fn HasReason(self, prefix String) bool
```

###### `Icon`

Returns the icon name of the printer.

```foundation
fn Icon(self) String
```

###### `IsPdf`

Tells whether this is the destination that saves a PDF.

```foundation
fn IsPdf(self) bool
```

###### `Kind`

Returns the kind of device.

```foundation
fn Kind(self) PrinterKind
```

###### `LowSupplies`

Tells whether a supply is running out.

```foundation
fn LowSupplies(self) bool
```

###### `Offline`

Tells whether the printer cannot be reached.

```foundation
fn Offline(self) bool
```

###### `Status`

Returns the state of the printer.

```foundation
fn Status(self) PrinterStatus
```

###### `StatusText`

Returns a short line that describes the state.

```foundation
fn StatusText(self) String
```

#### `PrinterAttention`

/ A printer that started needing the person, with the reason.

```foundation
struct PrinterAttention
```

Fields:

- `Printer Printer`
- `Reason String`

#### `PrinterBackend`

Describes the print service of the session and what it can do. Every
service answers the IPP dialect of the CUPS socket; they differ in the
administrative operations they offer.

```foundation
struct PrinterBackend
```

Fields:

- `Id String`

  Holds "cups" or "torchio".

##### Methods

###### `Can`

Tells whether the service offers an action.

```foundation
fn Can(self, feature BackendFeature) bool
```

###### `Clone`

```foundation
fn Clone(self) PrinterBackend
```

###### `ConnectPrintersChanged`

Connects a handler run when the printer list or state changes.

```foundation
fn ConnectPrintersChanged(self, $handler fn() void) i32
```

###### `DisconnectPrintersChanged`

Disconnects a handler added with ConnectPrintersChanged.

```foundation
fn DisconnectPrintersChanged(self, id i32) void
```

#### `PrinterCard`

A printer as a card: device icon, name, status with a coloured dot,
location and supply levels.

```foundation
struct PrinterCard
```

Fields:

- `Root Box`

  Holds the card.

##### Methods

###### `Update`

Shows another state of the printer.

```foundation
fn Update(self, printer Printer) void
```

### Enums

#### `BackendFeature`

Names an administrative action a print service may offer.

```foundation
enum BackendFeature
```

Variants:

- `AddUri`

  Adds a queue for a device address.
- `AddDiscovered`

  Adds a queue for a device found nearby.
- `Remove`

  Removes a queue.
- `SetDefault`

  Makes a queue the default.
- `Pause`

  Pauses and resumes a queue.
- `Share`

  Shares a queue with the network.
- `EditInfo`

  Renames a queue or changes its location.
- `DefaultOptions`

  Stores the options a queue starts with.
- `LegacyDriver`

  Adds a queue with a legacy driver.
- `HoldJobs`

  Holds and releases jobs.
- `CompletedJobs`

  Lists finished jobs.

#### `Duplex`

Says how to print on both sides.

```foundation
enum Duplex
```

Variants:

- `OneSided`

  Prints on one side.
- `LongEdge`

  Prints on both sides, turning on the long edge.
- `ShortEdge`

  Prints on both sides, turning on the short edge.

#### `JobState`

Says where a print job is.

```foundation
enum JobState
```

Variants:

- `Pending`

  Waits its turn.
- `Held`

  Waits until someone releases it.
- `Processing`

  Prints.
- `Stopped`

  Stopped because the printer needs someone.
- `Canceled`

  Was canceled.
- `Aborted`

  Failed.
- `Completed`

  Printed.

#### `MarginsMode`

Says which margins to use.

```foundation
enum MarginsMode
```

Variants:

- `Standard`

  Uses the margins of the document.
- `NoMargins`

  Prints to the paper edge.
- `Minimum`

  Uses the smallest margins the printer allows.
- `Custom`

  Uses the Margin fields.

#### `PrintFailure`

Tells why a print request failed.

```foundation
enum PrintFailure
```

Variants:

- `Failed`

  The print service reported an error.
- `NotAuthorized`

  The action needs rights the user does not have.
- `NotFound`

  The queue or job does not exist.
- `Unsupported`

  The print service cannot do it.
- `Unreachable`

  The print service did not answer.
- `Invalid`

  The request or the answer was malformed.

#### `PrinterKind`

Says what kind of device a printer is, for its icon.

```foundation
enum PrinterKind
```

Variants:

- `Generic`

  Prints without a more specific kind.
- `Laser`

  Prints with toner.
- `Inkjet`

  Prints with ink.
- `Label`

  Prints labels or receipts.
- `ThreeD`

  Prints objects.
- `Multifunction`

  Also scans or copies.
- `Network`

  Is shared by another computer.
- `Pdf`

  Writes a PDF file instead of paper.

#### `PrinterStatus`

Says what state a printer is in, as people read it.

```foundation
enum PrinterStatus
```

Variants:

- `Ready`

  Waits for jobs.
- `Printing`

  Prints a job.
- `Paused`

  Was stopped by someone.
- `Offline`

  Cannot be reached.
- `Attention`

  Needs someone, for paper, ink or a jam.
- `Rejecting`

  Refuses new jobs.

#### `RangeMode`

Says which pages to print.

```foundation
enum RangeMode
```

Variants:

- `All`

  Prints every page.
- `Current`

  Prints the page on screen.
- `Selection`

  Prints the selection.
- `Custom`

  Prints the pages in Ranges.

### Functions

#### `AcceptJobsOperation`

Returns the CUPS operation code that lets a queue take jobs.

```foundation
fn AcceptJobsOperation() u64
```

#### `AcceptRequest`

Builds the request that lets a queue take jobs again.

```foundation
fn AcceptRequest(name String) PrintRequest
```

#### `AddDiscovered`

Adds a queue for a device found nearby, named after what people chose.

```foundation
task AddDiscovered($device DiscoveredPrinter, $name String) Result<void, PrintError>
```

#### `AddModifyPrinterOperation`

Returns the CUPS operation code that adds or changes a queue.

```foundation
fn AddModifyPrinterOperation() u64
```

#### `AddPrinter`

Adds a queue for a device, with a legacy driver or driverless when
driver is empty.

```foundation
task AddPrinter($name String, $uri String, $info String, $location String, $driver String) Result<void, PrintError>
```

#### `AddPrinterRequest`

Builds the request that adds a queue for a device, driverless.

```foundation
fn AddPrinterRequest(name String, uri String, info String, location String) PrintRequest
```

#### `AddPrinterWithDriverRequest`

Builds the request that adds a queue for a device, with a legacy driver
or driverless when driver is empty.

```foundation
fn AddPrinterWithDriverRequest(name String, uri String, info String, location String, driver String) PrintRequest
```

#### `BestMedia`

Returns the size in the list that matches the wanted one: the same
name, or within a millimetre and a half; otherwise nothing.

```foundation
fn BestMedia(wanted String, available Vec<MediaSize>) Option<String>
```

#### `BooleanTag`

Tags a boolean value.

```foundation
fn BooleanTag() u64
```

#### `BooleanValue`

Makes a truth value.

```foundation
fn BooleanValue(flag bool) IppValue
```

#### `CancelJob`

Cancels a job.

```foundation
task CancelJob(id i32) Result<void, PrintError>
```

#### `CancelJobOperation`

Returns the IPP operation code of Cancel-Job.

```foundation
fn CancelJobOperation() u64
```

#### `CapabilitiesFrom`

Reads what a destination can do from its entry group.

```foundation
fn CapabilitiesFrom(group IppGroup, fallbackMedia String) Capabilities
```

#### `CapabilitiesOf`

Reads what a destination can do.

```foundation
task CapabilitiesOf($name String, $fallbackMedia String) Result<Capabilities, PrintError>
```

#### `CapabilitiesRequest`

Builds the request that reads what one queue can do.

```foundation
fn CapabilitiesRequest(name String) PrintRequest
```

#### `CharsetTag`

Tags a character set.

```foundation
fn CharsetTag() u64
```

#### `CheckIpp`

Turns an unsuccessful IPP status into an error.

```foundation
fn CheckIpp(message IppMessage) Result<void, PrintError>
```

#### `CollectionTag`

Tags a collection, whose members live in the message's collection pool.

```foundation
fn CollectionTag() u64
```

#### `CommonMedia`

Returns the paper sizes offered when a destination reports none.

```foundation
fn CommonMedia() Vec<String>
```

#### `DateTag`

Tags a date and time, kept as its eleven raw bytes.

```foundation
fn DateTag() u64
```

#### `DecodeIpp`

Decodes an IPP message from the start of data.

```foundation
fn DecodeIpp(data Bytes) Result<DecodedIpp, Error>
```

#### `DefaultFrom`

Reads the default queue name from an answer to DefaultRequest.

```foundation
fn DefaultFrom(answer IppMessage) String
```

#### `DefaultMediaKeyword`

Returns the common paper size of the user's locale, A4 when it is not
one of the common sizes.

```foundation
fn DefaultMediaKeyword() String
```

#### `DefaultPrinter`

Names the default queue, or empty when there is none.

```foundation
task DefaultPrinter() String
```

#### `DefaultPrinterBackend`

Returns the print service of the session. SINGULARITY_PRINT_BACKEND
may force "cups" or "torchio"; otherwise Torchio is used when its
command is installed.

```foundation
fn DefaultPrinterBackend() PrinterBackend
```

#### `DefaultRequest`

Builds the request that names the default queue.

```foundation
fn DefaultRequest() PrintRequest
```

#### `DeletePrinterOperation`

Returns the CUPS operation code that removes a queue.

```foundation
fn DeletePrinterOperation() u64
```

#### `DevicesFrom`

Reads the devices from an answer to DevicesRequest, driverless ones
first.

```foundation
fn DevicesFrom(answer IppMessage) Vec<DiscoveredPrinter>
```

#### `DevicesRequest`

Builds the request that lists devices without a queue.

```foundation
fn DevicesRequest() PrintRequest
```

#### `Discover`

Lists devices that have no queue yet, driverless ones first.

```foundation
task Discover() Result<Vec<DiscoveredPrinter>, PrintError>
```

#### `DiscoverCancellable`

Searches for printers on a worker until cancelled or discovery finishes.

```foundation
fn DiscoverCancellable(cancel Cancellation) Result<Vec<DiscoveredPrinter>, PrintError>
```

#### `DriversFrom`

Reads the drivers from an answer to DriversRequest, by make and model.

```foundation
fn DriversFrom(answer IppMessage) Vec<LegacyDriver>
```

#### `DriversRequest`

Builds the request that lists legacy drivers.

```foundation
fn DriversRequest() PrintRequest
```

#### `DuplexFrom`

Reads a duplex choice from its IPP keyword.

```foundation
fn DuplexFrom(keyword String) Duplex
```

#### `DuplexKeyword`

Returns the IPP keyword of a duplex choice.

```foundation
fn DuplexKeyword(duplex Duplex) String
```

#### `EncodeIpp`

Encodes a message in the IPP 2.0 wire format.

```foundation
fn EncodeIpp(message IppMessage) Result<own Bytes, Error>
```

#### `EnumTag`

Tags an enumeration value.

```foundation
fn EnumTag() u64
```

#### `EnumValue`

Makes an enumeration value.

```foundation
fn EnumValue(number i32) IppValue
```

#### `ExchangeIpp`

Sends an IPP request, with an optional document after it, to the print
service at socket and returns its decoded answer.

```foundation
task ExchangeIpp($socket String, $resource String, $message IppMessage, $document Option<own Bytes>) Result<IppMessage, PrintError>
```

#### `FillMarkers`

Reads supply levels from the device itself when the print service has
none yet, for example before the first job of a queue. It blocks, so
call it from a worker thread.

```foundation
fn FillMarkers(&printer Printer) void
```

#### `GetDefaultOperation`

Returns the CUPS operation code that reads the default queue.

```foundation
fn GetDefaultOperation() u64
```

#### `GetDevicesOperation`

Returns the CUPS operation code that lists attached devices.

```foundation
fn GetDevicesOperation() u64
```

#### `GetDriversOperation`

Returns the CUPS operation code that lists legacy drivers.

```foundation
fn GetDriversOperation() u64
```

#### `GetJobsOperation`

Returns the IPP operation code of Get-Jobs.

```foundation
fn GetJobsOperation() u64
```

#### `GetPrinter`

Reads one queue.

```foundation
task GetPrinter($name String) Result<Option<Printer>, PrintError>
```

#### `GetPrinterAttributesOperation`

Returns the IPP operation code of Get-Printer-Attributes.

```foundation
fn GetPrinterAttributesOperation() u64
```

#### `GetPrintersOperation`

Returns the CUPS operation code that lists the queues.

```foundation
fn GetPrintersOperation() u64
```

#### `GuessKind`

Guesses the kind of a printer from its model and description.

```foundation
fn GuessKind(makeModel String, info String) PrinterKind
```

#### `HoldJob`

Holds a job until it is released.

```foundation
task HoldJob(id i32) Result<void, PrintError>
```

#### `HoldJobOperation`

Returns the IPP operation code of Hold-Job.

```foundation
fn HoldJobOperation() u64
```

#### `HttpBody`

Takes the IPP body out of an HTTP response.

```foundation
fn HttpBody(data Bytes) Result<own Bytes, PrintError>
```

#### `Humanize`

Turns an IPP keyword into a readable label.

```foundation
fn Humanize(keyword String) String
```

#### `IntegerTag`

Tags an integer value.

```foundation
fn IntegerTag() u64
```

#### `IntegerValue`

Makes an integer value.

```foundation
fn IntegerValue(number i32) IppValue
```

#### `JobFinished`

Tells whether a job will not change any more.

```foundation
fn JobFinished(state JobState) bool
```

#### `JobGroup`

Opens the job attributes of a message.

```foundation
fn JobGroup() u64
```

#### `JobIdFrom`

Reads the id of the job an answer to SubmitRequest created.

```foundation
fn JobIdFrom(answer IppMessage) i32
```

#### `JobRequest`

Builds a request that cancels, holds or releases a job.

```foundation
fn JobRequest(operation u64, id i32) PrintRequest
```

#### `JobStateFrom`

Reads a job state from its IPP number.

```foundation
fn JobStateFrom(number i32) JobState
```

#### `JobStateLabel`

Returns the readable name of a job state.

```foundation
fn JobStateLabel(state JobState) String
```

#### `JobsFrom`

Reads the jobs from an answer to JobsRequest, newest first.

```foundation
fn JobsFrom(answer IppMessage, name String) Vec<JobInfo>
```

#### `JobsRequest`

Builds the request that lists jobs, of one queue or of all when name is
empty, finished ones or the rest.

```foundation
fn JobsRequest(name String, completed bool) PrintRequest
```

#### `KeywordTag`

Tags a keyword.

```foundation
fn KeywordTag() u64
```

#### `KeywordValues`

Makes a list of keyword values.

```foundation
fn KeywordValues(words Vec<String>) Vec<IppValue>
```

#### `KindIcon`

Returns the icon name of a kind of printer.

```foundation
fn KindIcon(kind PrinterKind) String
```

#### `LanguageTag`

Tags a natural language.

```foundation
fn LanguageTag() u64
```

#### `LegacyDrivers`

Lists the legacy drivers of the print service.

```foundation
task LegacyDrivers($backend PrinterBackend) Result<Vec<LegacyDriver>, PrintError>
```

#### `ListJobs`

Lists the jobs of a queue, or of every queue when name is empty.

```foundation
task ListJobs($name String, completed bool) Result<Vec<JobInfo>, PrintError>
```

#### `ListPrinters`

Lists every print queue, the default first.

```foundation
task ListPrinters() Result<Vec<Printer>, PrintError>
```

#### `LowSupplyText`

Names the supplies that run low, or says supplies are low when the
printer does not tell which.

```foundation
fn LowSupplyText(printer Printer) String
```

#### `MarkersFrom`

Reads the supply levels in a group a device answered.

```foundation
fn MarkersFrom(group IppGroup) Vec<Marker>
```

#### `MediaForSize`

Returns the common paper size of these dimensions, or a custom name.

```foundation
fn MediaForSize(width f64, height f64) String
```

#### `MediaFromKeyword`

Reads the size out of a PWG media name.

```foundation
fn MediaFromKeyword(keyword String) Option<MediaSize>
```

#### `MediaLabel`

Returns the readable name of a paper size.

```foundation
fn MediaLabel(keyword String, width f64, height f64) String
```

#### `MimeTag`

Tags a MIME media type.

```foundation
fn MimeTag() u64
```

#### `NameTag`

Tags a name.

```foundation
fn NameTag() u64
```

#### `NewCapabilities`

Makes capabilities with nothing but the defaults every printer has.

```foundation
fn NewCapabilities() Capabilities
```

#### `NewInkBar`

Creates one supply bar, filled to its level in its own colour.

```foundation
fn NewInkBar(marker Marker) DrawingArea
```

#### `NewInkLevels`

Creates supply levels, small bars in a row or large labelled rows.

```foundation
fn NewInkLevels(large bool) InkLevels
```

#### `NewIppGroup`

Makes an empty group.

```foundation
fn NewIppGroup(tag u64) IppGroup
```

#### `NewIppRequest`

Makes a request with the attributes every request starts with.

```foundation
fn NewIppRequest(operation u64, requestId u32) IppMessage
```

#### `NewJobOptions`

Makes the options a new print dialog starts with.

```foundation
fn NewJobOptions() JobOptions
```

#### `NewPrintMonitor`

/ Creates a monitor that looks at jobs every 2 seconds and at printers
/ every 20 seconds once started.

```foundation
fn NewPrintMonitor() PrintMonitor
```

#### `NewPrinter`

Makes an empty printer with the given queue name.

```foundation
fn NewPrinter(name String) Printer
```

#### `NewPrinterCard`

Creates a printer card with an icon of the given size.

```foundation
fn NewPrinterCard(printer Printer, iconSize i32) PrinterCard
```

#### `NoValueTag`

Tags an entry without a value.

```foundation
fn NoValueTag() u64
```

#### `OctetTag`

Tags an opaque byte string.

```foundation
fn OctetTag() u64
```

#### `OperationGroup`

Opens the operation attributes of a message.

```foundation
fn OperationGroup() u64
```

#### `ParseDeviceAddress`

Reads an ipp, ipps, http or https device address.

```foundation
fn ParseDeviceAddress(uri String) Option<DeviceAddress>
```

#### `PausePrinterOperation`

Returns the IPP operation code of Pause-Printer.

```foundation
fn PausePrinterOperation() u64
```

#### `PauseRequest`

Builds the request that pauses or resumes a queue.

```foundation
fn PauseRequest(name String, paused bool) PrintRequest
```

#### `PdfCapabilities`

Returns what the PDF destination can do.

```foundation
fn PdfCapabilities(defaultMedia String) Capabilities
```

#### `PdfPrinterName`

The name of the destination that saves a PDF instead of printing.

```foundation
fn PdfPrinterName() String
```

#### `PrintJobOperation`

IPP operation codes used by the print stack, including the CUPS
extensions that Torchio also answers on its CUPS socket.

```foundation
fn PrintJobOperation() u64
```

#### `PrintServerSocket`

Returns the socket of the local print service: CUPS_SERVER when it names
a socket, otherwise the standard one.

```foundation
fn PrintServerSocket() String
```

#### `PrinterFrom`

Reads a printer from its entry group.

```foundation
fn PrinterFrom(group IppGroup) Printer
```

#### `PrinterGroup`

Opens the printer attributes of a message.

```foundation
fn PrinterGroup() u64
```

#### `PrinterRequest`

Builds the request that reads one queue.

```foundation
fn PrinterRequest(name String) PrintRequest
```

#### `PrintersFrom`

Reads every printer from an answer to PrintersRequest, the default
first, then by name.

```foundation
fn PrintersFrom(answer IppMessage, defaultName String) Vec<Printer>
```

#### `PrintersRequest`

Builds the request that lists every print queue.

```foundation
fn PrintersRequest() PrintRequest
```

#### `PrintersServiceName`

Returns the bus name of the Printers service, which follows submitted
jobs and shows print queues.

```foundation
fn PrintersServiceName() String
```

#### `PrintersServicePath`

Returns the object path the Printers service exports its actions on.

```foundation
fn PrintersServicePath() String
```

#### `ProbeDevice`

Reads what a device can do by asking it directly, for example before a
queue exists or to read supply levels the print service does not relay.
It blocks, so call it from a worker thread.

```foundation
fn ProbeDevice(uri String) Result<IppGroup, PrintError>
```

#### `QualityLabel`

Returns the readable name of a print quality.

```foundation
fn QualityLabel(quality i32) String
```

#### `QueueUri`

Returns the IPP address of a local print queue.

```foundation
fn QueueUri(name String) String
```

#### `RangeTag`

Tags a range of integers.

```foundation
fn RangeTag() u64
```

#### `RangeValue`

Makes a range of integers.

```foundation
fn RangeValue(lower i32, upper i32) IppValue
```

#### `ReleaseJob`

Releases a held job.

```foundation
task ReleaseJob(id i32) Result<void, PrintError>
```

#### `ReleaseJobOperation`

Returns the IPP operation code of Release-Job.

```foundation
fn ReleaseJobOperation() u64
```

#### `RemovePrinter`

Removes a queue.

```foundation
task RemovePrinter($name String) Result<void, PrintError>
```

#### `RemovePrinterRequest`

Builds the request that removes a queue.

```foundation
fn RemovePrinterRequest(name String) PrintRequest
```

#### `ResolutionTag`

Tags a resolution: two numbers and a unit.

```foundation
fn ResolutionTag() u64
```

#### `ResolutionValue`

Makes a resolution, in dots per inch when units is 3 and per
centimetre when it is 4.

```foundation
fn ResolutionValue(across i32, down i32, units u64) IppValue
```

#### `ResumePrinterOperation`

Returns the IPP operation code of Resume-Printer.

```foundation
fn ResumePrinterOperation() u64
```

#### `SanitizeName`

Makes a queue name out of a name people chose.

```foundation
fn SanitizeName(display String) String
```

#### `SaveAsPdf`

Makes the destination that saves a PDF.

```foundation
fn SaveAsPdf() Printer
```

#### `Send`

Sends a request to the local print service and checks its status.

```foundation
task Send($built PrintRequest, $document Option<own Bytes>) Result<IppMessage, PrintError>
```

#### `SetDefaultOperation`

Returns the CUPS operation code that sets the default queue.

```foundation
fn SetDefaultOperation() u64
```

#### `SetDefaultOptions`

Stores the options a queue starts with.

```foundation
task SetDefaultOptions($name String, $options JobOptions) Result<void, PrintError>
```

#### `SetDefaultPrinter`

Makes a queue the default.

```foundation
task SetDefaultPrinter($name String) Result<void, PrintError>
```

#### `SetDefaultRequest`

Builds the request that makes a queue the default.

```foundation
fn SetDefaultRequest(name String) PrintRequest
```

#### `SetDefaultsRequest`

Builds the request that stores the options a queue starts with.

```foundation
fn SetDefaultsRequest(name String, options JobOptions) PrintRequest
```

#### `SetInfo`

Renames a queue or changes its location.

```foundation
task SetInfo($name String, $info String, $location String) Result<void, PrintError>
```

#### `SetInfoRequest`

Builds the request that renames or moves a queue.

```foundation
fn SetInfoRequest(name String, info String, location String) PrintRequest
```

#### `SetPaused`

Pauses a queue, or resumes it and lets it take jobs again.

```foundation
task SetPaused($name String, paused bool) Result<void, PrintError>
```

#### `SetShared`

Shares a queue with the network, or stops sharing it.

```foundation
task SetShared($backend PrinterBackend, $name String, shared bool) Result<void, PrintError>
```

#### `SetSharedRequest`

Builds the request that shares a queue or stops sharing it.

```foundation
fn SetSharedRequest(name String, shared bool) PrintRequest
```

#### `StatusClass`

Returns the style class of a printer state.

```foundation
fn StatusClass(status PrinterStatus) String
```

#### `StatusLabel`

Returns the readable name of a printer state.

```foundation
fn StatusLabel(status PrinterStatus) String
```

#### `Submit`

Prints a document and returns the id of the new job.

```foundation
task Submit($name String, $title String, $documentFormat String, $options JobOptions, $known Option<Capabilities>, $document own Bytes) Result<i32, PrintError>
```

#### `SubmitRequest`

Builds the request that prints a document on a queue.

```foundation
fn SubmitRequest(name String, title String, documentFormat String, options JobOptions, known Option<Capabilities>) PrintRequest
```

#### `TextTag`

Tags free text.

```foundation
fn TextTag() u64
```

#### `TextValue`

Makes a value that carries text.

```foundation
fn TextValue(tag u64, text String) IppValue
```

#### `UnsupportedGroup`

Opens the attributes a server did not support.

```foundation
fn UnsupportedGroup() u64
```

#### `UriTag`

Tags a URI.

```foundation
fn UriTag() u64
```

#### `WatchJob`

Hands a submitted job to the Printers service, which follows it and
posts a notification when it completes or fails. The service starts
through D-Bus activation.

```foundation
fn WatchJob(printer Printer, jobId i32, title String) void
```

#### `WatchJobNamed`

/ Lets the printers service follow a job of a printer known by name.

```foundation
fn WatchJobNamed(printer String, jobId i32, title String) void
```

#### `WriteTestPage`

Writes an A4 test page as a PDF at a path: name, model and time, colour
swatches, a grey ramp, fine lines and circles to check alignment.

```foundation
fn WriteTestPage(printer Printer, path String) Result<String, PrintError>
```
