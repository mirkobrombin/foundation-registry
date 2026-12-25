# Foundation API Reference

## Package `orm.cmemory`

### Functions

#### `Allocate`

```foundation
extern c fn Allocate(size usize) *u8
```

#### `AllocateZeroed`

```foundation
extern c fn AllocateZeroed(count usize, size usize) *void
```

#### `Release`

```foundation
extern c fn Release(data *void) void
```
