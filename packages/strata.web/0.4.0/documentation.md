# Foundation API Reference

## Package `strata.web`

### Types

#### `Actor`

/ Something with bones, in this frame only.

```foundation
struct Actor
```

Fields:

- `Mesh i32`
- `Bones [240]f64`
- `Before [240]f64`
- `At Vec3`
- `Radius f64`
- `Held f64`

  / One for what is in the hands: it casts no shadow of the torch.
- `Glow Vec3`

#### `Box`

/ A box that stops people and light. It turns around the vertical axis only.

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

  / 0 is nothing, 1 stops people and light, 2 only light and 3 only people.

#### `Clay`

/ The table where every shape is made before it goes to the graphics card.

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

  / The pieces that matter near the place that is worked on. None means all.
- `NearCount usize`
- `Grains [48]i32`

  / What the surface of each of 48 materials is like, and how deep in meters. See Grain.
- `Depths [48]f64`
- `Fray f64`

  / How uneven the line is where two materials meet, in meters.
- `Coarse f64`

  / Makes every step of a sculpture this much larger, for a machine that draws less. Zero leaves them as they are.
- `Hollow i32`

  / 1 digs the pieces out of rock, so that one can walk inside. Rough is how deep the rock is torn, in meters.
- `Rough f64`
- `Under u32`

  / What lies on the ground of a cave.

#### `Copy`

/ A copy of a shape, in this frame only.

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

#### `Floor`

/ Ground that people walk on. Along 1 it climbs from Low to High with x, along 2 with z.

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

  / What the steps sound like.

#### `Lamp`

/ A light that stands still. Its light and its shadows are computed once.

```foundation
struct Lamp
```

Fields:

- `At Vec3`
- `Color Vec3`
- `Reach f64`
- `Seen f64`

  / How well the eye sees it, from zero to one.

#### `Lane`

/ A tunnel between two places. Radius is half of its width.

```foundation
struct Lane
```

Fields:

- `A Vec3`
- `B Vec3`
- `Radius f64`

#### `Lump`

/ One piece of a sculpture. Kind 0 is a limb, 1 an egg, 2 a brick, 3 a ring, 4 a drum and 5 a tunnel.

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

  / 1 takes the piece away from the ones before it, 2 only colors what lies inside.

#### `Mark`

/ A stain or a print on what stands still. Kinds: 0 blood that hit, 1 blood that runs down a wall, 2 a pool that grows, 3 a boot in
/ snow, 4 snow that stuck, 5 soot, 6 blood that was dragged and 7 a boot in blood.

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

#### `Piece`

/ One draw of the world that does not move.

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

#### `Puff`

/ Smoke, sparks and drops. Kind 0 is smoke, 1 shines, 2 is a crumb, 3 a wet drop and 4 a shaft of light. A way draws it out.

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

#### `Rigid`

/ A turn and a place: three axes and where the origin goes.

```foundation
struct Rigid
```

Fields:

- `A Vec3`
- `B Vec3`
- `C Vec3`
- `T Vec3`

#### `Scene`

/ Everything that the renderer knows. The host owns one and keeps it for the whole program.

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
- `Pieces [64]Piece`
- `PieceCount usize`
- `Cells *i32`

  / Boxes that touch each of 64 by 64 cells of two meters, up to 31 for a cell behind their number.
- `Actors [40]Actor`
- `ActorCount usize`
- `Copies [600]Copy`
- `CopyCount usize`
- `Puffs [700]Puff`
- `PuffCount usize`
- `Marks [220]Mark`

  / The oldest stain makes room for a new one, but the first ones that the world was built with stay.
- `MarkCount usize`
- `MarkKept usize`
- `MarkNext usize`
- `Halo f64`

  / How much light the lamps leave in the air.
- `Batch *f32`
- `Mist Vec3`

  / The air: its color with how thick it is for a meter, and how much of the torch it shows.
- `Thick f64`
- `Beam f64`
- `Air Vec3`

  / Light on smoke and dust that no torch reaches.
- `LightAt [80]f64`

  / Lights without shadows that can move. Four numbers for the place and the reach, four for the color.
- `LightColor [80]f64`
- `LightCount usize`
- `Eye Vec3`
- `Frame Axes`
- `Lens f64`

  / Height of the view at a distance of one is 2 / Lens.
- `TorchAt Vec3`

  / The torch: where it is, where it points and how strong it is.
