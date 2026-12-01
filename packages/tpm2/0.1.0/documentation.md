# Foundation API Reference

## Package `tpm2`

### Types

#### `Created`

A sealed or key object as Create returns it, both parts as stored in a
file.

```foundation
struct Created
```

Fields:

- `Private own Bytes`

  Holds the TPM2B_PRIVATE.
- `Public own Bytes`

  Holds the TPM2B_PUBLIC.

#### `Device`

A TPM character device, such as `/dev/tpmrm0`, the kernel resource
manager.

```foundation
struct Device
```

Implements: `Transport`.

##### Methods

###### `Close`

Closes the descriptor; later calls do nothing.

```foundation
fn Close(&self) void
```

###### `Exchange`

Writes the command and reads the whole response in one read, as
the kernel hands it over.

```foundation
fn Exchange(&self, command Bytes) Result<own Bytes, Error>
```

#### `Loaded`

An object loaded under its parent.

```foundation
struct Loaded
```

Fields:

- `Handle u64`

  Holds the transient handle.
- `Name own Bytes`

  Holds the object name.

#### `PolicySession`

A policy session started with `StartPolicy`, kept between commands.

```foundation
struct PolicySession
```

Fields:

- `Handle u64`

  Holds the session handle.
- `WithValue bool`

  Tells whether PolicyAuthValue ran, so that using the session needs
  an HMAC keyed with the authorization value.

#### `Public`

The public area of an object as the TPM reports it.

```foundation
struct Public
```

Fields:

- `Whole own Bytes`

  Holds the public area as stored in a file: a TPM2B_PUBLIC.
- `Name own Bytes`

  Holds the object name: the name algorithm and the digest of the
  public area.
- `PolicySize u64`

  Holds the size of the authorization policy digest.
- `X own Bytes`

  Holds the X coordinate of an ECC key, empty for other objects.
- `Y own Bytes`

  Holds the Y coordinate of an ECC key, empty for other objects.

#### `Reader`

Reads a big-endian TPM structure from the front.

```foundation
struct Reader
```

##### Methods

###### `Left`

Returns how many bytes are left.

```foundation
fn Left(self) u64
```

###### `Sized`

Reads a TPM2B structure and returns what it holds.

```foundation
fn Sized(&self) Result<own Bytes, Error>
```

###### `SizedWhole`

Reads a TPM2B structure and returns it whole, with its length, as it
is stored in a file.

```foundation
fn SizedWhole(&self) Result<own Bytes, Error>
```

###### `Skip`

Moves past `count` bytes.

```foundation
fn Skip(&self, count u64) Result<void, Error>
```

###### `Take`

Reads the next `count` bytes.

```foundation
fn Take(&self, count u64) Result<own Bytes, Error>
```

###### `U16`

Reads two bytes.

```foundation
fn U16(&self) Result<u64, Error>
```

###### `U32`

Reads four bytes.

```foundation
fn U32(&self) Result<u64, Error>
```

###### `U64`

Reads eight bytes.

```foundation
fn U64(&self) Result<u64, Error>
```

###### `U8`

Reads one byte.

```foundation
fn U8(&self) Result<u64, Error>
```

#### `Reply`

The parts of a response a caller reads.

```foundation
struct Reply
```

Fields:

- `Handle u64`

  Holds the first handle the response carries, or zero.
- `Params own Reader`

  Reads the response parameters.

#### `Request`

One command being put together: its code, the handles it works on and
its parameters.

```foundation
struct Request
```

Fields:

- `Params own Writer`

  Holds the parameters, written by the caller after the handles.

##### Methods

###### `Handle`

Adds a handle whose name is the handle itself, as for hierarchies,
persistent objects without a policy and NV indices used only with
a password.

```foundation
fn Handle(&self, handle u64) void
```

###### `Named`

Adds a handle with its name, needed when a policy or HMAC session
authorizes the command.

```foundation
fn Named(&self, handle u64, name Bytes) void
```

