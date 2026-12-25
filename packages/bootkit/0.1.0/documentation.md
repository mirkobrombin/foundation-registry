# Foundation API Reference

## Package `bootkit`

### Types

#### `AnchorChoice`

The release an anchor boot starts.

```foundation
struct AnchorChoice
```

Fields:

- `Version String`
- `RootHash String`
- `Trial bool`

  Tells that this is a trial of a pending update.

#### `ApplySpec`

How a release asks to be applied.

```foundation
struct ApplySpec
```

Fields:

- `Class String`
- `LiveFrom String`

#### `BootIdentity`

The release a machine is running: its root hash and its version.

```foundation
struct BootIdentity
```

Fields:

- `VerityHash String`
- `Version String`

#### `BootState`

The file on the ESP that tells the loader which slot to start.

```foundation
struct BootState
```

Fields:

- `Target String`

  Names the slot to start: active, next or recovery.
- `Trial bool`

  Tells that an update is on trial.
- `Attempts u64`

  Counts the starts the trial has left.

#### `BundleState`

The state of one firmware bundle.

```foundation
struct BundleState
```

Fields:

- `Name String`
- `CurrentVersion i64`
- `PendingVersion i64`
- `PendingHash String`
- `State String`
- `ProbeConfirms i64`
- `StableThreshold i64`
- `LastKnownGood i64`
- `MinVersion i64`
- `LastUpdated String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) BundleState
```

#### `Bundles`

The firmware bundles of a deployment, in name order.

```foundation
struct Bundles
```

Fields:

- `Absent bool`

  Tells that the record carried no bundle table at all.

##### Methods

###### `At`

Returns a copy of the bundle at index.

```foundation
fn At(self, index i32) BundleState
```

###### `Has`

Reports whether the record knows a bundle of that name.

```foundation
fn Has(self, name String) bool
```

###### `Insert`

Adds a bundle at its place in name order.

```foundation
fn Insert(&self, $value BundleState) void
```

###### `Len`

Counts the bundles.

```foundation
fn Len(self) i32
```

###### `Named`

Returns the bundle of that name, or a new stable one that waits for
three confirmations.

```foundation
fn Named(self, name String) BundleState
```

###### `Put`

Stores a bundle in place of the one of the same name.

```foundation
fn Put(&self, $value BundleState) void
```

#### `Captured`

What a program left on each of its streams.

```foundation
struct Captured
```

Fields:

- `ExitCode i32`

  Holds the exit status, or -1 when the program could not be started.
- `Stdout own Bytes`

  Holds standard output as the bytes the program wrote, up to 1 MiB.
- `Stderr String`

  Holds standard error as text.

#### `Classified`

What one check found.

```foundation
struct Classified
```

Fields:

- `Verdict CheckVerdict`
- `Failed List`

#### `Cmdline`

The kernel command line.

```foundation
struct Cmdline
```

##### Methods

###### `Has`

Reports whether the bare word, or `word=1`, is on the command line.

```foundation
fn Has(self, wanted String) bool
```

###### `Text`

Returns the whole line as the kernel gave it.

```foundation
fn Text(self) String
```

###### `Value`

Returns the value of `key=value`, or nothing when key is absent. The
first occurrence wins.

```foundation
fn Value(self, key String) String
```

#### `Config`

What the boot is asked to find.

```foundation
struct Config
```

Fields:

- `RootHash String`

  Holds the signed root hash from the kernel command line.
- `Live bool`

  Boots from removable media instead of the installed slots.
- `Portable bool`

  Boots a portable install, which only uses its own named partitions.
- `PortableRoot String`
- `PortableHash String`
- `Unlocked bool`

  Tells that the device is unlocked and verity may be skipped.
- `DataMount String`
- `ISOMount String`
- `DataPart String`

  Names the only partition that may hold the data, when set.
- `Anchor bool`

  Takes the root hash from the signed release kept on the data
  partition instead of the kernel command line.
- `Attempts i32`

  Counts how many times the media are searched before giving up.
- `Interval u64`

  Holds the pause between two searches, in milliseconds.

#### `Deployment`

The deployment record: which releases the slots hold and what happens at
the next boot.

```foundation
struct Deployment
```

Fields:

- `RootFS RootSlots`
- `Kernelcache KernelSlots`
- `Firmware Bundles`
- `Recovery RecoverySlot`
- `Security SecurityState`
- `AntiRollback RollbackCounter`
- `OrphanHomes List`
- `NoOrphanHomes bool`

  Tells that the record carried no list of orphan homes.
- `RecoveryEntry String`
- `Meta RecordMeta`

##### Methods

###### `BootVersion`

Returns the release the next boot starts.

```foundation
fn BootVersion(self) String
```

###### `DecrementBootAttempt`

Takes one attempt off the pending release and reports whether none
is left.

```foundation
fn DecrementBootAttempt(&self) bool
```

###### `Deploy`

Stages a release: it boots next, with a full budget of attempts.

```foundation
fn Deploy(&self, version String) void
```

###### `DeployFirmware`

Stages a version of a firmware bundle and reports whether it is above
the floor the bundle may not go below.

```foundation
fn DeployFirmware(&self, name String, version i64, hash String) bool
```

###### `HasPending`

Reports whether an update waits for its first boot.

```foundation
fn HasPending(self) bool
```

###### `NeedsRecovery`

Reports whether the pending release ran out of attempts with nothing
to go back to.

```foundation
fn NeedsRecovery(self) bool
```

###### `PromoteRunning`

Makes the running pending release the installed one at once.

```foundation
fn PromoteRunning(&self, now u64) void
```

###### `RecordGoodBoot`

Counts a good boot of the pending release and reports whether that
made it the installed one for good.

