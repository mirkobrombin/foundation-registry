# Foundation API Reference

## Package `strata.orbit`

### Types

#### `Above`

How high a place is above the ellipsoid WGS 84, in km, and the place on the ground below it. `at` is seen from the centre of the Earth.

```foundation
struct Above
```

Fields:

- `Ground Spot`
- `Height f64`

#### `Arc`

One step: where the bodies were at its start and the polynomials of their accelerations.

```foundation
struct Arc
```

Fields:

- `Time f64`

  Seconds since the start.
- `Size f64`

  Seconds.
- `Terms Numbers`

  For each number of the place: place, speed, acceleration and seven powers.

##### Methods

###### `PlaceAt`

One number of a place at a time inside the step.

```foundation
fn PlaceAt(self, i usize, time f64) f64
```

###### `PullAt`

One number of an acceleration at a time inside the step.

```foundation
fn PullAt(self, i usize, time f64) f64
```

###### `SpeedAt`

One number of a speed at a time inside the step.

```foundation
fn SpeedAt(self, i usize, time f64) f64
```

#### `Cloud`

Orbits as likely as the covariance of solution 220 of JPL has it. The first one is the solution itself.

```foundation
struct Cloud
```

##### Methods

###### `Next`

The next orbit.

```foundation
fn Next(&self) Likely
```

#### `Course`

Paths that were calculated: the steps of the bodies, one after the other, with the polynomials between them.

```foundation
struct Course
```

Fields:

- `Steps usize`

  How many steps there are.

##### Methods

###### `Add`

Adds the last step of some bodies.

```foundation
fn Add(&self, last Arc) void
```

###### `PlaceAt`

Where a body is at a time, in km.

```foundation
fn PlaceAt(self, body usize, time f64) Triple
```

###### `Save`

Writes the steps that cover a span of time for the first bodies of the course. A course that is read from these numbers gives
the same places there, digit for digit. Before that span it gets `before` steps of `size` seconds from places in whole
km, which are good enough for a line in a picture.

```foundation
fn Save(self, from f64, until f64, bodies usize, before usize, size f64, &out Numbers) void
```

###### `SpeedAt`

How fast a body moves at a time, in km/s.

```foundation
fn SpeedAt(self, body usize, time f64) Triple
```

#### `Effects`

Which effects act on a small body. Leaving one out shows how much it matters.

```foundation
struct Effects
```

Fields:

- `Weights [27]f64 = [1.0; 27]`

  How strongly each of the 27 bodies pulls: 1 as measured, 0 not at all.
- `Relativity bool = true`

  The first terms of general relativity after Newton, for the Sun, the planets, the Moon and Pluto.
- `OnlySun bool = false`

  Relativity of the Sun alone, with the Sun at rest.
- `EarthShape bool = true`

  The bulge of the Earth.
- `EarthFiner bool = false`

  The next two terms of the shape of the Earth. JPL leaves them out for Apophis.
- `SunShape bool = true`

  The bulge of the Sun.
- `Outward f64 = 0.0`

  Push away from the Sun at one astronomical unit, in au/day^2.
- `Along f64 = 0.0`

  Push along the path at one astronomical unit, in au/day^2. This is the effect of Yarkovsky: a turning
  body gives off the heat of the day in the evening.

#### `Flight`

The flight of Apophis from a known day on, one step at a time, with what comes out of it.

```foundation
struct Flight
```

Fields:

- `Sky Heavens`

  The Sun, the planets, the Moon and the large asteroids.
- `Body Motion`

  Apophis at the end of what is calculated so far.
- `Way Course`

  The way of Apophis so far.
- `Best Passing`

  The closest approach to the Earth so far.

##### Methods

###### `FromEarth`

Where Apophis is, seen from the centre of the Earth.

```foundation
fn FromEarth(self, time f64) Triple
```

###### `PastEarth`

How fast it moves, seen from the Earth.

```foundation
fn PastEarth(self, time f64) Triple
```

###### `Record`

What the calculation used and what it gave. Two machines that did the same work write the same text.

```foundation
fn Record(self) Record
```

###### `Rows`

Places and speeds seen from the Earth, one row for each `step` seconds.

```foundation
fn Rows(self, from f64, step f64, rows usize) Table
```

###### `Save`

Writes the flight between two times, with rough paths of 696 days before, as long as Mars needs for one turn.