#### `Signature`

An ECDSA signature.

```foundation
struct Signature
```

Fields:

- `R own Bytes`

  Holds R.
- `S own Bytes`

  Holds S.

#### `Simulator`

The command port of a software TPM, swtpm or the Microsoft simulator,
speaking the simulator's socket protocol.

```foundation
struct Simulator
```

Implements: `Transport`.

##### Methods

###### `Close`

Closes the descriptor; later calls do nothing.

```foundation
fn Close(&self) void
```

###### `Exchange`

Frames the command as TPM_SEND_COMMAND for locality zero and reads
the sized response and its acknowledgement.

```foundation
fn Exchange(&self, command Bytes) Result<own Bytes, Error>
```

#### `TPM`

A TPM reached through a transport.

```foundation
struct TPM
```

##### Methods

###### `Create`

Creates an object under a parent with an empty authorization value.
`value` becomes the authorization value of the new object and `data`
its sealed data, empty for a key.

```foundation
fn Create(&self, parent u64, value Bytes, data Bytes, template Bytes) Result<own Created, Error>
```

###### `CreatePrimary`

Creates a primary object in a hierarchy whose authorization value is
empty and returns its transient handle.

```foundation
fn CreatePrimary(&self, hierarchy u64, template Bytes) Result<u64, Error>
```

###### `EvictControl`

Makes a transient object persistent at `persistent` with the owner
authorization, which must be empty.

```foundation
fn EvictControl(&self, transient u64, persistent u64) Result<void, Error>
```

###### `FlushContext`

Unloads a transient object or ends a session.

```foundation
fn FlushContext(&self, handle u64) Result<void, Error>
```

###### `Load`

Loads an object, both parts as stored in files, under a parent with
an empty authorization value.

```foundation
fn Load(&self, parent u64, private Bytes, public Bytes) Result<own Loaded, Error>
```

###### `NVDefineSpace`

Defines an NV index in the owner hierarchy with an empty
authorization value and no policy.

```foundation
fn NVDefineSpace(&self, index u64, attributes u64, size u64) Result<void, Error>
```

###### `NVIncrement`

Adds one to an NV counter with the owner authorization.

```foundation
fn NVIncrement(&self, index u64) Result<void, Error>
```

###### `NVRead`

Reads `size` bytes at the start of an NV index with the owner
authorization.

```foundation
fn NVRead(&self, index u64, size u64) Result<own Bytes, Error>
```

###### `NVReadPublic`

Reads the public area of an NV index, to tell whether it exists.

```foundation
fn NVReadPublic(&self, index u64) Result<void, Error>
```

###### `NVWrite`

Writes data at the start of an NV index with the owner authorization.

```foundation
fn NVWrite(&self, index u64, data Bytes) Result<void, Error>
```

###### `PolicyAuthValue`

Requires the authorization value of the object in an HMAC.

```foundation
fn PolicyAuthValue(&self, &session PolicySession) Result<void, Error>
```

###### `PolicyGetDigest`

Returns the policy digest a session has built.

```foundation
fn PolicyGetDigest(&self, session PolicySession) Result<own Bytes, Error>
```

###### `PolicyPCR`

Requires the selected PCRs to hold the values they hold now.

```foundation
fn PolicyPCR(&self, session PolicySession, selection Bytes) Result<void, Error>
```

###### `Properties`

Returns TPM properties from `first` on, at most `count`, as their
TPML_TAGGED_TPM_PROPERTY list.

```foundation
fn Properties(&self, first u64, count u64) Result<own Bytes, Error>
```

###### `ReadPublic`

Reads the public area and the name of a loaded or persistent
object.

```foundation
fn ReadPublic(&self, handle u64) Result<own Public, Error>
```

###### `Send`

Sends a command with no session and reads `handles` response
handles.

```foundation
fn Send(&self, $request own Request, handles u64) Result<own Reply, Error>
```

###### `SendPassword`

