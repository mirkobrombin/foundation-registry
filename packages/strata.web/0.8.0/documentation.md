# Foundation API Reference

## Package `strata.web`

### Types

#### `Actor`

Something with bones, in this frame only.

```foundation
struct Actor
```

Fields:

- `Mesh i32`
- `Bones [384]f64`
- `Before [384]f64`
- `At Vec3`
- `Radius f64`
- `Held f64`

  One for what is in the hands: it casts no shadow of the torch.
- `Glow Vec3`
- `Group i32`

  See Shift.
- `Shifted bool`

  Whether Shift moved the bones in this frame. Then Plain of the scene has them as they were.

#### `Around`

How open the air is at the points of a grid, and how much light of the sun comes back from the walls around. The light pass reads it, so
that corners, arches and everything that moves under them get darker, and sunny walls light what stands near.

```foundation
struct Around
```

Fields:

- `Low Vec3`
- `Cell f64`

  Meters between two points of the grid, and how many there are along each axis.
- `Wide usize`
- `Tall usize`
- `Deep usize`
- `Done usize`

  How many points are done, the image, and room of the host for sixteen numbers for each point.
- `Image i32`
- `Room usize`
- `Points *f32`

#### `Ball`

The Earth as a ball on the page. Its axes: X goes to the equator south of Greenwich, Y to 90 degrees east, Z to the north pole.

```foundation
struct Ball
```

Fields:

- `X f64`

  The place of the centre on the page.
- `Y f64`
- `Radius f64`

  Half the width of the equator, in units of the page.
- `Right Vec3`

  The directions right, up and toward the viewer, in the axes of the Earth. They stand at right angles.
- `Up Vec3`
- `Back Vec3`

#### `Box`

A box that stops people and light. It turns around the vertical axis only.

```foundation
struct Box
```

Fields:

- `At Vec3`
- `Half Vec3`
- `Sin f64`
- `Cos f64`
- `Albedo Vec3`
- `Kind i32`

  0 is nothing, 1 stops people and light, 2 only light and 3 only people.

#### `Clay`

The table where every shape is made before it goes to the graphics card.

```foundation
struct Clay
```

Fields:

- `Points *Point`
- `Order *u32`
- `Field *f32`
- `Cells *u32`
- `Count usize`
- `Used usize`
- `Lumps [420]Lump`
- `Total usize`
- `Near [420]i32`

  The pieces that matter near the place that is worked on. None means all.
- `NearCount usize`
- `Grains [48]i32`

  What the surface of each of 48 materials is like, and how deep in meters. See Grain.
- `Depths [48]f64`
- `Fray f64`

  How uneven the line is where two materials meet, in meters.
- `Coarse f64`

  Makes every step of a sculpture this much larger, for a machine that draws less. Zero leaves them as they are.
- `Hollow i32`

  1 digs the pieces out of rock, so that one can walk inside. Rough is how deep the rock is torn, in meters.
- `Rough f64`
- `Under u32`

  What lies on the ground of a cave.
- `OpenLow Vec3`

  A box where Sculpt leaves the skin open, so that another piece fits there. No box when both corners are the same.
- `OpenHigh Vec3`
- `Room usize = 0`

  How many numbers fit in Order and in Cells. Shapes get coarser versions for when they look small only if this is set.
- `Supple f64 = 0.0`

  How far around a joint the skin follows both bones, in meters. Zero is a tenth of a meter: small limbs need less.
- `Lows [512]Vec3`

  The box around each of the first 512 meshes that were baked. See Struck.
- `Highs [512]Vec3`

#### `Copy`

A copy of a shape, in this frame only.

```foundation
struct Copy
```

Fields:

- `Mesh i32`
- `At Vec3`
- `Scale f64`
- `Yaw f64`
- `Tint Vec3`
- `Glow Vec3`

#### `Dot_`

How large one dot of a picture is in the world, in meters: everywhere, and for each meter of distance.

```foundation
struct Dot_
```

Fields:

- `Flat f64`
- `Slope f64`

#### `Floor`

Ground that people walk on. Along 1 it climbs from Low to High with x, along 2 with z.

```foundation
struct Floor
```

Fields:

- `X f64`
- `Z f64`
- `HalfX f64`
- `HalfZ f64`
- `Low f64`
- `High f64`
- `Along i32`
- `Sound i32`

  What the steps sound like.

#### `Lamp`

A light that stands still. Its light and its shadows are computed once.

```foundation
struct Lamp
```

Fields:

- `At Vec3`
- `Color Vec3`
- `Reach f64`
- `Seen f64`

  How well the eye sees it, from zero to one.

#### `Lane`

A tunnel between two places. Radius is half of its width.

```foundation
struct Lane
```

Fields:

- `A Vec3`
- `B Vec3`
- `Radius f64`

#### `Letter`

A letter or a sign that was drawn before: where it lies, its size, how far it stands from the pen and how far the pen moves on.

```foundation
struct Letter
```

Fields:

- `Key f64`
- `Has [7]f32`

#### `Look`

A mesh with pictures of its own.

```foundation
struct Look
```

Fields:

- `Mesh i32`
- `Maps [3]i32`
- `Is [4]f64`

  The clear layer, how rough, how deep the relief is and how much of it is metal.
- `At [4]f64`

  Where the pictures begin for the least place of a point, and how far they go up to the greatest one.
- `Pictures i32`

  The number of the pictures in the page. Shapes with the same one share them.

#### `Lump`

One piece of a sculpture. Kind 0 is a limb, 1 an egg, 2 a brick, 3 a ring, 4 a drum and 5 a tunnel.

```foundation
struct Lump
```

Fields:

- `A Vec3`
- `B Vec3`
- `R f64`
- `S f64`
- `Soft f64`
- `Ink u32`
- `Kind i32`
- `Bone i32`
- `Carve i32`

  1 takes the piece away from the ones before it, 2 only colors what lies inside and tears the edge, 3 colors it with a clean edge.

#### `Mark`

A stain or a print on what stands still. Kinds: 0 blood that hit, 1 blood that runs down a wall, 2 a pool that grows, 3 a boot in
snow, 4 snow that stuck, 5 soot, 6 blood that was dragged and 7 a boot in blood.

```foundation
struct Mark
```

Fields:

- `At Vec3`
- `Out Vec3`
- `Size f64`
- `Turn f64`
- `Kind i32`
- `Seed f64`
- `Age f64`
- `Alpha f64`

#### `Motion`

A body that goes from one move to another without a jump.