```foundation
fn RecordGoodBoot(&self, identityConfirmed bool, now u64) bool
```

###### `Rollback`

Goes back to the last release known to work, dropping the pending one.

```foundation
fn Rollback(&self) void
```

#### `Diagnosis`

What stopped the boot, and what to do about it.

```foundation
struct Diagnosis
```

Fields:

- `Code String`
- `Phase String`
- `Cause String`
- `Action String`
- `RollbackHelps bool`

  Tells that starting the previous system would get past the fault.

##### Methods

###### `Describe`

Renders the diagnosis as the head of a rescue report.

```foundation
fn Describe(self) String
```

#### `DiskHealth`

What an NVMe controller reports about its own health.

```foundation
struct DiskHealth
```

Fields:

- `Device String`
- `CriticalWarning u64`
- `TemperatureK u64`
- `SpareLeft u64`
- `PercentUsed u64`
- `MediaErrors u64`
- `ErrorLogEntries u64`
- `UnsafeShutdowns u64`
- `PowerOnHours u64`
- `Unknown bool`

  Tells that the health log could not be read.

##### Methods

###### `Clone`

```foundation
fn Clone(self) DiskHealth
```

###### `Describe`

Renders the health on one line of a rescue report.

```foundation
fn Describe(self) String
```

###### `Failing`

Reports whether the controller admits a failure.

```foundation
fn Failing(self) bool
```

#### `DiskHealths`

The health of every NVMe controller, in device order.

```foundation
struct DiskHealths
```

##### Methods

###### `Append`

```foundation
fn Append(&self, $value DiskHealth) void
```

###### `At`

```foundation
fn At(self, index i32) DiskHealth
```

###### `Len`

```foundation
fn Len(self) i32
```

#### `Facts`

Everything the diagnosis looks at.

```foundation
struct Facts
```

Fields:

- `Partitions Partitions`
- `Media Media`
- `SlotFiles i32`
- `HashFiles i32`
- `HashMatch bool`
- `KernelLog String`
- `Disks DiskHealths`

#### `FirmwareBundle`

What a manifest says about one firmware bundle.

```foundation
struct FirmwareBundle
```

Fields:

- `Name String`
- `VerityHash String`
- `Version u64`

#### `FirmwareSpec`

What a release says about one firmware bundle.

```foundation
struct FirmwareSpec
```

Fields:

- `Name String`
- `URL String`
- `Hash String`
- `VerityHash String`
- `HashTreeURL String`
- `HashTreeHash String`
- `Version i64`
- `MinVersion i64`
- `Chips List`
- `KernelMin String`
- `KernelMax String`
- `OptIn bool`
- `CriticalDevices List`

##### Methods

###### `Clone`

```foundation
fn Clone(self) FirmwareSpec
```

###### `MatchesHardware`

Reports whether the bundle fits the graphics chips and the kernel of
a machine. A bundle that names no graphics chip fits any.

```foundation
fn MatchesHardware(self, chips List, kernel String) bool
```

###### `Wanted`

Reports whether the bundle is installed without being asked for, or
was asked for.

```foundation
fn Wanted(self, opted List) bool
```

#### `FirmwareSpecs`

The firmware bundles of a release, in manifest order.

```foundation
struct FirmwareSpecs
```

##### Methods

###### `Append`

Adds a bundle at the end.

```foundation
fn Append(&self, $value FirmwareSpec) void
```

###### `At`

Returns a copy of the bundle at index.

```foundation
fn At(self, index i32) Option<FirmwareSpec>
```

###### `Len`

Counts the bundles.

```foundation
fn Len(self) i32
```

#### `HashInfo`

What a hash device says about the root it belongs to.

```foundation
struct HashInfo
```

Fields:

- `Root String`

  Holds the root hash computed from the device, or nothing.
- `Bytes u64`

  Counts the bytes of data the hash tree covers.

#### `KernelFamilies`

The kernel images a release carries beside the generic one.

```foundation
struct KernelFamilies
```

##### Methods

###### `Append`

Adds a family at the end.

```foundation
fn Append(&self, $value KernelFamily) void
```

###### `At`

Returns a copy of the family at index.

```foundation
fn At(self, index i32) Option<KernelFamily>
```

###### `Find`

Finds the image built for a family of boards.

```foundation
fn Find(self, name String) Option<KernelFamily>
```

###### `Len`

Counts the families.

```foundation
fn Len(self) i32
```

#### `KernelFamily`

One kernel image built for a family of boards.

```foundation
struct KernelFamily
```

Fields:

- `Name String`
- `URL String`
- `Hash String`
- `SigURL String`
- `SigHash String`
- `KernelRelease String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) KernelFamily
```

#### `KernelSlots`

What the deployment record says about the kernel image.

```foundation
struct KernelSlots
```

Fields:

- `CurrentVersion i64`
- `PendingVersion i64`
- `State String`
- `StableBoots i64`
- `StableThreshold i64`
- `Format String`

#### `Manifest`

A signed description of one release.

```foundation
struct Manifest
```

Fields:

- `Version String`
- `MinVersion String`
- `Arch String`
- `ProductName String`
- `ProductVersion String`
- `ProductBuild String`
- `RootFSURL String`
- `RootFSParts List`
- `RootFSHash String`
- `RootFSVerityHash String`
- `RootFSHashTreeURL String`
- `RootFSHashTreeHash String`
- `RootFSBlockSize i64`
- `RootFSBlocks String`

  Holds the block hashes one after the other, sixty-four digits each.
- `OddBlocks bool`

  Tells that a block hash was not sixty-four characters long.