Sends a command authorized by a password session.

```foundation
fn SendPassword(&self, $request own Request, handles u64, value Bytes) Result<own Reply, Error>
```

###### `SendPolicy`

Sends a command authorized by a policy session. When the policy ran
PolicyAuthValue, the session HMAC is keyed with `value`, the
authorization value of the object; the response HMAC is checked
the same way.

```foundation
fn SendPolicy(&self, $request own Request, handles u64, &session PolicySession, value Bytes) Result<own Reply, Error>
```

###### `SignDigest`

Signs a SHA-256 digest with an ECDSA key authorized by its
authorization value.

```foundation
fn SignDigest(&self, handle u64, value Bytes, hash Bytes) Result<own Signature, Error>
```

###### `StartPolicy`

Starts an unbound, unsalted policy session with SHA-256; a trial
session only computes a policy digest.

```foundation
fn StartPolicy(&self, trial bool) Result<own PolicySession, Error>
```

###### `Startup`

Starts the TPM after a reset with TPM_SU_CLEAR. A TPM that already
started answers TPM_RC_INITIALIZE.

```foundation
fn Startup(&self) Result<void, Error>
```

###### `Unseal`

Returns the sealed data of a loaded object authorized by its
authorization value.

```foundation
fn Unseal(&self, handle u64, value Bytes) Result<own Bytes, Error>
```

###### `UnsealWithPolicy`

Returns the sealed data of a loaded object through a policy session
that ran PolicyAuthValue, keyed with the object's authorization
value.

```foundation
fn UnsealWithPolicy(&self, loaded Loaded, &session PolicySession, value Bytes) Result<own Bytes, Error>
```

#### `Writer`

Builds a big-endian TPM structure. A value that does not fit is
remembered and reported by `Finish`.

```foundation
struct Writer
```

##### Methods

###### `Empty`

Adds an empty TPM2B structure.

```foundation
fn Empty(&self) void
```

###### `Finish`

Returns what was written.

```foundation
fn Finish(&self) Result<own Bytes, Error>
```

###### `Raw`

Adds bytes as they are.

```foundation
fn Raw(&self, data Bytes) void
```

###### `Sized`

Adds bytes after their length in two bytes, the shape of every
TPM2B structure.

```foundation
fn Sized(&self, data Bytes) void
```

###### `U16`

Adds two bytes.

```foundation
fn U16(&self, value u64) void
```

###### `U32`

Adds four bytes.

```foundation
fn U32(&self, value u64) void
```

###### `U64`

Adds eight bytes.

```foundation
fn U64(&self, value u64) void
```

###### `U8`

Adds one byte.

```foundation
fn U8(&self, value u64) void
```

### Enums

#### `Error`

Tells why a TPM command failed.

```foundation
enum Error
```

Variants:

- `Response(code u64)`

  The TPM answered with a response code other than success.
- `Transport(reason String)`

  The transport to the TPM failed, or no TPM was found.
- `Malformed(reason String)`

  An answer did not have the shape the command defines.
- `TooLong(what String)`

  A value does not fit the size its structure allows.

### Contracts

#### `Transport`

Carries a TPM command to a TPM and its response back.

```foundation
contract Transport
```

Methods:

##### `Close`

Lets the TPM go.

```foundation
fn Close(&self) void
```

##### `Exchange`

Sends a whole command and returns the whole response.

```foundation
fn Exchange(&self, command Bytes) Result<own Bytes, Error>
```

### Functions

#### `BaseCode`

Returns the response code without the handle, session or parameter
number a format-one code carries.

```foundation
fn BaseCode(code u64) u64
```

#### `Decrypt`

Object attribute: a decryption key, as every storage parent is.

```foundation
fn Decrypt() u64
```

#### `Describe`

Says in words what went wrong.

```foundation
fn Describe(error Error) String
```

#### `DescribeCode`

Names the common response codes.

```foundation
fn DescribeCode(code u64) String
```

#### `Endorsement`

