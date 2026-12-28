# Foundation API Reference

## Package `strata.actors`

### Types

#### `Actor`

```foundation
struct Actor
```

Fields:

- `Kind usize`
- `Body Walker`
- `Health f64`
- `Mood Mood = Mood.Stand`
- `Habit Mood = Mood.Stand`

  / What it does when nobody is in sight.
- `Home Vec3`
- `Target usize = 0`

  / Whom it follows, hunts or flees from.
- `Clock f64 = 0.0`

  / Seconds in this mood.
- `Tag i32 = 0`

  / The game can hang a number of its own on an actor.

##### Methods

###### `Alive`

```foundation
fn Alive(self) bool
```

#### `Answer`

/ An answer that the player can choose.

```foundation
struct Answer
```

Fields:

- `Words String`

#### `Block`

/ A solid box. Actors walk on its top and cannot enter its sides.

```foundation
struct Block
```

Fields:

- `Center Vec3 = math.Vec3 { X = 0.0 Y = 0.0 Z = 0.0 }`

  / Middle and half extents. Yaw turns it around the vertical axis.
- `Half Vec3 = math.Vec3 { X = 0.0 Y = 0.0 Z = 0.0 }`
- `Yaw f64 = 0.0`
- `Rise f64 = 0.0`

  / Height that the top gains from the back to the front, along the direction of Yaw. Zero is flat.
- `Tag i32 = 0`

  / A number of the game: a door, a floor that burns.
- `Off bool = false`

  / A block that is off lets everything through.

#### `Crew`

/ All actors of a scene, their shots and what they do on their own.

```foundation
struct Crew
```

Fields:

- `Kinds List<Kind>`
- `Actors List<Actor>`
- `Shots List<Shot>`
- `Events List<Event>`

##### Methods

###### `Add`

/ Puts an actor into the scene. The habit is what it does while nothing happens.

```foundation
fn Add(&self, kind usize, at Vec3, habit Mood) usize
```

###### `Alive`

```foundation
fn Alive(self, who usize) bool
```

###### `At`

```foundation
fn At(self, who usize) Vec3
```

###### `Chance`

/ A number from zero to one.

```foundation
fn Chance(&self) f64
```

###### `Fire`

```foundation
fn Fire(&self, shot Shot) void
```

###### `Follow`

/ Lets an actor stay close to another one.

```foundation
fn Follow(&self, who usize, whom usize) void
```

###### `Heal`

/ Gives health back, up to what the kind starts with.

```foundation
fn Heal(&self, who usize, amount f64) void
```

###### `Hunt`

/ Lets an actor hunt another one at once.

```foundation
fn Hunt(&self, who usize, whom usize) void
```

###### `Hurt`

/ Takes health from an actor. It falls when none is left, and hunts who did it if they are enemies.

```foundation
fn Hurt(&self, who usize, whom usize, amount f64) void
```

###### `Lead`

/ Steers an actor whose mood is Led for the next step.

```foundation
fn Lead(&self, who usize, wish Vec3, jump bool) void
```

###### `Learn`

/ Describes a new kind and returns its number.

```foundation
fn Learn(&self, kind Kind) usize
```

###### `Revive`

/ Puts a fallen actor back on its feet at its home.

```foundation
fn Revive(&self, who usize) void
```

###### `Sees`

/ Whether an actor sees another one: near enough, in front of it, and with nothing between.

```foundation
fn Sees(self, level Level, who usize, whom usize) bool
```

###### `Send`

/ Sends an actor to a place. An Arrived event tells when it is there.

```foundation
fn Send(&self, who usize, to Vec3) void
```

###### `Standing`

/ How many of a team still stand.

```foundation
fn Standing(self, team i32) i32
```

###### `Step`

/ Moves everybody and everything that flies. The events of this step replace the ones of the step before.

```foundation
fn Step(&self, level Level, seconds f64) void
```

###### `Swing`

/ Hits every enemy in front of an actor within its reach. Returns how many.

```foundation
fn Swing(&self, level Level, who usize, way Vec3) i32
```

#### `Cubes`

/ A world of cubes, one meter wide each: a byte for every cube, in layers from the bottom up and each layer in rows along X. Zero is air,
/ and the highest bit does not count. The game owns the bytes. Without them the grid is empty.

```foundation
struct Cubes
```

Fields:

- `Cells *const u8`
- `Wide i32 = 0`
- `Tall i32 = 0`
- `Deep i32 = 0`
- `X f64 = 0.0`

  / Place of the first corner.
- `Y f64 = 0.0`
- `Z f64 = 0.0`

##### Methods

###### `Full`

/ Whether a cube fills a cell. Outside there is only air.

```foundation
fn Full(self, x i32, y i32, z i32) bool
```

#### `Event`

```foundation
struct Event
```

Fields:

- `What Happening`
- `Who usize = 0`
- `Whom usize = 0`
- `Amount f64 = 0.0`
- `At Vec3`
- `Tag i32 = 0`
- `Hit bool = false`

  / Whether a shot ended at somebody.

#### `Eye`

/ A camera at the eyes of a walker, or behind it.

```foundation
struct Eye
```

Fields:

- `Yaw f64 = 0.0`
- `Pitch f64 = 0.0`
- `High f64 = 1.55`

  / Height of the eyes over the feet, and meters behind them. Zero looks through the eyes.
- `Behind f64 = 0.0`
- `Side f64 = 0.0`

  / Meters to the right, for a look over the shoulder.

##### Methods

###### `Ahead`

```foundation
fn Ahead(self) Vec3
```

###### `Place`

/ Place of the camera for a walker. Behind, it comes closer when a wall is in the way.

```foundation
fn Place(&self, level Level, walker Walker, seconds f64) Vec3
```

###### `Turn`

/ Turns by angles in radians.

```foundation
fn Turn(&self, yaw f64, pitch f64) void
```

###### `Wish`

/ Direction on the ground for keys: how much to the right and how much ahead.

```foundation
fn Wish(self, side f64, ahead f64) Vec3
```

#### `Facts`

/ Named numbers: what happened, what is in the bag, how far a quest is. A name that was never set is zero.

```foundation
struct Facts
```

##### Methods

###### `Add`

```foundation
fn Add(&self, name String, by f64) void
```

###### `Get`

```foundation
fn Get(self, name String) f64
```

###### `Has`

```foundation
fn Has(self, name String) bool
```

###### `Len`

```foundation
fn Len(self) usize
```

###### `Name`

/ Name of a row, for a list of what is in the bag.

```foundation
fn Name(self, row usize) String
```

###### `Save`

/ Writes everything as text, one name in a line. A game keeps it as its saved state.

```foundation
fn Save(self) String
```

###### `Set`

```foundation
fn Set(&self, name String, value f64) void
```

###### `Take`

/ Takes a number of things away. Returns false, and takes nothing, when there are fewer.

```foundation
fn Take(&self, name String, many f64) bool
```

#### `Gait`

/ How a body moves. Every kind of actor can have its own.

```foundation
struct Gait
```

Fields:

- `Pace f64 = 4.0`

  / Meters per second.
- `Leap f64 = 1.1`

  / Height of a jump, and of a step that needs no jump, in meters.
- `Step f64 = 0.4`
- `Radius f64 = 0.32`
- `Tall f64 = 1.7`
- `Air f64 = 0.3`

  / Share of the steering that is left in the air.
- `Gravity f64 = 19.6`
- `Turn f64 = 12.0`

  / How quickly the body turns towards where it goes.

#### `Ground`

/ Heights of the ground on a square grid, in rows along X. Without points the ground is flat at zero.

```foundation
struct Ground
```

Fields:

- `X f64 = 0.0`

  / Place of the first height and meters between two of them.
- `Z f64 = 0.0`
- `Spacing f64 = 1.0`

##### Methods

###### `Covers`

/ Whether the grid covers a point.

```foundation
fn Covers(self, x f64, z f64) bool
```

###### `Height`

/ Height between the four nearest points of the grid. Outside, the nearest edge goes on.

```foundation
fn Height(self, x f64, z f64) f64
```

###### `Shape`

/ Asks for the height of every point, with the middle of the grid at zero.

```foundation
fn Shape(&self, columns i32, rows i32, spacing f64, height fn(f64, f64) f64) void
```

#### `Hit`

/ What a ray meets first.

```foundation
struct Hit
```

Fields:

- `Far f64`
- `At Vec3`
- `Normal Vec3`
- `Met bool = false`

  / Whether it met anything, and whether that is a block. Otherwise it is the ground.
- `Solid bool = false`
- `Block usize = 0`

#### `Kind`

/ What an actor is like. Several actors can share one.

