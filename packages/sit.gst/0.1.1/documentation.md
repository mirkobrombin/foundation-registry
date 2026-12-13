# Foundation API Reference

## Package `sit.gst`

### Types

#### `Bin`

Holds one reference to a native Bin.

```foundation
struct Bin
```

Implements: `IsBin`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Buffer`

Holds one reference to a native Buffer.

```foundation
struct Buffer
```

Implements: `IsBuffer`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `BufferCounter`

Counts buffers passing through a pad across streaming threads.

```foundation
struct BufferCounter
```

##### Methods

###### `Count`

Returns the number of buffers seen so far.

```foundation
fn Count(self) i32
```

#### `Bus`

Holds one reference to a native Bus.

```foundation
struct Bus
```

Implements: `IsBus`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Caps`

Holds one reference to a native Caps.

```foundation
struct Caps
```

Implements: `IsCaps`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Element`

Holds one reference to a native Element.

```foundation
struct Element
```

Implements: `IsElement`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `ElementFactory`

Holds one reference to a native ElementFactory.

```foundation
struct ElementFactory
```

Implements: `IsElementFactory`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `GhostPad`

Holds one reference to a native GhostPad.

```foundation
struct GhostPad
```

Implements: `IsGhostPad`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Message`

Holds one reference to a native Message.

```foundation
struct Message
```

Implements: `IsMessage`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `MessageDiagnostic`

Holds the diagnostic information from a GStreamer error message.

```foundation
struct MessageDiagnostic
```

Fields:

- `Source String`

  Name of the object that reported the error.
- `Message String`

  Human-readable error from the element.
- `Debug String`

  Debugging detail, if provided by the element.

#### `MessageParseStateChangedResult`

Holds the values returned by gst_message_parse_state_changed.

```foundation
struct MessageParseStateChangedResult
```

Fields:

- `Oldstate State`

  Holds the oldstate value.
- `Newstate State`

  Holds the newstate value.
- `Pending State`

  Holds the pending value.

#### `NativeEventHeader`

GstEvent through type, including the GstMiniObject prefix.

```foundation
struct NativeEventHeader
```

Fields:

- `ObjectType usize`

  Runtime type of the mini object.
- `References i32`

  Reference count.
- `Locks i32`

  Lock state.
- `Flags u32`

  Mini object flags.
- `Copy *void`

  Copy callback.
- `Dispose *void`

  Dispose callback.
- `Free *void`

  Free callback.
- `PrivateNumber u32`

  Reserved mini object integer.
- `PrivateData *void`

  Reserved mini object pointer.
- `Kind u32`

  Native event type.

#### `NativeMessageHeader`

GstMessage through src, including the GstMiniObject prefix.

```foundation
struct NativeMessageHeader
```

Fields:

- `ObjectType usize`

  Runtime type of the mini object.
- `References i32`

  Reference count.
- `Locks i32`

  Lock state.
- `Flags u32`

  Mini object flags.
- `Copy *void`

  Copy callback.
- `Dispose *void`

  Dispose callback.
- `Free *void`

  Free callback.
- `PrivateNumber u32`

  Reserved mini object integer.
- `PrivateData *void`

  Reserved mini object pointer.
- `Kind u32`

  Native message type.
- `Timestamp u64`

  Message timestamp.
- `Source *void`

  Object that posted the message.

#### `Object`

Holds one reference to a native Object.

```foundation
struct Object
```

