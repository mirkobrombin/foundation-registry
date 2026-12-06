# Foundation API Reference

## Package `mdns`

### Types

#### `Instance`

One instance of a service as a reply describes it.

```foundation
struct Instance
```

Fields:

- `Name String`

  Holds the full name of the instance.
- `Host String`

  Holds the name of the host that offers it.
- `Port u64`

  Holds the port it listens on.
- `Addresses List`

  Lists the addresses of the host, IPv4 first.
- `Text List`

  Lists the key=value strings of its TXT record.

##### Methods

###### `Get`

Returns the value of `key` in the TXT record, empty when missing.

```foundation
fn Get(self, key String) String
```

### Functions

#### `Query`

Returns a query for the instances of `kind`, such as
`_googlecast._tcp.local`, that asks for a unicast answer. Sent from a
port other than 5353 it is also a one-shot query: either way responders
answer the address and port it came from.

```foundation
fn Query(kind String) own Bytes
```

#### `QueryAddress`

Returns the multicast address queries go to.

```foundation
fn QueryAddress() String
```

#### `ReadInstance`

Reads the first instance of `kind` a reply describes, taking the
port, host, text and addresses from the records that came with it.

```foundation
fn ReadInstance(data Bytes, kind String) Result<own Instance, String>
```
