# Foundation API Reference

## Package `scrypt`

### Types

#### `Cost`

How much work and memory a guess of the password takes.

```foundation
struct Cost
```

Fields:

- `LogN u64`

  Holds how often the rounds double: 17 stands for 131072 of them.
- `R u64`

  Holds the size of a block, which is nearly always 8.
- `P u64`

  Holds how often all is done again, without more memory.

##### Methods

###### `Memory`

Returns the bytes of memory that are needed.

```foundation
fn Memory(self) u64
```

###### `Rounds`

Returns the rounds.

```foundation
fn Rounds(self) u64
```

### Functions

#### `Derive`

Makes a key of a password and a salt. The same input makes the same key.
Costs that come with a file may ask for any amount of memory, so give the
most bytes that you are ready to spend.

```foundation
fn Derive(password Octets, salt Octets, cost Cost, size usize, memory u64) Result<Octets, String>
```

#### `Usual`

Returns a cost for passwords that people type in: 128 MiB, and a fraction of
a second.

```foundation
fn Usual() Cost
```
