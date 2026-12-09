# Foundation API Reference

## Package `sit.gobject`

### Types

#### `InitiallyUnowned`

Holds one reference to a native InitiallyUnowned.

```foundation
struct InitiallyUnowned
```

Implements: `IsInitiallyUnowned`.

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

#### `Value`

Mirrors the native GValue storage.

```foundation
struct Value
```

Fields:

- `A u64`

  Holds the native type.
- `B u64`

  Holds opaque native state.
- `C u64`

  Holds opaque native state.

### Contracts

#### `IsInitiallyUnowned`

A type for objects that have an initially floating reference.

```foundation
contract IsInitiallyUnowned
```

Extends: `IsObject`.

#### `IsObject`

The base object type.

```foundation
contract IsObject
```

Methods:

##### `Pointer`

Returns the native instance.

```foundation
fn Pointer(self) *void
```

### Functions

#### `ClassFindProperty`

Returns the GParamSpec of a property of an object class, or null.

SAFETY: klass must be a GObjectClass and name NUL-terminated.

```foundation
fn ClassFindProperty(klass *void, name *const u8) *void
```

#### `Connect`

Connects a native trampoline to a signal and returns the handler id.

SAFETY: function and destroy must be the addresses of a trampoline and
its release function for data, as produced by cCallback.

```foundation
fn Connect(instance *void, signal String, function usize, data *void, destroy usize) u64
```

#### `ConnectAfter`

Connects a native trampoline that runs after the default handler.

SAFETY: function and destroy must be the addresses of a trampoline and
its release function for data, as produced by cCallback.

```foundation
fn ConnectAfter(instance *void, signal String, function usize, data *void, destroy usize) u64
```

#### `ConnectBare`

Connects a handler to a signal without arguments, such as realize or map.

SAFETY: the pointer must be a live instance that has the signal.

```foundation
fn ConnectBare(instance *void, signal String, $handler fn() void) u64
```

#### `ConnectBareAfter`

Connects a handler to a signal without arguments that runs after the
default handler.

SAFETY: the pointer must be a live instance that has the signal.

```foundation
fn ConnectBareAfter(instance *void, signal String, $handler fn() void) u64
```

#### `ConnectNotice`

Connects a handler that ignores the arguments of a signal.

Fits signals with one argument such as notify and a detailed changed.

SAFETY: the pointer must be a live instance that has the signal.

```foundation
fn ConnectNotice(instance *void, signal String, $handler fn() void) u64
```

#### `ConnectNoticeAfter`

Connects a handler that ignores the one argument of a signal and runs
after the default handler.

SAFETY: the pointer must be a live instance that has the signal.

```foundation
fn ConnectNoticeAfter(instance *void, signal String, $handler fn() void) u64
```

#### `Disconnect`

Disconnects a signal handler.

SAFETY: the pointer must be the live instance the handler belongs to.

```foundation
fn Disconnect(instance *void, handler u64) void
```

#### `EmitSignal`

Emits a signal that takes no arguments and returns nothing, such as
"shutdown". Returns false when the instance has no such signal.

SAFETY: the pointer must be a live instance.

```foundation
fn EmitSignal(instance *void, name String) bool
```

#### `GetBoolProperty`

Reads a boolean property of an instance.

SAFETY: the pointer must be a live instance with that boolean property.

```foundation
fn GetBoolProperty(instance *void, name String) bool
```

#### `GetStringProperty`

Reads a string property of an instance.

SAFETY: the pointer must be a live instance with that string property.

```foundation
fn GetStringProperty(instance *void, name String) String
```

#### `InitiallyUnownedFrom`

Wraps a native InitiallyUnowned, taking its reference when full.

SAFETY: the pointer must be a live InitiallyUnowned instance.

```foundation
fn InitiallyUnownedFrom(pointer *void, full bool) InitiallyUnowned
```

#### `InitiallyUnownedFromNullable`

Wraps a borrowed native InitiallyUnowned that may be null.

A null pointer gives a wrapper whose IsNull answers true.

SAFETY: the pointer must be null or a live InitiallyUnowned.

```foundation
fn InitiallyUnownedFromNullable(pointer *void) InitiallyUnowned
```

#### `InitiallyUnownedFromOptional`

Wraps a native InitiallyUnowned that may be null.

SAFETY: the pointer must be null or a live InitiallyUnowned.

```foundation
fn InitiallyUnownedFromOptional(pointer *void, full bool) Option<InitiallyUnowned>
```

#### `InstanceIsA`

Tells whether an instance is of a type or derives from it.

SAFETY: instance must be a live GTypeInstance.