```foundation
struct Motion
```

Fields:

- `Clip usize`
- `Clock f64`

  Seconds since the move began.
- `Now Pose`

  The last pose, the one that the new move started from, and how much of that one is left.
- `From Pose`
- `Left f64`

#### `Moves`

Recorded moves: a list of clips with thirty poses for every second.

```foundation
struct Moves
```

Fields:

- `At *const u8`

#### `Net`

Where a net of numbers lies on the Earth: its western and southern edge and its size, in degrees. The first row is the southernmost, and
each row goes from west to east. A number stands for the middle of its cell.

```foundation
struct Net
```

Fields:

- `West f64`
- `South f64`
- `Wide f64`
- `High f64`
- `Columns i32`
- `Rows i32`

#### `Paper`

Draws flat things over the picture: boxes, letters, lines and signs. The host owns one, with room for 20000 of them.

```foundation
struct Paper
```

Fields:

- `Items *f32`
- `Count usize`
- `Scale f64`

  Pixels in one unit. Letters are drawn for the size that they have on the screen, so they stay sharp.
- `W i32`
- `H i32`
- `Low [2]f64`
- `High [2]f64`
- `Letters [4096]Letter`
- `Known usize`
- `Seven [7]f32`
- `Taken [1600][5]f64`

  The boxes that Label leaves free, in units: left, top, right, foot, and 1 when a label may cross it.
- `Takes usize`
- `FieldAt [4]f64`

  What Field and Relief show on a globe: where their nets lie, and how.
- `FieldHow [4]f64`
- `HeightAt [4]f64`
- `HeightHow [4]f64`
- `SunAt [4]f64`

  What Eclipse puts before the Sun: the places and the radii of the Sun and the Moon, in radii of the equator.
- `MoonAt [4]f64`

#### `Piece`

One draw of the world that does not move.

```foundation
struct Piece
```

Fields:

- `Mesh i32`
- `First usize`
- `Points usize`
- `From usize`
- `Order usize`
- `Low Vec3`
- `High Vec3`

#### `Pin`

A place of the globe on the page. Deep is more than zero on the side of the viewer.

```foundation
struct Pin
```

Fields:

- `X f64`
- `Y f64`
- `Deep f64`

#### `Plate`

A box that can lean and lose its upper right corner.

```foundation
struct Plate
```

Fields:

- `X f64`
- `Y f64`
- `Wide f64`
- `High f64`
- `Round f64 = 0.0`
- `Corner f64 = 0.0`

  The radius of the upper right corner.
- `Cut f64 = 0.0`

  The size of the cut of that corner.
- `Lean f64 = 0.0`

  How far it goes to the right for each unit of its height.

##### Methods

###### `Behind`

The part behind a line: the direction of the line, and how far it is from the middle.

```foundation
fn Behind(self, &p Paper, way [2]f64, far f64, color Tone) void
```

###### `Draw`

```foundation
fn Draw(self, &p Paper, color Tone) void
```

###### `Frame`

The line along its sides.

```foundation
fn Frame(self, &p Paper, line f64, color Tone) void
```

###### `Glow`

A light that is strongest at a point and ends at a distance from it.

```foundation
fn Glow(self, &p Paper, x f64, y f64, far f64, color Tone) void
```

###### `Wave`

A circle around a point that stays inside of the plate.

```foundation
fn Wave(self, &p Paper, x f64, y f64, far f64, color Tone) void
```

#### `Point`

```foundation
struct Point
```

Fields:

- `X f32`
- `Y f32`
- `Z f32`
- `Normal u32`
- `Ink u32`
- `Rig u32`

#### `Pose`

How a body with up to 32 bones is held: the turn of every bone from its rest, and the place of the first one.

```foundation
struct Pose
```

Fields:

- `Spins [32]Spin`
- `Hips Vec3`

#### `Props`

The shapes of models that the page has loaded, each under its name. See model in web/host/strata.js.

```foundation
struct Props
```

Fields:

- `Keys [256]i32`
- `Meshes [256]i32`
- `Lows [256]Vec3`
- `Highs [256]Vec3`
- `Count usize`

#### `Puff`

Smoke, sparks and drops. Kind 0 is smoke, 1 shines, 2 is a crumb, 3 a wet drop and 4 a shaft of light. A way draws it out.

```foundation
struct Puff
```

Fields:

- `Way Vec3`
- `At Vec3`
- `Color Vec3`
- `Alpha f64`
- `Size f64`
- `Kind i32`
- `Turn f64`
- `Group i32 = 0`

  See Shift.

#### `Rigid`

A turn and a place: three axes and where the origin goes.

```foundation
struct Rigid
```

Fields:

- `A Vec3`
- `B Vec3`
- `C Vec3`
- `T Vec3`

#### `Scene`

Everything that the renderer knows. The host owns one and keeps it for the whole program.

```foundation
struct Scene
```

Fields:

- `Boxes [1500]Box`
- `BoxCount usize`
- `Floors [120]Floor`
- `FloorCount usize`
- `Lanes [60]Lane`
- `LaneCount usize`
- `Lamps [64]Lamp`
- `LampCount usize`
- `Pieces [320]Piece`
- `PieceCount usize`
- `Cells *i32`

  Boxes that touch each of 64 by 64 cells of two meters, up to 31 for a cell behind their number.
- `Actors [40]Actor`
- `Plain [40][384]f64`

  The bones of the actors that Shift moved, as they were before it.
- `ActorCount usize`
- `Copies [600]Copy`
- `CopyCount usize`
- `Solids *Solid`

  Room for solids, when the host gives any, and how many there can be.
- `SolidRoom usize`
- `SolidCount usize`
- `Puffs [1200]Puff`
- `PuffCount usize`
- `Marks [220]Mark`

  The oldest stain makes room for a new one, but the first ones that the world was built with stay.
- `MarkCount usize`
- `MarkKept usize`
- `MarkNext usize`
- `Halo f64`

  How much light the lamps leave in the air.
- `Batch *f32`
- `BatchRoom usize`

  How many solids go to the graphics card at once when `Batch` has 36 numbers for each. Zero is sixty. One light of Around serves all of them.
- `Mist Vec3`

  The air: its color with how thick it is for a meter, and how much of the torch it shows.
- `Thick f64`
- `Beam f64`
- `Low f64`

  How far up the mist reaches: at this height it is about a third as thick as on the ground. Zero is the same everywhere.
- `Air Vec3`

  Light on smoke and dust that no torch reaches.
