# Foundation API Reference

## Package `cookies`

### Types

#### `Cookie`

A cookie as a server sets it.

```foundation
struct Cookie
```

Fields:

- `Name String`

  Holds the name.
- `Value String`

  Holds the value.
- `Domain String`

  Holds the domain whose hosts all get the cookie. The empty text keeps it
  to the host that set it.
- `Path String`

  Holds the path below which the cookie is sent.
- `MaxAge Option<i64>`

  Holds how many seconds the cookie lives. Without it, the cookie goes when
  the browser closes. Zero removes it at once.
- `Expires Option<i64>`

  Holds the second since 1970 at which the cookie ends, for old browsers.
- `Secure bool`

  Keeps the cookie to encrypted connections.
- `HttpOnly bool`

  Hides the cookie from scripts.
- `SameSite SameSite`

  Tells which requests from other sites carry the cookie.
- `Partitioned bool`

  Keeps one cookie for each site that shows this one inside it.

##### Methods

###### `Copy`

Returns the same cookie again.

```foundation
fn Copy(self) Cookie
```

###### `Header`

Writes the value of a `Set-Cookie` header, or tells why browsers would
not take the cookie.

```foundation
fn Header(self) Result<String, String>
```

#### `Cookies`

The cookies of a request.

```foundation
struct Cookies
```

##### Methods

###### `At`

Returns the first value of a name. Browsers send the cookie with the
longest path first.

```foundation
fn At(self, name String) Option<String>
```

###### `Each`

Visits the names with their values.

```foundation
fn Each(self, visit fn(String, String) void) void
```

###### `Len`

Counts the cookies.

```foundation
fn Len(self) usize
```

#### `Jar`

The cookies that a client keeps between its requests, as a browser does.

```foundation
struct Jar
```

##### Methods

###### `Add`

Takes a `Set-Cookie` header of an answer from an address, at a second
since 1970. Returns whether the cookie was taken: a host cannot set one
for others, and only encrypted connections can set secure ones.

```foundation
fn Add(&self, address Uri, header String, now i64) bool
```

###### `Clean`

Forgets the cookies that are over.

```foundation
fn Clean(&self, now i64) void
```

###### `Header`

Returns the `Cookie` header of a request to an address, or an empty text
when no cookie goes there. Cookies with longer paths come first.

```foundation
fn Header(self, address Uri, now i64) String
```

###### `Len`

Counts the cookies.

```foundation
fn Len(self) usize
```

### Enums

#### `SameSite`

Tells which requests from other sites carry a cookie.

```foundation
enum SameSite
```

Variants:

- `Strict`

  None at all.
- `Lax`

  Only links that a person follows.
- `Any`

  All of them. The cookie must be secure too.

### Functions

#### `New`

Makes a cookie for the host that sets it and all its paths, until the browser
closes. Only encrypted connections carry it, scripts do not see it, and
requests from other sites do not have it, but for links.

```foundation
fn New(name String, value String) Cookie
```

#### `NewJar`

Makes a jar without cookies. Domains without a dot, such as `com`, cannot
have cookies of their own.

```foundation
fn NewJar() Jar
```

#### `NewJarWith`

Makes a jar that asks a function whether a domain is one under which anybody
can have a name, such as `co.uk`. No host can set a cookie for it.

```foundation
fn NewJarWith($isPublic fn(String) bool) Jar
```

#### `OpenSealed`

Returns the value of a cookie that `Sealed` made, or nothing when it is
missing, changed or over.

```foundation
fn OpenSealed(cookies Cookies, name String, keys Keys, now u64) Option<String>
```

#### `OpenSigned`

Returns the value of a cookie that `Signed` made, or nothing when it is
missing, changed or over.

```foundation
fn OpenSigned(cookies Cookies, name String, keys Keys, now u64) Option<String>
```

#### `Parse`

Reads the `Cookie` header of a request. What is not a cookie is left out, and
quotes around a value are taken away.

```foundation
fn Parse(header String) Cookies
```

#### `ParseSet`

Reads the `Set-Cookie` header of an answer as browsers do, after RFC 6265.
What it does not say is empty: the path, which a client then takes from the
address, and the marks, which are all off.

```foundation
fn ParseSet(header String) Option<Cookie>
```

#### `Removal`

Makes a cookie that removes the one with the same name. It must have the same
domain and path as that one.

```foundation
fn Removal(name String) Cookie
```

#### `Sealed`

Returns a cookie whose value is encrypted, so that the browser cannot read it
either.

```foundation
fn Sealed(cookie Cookie, keys Keys, until u64) Cookie
```

#### `Signed`

Returns a cookie whose value is signed, so that the browser can read but not
change it. It opens only under its own name and until a second since 1970, or
for ever with zero.

```foundation
fn Signed(cookie Cookie, keys Keys, until u64) Cookie
```