- `Expires String`
- `KernelcacheURL String`
- `KernelcacheHash String`
- `KernelcacheSigURL String`
- `KernelcacheSigHash String`
- `KernelRelease String`
- `KernelFamilies KernelFamilies`
- `LoaderVersion i64`
- `LoaderURL String`
- `LoaderHash String`
- `LoaderSigURL String`
- `LoaderSigHash String`
- `RecoveryVersion i64`
- `RecoveryURL String`
- `RecoveryHash String`
- `RecoverySigURL String`
- `RecoverySigHash String`
- `Firmware FirmwareSpecs`
- `Apply ApplySpec`

##### Methods

###### `BlockCount`

Counts the blocks the root image is hashed in.

```foundation
fn BlockCount(self) u64
```

###### `BlockHash`

Returns the hash of one block of the root image.

```foundation
fn BlockHash(self, index u64) String
```

###### `HasFirmware`

Reports whether the release carries firmware.

```foundation
fn HasFirmware(self) bool
```

#### `Media`

What the search has found so far.

```foundation
struct Media
```

Fields:

- `DataDev String`
- `SlotDatas List`
- `SlotHashes List`
- `ISODev String`
- `ISOData String`
- `ISOHash String`
- `UnmountableDevices List`

  Lists the data candidates that could not be mounted, as devices and
  file system names in the same order.
- `UnmountableKinds List`
- `Empty List`

  Lists the data partitions that hold no root image.
- `BootWaits i32`
- `GuardSeen i32`
- `GuardStable i32`
- `Grown bool`
- `AnchorVersion String`

  Holds the release an anchor boot chose, empty otherwise.
- `AnchorHash String`
- `AnchorTrial bool`

#### `Partition`

A block device as sysfs sees it.

```foundation
struct Partition
```

Fields:

- `Device String`
- `Disk String`
- `PartName String`
- `Label String`
- `PartUUID String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Partition
```

#### `Partitions`

An ordered list of block devices.

```foundation
struct Partitions
```

##### Methods

###### `Append`

Adds a device at the end.

```foundation
fn Append(&self, $value Partition) void
```

###### `At`

Returns a copy of the device at index.

```foundation
fn At(self, index i32) Partition
```

###### `Insert`

Adds a device at its place in device path order.

```foundation
fn Insert(&self, $value Partition) void
```

###### `Len`

Counts the devices.

```foundation
fn Len(self) i32
```

#### `Ran`

How a program ended and what it printed.

```foundation
struct Ran
```

Fields:

- `ExitCode i32`

  Holds the exit status, or -1 when the program could not be started.
- `Output String`

  Holds standard output followed by standard error.

#### `RecordMeta`

Facts about the record itself.

```foundation
struct RecordMeta
```

Fields:

- `SchemaVersion i64`
- `DeviceID String`
- `Channel String`
- `LastUpdateCheck String`

#### `RecoverySlot`

What the deployment record says about the recovery system.

```foundation
struct RecoverySlot
```

Fields:

- `Version String`
- `Path String`
- `LastUpdated String`

#### `Repair`

The record of one boot-time repair attempt on a data partition.

```foundation
struct Repair
```

Fields:

- `Device String`
- `Verdict CheckVerdict`
- `Failed List`
- `Before String`
- `Fix String`
- `After String`
- `Fixed bool`

##### Methods

###### `Report`

Renders the check, the fix and the recheck under a heading line. Each
output keeps its first and last 16 KiB: fsck.f2fs can print a line per
block, and the report has to fit on the ESP next to the boot images.

```foundation
fn Report(self, tag String) String
```

#### `RollbackCounter`

The anti-rollback counter a deployment records.

```foundation
struct RollbackCounter
```

Fields:

- `Hardware String`
- `CounterValue i64`
- `LastUpdated String`

#### `Root`

The root file system that was selected.

```foundation
struct Root
```

Fields:

- `Source String`

  Names the device to mount: the mapping when verified, the image when
  the device is unlocked.
- `Data String`
- `Hash String`
- `Mapper String`

  Names the dm-verity mapping, empty when verity is skipped.
- `Optical bool`
- `FromSlot bool`

#### `RootSlots`

What the deployment record says about the root file system slots.

```foundation
struct RootSlots
```

Fields:

- `Current String`
- `Pending String`
- `PendingHash String`
- `Rollback String`
- `BootAttempts i64`
- `MaxAttempts i64`
- `LastKnownGood String`
- `LastKnownGoodAt String`

#### `SecurityState`

The security posture a deployment records.

```foundation
struct SecurityState
```

Fields:

- `Level i64`
- `DMVerity bool`
- `SecureBoot bool`
- `IMA bool`
- `SigningCert String`
- `RemoteAttestation bool`

#### `Segment`

One run of sectors of a device, in 512-byte sectors.

```foundation
struct Segment
```

Fields:

- `Device String`
- `Start u64`
- `Sectors u64`

#### `SigningKey`

The signing key a certificate vouches for.

```foundation
struct SigningKey
```

Fields:

- `Key own Bytes`
- `Version u64`

#### `StageDirs`

Where the slots of a system live.

```foundation
struct StageDirs
```

Fields:

- `Rootfs String`

  Holds the root images, as in /boot/rootfs.
- `ESP String`

  Holds the kernel images, as in /boot/efi/EFI/atom.
- `Firmware String`

  Holds the firmware bundles, or is empty when none are staged.

#### `SystemOps`

The operations of the root selection, carried out on the real machine.

```foundation
struct SystemOps
```

Implements: `Ops`.

##### Methods

###### `AttachLoop`

```foundation
fn AttachLoop(&self, file String) Result<String, String>
```

###### `BootPartUUID`

```foundation
fn BootPartUUID(&self) String
```

###### `CloseVerity`

```foundation
fn CloseVerity(&self, name String) void
```

###### `DetachLoop`

```foundation
fn DetachLoop(&self, device String) bool
```