- `TorchWay Vec3`
- `Torch f64`
- `Clock f64`
- `Power f64`

  / Strength of every light that was computed before, so that the power can fail.
- `Sky Vec3`

  / Light that comes from everywhere when no wall is in the way.
- `Sun Vec3`
- `Sunlight f64`
- `Exposure f64`

  / Highest exposure, so that the dark stays dark. Zero leaves it free, and below zero it is always that much.
- `Outside i32`

  / Whether the sky lights the scene. Rooms take only the light that was computed for them.
- `Sizes [96]f64`

  / Each material: how often it repeats in a meter, its relief, its share of metal and its clear layer.
- `Fine i32`

  / Work for each point while the light is computed: 1 is quick, 2 is fine.
- `Baked usize`
- `Part usize`

  / Several programs can share the work: each one computes every Parts-th group of points and leaves the others.
- `Parts usize`
- `HitAt Vec3`
- `HitNormal Vec3`
- `HitAlbedo Vec3`

#### `Stage`

/ Draws a Scene with the passes of the renderer. The host owns one next to the scene.

```foundation
struct Stage
```

Fields:

- `Programs [24]i32`
- `Images [10]i32`

  / Albedo, normal, surface, baked, depth, occlusion, light, two of history and the finished picture.
- `Glow [6]i32`
- `Widen [6]i32`
- `GlowTo [6]i32`
- `WidenTo [6]i32`
- `Card i32`
- `Cube i32`
- `MarkTo i32`

  / Colors, slopes and surfaces without their depth, for stains.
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

  / Surfaces, occlusion, light, two of history and the finished picture.
- `Words [320]f32`
- `Many i32`

  / How many materials there are.
- `W i32`
- `H i32`
- `OutW i32`
- `OutH i32`
- `Count i32`
- `Past Matrix`
- `Before Vec3`
- `LastSun Vec3`
- `LastLight f64`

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

#### `Aim`

```foundation
fn Aim(m Rigid, v Vec3) Vec3
```

#### `AlbedoOf`

/ What a material sends back of the light that falls on it.

```foundation
fn AlbedoOf(paint u32) Vec3
```

#### `Apply`

```foundation
fn Apply(m Rigid, v Vec3) Vec3
```

#### `Bake`

/ Sends one shape from the table to the graphics card and clears the table.

```foundation
fn Bake(&c Clay) i32
```

#### `Ball`

```foundation
fn Ball(&c Clay, bone i32, paint u32, at Vec3, r f64, soft f64) void
```

#### `Bar`

/ A round bar from one place to another, thicker or thinner at the end.

```foundation
fn Bar(&c Clay, a Vec3, b Vec3, r f64, s f64, sides i32, paint u32, open f64) void
```

#### `Bead`

/ A small sphere for lights and baubles. The phase makes every light blink by itself.

```foundation
fn Bead(&c Clay, at Vec3, r f64, paint u32, phase f64) void
```

#### `Beam`

/ A box that is turned around the vertical axis. Kind is as in Box.

```foundation
fn Beam(&s Scene, &c Clay, at Vec3, half Vec3, yaw f64, paint u32, step f64, kind i32) usize
```

#### `Bend`

/ Sets one of the twenty bones of an actor.

```foundation
fn Bend(&a Actor, bone usize, m Rigid) void
```

#### `Block`

```foundation
fn Block(&c Clay, at Vec3, half Vec3, paint u32) void
```

#### `Blow`

/ Shows smoke, a spark or a crumb in this frame.

```foundation
fn Blow(&s Scene, at Vec3, color Vec3, alpha f64, size f64, kind i32, turn f64) void
```

#### `Brick`

/ A brick with round edges, turned by `lean` around the axis that points right.

```foundation
fn Brick(&c Clay, bone i32, paint u32, at Vec3, half Vec3, edge f64, lean f64, soft f64) void
```

#### `Cards`

/ Makes the square that smoke and snow are drawn on. The table must be empty.

```foundation
fn Cards(&t Stage, &c Clay) void
```

#### `Carve`

/ Takes the last piece away from the ones before it.

```foundation
fn Carve(&c Clay) void
```

#### `Clear`

/ Forgets the world before a new one is built.

```foundation
fn Clear(&s Scene) void
```

#### `Cloud`

/ Smooth noise that repeats after a number of cells.

```foundation
fn Cloud(x f64, y f64, cells i32) f64
```

#### `Count`

```foundation
extern c fn Count(value usize) f64
```

