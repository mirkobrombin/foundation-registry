# Foundation API Reference

## Package `jsonpath`

### Types

#### `Path`

A JSONPath query that was read once and can be asked of many documents.

```foundation
struct Path
```

##### Methods

###### `Each`

Visits the values that the query finds, in their order.

```foundation
fn Each(self, document Document, visit fn(Node) void) void
```

###### `EachPath`

Visits the values that the query finds with the one path that leads to
each, such as `$['servers'][0]['port']`.

```foundation
fn EachPath(self, document Document, visit fn(String, Node) void) void
```

###### `Find`

Returns the values that the query finds, in their order.

```foundation
fn Find(self, document Document) Vec<Node>
```

###### `First`

Returns the first value that the query finds.

```foundation
fn First(self, document Document) Option<Node>
```

### Functions

#### `Compile`

Reads a query after RFC 9535, such as `$.servers[?@.port > 1000].host`. The
error tells the byte.

```foundation
fn Compile(query String) Result<Path, String>
```