Implements: `IsObject`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Pad`

Holds one reference to a native Pad.

```foundation
struct Pad
```

Implements: `IsPad`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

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

A pad event delivered during a probe.

```foundation
struct PadEvent
```

Fields:

- `Name String`

  The GStreamer event name, for example "caps" or "reconfigure".
- `Caps Option<Caps>`

  Negotiated capabilities, present only for a caps event.

#### `Pipeline`

Holds one reference to a native Pipeline.

```foundation
struct Pipeline
```

Implements: `IsPipeline`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `Sample`

Holds one reference to a native Sample.

```foundation
struct Sample
```

Implements: `IsSample`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `TagList`

Holds one reference to a native TagList.

```foundation
struct TagList
```

Implements: `IsTagList`.

##### Methods

###### `IsNull`

Tells that the wrapper holds no instance.

```foundation
fn IsNull(self) bool
```

###### `Pointer`

Returns the native instance.

SAFETY: the pointer is valid while this wrapper is alive.

```foundation
fn Pointer(self) *void
```

#### `VideoSize`

The width and height of a raw video frame.

```foundation
struct VideoSize
```

Fields:

- `Width i32`

  The frame width in pixels.
- `Height i32`

  The frame height in pixels.

### Enums

#### `CoreError`

Core errors are errors inside the core GStreamer library.

```foundation
enum CoreError
```

Variants:

- `Failed`

  The Failed value.
- `TooLazy`

  The TooLazy value.
- `NotImplemented`

  The NotImplemented value.
- `StateChange`

  The StateChange value.
- `Pad`

  The Pad value.
- `Thread`

  The Thread value.
- `Negotiation`

  The Negotiation value.
- `Event`

  The Event value.
- `Seek`

  The Seek value.
- `Caps`

  The Caps value.
- `Tag`

  The Tag value.
- `MissingPlugin`

  The MissingPlugin value.
- `Clock`

  The Clock value.
- `Disabled`

  The Disabled value.
- `NumErrors`

  The NumErrors value.

#### `FlowReturn`

The result of passing data to a pad.

```foundation
enum FlowReturn
```

Variants:

- `CustomSuccess2`

  The CustomSuccess2 value.
- `CustomSuccess1`

  The CustomSuccess1 value.
- `CustomSuccess`

  The CustomSuccess value.
- `Ok`

  The Ok value.
- `NotLinked`

  The NotLinked value.
- `Flushing`

  The Flushing value.
- `Eos`

  The Eos value.
- `NotNegotiated`

  The NotNegotiated value.
- `Error`

  The Error value.
- `NotSupported`

  The NotSupported value.
- `CustomError`

  The CustomError value.
- `CustomError1`

  The CustomError1 value.
- `CustomError2`

  The CustomError2 value.

#### `Format`

Standard predefined formats

```foundation
enum Format
```

Variants:

- `Undefined`

  The Undefined value.
- `Default`

  The Default value.
- `Bytes`

  The Bytes value.
- `Time`

  The Time value.
- `Buffers`

  The Buffers value.
- `Percent`

  The Percent value.

#### `ResourceError`

Resource errors are for any resource used by an element: memory, files,
network connections, process space, ...

```foundation
enum ResourceError
```

Variants:

- `Failed`

  The Failed value.
- `TooLazy`

  The TooLazy value.
- `NotFound`

  The NotFound value.
- `Busy`

  The Busy value.
- `OpenRead`

  The OpenRead value.
- `OpenWrite`

  The OpenWrite value.
- `OpenReadWrite`

  The OpenReadWrite value.
- `Close`

  The Close value.
- `Read`

  The Read value.
- `Write`

  The Write value.
- `Seek`

  The Seek value.
- `Sync`

  The Sync value.
- `Settings`

  The Settings value.
- `NoSpaceLeft`

  The NoSpaceLeft value.
- `NotAuthorized`

  The NotAuthorized value.
- `NumErrors`

  The NumErrors value.

#### `State`

The possible states an element can be in.

```foundation
enum State
```

Variants:

- `VoidPending`

  The VoidPending value.
- `Null`

  The Null value.
- `Ready`

  The Ready value.
- `Paused`

  The Paused value.
- `Playing`

  The Playing value.

#### `StateChangeReturn`

The possible return values from a state change function such as
gst_element_set_state().

```foundation
enum StateChangeReturn
```

Variants:

- `Failure`

  The Failure value.
- `Success`

  The Success value.
- `Async`

  The Async value.
- `NoPreroll`

  The NoPreroll value.

#### `StreamError`

Stream errors are for anything related to the stream being processed: format
errors, media type errors, ...

```foundation
enum StreamError
```

Variants:

- `Failed`

  The Failed value.
- `TooLazy`

  The TooLazy value.
- `NotImplemented`

  The NotImplemented value.
- `TypeNotFound`

  The TypeNotFound value.
- `WrongType`

  The WrongType value.
- `CodecNotFound`

  The CodecNotFound value.
- `Decode`

  The Decode value.
- `Encode`

  The Encode value.
- `Demux`

  The Demux value.
- `Mux`

  The Mux value.
- `Format`

  The Format value.
- `Decrypt`

  The Decrypt value.
- `DecryptNokey`

  The DecryptNokey value.
- `NumErrors`

  The NumErrors value.

### Contracts

#### `IsBin`

#GstBin is an element that can contain other #GstElement, allowing them to be
managed as a group.

```foundation
contract IsBin
```

Extends: `IsElement`.

Methods:

##### `Add`

Adds the given element to the bin.

```foundation
fn Add(self, element IsElement) bool
```

#### `IsBuffer`

Buffers are the basic unit of data transfer in GStreamer.

```foundation
contract IsBuffer
```

Methods:

##### `GetSize`

Gets the total size of the memory blocks in @buffer.

```foundation
fn GetSize(self) usize
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsBus`

The #GstBus is an object responsible for delivering #GstMessage packets in a
first-in first-out way from the streaming threads (see #GstTask) to the
application.

```foundation
contract IsBus
```

Extends: `IsObject`.

Methods:

##### `AddSignalWatch`

Adds a bus signal watch to the default main context with the default
priority ( %G_PRIORITY_DEFAULT ).

```foundation
fn AddSignalWatch(self) void
```

##### `RemoveSignalWatch`

Removes a signal watch previously added with gst_bus_add_signal_watch().

```foundation
fn RemoveSignalWatch(self) void
```

#### `IsCaps`

Caps (capabilities) are lightweight refcounted objects describing media
types.

```foundation
contract IsCaps
```

Methods:

##### `GetSize`

Gets the number of structures contained in @caps.

```foundation
fn GetSize(self) u32
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsElement`

GstElement is the abstract base class needed to construct an element that can
be used in a GStreamer pipeline.

```foundation
contract IsElement
```

Extends: `IsObject`.

Methods:

##### `AddPad`

Adds a pad (link point) to @element.

```foundation
fn AddPad(self, pad IsPad) bool
```

##### `GetBus`

Returns the bus of the element.

```foundation
fn GetBus(self) Option<Bus>
```

##### `GetStaticPad`

Retrieves a pad from @element by name.

```foundation
fn GetStaticPad(self, name String) Option<Pad>
```

##### `Link`

Links @src to @dest.

```foundation
fn Link(self, dest IsElement) bool
```

##### `QueryDuration`

Queries an element (usually top-level pipeline or playbin element) for
the total stream duration in nanoseconds.

```foundation
fn QueryDuration(self, format Format) Option<i64>
```

##### `QueryPosition`

Queries an element (usually top-level pipeline or playbin element) for
the stream position in nanoseconds.

```foundation
fn QueryPosition(self, format Format) Option<i64>
```

##### `SeekSimple`

Simple API to perform a seek on the given element, meaning it just seeks
to the given position relative to the start of the stream.

```foundation
fn SeekSimple(self, format Format, seekFlags u32, seekPos i64) bool
```

##### `SetState`

Sets the state of the element.

```foundation
fn SetState(self, state State) StateChangeReturn
```

#### `IsElementFactory`

#GstElementFactory is used to create instances of elements.

```foundation
contract IsElementFactory
```

Methods:

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsGhostPad`

