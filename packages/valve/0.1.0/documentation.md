# Foundation API Reference

## Package `valve`

### Types

#### `Valve`

A channel that tells its sender when values were taken. A task that has
other things to do besides sending never has to wait for a slow reader: it
stops bringing values when there is no room, and goes on when some were
taken.

```foundation
struct Valve<T>
```

Fields:

- `Room usize`

  Holds how many values may be on their way.
- `Into Sender<T>`

  Takes the values. Sending never waits as long as no more than `Room`
  values were sent and not yet taken.
- `Taken Receiver<bool>`

  Gives one `true` for each value that was taken. It ends when nobody
  reads any more.
- `Out Receiver<T>`

  Gives the values to the reader, in order. It ends when the sender has
  gone and all were taken.
- `Passing Task<void>`

  Holds the task that passes the values on. Keep it as long as `Into`.

### Functions

#### `New`

Makes a valve with room for a number of values, at least one.

```foundation
fn New<T>(room usize) Valve<T>
```
