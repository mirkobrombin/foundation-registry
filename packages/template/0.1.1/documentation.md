# Foundation API Reference

## Package `template`

### Types

#### `Templates`

Templates that can use each other by their names.

```foundation
struct Templates
```

##### Methods

###### `Add`

Reads a template for HTML. All values get escapes, but for those that
went through `safe` or `json`. A template that has the name already is
replaced. The error tells the line of a mistake.

```foundation
fn Add(&self, name String, source String) Result<void, String>
```

###### `AddText`

Reads a template for something else than HTML, such as a mail in plain
text. Values get no escapes.

```foundation
fn AddText(&self, name String, source String) Result<void, String>
```

###### `Render`

Writes a template with some data, which is a map. The error tells the
template, the line, and what is wrong.

```foundation
fn Render(self, name String, data Document) Result<String, String>
```

### Functions

#### `Escape`

Writes the signs of HTML so that they are only text.

```foundation
fn Escape(value String) String
```

#### `New`

Starts without templates.

```foundation
fn New() Templates
```
