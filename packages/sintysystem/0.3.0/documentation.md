# Foundation API Reference

## Package `sintysystem`

### Types

#### `ChipTime`

What the clock chip of the machine shows: a date and a time of day
with no time zone.

```foundation
struct ChipTime
```

Fields:

- `Year i64`

  Holds the year in full, as in 2026.
- `Month i64`

  Counts from 1 for January.
- `Day i64`

  Counts the day of the month from 1.
- `Hour i64`

  Counts the hour from 0 to 23.
- `Minute i64`

  Counts the minute from 0 to 59.
- `Second i64`

  Counts the second from 0 to 59.

#### `ClockState`

The clock state record in sinty-system/v1.h.

```foundation
struct ClockState
```

Fields:

- `Synchronized i32`

  Reports whether the clock follows a time source.
- `State i32`

  Stores the kernel time state.
- `Status u32`

  Holds the kernel status flags.
- `Pad u32`

  Reserves space before the offset.
- `OffsetNS i64`

  Gives the offset in nanoseconds.
- `MaxErrorUS i64`

  Gives the maximum error in microseconds.
- `EstErrorUS i64`

  Gives the estimated error in microseconds.

#### `FakeTPM`

A TPM made of software for tests: it seals by masking with a hash of
its name and the PIN, and counts the wrong PINs it saw.

```foundation
struct FakeTPM
```

Implements: `TPM`.

Fields:

- `Name String`

  Names the computer.
- `Failures u64`

  Counts the times Unseal met a wrong PIN.

##### Methods

###### `Bump`

Raises a counter by one.

```foundation
fn Bump(&self, index u64) Result<u64, TPMError>
```

###### `Counter`

Reads a counter.

```foundation
fn Counter(&self, index u64) Result<u64, TPMError>
```

###### `Fingerprint`

Returns a hash of the computer's name.

```foundation
fn Fingerprint(&self) Result<String, TPMError>
```

###### `NewCounter`

Makes a counter at zero.

```foundation
fn NewCounter(&self) Result<u64, TPMError>
```

###### `NewSigningKey`

Makes a P-256 key and seals its SEC 1 encoding with the
authorization value as the PIN.

```foundation
fn NewSigningKey(&self, auth Bytes) Result<own SigningKey, TPMError>
```

###### `Seal`

Masks the key with the hash of the name and PIN.

```foundation
fn Seal(&self, key Bytes, pin String) Result<own Sealed, TPMError>
```

###### `Sign`

Opens the sealed key and signs the digest with it.

```foundation
fn Sign(&self, auth Bytes, public Bytes, private Bytes, digest Bytes) Result<own Bytes, TPMError>
```

###### `Unseal`

Unmasks the key; WrongPIN when the check does not match.

```foundation
fn Unseal(&self, pin String, public Bytes, private Bytes) Result<own Bytes, TPMError>
```

#### `HelperEnd`

What the helper printed and how it ended.

```foundation
struct HelperEnd
```

Fields:

- `Output String`

  Holds its output, trimmed.
- `Printed String`

  Holds everything it printed, trimmed.
- `How String`

  Words how it ended, as `exit status 1` or `signal: killed`.
- `Code i32`

  Holds its exit status, or -1 when a signal ended it.

#### `HelperTPM`

Reaches the TPM through the sintykey-tpm helper, which takes its input
and leaves its output in files in a private scratch directory.

```foundation
struct HelperTPM
```

Implements: `TPM`.

Fields:

- `Path String`

  Names the helper program.
- `WorkDir String`

  Names the directory that holds the scratch directories.
- `Unbound bool`

  Runs the helper without SINTYKEY_SEAL_PCRS, so that what it seals
  is not bound to the boot measurements.
- `Detailed bool`

  Words every failure, a wrong PIN and a lockout too, as
  `seal: exit status 1: <what it printed>` instead of
  `seal failed (1)`.

##### Methods

###### `Bump`

Has the helper raise a counter.

```foundation
fn Bump(&self, index u64) Result<u64, TPMError>
```

###### `Counter`

Has the helper read a counter.

```foundation
fn Counter(&self, index u64) Result<u64, TPMError>
```

###### `Fingerprint`

