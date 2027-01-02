# Foundation API Reference

## Package `strata.play`

### Types

#### `Being`

An entity that a graph made, or the player, as the editor lists it.

```foundation
struct Being
```

Implements: `Cloner<Being>`.

Fields:

- `Entity i32`
- `Name String`
- `Kind String`
- `Node i32`

  Node that made the entity, or 0.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Being
```

#### `Board`

The menu while somebody uses it.

```foundation
struct Board
```

##### Methods

###### `Begin`

Takes the menu as it is now.

```foundation
fn Begin(&self, menu Menu, full bool) void
```

###### `Menu`

```foundation
fn Menu(self) Menu
```

###### `Order`

```foundation
fn Order(self) Order
```

###### `Point`

The pointer is at a place of the panel.

```foundation
fn Point(&self, x f64, y f64, press bool) void
```

###### `Walk`

Moves the choice and starts again at the other end, or presses it.

```foundation
fn Walk(&self, way Way) void
```

#### `Director`

The world of a running graph. It answers the nodes and collects what the screen and the speakers need.

```foundation
struct Director
```

Implements: `Host`.

Fields:

- `World World`
- `Player i32`
- `Driven bool = true`

  Whether the player has no pilot and follows the controls.
- `Time f64 = 0.0`
- `Timing bool = false`
- `Message String = ""`
- `Shown f64 = 0.0`

  Seconds for which the message stays.
- `Label String = ""`
- `Count f64 = 0.0`
- `Total f64 = 0.0`
- `Restart bool = false`
- `Rank f64 = 0.0`

  Place in a race and number of cars, or zero for none.
- `Field f64 = 0.0`
- `Shots Vec<Shot>`

  Camera moves of the project, the one that runs now or -1, and its time.
- `Paints Vec<String>`

  Names of the materials in the order of their numbers.
- `Shapes Vec<Shape>`

  Models of the project in the order of their numbers.
- `Film i32 = -1`
- `FilmTime f64 = 0.0`

##### Methods

###### `Answer`

```foundation
fn Answer(&self, request Request) Reply
```

###### `Arrange`

Puts the objects of a scene in the world in place of the ones from before.

```foundation
fn Arrange(&self, scene Scene) void
```

###### `Beings`

Lists the player and the entities that the graph made.

```foundation
fn Beings(self) Vec<Being>
```

#### `Editor`

Edits a graph with the mouse: nodes, wires and values, with undo. It never touches the running game.

```foundation
struct Editor
```

Fields:

- `Open bool = false`
- `Building bool = true`

  The scene is shown instead of the graph.
- `Stage Placer`
- `Wish Wish = Wish.None`

  What the user asked of the running game in the last call of Handle.
- `Selected i32 = 0`
- `Notice String = ""`

  Why the last wire was refused, or the first problem of the graph.
- `Broken i32 = 0`
- `Dirty bool = false`
- `PanX f64 = 360.0`
- `PanY f64 = 150.0`
- `Zoom f64 = 1.0`
- `X f64 = 0.0`
- `Y f64 = 0.0`
- `Search bool = false`

  The search for a new node is open at this place.
- `Filter String = ""`
- `Field i32 = -1`

  Port whose value is being typed, or -1.
- `Entry String = ""`
- `Pull i32 = -1`

  Port from which a wire is being pulled, or -1.
- `Paint String = ""`

  Name of the shown material, or an empty text for the graph of the game.
- `Paints Vec<String>`

  Names of all materials.
- `Stale bool = false`

  The shown material changed since the session looked.

##### Methods

###### `Add`

Adds a node at a place in graph units and selects it.

```foundation
fn Add(&self, kind String, x f64, y f64) i32
```

###### `Connect`

Connects an output to an input. A refusal stays in Notice.

```foundation
fn Connect(&self, from i32, out String, to i32, into String) bool
```

###### `Enter`

Shows the events, or the inside of a function.

```foundation
fn Enter(&self, scope String) void
```

###### `Functions`

Names of the functions of the game graph, also while a material is shown.

```foundation
fn Functions(self) Vec<String>
```

###### `Handle`

Applies one frame of mouse and keyboard to the board.

```foundation
fn Handle(&self, hand Hand) void
```

###### `Offers`

Names of the nodes that the search offers for its text.

```foundation
fn Offers(self) Vec<String>
```

###### `Redo`

```foundation
fn Redo(&self) bool
```

###### `Remove`

```foundation
fn Remove(&self, node i32) bool
```

###### `Replace`

Takes the graph from a text and forgets the history.

```foundation
fn Replace(&self, source String) void
```

###### `Resting`

Whether the world waits and the free camera looks: in the scene and in materials.

```foundation
fn Resting(self) bool
```

###### `Reveal`

Brings a node to the middle and selects it.

```foundation
fn Reveal(&self, node i32, wide f64, high f64) void
```

###### `Scope`

```foundation
fn Scope(self) String
```

###### `SetValue`

```foundation
fn SetValue(&self, node i32, pin String, value String) void
```

###### `Show`

Shows the graph of the game for an empty name, or a material. The source is used when it was not open before.

```foundation
fn Show(&self, name String, source String) void
```

###### `Source`

```foundation
fn Source(self) String
```

###### `Typing`

Reports whether letters belong to a text field now.

```foundation
fn Typing(self) bool
```

###### `Undo`

```foundation
fn Undo(&self) bool
```

#### `Hand`

What the mouse and the keyboard did since the last frame, in units of the canvas.

```foundation
struct Hand
```

Fields:

- `X f64 = 0.0`
- `Y f64 = 0.0`
- `MoveX f64 = 0.0`
- `MoveY f64 = 0.0`
- `Wheel f64 = 0.0`
- `Down bool = false`

  Left button: held, went down and went up.
- `Press bool = false`
- `Release bool = false`
- `Middle bool = false`

  The middle button is held.
- `Menu bool = false`

  The right button went down.
- `Text String = ""`
- `Enter bool = false`
- `Escape bool = false`
- `Back bool = false`
- `Delete bool = false`
- `Undo bool = false`
- `Redo bool = false`
- `Save bool = false`
- `Play bool = false`
- `Break bool = false`
- `Step bool = false`
- `Copy bool = false`
- `Turn bool = false`

  The right button is held.
- `Ahead f64 = 0.0`

  Flight of the camera while the right button is held, from -1 to 1.
- `Side f64 = 0.0`
- `Rise f64 = 0.0`
- `Fast bool = false`
- `Seconds f64 = 0.0`

#### `Look`

The steps of a compiled material, eight numbers each.

```foundation
struct Look
```

Fields:

- `Steps Vec<f64>`

##### Methods

###### `Row`

```foundation
fn Row(self, row i32) [8]f64
```

###### `Rows`

```foundation
fn Rows(self) i32
```

#### `Mark`

Place, direction and lens of the camera at a time of a shot.

```foundation
struct Mark
```

Implements: `Cloner<Mark>`.

Fields:

- `Time f64`
- `Eye Vec3`
- `Yaw f64`
- `Tilt f64`
- `Lens f64 = 1.5`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Mark
```