Names the endorsement hierarchy.

```foundation
fn Endorsement() u64
```

#### `FixedParent`

Object attribute: the object cannot move to another parent.

```foundation
fn FixedParent() u64
```

#### `FixedTPM`

Object attribute: the object cannot leave this TPM.

```foundation
fn FixedTPM() u64
```

#### `Hex`

Writes a number as lowercase hexadecimal, padded with zeros to at least
`width` digits.

```foundation
fn Hex(value u64, width u64) String
```

#### `IsAuthFailure`

Tells whether a response code says an authorization value or policy was
wrong.

```foundation
fn IsAuthFailure(code u64) bool
```

#### `IsLockout`

Tells whether a response code says the TPM is in dictionary-attack
lockout.

```foundation
fn IsLockout(code u64) bool
```

#### `NewReader`

Starts reading a copy of `data`.

```foundation
fn NewReader(data Bytes) Result<own Reader, Error>
```

#### `NewRequest`

Starts a command.

```foundation
fn NewRequest(code u64) own Request
```

#### `NewTPM`

Reaches a TPM through a transport.

```foundation
fn NewTPM($transport own Transport) own TPM
```

#### `NewWriter`

Starts an empty structure.

```foundation
fn NewWriter() own Writer
```

#### `Nothing`

Returns an empty value.

```foundation
fn Nothing() own Bytes
```

#### `NullHierarchy`

Names the null hierarchy.

```foundation
fn NullHierarchy() u64
```

#### `OpenConfigured`

Opens the TPM a TCTI configuration string names, in the form the TSS
uses: `device:<path>`, `swtpm:host=<address>,port=<port>` or
`mssim:host=<address>,port=<port>`.

```foundation
fn OpenConfigured(configuration String) Result<own Transport, Error>
```

#### `OpenDevice`

Opens a TPM character device.

```foundation
fn OpenDevice(path String) Result<own Device, Error>
```

#### `OpenSimulator`

Connects to the command port of a software TPM at a numeric
`address:port`.

```foundation
fn OpenSimulator(where String) Result<own Simulator, Error>
```

#### `Owner`

Names the owner hierarchy.

```foundation
fn Owner() u64
```

#### `PCRSelection`

Returns a selection of PCRs of the SHA-256 bank, given as a bitmap of
PCR indices 0 to 23.

```foundation
fn PCRSelection(mask u64) Result<own Bytes, Error>
```

#### `ParsePublic`

Reads the parts of a TPM2B_PUBLIC this package uses.

```foundation
fn ParsePublic(whole Bytes, name Bytes) Result<own Public, Error>
```

#### `PropertyOf`

Finds a property in a TPML_TAGGED_TPM_PROPERTY list.

```foundation
fn PropertyOf(list Bytes, property u64) Option<u64>
```

#### `Restricted`

Object attribute: a restricted key, signing or decrypting only TPM
structures.

```foundation
fn Restricted() u64
```

#### `SealTemplate`

Returns the template of a sealed data object. With a policy digest the
object is unsealed only through that policy; without one, by its
authorization value.

```foundation
fn SealTemplate(policy Bytes) Result<own Bytes, Error>
```

#### `SensitiveDataOrigin`

Object attribute: the TPM made the sensitive part itself.

```foundation
fn SensitiveDataOrigin() u64
```

#### `Sign`

Object attribute: a signing key.

```foundation
fn Sign() u64
```

#### `SigningTemplate`

Returns the template of an ECC P-256 ECDSA signing key with SHA-256.

```foundation
fn SigningTemplate() Result<own Bytes, Error>
```

#### `StorageTemplate`

Returns the template of an ECC P-256 storage parent with AES-128 CFB,
the standard TCG storage root key.

```foundation
fn StorageTemplate() Result<own Bytes, Error>
```

#### `UserWithAuth`

Object attribute: the authorization value alone authorizes the user
role.

```foundation
fn UserWithAuth() u64
```