GhostPads are useful when organizing pipelines with #GstBin like elements.

```foundation
contract IsGhostPad
```

Methods:

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsMessage`

Messages are implemented as a subclass of #GstMiniObject with a generic
#GstStructure as the content.

```foundation
contract IsMessage
```

Methods:

##### `ParseStateChanged`

Extracts the old and new states from the GstMessage.

```foundation
fn ParseStateChanged(self) MessageParseStateChangedResult
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsObject`

#GstObject provides a root for the object hierarchy tree filed in by the
GStreamer library.

```foundation
contract IsObject
```

Extends: `IsInitiallyUnowned`.

#### `IsPad`

A #GstElement is linked to other elements via "pads", which are extremely
light-weight generic link points.

```foundation
contract IsPad
```

Extends: `IsObject`.

#### `IsPipeline`

A #GstPipeline is a special #GstBin used as the toplevel container for the
filter graph.

```foundation
contract IsPipeline
```

Extends: `IsBin`.

#### `IsSample`

A #GstSample is a small object containing data, a type, timing and extra
arbitrary information.

```foundation
contract IsSample
```

Methods:

##### `GetBuffer`

Get the buffer associated with @sample

```foundation
fn GetBuffer(self) Option<Buffer>
```

##### `GetCaps`

Get the caps associated with @sample

```foundation
fn GetCaps(self) Option<Caps>
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

#### `IsTagList`

List of tags and values used to describe media metadata.

```foundation
contract IsTagList
```

Methods:

##### `GetUint`

Copies the contents for the given tag into the value, merging multiple
values into one if multiple values are associated with the tag.