#### `Crate`

/ A box of six faces that stands in a frame of its own.

```foundation
fn Crate(&c Clay, frame Rigid, half Vec3, paint u32, low f64, high f64) void
```

#### `Cut`

/ Forgets earlier frames, so that the next one can show another place.

```foundation
fn Cut(&t Stage) void
```

#### `Dig`

/ The room of a Lane, with flat ground. It only makes sense when the table digs.

```foundation
fn Dig(&c Clay, paint u32, l Lane) void
```

#### `Drum`

```foundation
fn Drum(&c Clay, bone i32, paint u32, a Vec3, b Vec3, r f64, edge f64, soft f64) void
```

#### `Dry`

/ Lets time pass for the stains: pools grow, drops run and blood dries.

```foundation
fn Dry(&s Scene, dt f64) void
```

#### `Egg`

```foundation
fn Egg(&c Clay, bone i32, paint u32, at Vec3, radii Vec3, soft f64) void
```

#### `Face`

/ A flat face. The first two corners take the shade `low`, the others `high`.

```foundation
fn Face(&c Clay, a Vec3, b Vec3, d Vec3, e Vec3, paint u32, low f64, high f64) void
```

#### `Feel`

/ The light around something that moves.

```foundation
fn Feel(&s Scene, at Vec3) Vec3
```

#### `Fit`

/ Sets the size of the finished picture, and the share of it that every frame draws.

```foundation
fn Fit(&t Stage, w i32, h i32, share f64) void
```

#### `Fog`

/ Smooth noise in space, from zero to one.

```foundation
fn Fog(x f64, y f64, z f64) f64
```

#### `Footing`

/ What the steps sound like on the ground under a place: the number of the floor, or `lane` on the ground of a tunnel.

```foundation
fn Footing(&s Scene, at Vec3, lane i32) i32
```

#### `Grain`

/ Gives the surface of a material its relief: 1 has the wrinkles of skin, 2 the folds of cloth, 3 the fibers of flesh, 4 the locks of
/ fur and 5 the dents of metal.

```foundation
fn Grain(&c Clay, material usize, kind i32, deep f64) void
```

#### `Grown`

```foundation
fn Grown(k f64) Rigid
```

#### `Hairs`

/ Lets hair grow out of what the table holds since `first`, where it is made of `material`. Share is how many of its points get one, and
/ lean pulls every hair towards the ground of the shape.

```foundation
fn Hairs(&c Clay, first usize, material usize, share_ f64, long f64, thin f64, lean Vec3, seed i32) void
```

#### `Hash`

/ The same number from 0 to 1 for the same pair, without a pattern.

```foundation
fn Hash(x i32, y i32) f64
```

#### `High`

/ Height of the ground under a place, or -999 when there is none. Ground far above the feet does not count.

```foundation
fn High(&s Scene, at Vec3) f64
```

#### `Hinge`

/ Turns around a joint of the resting body instead of around the origin.

```foundation
fn Hinge(at Vec3, x f64, y f64, z f64) Rigid
```

#### `Hit`

/ Follows a ray to the first box and returns how far it went, or `far` when nothing was in the way.

```foundation
fn Hit(&s Scene, from Vec3, way Vec3, far f64) f64
```

#### `Hollow`

/ Whether a place lies in the open part of a tunnel or above a floor.

```foundation
fn Hollow(&s Scene, at Vec3) bool
```

#### `Ink`

/ A color with its material.

```foundation
fn Ink(r f64, g f64, b f64, material f64) u32
```

#### `Join`

```foundation
fn Join(a Rigid, b Rigid) Rigid
```

#### `Keep`

/ The stains so far belong to the world.

```foundation
fn Keep(&s Scene) void
```

#### `Light`

/ Computes the light of some points of the world that stands still. Returns true when all are done.

```foundation
fn Light(&s Scene, &c Clay, many usize) bool
```

#### `Limb`

```foundation
fn Limb(&c Clay, bone i32, paint u32, a Vec3, b Vec3, r f64, s f64, soft f64) void
```

#### `Mark`

```foundation
fn Mark(&c Clay, point Point) usize
```

#### `Materials`

/ Paints the sixteen materials of a game. The first text gives colors, and heights when HEIGHT is defined. The second turns heights
/ into slopes.

```foundation
fn Materials(&t Stage, paint *const u8, cut *const u8, size i32) void
```

#### `Mend`

/ Points that hide in another box take the light of a neighbor. Call it when all the parts are together.