###### `DevBytes`

```foundation
fn DevBytes(&self, device String) u64
```

###### `DiskOf`

```foundation
fn DiskOf(&self, device String) String
```

###### `Exists`

```foundation
fn Exists(&self, path String) bool
```

###### `FSType`

```foundation
fn FSType(&self, device String) String
```

###### `Files`

```foundation
fn Files(&self, directory String, prefix String, suffix String) List
```

###### `GrowData`

```foundation
fn GrowData(&self, device String) Result<void, String>
```

###### `Grows`

```foundation
fn Grows(&self) bool
```

###### `Guard`

```foundation
fn Guard(&self, keep String) Result<i32, String>
```

###### `Guards`

```foundation
fn Guards(&self) bool
```

###### `HasEROFS`

```foundation
fn HasEROFS(&self, device String) bool
```

###### `HashRoot`

```foundation
fn HashRoot(&self, device String) HashInfo
```

###### `IsVerityHash`

```foundation
fn IsVerityHash(&self, device String) bool
```

###### `MountData`

```foundation
fn MountData(&self, device String, directory String) bool
```

###### `MountISO`

```foundation
fn MountISO(&self, device String, directory String) bool
```

###### `OpenVerity`

```foundation
fn OpenVerity(&self, name String, data String, hash String, rootHash String) Result<String, String>
```

###### `Partitions`

```foundation
fn Partitions(&self) Partitions
```

###### `Sleep`

```foundation
fn Sleep(&self, milliseconds u64) void
```

###### `Unmount`

```foundation
fn Unmount(&self, directory String) bool
```

#### `SystemRunner`

The runner that executes on the running system.

```foundation
struct SystemRunner
```

Implements: `Runner`.

##### Methods

###### `Run`

```foundation
fn Run(&self, program String, arguments [String]) ranProgram
```

#### `UnmountablePartition`

A partition whose superblock names a data file system the kernel refuses
to mount.

```foundation
struct UnmountablePartition
```

Fields:

- `Device String`
- `FS String`

#### `VerityRoot`

What `VerityRootHash` found on a hash device.

```foundation
struct VerityRoot
```

Fields:

- `Hash String`
- `Superblock VeritySuperblock`

#### `VeritySuperblock`

The header `veritysetup format` writes at the start of a hash device. It
carries everything the kernel table needs except the root hash, which must
come from a trusted source.

```foundation
struct VeritySuperblock
```

Fields:

- `Version u32`
- `HashType u32`
- `Algorithm String`
- `DataBlockSize u32`
- `HashBlockSize u32`
- `DataBlocks u64`
- `SaltHex String`

  Holds the salt as lowercase hex, empty when there is none.
- `SaltSize u64`

  Counts the salt bytes.

### Enums

#### `CheckVerdict`

What a read-only fsck.f2fs run says about a partition.

```foundation
enum CheckVerdict
```

Variants:

- `Clean`

  The checker found nothing to fix.
- `Accounting`

  Every failure is a counter the checker can rewrite without removing
  data.
- `NeedsUser`

  A fix could remove files or the output is not understood; only the
  user may decide.
- `Unrepairable`

  The checker found no valid superblock or checkpoint to start from, so
  no repair can bring the partition back.

#### `SelectError`

Tells why no root was selected.

```foundation
enum SelectError
```

Variants:

- `NoRootHash`

  The kernel command line carries no usable root hash.
- `DataUnmountable`

  The data partition holds a file system the kernel refuses to mount, so
  no slot could be read and no root hash was ever compared.
- `NoMatch`

  No root image matches the signed root hash.
- `Anchor(reason String)`

  The anchor boot found no release it can vouch for.

### Contracts

#### `Ops`

The operations the root selection performs on the machine.

```foundation
contract Ops
```

Methods:

##### `AttachLoop`

```foundation
fn AttachLoop(&self, file String) Result<String, String>
```

##### `BootPartUUID`

```foundation
fn BootPartUUID(&self) String
```

##### `CloseVerity`

```foundation
fn CloseVerity(&self, name String) void
```

##### `DetachLoop`

```foundation
fn DetachLoop(&self, device String) bool
```

##### `DevBytes`

```foundation
fn DevBytes(&self, device String) u64
```

##### `DiskOf`

```foundation
fn DiskOf(&self, device String) String
```

##### `Exists`

```foundation
fn Exists(&self, path String) bool
```

##### `FSType`

```foundation
fn FSType(&self, device String) String
```

##### `Files`

```foundation
fn Files(&self, directory String, prefix String, suffix String) List
```

##### `GrowData`

```foundation
fn GrowData(&self, device String) Result<void, String>
```

##### `Grows`

```foundation
fn Grows(&self) bool
```

##### `Guard`

```foundation
fn Guard(&self, keep String) Result<i32, String>
```

##### `Guards`

```foundation
fn Guards(&self) bool
```

##### `HasEROFS`

```foundation
fn HasEROFS(&self, device String) bool
```

##### `HashRoot`

```foundation
fn HashRoot(&self, device String) HashInfo
```

##### `IsVerityHash`

```foundation
fn IsVerityHash(&self, device String) bool
```

##### `MountData`

```foundation
fn MountData(&self, device String, directory String) bool
```

##### `MountISO`

```foundation
fn MountISO(&self, device String, directory String) bool
```

##### `OpenVerity`

```foundation
fn OpenVerity(&self, name String, data String, hash String, rootHash String) Result<String, String>
```

##### `Partitions`

```foundation
fn Partitions(&self) Partitions
```

##### `Sleep`

```foundation
fn Sleep(&self, milliseconds u64) void
```

##### `Unmount`

```foundation
fn Unmount(&self, directory String) bool
```

#### `Runner`