###### `View`

```foundation
fn View(self) Camera
```

#### `Menu`

The menu beside the car. It stops the game while it is open.

```foundation
struct Menu
```

Fields:

- `Open bool = false`
- `First bool = false`

  The game has not been driven yet.
- `Garage bool = false`
- `Row i32 = 0`
- `Coat i32 = -1`

  Number of the chosen paint, or -1 for the paint of the graph.

##### Methods

###### `Back`

Goes back one page or closes the menu.

```foundation
fn Back(&self) Order
```

###### `Choose`

Carries out the chosen row.

```foundation
fn Choose(&self) Order
```

###### `Move`

Moves the choice and starts again at the other end.

```foundation
fn Move(&self, by i32) void
```

###### `Rows`

```foundation
fn Rows(self) i32
```

###### `Show`

```foundation
fn Show(&self) void
```

#### `Paint`

A material of a project: its name and its graph as text.

```foundation
struct Paint
```

Implements: `Cloner<Paint>`.

Fields:

- `Name String`
- `Source String`
- `Kept String = ""`

  The text in the file, or an empty text for a new material.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Paint
```

#### `Placer`

Edits the objects of a scene with a free camera, a list and a panel of properties, with undo.

```foundation
struct Placer
```

Fields:

- `Scene Scene`
- `Selected i32 = -1`

  Number of the selected object, or -1.
- `Notice String = ""`
- `Dirty bool = false`
- `Stale bool = false`

  The world shows an older state of the scene.
- `Eye Vec3 = math.Vec3 { X = 0.0 Y = 0.0 Z = 0.0 }`
- `Yaw f64 = 0.0`
- `Tilt f64 = -0.12`
- `Lens f64 = 1.5`
- `Shots Vec<Shot>`
- `Shot i32 = -1`

  Shot and mark in use, or -1, and the time of the playhead.
- `Mark i32 = -1`
- `Time f64 = 0.0`
- `Rolling bool = false`
- `Field i32 = -1`

  Property being typed, -2 for the name, -3 for the shot, -4 for the material, -5 for the model, or -1.
- `Entry String = ""`
- `Paints Vec<String>`

  Names of the materials that objects can use.
- `Shapes Vec<Shape>`
- `Beings Vec<Being>`

  Where the scene lies.
  Entities that the graph made, below the objects of the scene, and the boxes around them.
- `Boxes Vec<Extent>`
- `Chosen i32 = 0`

  Entity of the selected being, or 0.
- `Visit i32 = 0`

  Node that the editor should show, or 0.

##### Methods

###### `Add`

Adds an object on the ground at a place and selects it.

```foundation
fn Add(&self, kind String, x f64, z f64) void
```

###### `Begin`

Starts the free camera where the game looks from.

```foundation
fn Begin(&self, seen Camera) void
```

###### `Copy`

Adds a copy of the selected object beside it.

```foundation
fn Copy(&self) bool
```

###### `Handle`

Applies one frame of mouse and keyboard. Lengths are canvas units.

```foundation
fn Handle(&self, hand Hand, wide f64, high f64) void
```

###### `Redo`

```foundation
fn Redo(&self) bool
```

###### `Remove`

```foundation
fn Remove(&self) bool
```

###### `Replace`

Takes a scene and shots from their texts and forgets the history.

```foundation
fn Replace(&self, scene String, shots String) void
```

###### `Typing`

```foundation
fn Typing(self) bool
```

###### `Undo`

```foundation
fn Undo(&self) bool
```

###### `View`

The view of the free camera with the sky of the game.

```foundation
fn View(self) Camera
```

#### `Project`

A game folder: project.txt names the title, the graph and the start of the player.

```foundation
struct Project
```

Fields:

- `Title String = "Strata"`
- `Graph String = ""`
- `Scene String = ""`

  File of the scene, or an empty text.
- `Shots String = ""`

  File of the camera shots, or an empty text.
- `Materials String = ""`

  Folder of the materials, or an empty text.
- `Models String = ""`

  Folder of the models, or an empty text.
- `Z f64 = -300.0`
- `Lane f64 = 1.9`
- `Menu bool = false`

  The game begins with its menu.

#### `Property`

One number of an object: its limits, its value in a new object and how much a pixel of the mouse changes it.

```foundation
struct Property
```

Fields:

- `Name String`
- `Start f64`
- `Low f64`
- `High f64`
- `Pace f64`

#### `Scene`

Objects that a project puts into its world.

```foundation
struct Scene
```

Fields:

- `Things Vec<Thing>`

##### Methods

###### `Copy`

```foundation
fn Copy(self) Scene
```

###### `Encode`

```foundation
fn Encode(self) String
```

###### `Hills`

The hills of the scene, at most as many as the ground takes.

```foundation
fn Hills(self) Vec<Hill>
```

#### `Session`

A running project. It reads the graph again when the file changes.

```foundation
struct Session
```

Fields:

- `Director Director`
- `Machine Machine`
- `Project Project`
- `Problem String = ""`

  The last problem of the graph, or an empty text.
- `Scene Scene`

  The scene of the project as it runs and as it is in the file.
- `Shots Vec<Shot>`
- `Paints Vec<Paint>`
- `Shapes Vec<Shape>`
- `Still bool = false`

  The world waits while the scene is edited.
- `Menu Menu = Menu {}`
- `Leaving bool = false`

  The player chose to leave the game.
- `Breaks Vec<i32>`

  Nodes before which the graph stops.

##### Methods

###### `Continue`

Runs one node after a breakpoint, or everything that is left.

```foundation
fn Continue(&self, step bool) void
```

###### `Edit`

Runs one frame of the editor. Tab opens and closes it.

```foundation
fn Edit(&self, &app App, &editor Editor) void
```

###### `Keys`

Tells the graph about the keys that went down in this frame.

```foundation
fn Keys(&self, app App) void
```

###### `Play`

Starts again with another graph. A broken graph leaves the running one in place.

```foundation
fn Play(&self, source String) void
```

###### `Refresh`

Compiles the file again if somebody saved it. A broken graph leaves the running one in place.

```foundation
fn Refresh(&self) bool
```

###### `Restart`

Starts the world and the graph from the beginning.

```foundation
fn Restart(&self) void
```

###### `Show`

Draws one frame of the game with what the graph put on the screen.

```foundation
fn Show(&self, &app App, &editor Editor) void
```

###### `Source`

The graph as it is in the file.

```foundation
fn Source(self) String
```

###### `Step`

Advances the graph and the world. Steps count 120 to the second.

```foundation
fn Step(&self, controls Inputs, steps i32, seconds f64) void
```

###### `Stops`

Reports whether the graph stops before a node.

```foundation
fn Stops(self, node i32) bool
```

###### `Store`

Writes a graph to the file of the project and starts it.

```foundation
fn Store(&self, source String) bool
```

###### `StoreScene`

Writes the scene to its file. A project without one gets scene.txt.

```foundation
fn StoreScene(&self) bool
```

###### `StoreShots`

Writes the shots to their file.

```foundation
fn StoreShots(&self) bool
```

###### `ToggleBreak`

Adds or removes the breakpoint of a node.

```foundation
fn ToggleBreak(&self, node i32) void
```

###### `Warmth`

How recently a node ran, from one down to zero.

```foundation
fn Warmth(self, node i32) f64
```

#### `Shape`

A model of a project: the name of its file and its size in meters.

```foundation
struct Shape
```

Implements: `Cloner<Shape>`.

Fields:

- `Name String`
- `Size Vec3`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Shape
```

