# Foundation API Reference

## Package `sinty.i18n`

### Functions

#### `Fill`

Puts values in place of the %s and %d slots of a template, in order.
Slots without a value stay as written.

```foundation
fn Fill(template String, values List) String
```

#### `Fill1`

Fills a template with one value.

```foundation
fn Fill1(template String, a String) String
```

#### `Fill2`

Fills a template with two values.

```foundation
fn Fill2(template String, a String, b String) String
```

#### `Fill3`

Fills a template with three values.

```foundation
fn Fill3(template String, a String, b String, c String) String
```

#### `Tr`

Translates a message in the libsingularity domain.

```foundation
fn Tr(message String) String
```

#### `TrN`

Translates a message whose form depends on a count.

```foundation
fn TrN(singular String, plural String, count i32) String
```
