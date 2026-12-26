# Foundation API Reference

## Package `crew`

### Types

#### `Crew`

Workers that share their jobs. Whoever has a clone of `Jobs` can send one:
it goes to a worker that is free, or waits until there is one.

```foundation
struct Crew<T>
```

Fields:

- `Jobs Sender<T>`

  Takes jobs. When the workers are gone, or this and all its clones are,
  jobs that nobody has begun are dropped.
- `Places Vec<own Place<T>>`

  Holds a place for each worker that shall be started.
- `Sharing Task<void>`

  Holds the task that hands out the jobs. It ends when this is dropped.

#### `Keeper`

Holds tasks that come and go, such as one for each request to a server. A
task that has ended is let go at once, so the number of those that ever were
makes no difference.

```foundation
struct Keeper
```

Fields:

- `Tasks Sender<Task<void>>`

  Takes the tasks. Whoever starts some gets a clone of it.

##### Methods

###### `Close`

Waits until all clones of `Tasks` are gone and all tasks have ended. When
the keeper is dropped instead, the tasks are told to end.

```foundation
fn Close($self) Task<void>
```

#### `Place`

Where a worker gets its jobs. Give each worker one place.

```foundation
struct Place<T>
```

Fields:

- `Number usize`

  Holds the number of the place, from zero on.

##### Methods

###### `Next`

Tells the crew that the worker is free, and waits for its next job.
Gives nothing when there will be no more, so that the worker can end.

```foundation
fn Next<T>($self) Task<Option<Turn<T>>>
```

###### `NextWithin`

Does the same, but only for some time. A worker can then close what it
holds before it waits again.

```foundation
fn NextWithin<T>($self, patience Duration) Task<Outcome<T>>
```

#### `Turn`

A job, and the place to ask for the next one.

```foundation
struct Turn<T>
```

Fields:

- `Place own Place<T>`

  Holds the place.
- `Job T`

  Holds the job.

### Enums

#### `Outcome`

What came of waiting for a job for some time.

```foundation
enum Outcome<T>
```

Variants:

- `Job(turn Turn<T>)`

  Holds the next job.
- `Nothing(place own Place<T>)`

  Holds the place, for there was no job in this time.
- `Over`

  There will be no more jobs.

### Functions

#### `Keep`

Starts to hold tasks.

```foundation
fn Keep() own Keeper
```

#### `New`

Makes a crew with places for a number of workers. Those that were busy last
get the next job first, so that the others can rest, and close what they
hold.

```foundation
fn New<T transferable>(workers usize) Crew<T>
```
