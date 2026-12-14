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

#### `InterfaceInfo`

Mirrors GInterfaceInfo; function fields hold C function addresses or 0.

```foundation
struct InterfaceInfo
```

Fields:

- `Init usize`

  Fills the vtable of the interface for an implementing type.
- `Finalize usize`

  Runs when the implementation is released.
- `Data usize`

  Passed to Init and Finalize as their second argument.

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

#### `TypeInfo`

Mirrors GTypeInfo; function fields hold C function addresses or 0.

```foundation
struct TypeInfo
```

Fields:

- `ClassSize u16`

  Size of the class or interface structure in bytes.
- `BaseInit usize`

  Runs for the class and every derived class before ClassInit.
- `BaseFinalize usize`

  Runs for the class and every derived class when they are released.
- `ClassInit usize`

  Fills the class, or the default vtable of an interface.
- `ClassFinalize usize`

  Runs when a dynamic class is released.
- `ClassData usize`

  Passed to ClassInit and ClassFinalize.
- `InstanceSize u16`

  Size of an instance in bytes; 0 for interfaces.
- `Preallocs u16`

  Unused by GLib, kept for the layout.
- `InstanceInit usize`

  Runs for every new instance.
- `ValueTable usize`

  Value table for fundamental types; 0 otherwise.

#### `TypeQuery`

Mirrors GTypeQuery.

```foundation
struct TypeQuery
```

Fields:

- `Kind usize`

  The type that was queried, or 0 when it is unknown.
- `Name *const u8`

  The registered name of the type.
- `ClassSize u32`

  Size of the class structure in bytes.
- `InstanceSize u32`

  Size of an instance in bytes.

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

### Enums

#### `BindingFlags`

How a property binding behaves.

```foundation
enum BindingFlags
```

Variants:

- `Default`

  The target follows the source from the next change on.
- `Bidirectional`

  Both properties follow each other.
- `SyncCreate`

  The target takes the source value at once, then follows it.
- `BidirectionalSyncCreate`

  Both ways, with the target taking the source value at once.
- `InvertBoolean`

  Boolean properties are inverted.
- `SyncCreateInvertBoolean`

  The target takes the inverted source value at once, then follows.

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

#### `BindProperty`

Makes a property of the target follow a property of the source, for as
long as both objects live.

SAFETY: source and target must be live GObject instances.

```foundation
fn BindProperty(source *void, sourceProperty String, target *void, targetProperty String, flags BindingFlags) void
```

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

Connects a handler that ignores the arguments of a signal, such as
realize, map or notify. The handler gets its data first, so any number
of signal arguments is safe.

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

Connects a handler that ignores the arguments of a signal. The handler
gets its data first, so any number of signal arguments is safe.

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

#### `DefaultInterface`

Returns the default vtable of an interface, filled by its default init.
The reference is kept for the life of the program.

SAFETY: interfaceType must be a registered interface type.

```foundation
fn DefaultInterface(interfaceType usize) *void
```

#### `Disconnect`

Disconnects a signal handler.

SAFETY: the pointer must be the live instance the handler belongs to.

```foundation
fn Disconnect(instance *void, handler u64) void
```

#### `DisconnectIfConnected`

Disconnects a handler unless the emitter has already cleared it.

```foundation
fn DisconnectIfConnected(object Object, id u64) void
```

#### `EmitSignal`

Emits a signal that takes no arguments and returns nothing, such as
"shutdown". Returns false when the instance has no such signal.

SAFETY: the pointer must be a live instance.

```foundation
fn EmitSignal(instance *void, name String) bool
```

#### `EmptyTypeInfo`

Returns a TypeInfo with every field zero.

```foundation
fn EmptyTypeInfo() TypeInfo
```

#### `GetBoolProperty`

Reads a boolean property of an instance.

SAFETY: the pointer must be a live instance with that boolean property.

```foundation
fn GetBoolProperty(instance *void, name String) bool
```

#### `GetBoxedProperty`

Reads a boxed property of an instance as a copy owned by the caller, or
null when the property is unset.

SAFETY: the pointer must be a live instance with a property of that boxed
type; the caller frees the copy with the free function of the type.

```foundation
fn GetBoxedProperty(instance *void, name String, kind usize) *void
```

#### `GetIntProperty`

Reads an integer property of an instance.

SAFETY: the pointer must be a live instance with that integer property.

```foundation
fn GetIntProperty(instance *void, name String) i32
```

#### `GetStringProperty`

Reads a string property of an instance.

SAFETY: the pointer must be a live instance with that string property.

```foundation
fn GetStringProperty(instance *void, name String) String
```

#### `ImplementInterface`

Adds an interface to a static type.

SAFETY: init must be the address of an extern c function taking the
vtable and data, valid for the life of the program, and instanceType a
static instantiatable type.

```foundation
fn ImplementInterface(instanceType usize, interfaceType usize, init usize, data usize) void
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

#### `InstanceInterface`

Returns the vtable an instance has for an interface, or None when the
instance does not implement it.

SAFETY: instance must be a live GTypeInstance.

```foundation
fn InstanceInterface(instance *void, interfaceType usize) Option<*void>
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