- `LightAt [80]f64`

  Lights without shadows that can move. Four numbers for the place and the reach, four for the color.
- `LightColor [80]f64`
- `LightCount usize`
- `Eye Vec3`
- `Frame Axes`
- `Lens f64`

  Height of the view at a distance of one is 2 / Lens.
- `TorchAt Vec3`

  The torch: where it is, where it points and how strong it is.
- `TorchWay Vec3`
- `Torch f64`
- `Clock f64`
- `Power f64`

  Strength of every light that was computed before, so that the power can fail.
- `Sky Vec3`

  Light that comes from everywhere when no wall is in the way.
- `Sun Vec3`
- `Sunlight f64`
- `Exposure f64`

  Highest exposure, so that the dark stays dark. Zero leaves it free, and below zero it is always that much.
- `Grid f64`

  How strong the lines on the ground are, for an editor. Zero shows none.
- `Edge Vec3`

  The color of the line around what is marked.
- `Bare i32`

  Shows what is under the finished picture: 1 the colors without light, 2 the shapes without color, 3 the direction of each face and
  4 the edges. Zero is the finished picture. A wave from BareAt changes BareOld into Bare as BareReach grows, up to 240 meters.
- `BareOld i32`
- `BareAt Vec3`
- `BareReach f64`
- `Outside i32`

  Where the light comes from: 0 is a room, which takes only the light that was computed for it. At 1 the sun, the sky and the clouds
  light the scene. At 2 the sun or the moon shines with its shadows, but the light from around is the one that was computed, so that
  rooms can stand open in the night.
- `Direct f64`

  How many times stronger the sun or the moon shines on things than the sky shows. A dark sky can so throw a bright window on the
  floor of a room. Zero is one.
- `Reach f64`

  How far away the sun still casts shadows, in meters. Less is faster, and mist hides the rest. When it is set, each
  frame draws only one part of the shadows, so what moves is late by a frame or two. Zero is 190, all of it in time.
- `Sizes [96]f64`

  Each material: how often it repeats in a meter, its relief, its share of metal and its clear layer.
- `Calm [24]f64`

  Each material: how many times its relief is halved in detail where its pattern is finer than the pixels. Threads and nets
  need it, or they draw rings on a far cloth. Zero leaves the relief as it is.
- `Wind Vec3`

  The wind along the ground. It moves the points of solids that are loose, see Leaves.
- `Relief f64`

  How deep the hollows of a surface look, from 0 to 1: the light of the sky and of the sun reaches less of them.
- `Open Around`

  What Survey and Breathe found out about the place. Without it every place is as open as a field.
- `Clear bool`

  Leaves out the sky, so that the page behind the canvas shows. The page asks for its context with `alpha: true`. The sun and the
  sky still light the scene.
- `Dull bool`

  Nothing in the scene is metal or has a clear layer of more than 0.6, so the pass for mirrors is left out.
- `SeaAt f64`

  The sea: how high it stands, how strong its waves are and the color of deep water. Without waves there is none. See Water.
- `Waves f64`
- `Deep Vec3`
- `Shafts f64`

  How strong the shafts of sunlight in the air are.
- `Rift f64`

  A hole in the clouds, which turn around it: how far it is open from zero to one, the way from the eye to its middle, how wide it is
  in meters at the height of the clouds, how far the clouds have turned, and the light that falls through it.
- `RiftWay Vec3`
- `RiftWide f64`
- `RiftTurn f64`
- `RiftGlow Vec3`
- `Focus f64`

  The lens: the distance that is sharp, and how fast the rest gets soft. Zero keeps everything sharp.
- `Blur f64`
- `Vivid f64`

  The grade of the picture: more color, more contrast, and what the dark and the bright parts gain of each color.
- `Contrast f64`
- `Shade Vec3`
- `Glare Vec3`
- `Fine i32`

  Work for each point while the light is computed: 1 is quick, 2 is fine.
- `Baked usize`
- `Part usize`

  Several programs can share the work: each one computes every Parts-th group of points and leaves the others.
- `Parts usize`
- `HitAt Vec3`
- `HitNormal Vec3`
- `HitAlbedo Vec3`
- `Group i32`

  What solids and smoke belong to from now on in this frame, so that Shift finds them again.

#### `Scenery`

Things that stand still. They are laid out once, and Dwell shows them in every frame.

```foundation
struct Scenery
```

Fields:

- `Things [900]Solid`
- `Count usize`

#### `Skeleton`

The bones of a shape at rest, as they stand in its file: a parent, a second bone to follow, how much, and a place.

```foundation
struct Skeleton
```

Fields:

- `At *const u8`

#### `Slim`

How far a shape reaches, and its coarser versions: how large their cells are and where each lies in the order.

```foundation
struct Slim
```

Fields:

- `Reach f32`
- `Many f32`
- `Cells [4]f32`
- `First [4]f32`
- `Used [4]f32`
- `Fronts [5]f32`

  How much of each version, the finest first, is enough for a shadow: no skin twice, once for each of its sides.

#### `Solid`

A copy of a shape that can be turned and stretched in every way, in this frame only.

```foundation
struct Solid
```

Fields:

- `Mesh i32`
- `Material i32`

  The material, or -1 for the one that the shape was made with.
- `Now Rigid`
- `Before Rigid`

  Where it was in the frame before.
- `Tint Vec3`
- `Glow Vec3`
- `Rough f64`

  How rough it is, as a share of the material, and its clear layer.
- `Coat f64`
- `Metal f64`

  The share of metal, or -1 for the one of the material.
- `Marked i32`

  1 draws a line around it.
- `Reach f64`

  How far the shape reaches from its place, so that nobody draws what no one sees. Zero draws it always.
- `Quiet i32`

  1 casts no shadow, and 2 shows nothing but its shadow.
- `Level i32 = 0`

  The version of the shape that this pass draws. The engine chooses it.
- `Group i32 = 0`

  See Shift.

#### `Spin`

A turn in space as four numbers of length one together.

```foundation
struct Spin
```

Fields:

- `X f64`
- `Y f64`
- `Z f64`
- `W f64`

#### `Stage`

Draws a Scene with the passes of the renderer. The host owns one next to the scene.

```foundation
struct Stage
```

Fields:

- `Programs [32]i32`
- `Images [10]i32`

  Albedo, normal, surface, baked, depth, occlusion, light, two of history and the finished picture.
