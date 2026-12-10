# Foundation API Reference

## Package `sit.gstapp`

### Types

#### `AppSink`

Holds one reference to a native AppSink.

```foundation
struct AppSink
```

Implements: `IsAppSink`.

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

### Contracts

#### `IsAppSink`

Appsink is a sink plugin that supports many different methods for making the
application get a handle on the GStreamer data in a pipeline.

```foundation
contract IsAppSink
```

Methods:

##### `IsEos`

Check if @appsink is EOS, which is when no more samples can be pulled
because an EOS event was received.

```foundation
fn IsEos(self) bool
```

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

##### `PullPreroll`

Get the last preroll sample in @appsink.

```foundation
fn PullPreroll(self) Option<Sample>
```

##### `PullSample`

This function blocks until a sample or EOS becomes available or the
appsink element is set to the READY/NULL state.

```foundation
fn PullSample(self) Option<Sample>
```

##### `SetCaps`

Set the capabilities on the appsink element.

```foundation
fn SetCaps(self, caps IsCaps) void
```

##### `SetDrop`

Instruct @appsink to drop old buffers when the maximum amount of queued
data is reached, that is, when any configured limit is hit (max-buffers,
max-time or max-bytes).

```foundation
fn SetDrop(self, dropValue bool) void
```

##### `SetEmitSignals`

Make appsink emit the "new-preroll" and "new-sample" signals.

```foundation
fn SetEmitSignals(self, emit bool) void
```

##### `SetMaxBuffers`

Set the maximum amount of buffers that can be queued in @appsink.

```foundation
fn SetMaxBuffers(self, max u32) void
```

##### `UnsetCaps`

Set the capabilities on the appsink element.

```foundation
fn UnsetCaps(self) void
```

### Functions

#### `AppSinkFrom`

Wraps a native AppSink, taking its reference when full.

SAFETY: the pointer must be a live AppSink instance.

```foundation
fn AppSinkFrom(pointer *void, full bool) AppSink
```

#### `AppSinkFromNullable`

Wraps a borrowed native AppSink that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live AppSink.

```foundation
fn AppSinkFromNullable(pointer *void) AppSink
```

#### `AppSinkFromOptional`

Wraps a native AppSink that may be null.

SAFETY: the pointer must be null or a live AppSink.

```foundation
fn AppSinkFromOptional(pointer *void, full bool) Option<AppSink>
```

#### `AppSinkType`

Returns the registered type of AppSink.

```foundation
fn AppSinkType() usize
```

#### `TryPullPreroll`

Returns the preroll sample of a paused pipeline when one arrives within
wait nanoseconds.

```foundation
fn TryPullPreroll(sink AppSink, wait u64) Option<Sample>
```

#### `TryPullSample`

Returns the next sample when one arrives within wait nanoseconds; zero
only takes a sample that is already queued.

```foundation
fn TryPullSample(sink AppSink, wait u64) Option<Sample>
```
