# Foundation API Reference

## Package `sinty.disks`

### Types

#### `UDisksClient`

/ The live view of UDisks2; the empty one stands for null.

```foundation
struct UDisksClient
```

##### Methods

###### `All`

```foundation
fn All(self) List<UObject>
```

###### `Available`

/ Whether the disk service answers.

```foundation
fn Available(self) bool
```

###### `BlockForDrive`

```foundation
fn BlockForDrive(self, drive UObject) UObject
```

###### `CanFormat`

/ Tells whether a filesystem can be made, and in missing the program it needs.

```foundation
fn CanFormat(self, typeValue String, &missing String) Result<bool, Fault>
```

###### `Cleartext`

```foundation
fn Cleartext(self, encrypted UObject) UObject
```

###### `Clone`

```foundation
fn Clone(self) UDisksClient
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `DriveForBlock`

```foundation
fn DriveForBlock(self, block UObject) UObject
```

###### `Drives`

```foundation
fn Drives(self) List<UObject>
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

###### `JobsFor`

```foundation
fn JobsFor(self, target UObject) List<UObject>
```

###### `Live`

```foundation
fn Live(self) UDisksClient
```

###### `Lookup`

```foundation
fn Lookup(self, path Option<String>) UObject
```

###### `LoopDevices`

```foundation
fn LoopDevices(self) List<UObject>
```

###### `LoopSetup`

/ Attaches a disk image and gives the path of its object.

```foundation
fn LoopSetup(self, path String, readOnly bool) Result<String, Fault>
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn() void) u64
```

###### `Partitions`

```foundation
fn Partitions(self, table UObject) List<UObject>
```

###### `Same`

```foundation
fn Same(self, other UDisksClient) bool
```

#### `UObject`

/ An object of UDisks2; the empty one stands for null.

```foundation
struct UObject
```

Implements: `Handle<UObject>`.

##### Methods

###### `Call`

/ Calls a method and pauses the fiber until the reply.

```foundation
fn Call(self, ifaceName String, method String, parameters Variant, timeoutValue i32) Result<Variant, Fault>
```

###### `CallWithFd`

/ Calls a method of the block device that answers with an open file.

```foundation
fn CallWithFd(self, method String, parameters Variant) Result<i32, Fault>
```

###### `Clone`

```foundation
fn Clone(self) UObject
```

###### `Dbl`

```foundation
fn Dbl(self, ifaceName String, property String) f64
```

###### `Device`

```foundation
fn Device(self) String
```

###### `Entry`

```foundation
fn Entry(self) UDisksObject
```

###### `Flag`

```foundation
fn Flag(self, ifaceName String, property String) bool
```

###### `Has`

```foundation
fn Has(self, name String) bool
```

###### `I64`

```foundation
fn I64(self, ifaceName String, property String) i64
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `MountPoints`

```foundation
fn MountPoints(self) List<String>
```

###### `Path`

```foundation
fn Path(self) String
```

###### `Prop`

```foundation
fn Prop(self, ifaceName String, property String) Variant
```

###### `Same`

```foundation
fn Same(self, other UObject) bool
```

###### `Str`

```foundation
fn Str(self, ifaceName String, property String) String
```

###### `U64`

```foundation
fn U64(self, ifaceName String, property String) u64
```

### Functions

#### `ByteString`

/ A string as an array of bytes that ends in zero, as Variant.bytestring makes it.

```foundation
fn ByteString(value String) Variant
```

#### `CreateUDisksClient`

```foundation
fn CreateUDisksClient() Result<UDisksClient, Fault>
```

#### `EmptyOptions`

```foundation
fn EmptyOptions() Variant
```

#### `NoUDisksClient`

```foundation
fn NoUDisksClient() UDisksClient
```

#### `NoUObject`

```foundation
fn NoUObject() UObject
```

#### `ObjectOf`

```foundation
fn ObjectOf(found Option<UDisksObject>) UObject
```

#### `ObjectsOf`

```foundation
fn ObjectsOf(found Vec<UDisksObject>) List<UObject>
```

#### `UDisksFault`

/ The problem of a call as an error that keeps the remote name, as "GDBus.Error:name: reason".

```foundation
fn UDisksFault(problem String) Fault
```

#### `UObjectBytestring`

```foundation
fn UObjectBytestring(value Variant) String
```
