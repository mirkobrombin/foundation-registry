# Foundation API Reference

## Package `csrf`

### Types

#### `Request`

What a browser tells about where a request comes from.

```foundation
struct Request
```

Fields:

- `Method String`

  Holds the method, such as `POST`.
- `Host String`

  Holds the header `Host`, with its port when it has one.
- `Origin String`

  Holds the header `Origin`, or an empty text.
- `Site String`

  Holds the header `Sec-Fetch-Site`, or an empty text.

### Functions

#### `IsFromHere`

Tells whether a request comes from the same origin, after its headers. This
alone protects browsers since 2023. Requests that only read are always fine,
so they must not change anything. A request without both headers does not
come from a browser, and is fine too.

```foundation
fn IsFromHere(request Request) bool
```

#### `IsTrusted`

Tells whether a request comes from this origin or another one that is
trusted, such as `https://login.example.com`.

```foundation
fn IsTrusted(request Request, others [String]) bool
```

#### `IsValid`

Tells whether a token was made for a session and is not over.

```foundation
fn IsValid(keys Keys, session String, token String, now u64) bool
```

#### `Token`

Returns a token for the forms of a session, which opens until a second since
1970. Every call gives another one, so that a compressed page does not give
it away. The session is anything that only its owner has, such as the value
of the session cookie.

```foundation
fn Token(keys Keys, session String, until u64) String
```
