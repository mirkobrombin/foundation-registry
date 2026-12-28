# Foundation API Reference

## Package `strata.game`

### Types

#### `App`

/ The window, the renderer, the sound and the input of one game.
/
/ STRATA_SHADERS, STRATA_DATA and STRATA_FONTS name the folders with compiled shaders, prepared data and
/ Inter-Medium.ttf with Inter-Bold.ttf. Without them the folders shaders, data and fonts beside the program are used.
/ STRATA_FILM names a folder or a pipe: the game then runs without a window on a fixed clock of 60 frames per second
/ and writes its pictures there.
/ STRATA_SCALE is the highest resolution of the scene as a share of the window and STRATA_BUDGET the milliseconds that
/ the GPU may take for a frame; the resolution follows it, and zero keeps it fixed.
/ STRATA_FULLSCREEN=1 starts on the whole screen and STRATA_SOFTWARE=1 accepts a driver that draws on the processor.

```foundation
struct App
```

Fields:

- `Device Device`
- `Scene Renderer`
- `Canvas Canvas`
- `Sounds Sounds = Sounds {}`
- `Seconds f64 = 0.0`

  / Length of the current frame and time since the start, in seconds.
- `Time f64 = 0.0`
- `Steps i32 = 0`

  / Simulation steps that belong to the current frame.
- `Frame i32 = 0`

##### Methods

###### `Close`

/ Prints what the run did and releases everything.

```foundation
fn Close(&self) void
```

###### `Fill`

/ Fills the screen or returns to the window.

```foundation
fn Fill(&self, on bool) void
```

###### `Filming`

```foundation
fn Filming(self) bool
```

###### `Full`

```foundation
fn Full(self) bool
```

###### `Held`

```foundation
fn Held(self, key Key) bool
```

###### `Next`

/ Waits for the next frame. Returns false when the game should end.

```foundation
fn Next(&self) bool
```

###### `PointerScale`

/ Canvas units for each drawable pixel of the window, across and down.

```foundation
fn PointerScale(self) [2]f64
```

###### `Pressed`

/ Reports a key in the frame in which it goes down.

```foundation
fn Pressed(self, key Key) bool
```

###### `Show`

/ Draws the world and everything put on the canvas, then shows the frame.

```foundation
fn Show(&self, world World, seen Camera) void
```

###### `Wheel`

/ Reads the driver: W A S D or the arrows, Space for the handbrake, or a controller with A for the handbrake.

```foundation
fn Wheel(&self) Inputs
```

#### `Chase`

/ A camera that trails a car and looks slightly ahead of it.

```foundation
struct Chase
```

##### Methods

###### `Cut`

/ Jumps to the car in the next frame.

```foundation
fn Cut(&self) void
```

###### `Follow`

```foundation
fn Follow(&self, world World, ride Ride, seconds f64) Camera
```

###### `Shake`

/ Shakes the picture after a hit.

```foundation
fn Shake(&self, strength f64) void
```

#### `Entry`

/ Progress of one car in a race.

```foundation
struct Entry
```

Fields:

- `Car i32`
- `Gates i32 = 0`
- `Time f64 = 0.0`

  / Time of the last gate in seconds, with penalties.
- `Penalty f64 = 0.0`
- `Done bool = false`

#### `Event`

```foundation
struct Event
```

Fields:

- `Kind Happening`
- `Car i32 = 0`
- `Gate i32 = 0`

#### `Extent`

/ A turned box.

```foundation
struct Extent
```

Fields:

- `Center Vec3`
- `Half Vec3`
- `Yaw f64`

#### `Model`

/ A car model: how it drives and how it looks.

```foundation
struct Model
```

Fields:

- `Build Build`
- `Paint Vec3`
- `Help f64 = 0.45`

  / Share of each bend that the car takes by itself under a driver.

#### `Pilot`

/ An automatic driver. Lane is meters to the left of the center line and Top is m/s.

```foundation
struct Pilot
```

Fields:

- `Lane f64`
- `Top f64 = 55.0`
- `Courage f64 = 0.65`

  / Share of the tire grip used in bends, below 0.85.

#### `Place`

/ Position and heading of an entity.