Runs a program and returns its output and exit status.

```foundation
contract Runner
```

Methods:

##### `Run`

```foundation
fn Run(&self, program String, arguments [String]) ranProgram
```

### Functions

#### `ActivateFirmwareAnchor`

Makes the staged anchor of a bundle the active one.

```foundation
fn ActivateFirmwareAnchor(directory String) Result<void, String>
```

#### `ActivateFirmwareSlot`

Makes the staged image, hash tree and anchor of a bundle the active ones.

```foundation
fn ActivateFirmwareSlot(directory String) Result<void, String>
```

#### `AnchorESP`

Where the installed slots keep the anchor files on the data partition.

```foundation
fn AnchorESP() String
```

#### `AttachLoop`

Attaches a file to a free loop device, read-only, and returns the device.

```foundation
fn AttachLoop(file String) Result<String, String>
```

#### `AutoclearLoop`

Makes a loop device detach itself when its last user closes it.

```foundation
fn AutoclearLoop(device String) Result<void, String>
```

#### `Bind`

Makes a directory tree visible at a second place.

```foundation
fn Bind(source String, target String) Result<void, String>
```

#### `BootDiskFirst`

Puts the partitions of the disk the loader started from first, keeping the
order inside each group.

```foundation
fn BootDiskFirst(parts Partitions, partUUID String) Partitions
```

#### `BootIdentityPath`

Where the booted identity is left for the system to read.

```foundation
fn BootIdentityPath() String
```

#### `BootStateFor`

Returns the boot state a deployment record asks the loader for.

```foundation
fn BootStateFor(deployment Deployment) BootState
```

#### `BootedIdentity`

Tells which release is running.

```foundation
fn BootedIdentity() BootIdentity
```

#### `BootedIdentityFrom`

Tells which release is running, from the command line found at the given
path and the identity files a boot or a live update leaves.

```foundation
fn BootedIdentityFrom(cmdlinePath String, livePath String, bootPath String) BootIdentity
```

#### `ByteAt`

```foundation
fn ByteAt(value String, index u64) u64
```

#### `Capture`

Runs a program with a text on its standard input and returns its two
output streams apart, standard output as bytes.

```foundation
fn Capture(program String, arguments [String], input String) Captured
```

#### `CheckF2FS`

Checks a device without writing to it and says what the check found.

```foundation
fn CheckF2FS(device String, &runner Runner) Repair
```

#### `CheckRevocation`

Checks a revocation list signed by the root key against the version of a
signing certificate.

```foundation
fn CheckRevocation(list Bytes, signature Bytes, rootKey Bytes, certVersion u64) Result<void, String>
```

#### `ChildNames`

```foundation
fn ChildNames(directory String) List
```

#### `ChooseAnchorRoot`

Chooses the release an anchor boot starts: the pending one while its
trial has attempts left, otherwise the installed one.

```foundation
fn ChooseAnchorRoot(deploymentPath String, rootfs String, esp String, rootKey Bytes, now u64) Result<AnchorChoice, String>
```

#### `ClassifyF2FSCheck`

Reads the output and exit status of `fsck.f2fs --dry-run`.

```foundation
fn ClassifyF2FSCheck(output String, exit i32) Classified
```

#### `CleanupNextSlots`

Removes the staged files once their promotion is committed.

```foundation
fn CleanupNextSlots(dirs StageDirs) void
```

#### `CloseMapping`

Removes a mapping made by `OpenVerity`. A mapping that does not exist is
not an error; a busy one is retried for two seconds.

```foundation
fn CloseMapping(name String) Result<void, Error>
```

#### `CloseMappingDeferred`

Removes a mapping that may still be in use: the kernel drops it on its
last close instead of refusing because it is busy.

```foundation
fn CloseMappingDeferred(name String) Result<void, Error>
```

#### `CommitAnchorBoot`

Records an anchor boot once its root is mounted: spends one attempt of a
trial and leaves the identity that booted for the system.

```foundation
fn CommitAnchorBoot(media Media) Result<void, String>
```

#### `CompareKernel`

Orders two kernel releases part by part, numbers as numbers.

```foundation
fn CompareKernel(left String, right String) i32
```

#### `CopyNames`

```foundation
fn CopyNames(names List) List
```

#### `CoupledKernelCheck`

Refuses a release that changes the kernel while shipping no driver bundle
built for it for one of the machine's graphics chips.

```foundation
fn CoupledKernelCheck(manifest Manifest, chips List, opted List, running String) Result<void, String>
```

#### `DataPartName`

The partition label of an installed data partition.

```foundation
fn DataPartName() String
```

#### `DebugShellConfirmed`

Reports whether the typed line is the exact debug shell phrase.

```foundation
fn DebugShellConfirmed(line String) bool
```

#### `DetachLoop`

Detaches a loop device from its file.

```foundation
fn DetachLoop(device String) Result<void, String>
```

#### `DetectGPUChips`

Names the graphics chips of this machine a driver bundle may target, out
of `nvidia` and `amd`, as the PCI bus under a sysfs root reports them.

```foundation
fn DetectGPUChips(sysfsRoot String) List
```

#### `DevBytes`

Returns the size of a block device in bytes, 0 when it cannot be read.

```foundation
fn DevBytes(device String) u64
```

#### `DeviceUnlocked`

Asks the key tool whether the device is unlocked with verity off.

```foundation
fn DeviceUnlocked(sintykey String) bool
```

#### `Diagnose`

Decides what stopped the boot from the facts gathered about the machine.

```foundation
fn Diagnose(facts Facts) Diagnosis
```

#### `DiskOf`

Returns the name of the disk a partition belongs to, or the device itself
when it is a whole disk.

A partition is a directory inside its disk under /sys/block.

