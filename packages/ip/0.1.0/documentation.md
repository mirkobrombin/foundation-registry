# Foundation API Reference

## Package `ip`

### Types

#### `Address`

An address of IPv4 or IPv6.

```foundation
struct Address
```

Fields:

- `IsSix bool`

  Tells whether it is one of IPv6.
- `High u64`

  Holds the upper half of an address of IPv6, and zero for IPv4.
- `Low u64`

  Holds the lower half, or all 32 bits of IPv4.

##### Methods

###### `Bits`

Counts the bits: 32 or 128.

```foundation
fn Bits(self) u64
```

###### `Bytes`

Returns the 4 or 16 bytes, the highest first.

```foundation
fn Bytes(self) Octets
```

###### `Compare`

Compares two addresses. Those of IPv4 come first.

```foundation
fn Compare(self, other Address) i32
```

###### `Copy`

Returns the same address again.

```foundation
fn Copy(self) Address
```

###### `Equal`

Tells whether both are the same address.

```foundation
fn Equal(self, other Address) bool
```

###### `IsGlobal`

Tells whether anybody on the internet can reach the address, after the
registries of IANA. A server that opens addresses which others give it
should refuse all that are not.

```foundation
fn IsGlobal(self) bool
```

###### `IsLoopback`

Tells whether the address is the machine itself, such as `127.0.0.1`.

```foundation
fn IsLoopback(self) bool
```

###### `IsMulticast`

Tells whether the address stands for a group of machines.

```foundation
fn IsMulticast(self) bool
```

###### `Next`

Returns the address after this one, or nothing after the last.

```foundation
fn Next(self) Option<Address>
```

###### `Text`

Writes the address in its one usual form, after RFC 5952.

```foundation
fn Text(self) String
```

###### `Unmapped`

Returns the address of IPv4 inside one such as `::ffff:1.2.3.4`, or the
address as it is. Do this before a check, or the other form gets around
it.

```foundation
fn Unmapped(self) Address
```

#### `Network`

All addresses that share their first bits, such as `10.0.0.0/8`.

```foundation
struct Network
```

Fields:

- `Address Address`

  Holds an address of the network, mostly the first.
- `Bits u64`

  Counts the bits that are shared.

##### Methods

###### `First`

Returns the first address.

```foundation
fn First(self) Address
```

###### `Holds`

Tells whether an address is in the network. One of IPv4 is never in a
network of IPv6.

```foundation
fn Holds(self, address Address) bool
```

###### `HoldsAll`

Tells whether all of another network is in this one.

```foundation
fn HoldsAll(self, other Network) bool
```

###### `Last`

Returns the last address, which is for all machines in IPv4.

```foundation
fn Last(self) Address
```

###### `Text`

Writes the network, such as `10.0.0.0/8`.

```foundation
fn Text(self) String
```

### Functions

#### `FromBytes`

Reads the 4 or 16 bytes of an address.

```foundation
fn FromBytes(value Octets) Option<Address>
```

#### `FromFour`

Makes an address of IPv4 of its 32 bits.

```foundation
fn FromFour(value u64) Address
```

#### `FromSix`

Makes an address of IPv6 of its two halves.

```foundation
fn FromSix(high u64, low u64) Address
```

#### `Parse`

Reads an address such as `192.0.2.1`, `2001:db8::1` or `::ffff:192.0.2.1`.
Zeros at the start of a part of IPv4 are refused, for some programs take them
for octal numbers. Names of interfaces, such as `%eth0`, are refused too.

```foundation
fn Parse(value String) Option<Address>
```

#### `ParseInside`

Reads an address with the size of its network, such as `10.1.2.3/8`, as
interfaces have it.

```foundation
fn ParseInside(value String) Option<Network>
```

#### `ParseNetwork`

Reads a network such as `10.0.0.0/8`. An address alone is a network of one.
Refuses one with bits after the shared ones, for `10.1.2.3/8` is often a
slip.

```foundation
fn ParseNetwork(value String) Option<Network>
```
