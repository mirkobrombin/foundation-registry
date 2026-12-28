# Foundation API Reference

## Package `virtualization`

### Types

#### `Answer`

```foundation
struct Answer
```

Fields:

- `Value u64`
- `Rbx u64`
- `Rcx u64`
- `Rdx u64`

#### `AppPieces`

Puts together the apps the guest's tasks describe, each sent in pieces
of the task channel: TASK numbers the app within the list, X is the
size of its description, Y where the piece goes and FLAGS the round of
the list. A description is the app's name and label, each ended by a
zero byte, then the icon. APPS LISTED ends the round, with TASK apps.

```foundation
struct AppPieces
```

##### Methods

###### `Take`

Takes a message of the task channel, returning whether it was about
the apps.

```foundation
fn Take(&self, entry Block) bool
```

###### `TakeApp`

Hands out the next whole app, its first byte appWhole(), or the
end of a list, a single appsEnd().

```foundation
fn TakeApp(&self) Option<own Bytes>
```

#### `AudioStream`

One stream of the Sinty audio device: a ring in guest memory that the
device walks a period at a time, at the pace of the host clock.

```foundation
struct AudioStream
```

##### Methods

###### `Read`

```foundation
fn Read(self, offset u64) u32
```

###### `Write`

```foundation
fn Write(&self, offset u64, value u32, now u64) void
```

#### `Block`

Memory outside the Foundation heap, addressed by byte offset. Every
access is checked against `size`.

```foundation
struct Block
```

##### Methods

###### `At`

Returns the address of `offset`, panicking when `length` bytes from
it leave the block.

```foundation
fn At(self, offset u64, length u64) *u8
```

###### `CopyFrom`

Copies `length` bytes from another block.

```foundation
fn CopyFrom(self, offset u64, source Block, from u64, length u64) void
```

###### `Peek16`

```foundation
fn Peek16(self, offset u64) u16
```

###### `Peek32`

```foundation
fn Peek32(self, offset u64) u32
```

###### `Peek64`

```foundation
fn Peek64(self, offset u64) u64
```

###### `Peek8`

```foundation
fn Peek8(self, offset u64) u8
```

###### `Poke16`

```foundation
fn Poke16(self, offset u64, value u16) void
```

###### `Poke32`

```foundation
fn Poke32(self, offset u64, value u32) void
```

###### `Poke64`

```foundation
fn Poke64(self, offset u64, value u64) void
```

###### `Poke8`

```foundation
fn Poke8(self, offset u64, value u8) void
```

###### `PokeText`

Writes the bytes of a text.

```foundation
fn PokeText(self, offset u64, value String) void
```

#### `Config`

What a machine is made of and how it runs.

```foundation
struct Config
```

Fields:

- `Boot LinuxBoot`

  Holds the kernel, its initial ramdisk, command line and files.
- `Memory u64`

  Holds the guest memory in MiB.
- `Processors u32`

  Holds how many vCPUs to give, 0 for as many as the host has.
- `Window bool`

  Shows the screen in a window of its own.
- `Input bool`

  Adds the Sinty input device; arm64 guests always get it.
- `Tablet bool`

  Adds a virtio tablet, for a guest that has its driver and not the one
  of the Sinty input device: the pointer follows the host's. A machine
  with the Sinty input device has none.
- `Sound bool`

  Plays what the guest plays on the host's sound server.
- `Network bool`

  Gives the guest a network card; its connections go out as those of
  an ordinary program of the host.
- `Width u32`

  Holds the screen width in pixels.
- `Height u32`

  Holds the screen height in pixels.
- `Order PixelOrder`

  Holds the order of the colour bytes in a pixel.
- `Control String`

  Names the directory other programs drive the machine through, or
  nothing.
- `Heads String`

  Names the Unix socket a program of the host's session connects to
  to show the heads of the display in windows of its own, or nothing.
- `Disk String`

  Names the disk image of the system, or nothing.
- `Data String`

  Names the data disk, created with its metadata and userdata
  partitions when missing, or nothing.
- `Graphics String`

  Names the socket of a vtest server the Sinty pipe connects the
  guest's graphics channels to, or nothing.
- `Gpu String`

  Names the libvirglrenderer the machine renders the guest's graphics
  channels with itself, or nothing. It wins over Graphics.

#### `Control`