```foundation
fn DiskOf(device String) String
```

#### `DisksHealth`

Reads the health of every NVMe controller.

```foundation
fn DisksHealth() DiskHealths
```

#### `EFIVariables`

```foundation
fn EFIVariables() String
```

#### `EqualFold`

```foundation
fn EqualFold(left String, right String) bool
```

#### `Executable`

Reports whether path is a file that may be run.

```foundation
fn Executable(path String) bool
```

#### `Ext4Label`

Returns the volume label of an ext4 file system, or nothing.

```foundation
fn Ext4Label(device String) String
```

#### `F2FSBytes`

Returns the size an F2FS superblock claims, 0 when the bytes at offset
1024 of a device are not one.

```foundation
fn F2FSBytes(superblock Bytes) u64
```

#### `F2FSChecker`

Where the initramfs carries fsck.f2fs.

```foundation
fn F2FSChecker() String
```

#### `F2FSOptions`

Returns the mount options for the data partition of the given size.

```foundation
fn F2FSOptions(size u64) String
```

#### `F2FSResizer`

Where the initramfs carries resize.f2fs.

```foundation
fn F2FSResizer() String
```

#### `FSType`

Names the data file system of a device, `f2fs` or `ext4`, or nothing.

```foundation
fn FSType(device String) String
```

#### `FileSHA256`

Computes the SHA-256 of a file and returns it as lowercase hexadecimal.

```foundation
fn FileSHA256(path String) Result<String, String>
```

#### `FindData`

Looks for the partition that holds the installed root slots and attaches
every slot image and hash tree it finds there.

```foundation
fn FindData(&media Media, config Config, &ops Ops) void
```

#### `FindISO`

Looks for an optical disc that carries a live root.

```foundation
fn FindISO(&media Media, config Config, &ops Ops) void
```

#### `FindInit`

Returns the first init that exists in the new root: the one the command
line names, then each candidate.

```foundation
fn FindInit(commandLine String, candidates [String]) String
```

#### `FirmwareChoiceDir`

Where the choice of firmware bundles for this machine is remembered.

```foundation
fn FirmwareChoiceDir() String
```

#### `FirmwareRootKey`

```foundation
fn FirmwareRootKey() String
```

#### `ForceRepairF2FS`

Repairs a device whatever the check found, which can remove files, and
checks it again. The repair counts only when that check comes back clean.

```foundation
fn ForceRepairF2FS(checked Repair, &runner Runner) Repair
```

#### `GrowData`

Grows the F2FS of a data partition to fill it, when the partition is at
least 64 MiB larger than the file system.

```foundation
fn GrowData(device String) Result<void, String>
```

#### `GuardDisks`

Write-protects every block device except the partition named keep and its
disk, and returns how many devices it saw.

```foundation
fn GuardDisks(keep String) Result<i32, String>
```

#### `Halt`

Syncs and powers the machine off, and never returns.

```foundation
fn Halt() never
```

#### `HasEROFS`

Reports whether the device starts with an EROFS superblock. On a verity
mapping this read also proves the root hash: a mismatch fails it.

```foundation
fn HasEROFS(device String) bool
```

#### `InstalledLoaderVersion`

Returns the version of the loader the firmware starts, or zero when there
is none.

```foundation
fn InstalledLoaderVersion(dirs StageDirs) i64
```

#### `IsVerityHash`

Reports whether a device starts with a verity superblock.

```foundation
fn IsVerityHash(device String) bool
```

#### `LinkStandardDevices`

Links the standard descriptors and the descriptor directory under dev.

```foundation
fn LinkStandardDevices(dev String) void
```

#### `ListPartitions`

Lists the partitions of every disk, and whole disks that carry no
partition table, sorted by device path.

```foundation
fn ListPartitions() Partitions
```

#### `LiveIdentityPath`

Where a live update leaves the identity it switched to.

```foundation
fn LiveIdentityPath() String
```

#### `LoadDeployment`

Loads the deployment record, falling back to its backup copy.

```foundation
fn LoadDeployment(path String) Option<Deployment>
```

#### `LoadModules`

Loads the named kernel modules, in order, from /lib/modules. Modules that
are missing or already loaded are skipped; the kernel may have them built
in.

```foundation
fn LoadModules(names [String]) void
```

#### `LoaderBootPath`

Returns where the firmware looks for the loader, beside the slots.

```foundation
fn LoaderBootPath(dirs StageDirs) String
```

#### `LoaderFileName`

Names the loader file the firmware starts on an architecture.

```foundation
fn LoaderFileName(arch String) String
```

#### `LoaderPartUUID`

Returns the partition identifier the boot loader started from, lowercase,
or nothing when the firmware did not record one.

The variable holds four attribute bytes and then UTF-16 text.

```foundation
fn LoaderPartUUID() String
```

#### `LoaderVersionOf`

Reads the version a loader image declares with its marker, which ends at
a semicolon. An image without a readable marker counts as version one.

```foundation
fn LoaderVersionOf(image Bytes) i64
```

#### `LogDataRepair`

Records a check or a repair of the data partition in the sealed log.

```foundation
fn LogDataRepair(directory String, repair Repair) void
```

#### `LogDiagnosis`

Records the diagnosis of a failed boot in the sealed log.

```foundation
fn LogDiagnosis(directory String, diagnosis Diagnosis) void
```

#### `Logf`

Writes one line of init diagnostics to standard error.

```foundation
fn Logf(message String) void
```

#### `LoopBacking`

Returns the file backing a loop device, or nothing.

```foundation
fn LoopBacking(device String) String
```

#### `MountAt`

Mounts a file system, creating the mount point first.

```foundation
fn MountAt(source String, target String, kind String, flags u64, data String) Result<void, String>
```

#### `MountEFIVariables`