#### `Sheet`

The rows of the menu as components, so that the pointer, the arrows and Enter work as in any other menu.

```foundation
struct Sheet
```

Fields:

- `Menu Menu`
- `Full bool = false`

#### `Shot`

A camera move with its marks in the order of time.

```foundation
struct Shot
```

Implements: `Cloner<Shot>`.

Fields:

- `Name String`
- `Marks Vec<Mark>`

##### Methods

###### `At`

The camera at a time, on a smooth path through the marks. The first and the last mark hold outside.

```foundation
fn At(self, time f64) Option<Mark>
```

###### `Clone`

```foundation
fn Clone(self) Shot
```

###### `Length`

```foundation
fn Length(self) f64
```

###### `Put`

Adds a mark, or replaces the one at the same time. Returns its number.

```foundation
fn Put(&self, mark Mark) i32
```

#### `Thing`

An object of a scene. Values follow the order of property.

```foundation
struct Thing
```

Implements: `Cloner<Thing>`.

Fields:

- `Kind String`
- `Name String`
- `Material String = ""`

  Name of a material, or an empty text for the plain color.
- `Shape String = ""`

  Name of the model of a model object.
- `Values [17]f64`

##### Methods

###### `Center`

Center of the object on a ground with hills. Its height counts from the ground to its lower face.

