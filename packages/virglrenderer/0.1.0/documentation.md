# Foundation API Reference

## Package `virglrenderer`

### Types

#### `BlobArguments`

What a blob resource is, as virgl_renderer_resource_create_blob_args.

```foundation
struct BlobArguments
```

Fields:

- `Handle u32`

  Holds the id the resource gets.
- `Context u32`

  Holds the context that made the object behind a host blob.
- `Memory u32`

  Holds the memory kind, one of the Blob memory constants.
- `Flags u32`

  Holds the Blob flags.
- `Id u64`

  Holds the id of the context object behind a host blob.
- `Size u64`

  Holds the size in bytes.
- `Vectors *const MemoryRange`

  Holds the guest memory backing the blob.
- `VectorCount u32`

  Holds how many ranges Vectors has.

#### `Box`

A box of a resource in pixels, as struct virgl_box.

```foundation
struct Box
```

Fields:

- `X u32`

  Holds the left edge.
- `Y u32`

  Holds the top edge.
- `Z u32`

  Holds the first layer or slice.
- `Width u32`

  Holds the width.
- `Height u32`

  Holds the height.
- `Depth u32`

  Holds the number of layers or slices.

#### `CallbackTable`

The callbacks given to virgl_renderer_init, as
virgl_renderer_callbacks at version 3.

```foundation
struct CallbackTable
```

Fields:

- `Version i32`

  Holds the version of the table.
- `WriteFence extern c fn(*void, u32) void`

  Reports a fence of context 0.
- `CreateGlContext *void`

  Holds null: the renderer makes its own GL contexts.
- `DestroyGlContext *void`

  Holds null.
- `MakeCurrent *void`

  Holds null.
- `GetDrmFd *void`

  Holds null: the renderer finds its render node.
- `WriteContextFence extern c fn(*void, u32, u32, u64) void`

  Reports a fence of a context ring.
- `GetServerFd *void`

  Holds null.
- `GetEglDisplay *void`

  Holds null.

#### `CapsetInfo`

The largest version and size of a capability set.

```foundation
struct CapsetInfo
```

Fields:

- `MaxVersion u32`

  Holds the largest version.
- `MaxSize u32`

  Holds the size in bytes of the largest version.

#### `Exported`

A resource exported as a descriptor the caller owns, with its kind:
FdDmabuf, FdOpaque or FdShm.

```foundation
struct Exported
```

Fields:

- `Kind u32`

  Holds FdDmabuf, FdOpaque or FdShm.
- `Descriptor i32`

  Holds the descriptor.

#### `FenceLog`

Fences the callbacks noted and the caller has not taken yet. A fence
signals every earlier fence of its context and ring, so a later one
replaces a waiting one of the same pair and the log never holds two.

```foundation
struct FenceLog
```

Fields:

- `Count u32`

  Holds how many records are taken.
- `Lost u32`

  Holds how many fences found the log full.
- `Records [1024]FenceRecord`

  Holds the fences, the first Count of them in use.

#### `FenceRecord`

A fence the renderer reports done.

```foundation
struct FenceRecord
```

Fields:

- `Context u32`

  Holds the context of the fence, 0 for the fences of Fence.
- `Ring u32`

  Holds the ring of the fence, RingNone for the fences of Fence.
- `Fence u64`

  Holds the id given when the fence was asked for.

#### `Mapping`

Where a mapped blob lies in this process and how large it is.

```foundation
struct Mapping
```

Fields:

- `Address usize`

  Holds the address of the first byte.
- `Size u64`

  Holds the size in bytes.

#### `MemoryRange`

A range of memory of this process, as struct iovec.

```foundation
struct MemoryRange
```

Fields:

- `Base *void`

  Holds the first byte.
- `Length usize`

  Holds the length in bytes.

#### `Renderer`

The host renderer behind a virtio-gpu style device: contexts that run
the guest's command streams, resources shared between them, and fences
that the renderer reports through the callbacks into a log the caller
drains with TakeFences after Poll or ContextPoll.

```foundation
struct Renderer
```

##### Methods

###### `Attach`

Lets context `context` use resource `handle`.

```foundation
fn Attach(self, context u32, handle u32) void
```

###### `AttachBacking`

Gives a resource created without memory its backing.

```foundation
fn AttachBacking(self, handle u32, base usize, length usize) Result<void, i32>
```

###### `Capset`

Returns the largest version and size of capability set `set`, both 0
when the renderer does not have it.

```foundation
fn Capset(self, set u32) CapsetInfo
```