```foundation
struct Kind
```

Fields:

- `Team i32 = 0`

  / Actors of one team do not attack each other. Team 0 attacks nobody and nobody attacks it.
- `Health f64 = 100.0`
- `Gait Gait = Gait {}`
- `Stroll f64 = 1.2`

  / Pace while it wanders.
- `Sight f64 = 14.0`

  / How far it sees, and the half angle of its view in radians. Closer than Near it notices everybody.
- `View f64 = 1.1`
- `Near f64 = 2.0`
- `Reach f64 = 1.3`

  / How far it hits, how much that hurts, and how long it swings and rests, in seconds.
- `Harm f64 = 10.0`
- `Swing f64 = 0.4`
- `Rest f64 = 0.8`
- `Fear f64 = 0.0`

  / Below this share of its health it runs away.
- `Patience f64 = 6.0`

  / Seconds until it gives up on somebody out of sight.
- `Range f64 = 5.0`

  / Meters around its home where it wanders.

#### `Level`

/ The solid part of a scene: the ground and the blocks. It knows nothing of how they look.

```foundation
struct Level
```

Fields:

- `Ground Ground`
- `Cubes Cubes`

  / See Cubes. A level can have blocks and cubes at the same time.

##### Methods

###### `Add`

/ Adds a block and returns its number.

```foundation
fn Add(&self, block Block) usize
```

###### `Block`

```foundation
fn Block(self, block usize) Block
```

###### `Ceiling`

/ Lowest thing over a head, or `far` above it when nothing is there.

```foundation
fn Ceiling(self, at Vec3, radius f64, far f64) f64
```

###### `Change`

/ Moves or changes a block, such as a door or a lift.

```foundation
fn Change(&self, id usize, block Block) void
```

###### `Clear`

/ Takes all blocks away and keeps the ground.

```foundation
fn Clear(&self) void
```

###### `Floor`

/ Highest place to stand under a point, or up to a step above it. The ground counts everywhere.

```foundation
fn Floor(self, at Vec3, step f64) f64
```

###### `Len`

```foundation
fn Len(self) usize
```

###### `Push`

/ Moves a standing cylinder out of the sides of the blocks. What is lower than a step does not stop it.

```foundation
fn Push(self, at Vec3, radius f64, tall f64, step f64) Vec3
```

###### `Ray`

/ Follows a ray of unit length `way` until something stops it.

```foundation
fn Ray(self, from Vec3, way Vec3, far f64) Hit
```

###### `Sees`

/ Whether nothing stands between two points.

```foundation
fn Sees(self, from Vec3, to Vec3) bool
```

###### `Standing`

/ Like Floor for a round foot, with the block that carries it.

```foundation
fn Standing(self, at Vec3, radius f64, step f64) Hit
```

###### `Switch`

/ Lets everything through a block, or makes it solid again.

```foundation
fn Switch(&self, id usize, on bool) void
```

#### `List`

/ Values in order that grow as needed, on the desktop and in a browser. It is read as `list[i]` and walked with `for`.

```foundation
struct List<T>
```

##### Methods

###### `Clear`

```foundation
fn Clear<T>(&self) void
```

###### `Len`

```foundation
fn Len<T>(self) usize
```

###### `Pop`

/ Takes the last value away.

```foundation
fn Pop<T>(&self) Option<T>
```

###### `Push`

```foundation
fn Push<T>(&self, $value T) void
```

###### `Remove`

/ Takes a value away and puts the last one in its place.

```foundation
fn Remove<T>(&self, index usize) void
```

#### `Reader`

/ Reads a text line by line.

```foundation
struct Reader
```

Fields:

- `Line i32 = 0`

##### Methods

###### `Done`

```foundation
fn Done(self) bool
```

###### `Next`

```foundation
fn Next(&self) String
```

#### `Shot`

/ Something that flies: an arrow, a spell, a snowball.

```foundation
struct Shot
```

Fields:

- `Owner usize`
- `At Vec3`
- `Speed Vec3`
- `Fall f64 = 0.0`

  / Meters per second that it gains downwards each second.
- `Radius f64 = 0.1`
- `Harm f64 = 10.0`
- `Life f64 = 4.0`

  / Seconds until it is gone.
- `Tag i32 = 0`

  / A number of the game: which spell it is.

#### `Talk`