- `Glow [6]i32`
- `Widen [6]i32`
- `GlowTo [6]i32`
- `WidenTo [6]i32`
- `Card i32`
- `Cube i32`
- `MarkTo i32`

  Colors, slopes and surfaces without their depth, for stains.
- `Metered [2]i32`
- `MeteredTo [2]i32`
- `Sky [3]i32`
- `SkyTo [3]i32`
- `Noise i32`
- `Layers i32`
- `Reliefs i32`
- `TorchMap i32`
- `Cascades i32`
- `TorchTo i32`
- `CascadeTo [4]i32`
- `Targets [6]i32`

  Surfaces, occlusion, light, two of history and the finished picture.
- `Words [384]f32`
- `Many i32`

  How many materials there are.
- `Looks [160]Look`
- `LookCount usize`
- `SeaMesh i32`

  The surface of the sea, see Water.
- `W i32`
- `H i32`
- `OutW i32`
- `OutH i32`
- `OutX i32`

  Where the picture lies in the window.
- `OutY i32`
- `Mask i32`

  What is marked, and its target.
- `MaskTo i32`
- `Count i32`
- `Past Matrix`
- `Before Vec3`
- `LastSun Vec3`
- `LastLight f64`
- `LastClock f64`
- `Lens [2]i32`

  The picture through the lens: its blur in half the size, and both together.
- `LensTo [2]i32`
- `Slims [512]Slim`

  The coarser versions of the shapes, as the host tells them.
- `Asked [512]i32`
- `Suns [4]Matrix`

  The shadows of the sun as they were drawn last, seen from the eye of the last frame.
- `SunWas [4]Vec3`
- `Calm i32`

  How many frames in a row showed the same, and what stands for all that the last one showed. See token.
- `Token f64`

#### `Sum`

A sum in which every number counts in another way, so that a change of any of them shows.

```foundation
struct Sum
```

Fields:

- `Total f64`
- `Weight f64`

#### `Tone`

A color for flat things, with how much of it covers what lies below.

```foundation
struct Tone
```

Fields:

- `R f64`
- `G f64`
- `B f64`
- `A f64`

#### `Way`

The way of a tube: up to twelve places, with the radius at each.

```foundation
struct Way
```

Fields:

- `At [12]Vec3`
- `Wide [12]f64`
- `Many usize`

### Enums

#### `Colors`

How Field turns numbers into colors: blue below zero and orange above, or from zero up from purple to yellow. Numbers near zero are transparent, except
with Times, which has the colors of Upward.

```foundation
enum Colors
```

Variants:

- `BothWays`
- `Upward`
- `Times`

### Constants

#### `NoValue`

A cell with this value or a lower one stays transparent.

```foundation
const NoValue f64 = -1.0e31
```

### Functions

#### `AddBox`

```foundation
fn AddBox(&s Scene, at Vec3, half Vec3, yaw f64, albedo Vec3, kind i32) usize
```

#### `AddFloor`

```foundation
fn AddFloor(&s Scene, x0 f64, z0 f64, x1 f64, z1 f64, low f64, high f64, along i32, sound i32) void
```

#### `AddLamp`

```foundation
fn AddLamp(&s Scene, at Vec3, color Vec3, reach f64) void
```

#### `AddLane`

```foundation
fn AddLane(&s Scene, a Vec3, b Vec3, radius f64) void
```

#### `Advance`

Goes on for some seconds. Pace 2 is twice as fast, and `ease` is how many seconds the change to a new move takes.

```foundation
fn Advance(&m Motion, moves Moves, seconds f64, pace f64, ease f64, round bool) void
```

#### `Aim`

```foundation
fn Aim(m Rigid, v Vec3) Vec3
```

#### `AlbedoOf`

What a material sends back of the light that falls on it.

```foundation
fn AlbedoOf(paint u32) Vec3
```

#### `Apply`

```foundation
fn Apply(m Rigid, v Vec3) Vec3
```

#### `Around`

The middle of a group's solids in this frame, and how far they reach from it. Zero when none is there.

```foundation
fn Around(&s Scene, &c Clay, group i32) [4]f64
```

#### `AtSea`

Leaves the land without numbers, up to its coast. Call it after Field.

```foundation
fn AtSea(&p Paper) void
```

#### `Avoid`

Keeps labels away from a line. A label that finds no other room near its place may cross it.

```foundation
fn Avoid(&p Paper, x f64, y f64, toX f64, toY f64) void
```

#### `Bake`

Sends one shape from the table to the graphics card and clears the table.

```foundation
fn Bake(&c Clay) i32
```

#### `Ball`

```foundation
fn Ball(&c Clay, bone i32, paint u32, at Vec3, r f64, soft f64) void
```

#### `Bar`

A round bar from one place to another, thicker or thinner at the end.

```foundation
fn Bar(&c Clay, a Vec3, b Vec3, r f64, s f64, sides i32, paint u32, open f64) void
```

#### `Bead`

A small sphere for lights and baubles. The phase makes every light blink by itself.
On any other material it is how far the wind takes the bead along: zero for one that is fixed to something.

```foundation
fn Bead(&c Clay, at Vec3, r f64, paint u32, phase f64) void
```

#### `Beam`

A box that is turned around the vertical axis. Kind is as in Box.

```foundation
fn Beam(&s Scene, &c Clay, at Vec3, half Vec3, yaw f64, paint u32, step f64, kind i32) usize
```

#### `Bend`

Sets one of the thirty-two bones of an actor.

```foundation
fn Bend(&a Actor, bone usize, m Rigid) void
```

#### `Blank`

Starts an empty sheet as large as the window, in pixels.

```foundation
fn Blank(&p Paper, w i32, h i32, scale f64) void
```

#### `Blend`

A pose between two others. Share 0 is the first and 1 the second.

```foundation
fn Blend(a Pose, b Pose, share f64) Pose
```

#### `Block`

```foundation
fn Block(&c Clay, at Vec3, half Vec3, paint u32) void
```

#### `Blow`

Shows smoke, a spark or a crumb in this frame.

```foundation
fn Blow(&s Scene, at Vec3, color Vec3, alpha f64, size f64, kind i32, turn f64) void
```

#### `Breathe`

Follows rays from the next points of the grid. Returns true when all are done.

```foundation
fn Breathe(&s Scene, many usize) bool
```

#### `Brick`

A brick with round edges, turned by `lean` around the axis that points right.

```foundation
fn Brick(&c Clay, bone i32, paint u32, at Vec3, half Vec3, edge f64, lean f64, soft f64) void
```

#### `Cards`