Asks the helper for the fingerprint of the endorsement key.

```foundation
fn Fingerprint(&self) Result<String, TPMError>
```

###### `NewCounter`

Has the helper define a counter.

```foundation
fn NewCounter(&self) Result<u64, TPMError>
```

###### `NewSigningKey`

Has the helper make a signing key.

```foundation
fn NewSigningKey(&self, auth Bytes) Result<own SigningKey, TPMError>
```

###### `Seal`

Has the helper seal a key with a PIN.

```foundation
fn Seal(&self, key Bytes, pin String) Result<own Sealed, TPMError>
```

###### `Sign`

Has the helper sign a digest.

```foundation
fn Sign(&self, auth Bytes, public Bytes, private Bytes, digest Bytes) Result<own Bytes, TPMError>
```

###### `Unseal`

Has the helper open a sealed key with a PIN.

```foundation
fn Unseal(&self, pin String, public Bytes, private Bytes) Result<own Bytes, TPMError>
```

#### `NoTPM`

Stands for a computer without a TPM: every call is Unavailable.

```foundation
struct NoTPM
```

Implements: `TPM`.

Fields:

- `Empty bool`

  Holds nothing; a struct needs a field.

##### Methods

###### `Bump`

Reports that there is no TPM.

```foundation
fn Bump(&self, index u64) Result<u64, TPMError>
```

###### `Counter`

Reports that there is no TPM.

```foundation
fn Counter(&self, index u64) Result<u64, TPMError>
```

###### `Fingerprint`

Reports that there is no TPM.

```foundation
fn Fingerprint(&self) Result<String, TPMError>
```

###### `NewCounter`

Reports that there is no TPM.

```foundation
fn NewCounter(&self) Result<u64, TPMError>
```

###### `NewSigningKey`

Reports that there is no TPM.

```foundation
fn NewSigningKey(&self, auth Bytes) Result<own SigningKey, TPMError>
```

###### `Seal`

Reports that there is no TPM.

```foundation
fn Seal(&self, key Bytes, pin String) Result<own Sealed, TPMError>
```

###### `Sign`

Reports that there is no TPM.

```foundation
fn Sign(&self, auth Bytes, public Bytes, private Bytes, digest Bytes) Result<own Bytes, TPMError>
```

###### `Unseal`

Reports that there is no TPM.

```foundation
fn Unseal(&self, pin String, public Bytes, private Bytes) Result<own Bytes, TPMError>
```

#### `RtcTime`

The clock chip record in sinty-system/v1.h.

```foundation
struct RtcTime
```

Fields:

- `Year i32`

  Holds the full calendar year.
- `Month i32`

  Counts the month from 1.
- `Day i32`

  Counts the day of the month from 1.
- `Hour i32`

  Counts the hour from 0.
- `Minute i32`

  Counts the minute from 0.
- `Second i32`

  Counts the second from 0.

#### `Sealed`

What the TPM sealed: the public and private parts of the object, which
only the same TPM and PIN open again.

```foundation
struct Sealed
```

Fields:

- `Public own Bytes`

  Holds the public part.
- `Private own Bytes`

  Holds the private part.

#### `SigningKey`

A signing key the TPM holds: its sealed parts and its public point,
x then y, 32 bytes each.

```foundation
struct SigningKey
```

Fields:

- `Public own Bytes`

  Holds the public part of the object.
- `Private own Bytes`

  Holds the private part of the object.
- `Point own Bytes`

  Holds the public point.

#### `TlsClient`

A TLS client on a connected socket of the caller, which keeps owning
the descriptor. It checks no certificate chain: it serves devices that
present one signed by themselves, which the caller pins through
`PeerFingerprint` after the first session.

```foundation
struct TlsClient
```

##### Methods

###### `Close`

Sends the close notification once, without waiting for the peer's.

```foundation
fn Close(&self) void
```

###### `Handshake`

Goes on with the handshake; the caller waits for the step it names
and calls again until it is done.

```foundation
fn Handshake(&self) Result<TlsStep, String>
```

###### `PeerFingerprint`

Returns the SHA-256 digest of the certificate the peer presented.

```foundation
fn PeerFingerprint(self) Result<own Bytes, String>
```