Mounts the EFI variable file system when the firmware offers one and it
is not mounted yet.

```foundation
fn MountEFIVariables() void
```

#### `MountESP`

Mounts the EFI system partition of the disk the root came from, or the
boot image of an optical disc, at /boot/efi of the new root.

```foundation
fn MountESP(media Media, root Root) void
```

#### `MountEarly`

Mounts /proc, /sys, /dev and /run, creates the device-mapper control node
and points standard input and output at the console.

```foundation
fn MountEarly() void
```

#### `MountFirmware`

Verifies and mounts the add-on firmware bundles of the new root, unions
the firmware ones over the base firmware and applies the overlay ones.

```foundation
fn MountFirmware() void
```

#### `MountRoot`

Mounts the selected root at `NewRoot` and reports whether it is an
installed system, which keeps its data partition as /var.

```foundation
fn MountRoot($given Config, media Media, root Root, dataHeld bool) Result<bool, String>
```

#### `MountTable`

```foundation
fn MountTable() String
```

#### `MountedFS`

Returns the type of the file system mounted last at path, or nothing.

```foundation
fn MountedFS(path String) String
```

#### `Move`

Moves a mount to another place.

```foundation
fn Move(source String, target String) Result<void, String>
```

#### `NewRoot`

Where the root that the system will run from is assembled.

```foundation
fn NewRoot() String
```

#### `NewSystemOps`

Creates the real operations.

```foundation
fn NewSystemOps() SystemOps
```

#### `NoDiskHealths`

Creates an empty list of health reports.

```foundation
fn NoDiskHealths() DiskHealths
```

#### `NoFirmwareSpecs`

Creates an empty list of firmware bundles.

```foundation
fn NoFirmwareSpecs() FirmwareSpecs
```

#### `NoMedia`

Creates the state of a search that has found nothing yet.

```foundation
fn NoMedia() Media
```

#### `NoPartitions`

Creates an empty list of devices.

```foundation
fn NoPartitions() Partitions
```

#### `OpenVerity`

Maps a data device through dm-verity under /dev/mapper/name, checked
against rootHash with the parameters in the superblock of the hash device.

The mapping is read-only. A wrong root hash still creates the mapping;
reads fail, which is why callers confirm with a read before trusting it.

```foundation
fn OpenVerity(name String, dataDevice String, hashDevice String, rootHash String) Result<String, String>
```

#### `OptInPath`

Where the owner's choice of optional bundles is kept.

```foundation
fn OptInPath() String
```

#### `OptedIn`

Reads the names of the optional bundles the owner asked for, one a line.

```foundation
fn OptedIn(path String) List
```

#### `PCIDevices`

Where sysfs lists the PCI devices of the machine.

```foundation
fn PCIDevices() String
```

#### `ParseDeployment`

Reads a deployment record from its text.

```foundation
fn ParseDeployment(source String) Option<Deployment>
```

#### `ParseManifest`

Reads a release manifest for this machine.

```foundation
fn ParseManifest(data Bytes) Result<Manifest, String>
```

#### `ParseManifestFor`

Reads a release manifest for a machine of the given architecture and
refuses one that misses what every release must carry.

```foundation
fn ParseManifestFor(data Bytes, arch String) Result<Manifest, String>
```

#### `ParseNVMeSMART`

Decodes the NVMe SMART health log of a controller.

```foundation
fn ParseNVMeSMART(device String, log Bytes) DiskHealth
```

#### `ParseRFC3339`

Parses an RFC 3339 time such as `2027-01-13T15:37:43Z` into seconds since
1970, ignoring any fraction of a second.

```foundation
fn ParseRFC3339(value String) Option<u64>
```

#### `ParseVeritySuperblock`

Decodes the 512-byte verity superblock.

```foundation
fn ParseVeritySuperblock(data Bytes) Result<VeritySuperblock, String>
```

#### `PathExists`

```foundation
fn PathExists(path String) bool
```

#### `PromoteRunningCandidate`

Makes the pending release the installed one when it is the release that
is running and it has already booted well once. Reports whether it did.

```foundation
fn PromoteRunningCandidate(recordPath String, dirs StageDirs, running BootIdentity, now u64) Result<bool, String>
```

#### `PromoteSlots`

Makes the staged release the active one and keeps the old one as
previous, while the loader still points at what it started.

```foundation
fn PromoteSlots(dirs StageDirs) Result<void, String>
```

#### `QuoteJSON`

Quotes a text as a JSON string, escaping what the record writer escapes.

```foundation
fn QuoteJSON(value String) String
```

#### `ReadBootState`

```foundation
fn ReadBootState(path String) Option<BootState>
```

#### `ReadCmdline`

Reads /proc/cmdline.

```foundation
fn ReadCmdline() Cmdline
```

#### `ReadVeritySuperblock`

Reads and checks the superblock of a hash device.

```foundation
fn ReadVeritySuperblock(hashDevice String) Result<VeritySuperblock, String>
```

#### `ReleaseNumber`

Returns the number a release name ends with, which is also the version
of its kernel image.

```foundation
fn ReleaseNumber(version String) Option<i64>
```

#### `ReleaseUnrelatedData`

Lets go of an installed data partition a live root does not belong to.

Reports whether the data partition stays mounted for the root.

```foundation
fn ReleaseUnrelatedData($given Config, &media Media, root Root, &ops Ops) Result<bool, String>
```

#### `RenderBootState`

```foundation
fn RenderBootState(state BootState) String
```

#### `RenderDeployment`

Renders a deployment record as the text kept on disk.

```foundation
fn RenderDeployment(deployment Deployment) String
```

#### `RepairF2FS`

Checks a device without writing and repairs it only when every failure is
accounting. The repair counts only when a second read-only check comes
back clean.