A directory through which other programs drive the machine. A file
named `request` there asks for the screen in `latest.png`; a file named
`input` holds lines run one every quarter second:
`move X Y`, `press X Y`, `release X Y` in screen pixels, `key CODE`
with a Linux input key code, `wait`, and for the guest's tasks `place
TASK X Y WIDTH HEIGHT`, `front TASK`, `close TASK`, `launch APP`
and `dump SERVICE [WORDS]`, which writes the service's state, as
`dumpsys` shows it, to `dump.txt`. The other messages the guest sends
about its tasks are added to `tasks.log`, one a line.

```foundation
struct Control
```

##### Methods

###### `Poll`

```foundation
fn Poll(&self, now u64, framebuffer Block, &devices Devices) void
```

###### `Record`

Writes `message` from the guest at the end of `tasks.log`, or of the
dump on its way.

```foundation
fn Record(self, message TaskMessage) void
```

###### `TakeCommand`

Hands out the next command for the guest's tasks, if any.

```foundation
fn TakeCommand(&self) Option<TaskMessage>
```

#### `Devices`

The legacy port space of a PC and the devices on it.

```foundation
struct Devices
```

##### Methods

###### `In`

```foundation
fn In(&self, port u64, size u64) u32
```

###### `Key`

Presses or releases a key of head `head` by its Linux input code.

```foundation
fn Key(&self, head u32, key u32, pressed bool) void
```

###### `Out`

```foundation
fn Out(&self, port u64, size u64, value u32) void
```

###### `Pointer`

Moves the pointer: to `place`, from 0 to 65535 across the screen or
the head it names, when the guest reads absolute positions, or else
by `dx` and `dy` pixels. `buttons` holds left, right and middle in
bits 0 to 2.

```foundation
fn Pointer(&self, place PointerPlace, dx i32, dy i32, buttons u32, wheel i32) void
```

###### `Signal`

Brings the interrupt lines in line with the devices.

```foundation
fn Signal(&self, machine Machine) void
```

###### `TakeReport`

Takes the oldest input the Sinty input device has not been given.

```foundation
fn TakeReport(&self) Option<InputReport>
```

#### `DisplayFrame`

What one commit changed: rows of the screen or of a head drawn by the
host, or the planes of a head whose buffers the host shows as they are.

```foundation
struct DisplayFrame
```

Fields:

- `Head u32`

  Holds the head the commit was for.
- `Buffer u32`

  Holds which of the head's two buffers now shows the frame; the
  screen of head 0 has one buffer.
- `First u32`

  Holds the first changed row.
- `Last u32`

  Holds the last changed row.
- `Layered bool`

  Tells whether the frame is the head's planes, bottom first, in
  Layers, and not rows drawn by the host.
- `Sequence u32`

  Holds the commit's sequence, which the host completes once it
  shows the planes and reads no buffer of the commit before.
- `Layers [4]Layer`

#### `Exit`

A port or memory access a vCPU hands to the device model, or the
reason it stopped. `Answer` takes the value read and, for the pointer
backdoor, the registers the device wrote.

```foundation
struct Exit
```

Fields:

- `Stopped bool`
- `Reason String`
- `Write bool`
- `Port u32`
- `Size u32`
- `Value u64`
- `Mmio bool`
- `Address u64`
- `Backdoor bool`
- `Rax u64`
- `Rbx u64`
- `Rcx u64`
- `Rdx u64`
- `Answer Sender<Answer>`

#### `Fdt`

Builds a flattened device tree: nodes and properties go into the
structure block, property names into the strings block, both
big-endian, and `Place` writes the finished blob into guest memory.

```foundation
struct Fdt
```

##### Methods

###### `Begin`

```foundation
fn Begin(&self, node String) void
```

###### `Cell`

```foundation
fn Cell(&self, key String, value u32) void
```

###### `Cells`

Starts a property of `count` cells, to be followed by `Next`.

```foundation
fn Cells(&self, key String, count u64) void
```

###### `Empty`

```foundation
fn Empty(&self, key String) void
```

###### `End`

```foundation
fn End(&self) void
```

###### `Next`

```foundation
fn Next(&self, value u32) void
```

###### `Pair`

A property of 64-bit values, each as two cells.

```foundation
fn Pair(&self, key String, first u64, second u64) void
```

###### `Place`

Writes the blob at `address`, returning its size.

```foundation
fn Place(&self, ram Ram, address u64) Result<u64, String>
```

###### `Text`

```foundation
fn Text(&self, key String, value String) void
```

###### `Wide`

```foundation
fn Wide(&self, key String, value u64) void
```

#### `FramebufferMode`

Describes a linear framebuffer to the guest.

```foundation
struct FramebufferMode
```

Fields:

- `Address u64`
- `Width u32`
- `Height u32`
- `Stride u32`
- `Order PixelOrder`

#### `Frames`

The two frames of a drawn head, one after the other in a memory file.

```foundation
struct Frames
```

Fields:

- `Descriptor i32`
- `Memory Block`

#### `GpuConnection`

A guest graphics channel the pipe opened, with the end of the socket
pair the GPU task serves.

```foundation
struct GpuConnection
```

Fields:

- `Channel u32`
- `Socket i32`

#### `GpuServer`

The renderer behind every graphics channel of the guest. Each channel is
a vtest client with a context of its own; resources, syncs and their
waits live in tables shared by all of them, so a buffer one guest
process made can be attached to the context of another.

```foundation
struct GpuServer
```

##### Methods

###### `Accept`

Takes a new channel's socket and serves it from now on.

```foundation
fn Accept(&self, &poller Poller, connection GpuConnection) void
```

###### `Drop`

Forgets a channel: its context, what it held, its syncs and waits.

```foundation
fn Drop(&self, &poller Poller, channel u32) void
```

###### `Poll`

Lets the renderer report the fences of a channel's context, or of
every context, and signals what they finished.

```foundation
fn Poll(&self, channel u32) void
```

###### `Serve`

Serves one command the channel sent, or drops the channel when it
hung up or sent something this server cannot follow.

```foundation
fn Serve(&self, &poller Poller, channel u32) void
```

#### `GuestFile`

A file put into the guest's initial RAM disk at a path.

```foundation
struct GuestFile
```

Fields:

- `Path String`
- `Host String`

#### `GuestWindows`

The blobs of the pipe's window, by guest address, so buffers the guest
keeps there can be read and passed on like those in its RAM.

```foundation
struct GuestWindows
```

##### Methods

###### `FileAt`

Returns the file behind the blob that starts at `address`, with
its size, when one does.

```foundation
fn FileAt(self, address u64) Option<WindowFile>
```

###### `Holds`

Tells whether `address` lies in a blob of the window.

```foundation
fn Holds(self, address u64) bool
```

###### `Note`

Records a change of the window, closing the file of a blob that
left.

```foundation
fn Note(&self, change WindowChange) void
```

###### `Span`

Returns the memory of the window at `address` for `length` bytes,
or None when it does not lie in one blob.

```foundation
fn Span(self, address u64, length u64) Option<Block>
```

#### `Head`

One head besides the screen: a display the guest sees plugged in,
drawn by the host into two buffers in turn so the window shows one
while the next frame is put together in the other.

A layered head is not drawn by the host: its planes go out as they
are, and each commit stays open until the host completes it.

```foundation
struct Head
```

#### `HeadRequest`

Asks the display to plug a head in, drawn into the Size bytes at
Pixels or layered when Size is 0, or to unplug it when Width is 0; or,
when Done is set, to complete the head's commits up to Sequence.

```foundation
struct HeadRequest
```

Fields:

- `Head u32`
- `Width u32`
- `Height u32`
- `Pixels u64`
- `Size u64`
- `Done bool`
- `Sequence u32`

#### `InitrdPlace`

Where the initial RAM disk landed.

```foundation
struct InitrdPlace
```

Fields:

- `Address u64`
- `Size u64`

#### `InputReport`

Input from the host for the Sinty input device: the pointer over the
screen or over head `Head`, `Width` by `Height` pixels, with `X` and `Y`
from 0 to 65535, the buttons held in `Buttons` (left, right and middle
in bits 0 to 2) and the wheel turned by `Wheel` notches, positive
towards the user; or a key of head `Head` by its Linux code.

```foundation
struct InputReport
```

Fields:

- `Pointer bool`
- `Head u32`
- `X u32`
- `Y u32`
- `Width u32`
- `Height u32`
- `Buttons u32`
- `Wheel i32`
- `Down bool`
- `Key u32`

#### `Installer`

Passes the files the program asks to install to the guest: each
is copied into the inbox, the disk the guest only reads, and the guest
is told its size. The inbox holds one partition, sinty_inbox, and the
file starts where it does; one at a time, until the guest says how it went.

```foundation
struct Installer
```

##### Methods

###### `Close`

```foundation
fn Close(&self) void
```

###### `Finish`

Ends an install, giving the memory of the inbox's partition back.

```foundation
fn Finish(&self) void
```

###### `Keep`

Keeps a descriptor that came with the program's records.

```foundation
fn Keep(&self, descriptor i32) void
```

###### `Take`

Copies the file whose descriptor came with the last INSTALL into
the inbox, returning its size, or why it cannot be installed.

```foundation
fn Take(&self) Result<u64, String>
```

#### `Layer`

One plane of a head as the guest set it: its buffer, a list of guest
pages, and where its pixels go on the head.

```foundation
struct Layer
```

Fields:

- `Used bool`
- `List u64`
- `Pages u32`
- `Offset u32`
- `Format u32`
- `Stride u32`
- `Width u32`
- `Height u32`
- `X i32`
- `Y i32`

#### `Link`

A Unix socket through which one program of the host's session shows the
heads of the display in windows of its own and sends back their input.

For every head the machine sends OPEN with the width, height, stride
and flags, bit 0 set when the record's descriptor is the memory file of
the head's two frames; TITLE with the length of the text that follows,
padded to whole words, the app id and the title split by a line feed;
FRAME with the frame now shown and its first and last changed rows;
CLOSE when the head goes.

A layered head, whose OPEN carries no descriptor, shows the guest's
buffers themselves. BUFFER passes one as a dma-buf with an id and its
size in two words, low first; FORGET says an id is no longer used.
SCENE holds the commit's sequence and a count, then a record per plane,
bottom first: buffer id, DRM format, x, y, width, height, stride and
offset of the first pixel. The program answers DONE with the sequence
once it shows the scene and reads no buffer of an earlier one; until
then the guest keeps every buffer of the earlier scene.

The program sends POINTER with a position in the head's pixels and the
buttons held, left, middle and right in bits 0 to 2, SCROLL with wheel
steps, positive downwards, KEY with a Linux key code and 1 for pressed,
CLOSE_REQUEST when its window is closed, DONE, LAUNCH with the length of the name of an app to
start in a window of its own, the name following padded to whole
words, and INSTALL with the descriptor of a file the user
chose to install. The machine answers INSTALLED with 1 when the guest
installed it and the length of what the guest said, which follows
padded to whole words. RESIZE asks for a head to take a new width and
height; the machine plugs the head in again at that size and sends OPEN
with it, carrying new frames for a drawn head. MICROPHONE says with 1
that the guest records and with 0 that it stopped; the program answers
ALLOW_MICROPHONE with 1 when the user lets the guest hear the host's
microphone, and with 0 when not or no longer. Without a program the
microphone stays closed. REST with 1 puts the guest to sleep while no
head is open, which also makes it free the memory it can spare; with 0
it wakes the guest. A program that connects is told about every open
head; a new one replaces it.

APPS passes a memory file listing the apps the user installed in the
guest, with their count and the file's size in two words, low first.
Each app takes a word with its length, then its name and its label,
each ended by a zero byte, and its icon, padded to whole words. It is
sent again when the list changes and to a program that connects.

```foundation
struct Link
```

##### Methods

###### `Active`

```foundation
fn Active(self) bool
```

###### `AskCloseHead`

Asks the guest's tasks to end the apps of head `head`.

```foundation
fn AskCloseHead(&self, head u32) void
```

###### `Close`

Closes the program's connection and the socket, removing its path.

```foundation
fn Close(&self) void
```

###### `CloseHead`

Lets the program close the window of head `head` and frees its
frames.

```foundation
fn CloseHead(&self, head u32) void
```

###### `Connected`

```foundation
fn Connected(self) bool
```

###### `HasHead`

```foundation
fn HasHead(self, head u32) bool
```

###### `Installed`

Tells the program how the install it asked for went.

```foundation
fn Installed(&self, done bool, said String) void
```

###### `LaunchedAt`

Tells the density head `head` was launched at.

```foundation
fn LaunchedAt(&self, head u32, density u32) void
```

###### `Listening`

Tells the program whether the guest records.

```foundation
fn Listening(&self, records bool) void
```

###### `NoteWindow`

Learns of a blob that came into the pipe's window or left it,
forgetting the buffers passed on from one that left.

```foundation
fn NoteWindow(&self, change WindowChange) void
```

###### `OpenHead`

Tells the program to open a window for head `head`; returns the
memory the guest's frames are drawn in, which is empty when the head
is layered.

```foundation
fn OpenHead(&self, head u32, title String, appId String, width u32, height u32) Option<Block>
```

###### `Poll`

Takes a program that connects and everything the program sent,
passing its input to the guest's devices.

```foundation
fn Poll(&self, &devices Devices) void
```

###### `ResizeHead`

Gives head `head` a new size, within the bounds a head may take: the
display plugs it in again, the guest's display follows and the
program is told the new size, with new frames for a drawn head.

```foundation
fn ResizeHead(&self, head u32, width u32, height u32) void
```

###### `Sent`

Returns how many frames were passed to the program and whether one
is connected.

```foundation
fn Sent(self) u64
```

###### `ShowHead`

Tells the program that frame `buffer` of head `head` is shown,
rows `first` to `last` changed.

```foundation
fn ShowHead(&self, head u32, buffer u32, first u32, last u32) void
```

###### `ShowLayers`

Passes the planes of a layered head's commit to the program; the
commit is complete at once when no program shows it.

```foundation
fn ShowLayers(&self, frame DisplayFrame) void
```

###### `TakeApp`

Takes what the guest said of its apps: an app, kept until its list
ends, or the end of the list, which goes to the program.

```foundation
fn TakeApp(&self, $app own Bytes) void
```

###### `TakeCommand`

```foundation
fn TakeCommand(&self) Option<TaskMessage>
```

###### `TakeCompletion`

Hands out the next commit the program completed or head it resized.

```foundation
fn TakeCompletion(&self) Option<HeadRequest>
```

###### `TakeInbox`

Takes the inbox, the memory file of the disk files go through.

```foundation
fn TakeInbox(&self, descriptor i32, size u64) void
```

###### `TakeMicrophoneAnswer`

Hands out the program's next answer on the microphone; a program
that goes away takes its permission with it.

```foundation
fn TakeMicrophoneAnswer(&self) Option<bool>
```

#### `LinkBuffer`

A guest buffer passed to the program as a dma-buf: where its pages lie
in the guest memory file, and the last commit that showed it.

```foundation
struct LinkBuffer
```

#### `LinkHead`

A head shown through the link: either layered, its planes passed as
the guest's own buffers, or drawn, its two frames one after the other
in a memory file the program maps. A drawn head that was resized keeps
its earlier frames until the next resize or its end, as the display
may still be drawing in them.

```foundation
struct LinkHead
```

#### `LinuxBoot`

What the guest kernel is booted with.

```foundation
struct LinuxBoot
```

Fields:

- `Kernel String`
- `Initrd String`
- `CommandLine String`
- `Files own Queue<GuestFile>`

#### `Machine`

A KVM virtual machine.

```foundation
struct Machine
```

##### Methods

###### `AddMemory`

Gives the guest a block of host memory at a guest physical address.

```foundation
fn AddMemory(self, slot u32, address u64, memory Block, flags u32) Result<void, String>
```

###### `DirtyPages`

Fills `bitmap` with the pages of a memory slot written since the
last call, one bit per page.

```foundation
fn DirtyPages(self, slot u32, bitmap Block) bool
```

###### `Line`

Asserts or clears an interrupt line of the in-kernel interrupt
controller.

```foundation
fn Line(self, line u32, level bool) void
```

#### `Namespace`

A host file the guest sees as an NVMe namespace of 512-byte blocks.

```foundation
struct Namespace
```

Fields:

- `Descriptor i32`
- `Blocks u64`
- `Writable bool`

#### `Nvme`

An NVMe 1.3 controller with an admin queue, up to eight I/O queue
pairs and two namespaces. It completes commands in order and raises
one level-triggered interrupt line while any completion waits.

```foundation
struct Nvme
```

##### Methods

###### `Process`

Runs every command the guest has queued, then brings the interrupt
line in line with the completion queues.

```foundation
fn Process(&self) void
```

###### `Read`

```foundation
fn Read(self, offset u64, size u64) u64
```

###### `Signal`

```foundation
fn Signal(&self) void
```

###### `Write`

```foundation
fn Write(&self, offset u64, size u64, value u64) void
```

#### `OpenedFile`

Opens a file to read, returning the descriptor and its size.

```foundation
struct OpenedFile
```

Fields:

- `Descriptor i32`
- `Size u64`

#### `Pci`

The PCI configuration space of bus 0, reached through ports 0xCF8 and
0xCFC on the PC and as ECAM memory on arm64: a host bridge in slot 0,
the disk controller in slot 1, when asked for the Sinty input device in
slot 2, the Sinty audio device in slot 3, the Sinty display in slot 4,
the Sinty pipe in slot 5, the Sinty memory device in slot 6 and, when
asked for, the network card in slot 7 and the tablet in slot 8.

```foundation
struct Pci
```

##### Methods

###### `AudioBase`

```foundation
fn AudioBase(self) u64
```

###### `AudioMaster`

```foundation
fn AudioMaster(self) bool
```

###### `BusMaster`

```foundation
fn BusMaster(self) bool
```

###### `ConfigRead`

Reads `size` bytes at `offset` of the configuration space of a slot,
given as bus, device and function the way both the ports and ECAM
number them.

```foundation
fn ConfigRead(self, slot u32, offset u32, size u64) u32
```

###### `ConfigWrite`

```foundation
fn ConfigWrite(&self, slot u32, offset u32, size u64, value u32) void
```

###### `DiskBase`

Where the guest put the controller registers, or 0 while their
decoding is off.

```foundation
fn DiskBase(self) u64
```

###### `DisplayBase`

```foundation
fn DisplayBase(self) u64
```

###### `DisplayMaster`

```foundation
fn DisplayMaster(self) bool
```

###### `In`

```foundation
fn In(self, port u64, size u64) u32
```

###### `InputBase`

```foundation
fn InputBase(self) u64
```

###### `InputMaster`

```foundation
fn InputMaster(self) bool
```

###### `MemoryBase`

```foundation
fn MemoryBase(self) u64
```

###### `NetworkBase`

```foundation
fn NetworkBase(self) u64
```

###### `Out`

```foundation
fn Out(&self, port u64, size u64, value u32) void
```

###### `PipeBase`

```foundation
fn PipeBase(self) u64
```

###### `PipeWindowBase`

Where the guest put the pipe's window for blobs, or 0 while memory
decoding is off.

```foundation
fn PipeWindowBase(self) u64
```

###### `TabletBase`

```foundation
fn TabletBase(self) u64
```

#### `PciFunction`

The registers every device function on the bus shares: the command
word, one 64-bit memory BAR of 16 KiB and the interrupt line.

```foundation
struct PciFunction
```

##### Methods

###### `Base`

```foundation
fn Base(self) u64
```

###### `Word`

```foundation
fn Word(self, register u32, status u32) u32
```

###### `Write`

```foundation
fn Write(&self, register u32, value u32) void
```

#### `PciWindow`

A 64-bit prefetchable BAR at registers 24 and 28 as large as the
pipe's window.

```foundation
struct PciWindow
```

##### Methods

###### `Base`

```foundation
fn Base(self) u64
```

###### `Word`

```foundation
fn Word(self, register u32) u32
```

###### `Write`

```foundation
fn Write(&self, register u32, value u32) void
```

#### `PipeArrival`

What a channel's socket gave: bytes, a descriptor that came with the
bytes after it, that the service hung up, that an order of the given
kind is done, or that a descriptor is watched under a token or became
ready.

```foundation
struct PipeArrival
```

Fields:

- `Channel u32`
- `Data own Bytes`
- `Descriptor i32`
- `HungUp bool`
- `Finished u32`
- `Waiting u32`
- `Ready u32`

#### `PipeBlob`

A blob a service passed, mapped into the guest in the pipe's window.

```foundation
struct PipeBlob
```

Fields:

- `Offset u64`
- `Memory Block`
- `Channel u32`
- `Slot u32`
- `Claimed bool`
- `Descriptor i32`

#### `PipeChannel`

```foundation
struct PipeChannel
```

##### Methods

###### `Read`

```foundation
fn Read(self, offset u64) u32
```

###### `Write`

```foundation
fn Write(&self, offset u64, value u32) void
```

#### `PipeIncoming`

A record waiting for room in a channel's incoming ring.

```foundation
struct PipeIncoming
```

Fields:

- `Channel u32`
- `Record own Bytes`

#### `PipeLink`

Hands the socket task its orders without ever waiting on it. Each
channel has at most one order of bytes out at a time; what the guest
sends meanwhile waits here and goes out as one order when the socket
took the last.

```foundation
struct PipeLink
```

##### Methods

###### `Close`

Asks for a channel's socket to close, dropping what still waits.

```foundation
fn Close(&self, channel u32) void
```

###### `Finished`

Takes back an order the socket task finished. When it was bytes,
what waited for the channel goes out as the next order.

```foundation
fn Finished(&self, channel u32, kind u32) void
```

###### `Forget`

Drops what waits for a channel, as when it closes.

```foundation
fn Forget(&self, channel u32) void
```

###### `Next`

Hands out the next order while the socket task has room for it.

```foundation
fn Next(&self) Option<own PipeOrder>
```

###### `Open`

Asks for a channel's socket to connect to its service.

```foundation
fn Open(&self, channel u32) void
```

###### `Send`

Passes bytes the guest sent on, or keeps them while the channel has
bytes out. A channel holding more than `pipeHeldLimit` bytes is hung
up and closed.

```foundation
fn Send(&self, &pipe SintyPipe, channel u32, $data own Bytes) void
```

#### `PipeOrder`

What the device asks of a channel's socket: to connect it to the
service, to send bytes the guest wrote, or to close it.

```foundation
struct PipeOrder
```

Fields:

- `Kind u32`
- `Channel u32`
- `Data own Bytes`

#### `PipeRequest`

What the device asks of the host side: open a channel to a service,
send it bytes, or close it.

```foundation
struct PipeRequest
```

Fields:

- `Kind u32`
- `Channel u32`
- `Service u32`
- `Offset u64`
- `Data own Bytes`

#### `PipeRing`

A ring in guest memory: the writer moves the head, the reader the tail,
both counting bytes without wrapping, so head minus tail is what waits.

```foundation
struct PipeRing
```

#### `PipeWait`

A descriptor a service passed that cannot be mapped, such as the
eventfd of a wait, watched until it becomes readable.

```foundation
struct PipeWait
```

Fields:

- `Token u32`
- `Channel u32`
- `Descriptor i32`

#### `PipeWaits`

The descriptors services passed that cannot be mapped, such as the
eventfd of a wait, watched until they become readable.

```foundation
struct PipeWaits
```

##### Methods

###### `Drop`

Forgets the waits of a channel that opens or closes again.

```foundation
fn Drop(&self, &poller Poller, channel u32) void
```

###### `Ready`

Stops watching the descriptor under `token`, which became ready,
and tells its channel.

```foundation
fn Ready(&self, &poller Poller, token u32) own Queue<own PipeArrival>
```

###### `Watch`

Watches every descriptor among the arrivals that has no size, so
cannot be a blob, and tells the guest the token it is watched under
instead.

```foundation
fn Watch(&self, &poller Poller, $arrivals own Queue<own PipeArrival>) own Queue<own PipeArrival>
```

#### `PipeWindow`

The pipe's second BAR: blobs placed at the first gap that fits them,
each in a memory slot of its own. The blobs are kept by offset.

```foundation
struct PipeWindow
```

##### Methods

###### `Claim`

Marks the blob at `offset` as kept by the guest past its channel.

```foundation
fn Claim(&self, offset u64) void
```

###### `Free`

Takes a blob out of the guest and unmaps it.

```foundation
fn Free(&self, machine Machine, offset u64) void
```

###### `FreeChannel`

Takes the blobs of a channel the guest did not keep out of it.

```foundation
fn FreeChannel(&self, machine Machine, channel u32) void
```

###### `Place`

Maps a descriptor a service passed into the window, returning where
it went and how large it is. The descriptor is closed either way.

```foundation
fn Place(&self, machine Machine, channel u32, descriptor i32) Option<PipeBlob>
```

###### `TakeChange`

Returns the next blob that came into the window or left it. The
descriptor of a blob that came is the window's: whoever keeps it
past the call duplicates it.

```foundation
fn TakeChange(&self) Option<WindowChange>
```

#### `Pl031`

The PL031 real-time clock of arm64 guests: a 32-bit count of seconds
the guest may set, kept as a difference from the host's clock. The
match interrupt is never raised.

```foundation
struct Pl031
```

##### Methods

###### `Read`

```foundation
fn Read(self, offset u64) u32
```

###### `Write`

```foundation
fn Write(&self, offset u64, value u32) void
```

#### `Placement`

Where a view sits on the guest screen, and what the host calls it.

```foundation
struct Placement
```

Fields:

- `Title String`
- `AppId String`
- `X u32`
- `Y u32`
- `Width u32`
- `Height u32`

#### `Plug`

What the display and the guest's tasks are told next: a commit the
link's program completed, a head plugged in or out for a command, or a
command for no head, such as an install; the command goes on to the
guest when Tell is set, the request to the display when it names a head.

```foundation
struct Plug
```

Fields:

- `Request HeadRequest`
- `Command TaskMessage`
- `Tell bool`

#### `PointerPlace`

Where the pointer is: on head `Head`, `Width` by `Height` pixels, 0
being the screen, at `X` and `Y` from 0 to 65535.

```foundation
struct PointerPlace
```

Fields:

- `Head u32`
- `X u32`
- `Y u32`
- `Width u32`
- `Height u32`

#### `Ps2`

An i8042 keyboard controller with a PS/2 keyboard and an IntelliMouse
behind it. The keyboard speaks scan code set 1, what the controller
gives with translation on.

```foundation
struct Ps2
```

##### Methods

###### `Key`

Sends a key press or release, by its scan code in set 1, with the
0xE0 prefix when `extended`.

```foundation
fn Key(&self, code u8, extended bool, pressed bool) void
```

###### `Motion`

Sends mouse motion, buttons held and wheel steps.

```foundation
fn Motion(&self, dx i32, dy i32, buttons u8, wheel i32) void
```

###### `Read`

```foundation
fn Read(&self, port u64) u8
```

###### `TakeLines`

Takes the interrupts to pulse: bit 0 for the keyboard, bit 1 for
the mouse.

```foundation
fn TakeLines(&self) u8
```

###### `Write`

```foundation
fn Write(&self, port u64, value u8) void
```

#### `Ram`

Guest RAM: `low` from guest address 0 up to the hole below 4 GiB and
`high` from 4 GiB on, both mappings of one memory file, `low` at its
start and `high` right after it, so that host programs can be handed
the pages of a guest buffer. `descriptor` is -1 for RAM that is no file.

```foundation
struct Ram
```

##### Methods

###### `FileOffset`

Returns where `length` bytes from guest address `address` lie in the
memory file, if they lie in RAM backed by one.

```foundation
fn FileOffset(self, address u64, length u64) Option<u64>
```

###### `Layout`

Describes the mapping as plain addresses, so another thread can
reach the same guest RAM through RamAt.

```foundation
fn Layout(self) RamLayout
```

###### `LoadFile`

Copies a whole range of a file into guest memory.

```foundation
fn LoadFile(self, address u64, descriptor i32, offset u64, length u64) Result<void, String>
```

###### `Read16`

```foundation
fn Read16(self, address u64) u16
```

###### `Read32`

```foundation
fn Read32(self, address u64) u32
```

###### `Read64`

```foundation
fn Read64(self, address u64) u64
```

###### `Read8`

```foundation
fn Read8(self, address u64) u8
```

###### `Span`

Returns the guest RAM from `address` for `length` bytes, or None
when any of it lies outside RAM.

```foundation
fn Span(self, address u64, length u64) Option<Block>
```

###### `Write16`

```foundation
fn Write16(self, address u64, value u16) void
```

###### `Write32`

```foundation
fn Write32(self, address u64, value u32) void
```

###### `Write64`

```foundation
fn Write64(self, address u64, value u64) void
```

###### `Write8`

```foundation
fn Write8(self, address u64, value u8) void
```

###### `WriteText`

```foundation
fn WriteText(self, address u64, value String) void
```

#### `RamLayout`

```foundation
struct RamLayout
```

Fields:

- `Low u64`
- `LowSize u64`
- `High u64`
- `HighSize u64`
- `HighStart u64`
- `Descriptor i32`

#### `Rtc`

The CMOS real-time clock, reading the host's clock in UTC, with BCD
values and a 24-hour day.

```foundation
struct Rtc
```

##### Methods

###### `Read`

```foundation
fn Read(self, port u64) u8
```

###### `Write`

```foundation
fn Write(&self, port u64, value u8) void
```

#### `ScanCode`

A scan code of set 1; `Extended` codes follow the 0xE0 prefix.

```foundation
struct ScanCode
```

Fields:

- `Code u8`
- `Extended bool`

#### `ScreenShape`

The screen the Sinty display puts its planes on.

```foundation
struct ScreenShape
```

Fields:

- `Pixels u64`

  Holds the host address of the screen pixels, shared with the window.
- `Size u64`

  Holds the bytes of the screen.
- `Width u32`

  Holds the width in pixels.
- `Height u32`

  Holds the height in pixels.
- `Order PixelOrder`

  Holds the byte order of a pixel.

#### `Serial`

A 16750 UART. What the guest sends is collected for the host's
standard output; what the host types is queued for the guest.

The line moves one byte every `serialByteMicroseconds()`, whatever
divisor the guest sets, and stays busy after a burst at least as long
as the guest took to write it. As on the chip, the holding register is
empty when the guest asks for the transmitter-empty interrupt and after
a byte written to an idle line; after more bytes the interrupt comes
only once the line is idle again, so a guest that keeps the UART busy
spends at most half its processor feeding it. The line status always shows an empty
transmitter, so a console that polls it is not slowed. As on the
chip, the 64-byte FIFO is chosen only while the divisor latch is open,
which is how a driver tells it from a 16550A and fills 64 bytes at a
time.

```foundation
struct Serial
```

##### Methods

###### `Busy`

Tells how many microseconds from `now` the line still needs, 0 when
it is idle.

```foundation
fn Busy(self, now u64) u64
```

###### `Flush`

Writes what the guest sent to standard output.

```foundation
fn Flush(&self) void
```

###### `Pass`

Lets the time pass for the bytes on the line: once the last has
left, the transmitter is empty again.

```foundation
fn Pass(&self, now u64) void
```

###### `Pending`

Tells whether the interrupt line should be raised.

```foundation
fn Pending(self) bool
```

###### `Read`

```foundation
fn Read(&self, offset u64) u8
```

###### `Receive`

Queues a byte typed on the host.

```foundation
fn Receive(&self, value u8) void
```

###### `Write`

```foundation
fn Write(&self, offset u64, value u8, now u64) void
```

#### `SintyAudio`

The Sinty audio device: a playback and a capture stream of 16-bit
stereo samples at 48 kHz, the same on every architecture.

Registers, 32 bits each: 0 version, 4 features (bit 0 playback, bit 1
capture), 8 status (bit N: a period of stream N ended, cleared by
reading). Stream N starts at 64 + 64 * N: 0 and 4 ring address, 8 ring
bytes, 12 period bytes, 16 control (bit 0 running), 20 position.

```foundation
struct SintyAudio
```

##### Methods

###### `Advance`

Plays and records the periods due by now, keeping the played ones
for `TakePlayed`.

```foundation
fn Advance(&self) void
```

###### `Hear`

Keeps samples the host's microphone heard for the guest's next
periods, dropping the oldest past a second.

```foundation
fn Hear(&self, chunk Bytes) void
```

###### `Read`

```foundation
fn Read(&self, offset u64) u32
```

###### `Running`

Whether a stream runs or its end is still to be told.

```foundation
fn Running(&self) bool
```

###### `Signal`

```foundation
fn Signal(&self) void
```

###### `TakeListening`

Tells, once per change and once per period recorded, whether the
guest records: the host's microphone is open only while it does.

```foundation
fn TakeListening(&self) Option<bool>
```

###### `TakePlayed`

```foundation
fn TakePlayed(&self) Option<own Bytes>
```

###### `Write`

```foundation
fn Write(&self, offset u64, value u32) void
```

#### `SintyDisplay`

The Sinty display: planes the guest draws into its own memory, put
together on the screen by the host, the same on every architecture.

Registers, 32 bits each: 0 version, 4 features (bit 0 planes), 8
status (bit 0 a commit was shown, bit 1 the screen size changed, bit 2
a vertical blank, 60 a second while its mask bit is set; cleared by
reading), 12 interrupt mask, 16 screen width, 20 screen
height, 24 planes, 32 and 36 ring address, 40 ring entries (a power
of two), 44 head (the guest writes the index after its last command),
48 tail (the index after the last command the host read), 52 the
sequence of the last commit shown, 56 and 60 the guest address of the
boot framebuffer the planes replace, 64 its size in bytes.

Feature bit 1 is the task channel, two rings of taskEntry() byte
messages in guest memory: 72 and 76 the address of the ring the guest
writes, 80 its entries (a power of two), 84 its head (the guest writes
the index after its last message), 88 its tail; 92 and 96 the address
of the ring the host writes, 100 its entries, 104 its head, 108 its
tail (the guest writes the index after the last message it read).
Status bit 3 says the host queued messages.

Feature bit 2 is the heads: 112 how many, 116 the head the next reads
are about (the guest writes it), 120 its width, 124 its height, 128 its
state (bit 0 plugged in), 132 the heads whose commit was shown since
the last read (cleared by reading). Status bit 4 says a head was
plugged in, unplugged or resized.

Feature bit 3 is release: 136 plus 4 times a head holds the sequence of
the head's last commit the host completed, that is shows while reading
no buffer of an earlier commit. Status bit 0 says a sequence moved;
the guest may reuse the buffers of a commit once the next one is
completed.

A command is 64 bytes: 0 kind (1 set a plane, 2 clear it, 3 commit),
4 plane, 8 DRM format, 12 stride, 16 width, 20 height, 24 x, 28 y (both
signed), 32 z, 36 page count, 40 address of the list of the buffer's
guest pages (64 bits each), 48 offset of the first pixel in the buffer,
52 commit sequence, 56 head of the plane or of the commit.

```foundation
struct SintyDisplay
```

##### Methods

###### `AttachHead`

Plugs head `head` in at `width` by `height`, drawn into `pixels`,
which holds two frames, or layered when `pixels` is empty; the
guest learns of it from status bit 4.

```foundation
fn AttachHead(&self, head u32, width u32, height u32, pixels Block) void
```

###### `Blanking`

Whether the guest waits for vertical blanks.

```foundation
fn Blanking(&self) bool
```

###### `Complete`

Completes the commits of head `head` up to `sequence`: the host
shows it and reads no buffer of an earlier one.

```foundation
fn Complete(&self, head u32, sequence u32) void
```

###### `DetachHead`

Unplugs head `head`, completing its open commit; its planes are
shown nowhere until the guest moves them.

```foundation
fn DetachHead(&self, head u32) void
```

###### `NoteWindow`

Learns of a blob that came into the pipe's window or left it, so
planes kept there are drawn too. The window keeps the blob's file.

```foundation
fn NoteWindow(&self, change WindowChange) void
```

###### `Read`

```foundation
fn Read(&self, offset u64) u32
```

###### `Resize`

Sets how big the screen is, telling the guest when it changed.

```foundation
fn Resize(&self, screen Block, width u32, height u32) void
```

###### `SendTask`

Passes a message to the guest's tasks, keeping it until the guest
has set up its inbox and has room; false when too many wait.

```foundation
fn SendTask(&self, message TaskMessage) bool
```

###### `Signal`

```foundation
fn Signal(&self) void
```

###### `TakeApp`

Hands out what the guest said of its apps; see AppPieces.

```foundation
fn TakeApp(&self) Option<own Bytes>
```

###### `TakeTask`

Hands out the next message the guest sent, if any.

```foundation
fn TakeTask(&self) Option<TaskMessage>
```

###### `Tick`

Raises the vertical blank when one is due by `now`, in
microseconds, skipping the ones missed.

```foundation
fn Tick(&self, now u64) void
```

###### `Write`

Takes a register write; a new head runs the commands up to it and
returns the rows a commit among them changed.

```foundation
fn Write(&self, offset u64, value u32) Option<DisplayFrame>
```

#### `SintyInput`

The Sinty input device, the same on every architecture: a direct
multi-touch screen, a keyboard, a direct multi-touch screen for every
head of the display but the first and a mouse and a keyboard for every
head. The
driver gives it a ring of 8-byte entries in guest memory; each entry
holds the device, the Linux event type, code and value, so the driver
hands it to its input layer as is. Device 0 is the screen's
touchscreen, 1 the keyboard of a driver without one for every head,
1 + n the touchscreen of head n, 9 + n the mouse of head n and 17 + n
its keyboard.

Registers, 32 bits each: 0 version, 4 features (bit 0 touchscreen,
bit 1 keyboard, bit 2 touchscreens for the heads, bit 3 mice for the
heads, bit 4 keyboards for the heads), 8 and 12 ring address, 16 ring entries, 20 control (bit 0
enabled), 24 producer, 28 consumer, 32 status (bit 0 events written,
cleared by reading), 36 touch slots, 40 heads with a touchscreen, the
screen included, 44 the features the driver took up.

A driver that took up the mice gets the pointer as a mouse: it first
goes far up and left, where the guest stops it in the corner, then
moves by whole pixels, so the guest's pointer lands where the host's
is. Any other driver gets a contact while the left button is held.

```foundation
struct SintyInput
```

##### Methods

###### `Flush`

Copies waiting events into the ring while it has room, then raises
the interrupt if any went in.

```foundation
fn Flush(&self) void
```

###### `Read`

```foundation
fn Read(&self, offset u64, size u64) u64
```

###### `Report`

Turns a report into events: a key becomes a press and a release,
the pointer a mouse or a contact.

```foundation
fn Report(&self, report InputReport) void
```

###### `Signal`

```foundation
fn Signal(&self) void
```

###### `Write`

```foundation
fn Write(&self, offset u64, size u64, value u64) void
```

#### `SintyMemory`

The Sinty memory device. The driver writes the ranges of memory the
guest has free to a list, 16 bytes each with the address and the length,
and their count to the release register; the host then drops the pages
behind them, so the machine takes as much of the host's memory as the
guest uses. The guest gets fresh pages when it touches the range again.

Registers, 32 bits each: 0 version, 8 and 12 list address, 16 ranges to
release, 20 control (bit 0 enabled), 24 status (bit 0 the host asks the
guest to free what it can spare, cleared by reading).

```foundation
struct SintyMemory
```

##### Methods

###### `Read`

```foundation
fn Read(&self, offset u64) u32
```

###### `Squeeze`

Asks the guest to free the memory it can spare.

```foundation
fn Squeeze(&self) void
```

###### `Write`

```foundation
fn Write(&self, offset u64, value u32) void
```

#### `SintyPipe`

The Sinty pipe: byte channels between the guest and services of the
host. Each channel has an outgoing ring the guest writes and rings the
doorbell for, and an incoming ring of records the device fills and
raises the channel's bit in the interrupt status for, at 8 for the first
32 channels and at 132 for the others.

```foundation
struct SintyPipe
```

##### Methods

###### `Blob`

Queues a blob mapped into the guest, ahead of the bytes it came with.

```foundation
fn Blob(&self, channel u32, offset u64, size u64) void
```

###### `Deliver`

Moves queued records into the incoming rings that have room for
them, keeping each channel's order, and raises the channels that
got some.

```foundation
fn Deliver(&self) void
```

###### `HungUp`

Queues the notice that a service hung up, after what it sent.

```foundation
fn HungUp(&self, channel u32) void
```

###### `Read`

```foundation
fn Read(&self, offset u64) u32
```

###### `Ready`

Queues the notice that the descriptor watched under `token` became
ready.

```foundation
fn Ready(&self, channel u32, token u32) void
```

###### `Receive`

Queues bytes a service sent on a channel for its incoming ring, in
records no larger than half the ring so each one fits.

```foundation
fn Receive(&self, channel u32, data Bytes) void
```

###### `Signal`

```foundation
fn Signal(&self) void
```

###### `TakeRequest`

Hands out the next thing the host side must do.

```foundation
fn TakeRequest(&self) Option<own PipeRequest>
```

###### `Wait`

Queues the notice that a descriptor the service passed, which
cannot be mapped, is now watched under `token`.

```foundation
fn Wait(&self, channel u32, token u32) void
```

###### `Write`

```foundation
fn Write(&self, offset u64, value u32) void
```

#### `TaskMessage`

One message of the task channel of the Sinty display, between the
guest's task bridge and the windows that show the heads.

From the guest: 1 task Task came to the front on head X (Text holds
the app and its view), 2 head X has no task left, 3 and 4 the apps (see
AppPieces), 5 an install ended, Flags 1 when the file was installed
and Text what the guest said.

From the host: 1 start the app named Text on head X, 2 install the
file of X bytes at the start of the inbox.

```foundation
struct TaskMessage
```

Fields:

- `Kind u32`
- `Task u32`
- `X i32`
- `Y i32`
- `Width i32`
- `Height i32`
- `Flags u32`
- `Text String`

#### `Vcpu`

A vCPU by its numbers, so the thread that runs it can map it.

```foundation
struct Vcpu
```

Fields:

- `Index u32`
- `Descriptor i32`
- `RunSize u64`

#### `View`

One window of the host's session: the whole guest screen, or a head of
the display that shows one app.

```foundation
struct View
```

##### Methods

###### `Changed`

Notes that rows `first` to `last` of the guest screen changed, as
rows of this opened.

```foundation
fn Changed(&self, first u32, last u32) void
```

###### `Ready`

Tells whether the compositor is ready for a new frame and a buffer
is free.

```foundation
fn Ready(self) bool
```

#### `VirtioNet`

A virtio 1.0 network card on the PCI bus. The part of its own holds its
address and link.

```foundation
struct VirtioNet
```

##### Methods

###### `Arrive`

Takes a frame that came from the network.

```foundation
fn Arrive(&self, $frame own Bytes) void
```

###### `Read`

```foundation
fn Read(&self, offset u64, size u64) u64
```

###### `Write`

```foundation
fn Write(&self, offset u64, size u64, value u64) void
```

#### `VirtioTablet`

A virtio 1.0 tablet on the PCI bus: a pointer that tells the guest where
it is on the screen instead of how far it went, with three buttons and a
wheel. Linux drives it with `virtio_input`.

```foundation
struct VirtioTablet
```

##### Methods

###### `Read`

```foundation
fn Read(&self, offset u64, size u64) u64
```

###### `Report`

Tells the guest where the pointer is, which buttons changed and how
far the wheel turned. A report that finds no room is left out whole:
the next one says the same buttons again.

```foundation
fn Report(&self, report InputReport) void
```

###### `Write`

```foundation
fn Write(&self, offset u64, size u64, value u64) void
```

#### `VmMouse`

The absolute pointer of the VMware backdoor, which the guest's
`vmmouse` driver reads after every PS/2 mouse packet. Positions run
from 0 to 65535 across the screen.

```foundation
struct VmMouse
```

##### Methods

###### `Active`

Tells whether the guest reads positions from here.

```foundation
fn Active(self) bool
```

###### `Call`

Answers a backdoor call; `registers` holds the vCPU's registers and
receives ebx, ecx and edx. Returns the new eax.

```foundation
fn Call(&self, registers Block) u32
```

###### `Deliver`

Hands the guest the next report once it read the last one; true
when the guest should be told with a mouse packet.

```foundation
fn Deliver(&self) bool
```

###### `Report`

Queues a position, the buttons held and wheel steps. The guest
driver reports everything it reads at once as one input frame, so
reports reach it one at a time, and a motion that follows a motion
with the same buttons replaces it.

```foundation
fn Report(&self, x u32, y u32, buttons u32, wheel i32) void
```

#### `Window`

The windows of the host's Wayland session showing the guest screen and
the heads of the apps, passing the keyboard and pointer over them to
the guest.

```foundation
struct Window
```

##### Methods

###### `AskCloseHead`

Queues the closing of head `head`'s window and the unplugging of
the head.

```foundation
fn AskCloseHead(&self, head u32) void
```

###### `CloseHead`

Closes the window of head `head`, if it has one.

```foundation
fn CloseHead(&self, head u32) void
```

###### `CloseLink`

```foundation
fn CloseLink(&self) void
```

###### `Closed`

Tells whether the compositor closed the window of the whole screen
or the connection.

```foundation
fn Closed(self) bool
```

###### `Descriptor`

```foundation
fn Descriptor(self) i32
```

###### `Dispatch`

Handles everything the compositor sent, passing input to the
guest's devices.

```foundation
fn Dispatch(&self, &devices Devices) void
```

###### `HasHead`

Tells whether head `head` has a window.

```foundation
fn HasHead(self, head u32) bool
```

###### `Height`

```foundation
fn Height(self) u32
```

###### `HostsHeads`

Tells whether heads can be shown, in windows or through the link.

```foundation
fn HostsHeads(self) bool
```

###### `Installed`

Tells the program how an install went.

```foundation
fn Installed(&self, done bool, said String) void
```

###### `LaunchedAt`

Tells the density head `head` was launched at.

```foundation
fn LaunchedAt(&self, head u32, density u32) void
```

###### `LinkConnected`

```foundation
fn LinkConnected(self) bool
```

###### `LinkSent`

```foundation
fn LinkSent(self) u64
```

###### `Listening`

Tells the program whether the guest records, for it to ask the user.

```foundation
fn Listening(&self, records bool) void
```

###### `NoteWindow`

Passes on a blob that came into the pipe's window or left it.

```foundation
fn NoteWindow(&self, change WindowChange) void
```

###### `OpenHead`

Opens a window for head `head` of the display, `width` by `height`,
and returns the memory it shows: two frames, one after the other,
that the display draws into. Returns none when every view is taken.

```foundation
fn OpenHead(&self, head u32, title String, appId String, width u32, height u32) Option<Block>
```

###### `PollLink`

Takes what the program of the link sent, passing its input to the
guest's devices.

```foundation
fn PollLink(&self, &devices Devices) void
```

###### `Present`

Notes that rows `changedFirst` to `changedLast` of the guest screen
changed and shows every view that can take a frame. Each buffer of
a view gets the rows that changed since it was last filled.

```foundation
fn Present(&self, framebuffer Block, changed bool, changedFirst u32, changedLast u32) void
```

###### `Ready`

Tells whether the window of the whole screen can take a frame.

```foundation
fn Ready(self) bool
```

###### `Released`

```foundation
fn Released(self) u64
```

###### `ServeHeads`

Shows the heads through a program that connects to the socket at
`path` instead of in windows of the machine's own.

```foundation
fn ServeHeads(&self, path String, ram Ram) Result<void, String>
```

###### `ShowHead`

Shows frame `buffer` of head `head`, rows `first` to `last` of it
changed, once the compositor is ready for a frame; a newer frame
replaces one still waiting.

```foundation
fn ShowHead(&self, head u32, buffer u32, first u32, last u32) void
```

###### `ShowLayers`

Passes a layered head's planes to the link's program.

```foundation
fn ShowLayers(&self, frame DisplayFrame) void
```

###### `Shown`

Returns how many frames the compositor showed and how many buffers
it gave back.

```foundation
fn Shown(self) u64
```

###### `Stride`

```foundation
fn Stride(self) u32
```

###### `TakeApp`

Passes on what the guest said of its apps; see AppPieces.

```foundation
fn TakeApp(&self, $app own Bytes) void
```

###### `TakeCommand`

Returns the next message for the guest's tasks: the window of a
head was closed.

```foundation
fn TakeCommand(&self) Option<TaskMessage>
```

###### `TakeCompletion`

```foundation
fn TakeCompletion(&self) Option<HeadRequest>
```

###### `TakeInbox`

Takes the inbox, the memory file of the disk files go through.

```foundation
fn TakeInbox(&self, descriptor i32, size u64) void
```

###### `TakeMicrophoneAnswer`

Hands out the program's next answer on the microphone.

```foundation
fn TakeMicrophoneAnswer(&self) Option<bool>
```

###### `Width`

```foundation
fn Width(self) u32
```

#### `WindowChange`

A blob the pipe placed in its window or took out of it, as the tasks
that read guest buffers learn of it: where it lies in the guest, the
memory mapped there, and the file behind it, which whoever takes the
change must close.

```foundation
struct WindowChange
```

Fields:

- `Address u64`

  Holds the guest address of the blob.
- `Base u64`

  Holds the host address of the memory mapped at Address.
- `Size u64`

  Holds the size of the blob in bytes.
- `Descriptor i32`

  Holds a descriptor of the file behind the blob, or -1.
- `Placed bool`

  Tells whether the blob arrived, and not left.

#### `WindowFile`

The file behind a blob of the window and its size.

```foundation
struct WindowFile
```

Fields:

- `Descriptor i32`

  Holds the descriptor, owned by the table.
- `Size u64`

  Holds the size of the blob in bytes.

### Enums

#### `PixelOrder`

The byte order of the guest framebuffer. Xrgb keeps blue in the low byte;
Xbgr keeps red there, which is what most guests draw.

```foundation
enum PixelOrder
```

Variants:

- `Xrgb`
- `Xbgr`

### Functions

#### `Arm64ClockBase`

```foundation
fn Arm64ClockBase() u64
```

#### `Arm64EcamBase`

```foundation
fn Arm64EcamBase() u64
```

#### `Arm64EcamSize`

```foundation
fn Arm64EcamSize() u64
```

#### `Arm64Finish`

Creates the GICv3 once every vCPU exists, places its distributor and
redistributors and initialises it.

```foundation
fn Arm64Finish(machine Machine) Result<void, String>
```

#### `Arm64Interrupt`

Turns an interrupt line of the device model into the shared peripheral
interrupt of the same number, as KVM_IRQ_LINE takes it.

```foundation
fn Arm64Interrupt(line u32) u32
```

#### `Arm64LoadLinux`

Loads an arm64 Image and its initial RAM disk, writes the device tree
and returns the entry point.

```foundation
fn Arm64LoadLinux(ram Ram, &boot LinuxBoot, screen Option<FramebufferMode>, processors u32) Result<u64, String>
```

#### `Arm64PrepareVcpu`

Initialises a vCPU as the host's preferred target with PSCI 0.2; every
vCPU but the first starts powered off and waits for PSCI CPU_ON.

```foundation
fn Arm64PrepareVcpu(machine Machine, vcpu Vcpu) Result<void, String>
```

#### `Arm64SerialBase`

The arm64 machine shares the memory map of the PC: RAM from 0 up to the
hole at 3 GiB and from 4 GiB on, the framebuffer and the PCI memory
window in the hole. Devices the PC reaches through ports sit in the
hole as memory: the serial port, the PCI configuration space as ECAM,
and the interrupt controller.

```foundation
fn Arm64SerialBase() u64
```

#### `Arm64StartVcpu`

Enters the kernel at `entry` in EL1 with interrupts masked and the
device tree in x0.

```foundation
fn Arm64StartVcpu(vcpu Vcpu, ram Ram, entry u64) Result<void, String>
```

#### `CanRender`

Reports whether this host can render the guest's graphics with the
libvirglrenderer at `library`.

```foundation
fn CanRender(library String) bool
```

#### `CreateVcpu`

```foundation
fn CreateVcpu(machine Machine, index u32) Result<Vcpu, String>
```

#### `ExitFailEntry`

```foundation
fn ExitFailEntry() u32
```

#### `ExitHalt`

```foundation
fn ExitHalt() u32
```

#### `ExitInternal`

```foundation
fn ExitInternal() u32
```

#### `ExitInterrupted`

```foundation
fn ExitInterrupted() u32
```

#### `ExitIo`

The exits a vCPU returns from `Run`.

```foundation
fn ExitIo() u32
```

#### `ExitMmio`

```foundation
fn ExitMmio() u32
```

#### `ExitShutdown`

```foundation
fn ExitShutdown() u32
```

#### `ExitSystemEvent`

```foundation
fn ExitSystemEvent() u32
```

#### `FreeBlock`

```foundation
fn FreeBlock(block Block) void
```

#### `GuestDmabuf`

Makes a dma-buf of the guest buffer whose `count` pages are listed at
guest address `list`.

```foundation
fn GuestDmabuf(maker i32, ram Ram, list u64, count u32) Result<i32, String>
```

#### `GuestPages`

Reads the list of `count` guest pages, one guest address of 64 bits
each, at guest address `list`, and returns where each page lies in the
guest memory file.

```foundation
fn GuestPages(ram Ram, list u64, count u32) Result<Block, String>
```

#### `HostProcessors`

How many processors the host has online.

```foundation
fn HostProcessors() u32
```

#### `LoadInitrd`

```foundation
fn LoadInitrd(ram Ram, &boot LinuxBoot, limit u64) Result<InitrdPlace, String>
```

#### `MapAnonymous`

Maps `size` bytes of anonymous memory, or returns the errno.

```foundation
fn MapAnonymous(size u64) Result<Block, i32>
```

#### `MapGuestMemory`

Maps `size` bytes of guest memory from `offset` in its memory file,
asking for huge pages, or returns the errno.

```foundation
fn MapGuestMemory(descriptor i32, size u64, offset u64) Result<Block, i32>
```

#### `MapShared`

Maps `size` bytes of a descriptor shared, or returns the errno.

```foundation
fn MapShared(descriptor i32, size u64) Result<Block, i32>
```

#### `NewAppPieces`

```foundation
fn NewAppPieces() own AppPieces
```

#### `NewBlock`

Allocates a zeroed block on the C heap.

```foundation
fn NewBlock(size u64) Block
```

#### `NewDevices`

```foundation
fn NewDevices(sintyInput bool, tablet bool) Devices
```

#### `NewFdt`

```foundation
fn NewFdt() Fdt
```

#### `NewInstaller`

```foundation
fn NewInstaller() own Installer
```

#### `NewNvme`

```foundation
fn NewNvme(machine Machine, ram Ram, first Namespace, second Namespace, third Namespace) Nvme
```

#### `NewPci`

```foundation
fn NewPci(diskBase u64, inputBase u64, inputPresent bool, audioBase u64, displayBase u64, pipeBase u64, windowBase u64, memoryBase u64, networkBase u64, networkPresent bool, tabletBase u64, tabletPresent bool) Pci
```

#### `NewPipeLink`

```foundation
fn NewPipeLink() own PipeLink
```

#### `NewPipeWaits`

```foundation
fn NewPipeWaits() own PipeWaits
```

#### `NewPipeWindow`

```foundation
fn NewPipeWindow(base u64) own PipeWindow
```

#### `NewPl031`

```foundation
fn NewPl031() Pl031
```

#### `NewPs2`

```foundation
fn NewPs2() Ps2
```

#### `NewRam`

Maps `size` bytes of guest RAM, splitting it around the hole that
starts at `holeStart` and ends at 4 GiB.

```foundation
fn NewRam(size u64, holeStart u64) Result<Ram, String>
```

#### `NewSerial`

```foundation
fn NewSerial() Serial
```

#### `NewSintyAudio`

```foundation
fn NewSintyAudio(machine Machine, ram Ram, line u32) SintyAudio
```

#### `NewSintyDisplay`

```foundation
fn NewSintyDisplay(machine Machine, ram Ram, line u32, order PixelOrder) SintyDisplay
```

#### `NewSintyInput`

```foundation
fn NewSintyInput(machine Machine, ram Ram, line u32) SintyInput
```

#### `NewSintyMemory`

```foundation
fn NewSintyMemory(machine Machine, ram Ram, line u32) SintyMemory
```

#### `NewSintyPipe`

```foundation
fn NewSintyPipe(machine Machine, ram Ram, line u32, services u32) own SintyPipe
```

#### `NewVirtioNet`

```foundation
fn NewVirtioNet(machine Machine, ram Ram, line u32, socket i32) VirtioNet
```

#### `NewVirtioTablet`

```foundation
fn NewVirtioTablet(machine Machine, ram Ram, line u32) VirtioTablet
```

#### `NewVmMouse`

```foundation
fn NewVmMouse() VmMouse
```

#### `NoGuestWindows`

```foundation
fn NoGuestWindows() GuestWindows
```

#### `NoLink`

A link that shows no head.

```foundation
fn NoLink() own Link
```

#### `NoNamespace`

```foundation
fn NoNamespace() Namespace
```

#### `NoWindow`

Returns a window that shows nothing, for a machine without a display.

```foundation
fn NoWindow() own Window
```

#### `OpenDmabufMaker`

Opens the device that makes dma-bufs of memory files.

```foundation
fn OpenDmabufMaker() Result<i32, String>
```

#### `OpenLink`

Listens at `path` for the program that shows the heads, replacing a
socket left there by a machine that ended. Heads are layered when the
host makes dma-bufs of `ram`, and drawn by the host when it does not.

```foundation
fn OpenLink(path String, ram Ram) Result<own Link, String>
```

#### `OpenMachine`

Opens KVM and creates a machine.

```foundation
fn OpenMachine() Result<Machine, String>
```

#### `OpenRead`

```foundation
fn OpenRead(path String) Result<OpenedFile, String>
```

#### `OpenWindow`

Opens a window the size of the guest screen.

```foundation
fn OpenWindow(title String, width u32, height u32, order PixelOrder) Result<own Window, String>
```

#### `OpenWindowOf`

Opens a window like `OpenWindow`, for the app `appId`.

```foundation
fn OpenWindowOf(appId String, title String, width u32, height u32, order PixelOrder) Result<own Window, String>
```

#### `PagesDmabuf`

Makes a dma-buf of the `count` pages of memory file `file` at the
offsets in `offsets`, joining pages that follow each other in the
file. The dma-buf shares the pages: nothing is copied.

```foundation
fn PagesDmabuf(maker i32, file i32, offsets Block, count u32) Result<i32, String>
```

#### `ParsePixelOrder`

Reads a pixel order written as xrgb or xbgr.

```foundation
fn ParsePixelOrder(value String) Option<PixelOrder>
```

#### `RaiseFileLimit`

Lets the process open as many files as the system allows it to: every
buffer of the guest's GPU is a file.

```foundation
fn RaiseFileLimit() void
```

#### `RamAt`

```foundation
fn RamAt(layout RamLayout) Ram
```

#### `ReadTaskMessage`

Reads the message in `entry`, taskEntry() bytes of guest memory.

```foundation
fn ReadTaskMessage(entry Block) TaskMessage
```

#### `Run`

Runs a machine as the configuration says until the guest powers off,
returning the exit code for the process.

```foundation
fn Run($config own Config) i32
```

#### `RunIn`

Runs a machine like `Run`, showing its screen in a window that is open
already and as large as the screen.

```foundation
fn RunIn($config own Config, $opened own Window) i32
```

#### `ScanCodeOf`

Maps a Linux input key code, as Wayland sends it, to set 1. Codes
below 89 are set 1 codes already; code 0 means no key.

```foundation
fn ScanCodeOf(key u32) ScanCode
```

#### `Unmap`

```foundation
fn Unmap(block Block) void
```

#### `WindowDmabuf`

Makes a dma-buf of the first `count` pages of the file behind a blob of
the pipe's window: a copy of it when it is a dma-buf already, one made
of its pages when it is a memory file.

```foundation
fn WindowDmabuf(maker i32, file i32, count u32) Result<i32, String>
```

#### `WriteAll`

Writes the whole block to a descriptor, returning whether it all went.

```foundation
fn WriteAll(descriptor i32, data Block) bool
```

#### `WritePng`

Writes an XRGB8888 picture as an uncompressed PNG file.

```foundation
fn WritePng(path String, pixels Block, width u32, height u32, stride u32, order PixelOrder) Result<void, String>
```

#### `WriteTaskMessage`

Writes `message` into `entry`, its text cut to what fits.

```foundation
fn WriteTaskMessage(entry Block, message TaskMessage) void
```

#### `X86FramebufferAddress`

Returns the guest address of the framebuffer, inside the hole.

```foundation
fn X86FramebufferAddress() u64
```

#### `X86HoleStart`

Returns where the hole for devices starts below 4 GiB.

```foundation
fn X86HoleStart() u64
```

#### `X86LoadLinux`

Loads a bzImage, its initial RAM disk and command line, writes the zero
page with the memory map and framebuffer, and returns the 64-bit entry.

```foundation
fn X86LoadLinux(ram Ram, &boot LinuxBoot, screen Option<FramebufferMode>, processors u32) Result<u64, String>
```

#### `X86Prepare`

Creates the interrupt controllers and the timer the guest expects on a
PC.

```foundation
fn X86Prepare(machine Machine) Result<void, String>
```

#### `X86PrepareVcpu`

```foundation
fn X86PrepareVcpu(machine Machine, vcpu Vcpu) Result<void, String>
```

#### `X86StartVcpu`

Puts the vCPU in 64-bit mode with the first 4 GiB identity mapped,
ready to enter a Linux kernel at `entry` with the zero page in rsi.

```foundation
fn X86StartVcpu(vcpu Vcpu, ram Ram, entry u64) Result<void, String>
```
