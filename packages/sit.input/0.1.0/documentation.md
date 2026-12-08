# Foundation API Reference

## Package `sit.input`

### Types

#### `KineticScrolling`

The motion of a kinetic scroll along one axis, laid out as the state of
SitKineticScrolling.

```foundation
struct KineticScrolling
```

Fields:

- `Phase i32`

  Zero while decelerating, one while overshooting, two once finished.
- `Lower f64`

  The lowest position the content rests at.
- `Upper f64`

  The highest position the content rests at.
- `OvershootWidth f64`

  How far the content may travel past either edge.
- `DecelFriction f64`

  The friction slowing the content inside the edges.
- `OvershootFriction f64`

  The spring friction pulling the content back past an edge.
- `First f64`

  The first constant of the current motion.
- `Second f64`

  The second constant of the current motion.
- `Equilibrium f64`

  The edge an overshoot settles on.
- `Start i64`

  The frame time, in microseconds, the current motion started at.
- `Position f64`

  The position at the last tick.
- `Velocity f64`

  The velocity at the last tick, in units per second.

#### `SwipeEvent`

One pointer position a swipe recorded, laid out as the EventData of
SitGestureSwipe.

```foundation
struct SwipeEvent
```

Fields:

- `Time u32`

  The event time in milliseconds, wrapping like the server clock.
- `X i32`

  The horizontal position.
- `Y i32`

  The vertical position.

### Functions

#### `KineticBegin`

Starts a scroll at `position` moving at `velocity` within the bounds,
bouncing back first when it starts past an edge.

SAFETY: scroll points to one live value.

```foundation
extern c fn KineticBegin(scroll *KineticScrolling, time i64, position f64, velocity f64) void
```

#### `KineticResize`

Moves the bounds to `lower` and `upper`. Returns the SitKineticScrolling
change flags: one when the content rested on the old lower edge, two
when it rested on the old upper edge, four while overshooting.

SAFETY: scroll points to one live value.

```foundation
extern c fn KineticResize(scroll *KineticScrolling, lower f64, upper f64) u32
```

#### `KineticStop`

Stops a decelerating scroll on the nearest whole position.

SAFETY: scroll points to one live value.

```foundation
extern c fn KineticStop(scroll *KineticScrolling) void
```

#### `KineticTick`

Advances the scroll to the frame at `time`. Writes the position and the
velocity, and returns zero once the content has come to rest.

SAFETY: scroll, position and velocity point to live values.

```foundation
extern c fn KineticTick(scroll *KineticScrolling, time i64, position *f64, velocity *f64) u8
```

#### `SwipeBacklog`

Counts the oldest of `count` recorded events a swipe drops at `time`,
keeping the events of the last 150 milliseconds and the one before them.

SAFETY: events points to count live values.

```foundation
extern c fn SwipeBacklog(events *SwipeEvent, count u32, time u32) u32
```

#### `SwipeVelocity`

Writes the velocity, in pixels per second, between the first and the
last of `count` recorded events, or zero when they share a time.

SAFETY: events points to count live values, the velocities to two.

```foundation
extern c fn SwipeVelocity(events *SwipeEvent, count u32, horizontal *f64, vertical *f64) void
```