```foundation
fn InstanceIsA(instance *void, kind usize) bool
```

#### `InstanceType`

Returns the type of a live instance.

SAFETY: the pointer must be a live GTypeInstance.

```foundation
fn InstanceType(instance *void) usize
```

#### `IsA`

Tells whether an object is of a type or derives from it.

```foundation
fn IsA(object IsObject, kind usize) bool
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

#### `Own`

Takes a reference on a native instance for a wrapper.

A transfer-none instance is referenced, a floating one is sunk, and a
transfer-full instance is adopted.

SAFETY: the pointer must be a live GObject instance.

```foundation
fn Own(pointer *void, full bool) *void
```

#### `ReadProperty`

Reads a property into an initialized value.

SAFETY: instance must be live, name NUL-terminated and target
initialized to the type of the property.

```foundation
fn ReadProperty(instance *void, name *const u8, target *Value) void
```

#### `Ref`

Adds a reference for a call that takes ownership of an instance.

SAFETY: the pointer must be a live GObject instance.

```foundation
fn Ref(pointer *void) *void
```

#### `SetBoolProperty`

Sets a boolean property of an instance.

SAFETY: the pointer must be a live instance with that boolean property.

```foundation
fn SetBoolProperty(instance *void, name String, flag bool) void
```

#### `SetPlainData`

Stores a pointer on an object under a key, with no destroy notify.

SAFETY: instance must be live and key NUL-terminated.

```foundation
fn SetPlainData(instance *void, key *const u8, data *void) void
```

#### `SetStringProperty`

Sets a string property of an instance.

SAFETY: the pointer must be a live instance with that string property.

```foundation
fn SetStringProperty(instance *void, name String, text String) void
```

#### `SetValueDouble`

Stores a double in a value.

SAFETY: target must be initialized as a double.

```foundation
fn SetValueDouble(target *Value, value f64) void
```

#### `SetValueFloat`

Stores a float in a value.

SAFETY: target must be initialized as a float.

```foundation
fn SetValueFloat(target *Value, value f32) void
```

#### `SetValueInt`

Stores an integer in a value.

SAFETY: target must be initialized as an int.

```foundation
fn SetValueInt(target *Value, value i32) void
```

#### `TypeClassPeek`

Returns the class of a type if it is already referenced, or null.

SAFETY: kind must be a registered classed type.

```foundation
fn TypeClassPeek(kind usize) *void
```

#### `TypeClassRef`

Returns the class of a type, creating it; the reference is kept.

SAFETY: kind must be a registered classed type.

```foundation
fn TypeClassRef(kind usize) *void
```

#### `TypeName`

Returns the name of the type an object was created with.

```foundation
fn TypeName(object IsObject) String
```

#### `TypeRegisterStatic`

Registers a static type from a GTypeInfo laid out as nine words.

SAFETY: name must be NUL-terminated and info a valid GTypeInfo whose
functions stay valid for the life of the program.

```foundation
fn TypeRegisterStatic(parent usize, name *const u8, info *const u64, flags u32) usize
```

#### `Unref`

Releases the reference a wrapper holds.

SAFETY: the pointer must be a live GObject instance owned by the caller.

```foundation
fn Unref(pointer *void) void
```

#### `ValueBool`

Returns the boolean held by a value.

SAFETY: source must hold a boolean.

```foundation
fn ValueBool(source *Value) bool
```

#### `ValueDouble`

Returns the double held by a value.

SAFETY: source must hold a double.

```foundation
fn ValueDouble(source *Value) f64
```

#### `ValueFloat`

Returns the float held by a value.

SAFETY: source must hold a float.

```foundation
fn ValueFloat(source *Value) f32
```

#### `ValueInt`

Returns the integer held by a value.

SAFETY: source must hold an int.

```foundation
fn ValueInt(source *Value) i32
```

#### `WeakRef`

Calls notify with data and the dying instance once the instance is
disposed, without keeping it alive.

SAFETY: instance must be live and data must stay valid until notify
runs or WeakUnref removes it.

```foundation
fn WeakRef(instance *void, notify extern c fn(*void, *void) void, data *void) void
```

#### `WeakUnref`

Removes a notify added with WeakRef with the same data.

SAFETY: instance must be live and the pair must have been added.

```foundation
fn WeakUnref(instance *void, notify extern c fn(*void, *void) void, data *void) void
```

#### `WriteProperty`

Writes a property from an initialized value.

SAFETY: instance must be live, name NUL-terminated and source of a
type the property accepts.

```foundation
fn WriteProperty(instance *void, name *const u8, source *Value) void
```