```foundation
fn Save(self, from f64, until f64) Numbers
```

###### `Step`

Calculates one step of the sky or of Apophis, and tells whether there are more until this time.

```foundation
fn Step(&self, until f64) bool
```

#### `Heavens`

The paths of the Sun, the planets, the Moon, Pluto and sixteen asteroids from 1 January 2021 on, or back
from it. They are calculated once, and any number of small bodies can then fly through them.

```foundation
struct Heavens
```

Fields:

- `Paths Course`

  The paths of the 27 bodies.
- `Until f64`

  The last second that is known, counted from 1 January 2021.

##### Methods

###### `Closest`

Finds the closest place to a body in the last step of a small body, when there is one inside of it.

```foundation
fn Closest(self, body Motion, from usize) Option<Passing>
```

###### `ClosestOf`

The same for one of several small bodies.

```foundation
fn ClosestOf(self, body Motion, which usize, from usize) Option<Passing>
```

###### `Extend`

Calculates one more step, which does not go past a time.

```foundation
fn Extend(&self, until f64) void
```

###### `Fly`

Makes one step of a small body.

```foundation
fn Fly(self, &body Motion, effects Effects, until f64) void
```

###### `FlyTogether`

Makes one step of all orbits of a cloud.

```foundation
fn FlyTogether(self, &bodies Motion, orbits [Likely], until f64) void
```

###### `PlaceAt`

Where a body is at a time, in km: 0 is the Sun, 3 the Earth, 4 the Moon.

```foundation
fn PlaceAt(self, body usize, time f64) Triple
```

###### `Save`

Writes what is needed to see the first bodies in a span of time.

```foundation
fn Save(self, from f64, until f64, bodies usize, before usize, size f64, &out Numbers) void
```

###### `SpeedAt`

How fast a body moves at a time, in km/s.

```foundation
fn SpeedAt(self, body usize, time f64) Triple
```

###### `StateAt`

Where all 27 bodies are at a time, for a new start.

```foundation
fn StateAt(self, time f64) Start
```

#### `Laws`

Which effects act between the bodies of the sky.

```foundation
struct Laws
```

Fields:

- `Relativity bool = true`

  The first terms of general relativity after Newton.
- `SunShape bool = true`

  The bulge of the Sun.
- `EarthShape bool = true`

  The bulge of the Earth, which turns the path of the Moon.
- `MoonShape bool = true`

  The shape of the Moon.
- `Tide bool = true`

  The tide that the Moon raises on the Earth.

#### `Likely`

One orbit of Apophis that agrees with the observations: a state for 1 January 2021 and the strength of sunlight on it.

```foundation
struct Likely
```

Fields:

- `State [6]f64`

  Place in km and speed in km/s, from the barycentre.
- `Outward f64`
- `Along f64`

#### `Local`

How an eclipse goes at one place. Times are seconds since 1 January 2021 (TDB).

```foundation
struct Local
```

Fields:

- `First f64`

  The Moon covers the first bit of the Sun and leaves the last one. Both are 0 when it misses the Sun.
- `Last f64`
- `Second f64`

  The Sun is covered whole from Second to Third. Both are 0 where it is not.
- `Third f64`
- `Middle f64`

  The middle, when the centres are closest.
- `Height f64`

  How high the Sun stands then, in degrees.
- `Part f64`

  The part of the width of the Sun that is covered then.

#### `Motion`

Bodies that move under a force, one step after the other.

The method is the one of Everhart (1985) in the form of Rein and Spiegel (2015): inside a step the
acceleration is a polynomial of time through eight places of Gauss and Radau, found by repetition, and
the error of the place falls with the power 15 of the step. The size of a step follows from how fast
the acceleration of each body turns, as in Pham, Rein and Spiegel (2024).

```foundation
struct Motion
```

Fields:

- `Time f64`

  Seconds since the start.
- `Size f64`

  Seconds of the next step. It is negative when time runs back.
- `Place Numbers`

  Three numbers for each body.
- `Speed Numbers`

  Three numbers for each body.
- `Last Arc`

  The last step, for places inside of it.
- `Steps i64`

  How many steps were made.
- `Calls i64`

  How many times the force was asked for.

##### Methods

###### `PlaceAt`

Where the first body is at a time inside the last step.

```foundation
fn PlaceAt(self, time f64) Triple
```

###### `State`