```foundation
struct Place
```

Fields:

- `Position Vec3`
- `Yaw f64 = 0.0`

#### `Race`

/ A sprint through gates on the road. The clock starts after the countdown.

```foundation
struct Race
```

Fields:

- `Entries Vec<Entry>`
- `Clock f64 = -4.0`

  / Seconds since the start, negative during the countdown.
- `Started bool = false`

##### Methods

###### `Entry`

```foundation
fn Entry(self, car i32) Entry
```

###### `GateZ`

/ Position of a gate along the valley.

```foundation
fn GateZ(self, gate i32) f64
```

###### `Gates`

```foundation
fn Gates(self) i32
```

###### `Join`

```foundation
fn Join(&self, car i32) void
```

###### `Position`

/ Place of a car in the race, from 1.

```foundation
fn Position(self, world World, car i32) i32
```

###### `Running`

/ Whether the cars may move.

```foundation
fn Running(self) bool
```

###### `Start`

/ Begins the countdown.

```foundation
fn Start(&self) void
```

###### `Step`

/ Advances the clock and records the gates that cars have passed. Call it after World.Step.

```foundation
fn Step(&self, &world World, seconds f64) Vec<Event>
```

#### `Sky`

/ Sun, exposure and weather.

```foundation
struct Sky
```

Fields:

- `Height f64 = 0.55`

  / Height of the sun or the moon over the horizon, and its direction, in radians.
- `Turn f64 = 2.4`
- `Light f64 = 20.0`
- `Exposure f64 = 0.0`

  / Highest exposure of the camera, or zero for no limit.
- `Rain f64 = 0.0`
- `Wet f64 = 0.0`

#### `Sounds`

/ Engines, wind, tires, hits and signals, mixed to stereo at 48 kHz.

```foundation
struct Sounds
```

Fields:

- `Volume f64 = 0.8`

##### Methods

###### `Chime`

/ Plays a bell tone.

```foundation
fn Chime(&self, pitch f64, level f64) void
```

###### `Hit`

/ Plays a dull hit.

```foundation
fn Hit(&self, strength f64) void
```

###### `Listen`

/ Hears a world from one car, whose engine sounds closest.

```foundation
fn Listen(&self, world World, car i32) void
```

###### `Mix`

/ Makes the next pair of samples, left in the low half.

```foundation
fn Mix(&self) u32
```

#### `Table`

/ Component values keyed by entity. A game makes its own tables for its own components.

```foundation
struct Table<T>
```

##### Methods

###### `Each`

/ Visits every row with its entity.

```foundation
fn Each<T>(self, visit fn(i32, T) void) void
```

###### `Edit`

```foundation
fn Edit<T>(&self, entity i32, change fn(&T) void) bool
```

###### `Has`

```foundation
fn Has<T>(self, entity i32) bool
```

###### `Len`

```foundation
fn Len<T>(self) i32
```

###### `Owner`

/ Entity of a row. Rows are ordered by entity.

```foundation
fn Owner<T>(self, row i32) i32
```

###### `Remove`

```foundation
fn Remove<T>(&self, entity i32) bool
```

###### `Row`

/ Row of an entity, or -1.

```foundation
fn Row<T>(self, entity i32) i32
```

###### `Set`

/ Adds a value, or replaces the value that the entity has.

```foundation
fn Set<T>(&self, entity i32, $value T) void
```

###### `Visit`

/ Reads the value of an entity. Returns false when it has none.

```foundation
fn Visit<T>(self, entity i32, visit fn(T) void) bool
```

#### `World`

/ Entities, their components and the cars that drive in the valley or on ground of the game's own.

```foundation
struct World
```

Fields:

- `Sky Sky`
- `Hills Vec<Hill>`

  / Changes of the ground in the valley. Sculpt sets them.
- `Relief Relief`

  / The ground itself. Found sets it.

##### Methods

###### `AddCar`

/ Puts a car on the road. Z is the distance along the valley and lane is meters to the left of the center.

```foundation
fn AddCar(&self, model Model, z f64, lane f64) i32
```

###### `AddCarAt`

/ Puts a car anywhere on the ground. The height of the place does not matter.