```foundation
fn RepairF2FS(device String, &runner Runner) Repair
```

#### `RepairLoader`

Installs the loader a recovery image carries, after checking it against
the signing certificate kept on the ESP and that certificate against the
root key.

```foundation
fn RepairLoader(dirs StageDirs, image Bytes, signature Bytes, rootKey Bytes, now u64) Result<String, String>
```

#### `Rescue`

Stops the boot. A locked device powers off; an unlocked one offers a root
shell after the exact confirmation phrase is typed.

```foundation
fn Rescue(reason String, unlocked bool, shell String) never
```

#### `RollbackRelease`

Goes back to the last release known to work and tells which one it is.

```foundation
fn RollbackRelease(recordPath String, dirs StageDirs) Result<String, String>
```

#### `RootMapper`

The name of the dm-verity mapping of the root.

```foundation
fn RootMapper() String
```

#### `RunWithInput`

Runs a program with a text on its standard input and waits for it.

```foundation
fn RunWithInput(program String, arguments [String], input String) Ran
```

#### `RunningKernel`

Returns the release of the running kernel.

```foundation
fn RunningKernel() String
```

#### `SameRelease`

Reports whether two release names are the same but for a leading `v`.

```foundation
fn SameRelease(left String, right String) bool
```

#### `SaveDeployment`

Saves a deployment record: the backup copy first, then the record, so a
write cut short always leaves one of the two whole.

```foundation
fn SaveDeployment(deployment Deployment, path String) Result<void, String>
```

#### `SaveDiagnostics`

Writes a diagnostics file to the ext4 partition with the given label and
reports whether it was saved.

```foundation
fn SaveDiagnostics(label String, name String, content String) bool
```

#### `SelectRoot`

Searches the media until a root matches the signed hash, or the attempts
run out.

```foundation
fn SelectRoot($given Config, &media Media, &ops Ops) Result<Root, SelectError>
```

#### `Slice`

```foundation
fn Slice(value String, start u64, end u64) String
```

#### `SpendAnchorTrial`

Takes one attempt off a running trial.

```foundation
fn SpendAnchorTrial(esp String) Result<void, String>
```

#### `SwitchRoot`

Frees the initramfs, moves /dev, /proc, /sys and /run into the new root,
makes it the root and runs init there with the given argument vector. It
only returns when that fails.

```foundation
fn SwitchRoot(init String, vector String) String
```

#### `SyncBootState`

Brings the boot state on the ESP in line with the deployment record.

```foundation
fn SyncBootState(recordPath String, dirs StageDirs) Result<void, String>
```

#### `Timestamp`

Writes a moment, given in seconds since 1970, as UTC in RFC 3339.

```foundation
fn Timestamp(seconds u64) String
```

#### `Trim`

Drops ASCII white space from both ends.

```foundation
fn Trim(value String) String
```

#### `UnlockGrantsNoVerity`

Applies the unlock rule: verity may be skipped only when both reads
succeeded and report the device unlocked and verity off.

```foundation
fn UnlockGrantsNoVerity(lock Option<String>, verity Option<String>) bool
```

#### `Unmount`

Unmounts a path, ignoring a failure.

```foundation
fn Unmount(path String) void
```

#### `ValidRootHash`

Reports whether hash is a sha256 root hash in hex.

```foundation
fn ValidRootHash(hash String) bool
```

#### `VerdictName`

Names a verdict as reports and the recovery API spell it.

```foundation
fn VerdictName(verdict CheckVerdict) String
```

#### `VerifiedFirmwareBundle`

Returns what the signed manifest of a firmware directory says about a
bundle, after checking the chain root key, signing certificate, manifest.

```foundation
fn VerifiedFirmwareBundle(directory String, slot String, rootKey Bytes, now u64, bundle String) Result<FirmwareBundle, String>
```

#### `VerifyCert`

Checks that a signing certificate is signed by the root key and still
valid at `now`, seconds since 1970, and returns the key it carries.

```foundation
fn VerifyCert(certificate Bytes, signature Bytes, rootKey Bytes, now u64) Result<SigningKey, String>
```

#### `VerifySHA256`

Checks a file against the SHA-256 a signed manifest promises.

```foundation
fn VerifySHA256(path String, wanted String) Result<void, String>
```

#### `VerifySigned`

Checks a signature made with a signing key.

```foundation
fn VerifySigned(key Bytes, message Bytes, signature Bytes) bool
```

#### `VerityRootHash`

Computes the root hash of a hash device from its top level block, without
the kernel. It only selects which hash device to map: the mapping itself
still checks every block against the signed root hash.

```foundation
fn VerityRootHash(hashDevice String) Result<VerityRoot, String>
```

#### `VerityTable`

Returns the kernel dm-verity table line for a data and hash device pair,
both given as major:minor.

```foundation
fn VerityTable(superblock VeritySuperblock, dataDevice String, hashDevice String, rootHash String) String
```

#### `WriteBootIdentity`

Leaves the root hash and version that booted where the system reads them.

```foundation
fn WriteBootIdentity(rootHash String, version String) Result<void, String>
```

#### `WriteBootState`

Writes the boot state so that a power cut leaves either the old file or
the new one, never a torn one.

```foundation
fn WriteBootState(path String, state BootState) Result<void, String>
```

#### `WriteFirmwareAnchor`

Keeps the signed manifest and certificate that vouch for a bundle beside
it, in the given slot.

```foundation
fn WriteFirmwareAnchor(directory String, slot String, manifest Bytes, signature Bytes, certificate Bytes, certSignature Bytes) Result<void, String>
```

#### `WritesText`

Writes a text file in one step and tells whether it worked.

```foundation
fn WritesText(path String, content String) bool
```
