# Foundation API Reference

## Package `strata.runtime`

### Types

#### `ActionMap`

```foundation
struct ActionMap
```

##### Methods

###### `Resolve`

```foundation
fn Resolve(self, held u32, pressed u32) i32
```

#### `Affine`

```foundation
struct Affine
```

##### Methods

###### `Compose`

```foundation
fn Compose(self, child Affine) Affine
```

###### `Direction`

```foundation
fn Direction(self, v Vec3) Vec3
```

###### `Inverse`

```foundation
fn Inverse(self) Option<Affine>
```

###### `Point`

```foundation
fn Point(self, v Vec3) Vec3
```

#### `Arena`

```foundation
struct Arena
```

##### Methods

###### `Cells`

```foundation
fn Cells(self) [12]i32
```

###### `Finished`

```foundation
fn Finished(self) bool
```

###### `Snapshot`

```foundation
fn Snapshot(self) String
```

###### `Step`

```foundation
fn Step(&self, blue i32, orange i32) void
```

#### `ArenaPeer`

```foundation
struct ArenaPeer
```

Fields:

- `Waiting bool`

##### Methods

###### `Blue`

```foundation
fn Blue(self) bool
```

###### `Predicted`

```foundation
fn Predicted(self, keys i32) Arena
```

###### `Pump`

```foundation
fn Pump(&self, keys i32, wait u64) bool
```

###### `State`

```foundation
fn State(self) Arena
```

#### `Ball`

```foundation
struct Ball
```

#### `Batch`

```foundation
struct Batch
```

##### Methods

###### `Add`

```foundation
fn Add(&self, dependencies u32) u32
```

###### `Done`

```foundation
fn Done(self) bool
```

###### `Finish`

```foundation
fn Finish(&self, bit u32, success bool) bool
```

###### `Ready`

```foundation
fn Ready(self) u32
```

###### `Start`

```foundation
fn Start(&self, bit u32) bool
```

#### `Binding`

```foundation
struct Binding
```

#### `Body`

```foundation
struct Body
```

#### `Bounds`

```foundation
struct Bounds
```

##### Methods

###### `Merge`

```foundation
fn Merge(self, other Bounds) Bounds
```

###### `Transformed`

```foundation
fn Transformed(self, matrix Affine) Bounds
```

#### `Build`

/ What makes one car model faster or steadier than another. Forces are per kilogram.

```foundation
struct Build
```

Fields:

- `Pull f64 = 5.5`

  / Strongest acceleration of the engine in m/s2.
- `Power f64 = 1000000.0`

  / Engine power in W/kg, which limits the pull at speed.
- `Drag f64 = 0.006`
- `Brake f64 = 10.0`
- `Grip f64 = 0.86`

  / Friction of the tires on a dry road.
- `Downforce f64 = 0.0`

  / Extra grip for each (m/s)2.
- `Arcade bool = false`

  / The wheel sets how sharply the car turns, and drifts are held for the driver.

#### `Capsule`

```foundation
struct Capsule
```

#### `Car`

/ A car on the alpine road. Each Step advances 1/120 second.

```foundation
struct Car
```

Fields:

- `Build Build`
- `Help f64 = 0.0`

  / Share of each bend that an arcade car takes by itself, from 0 to 1.

##### Methods

###### `Found`

/ Puts the car on ground of a game's own. Stand it somewhere afterwards.

```foundation
fn Found(&self, relief Relief) void
```

###### `Lane`

/ Distance to the left of the center line. Ground of a game's own has no road, so there it is zero.

```foundation
fn Lane(self) f64
```

###### `Place`

/ Stands the car on the road. Lane is the distance to the left of the center line.

```foundation
fn Place(&self, z f64, lane f64) void
```

###### `Pursue`

/ Chooses wheel and pedals that follow a lane, brake before bends and stay below a speed.
/ Courage is the share of the tire grip that the driver uses in bends.

```foundation
fn Pursue(self, lane f64, top f64, courage f64) Inputs
```

###### `Ride`

```foundation
fn Ride(self) Ride
```

###### `Sculpt`

/ Puts hills under the car. A standing car rises or falls with them.

```foundation
fn Sculpt(&self, hills Vec<Hill>) void
```

