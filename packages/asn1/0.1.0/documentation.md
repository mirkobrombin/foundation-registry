# Foundation API Reference

## Package `asn1`

### Types

#### `Bits`

Bits, the first one the highest of the first byte.

```foundation
struct Bits
```

Fields:

- `Data Octets`

  Holds the bytes with the bits.
- `Count usize`

  Counts the bits. Those of the last byte that are not among them are
  zero.

##### Methods

###### `Has`

Tells whether a bit is one, counted from zero. One past the end is
not.

```foundation
fn Has(self, place usize) bool
```

#### `Document`

A value that was read, with the bytes it was read from.

```foundation
struct Document
```

##### Methods

###### `AsBits`

Returns the bits that a value holds.

```foundation
fn AsBits(self, node Node) Option<Bits>
```

###### `AsBool`

Returns the boolean a value is.

```foundation
fn AsBool(self, node Node) Option<bool>
```

###### `AsBytes`

Returns the bytes that a value holds. For a tag of the structure they
are its content.

```foundation
fn AsBytes(self, node Node) Option<Octets>
```

###### `AsInteger`

Returns the whole number a value is, or nothing when it is another kind
or outside 64 bits with a sign. Numbers of several values count too.

```foundation
fn AsInteger(self, node Node) Option<i64>
```

###### `AsNumber`

Returns the bytes of a whole number of any size, the highest first, in
two's complement: a positive one whose first bit is one has a zero byte
before it.

```foundation
fn AsNumber(self, node Node) Option<Octets>
```

###### `AsObject`

Returns the name of an object, such as `1.2.840.113549`.

```foundation
fn AsObject(self, node Node) Option<String>
```

###### `AsText`

Returns the text a value holds, whatever kind of text it is.

```foundation
fn AsText(self, node Node) Option<String>
```

###### `AsTime`

Returns the moment a value is.

```foundation
fn AsTime(self, node Node) Option<Stamp>
```

###### `Class`

Tells whom the tag of a value belongs to.

```foundation
fn Class(self, node Node) Class
```

###### `Content`

Returns the bytes after the tag and the length of a value.

```foundation
fn Content(self, node Node) Octets
```

###### `Each`

Visits the values inside a value.

```foundation
fn Each(self, node Node, visit fn(Node) void) void
```

###### `IsConstructed`

Tells whether a value holds others.

```foundation
fn IsConstructed(self, node Node) bool
```

###### `Item`

Finds a value inside another one by its place, counted from zero.

```foundation
fn Item(self, node Node, place usize) Option<Node>
```

###### `Len`

Counts the values inside a value.

```foundation
fn Len(self, node Node) usize
```

###### `Number`

Returns the number of the tag of a value.

```foundation
fn Number(self, node Node) u64
```

###### `Raw`

Returns the bytes of a value with its tag, as signatures cover them.

```foundation
fn Raw(self, node Node) Octets
```

###### `Root`

Returns the outermost value.

```foundation
fn Root(self) Node
```

###### `Size`

Counts the bytes of the outermost value.

```foundation
fn Size(self) usize
```

###### `Tagged`

Finds the first value inside another one whose tag belongs to the
structure and has this number, such as `[0]`.

```foundation
fn Tagged(self, node Node, number u64) Option<Node>
```

###### `Type`

Tells the type of a value when its tag is one of ASN.1 itself.

```foundation
fn Type(self, node Node) Type
```

#### `Node`

Names a value of a document.

```foundation
struct Node
```

#### `Writer`

Writes DER value by value. Every value goes into the structure that was
started last. A mistake in the calls is told by `Finish`.

```foundation
struct Writer
```

##### Methods

###### `Bits`

Puts whole bytes as bits, as signatures and keys are written.

```foundation
fn Bits(&self, value Octets) void
```

###### `Bool`

Puts a boolean.

```foundation
fn Bool(&self, value bool) void
```

###### `Bytes`

Puts bytes.

```foundation
fn Bytes(&self, value Octets) void
```

###### `End`

Ends what was started last.

```foundation
fn End(&self) void
```

###### `Enumerated`

Puts one of several values, as a number.

```foundation
fn Enumerated(&self, value i64) void
```

###### `Finish`

Returns the bytes. The error tells which call had no place.

```foundation
fn Finish(&self) Result<Octets, String>
```