Place and speed of the first body now.

```foundation
fn State(self) [6]f64
```

###### `Step`

Makes one step that does not go past a time. The force writes an acceleration for each number.

```foundation
fn Step(&self, until f64, force fn(f64, Numbers, Numbers, &Numbers) void) void
```

#### `Passing`

The moment when a small body is closest to another one.

```foundation
struct Passing
```

Fields:

- `Time f64`

  Seconds since the start.
- `Distance f64`

  Kilometres between the centres.
- `Speed f64`

  How fast one moves past the other, in km/s.
- `Place Triple`

  The place of the small body, seen from the centre of the other one.
- `Going Triple`

  Its speed, seen from the other one.

#### `Reader`

A list of numbers that is read from the front. Reading past its end gives 0 and leaves Good false.

```foundation
struct Reader
```

Fields:

- `Good bool = true`

##### Methods

###### `Count`

The next number as a count. It cannot be larger than what the list still has.

```foundation
fn Count(&self) usize
```

###### `Ended`

Whether every number was read and none was missing.

```foundation
fn Ended(self) bool
```

###### `Next`

The next number.

```foundation
fn Next(&self) f64
```

#### `Rule`

The numbers of the method.

```foundation
struct Rule
```

#### `Shadow`

The shadow of the Moon on the Earth. `Late` is by how many seconds the turning of the Earth is behind the time (delta T).

```foundation
struct Shadow
```

Fields:

- `Sky Heavens`
- `Late f64`
- `Sun f64 = 959.63`

  Half the width of the Sun in seconds of arc, at one astronomical unit.

##### Methods

###### `At`

The times of an eclipse at a place, looked for within two hours of a time.

```foundation
fn At(self, spot Spot, height f64, near f64) Local
```

###### `Centre`

Where the middle of the shadow falls on the ground at sea level. It is empty while the shadow misses the Earth.

```foundation
fn Centre(self, time f64) Option<Spot>
```

###### `Edges`

The two edges of the band where the Sun is covered whole, to the left and to the right of the middle of the shadow.

```foundation
fn Edges(self, time f64) Option<[2]Spot>
```

###### `Greatest`

When it passes closest, looked for within four hours of a time. NASA calls this the greatest eclipse.

```foundation
fn Greatest(self, near f64) f64
```

###### `Lights`

Where the Sun and the Moon seem to be from the centre of the Earth, in km and in the axes of the stars.

```foundation
fn Lights(self, time f64) [2]Triple
```

###### `Miss`

How far the middle of the shadow passes from the centre of the Earth, in km.

```foundation
fn Miss(self, time f64) f64
```

###### `Part`

The part of the width of the Sun that is covered at a time, from 0 on, and more than 1 when the Moon is larger.

```foundation
fn Part(self, spot Spot, height f64, time f64) f64
```

###### `See`

What somebody sees at a time.

```foundation
fn See(self, spot Spot, height f64, time f64) Sight
```

###### `Width`

How wide the band is where the Sun is covered whole, across the way of the shadow, in km.

```foundation
fn Width(self, time f64) f64
```

#### `Sight`

The Sun and the Moon as somebody at one place sees them.

```foundation
struct Sight
```

Fields:

- `Apart f64`

  The angle between the two centres, in radians.
- `Sun f64`

  Half the width of the Sun, in radians.
- `Moon f64`

  Half the width of the Moon, in radians.
- `Height f64`

  How high the Sun stands, in degrees. The air is left out.
- `Right f64`

  How far the centre of the Moon is to the right of the centre of the Sun and above it, in radians, for somebody who stands upright.
- `Up f64`

#### `Sky`

Where the bodies are at one time.

```foundation
struct Sky
```

Fields:

- `Mass [27]f64 = masses()`
- `Place [27]Triple = [Triple {}; 27]`
- `Speed [11]Triple = [Triple {}; 11]`
- `Pull [11]Triple = [Triple {}; 11]`
- `Depth [11]f64 = [0.0; 11]`

  The sum of mass over distance of the other heavy bodies, at each heavy body.

#### `Spot`

A place on the ground in degrees. North and east are positive.

```foundation
struct Spot
```

Fields:

- `North f64`
- `East f64`

#### `Standing`

How the Earth stands at a moment, as three directions in the axes of the stars.

```foundation
struct Standing
```

Fields:

- `Ahead Triple`

  Toward the place where the equator crosses the meridian of Greenwich.
- `Side Triple`

  Toward 90 degrees east on the equator.
- `Pole Triple`

  Toward the north pole.

#### `Start`

Where the 27 bodies are at one time: place and speed of each, from the barycentre, in km and km/s.

```foundation
struct Start
```

Fields:

- `Time f64`

  Seconds since 1 January 2021.
- `Bodies [162]f64`

  Six numbers for each body.

#### `Triple`

Three numbers of a place, a speed or an acceleration.

```foundation
struct Triple
```

Fields:

- `X f64 = 0.0`
- `Y f64 = 0.0`
- `Z f64 = 0.0`

### Functions

#### `Apophis`

Apophis on 1 January 2021, as solution 220 of JPL has it: place in km and speed in km/s.

```foundation
fn Apophis() [6]f64
```

#### `AsMeasured`

The effects as solution 220 of JPL has them.

```foundation
fn AsMeasured() Effects
```

#### `Begin`

Bodies at a start, whose paths are not calculated yet. With `back` time runs to the past.

```foundation
fn Begin(start Start, laws Laws, exact f64, back bool) Heavens
```

#### `Below`

```foundation
fn Below(standing Standing, at Triple) Above
```

#### `Cross`

Turns the axes of two directions into a third one.

```foundation
fn Cross(a Triple, b Triple) Triple
```

#### `Dot`

The sum of the products of the three numbers.

```foundation
fn Dot(a Triple, b Triple) f64
```

#### `Ground`

A place on the ground, seen from the centre of the Earth, in km and in the axes of the stars. The angles are in
degrees, east and north are positive. The ground is the ellipsoid WGS 84.

```foundation
fn Ground(standing Standing, north f64, east f64, height f64) Triple
```

#### `Length`

How long a vector is.

```foundation
fn Length(a Triple) f64
```

#### `Less`

The way from the second place to the first.

```foundation
fn Less(a Triple, b Triple) Triple
```

#### `NewBody`

A small body at a time in seconds.

```foundation
fn NewBody(time f64, state [6]f64, size f64, exact f64) Motion
```

#### `NewCloud`

Starts a cloud. The same seed gives the same orbits.

```foundation
fn NewCloud(seed f64) Cloud
```

#### `NewCourse`

Paths of some bodies without steps so far. With `back` time runs to the past.

```foundation
fn NewCourse(bodies usize, back bool) Course
```

#### `NewFlight`

Apophis and the sky on 1 January 2021. `exact` is how large the part of a step may be that is not calculated.

```foundation
fn NewFlight(exact f64) Flight
```

#### `NewHeavens`

Calculates the paths from a start to a time in seconds, which can lie before it.

```foundation
fn NewHeavens(start Start, laws Laws, until f64, exact f64) Heavens
```

#### `NewMotion`

Starts bodies at a place and a speed.

```foundation
fn NewMotion(places [f64], speeds [f64], size f64, exact f64) Motion
```

#### `NewReader`

```foundation
fn NewReader($numbers Numbers) Reader
```

#### `ReadCourse`

Reads a course that Save wrote. It is empty when the numbers are something else.

```foundation
fn ReadCourse(&from Reader) Option<Course>
```

#### `ReadFlight`

Reads a flight that Save wrote. Its record is only right in the flight that was calculated.

```foundation
fn ReadFlight($numbers Numbers) Option<Flight>
```

#### `ReadHeavens`

Reads paths that Save wrote. They can be looked at, and there is nothing to extend.

```foundation
fn ReadHeavens(&from Reader) Option<Heavens>
```

#### `SavedText`

Numbers as a file with one of them in each line.

```foundation
fn SavedText($numbers Numbers) String
```

#### `Stand`

How the Earth stands at a time in seconds since 1 January 2021 (TDB). `late` is how many seconds the clock of the
turning Earth, UT1, is behind that time. It can only be measured, so for the future it is a prediction.

The pole moves with the precession IAU 2006 and the largest waves of the nutation IAU 2000B.

```foundation
fn Stand(time f64, late f64) Standing
```

#### `Together`

Several orbits as bodies of one motion, which share their steps.

```foundation
fn Together(orbits [Likely], exact f64) Motion
```

#### `Usual`

The places of JPL for 1 January 2021.

```foundation
fn Usual() Start
```