###### `Read`

Reads what arrived, at most `limit` bytes, or the step to wait for.

```foundation
fn Read(&self, limit u64) Result<own TlsRead, String>
```

###### `Write`

Writes up to a megabyte of `data` and tells how much was taken.

```foundation
fn Write(&self, data Bytes) Result<TlsWritten, String>
```

#### `TlsRead`

What one read gave: bytes, a wait, or the end of the session.

```foundation
struct TlsRead
```

Fields:

- `Data own Bytes`

  Holds the bytes read, empty while waiting.
- `Step TlsStep`

  Tells what to wait for before reading again.
- `Closed bool`

  Tells that the peer ended the session.

#### `TlsWritten`

What one write took, or the wait it needs first.

```foundation
struct TlsWritten
```

Fields:

- `Count u64`

  Holds how many bytes were taken.
- `Step TlsStep`

  Tells what to wait for before writing again.

### Enums

#### `Error`

Why the system library could not do what it was asked.

```foundation
enum Error
```

Variants:

- `NotFound`

  The thing asked about is not there: no clock chip, no service
  manager.
- `Permission`

  This user may not do it.
- `Invalid`

  The arguments make no sense.
- `Other(i32)`

  The kernel gave another error, kept as its number.

#### `NetworkKind`

The kind of network the device is on.

```foundation
enum NetworkKind
```

Variants:

- `None`

  No network.
- `Public`

  A network of strangers, as a café's.
- `Home`

  The network at home.
- `Work`

  The network at work.

#### `RecoveryCodeError`

Tells why a code could not be made.

```foundation
enum RecoveryCodeError
```

Variants:

- `Failed`

  The random source of the system failed.

#### `TPMError`

Tells why the TPM did not do what was asked.

```foundation
enum TPMError
```

Variants:

- `Unavailable`

  There is no TPM, or no helper to reach it.
- `WrongPIN`

  The PIN does not open what the TPM sealed.
- `LockedOut`

  The TPM refuses after too many attempts.
- `Failed(reason String)`

  Anything else, in words.

#### `TlsStep`

What a TLS session needs before it can go on.

```foundation
enum TlsStep
```

Variants:

- `Done`

  Nothing: the call did what it was asked.
- `WantRead`

  The socket must become readable first.
- `WantWrite`

  The socket must become writable first.

### Contracts

#### `TPM`

The TPM of this computer, as the Key needs it.

```foundation
contract TPM
```

Methods:

##### `Bump`

Raises a counter by one and returns the new value.

```foundation
fn Bump(&self, index u64) Result<u64, TPMError>
```

##### `Counter`

Reads a counter.

```foundation
fn Counter(&self, index u64) Result<u64, TPMError>
```

##### `Fingerprint`

Returns the fingerprint of the endorsement key, which tells this
computer apart.

```foundation
fn Fingerprint(&self) Result<String, TPMError>
```

##### `NewCounter`

Makes a monotonic counter and returns its index.

```foundation
fn NewCounter(&self) Result<u64, TPMError>
```

##### `NewSigningKey`

Makes a P-256 signing key that the authorization value unlocks.

```foundation
fn NewSigningKey(&self, auth Bytes) Result<own SigningKey, TPMError>
```

##### `Seal`

Seals a key so that only this TPM and the PIN open it.

```foundation
fn Seal(&self, key Bytes, pin String) Result<own Sealed, TPMError>
```

##### `Sign`

Signs a digest and returns r then s, 32 bytes each.

```foundation
fn Sign(&self, auth Bytes, public Bytes, private Bytes, digest Bytes) Result<own Bytes, TPMError>
```

##### `Unseal`

Opens what Seal made.

```foundation
fn Unseal(&self, pin String, public Bytes, private Bytes) Result<own Bytes, TPMError>
```

### Functions

#### `AdmitLocal`

Decides on a connection by the local address it reached, with or
without a port: refused when it came through a public network, unless
over a cable.

```foundation
fn AdmitLocal(dir String, local String) bool
```

#### `AdmitPeer`

Decides on a datagram by its sender, with or without a port: the link
is the one whose network holds the sender.

```foundation
fn AdmitPeer(dir String, remote String) bool
```