```foundation
fn GetUint(self, tag String) Option<u32>
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

### Functions

#### `BinFrom`

Wraps a native Bin, taking its reference when full.

SAFETY: the pointer must be a live Bin instance.

```foundation
fn BinFrom(pointer *void, full bool) Bin
```

#### `BinFromNullable`

Wraps a borrowed native Bin that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Bin.

```foundation
fn BinFromNullable(pointer *void) Bin
```

#### `BinFromOptional`

Wraps a native Bin that may be null.

SAFETY: the pointer must be null or a live Bin.

```foundation
fn BinFromOptional(pointer *void, full bool) Option<Bin>
```

#### `BinType`

Returns the registered type of Bin.

```foundation
fn BinType() usize
```

#### `BufferFrom`

Wraps a native Buffer, taking its reference when full.

SAFETY: the pointer must be a live Buffer instance.

```foundation
fn BufferFrom(pointer *void, full bool) Buffer
```

#### `BufferFromNullable`

Wraps a borrowed native Buffer that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Buffer.

```foundation
fn BufferFromNullable(pointer *void) Buffer
```

#### `BufferFromOptional`

Wraps a native Buffer that may be null.

SAFETY: the pointer must be null or a live Buffer.

```foundation
fn BufferFromOptional(pointer *void, full bool) Option<Buffer>
```

#### `BufferNativeBytes`

Copies the contents of a buffer into a native GBytes block.

```foundation
fn BufferNativeBytes(buffer Buffer) Option<NativeBytes>
```

#### `BufferType`

Returns the registered type of Buffer.

```foundation
fn BufferType() usize
```

#### `BusFrom`

Wraps a native Bus, taking its reference when full.

SAFETY: the pointer must be a live Bus instance.

```foundation
fn BusFrom(pointer *void, full bool) Bus
```

#### `BusFromNullable`

Wraps a borrowed native Bus that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Bus.

```foundation
fn BusFromNullable(pointer *void) Bus
```

#### `BusFromOptional`

Wraps a native Bus that may be null.

SAFETY: the pointer must be null or a live Bus.

```foundation
fn BusFromOptional(pointer *void, full bool) Option<Bus>
```

#### `BusType`

Returns the registered type of Bus.

```foundation
fn BusType() usize
```

#### `CapsFrom`

Wraps a native Caps, taking its reference when full.

SAFETY: the pointer must be a live Caps instance.

```foundation
fn CapsFrom(pointer *void, full bool) Caps
```

#### `CapsFromNullable`

Wraps a borrowed native Caps that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Caps.

```foundation
fn CapsFromNullable(pointer *void) Caps
```

#### `CapsFromOptional`

Wraps a native Caps that may be null.

SAFETY: the pointer must be null or a live Caps.

```foundation
fn CapsFromOptional(pointer *void, full bool) Option<Caps>
```

#### `CapsFromString`

Converts @caps from a string representation.

```foundation
fn CapsFromString(string String) Option<Caps>
```

#### `CapsMediaType`

Returns the media type of the first structure of the caps.

```foundation
fn CapsMediaType(caps Caps) String
```

#### `CapsType`

Returns the registered type of Caps.

```foundation
fn CapsType() usize
```

#### `CapsVideoSize`

Returns the frame size raw video caps describe.

```foundation
fn CapsVideoSize(caps Caps) Option<VideoSize>
```

#### `ConnectMessageOf`

Calls handler for each message of one type posted on a bus that has a
signal watch, such as "eos", "error" or "tag".

```foundation
fn ConnectMessageOf(bus Bus, kind String, $handler fn(Message) void) u64
```

#### `CoreErrorFrom`

Returns the CoreError for a native value.

```foundation
fn CoreErrorFrom(value i32) CoreError
```

#### `CoreErrorValue`

Returns the native value of a CoreError.

```foundation
fn CoreErrorValue(value CoreError) i32
```

#### `CountBuffers`

Installs a buffer probe. The returned counter remains readable after
the pad has been destroyed.

```foundation
fn CountBuffers(pad Pad) BufferCounter
```

#### `ElementByName`

Finds an element by name inside a bin.

```foundation
fn ElementByName(bin IsElement, name String) Option<Element>
```

#### `ElementFactoryFind`

Search for an element factory of the given name.

```foundation
fn ElementFactoryFind(name String) Option<ElementFactory>
```

#### `ElementFactoryFrom`

Wraps a native ElementFactory, taking its reference when full.

SAFETY: the pointer must be a live ElementFactory instance.

```foundation
fn ElementFactoryFrom(pointer *void, full bool) ElementFactory
```

#### `ElementFactoryFromNullable`

Wraps a borrowed native ElementFactory that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live ElementFactory.

```foundation
fn ElementFactoryFromNullable(pointer *void) ElementFactory
```

#### `ElementFactoryFromOptional`

Wraps a native ElementFactory that may be null.

SAFETY: the pointer must be null or a live ElementFactory.

```foundation
fn ElementFactoryFromOptional(pointer *void, full bool) Option<ElementFactory>
```

#### `ElementFactoryMake`

Create a new element of the type defined by the given element factory.

```foundation
fn ElementFactoryMake(factoryname String, name String) Option<Element>
```

#### `ElementFactoryType`

Returns the registered type of ElementFactory.

```foundation
fn ElementFactoryType() usize
```

#### `ElementFrom`

Wraps a native Element, taking its reference when full.

SAFETY: the pointer must be a live Element instance.

```foundation
fn ElementFrom(pointer *void, full bool) Element
```

#### `ElementFromNullable`

Wraps a borrowed native Element that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Element.

```foundation
fn ElementFromNullable(pointer *void) Element
```

#### `ElementFromOptional`

Wraps a native Element that may be null.

SAFETY: the pointer must be null or a live Element.

```foundation
fn ElementFromOptional(pointer *void, full bool) Option<Element>
```

#### `ElementType`

Returns the registered type of Element.

```foundation
fn ElementType() usize
```

#### `ErrorDiagnostic`

Reads the source, error and debugging detail of an error message.

```foundation
fn ErrorDiagnostic(message Message) MessageDiagnostic
```

#### `FlowReturnFrom`

Returns the FlowReturn for a native value.

```foundation
fn FlowReturnFrom(value i32) FlowReturn
```

#### `FlowReturnValue`

Returns the native value of a FlowReturn.

```foundation
fn FlowReturnValue(value FlowReturn) i32
```

#### `FormatFrom`

Returns the Format for a native value.

```foundation
fn FormatFrom(value i32) Format
```

#### `FormatValue`

Returns the native value of a Format.

```foundation
fn FormatValue(value Format) i32
```

#### `GhostPadFrom`

Wraps a native GhostPad, taking its reference when full.

SAFETY: the pointer must be a live GhostPad instance.

```foundation
fn GhostPadFrom(pointer *void, full bool) GhostPad
```

#### `GhostPadFromNullable`

Wraps a borrowed native GhostPad that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live GhostPad.

```foundation
fn GhostPadFromNullable(pointer *void) GhostPad
```

#### `GhostPadFromOptional`

Wraps a native GhostPad that may be null.

SAFETY: the pointer must be null or a live GhostPad.

```foundation
fn GhostPadFromOptional(pointer *void, full bool) Option<GhostPad>
```

#### `GhostPadType`

Returns the registered type of GhostPad.

```foundation
fn GhostPadType() usize
```

#### `Init`

Initializes GStreamer once for the process; later calls do nothing.

```foundation
fn Init() Result<void, Error>
```

#### `IsInitialized`

Use this function to check if GStreamer has been initialized with gst_init()
or gst_init_check().

```foundation
fn IsInitialized() bool
```

#### `MessageError`

Returns the error an error message carries.

```foundation
fn MessageError(message Message) Error
```

#### `MessageFrom`

Wraps a native Message, taking its reference when full.

SAFETY: the pointer must be a live Message instance.

```foundation
fn MessageFrom(pointer *void, full bool) Message
```

#### `MessageFromNullable`

Wraps a borrowed native Message that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Message.

```foundation
fn MessageFromNullable(pointer *void) Message
```

#### `MessageFromOptional`

Wraps a native Message that may be null.

SAFETY: the pointer must be null or a live Message.

```foundation
fn MessageFromOptional(pointer *void, full bool) Option<Message>
```

#### `MessageTags`

Returns the tags a tag message carries.

```foundation
fn MessageTags(message Message) TagList
```

#### `MessageType`

Returns the registered type of Message.

```foundation
fn MessageType() usize
```

#### `MessageTypeAny`

The Any flag of MessageType.

```foundation
fn MessageTypeAny() u32
```

#### `MessageTypeApplication`

The Application flag of MessageType.

```foundation
fn MessageTypeApplication() u32
```

#### `MessageTypeAsyncDone`

The AsyncDone flag of MessageType.

```foundation
fn MessageTypeAsyncDone() u32
```

#### `MessageTypeAsyncStart`

The AsyncStart flag of MessageType.

```foundation
fn MessageTypeAsyncStart() u32
```

#### `MessageTypeBuffering`

The Buffering flag of MessageType.

```foundation
fn MessageTypeBuffering() u32
```

#### `MessageTypeClockLost`

The ClockLost flag of MessageType.

```foundation
fn MessageTypeClockLost() u32
```

#### `MessageTypeClockProvide`

The ClockProvide flag of MessageType.

```foundation
fn MessageTypeClockProvide() u32
```

#### `MessageTypeDeviceAdded`

The DeviceAdded flag of MessageType.

```foundation
fn MessageTypeDeviceAdded() u32
```

#### `MessageTypeDeviceChanged`

The DeviceChanged flag of MessageType.

```foundation
fn MessageTypeDeviceChanged() u32
```

#### `MessageTypeDeviceMonitorStarted`

The DeviceMonitorStarted flag of MessageType.

```foundation
fn MessageTypeDeviceMonitorStarted() u32
```

#### `MessageTypeDeviceRemoved`

The DeviceRemoved flag of MessageType.

```foundation
fn MessageTypeDeviceRemoved() u32
```

#### `MessageTypeDurationChanged`

The DurationChanged flag of MessageType.

```foundation
fn MessageTypeDurationChanged() u32
```

#### `MessageTypeElement`

The Element flag of MessageType.

```foundation
fn MessageTypeElement() u32
```

#### `MessageTypeEos`

The Eos flag of MessageType.

```foundation
fn MessageTypeEos() u32
```

#### `MessageTypeError`

The Error flag of MessageType.

```foundation
fn MessageTypeError() u32
```

#### `MessageTypeExtended`

The Extended flag of MessageType.

```foundation
fn MessageTypeExtended() u32
```

#### `MessageTypeHaveContext`

The HaveContext flag of MessageType.

```foundation
fn MessageTypeHaveContext() u32
```

#### `MessageTypeInfo`

The Info flag of MessageType.

```foundation
fn MessageTypeInfo() u32
```

#### `MessageTypeInstantRateRequest`

The InstantRateRequest flag of MessageType.

```foundation
fn MessageTypeInstantRateRequest() u32
```

#### `MessageTypeLatency`

The Latency flag of MessageType.

```foundation
fn MessageTypeLatency() u32
```

#### `MessageTypeNeedContext`

The NeedContext flag of MessageType.

```foundation
fn MessageTypeNeedContext() u32
```

#### `MessageTypeNewClock`

The NewClock flag of MessageType.

```foundation
fn MessageTypeNewClock() u32
```

#### `MessageTypeProgress`

The Progress flag of MessageType.

```foundation
fn MessageTypeProgress() u32
```

#### `MessageTypePropertyNotify`

The PropertyNotify flag of MessageType.

```foundation
fn MessageTypePropertyNotify() u32
```

#### `MessageTypeQos`

The Qos flag of MessageType.

```foundation
fn MessageTypeQos() u32
```

#### `MessageTypeRedirect`

The Redirect flag of MessageType.

```foundation
fn MessageTypeRedirect() u32
```

#### `MessageTypeRequestState`

The RequestState flag of MessageType.

```foundation
fn MessageTypeRequestState() u32
```

#### `MessageTypeResetTime`

The ResetTime flag of MessageType.

```foundation
fn MessageTypeResetTime() u32
```

#### `MessageTypeSegmentDone`

The SegmentDone flag of MessageType.

```foundation
fn MessageTypeSegmentDone() u32
```

#### `MessageTypeSegmentStart`

The SegmentStart flag of MessageType.

```foundation
fn MessageTypeSegmentStart() u32
```

#### `MessageTypeStateChanged`

The StateChanged flag of MessageType.

```foundation
fn MessageTypeStateChanged() u32
```

#### `MessageTypeStateDirty`

The StateDirty flag of MessageType.

```foundation
fn MessageTypeStateDirty() u32
```

#### `MessageTypeStepDone`

The StepDone flag of MessageType.

```foundation
fn MessageTypeStepDone() u32
```

#### `MessageTypeStepStart`

The StepStart flag of MessageType.

```foundation
fn MessageTypeStepStart() u32
```

#### `MessageTypeStreamCollection`

The StreamCollection flag of MessageType.

```foundation
fn MessageTypeStreamCollection() u32
```

#### `MessageTypeStreamStart`

The StreamStart flag of MessageType.

```foundation
fn MessageTypeStreamStart() u32
```

#### `MessageTypeStreamStatus`

The StreamStatus flag of MessageType.

```foundation
fn MessageTypeStreamStatus() u32
```

#### `MessageTypeStreamsSelected`

The StreamsSelected flag of MessageType.

```foundation
fn MessageTypeStreamsSelected() u32
```

#### `MessageTypeStructureChange`

The StructureChange flag of MessageType.

```foundation
fn MessageTypeStructureChange() u32
```

#### `MessageTypeTag`

The Tag flag of MessageType.

```foundation
fn MessageTypeTag() u32
```

#### `MessageTypeToc`

The Toc flag of MessageType.

```foundation
fn MessageTypeToc() u32
```

#### `MessageTypeUnknown`

The Unknown flag of MessageType.

```foundation
fn MessageTypeUnknown() u32
```

#### `MessageTypeWarning`

The Warning flag of MessageType.

```foundation
fn MessageTypeWarning() u32
```

#### `MessageWarning`

Returns the error a warning message carries.

```foundation
fn MessageWarning(message Message) Error
```

#### `NewBin`

Creates a new bin with the given name.

```foundation
fn NewBin(name String) Bin
```

#### `NewGhostPad`

Create a new ghostpad with @target as the target.

```foundation
fn NewGhostPad(name String, target IsPad) GhostPad
```

#### `NewPipeline`

Create a new pipeline with the given name.

```foundation
fn NewPipeline(name String) Pipeline
```

#### `ObjectFrom`

Wraps a native Object, taking its reference when full.

SAFETY: the pointer must be a live Object instance.

```foundation
fn ObjectFrom(pointer *void, full bool) Object
```

#### `ObjectFromNullable`

Wraps a borrowed native Object that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Object.

```foundation
fn ObjectFromNullable(pointer *void) Object
```

#### `ObjectFromOptional`

Wraps a native Object that may be null.

SAFETY: the pointer must be null or a live Object.

```foundation
fn ObjectFromOptional(pointer *void, full bool) Option<Object>
```

#### `ObjectType`

Returns the registered type of Object.

```foundation
fn ObjectType() usize
```

#### `PadFrom`

Wraps a native Pad, taking its reference when full.

SAFETY: the pointer must be a live Pad instance.

```foundation
fn PadFrom(pointer *void, full bool) Pad
```

#### `PadFromNullable`

Wraps a borrowed native Pad that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Pad.

```foundation
fn PadFromNullable(pointer *void) Pad
```

#### `PadFromOptional`

Wraps a native Pad that may be null.

SAFETY: the pointer must be null or a live Pad.

```foundation
fn PadFromOptional(pointer *void, full bool) Option<Pad>
```

#### `PadType`

Returns the registered type of Pad.

```foundation
fn PadType() usize
```

#### `ParseLaunch`

Parses a pipeline description and rejects partially built pipelines.

```foundation
fn ParseLaunch(description String) Result<Element, Error>
```

#### `PipelineFrom`

Wraps a native Pipeline, taking its reference when full.

SAFETY: the pointer must be a live Pipeline instance.

```foundation
fn PipelineFrom(pointer *void, full bool) Pipeline
```

#### `PipelineFromNullable`

Wraps a borrowed native Pipeline that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Pipeline.

```foundation
fn PipelineFromNullable(pointer *void) Pipeline
```

#### `PipelineFromOptional`

Wraps a native Pipeline that may be null.

SAFETY: the pointer must be null or a live Pipeline.

```foundation
fn PipelineFromOptional(pointer *void, full bool) Option<Pipeline>
```

#### `PipelineType`

Returns the registered type of Pipeline.

```foundation
fn PipelineType() usize
```

#### `PostedBy`

Reports whether this element posted a message.

```foundation
fn PostedBy(message Message, element IsElement) bool
```

#### `ProbeEvents`

Watches upstream and downstream events. Return false to drop an event.
The handler runs on the thread that passes the event through the pad.

```foundation
fn ProbeEvents(pad Pad, $handler fn(PadEvent) bool) u64
```

#### `RemoveProbe`

Removes an installed probe from a pad.

```foundation
fn RemoveProbe(pad Pad, id u64) void
```

#### `ResourceErrorFrom`

Returns the ResourceError for a native value.

```foundation
fn ResourceErrorFrom(value i32) ResourceError
```

#### `ResourceErrorValue`

Returns the native value of a ResourceError.

```foundation
fn ResourceErrorValue(value ResourceError) i32
```

#### `RetainBuffer`

Takes one reference to a native Buffer.

SAFETY: the pointer must be a live Buffer instance.

```foundation
fn RetainBuffer(pointer *void) *void
```

#### `RetainCaps`

Takes one reference to a native Caps.

SAFETY: the pointer must be a live Caps instance.

```foundation
fn RetainCaps(pointer *void) *void
```

#### `RetainMessage`

Takes one reference to a native Message.

SAFETY: the pointer must be a live Message instance.

```foundation
fn RetainMessage(pointer *void) *void
```

#### `RetainSample`

Takes one reference to a native Sample.

SAFETY: the pointer must be a live Sample instance.

```foundation
fn RetainSample(pointer *void) *void
```

#### `RetainTagList`

Takes one reference to a native TagList.

SAFETY: the pointer must be a live TagList instance.

```foundation
fn RetainTagList(pointer *void) *void
```

#### `SampleFrom`

Wraps a native Sample, taking its reference when full.

SAFETY: the pointer must be a live Sample instance.

```foundation
fn SampleFrom(pointer *void, full bool) Sample
```

#### `SampleFromNullable`

Wraps a borrowed native Sample that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live Sample.

```foundation
fn SampleFromNullable(pointer *void) Sample
```

#### `SampleFromOptional`

Wraps a native Sample that may be null.

SAFETY: the pointer must be null or a live Sample.

```foundation
fn SampleFromOptional(pointer *void, full bool) Option<Sample>
```

#### `SampleType`

Returns the registered type of Sample.

```foundation
fn SampleType() usize
```

#### `SeekFlagsAccurate`

The Accurate flag of SeekFlags.

```foundation
fn SeekFlagsAccurate() u32
```

#### `SeekFlagsFlush`

The Flush flag of SeekFlags.

```foundation
fn SeekFlagsFlush() u32
```

#### `SeekFlagsInstantRateChange`

The InstantRateChange flag of SeekFlags.

```foundation
fn SeekFlagsInstantRateChange() u32
```

#### `SeekFlagsKeyUnit`

The KeyUnit flag of SeekFlags.

```foundation
fn SeekFlagsKeyUnit() u32
```

#### `SeekFlagsNone`

The None flag of SeekFlags.

```foundation
fn SeekFlagsNone() u32
```

#### `SeekFlagsSegment`

The Segment flag of SeekFlags.

```foundation
fn SeekFlagsSegment() u32
```

#### `SeekFlagsSkip`

The Skip flag of SeekFlags.

```foundation
fn SeekFlagsSkip() u32
```

#### `SeekFlagsSnapAfter`

The SnapAfter flag of SeekFlags.

```foundation
fn SeekFlagsSnapAfter() u32
```

#### `SeekFlagsSnapBefore`

The SnapBefore flag of SeekFlags.

```foundation
fn SeekFlagsSnapBefore() u32
```

#### `SeekFlagsSnapNearest`

The SnapNearest flag of SeekFlags.

```foundation
fn SeekFlagsSnapNearest() u32
```

#### `SeekFlagsTrickmode`

The Trickmode flag of SeekFlags.

```foundation
fn SeekFlagsTrickmode() u32
```

#### `SeekFlagsTrickmodeForwardPredicted`

The TrickmodeForwardPredicted flag of SeekFlags.

```foundation
fn SeekFlagsTrickmodeForwardPredicted() u32
```

#### `SeekFlagsTrickmodeKeyUnits`

The TrickmodeKeyUnits flag of SeekFlags.

```foundation
fn SeekFlagsTrickmodeKeyUnits() u32
```

#### `SeekFlagsTrickmodeNoAudio`

The TrickmodeNoAudio flag of SeekFlags.

```foundation
fn SeekFlagsTrickmodeNoAudio() u32
```

#### `SendEos`

Requests end of stream, so encoders and muxers can drain.

```foundation
fn SendEos(element IsElement) bool
```

#### `SetObjectArgument`

Sets an element property from its GStreamer text representation if present.

```foundation
fn SetObjectArgument(element IsElement, name String, value String) bool
```

#### `StateChangeReturnFrom`

Returns the StateChangeReturn for a native value.

```foundation
fn StateChangeReturnFrom(value i32) StateChangeReturn
```

#### `StateChangeReturnValue`

Returns the native value of a StateChangeReturn.

```foundation
fn StateChangeReturnValue(value StateChangeReturn) i32
```

#### `StateFrom`

Returns the State for a native value.

```foundation
fn StateFrom(value i32) State
```

#### `StateValue`

Returns the native value of a State.

```foundation
fn StateValue(value State) i32
```

#### `StreamErrorFrom`

Returns the StreamError for a native value.

```foundation
fn StreamErrorFrom(value i32) StreamError
```

#### `StreamErrorValue`

Returns the native value of a StreamError.

```foundation
fn StreamErrorValue(value StreamError) i32
```

#### `TagListFrom`

Wraps a native TagList, taking its reference when full.

SAFETY: the pointer must be a live TagList instance.

```foundation
fn TagListFrom(pointer *void, full bool) TagList
```

#### `TagListFromNullable`

Wraps a borrowed native TagList that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live TagList.

```foundation
fn TagListFromNullable(pointer *void) TagList
```

#### `TagListFromOptional`

Wraps a native TagList that may be null.

SAFETY: the pointer must be null or a live TagList.

```foundation
fn TagListFromOptional(pointer *void, full bool) Option<TagList>
```

#### `TagListType`

Returns the registered type of TagList.

```foundation
fn TagListType() usize
```

#### `TagSample`

Returns the first sample of a tag, such as embedded cover art.

```foundation
fn TagSample(tags TagList, tag String) Option<Sample>
```

#### `TagText`

Returns the first text value of a tag, if the list has one.

```foundation
fn TagText(tags TagList, tag String) Option<String>
```