```foundation
fn AddCarAt(&self, model Model, at Place) i32
```

###### `Attach`

/ Adds a box or a cylinder to an entity.

```foundation
fn Attach(&self, entity i32, solid Solid) void
```

###### `Block`

/ Adds a box that cars cannot enter.

```foundation
fn Block(&self, wall Wall) void
```

###### `Called`

/ Name of an entity, or an empty text.

```foundation
fn Called(self, entity i32) String
```

###### `Drifting`

/ Whether a car is in a drift.

```foundation
fn Drifting(self, car i32) bool
```

###### `Drive`

/ Sets the wheel and the pedals of a car until the next call and dismisses its pilot.

```foundation
fn Drive(&self, car i32, input Inputs) void
```

###### `Entities`

/ Entities in the order in which they were made.

```foundation
fn Entities(self) Vec<i32>
```

###### `Exists`

```foundation
fn Exists(self, entity i32) bool
```

###### `Extent`

/ Box around the solids of an entity, along its own axes.

```foundation
fn Extent(self, entity i32) Extent
```

###### `Fence`

/ Adds a box that cars cannot enter and that goes away with its entity.

```foundation
fn Fence(&self, entity i32, wall Wall) void
```

###### `Find`

/ Finds the first entity with a name, or returns 0.

```foundation
fn Find(self, name String) i32
```

###### `Found`

/ Puts the world on ground of the game's own, made with runtime.NewRelief, instead of the valley. Every car stays where it is
/ and stands on the new ground. There is no road, so use AddCarAt, Stand and Seek instead of AddCar, Reset and Pilot.

```foundation
fn Found(&self, relief Relief) void
```

###### `Ground`

/ Height of the ground.

```foundation
fn Ground(self, x f64, z f64) f64
```

###### `Guide`

/ Controls that an automatic driver would use now.

```foundation
fn Guide(self, car i32, lane f64, top f64, courage f64) Inputs
```

###### `Halt`

/ Stops a car: brakes on, no pilot.

```foundation
fn Halt(&self, car i32) void
```

###### `Headlamps`

```foundation
fn Headlamps(&self, car i32, on bool) void
```

###### `IsCar`

```foundation
fn IsCar(self, entity i32) bool
```

###### `Lane`

/ Distance of a car to the left of the center line.

```foundation
fn Lane(self, car i32) f64
```

###### `Lit`

```foundation
fn Lit(self, car i32) bool
```

###### `Move`

```foundation
fn Move(&self, entity i32, at Place) bool
```

###### `Name`

```foundation
fn Name(&self, entity i32, name String) void
```

###### `Paint`

```foundation
fn Paint(&self, car i32, color Vec3) void
```

###### `Pilot`

/ Hands a car to an automatic driver.

```foundation
fn Pilot(&self, car i32, pilot Pilot) void
```

###### `Place`

```foundation
fn Place(self, entity i32) Place
```

###### `Raised`

/ The same place, raised with the hills.

```foundation
fn Raised(self, at Place) Place
```

###### `Remove`

/ Removes an entity with everything that belongs to it.

```foundation
fn Remove(&self, entity i32) void
```

###### `Reset`

/ Stands a car on the road again.

```foundation
fn Reset(&self, car i32, z f64, lane f64) void
```

###### `Ride`

```foundation
fn Ride(self, car i32) Ride
```

###### `Sculpt`

/ Changes the ground of the valley under everything that drives.

```foundation
fn Sculpt(&self, hills Vec<Hill>) void
```

###### `Seek`

/ Wheel and pedals that take a car to a point, at most as fast as top. Give them to Drive.

```foundation
fn Seek(self, car i32, x f64, z f64, top f64) Inputs
```

###### `Shift`

/ Moves an entity with its walls by a distance.

```foundation
fn Shift(&self, entity i32, by Vec3) void
```

###### `Shine`

/ Adds a lamp to an entity.

```foundation
fn Shine(&self, entity i32, lamp Lamp) void
```

###### `Spawn`

/ Creates an entity at a place.

```foundation
fn Spawn(&self, at Place) i32
```

###### `Stand`

/ Stands a car anywhere on the ground.

```foundation
fn Stand(&self, car i32, at Place) void
```