Makes the square that smoke and snow are drawn on. The table must be empty.

```foundation
fn Cards(&t Stage, &c Clay) void
```

#### `Carried`

Where something is that a bone of an actor carries. `spot` is its place while the body is at rest.

```foundation
fn Carried(&a Actor, bone usize, spot Vec3) Vec3
```

#### `Carrier`

What a bone of an actor does to everything that it carries.

```foundation
fn Carrier(&a Actor, bone usize) Rigid
```

#### `Carry`

Shows a model in this frame that may move: where it is now and where it was in the frame before.

```foundation
fn Carry(&s Scene, &all Props, name String, now Rigid, before Rigid, tint Vec3) void
```

#### `Carve`

Takes the last piece away from the ones before it.

```foundation
fn Carve(&c Clay) void
```

#### `Clear`

Forgets the world before a new one is built.

```foundation
fn Clear(&s Scene) void
```

#### `Clip`

Shows only what lies in a box, until the next call.

```foundation
fn Clip(&p Paper, x f64, y f64, wide f64, high f64) void
```

#### `ClipCount`

How many moves there are, and how long one of them lasts in seconds.

```foundation
fn ClipCount(m Moves) usize
```

#### `Cloud`

Smooth noise that repeats after a number of cells.

```foundation
fn Cloud(x f64, y f64, cells i32) f64
```

#### `CodeAt`

The number of the letter that starts at a byte of a text, and how many bytes it takes.

```foundation
fn CodeAt(value String, at u64) [2]i32
```

#### `ColorBar`

A bar with the colors of a field, from the lowest to the highest number. `ground` is the color of the sea.

```foundation
fn ColorBar(&p Paper, x f64, y f64, wide f64, high f64, colors Colors, light bool, ground Tone) void
```

#### `Contours`

Draws a line over the numbers at each multiple of `every`, or none when that is 0.

```foundation
fn Contours(&p Paper, every f64) void
```

#### `Count`

```foundation
extern c fn Count(value usize) f64
```

#### `Crate`

A box of six faces that stands in a frame of its own.

```foundation
fn Crate(&c Clay, frame Rigid, half Vec3, paint u32, low f64, high f64) void
```

#### `Cube`

A cube whose edges are cut, so that they catch the light. It is `h` wide from its middle to each side.

```foundation
fn Cube(&c Clay, h f64, cut f64, paint u32) void
```

#### `Cut`

Forgets earlier frames, so that the next one can show another place.

```foundation
fn Cut(&t Stage) void
```

#### `Dig`

The room of a Lane, with flat ground. It only makes sense when the table digs.

```foundation
fn Dig(&c Clay, paint u32, l Lane) void
```

#### `Disc`

A round spot. It moves smoothly, because it does not wait for whole pixels.

```foundation
fn Disc(&p Paper, x f64, y f64, radius f64, color Tone) void
```

#### `Dress`

Gives a mesh the pictures of a material of the page, in place of paint. Its points carry the place in the pictures as their ink:
two numbers of sixteen bits, across and down. Coat from 0.1 to 0.4 is skin that light goes into, and higher is a clear layer.
A metal below zero means that the blue of the third picture tells what is metal.

```foundation
fn Dress(&t Stage, mesh i32, material i32, coat f64, rough f64, deep f64, metal f64) void
```

#### `DressAt`

The same for a shape whose pictures repeat: `at` has the place in the pictures of the least point, across and down, and how far they
go from there up to the greatest one.

```foundation
fn DressAt(&t Stage, mesh i32, material i32, is [4]f64, at [4]f64) void
```

#### `Drum`

```foundation
fn Drum(&c Clay, bone i32, paint u32, a Vec3, b Vec3, r f64, edge f64, soft f64) void
```

#### `Dry`

Lets time pass for the stains: pools grow, drops run and blood dries.

```foundation
fn Dry(&s Scene, dt f64) void
```

#### `Dwell`

Shows the scenery in this frame.

```foundation
fn Dwell(&s Scene, &c Scenery) void
```

#### `Dye`

The last piece only colors what lies inside it, with a clean edge. Its softness is how far the color fades.

```foundation
fn Dye(&c Clay) void
```

#### `Eclipse`

Lets the shadow of the Moon fall on every globe from now on. Places are in km from the centre of the Earth, in the axes of the Earth, and
the radii of the Sun and the Moon are in km too. A Moon without a radius takes the shadow away.

```foundation
fn Eclipse(&p Paper, sun Vec3, sunRadius f64, moon Vec3, moonRadius f64) void
```

#### `Egg`

```foundation
fn Egg(&c Clay, bone i32, paint u32, at Vec3, radii Vec3, soft f64) void
```

#### `Face`

A flat face. The first two corners take the shade `low`, the others `high`.

```foundation
fn Face(&c Clay, a Vec3, b Vec3, d Vec3, e Vec3, paint u32, low f64, high f64) void
```

#### `Faces`

The face on top of a block whose front starts at a place, and the one on its right.

```foundation
fn Faces(&p Paper, x f64, y f64, wide f64, high f64, deep f64, top Tone, right Tone) void
```

#### `Facing`

A globe that shows a place in its middle, with north up. The angles are in degrees.

```foundation
fn Facing(x f64, y f64, radius f64, north f64, east f64) Ball
```

#### `Faint`

The same color, covering less.

```foundation
fn Faint(c Tone, share_ f64) Tone
```

#### `Feel`

The light around something that moves.

```foundation
fn Feel(&s Scene, at Vec3) Vec3
```

#### `Field`

Shows numbers on every globe from now on. `limit` is the number that has the last color. `light` is for a page with a light ground.
Call it again when the numbers have changed.

```foundation
fn Field(&p Paper, values *const f32, net Net, limit f64, colors Colors, light bool) void
```

#### `Fill`

A box with one color, and round corners when `round` is more than zero.

```foundation
fn Fill(&p Paper, x f64, y f64, wide f64, high f64, round f64, color Tone) void
```

#### `Fit`

Sets the size of the finished picture, and the share of it that every frame draws.

```foundation
fn Fit(&t Stage, w i32, h i32, share f64) void
```

#### `Flow`

Writes a text between `x` and `x + wide`, with the foot of its first line at `y`. A word that does not fit goes to the
next line, `line` further down. Returns the foot of the last line. With `draws` false it only says where that would be.

```foundation
fn Flow(&p Paper, x f64, y f64, wide f64, line f64, font i32, size f64, value String, color Tone, draws bool) f64
```

#### `Fog`