###### `CapsetData`

Returns the contents of capability set `set` at `version`, as large
as Capset says, or nothing when it has none.

```foundation
fn CapsetData(self, set u32, version u32) own Bytes
```

###### `ContextFence`

Asks for fence `fence` on ring `ring` of context `context`.

```foundation
fn ContextFence(self, context u32, ring u32, fence u64, flags u32) Result<void, i32>
```

###### `ContextPoll`

Lets the renderer report the fences of a context that are done.

```foundation
fn ContextPoll(self, context u32) void
```

###### `ContextPollDescriptor`

A descriptor that becomes readable when ContextPoll has fences of the
context to report, or -1 when it has none to watch.

```foundation
fn ContextPollDescriptor(self, context u32) i32
```

###### `CreateBlob`

Creates a blob resource of `size` bytes for context `context`, backed
by memory of this process for the guest kinds and by the renderer for
BlobHost3d, where `id` names the object the context made.

```foundation
fn CreateBlob(self, handle u32, context u32, memory u32, flags u32, id u64, size u64, base usize, length usize) Result<void, i32>
```

###### `CreateContext`

Creates context `id` for capability set `capset`. The error is the
renderer's code.

```foundation
fn CreateContext(self, id u32, capset u32) Result<void, i32>
```

###### `CreateResource`

Creates a classic resource, backed by `length` bytes of this process
at `base` when length is not 0. The memory must outlive the resource
or its DetachBacking.

```foundation
fn CreateResource(self, arguments ResourceArguments, base usize, length usize) Result<void, i32>
```

###### `DestroyContext`

Destroys context `id`.

```foundation
fn DestroyContext(self, id u32) void
```

###### `Detach`

Takes resource `handle` away from context `context`.

```foundation
fn Detach(self, context u32, handle u32) void
```

###### `DetachBacking`

Takes away the backing a resource was given.

```foundation
fn DetachBacking(self, handle u32) void
```

###### `Details`

Returns the format, size, stride and fourcc of a classic resource.

```foundation
fn Details(self, handle u32) Result<ResourceDetails, i32>
```

###### `ExportBlob`

Exports a resource as a descriptor the caller owns.

```foundation
fn ExportBlob(self, handle u32) Result<Exported, i32>
```

###### `Fence`

Asks for fence `fence` of context 0 once the work submitted before
it on context `context` is done.

```foundation
fn Fence(self, fence u32, context u32) Result<void, i32>
```

###### `Map`

Maps a mappable blob into this process.

```foundation
fn Map(self, handle u32) Result<Mapping, i32>
```

###### `MapInfo`

Returns the caching of a mapped blob, one of the map cache kinds.

```foundation
fn MapInfo(self, handle u32) Result<u32, i32>
```

###### `Poll`

Lets the renderer report the fences of context 0 that are done.

```foundation
fn Poll(self) void
```

###### `PollDescriptor`

A descriptor that becomes readable when Poll has fences to report,
or -1 when the renderer has none to watch.

```foundation
fn PollDescriptor(self) i32
```

###### `Submit`

Runs a command stream of context `context`. Its length is a whole
number of 32-bit words.

```foundation
fn Submit(self, context u32, commands Bytes) Result<void, i32>
```

###### `TakeFences`

Takes the fences reported since the last call, at most one for each
context and ring, and how many the log had to drop.

```foundation
fn TakeFences(self, &lost u32) own Queue<FenceRecord>
```

###### `TransferRead`

Copies the box of a resource into `length` bytes at `base`.

```foundation
fn TransferRead(self, handle u32, context u32, level u32, stride u32, layerStride u32, area Box, offset u64, base usize, length usize) Result<void, i32>
```

###### `TransferWrite`

Copies `length` bytes at `base` into the box of a resource.

```foundation
fn TransferWrite(self, handle u32, context u32, level u32, stride u32, layerStride u32, area Box, offset u64, base usize, length usize) Result<void, i32>
```

###### `Unmap`

Unmaps a blob Map mapped.

```foundation
fn Unmap(self, handle u32) Result<void, i32>
```

###### `Unref`

Drops resource `handle`.

```foundation
fn Unref(self, handle u32) void
```

#### `ResourceArguments`

What a classic resource is, as virgl_renderer_resource_create_args.

```foundation
struct ResourceArguments
```

Fields:

- `Handle u32`

  Holds the id the resource gets.
- `Target u32`

  Holds the Gallium texture target, 2 for a 2D texture.