```foundation
fn Center(self, land land) Vec3
```

###### `Clone`

```foundation
fn Clone(self) Thing
```

###### `Half`

Half of the size along the axes of the object.

```foundation
fn Half(self) Vec3
```

###### `Set`

```foundation
fn Set(&self, index i32, value f64) void
```

###### `Value`

```foundation
fn Value(self, index i32) f64
```

###### `Yaw`

```foundation
fn Yaw(self) f64
```

### Enums

#### `Grip`

```foundation
enum Grip
```

Variants:

- `None`
- `Pan`
- `Move`
- `Wire`

#### `Order`

What the player asked the menu for.

```foundation
enum Order
```

Variants:

- `None`
- `Drive`
- `Again`
- `Paint`
- `Screen`
- `Leave`

#### `Wish`

```foundation
enum Wish
```

Variants:

- `None`
- `Play`
- `Save`
- `Step`
- `Break`

### Functions

#### `Accent`

```foundation
fn Accent() Color
```

#### `Bake`

Turns a material graph into steps, or names the node that is wrong.

```foundation
fn Bake(document Document) Result<Look, Problem>
```

#### `Bearing`

Where a point lies for somebody at another one who looks along a turn: meters to the right and ahead.

```foundation
fn Bearing(from Vec3, turn f64, point Vec3) [2]f64
```

#### `Begin`

Starts a project. A problem in the graph is returned with its node.

```foundation
fn Begin(folder String) Result<Session, String>
```

#### `DecodeScene`

Reads a scene or names the first line that is wrong.

```foundation
fn DecodeScene(source String) Result<Scene, String>
```

#### `DecodeShots`

Reads camera moves or names the first line that is wrong.

```foundation
fn DecodeShots(source String) Result<Vec<Shot>, String>
```

#### `EncodeShots`

Writes camera moves as text.

```foundation
fn EncodeShots(shots Vec<Shot>) String
```

#### `Export`

Copies a project with the player and everything it needs into a new folder. The game there starts with play.

```foundation
fn Export(folder String, target String) Result<i32, String>
```

#### `NewBoard`

```foundation
fn NewBoard() Board
```

#### `NewDirector`

Makes the world in which a graph starts, with the car of the player where the project wants it.

```foundation
fn NewDirector(project Project) Director
```

#### `NewEditor`

Makes an editor for a graph.

```foundation
fn NewEditor(source String) Editor
```

#### `Nodes`

The node types that a graph can use to run a game.

```foundation
fn Nodes() Catalog
```

#### `Number`

Writes a number with up to three decimals.

```foundation
fn Number(value f64) String
```

#### `OpenProject`

Reads the folder of a game. Each line of project.txt has a name and a value.

```foundation
fn OpenProject(folder String) Result<Project, String>
```

#### `Prepare`

Compiles a graph for the valley or explains the first problem with its node.

```foundation
fn Prepare(source String) Result<Machine, String>
```

#### `PropertyCount`

```foundation
fn PropertyCount() i32
```

#### `Reach`

Reads the mouse and the keys for the editor.

```foundation
fn Reach(app App) Hand
```

#### `Surfaces`

The node types of a material. Codes are the operations of material.glsl.

```foundation
fn Surfaces() Catalog
```
