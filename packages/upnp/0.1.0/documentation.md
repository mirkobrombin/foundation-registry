# Foundation API Reference

## Package `upnp`

### Types

#### `Address`

Holds the parts of an http address.

```foundation
struct Address
```

Fields:

- `Host String`

  Holds the host: a name, an IPv4 address or an IPv6 address
  without brackets.
- `Port u64`

  Holds the port, 80 when the address names none.
- `Path String`

  Holds the path and query, at least `/`.

##### Methods

###### `Endpoint`

Gives `host:port`, with brackets around an IPv6 host, the form a
connection and a Host header take.

```foundation
fn Endpoint(self) String
```

###### `Origin`

Gives `http://host:port`.

```foundation
fn Origin(self) String
```

#### `Found`

Holds what a device said in answer to a search.

```foundation
struct Found
```

Fields:

- `Location String`

  Holds the address of the device description.
- `Target String`

  Holds the type the device answered for.
- `Usn String`

  Holds the unique service name.

#### `Renderer`

Holds a media renderer as its description gives it.

```foundation
struct Renderer
```

Fields:

- `Name String`

  Holds the name people gave the device.
- `Udn String`

  Holds the unique device name.
- `Transport String`

  Holds the absolute control address of the AVTransport service.
- `Rendering String`

  Holds the absolute control address of the RenderingControl
  service; nothing when the device has none.

#### `Response`

Holds an HTTP response.

```foundation
struct Response
```

Fields:

- `Status u64`

  Holds the status code.
- `Body String`

  Holds the body, put back together when it came in chunks.

### Functions

#### `GetRequest`

Writes a request for a device description.

```foundation
fn GetRequest(address Address) String
```

#### `Incomplete`

What `ReadResponse` gives while bytes are still missing.

```foundation
fn Incomplete() String
```

#### `PlayRequest`

Writes a Play request at normal speed.

```foundation
fn PlayRequest(control Address) String
```

#### `ReadActionReply`

Reads the answer to an action: nothing on success, otherwise the UPnP
error the renderer gave.

```foundation
fn ReadActionReply(response Response) Result<void, String>
```

#### `ReadAddress`

Reads an absolute http address.

```foundation
fn ReadAddress(url String) Result<Address, String>
```

#### `ReadRenderer`

Reads the description of a media renderer fetched from `location`,
and resolves its control addresses.

```foundation
fn ReadRenderer(document String, location String) Result<Renderer, String>
```

#### `ReadResponse`

Reads one whole HTTP response. `closed` tells that the connection
ended, which ends a body that gives no length. Fails with
`Incomplete` while more bytes are needed.

```foundation
fn ReadResponse(data String, closed bool) Result<Response, String>
```

#### `ReadSearchReply`

Reads the answer a device sent to a search.

```foundation
fn ReadSearchReply(reply String) Result<Found, String>
```

#### `RendererType`

The device type of a media renderer.

```foundation
fn RendererType() String
```

#### `Resolve`

Resolves an address a description gives against the address it came
from, as RFC 3986 does; the scheme and authority stay as written.

```foundation
fn Resolve(base String, reference String) String
```

#### `SearchAddress`

The address an SSDP search goes to.

```foundation
fn SearchAddress() String
```

#### `SearchRequest`

Writes an SSDP search for devices of type `target` that answer within
`seconds`; it goes to `SearchAddress` over UDP.

```foundation
fn SearchRequest(target String, seconds u64) String
```

#### `SetUriRequest`

Writes a SetAVTransportURI request that points the renderer at a live
MPEG transport stream.

```foundation
fn SetUriRequest(control Address, uri String, title String) String
```

#### `StopRequest`

Writes a Stop request.

```foundation
fn StopRequest(control Address) String
```

#### `StreamResponse`

Writes the head of the answer to a renderer that asks for a live
MPEG transport stream; the packets follow until the connection ends.

```foundation
fn StreamResponse() String
```

#### `VideoMetadata`

Writes the DIDL-Lite description of a live video stream at `uri`.

```foundation
fn VideoMetadata(uri String, title String) String
```