Smooth noise in space, from zero to one.

```foundation
fn Fog(x f64, y f64, z f64) f64
```

#### `Footing`

What the steps sound like on the ground under a place: the number of the floor, or `lane` on the ground of a tunnel.

```foundation
fn Footing(&s Scene, at Vec3, lane i32) i32
```

#### `Four`

A shape with four corners, given in turn.

```foundation
fn Four(&p Paper, corners [8]f64, color Tone) void
```

#### `Frame`

The line around a box.

```foundation
fn Frame(&p Paper, x f64, y f64, wide f64, high f64, round f64, line f64, color Tone) void
```

#### `Free`

Whether a box lies on the page and covers nothing that was reserved. With `crosses` it may lie on lines.

```foundation
fn Free(&p Paper, x f64, y f64, wide f64, high f64, crosses bool) bool
```

#### `Freeze`

Keeps the picture that is shown now. Call it before Show draws the next place.

```foundation
fn Freeze(&t Stage) void
```

#### `Fur`

As Hairs, for fur that is soft and dense: its color hardly changes from the root to the tip.

```foundation
fn Fur(&c Clay, first usize, material usize, share_ f64, long f64, thin f64, lean Vec3, seed i32) void
```

#### `Furnish`

Adds a model to the scenery. With `quiet` 1 it casts no shadow.

```foundation
fn Furnish(&c Scenery, &all Props, name String, now Rigid, tint Vec3, quiet i32) void
```

#### `Give`

Copies a text for the page, with a zero at its end. The page reads it and gives the block back to the C library.

```foundation
fn Give(words String) *u8
```

#### `Globe`

Draws the globe with sharp coasts, thin lines of latitude and longitude, and the night. `sun` points to the Sun in the axes of the
Earth. It is dark where the Sun stands 6 degrees below the horizon. `lines` is how strong the thin lines are, from 0 to 1. The page
gives the picture coast.png to browser() in strata.js.

```foundation
fn Globe(&p Paper, ball Ball, sun Vec3, land Tone, water Tone, lines f64) void
```

#### `Glyph`

Draws one letter with its foot at `y` and returns how far the pen moves on.

```foundation
fn Glyph(&p Paper, x f64, y f64, font i32, size f64, code i32, color Tone) f64
```

#### `Grain`

Gives the surface of a material its relief: 1 has the wrinkles of skin, 2 the folds of cloth, 3 the fibers of flesh, 4 the locks of
fur and 5 the dents of metal.

```foundation
fn Grain(&c Clay, material usize, kind i32, deep f64) void
```

#### `Grouped`

Writes a whole number with commas between its thousands.

```foundation
fn Grouped(value f64) String
```

#### `Grown`

```foundation
fn Grown(k f64) Rigid
```

#### `Hairs`

Lets hair grow out of what the table holds since `first`, where it is made of `material`. Share is how many of its points get one, and
lean pulls every hair towards the ground of the shape.

```foundation
fn Hairs(&c Clay, first usize, material usize, share_ f64, long f64, thin f64, lean Vec3, seed i32) void
```

#### `Hash`

The same number from 0 to 1 for the same pair, without a pattern.

```foundation
fn Hash(x i32, y i32) f64
```

#### `Hex`

A color from the six digits that a page uses, such as 0xf47a20.

```foundation
fn Hex(value i32, alpha f64) Tone
```

#### `High`

Height of the ground under a place, or -999 when there is none. Ground far above the feet does not count.

```foundation
fn High(&s Scene, at Vec3) f64
```

#### `Hinge`

Turns around a joint of the resting body instead of around the origin.

```foundation
fn Hinge(at Vec3, x f64, y f64, z f64) Rigid
```

#### `Hit`

Follows a ray to the first box and returns how far it went, or `far` when nothing was in the way.

```foundation
fn Hit(&s Scene, from Vec3, way Vec3, far f64) f64
```

#### `Hold`

Holds an actor in a pose, with its feet at `at`. A bone that follows two others takes a turn between theirs, as the skirt of a coat
does between the hips and a leg.

```foundation
fn Hold(&a Actor, k Skeleton, pose Pose, at Vec3, yaw f64) void
```

#### `Hollow`

Whether a place lies in the open part of a tunnel or above a floor.

```foundation
fn Hollow(&s Scene, at Vec3) bool
```

#### `Hues`

Every strength of one hue, from 0 to 1: whiter to the left and darker below.

```foundation
fn Hues(&p Paper, x f64, y f64, wide f64, high f64, hue f64) void
```

#### `Ink`

A color with its material.

```foundation
fn Ink(r f64, g f64, b f64, material f64) u32
```

#### `Join`

```foundation
fn Join(a Rigid, b Rigid) Rigid
```

#### `Keep`

The stains so far belong to the world.

```foundation
fn Keep(&s Scene) void
```

#### `KeyOf`

The number of a name.

```foundation
fn KeyOf(name String) i32
```

#### `Label`

Writes a label next to a place, `gap` away from it, on the first side that is free: right, left, below, above and the corners, then
further away. When every side near the place is taken by a line, it lies over the line on a spot of the color `behind`.
Returns false and writes nothing when there is no room.

```foundation
fn Label(&p Paper, x f64, y f64, gap f64, font i32, size f64, words String, color Tone, behind Tone) bool
```

#### `Lasts`

```foundation
fn Lasts(m Moves, clip usize) f64
```

#### `Lay`

Makes one part of the world out of the table, in the place of the one that had this number, and clears the table. A world that is too
large for one time grows and changes with it while somebody walks. An empty table leaves that part empty.

```foundation
fn Lay(&s Scene, &c Clay, part usize) void
```

#### `Learn`

Makes a shape known under the number of its name, which the page finds the same way as KeyOf. Shapes with one name go together: a
model has one for each of its materials.

```foundation
fn Learn(&t Stage, &all Props, key i32, mesh i32, material i32, at [4]f64, low Vec3, high Vec3) void
```

#### `Leaves`

Covers what the table holds since `first`, where it is made of `material`, with leaves that swing in the wind. Share is how many of its
points get one.

```foundation
fn Leaves(&c Clay, first usize, material usize, share_ f64, size f64, loose f64, seed i32) void
```

#### `Light`

Computes the light of some points of the world that stands still. Returns true when all are done.

```foundation
fn Light(&s Scene, &c Clay, many usize) bool
```

#### `Limb`

```foundation
fn Limb(&c Clay, bone i32, paint u32, a Vec3, b Vec3, r f64, s f64, soft f64) void
```