###### `Seek`

/ Chooses wheel and pedals that take the car to a point, slower where it has to turn.

```foundation
fn Seek(self, x f64, z f64, top f64) Inputs
```

###### `Sliding`

/ Whether the car is drifting.

```foundation
fn Sliding(self) bool
```

###### `Stand`

/ Stands the car anywhere on the ground.

```foundation
fn Stand(&self, x f64, z f64, yaw f64) void
```

###### `Step`

```foundation
fn Step(&self, input Inputs, wet f64) bool
```

###### `Strike`

/ Pushes the car out of a wall and lets it slide along. Returns the speed of the hit.

```foundation
fn Strike(&self, wall Wall) f64
```

#### `Composition`

```foundation
struct Composition
```

##### Methods

###### `Asset`

```foundation
fn Asset(self, index usize) String
```

###### `Camera`

```foundation
fn Camera(self) [8]f64
```

###### `Count`

```foundation
fn Count(self) usize
```

###### `Finish`

```foundation
fn Finish(self, index usize) u32
```

###### `Id`

```foundation
fn Id(self, index usize) u32
```

###### `Move`

```foundation
fn Move(&self, id u64, x f64, y f64, z f64) bool
```

###### `Save`

```foundation
fn Save(self, path String) bool
```

###### `SetBounds`

```foundation
fn SetBounds(&self, index usize, low [3]f64, high [3]f64) bool
```

###### `SetFinish`

```foundation
fn SetFinish(&self, id u64, value String) bool
```

###### `Tree`

```foundation
fn Tree(self) Result<[63]InstanceNode, DocumentError>
```

#### `Controls`

```foundation
struct Controls
```

#### `Cue`

```foundation
struct Cue
```

#### `Cursor`

```foundation
struct Cursor
```

#### `DriveMixer`

```foundation
struct DriveMixer
```

##### Methods

###### `Control`

```foundation
fn Control(&self, speed f64, x f64, z f64, yaw f64, obstacle u64, gates i32) void
```

###### `Mix`

```foundation
fn Mix(&self) [2]i32
```

###### `Update`

```foundation
fn Update(&self, game DrivingSession, gates i32) void
```

#### `DrivingSession`

```foundation
struct DrivingSession
```

##### Methods

###### `Advance`

```foundation
fn Advance(&self, throttle f64, brake f64, steering f64, assist bool) bool
```

###### `FreeDrive`

```foundation
fn FreeDrive(&self, throttle f64, brake f64, steering f64, assist bool) bool
```

###### `Obstacle`

```foundation
fn Obstacle(self) u64
```

###### `Pose`

```foundation
fn Pose(self) [6]f64
```

###### `Race`

```foundation
fn Race(&self, &rally Rally, throttle f64, brake f64, steering f64, assist bool) bool
```

###### `RearContacts`

```foundation
fn RearContacts(self) i32
```

###### `Recover`

```foundation
fn Recover(&self, &rally Rally) void
```

###### `Speed`

```foundation
fn Speed(self) f64
```

###### `Steering`

/ Steering angle of the front wheels in the last step, in radians.

```foundation
fn Steering(self) f64
```

###### `WeatherState`

```foundation
fn WeatherState(self) Weather
```

#### `Entity`

```foundation
struct Entity
```

#### `Exposure`

```foundation
struct Exposure
```

##### Methods

###### `Parameters`

```foundation
fn Parameters(self) [6]f64
```

###### `Through`

```foundation
fn Through(self, child Sequence) Option<Exposure>
```

#### `Fabric`

```foundation
struct Fabric
```

#### `FrameGraph`

```foundation
struct FrameGraph
```

##### Methods

###### `Compile`

```foundation
fn Compile(&self, budget u32) bool
```

###### `Offset`

```foundation
fn Offset(self, index usize) u32
```

###### `Pass`

```foundation
fn Pass(&self, inputs u32, words u32) u32
```

###### `Words`

```foundation
fn Words(self) u32
```

#### `Hill`

/ An oval that raises the ground of the valley, or digs into it when Rise is negative. Wide and Deep are half extents.

```foundation
struct Hill
```

Implements: `Cloner<Hill>`.

Fields:

- `X f64`
- `Z f64`
- `Wide f64`
- `Deep f64`
- `Yaw f64 = 0.0`
- `Rise f64`
- `Edge f64 = 0.6`

  / Share of the oval that slopes, from a sharp edge near 0 to a round hill at 1.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Hill
```

###### `Lift`

/ Change of the ground at a point. height.comp computes the same.

```foundation
fn Lift(self, x f64, z f64) f64
```

#### `Inputs`

/ What a driver does with the wheel, the pedals and the handbrake. Steer is positive to the left.

```foundation
struct Inputs
```

Fields:

- `Throttle f64 = 0.0`
- `Brake f64 = 0.0`
- `Steer f64 = 0.0`
- `Handbrake f64 = 0.0`

#### `InstanceNode`

```foundation
struct InstanceNode
```

##### Methods

###### `Packed`

```foundation
fn Packed(self) [20]f64
```

###### `Source`

```foundation
fn Source(self) usize
```

#### `JointKey`

```foundation
struct JointKey
```

#### `Keys`

/ Turns two keys into a smooth wheel. It turns in softly, returns faster and changes sides fastest.

```foundation
struct Keys
```

##### Methods

###### `Turn`

```foundation
fn Turn(&self, left bool, right bool, seconds f64) f64
```

#### `Limb`

```foundation
struct Limb
```

#### `LocalSocket`

```foundation
struct LocalSocket
```

#### `MeshRange`

```foundation
struct MeshRange
```

##### Methods

###### `Length`

```foundation
fn Length(self) u32
```

###### `Offset`

```foundation
fn Offset(self) u32
```

###### `Owner`

```foundation
fn Owner(self) usize
```

#### `Motion`

```foundation
struct Motion
```

#### `Node`

```foundation
struct Node
```

#### `Packet`

```foundation
struct Packet
```

#### `Pad`

```foundation
struct Pad
```

Fields:

- `Held i32`
- `Pressed i32`
- `X i32`
- `Y i32`
- `LeftTrigger i32`
- `RightTrigger i32`

##### Methods

###### `Drive`

```foundation
fn Drive(self, keys i32) [3]f64
```

###### `Keys`

```foundation
fn Keys(self, keyboard i32, driving bool) i32
```

#### `PageJobs`

```foundation
struct PageJobs
```

##### Methods

###### `Request`

```foundation
fn Request(&self, row i32, first i32) bool
```

###### `Submitted`

```foundation
fn Submitted(&self, row i32, column i32, success bool) bool
```

###### `Take`

```foundation
fn Take(&self, row i32, column i32) Result<own Bytes, TileError>
```

#### `Part`

```foundation
struct Part
```

#### `Placed`

```foundation
struct Placed
```

#### `Platform`

```foundation
struct Platform
```

Fields:

- `Won bool`

##### Methods

###### `State`

```foundation
fn State(self) [10]i32
```

###### `Step`

```foundation
fn Step(&self, keys i32) void
```

###### `Tile`

```foundation
fn Tile(self, x i32, y i32) i32
```

#### `Pose`

```foundation
struct Pose
```

#### `Rally`

```foundation
struct Rally
```

##### Methods

###### `Gates`

```foundation
fn Gates(self) i32
```

###### `Running`

```foundation
fn Running(self) bool
```

###### `Save`

```foundation
fn Save(self, path String) bool
```

###### `State`

```foundation
fn State(self) i32
```

###### `Step`

```foundation
fn Step(&self, before Vec3, after Vec3) void
```

###### `Target`

```foundation
fn Target(self) [3]f64
```

###### `Ticks`

```foundation
fn Ticks(self) i32
```

###### `Timer`

```foundation
fn Timer(self) i32
```

#### `Region`

```foundation
struct Region
```

##### Methods

###### `Floor`

```foundation
fn Floor(self, x i32, z i32) bool
```

###### `Next`

```foundation
fn Next(self, x i32, z i32) i32
```

###### `Seek`

```foundation
fn Seek(&self, x i32, z i32) bool
```

###### `SetFloor`

```foundation
fn SetFloor(&self, x i32, z i32, open bool) bool
```

###### `Steps`

```foundation
fn Steps(self, x i32, z i32) i32
```

#### `Relief`

/ Ground of a game's own, as heights on a square grid. Outside of the grid the heights of its edge go on.
/ Without heights the game has the valley with its road and its river.

```foundation
struct Relief
```

Fields:

- `Side i32 = 0`

  / Heights along each side, or zero for the valley.
- `Spacing f64 = 1.0`

  / Meters between two heights.
- `X f64 = 0.0`

  / Place of the first height.
- `Z f64 = 0.0`
- `Water f64 = -100000.0`

  / Level of the water. Lower than all of the ground there is none.
- `Woods f64 = 1.0`

  / Share of the trees that grow by themselves, from none at 0 to thick woods at 1. Cars drive through them.
- `Low f64 = 0.0`
- `High f64 = 0.0`

##### Methods

###### `Copy`

```foundation
fn Copy(self) Relief
```

###### `Each`

/ Heights row after row.

```foundation
fn Each(self, visit fn(f64) void) void
```

###### `Height`

/ Height of the ground at a point. height.comp computes the same.

```foundation
fn Height(self, x f64, z f64) f64
```

###### `Own`

/ Whether the game has ground of its own.

```foundation
fn Own(self) bool
```

###### `Same`

```foundation
fn Same(self, other Relief) bool
```

###### `Sample`

/ Height of a column and a row of the grid.

```foundation
fn Sample(self, column i32, row i32) f64
```

#### `Ride`

/ Position and motion of a car for drawing, sound and rules. Lengths are meters and angles radians.

```foundation
struct Ride
```

Fields:

- `X f64`
- `Y f64`
- `Z f64`
- `Yaw f64`
- `Pitch f64`
- `Roll f64`
- `Speed f64`

  / Forward speed in m/s, negative in reverse.
- `Drift f64`

  / Sideways speed in m/s.
- `Steer f64`
- `Spin f64`

  / Turn of the wheels.
- `Gear i32`
- `Revs f64`

  / Engine speed from 0 at idle to 1 at the limit.
- `Obstacle u64`

#### `Rod`

```foundation
struct Rod
```

#### `Rotation`

```foundation
struct Rotation
```

#### `Scene`

```foundation
struct Scene
```

#### `SceneMotion`

```foundation
struct SceneMotion
```

##### Methods

###### `Length`

```foundation
fn Length(self) i32
```

#### `ScenePlan`

```foundation
struct ScenePlan
```

##### Methods

###### `Hash`

```foundation
fn Hash(self, i usize) String
```

###### `Range`

```foundation
fn Range(self, i usize) MeshRange
```

###### `Words`

```foundation
fn Words(self) u32
```

#### `Seat`

```foundation
struct Seat
```

#### `Sequence`

```foundation
struct Sequence
```

##### Methods

###### `At`

```foundation
fn At(self, frame f64) Option<Exposure>
```

###### `Events`

```foundation
fn Events(self, previous i32, current i32) u32
```

###### `Length`

```foundation
fn Length(self) i32
```

#### `Skater`

```foundation
struct Skater
```

#### `Slot`

```foundation
struct Slot
```

#### `Spatial`

```foundation
struct Spatial
```

#### `Sphere`

```foundation
struct Sphere
```

#### `StudioDocument`

```foundation
struct StudioDocument
```

##### Methods

###### `Save`

```foundation
fn Save(self, path String) bool
```

#### `Support`

```foundation
struct Support
```

#### `SurfaceGrid`

```foundation
struct SurfaceGrid
```

#### `SweepHit`

```foundation
struct SweepHit
```

#### `Terrain`

```foundation
struct Terrain
```

##### Methods

###### `Elevation`

```foundation
fn Elevation(self, x f64, z f64) f64
```

###### `Surface`

```foundation
fn Surface(self, x f64, z f64) f64
```

###### `Vertex`

```foundation
fn Vertex(self, x f64, z f64) f64
```

#### `ThreadPoint`

```foundation
struct ThreadPoint
```

#### `Tile`

```foundation
struct Tile
```

##### Methods

###### `Read`

```foundation
fn Read(self, i u64) Result<f64, TileError>
```

###### `Surface`

```foundation
fn Surface(self, x f64, z f64) Result<f64, TileError>
```

#### `TileCache`

```foundation
struct TileCache
```

##### Methods

###### `Height`

```foundation
fn Height(&self, x f64, z f64) Result<f64, TileError>
```

#### `Tower`

```foundation
struct Tower
```

##### Methods

###### `Advance`

```foundation
fn Advance(&self) bool
```

###### `Bounds`

```foundation
fn Bounds(self, i usize) [4]f64
```

#### `Vault`

```foundation
struct Vault
```

Fields:

- `Ending i32`
- `Won bool`

##### Methods

###### `Row`

```foundation
fn Row(self, row usize) i32
```

###### `Save`

```foundation
fn Save(self, path String) bool
```

###### `Stage`

```foundation
fn Stage(self) i32
```

###### `State`

```foundation
fn State(self) [12]i32
```

###### `Step`

```foundation
fn Step(&self, keys i32) void
```

#### `VaultMixer`

```foundation
struct VaultMixer
```

##### Methods

###### `Control`

```foundation
fn Control(&self, state VaultSound) void
```

###### `Gains`

```foundation
fn Gains(&self, music f64, effects f64) bool
```

###### `Mix`

```foundation
fn Mix(&self) [2]i32
```

#### `VaultSound`

```foundation
struct VaultSound
```

Fields:

- `X f64`
- `Z f64`
- `Frequency f64`
- `Stride f64`
- `Flags u64`
- `Stage i32`

#### `Vec3`

```foundation
struct Vec3
```

#### `Vehicle`

```foundation
struct Vehicle
```

#### `Walker`

```foundation
struct Walker
```

#### `Wall`

/ A standing box that cars cannot enter. Lengths are half extents along x and z before the turn.

```foundation
struct Wall
```

Fields:

- `X f64`
- `Z f64`
- `Wide f64`
- `Deep f64`
- `Yaw f64 = 0.0`

#### `Weather`

```foundation
struct Weather
```

##### Methods

###### `Uniforms`

```foundation
fn Uniforms(self) [6]f64
```

#### `World`

```foundation
struct World
```

##### Methods

###### `Alive`

```foundation
fn Alive(self, slots [Slot], entity Entity) bool
```

###### `Height`

```foundation
fn Height(self, slots [Slot], entity Entity, fraction f64) Result<f64, WorldError>
```

###### `Remove`

```foundation
fn Remove(self, &slots [Slot], entity Entity) bool
```

###### `Spawn`

```foundation
fn Spawn(self, &slots [Slot], body Body) Result<Entity, WorldError>
```

###### `Tick`

```foundation
fn Tick(&self, &slots [Slot], single bool) void
```

### Enums

#### `DocumentError`

```foundation
enum DocumentError
```

Variants:

- `Read`
- `Invalid`

#### `HierarchyError`

```foundation
enum HierarchyError
```

Variants:

- `Capacity`
- `InvalidId`
- `Duplicate`
- `ParentOrder`

#### `TileError`

```foundation
enum TileError
```

Variants:

- `Storage`
- `Coordinate`

#### `WorldError`

```foundation
enum WorldError
```

Variants:

- `InvalidBody`
- `Full`
- `Stale`

### Functions

#### `ArenaFrame`

```foundation
fn ArenaFrame(source String) Result<Arena, DocumentError>
```

#### `Collide`

/ Separates two cars that touch and exchanges their momentum. Returns the speed of the hit.

```foundation
fn Collide(&a Car, &b Car) f64
```

#### `DefaultActions`

```foundation
fn DefaultActions() ActionMap
```

#### `GroundHeight`

/ Height of the ground with its hills.

```foundation
fn GroundHeight(relief Relief, hills Vec<Hill>, x f64, z f64) f64
```

#### `HearVault`

```foundation
fn HearVault(game Vault) VaultSound
```

#### `HillLimit`

```foundation
fn HillLimit() i32
```

#### `InstanceFrame`

```foundation
fn InstanceFrame(low [3]f64, high [3]f64, phase f64) Result<[7]InstanceNode, i32>
```

#### `JoinMatch`

```foundation
fn JoinMatch(path String) Result<own ArenaPeer, DocumentError>
```

#### `Lift`

/ Change of the ground that all hills make together at a point.

```foundation
fn Lift(hills Vec<Hill>, x f64, z f64) f64
```

#### `LoadActions`

```foundation
fn LoadActions(path String) Result<ActionMap, DocumentError>
```

#### `LoadComposition`

```foundation
fn LoadComposition(path String) Result<Composition, DocumentError>
```

#### `LoadLevel`

```foundation
fn LoadLevel(path String) Result<Platform, DocumentError>
```

#### `LoadMotion`

```foundation
fn LoadMotion(scene Composition, path String) Result<SceneMotion, DocumentError>
```

#### `LoadRally`

```foundation
fn LoadRally(path String) Result<Rally, DocumentError>
```

#### `LoadSequence`

```foundation
fn LoadSequence(path String) Result<Sequence, DocumentError>
```

#### `LoadVault`

```foundation
fn LoadVault(path String) Result<Vault, DocumentError>
```

#### `NewAlpineDrive`

/ Starts a drive on the ground that ValleyHeight describes.

```foundation
fn NewAlpineDrive() own DrivingSession
```

#### `NewArena`

```foundation
fn NewArena() Arena
```

#### `NewBatch`

```foundation
fn NewBatch() Batch
```

#### `NewCar`

/ A car that stands on the alpine road.

```foundation
fn NewCar(build Build, z f64, lane f64) own Car
```

#### `NewDrive`

```foundation
fn NewDrive() own DrivingSession
```

#### `NewEndurance`

```foundation
fn NewEndurance() Rally
```

#### `NewFrameGraph`

```foundation
fn NewFrameGraph() FrameGraph
```

#### `NewMixer`

```foundation
fn NewMixer() DriveMixer
```

#### `NewPageJobs`

```foundation
fn NewPageJobs() own PageJobs
```

#### `NewRally`

```foundation
fn NewRally() Rally
```

#### `NewRegion`

```foundation
fn NewRegion(rows [16]i32) Region
```

#### `NewRelief`

/ Makes ground around the middle of the world from a function that gives the height of each point.

```foundation
fn NewRelief(side i32, spacing f64, water f64, height fn(f64, f64) f64) Relief
```

#### `NewTower`

```foundation
fn NewTower() Tower
```

#### `NewVault`

```foundation
fn NewVault() Vault
```

#### `NewVaultMixer`

```foundation
fn NewVaultMixer() VaultMixer
```

#### `PlanScene`

```foundation
fn PlanScene(scene Composition, dir String) Result<ScenePlan, DocumentError>
```

#### `PoseScene`

```foundation
fn PoseScene(&scene Composition, input SceneMotion, frame i32) bool
```

#### `ReliefLimit`

/ Most heights along a side of a grid.

```foundation
fn ReliefLimit() i32
```

#### `ReplayKey`

```foundation
fn ReplayKey(source String, tick u64) i32
```

#### `RoadCenter`

/ Returns the lateral position of the road center.

```foundation
fn RoadCenter(z f64) f64
```

#### `RoadHeight`

/ Returns the height of the road surface.

```foundation
fn RoadHeight(z f64) f64
```

#### `Run`

```foundation
fn Run(args [String]) i32
```

#### `SavePrefab`

```foundation
fn SavePrefab(path String, parts [Part]) bool
```

#### `Sky`

```foundation
fn Sky(tick i32) Weather
```

#### `TerrainPage`

```foundation
fn TerrainPage(column i32, row i32) Result<own Bytes, TileError>
```

#### `Valley`

/ The valley with its road and its river.

```foundation
fn Valley() Relief
```

#### `ValleyCeiling`

/ Returns a height that ValleyHeight never exceeds between two distances along X. The valley floor is low and the walls rise
/ away from it, so culling can skip most of the ground.

```foundation
fn ValleyCeiling(from f64, to f64) f64
```

#### `ValleyHeight`

/ Returns the ground height of the alpine valley with its river bed and road.

```foundation
fn ValleyHeight(x f64, z f64) f64
```

#### `ValleyTerrain`

/ Returns the terrain that the driving simulation uses.

```foundation
fn ValleyTerrain() Terrain
```

#### `ValleyWater`

/ Level of the river in the valley.

```foundation
fn ValleyWater() f64
```

#### `VaultInput`

```foundation
fn VaultInput(tick i32) i32
```