###### `Flags`

Puts flags as bits, the lowest bit of the number first, without the
zeros at the end.

```foundation
fn Flags(&self, value u64) void
```

###### `IA5`

Puts a text of ASCII, such as an address.

```foundation
fn IA5(&self, value String) void
```

###### `Implicit`

Gives the next value a tag of the structure in place of its own, which
ASN.1 calls implicit.

```foundation
fn Implicit(&self, number u64) void
```

###### `Integer`

Puts a whole number.

```foundation
fn Integer(&self, value i64) void
```

###### `Null`

Puts a null.

```foundation
fn Null(&self) void
```

###### `Object`

Puts the name of an object, such as `1.2.840.113549`.

```foundation
fn Object(&self, name String) void
```

###### `Printable`

Puts a text of letters, digits, blanks and the signs `'()+,-./:=?`.

```foundation
fn Printable(&self, value String) void
```

###### `Raw`

Puts a value that is DER already, as it is.

```foundation
fn Raw(&self, value Octets) void
```

###### `StartBits`

Starts bits that hold DER themselves, as public keys do.

```foundation
fn StartBits(&self) void
```

###### `StartBytes`

Starts bytes that hold DER themselves, as extensions of certificates
do.

```foundation
fn StartBytes(&self) void
```

###### `StartSequence`

Starts values in a row. What follows goes into them up to `End`.

```foundation
fn StartSequence(&self) void
```

###### `StartSet`

Starts a set, which `End` puts in the order that DER asks for.

```foundation
fn StartSet(&self) void
```

###### `StartTagged`

Starts a tag of the structure around other values, which ASN.1 calls
explicit.

```foundation
fn StartTagged(&self, number u64) void
```

###### `Time`

Puts a moment, in UTC and without parts of a second. Certificates write
the years from 1950 to 2049 with two digits, and so does this.

```foundation
fn Time(&self, value Stamp) void
```

###### `UTF8`

Puts a text in UTF-8.

```foundation
fn UTF8(&self, value String) void
```

###### `Unsigned`

Puts a whole number of any size that is not below zero, given by its
bytes, the highest first.

```foundation
fn Unsigned(&self, value Octets) void
```

### Enums

#### `Class`

Tells whom the number of a tag belongs to.

```foundation
enum Class
```

Variants:

- `Universal`

  ASN.1 itself.
- `Application`

  One application.
- `Context`

  The place in the structure around it.
- `Private`

  An organisation.

#### `Type`

The numbers of the types of ASN.1 itself.

```foundation
enum Type
```

Variants:

- `Boolean`

  True or false.
- `Integer`

  A whole number of any size.
- `BitString`

  A number of bits.
- `OctetString`

  Bytes.
- `Null`

  Nothing.
- `ObjectIdentifier`

  The name of an object, such as `1.2.840.113549`.
- `Enumerated`

  One of several values, as a number.
- `UTF8String`

  A text in UTF-8.
- `Sequence`

  Values in a row.
- `Set`

  Values in any order.
- `NumericString`

  A text of digits and blanks.
- `PrintableString`

  A text of letters, digits and a few signs.
- `T61String`

  A text of the old T.61 set.
- `IA5String`

  A text of ASCII.
- `UTCTime`

  A moment with two digits for the year.
- `GeneralizedTime`

  A moment with four digits for the year.
- `VisibleString`

  A text of visible ASCII.
- `UniversalString`

  A text of 32 bits for each character.
- `BMPString`

  A text of 16 bits for each character.
- `Other`

  A type that is not listed here, or one that is not of ASN.1 itself.

### Functions

#### `NewWriter`

Makes a writer. Several values after another are possible.

```foundation
fn NewWriter() Writer
```

#### `Parse`

Reads bytes that hold one value in DER, the form of certificates and keys.
Anything but the one form that DER allows is refused, except that the order
in sets is not checked.

```foundation
fn Parse(data Octets) Result<Document, String>
```

#### `ParseBER`

Reads bytes that hold one value in BER, which allows several forms, as
directories and old signatures use it.

```foundation
fn ParseBER(data Octets) Result<Document, String>
```

#### `ParseFirst`

Reads the value in DER that some bytes start with. `Size` tells where the
rest starts.

```foundation
fn ParseFirst(data Octets) Result<Document, String>
```