#### `Line`

```foundation
fn Line(&p Paper, x f64, y f64, toX f64, toY f64, thick f64, color Tone) void
```

#### `Many`

How many solids of a group stand in this frame.

```foundation
fn Many(&s Scene, group i32) i32
```

#### `Mark`

```foundation
fn Mark(&c Clay, point Point) usize
```

#### `Materials`

Paints the sixteen materials of a game. The first text gives colors, and heights when HEIGHT is defined. The second turns heights
into slopes.

```foundation
fn Materials(&t Stage, paint *const u8, cut *const u8, size i32) void
```

#### `Matte`

Gives every material the same matte skin with a fine grain, for a world that is made of cubes.

```foundation
fn Matte(&t Stage) void
```

#### `Measure`

How wide a text would be.

```foundation
fn Measure(&p Paper, font i32, size f64, value String) f64
```

#### `Meet`

Where a line from a place first meets the sculpture on the table. Call it before Sculpt.

```foundation
fn Meet(&c Clay, from Vec3, way Vec3) Vec3
```

#### `Melt`

Lays the kept picture over the one that Show has just drawn: one hides the new place, zero hides the old one.

```foundation
fn Melt(&t Stage, much f64) void
```

#### `Mend`

Points that hide in another box take the light of a neighbor. Call it when all the parts are together.

```foundation
fn Mend(&c Clay) void
```

#### `MeshOf`

The mesh of the first shape with this name, or 0.

```foundation
fn MeshOf(&all Props, name String) i32
```

#### `Middle`

The middle of what belongs to a group in this frame, and how many things that is.

```foundation
fn Middle(&s Scene, group i32) [4]f64
```

#### `Mix`

```foundation
fn Mix(a f64, b f64, t f64) f64
```

#### `Moved`

```foundation
fn Moved(t Vec3) Rigid
```

#### `Narrow`

```foundation
extern c fn Narrow(value f64) f32
```

#### `NewMotion`

```foundation
fn NewMotion() Motion
```

#### `NoField`

Shows no numbers any more.

```foundation
fn NoField(&p Paper) void
```

#### `Note`

Marks the solids of a group, so that a line is drawn around them.

```foundation
fn Note(&s Scene, group i32) void
```

#### `Open`

Compiles the programs and makes what does not depend on the size of the window.

```foundation
fn Open(&t Stage) void
```

#### `PackBytes`

```foundation
extern c fn PackBytes(x f64, y f64, z f64, w f64) u32
```

#### `PackSigned`

```foundation
extern c fn PackSigned(x f64, y f64, z f64, w f64) u32
```

#### `Paint`

A color for a surface with its material. One is the color of the material itself, two is twice as bright.

```foundation
fn Paint(r f64, g f64, b f64, material i32) u32
```

#### `Paintings`

As Materials, for up to 24 of them. Paint names the ones after the sixteenth with 33 and up. Where the page has photographs of a
material, they take the place of the painted one.

```foundation
fn Paintings(&t Stage, paint *const u8, cut *const u8, size i32, many i32) void
```

#### `Panel`

A flat surface of many small faces, so that the light can change along it.

```foundation
fn Panel(&c Clay, a Vec3, b Vec3, d Vec3, e Vec3, paint u32, step f64) void
```

#### `Pinned`

Where a place on the ground is on the page. The ground is the ellipsoid WGS 84, `height` is in km.

```foundation
fn Pinned(ball Ball, north f64, east f64, height f64) Pin
```

#### `Place`

```foundation
extern c fn Place(value f64) usize
```

#### `Play`

Starts a move, unless the body already does it. The body flows into it from the pose that it has now.

```foundation
fn Play(&m Motion, clip usize) void
```

#### `Pluck`

Gives the solids of a group that stand at a place a group of their own. Returns how many they are.

```foundation
fn Pluck(&s Scene, group i32, at Vec3, into i32) i32
```

#### `Print`

Draws the sheet over the window.

```foundation
fn Print(&t Stage, &p Paper) void
```

#### `Put`

Shows a copy of a shape in this frame.

```foundation
fn Put(&s Scene, mesh i32, at Vec3, scale f64, yaw f64, tint Vec3, glow Vec3) void
```

#### `Quad`

```foundation
fn Quad(&c Clay, a usize, b usize, d usize, e usize, back bool) void
```

#### `Relief`

Gives every globe mountains and a sea floor from heights in meters. `strength` goes from 0 to 1.

```foundation
fn Relief(&p Paper, heights *const i16, net Net, strength f64) void
```

#### `Renew`

Starts a frame: every actor keeps where it was, and nothing is shown until it is asked for.

```foundation
fn Renew(&s Scene) void
```

#### `Reserve`

Keeps a box free of labels until the next Blank.

```foundation
fn Reserve(&p Paper, x f64, y f64, wide f64, high f64) void
```

#### `RestOf`

Where a bone is at rest.

```foundation
fn RestOf(k Skeleton, bone usize) Vec3
```

#### `Ring`

```foundation
fn Ring(&c Clay, bone i32, paint u32, at Vec3, axis Vec3, r f64, s f64, soft f64) void
```

#### `Room`

How far the pen moves on after a letter, without drawing it.

```foundation
fn Room(&p Paper, font i32, size f64, code i32) f64
```

#### `Ruler`

A bar that shows a length: 1, 2 or 5 with zeros, as long as fits in `most`. `each` is how long one unit of the page is.

```foundation
fn Ruler(&p Paper, x f64, y f64, most f64, each f64, unit String, color Tone) void
```

#### `Sample`

The pose of a move after some seconds. A move that goes round starts again, any other keeps its last pose.

```foundation
fn Sample(m Moves, clip usize, seconds f64, round bool) Pose
```

#### `Say`

A box at the foot of the picture for somebody who speaks: the name, the words over as many lines as they need, and how to go on.

```foundation
fn Say(&p Paper, wide f64, high f64, speaker String, said String, hint String) void
```

#### `Sculpt`

Turns the pieces on the table into triangles, as fine as `step`, and clears the pieces.

```foundation
fn Sculpt(&c Clay, low Vec3, high Vec3, size f64) void
```

#### `Seal`

Ends a part of the world, so that it is drawn only when somebody can see it.

```foundation
fn Seal(&s Scene, &c Clay) void
```

#### `Sees`

Whether light gets from one place to another.

```foundation
fn Sees(&s Scene, from Vec3, to Vec3) bool
```

#### `Settle`