#### `InterfaceSize`

Returns the size of an interface structure with a number of slots.

The structure starts with GTypeInterface, two type words, followed by
one function pointer per slot.

```foundation
fn InterfaceSize(slots u32) u32
```

#### `IsA`

Tells whether an object is of a type or derives from it.

```foundation
fn IsA(object IsObject, kind usize) bool
```

#### `ModuleAddInterface`

Adds an interface to a type registered in a GTypeModule.

SAFETY: module must be a live GTypeModule that registered instanceType,
and init the address of an extern c function taking the vtable and
data that stays loaded with the module.

```foundation
fn ModuleAddInterface(module *void, instanceType usize, interfaceType usize, init usize, data usize) void
```

#### `ModuleRegisterType`

Registers a type that lives in a GTypeModule, such as a plugin module,
and returns it, or 0 when GLib refuses the registration.

SAFETY: module must be a live GTypeModule and the function fields of
info addresses of extern c functions that stay loaded with the module.

```foundation
fn ModuleRegisterType(module *void, parent usize, name String, info TypeInfo, flags u32) usize
```

#### `ModuleUnuse`

Drops one use of a GTypeModule taken with ModuleUse.

SAFETY: module must be a live GTypeModule in use.

```foundation
fn ModuleUnuse(module *void) void
```

#### `ModuleUse`

Loads a GTypeModule; false when its load function fails.

SAFETY: module must be a live GTypeModule.

```foundation
fn ModuleUse(module *void) bool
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

#### `QueryType`

Returns the class and instance sizes of a registered type.

```foundation
fn QueryType(kind usize) TypeQuery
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

#### `RegisterInterface`

Registers an interface with a number of slots and a prerequisite.

When an interface with the same name already exists it is returned
instead, so that a library can register a contract another library may
have defined with the same name and layout. Returns 0 when the name
belongs to a type that is not an interface or GLib refuses it.
defaultInit fills the default vtable and may be 0.

SAFETY: defaultInit must be 0 or the address of an extern c function
taking the vtable and a data pointer, valid for the life of the program.

```foundation
fn RegisterInterface(name String, prerequisite usize, slots u32, defaultInit usize) usize
```

#### `RegisterType`

Registers a static type from a TypeInfo and returns it, or 0 when GLib
refuses the registration.

SAFETY: the function fields of info must be addresses of extern c
functions with the GLib signatures, valid for the life of the program.

```foundation
fn RegisterType(parent usize, name String, info TypeInfo, flags u32) usize
```

#### `RunDispose`

Breaks reference cycles before the last reference is dropped.

```foundation
fn RunDispose(object Object) void
```

#### `SetBoolProperty`

Sets a boolean property of an instance.

SAFETY: the pointer must be a live instance with that boolean property.

```foundation
fn SetBoolProperty(instance *void, name String, flag bool) void
```

#### `SetDoubleProperty`

Sets a floating point property of an instance.

SAFETY: the pointer must be a live instance with that double property.

```foundation
fn SetDoubleProperty(instance *void, name String, number f64) void
```

#### `SetEnumProperty`

Sets an enum property of an instance; kind is the GType of the enum.

SAFETY: the pointer must be a live instance with that enum property.

```foundation
fn SetEnumProperty(instance *void, name String, kind usize, number i32) void
```

#### `SetIntProperty`

Sets an integer property of an instance.

SAFETY: the pointer must be a live instance with that integer property.

```foundation
fn SetIntProperty(instance *void, name String, number i32) void
```

#### `SetObjectProperty`

Sets an object property of an instance; null clears it.

SAFETY: both pointers must be live instances, the value of a type the
property accepts.

```foundation
fn SetObjectProperty(instance *void, name String, value *void) void
```

#### `SetPlainData`

Stores a pointer on an object under a key, with no destroy notify.

SAFETY: instance must be live and key NUL-terminated.

```foundation
fn SetPlainData(instance *void, key *const u8, data *void) void
```

#### `SetSlot`

Stores a function address in a slot of a vtable, counted from 0 after
the GTypeInterface header.

SAFETY: table must be a vtable being filled with more than index slots,
and function the address of an extern c function with the slot's
signature, or 0.

```foundation
fn SetSlot(table *void, index u32, function usize) void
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

#### `Slot`

Returns the function address in a slot of a vtable, or 0 when empty.

SAFETY: table must be a vtable with more than index slots.

```foundation
fn Slot(table *void, index u32) usize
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

#### `TypeFromName`

Returns the type registered under a name, if any.

```foundation
fn TypeFromName(name String) Option<usize>
```

#### `TypeModuleType`

Returns the GTypeModule type, to derive modules from.

```foundation
fn TypeModuleType() usize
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

#### `ValueString`

Copies the string held by a live string GValue.

SAFETY: source points to a live GValue holding a string.

```foundation
fn ValueString(source *void) String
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