###### `Step`

/ Advances the simulation by steps of 1/120 second.

```foundation
fn Step(&self, steps i32) void
```

###### `TakeHit`

/ Speed of the hardest hit since the last call, in m/s.

```foundation
fn TakeHit(&self, car i32) f64
```

###### `Throttle`

```foundation
fn Throttle(self, car i32) f64
```

###### `Tint`

/ Gives one color to the glowing solids and the lamps of an entity. Lamps keep their strength.

```foundation
fn Tint(&self, entity i32, color Vec3) void
```

###### `Walls`

/ Walls that belong to the place and to no entity.

```foundation
fn Walls(self) Vec<Wall>
```

### Enums

#### `Happening`

```foundation
enum Happening
```

Variants:

- `Beep`
- `Go`
- `Gate`
- `Miss`
- `Finish`

#### `Key`

```foundation
enum Key
```

Variants:

- `Up`
- `Down`
- `Left`
- `Right`
- `Space`
- `Enter`
- `W`
- `A`
- `S`
- `D`
- `H`
- `L`
- `P`
- `R`
- `T`
- `Tab`
- `F5`
- `F11`
- `Escape`
- `Q`
- `E`

### Functions

#### `Accent`

```foundation
fn Accent() Color
```

#### `AddArch`

/ Builds a lit arch over the road and returns its entity.

```foundation
fn AddArch(&world World, z f64, color Vec3) i32
```

#### `AddStreetLamp`

/ Builds a street lamp beside the road.

```foundation
fn AddStreetLamp(&world World, z f64, lane f64) i32
```

#### `Board`

/ Draws place, gates and time of a car in the upper corners.

```foundation
fn Board(&app App, world World, race Race, car i32) void
```

#### `Clock`

/ Text of a time with hundredths, such as 1:04.25.

```foundation
fn Clock(seconds f64) String
```

#### `Countdown`

/ Draws the countdown and the signal to go.

```foundation
fn Countdown(&app App, race Race) void
```

#### `Day`

```foundation
fn Day() Sky
```

#### `Evening`

```foundation
fn Evening() Sky
```

#### `Folder`

/ Finds a folder of the game: the one that a variable names, else the one beside the program, else the one here.

```foundation
fn Folder(variable String, name String) String
```

#### `Gauge`

/ Draws engine speed, gear and km/h in the lower right corner.

```foundation
fn Gauge(&app App, ride Ride) void
```

#### `Ground`

/ Height of the ground with its hills.

```foundation
fn Ground(hills Vec<Hill>, x f64, z f64) f64
```

#### `LookAt`

/ Looks from a point at another one.

```foundation
fn LookAt(eye Vec3, target Vec3, lens f64) Camera
```

#### `NewRace`

/ A race without gates and drivers.

```foundation
fn NewRace() Race
```

#### `NewTable`

```foundation
fn NewTable<T>() Table<T>
```

#### `NewWorld`

```foundation
fn NewWorld() World
```

#### `Night`

```foundation
fn Night() Sky
```

#### `OnGround`

/ Place on the ground beside or on the road.

```foundation
fn OnGround(z f64, lane f64) Place
```

#### `OnRoad`

/ Place on the road that faces along it.

```foundation
fn OnRoad(z f64, lane f64) Place
```

#### `Open`

/ Opens a game. The title appears on the window.

```foundation
fn Open(title String) Result<App, String>
```

#### `Ordinal`

/ Text of a place, such as 1st.

```foundation
fn Ordinal(value i32) String
```

#### `Setting`

/ Reads a number from the environment.

```foundation
fn Setting(name String, fallback f64) f64
```

#### `Sprint`

/ Builds a sprint with evenly spaced gates. The last gate is the finish.

```foundation
fn Sprint(&world World, first f64, spacing f64, count i32) Race
```

#### `StandArch`

/ Builds a glowing arch at any place.

```foundation
fn StandArch(&world World, at Place, color Vec3) i32
```

#### `StrataGT`

```foundation
fn StrataGT() Model
```

#### `White`

```foundation
fn White() Color
```

#### `Whole`

/ Text of a number without decimals.

```foundation
fn Whole(value f64) String
```