/ A conversation with pages and answers, written as text:
/
/     strata.talk/1
/     page start
/     if lantern > thanks
/     say Ava: It is dark in there.
/     ask Can I take your lantern? > lend
/     ask Goodbye. > end
/     page lend
/     say Ava: Bring it back.
/     add lantern 1
/     page thanks
/     say Ava: You still have it. Good.
/
/ `if` goes to a page when a fact is above zero, `ifnot` when it is not. `set` and `add` change a fact, `go` leads on to
/ another page. A page without answers ends the talk, and so does the page `end`.

```foundation
struct Talk
```

Fields:

- `Open bool = false`
- `Speaker String = ""`

  / Who speaks and what, while the talk is open.
- `Words String = ""`
- `Answers List<Answer>`

##### Methods

###### `Choose`

```foundation
fn Choose(&self, answer usize, &facts Facts) void
```

###### `Close`

```foundation
fn Close(&self) void
```

###### `Next`

/ Goes on to the next line. With answers on the screen it waits for Choose.

```foundation
fn Next(&self, &facts Facts) void
```

###### `Start`

/ Begins at a page. Facts decide which way it goes and remember what happened.

```foundation
fn Start(&self, page String, &facts Facts) bool
```

#### `Walker`

/ A body that walks, climbs steps, jumps and falls.

```foundation
struct Walker
```

Fields:

- `At Vec3`

  / The feet.
- `Speed Vec3 = math.Vec3 { X = 0.0 Y = 0.0 Z = 0.0 }`
- `Yaw f64 = 0.0`

  / Direction of the body. Zero looks along Z.
- `Grounded bool = false`
- `Landed f64 = 0.0`

  / Speed of the last landing, zero while nothing landed in this step.
- `Walked f64 = 0.0`

  / Meters walked, for the steps of an animation or a sound.
- `Block usize = 0`

  / The block under the feet. OnBlock is false in the air and on the ground.
- `OnBlock bool = false`

##### Methods

###### `Jump`

/ Asks for a jump. It counts a little before the landing and a little after an edge.

```foundation
fn Jump(&self) void
```

###### `Move`

/ Moves for a time. The wish is a direction on the ground, up to length one.

```foundation
fn Move(&self, level Level, gait Gait, wish Vec3, seconds f64) void
```

###### `Throw`

/ Throws the body, as a hit or a spring does.

```foundation
fn Throw(&self, by Vec3) void
```

### Enums

#### `Happening`

```foundation
enum Happening
```

Variants:

- `Saw`

  / Who saw Whom and now hunts it.
- `Lost`
- `Swing`

  / Who began to hit Whom.
- `Hurt`

  / Who hurt Whom by Amount.
- `Fell`

  / Who made Whom fall.
- `Arrived`

  / Who came where Send told it to go.
- `Burst`

  / A shot of Who ended at a wall or at Whom. Hit says which.

#### `Mood`

/ What an actor is doing.

```foundation
enum Mood
```

Variants:

- `Led`

  / The game moves it with Lead. A player is like this.
- `Stand`
- `Wander`

  / Walks around near its home.
- `Go`

  / Goes to a place and stands there.
- `Follow`
- `Chase`
- `Flee`
- `Strike`

  / Is hitting its target.
- `Fallen`

### Functions

#### `Clear`

/ Whether a body can walk straight from one place to another.

```foundation
fn Clear(level Level, gait Gait, from Vec3, to Vec3) bool
```

#### `NewCrew`

```foundation
fn NewCrew() Crew
```

#### `NewFacts`

```foundation
fn NewFacts() Facts
```

#### `NewLevel`

```foundation
fn NewLevel() Level
```

#### `NewList`

```foundation
fn NewList<T>() List<T>
```

#### `NewReader`

```foundation
fn NewReader(source String) Reader
```

#### `NoCubes`

```foundation
fn NoCubes() Cubes
```

#### `ReadFacts`

/ Reads what Save wrote, or says which line is wrong.

```foundation
fn ReadFacts(source String) Result<Facts, String>
```

#### `ReadTalk`

/ Reads a talk, or says which line is wrong. Pages that are missing count as mistakes.

```foundation
fn ReadTalk(source String) Result<Talk, String>
```

#### `Route`

/ Finds the corners of a way around walls and up stairs, the goal included. The list is empty when there is no way within
/ `limit` places of half a meter.

```foundation
fn Route(level Level, gait Gait, from Vec3, to Vec3, limit usize) List<Vec3>
```