- `Format u32`

  Holds the virgl format of the pixels.
- `Bind u32`

  Holds the virgl bind flags.
- `Width u32`

  Holds the width in pixels.
- `Height u32`

  Holds the height in pixels.
- `Depth u32`

  Holds the depth in pixels.
- `ArraySize u32`

  Holds the number of layers.
- `LastLevel u32`

  Holds the last mipmap level.
- `Samples u32`

  Holds the number of samples, 0 for one.
- `Flags u32`

  Holds the virgl resource flags.

#### `ResourceDetails`

What the renderer knows of a classic resource, as
virgl_renderer_resource_info.

```foundation
struct ResourceDetails
```

Fields:

- `Handle u32`

  Holds the id of the resource.
- `Format u32`

  Holds the virgl format.
- `Width u32`

  Holds the width in pixels.
- `Height u32`

  Holds the height in pixels.
- `Depth u32`

  Holds the depth in pixels.
- `Flags u32`

  Holds the virgl resource flags.
- `Texture u32`

  Holds the GL texture of the resource.
- `Stride u32`

  Holds the bytes from one row to the next.
- `Fourcc i32`

  Holds the DRM fourcc of the pixels.
- `Descriptor i32`

  Holds -1; the descriptor comes from ExportBlob.

### Enums

#### `Error`

Why a renderer could not be opened.

```foundation
enum Error
```

Variants:

- `NotFound`

  The library is not installed.
- `Missing(String)`

  The library lacks a function this package calls.
- `Refused(i32)`

  virgl_renderer_init refused, with its error code.

### Functions

#### `Available`

Reports whether libvirglrenderer can be loaded from `path`, without
starting it.

```foundation
fn Available(path String) bool
```

#### `BlobCrossDevice`

The blob flag that lets other devices import it.

```foundation
fn BlobCrossDevice() u32
```

#### `BlobGuest`

The memory kind of a blob that lives in guest memory.

```foundation
fn BlobGuest() u32
```

#### `BlobHost3d`

The memory kind of a blob the renderer allocates.

```foundation
fn BlobHost3d() u32
```

#### `BlobHost3dGuest`

The memory kind of a renderer blob backed by guest memory.

```foundation
fn BlobHost3dGuest() u32
```

#### `BlobMappable`

The blob flag that lets Map map it.

```foundation
fn BlobMappable() u32
```

#### `BlobShareable`

The blob flag that lets other contexts attach it.

```foundation
fn BlobShareable() u32
```

#### `CapsetVenus`

The capability set of Venus.

```foundation
fn CapsetVenus() u32
```

#### `CapsetVirgl`

The capability set of virgl.

```foundation
fn CapsetVirgl() u32
```

#### `CapsetVirgl2`

The second capability set of virgl.

```foundation
fn CapsetVirgl2() u32
```

#### `FdDmabuf`

The kind of an exported dmabuf.

```foundation
fn FdDmabuf() u32
```

#### `FdOpaque`

The kind of an exported descriptor only the renderer reads.

```foundation
fn FdOpaque() u32
```

#### `FdShm`

The kind of exported shared memory.

```foundation
fn FdShm() u32
```

#### `FenceMergeable`

The fence flag that lets a later fence stand for this one.

```foundation
fn FenceMergeable() u32
```

#### `NoVirgl`

Leaves out virgl, the OpenGL command streams.

```foundation
fn NoVirgl() u32
```

#### `Open`

Loads libvirglrenderer from `path`, a path or a soname, and starts it
with `flags`. Only one renderer may be open in a process.

```foundation
fn Open(path String, flags u32) Result<own Renderer, Error>
```

#### `RenderServer`

Runs Venus contexts in a separate render server process.

```foundation
fn RenderServer() u32
```

#### `RingNone`

The ring of the fences of Fence, which belong to no ring.

```foundation
fn RingNone() u32
```

#### `ThreadSync`

Waits for fences on a thread of the renderer, so the poll
descriptors become readable when fences are done.

```foundation
fn ThreadSync() u32
```

#### `UseEgl`

Renders with EGL.

```foundation
fn UseEgl() u32
```

#### `UseExternalBlob`

Exports blobs as descriptors instead of keeping them inside.

```foundation
fn UseExternalBlob() u32
```

#### `UseSurfaceless`

Opens EGL without a window system, on a render node.

```foundation
fn UseSurfaceless() u32
```

#### `Venus`

Starts Venus, which runs Vulkan command streams.

```foundation
fn Venus() u32
```