```foundation
fn Mend(&c Clay) void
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

#### `Open`

/ Compiles the programs and makes what does not depend on the size of the window.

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

/ A color for a surface with its material. One is the color of the material itself, two is twice as bright.

```foundation
fn Paint(r f64, g f64, b f64, material i32) u32
```

#### `Paintings`

/ As Materials, for up to 24 of them. Paint names the ones after the sixteenth with 33 and up.

```foundation
fn Paintings(&t Stage, paint *const u8, cut *const u8, size i32, many i32) void
```

#### `Panel`

/ A flat surface of many small faces, so that the light can change along it.

```foundation
fn Panel(&c Clay, a Vec3, b Vec3, d Vec3, e Vec3, paint u32, step f64) void
```

#### `Place`

```foundation
extern c fn Place(value f64) usize
```

#### `Put`

/ Shows a copy of a shape in this frame.

```foundation
fn Put(&s Scene, mesh i32, at Vec3, scale f64, yaw f64, tint Vec3, glow Vec3) void
```

#### `Quad`

```foundation
fn Quad(&c Clay, a usize, b usize, d usize, e usize, back bool) void
```

#### `Renew`

/ Starts a frame: every actor keeps where it was, and nothing is shown until it is asked for.

```foundation
fn Renew(&s Scene) void
```

#### `Ring`

```foundation
fn Ring(&c Clay, bone i32, paint u32, at Vec3, axis Vec3, r f64, s f64, soft f64) void
```

#### `Sculpt`

/ Turns the pieces on the table into triangles, as fine as `step`, and clears the pieces.

```foundation
fn Sculpt(&c Clay, low Vec3, high Vec3, size f64) void
```

#### `Seal`

/ Ends a part of the world, so that it is drawn only when somebody can see it.

```foundation
fn Seal(&s Scene, &c Clay) void
```

#### `Sees`

/ Whether light gets from one place to another.

```foundation
fn Sees(&s Scene, from Vec3, to Vec3) bool
```

#### `Settle`

/ Tells that an actor has just come from elsewhere, so it does not seem to fly there.

```foundation
fn Settle(&s Scene, actor usize) void
```

#### `Shine`

/ Adds a light for this frame. It has no shadow, so it should stay in the open.

```foundation
fn Shine(&s Scene, at Vec3, color Vec3, reach f64) void
```

#### `Ship`

/ Sends the world to the graphics card and clears the table.

```foundation
fn Ship(&s Scene, &c Clay) void
```

#### `Show`

/ Draws one frame of a scene.

```foundation
fn Show(&t Stage, &s Scene) void
```

#### `Slab`

/ A box of the world: drawn, and in the way of people and light.

```foundation
fn Slab(&s Scene, &c Clay, at Vec3, half Vec3, paint u32, step f64) usize
```

#### `Small`

```foundation
extern c fn Small(value usize) u32
```

#### `Sort`

/ Sorts the boxes into cells, so that a ray looks at few of them.

```foundation
fn Sort(&s Scene) void
```

#### `Spot`

```foundation
fn Spot(&c Clay, at Vec3, normal Vec3, open f64, paint u32, rig u32) usize
```

#### `Stain`

/ Colors what lies in a ball, with a torn edge. Soft is how far the edge fades, and wet makes it shine from zero to one.

```foundation
fn Stain(&c Clay, paint u32, at Vec3, r f64, soft f64, wet f64) void
```

#### `Stamp`

/ Leaves a stain that stays. Out points away from the surface.

```foundation
fn Stamp(&s Scene, kind i32, at Vec3, out Vec3, size f64, turn f64, seed f64, alpha f64) void
```

#### `Steer`

/ Moves a person out of the walls. The feet are at `at`, and `tall` is how much of them can hit something.

```foundation
fn Steer(&s Scene, at Vec3, r f64, tall f64) Vec3
```

#### `Still`

```foundation
fn Still() Rigid
```

#### `Streak`

/ Shows something that is drawn out along a way, as a drop that falls. The way is half of its length.

```foundation
fn Streak(&s Scene, at Vec3, way Vec3, color Vec3, alpha f64, size f64, kind i32) void
```

#### `Trace`

```foundation
fn Trace(&c Clay, a usize, b usize, d usize) void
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

#### `Wide`

```foundation
extern c fn Wide(value u32) usize
```

#### `Widen`

```foundation
extern c fn Widen(value f32) f64
```