#### `Admitted`

Decides on a peer reached over an interface: every peer is let in
until the manager has said anything, on a network that is not public,
and over a cable.

```foundation
fn Admitted(dir String, link String) bool
```

#### `CableLink`

Tells whether an interface is a cable to another device: USB
networking in any of its forms.

```foundation
fn CableLink(link String) bool
```

#### `ClockSynchronized`

Reports whether the kernel holds the clock of the system to be
synchronized with a time source.

```foundation
fn ClockSynchronized() Result<bool, Error>
```

#### `ControlService`

Asks the service manager to do something with a unit: `start`, `stop`,
`restart`.

```foundation
fn ControlService(verb String, unit String) Result<void, Error>
```

#### `Describe`

Says an error in a few words for a log line.

```foundation
fn Describe(error Error) String
```

#### `DescribeRecoveryCode`

Says in words what went wrong.

```foundation
fn DescribeRecoveryCode(error RecoveryCodeError) String
```

#### `DescribeTPM`

Says in words what went wrong.

```foundation
fn DescribeTPM(error TPMError) String
```

#### `NetworkDir`

Holds the directory the network manager writes the kind of network
into.

```foundation
fn NetworkDir() String
```

#### `NetworkKindName`

Writes a kind the way the network manager stores it.

```foundation
fn NetworkKindName(kind NetworkKind) String
```

#### `NetworkMetered`

Tells whether the manager marked the network as metered.

```foundation
fn NetworkMetered(dir String) bool
```

#### `NewFakeTPM`

Makes a software TPM for a computer of a given name.

```foundation
fn NewFakeTPM(name String) own FakeTPM
```

#### `NewHelperTPM`

Makes the TPM reached through the installed helper.

```foundation
fn NewHelperTPM(workDir String) own HelperTPM
```

#### `NewNoTPM`

Makes the stand-in for a computer without a TPM.

```foundation
fn NewNoTPM() own NoTPM
```

#### `NewRecoveryCode`

Makes a recovery code: 16 random bytes in Crockford base32, in groups
of five characters joined by dashes.

```foundation
fn NewRecoveryCode() Result<String, RecoveryCodeError>
```

#### `NewTlsClient`

Starts a TLS client on `descriptor`, which may be non-blocking.

```foundation
fn NewTlsClient(descriptor i32) Result<own TlsClient, String>
```

#### `NormalizeRecoveryCode`

Turns a typed recovery code into the bytes it stands for: letters in
upper case, spaces and dashes dropped, O read as 0 and I and L as 1, in
groups of five. A character beyond ASCII counts as the low byte of its
code point, so a code typed with a stray accent still derives a key,
only not the right one.

```foundation
fn NormalizeRecoveryCode(code String) own Bytes
```

#### `ParseNetworkKind`

Reads a stored kind. Anything it does not know counts as public, the
careful choice.

```foundation
fn ParseNetworkKind(value String) NetworkKind
```

#### `PrivateNetwork`

Tells whether the people on a network of this kind are trusted.

```foundation
fn PrivateNetwork(kind NetworkKind) bool
```

#### `ReadChip`

Reads the clock chip of the machine.

```foundation
fn ReadChip() Result<ChipTime, Error>
```

#### `ReadNetworkKind`

Reads the kind of network the manager wrote into a directory; nothing
when it has not written one.

```foundation
fn ReadNetworkKind(dir String) Option<NetworkKind>
```

#### `RecoveryCodeOf`

Writes bytes as a recovery code, the way `NewRecoveryCode` does. Bits
left over at the end that do not fill a character are dropped.

```foundation
fn RecoveryCodeOf(raw Bytes) String
```

#### `ServiceState`

Asks the service manager for the state of a unit, such as `active` or
`inactive`.

```foundation
fn ServiceState(unit String) Result<String, Error>
```

#### `WriteChip`

Sets the clock chip of the machine.

```foundation
fn WriteChip(moment ChipTime) Result<void, Error>
```

#### `WriteNetworkKind`

Stores the kind of network and whether it is metered, replacing the
kind at once so a reader never sees half of it.

```foundation
fn WriteNetworkKind(dir String, kind NetworkKind, metered bool) Result<void, Error>
```
