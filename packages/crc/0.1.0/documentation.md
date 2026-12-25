# Foundation API Reference

## Package `crc`

### Types

#### `Algorithm`

Describes a cyclic redundancy check, with the names that the catalogue of
Greg Cook gives its parts.

```foundation
struct Algorithm
```

Fields:

- `Width u64`

  Holds how many bits the check has, from 8 to 64.
- `Poly u64`

  Holds the polynomial without its highest bit.
- `Init u64 = 0`

  Holds what the register starts with.
- `Reflected bool = false`

  Tells whether the lowest bit of each byte comes first. The check is
  turned around too then.
- `XorOut u64 = 0`

  Holds what the check is combined with at the end.

#### `Hash`

The check of data that comes in parts.

```foundation
struct Hash
```

##### Methods

###### `Sum`

Returns the check of all parts so far. More may follow.

```foundation
fn Sum(self) u64
```

###### `Write`

Adds a part of the data.

```foundation
fn Write(&self, part Octets) void
```

###### `WriteBytes`

Adds bytes of the standard library.

```foundation
fn WriteBytes(&self, part Bytes) void
```

###### `WriteText`

Adds a text.

```foundation
fn WriteText(&self, part String) void
```

### Functions

#### `ARC`

Returns the check of ARC and LHA files, which is often just called CRC-16.

```foundation
fn ARC() Algorithm
```

#### `Adler32`

Returns the Adler-32 checksum of some bytes, which zlib uses. For data that
comes in parts give the checksum of those before, and 1 for the first.

```foundation
fn Adler32(before u64, part Octets) u64
```

#### `BZIP2`

Returns the check of bzip2.

```foundation
fn BZIP2() Algorithm
```

#### `CCITT`

Returns the check that much hardware calls CRC-16/CCITT, which starts with
all ones.

```foundation
fn CCITT() Algorithm
```

#### `CRC32`

Returns the check of zip, gzip, PNG and Ethernet.

```foundation
fn CRC32() Algorithm
```

#### `CRC32C`

Returns the check of iSCSI, ext4 and many databases, after Castagnoli.

```foundation
fn CRC32C() Algorithm
```

#### `ECMA`

Returns the check of tape cartridges, ECMA-182.

```foundation
fn ECMA() Algorithm
```

#### `Modbus`

Returns the check of Modbus.

```foundation
fn Modbus() Algorithm
```

#### `New`

Starts a check. The width must be from 8 to 64. Making the table takes some
time, so keep one hash for many small parts where that is possible.

```foundation
fn New(algorithm Algorithm) Hash
```

#### `OneWire`

Returns the check of 1-Wire devices.

```foundation
fn OneWire() Algorithm
```

#### `SMBus`

Returns the check of SMBus.

```foundation
fn SMBus() Algorithm
```

#### `Sum`

Returns the check of some bytes.

```foundation
fn Sum(data Octets, algorithm Algorithm) u64
```

#### `X25`

Returns the check of Bluetooth, PPP and X.25.

```foundation
fn X25() Algorithm
```

#### `XMODEM`

Returns the check of XMODEM and of Redis clusters.

```foundation
fn XMODEM() Algorithm
```

#### `XZ`

Returns the check of xz files.

```foundation
fn XZ() Algorithm
```