Tells that an actor has just come from elsewhere, so it does not seem to fly there.

```foundation
fn Settle(&s Scene, actor usize) void
```

#### `Shade`

A box whose color changes from its top to its foot.

```foundation
fn Shade(&p Paper, x f64, y f64, wide f64, high f64, round f64, top Tone, foot Tone) void
```

#### `Shadow`

A soft dark patch under a box.

```foundation
fn Shadow(&p Paper, x f64, y f64, wide f64, high f64, round f64, soft f64, color Tone) void
```

#### `Shift`

Moves, turns and colors all that belongs to a group, or takes it out of this frame. An editor uses it on a film that is code.

```foundation
fn Shift(&s Scene, group i32, by Rigid, tint Vec3, hidden bool) void
```

#### `Shine`

Adds a light for this frame. It has no shadow, so it should stay in the open.

```foundation
fn Shine(&s Scene, at Vec3, color Vec3, reach f64) void
```

#### `Ship`

Sends the world to the graphics card and clears the table.

```foundation
fn Ship(&s Scene, &c Clay) void
```

#### `Show`

Draws one frame of a scene.

```foundation
fn Show(&t Stage, &s Scene) void
```

#### `Sign`

Draws a sign in a square. The number has to stay the same for the same path. See js_sign in the host.

```foundation
fn Sign(&p Paper, x f64, y f64, size f64, number i32, path *const u8, color Tone) void
```

#### `Slab`

A box of the world: drawn, and in the way of people and light.

```foundation
fn Slab(&s Scene, &c Clay, at Vec3, half Vec3, paint u32, step f64) usize
```

#### `Small`

```foundation
extern c fn Small(value usize) u32
```

#### `Snap`

The nearest whole pixel, in units.

```foundation
fn Snap(p Paper, v f64) f64
```

#### `SolidAt`

```foundation
fn SolidAt(&s Scene, at usize) Solid
```

#### `Sort`

Sorts the boxes into cells, so that a ray looks at few of them.

```foundation
fn Sort(&s Scene) void
```

#### `Spot`

```foundation
fn Spot(&c Clay, at Vec3, normal Vec3, open f64, paint u32, rig u32) usize
```

#### `Spun`

A turn around an axis of length one.

```foundation
fn Spun(axis Vec3, angle f64) Spin
```

#### `Stain`

Colors what lies in a ball, with a torn edge. Soft is how far the edge fades, and wet makes it shine from zero to one.

```foundation
fn Stain(&c Clay, paint u32, at Vec3, r f64, soft f64, wet f64) void
```

#### `Stamp`

Leaves a stain that stays. Out points away from the surface.

```foundation
fn Stamp(&s Scene, kind i32, at Vec3, out Vec3, size f64, turn f64, seed f64, alpha f64) void
```

#### `Stand`

Shows a solid in this frame. Solids of one shape that come after each other are drawn together.

```foundation
fn Stand(&s Scene, solid Solid) void
```

#### `StartWay`

A way that has not left its first place yet.

```foundation
fn StartWay(at Vec3, wide f64) Way
```

#### `Steer`

Moves a person out of the walls. The feet are at `at`, and `tall` is how much of them can hit something.

```foundation
fn Steer(&s Scene, at Vec3, r f64, tall f64) Vec3
```

#### `Still`

```foundation
fn Still() Rigid
```

#### `Streak`

Shows something that is drawn out along a way, as a drop that falls. The way is half of its length.

```foundation
fn Streak(&s Scene, at Vec3, way Vec3, color Vec3, alpha f64, size f64, kind i32) void
```

#### `Struck`

The solid of a group that a way meets first: its place among the solids, or -1, and how far it is. A shape counts as an egg that fills
its box, so a way passes under a tree. The ground is only found where nothing stands on it.

```foundation
fn Struck(&s Scene, &c Clay, from Vec3, way Vec3) [2]f64
```

#### `Survey`

Begins the grid of a scene over a place. Call it after Sort, then Breathe until it returns true.

```foundation
fn Survey(&s Scene, low Vec3, high Vec3, cell f64) void
```

#### `Swatch`

A piece of one of the painted materials, `many` times as large as what one picture of it shows.

```foundation
fn Swatch(&p Paper, x f64, y f64, wide f64, high f64, round f64, layer f64, many f64, color Tone) void
```

#### `Tinge`

```foundation
fn Tinge(a Tone, b Tone, t f64) Tone
```

#### `Trace`

```foundation
fn Trace(&c Clay, a usize, b usize, d usize) void
```

#### `Triangle`

```foundation
fn Triangle(&p Paper, a [2]f64, b [2]f64, d [2]f64, color Tone) void
```

#### `Tube`

A tube that follows a way without a seam where it bends, such as a branch, a root or a cable. `gnarl` makes it uneven, as a share of the
radius. The end stays open when it is thin.

```foundation
fn Tube(&c Clay, way Way, sides i32, gnarl f64, seed i32, paint u32, open f64) void
```

#### `TurnX`

```foundation
fn TurnX(a f64) Rigid
```

#### `TurnY`

```foundation
fn TurnY(a f64) Rigid
```

#### `TurnZ`

```foundation
fn TurnZ(a f64) Rigid
```

#### `Turned`

```foundation
fn Turned(x f64, y f64, z f64) Rigid
```

#### `Twist`

Turns one bone further and leaves the others, as for a head that looks around.

```foundation
fn Twist(&p Pose, bone usize, by Spin) void
```

#### `Unclip`

```foundation
fn Unclip(&p Paper) void
```

#### `Under`

The place on the ground that the globe shows at a place of the page, in degrees north and east. None beside the globe.

```foundation
fn Under(ball Ball, x f64, y f64) Option<[2]f64>
```

#### `Water`

Makes the surface of the sea: rings around the eye that get wider with the distance. The scene shows it when it has Waves.

```foundation
fn Water(&t Stage, &c Clay) void
```

#### `Way`

Draws the shortest way over the ground between two places, as far as it lies on the side of the viewer.

```foundation
fn Way(&p Paper, ball Ball, north f64, east f64, toNorth f64, toEast f64, thick f64, color Tone) void
```

#### `Wide`

```foundation
extern c fn Wide(value u32) usize
```

#### `Widen`

```foundation
extern c fn Widen(value f32) f64
```

#### `Write`

Writes a text with its foot at `y` and returns where it ends.

```foundation
fn Write(&p Paper, x f64, y f64, font i32, size f64, value String, color Tone) f64
```
