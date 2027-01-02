# Foundation API Reference

## Package `strata.studio`

### Types

#### `Body`

Something that falls. It turns around its middle.

```foundation
struct Body
```

Fields:

- `Thing usize`
- `Kind i32`
- `Half Vec3`
- `Middle Vec3`

  From the origin of the thing to its middle, in its own axes.
- `At Vec3`
- `Frame Rigid`
- `Speed Vec3`
- `Spin Vec3`
- `Weight f64`
- `Loose Vec3`

  One over how hard it is to turn around each of its axes.
- `Still f64`

#### `Cast`

Makes a shape and keeps its corners.
A shape of the list, ready to be shown, and the corners of the box around it.

```foundation
struct Cast
```

Fields:

- `Mesh i32`
- `Low Vec3`
- `High Vec3`

#### `Desk`

What the components of the panels work on. The host owns both for the whole program.

```foundation
struct Desk
```

Fields:

- `Room *Studio`
- `Scene *Scene`

#### `Kit`

What the hand does, and what the controls remember between two frames. Every control has a number of its own.

```foundation
struct Kit
```

Fields:

- `Paper Paper`
- `Wide f64`
- `High f64`
- `X f64`
- `Y f64`
- `MoveX f64`
- `MoveY f64`
- `Wheel f64`
- `Down bool`

  Left button, or a finger: held, went down and went up in this frame.
- `Press bool`
- `Release bool`
- `Twice bool`
- `Shift bool`
- `Command bool`
- `Alt bool`
- `Touch bool`
- `Seconds f64`
- `Clock f64`
- `Held i32`

  The control that holds the hand, the one that takes the keys and the one below the hand.
- `Focus i32`
- `Over i32`
- `FromX f64`
- `FromY f64`
- `Start f64`
- `Dragged bool`
- `Draft Words`

  The name or the number that is being written, and whether somebody changed it already.
- `Typed [256]i32`

  The letters that the page sends.
- `TypedCount usize`
- `Amount f64`
- `Wrote bool`
- `Fresh bool`

  The hand has just come to the field, which chooses all of its text.
- `Escape bool`

  The writing ends without a change.
- `Low [2]f64`

  Controls take the hand only inside this box.
- `High2 [2]f64`
- `Popup i32`

  The open menu or picker: whose it is, its place, and whether it is being drawn now.
- `PopupBox [4]f64`
- `OwnerBox [4]f64`
- `Inside bool`
- `Fades [512]f64`
- `Cursor i32`
- `Number f64`

  What the control that was used last has now.
- `Color Vec3`
- `DropCode i32`

  What was let go over the picture, and where. Carried tells that the hand brought it there.
- `DropX f64`
- `DropY f64`
- `Carried bool`
- `Pairs [64]i32`
- `Tip Words`
- `TipOwner i32`
- `TipSince f64`
- `Board *void`

  The components of the panels, and where they are. See board.fn.
- `Frame *void`
- `Quiet bool`

  Whether the panels answer something now, which is not a frame of its own.
- `Taking bool`

  Whether the hand goes down now, whether the last component was taken by it, and whether one lies under it.
- `Grabbed bool`
- `Covered bool`
- `Writing bool`

  Whether somebody writes in the last component, the one that wants to be written in, and whether an arrow changed a number.
- `Wants i32`
- `Stepped bool`
- `Last [4]f64`

  The place of the last component, and of the one that the keyboard is on.
- `Ring bool`
- `Followed bool`
- `RingBox [4]f64`

#### `Line`

One line of a text: its first word, the numbers behind it and the words behind it.

```foundation
struct Line
```

Fields:

- `Head Words`
- `Rest Words`
- `Numbers [40]f64`
- `Count usize`
- `End i32`

  0 is a line, 1 is the end of the text.

#### `Moment`

A moment of the film: the value that something has at a time. Tracks: 0 place, 1 turn, 2 size, 3 color, 4 strength or view and 5 the
camera that is on from then.

```foundation
struct Moment
```

Fields:

- `Thing i32`
- `Track i32`
- `Time f64`
- `Value Vec3`
- `Ease i32`

  0 is smooth, 1 moves evenly and 2 jumps.

#### `Moulds`

The shapes that can be put into a scene, with their corners for the hand to find them.

```foundation
struct Moulds
```

Fields:

- `Mesh [32]i32`
- `Low [32]Vec3`
- `High [32]Vec3`
- `First [32]usize`
- `From [32]usize`
- `Used [32]usize`
- `Points *f64`

  Room for 120000 corners of three numbers and for 400000 numbers of corners. The host owns both.
- `Order *u32`
- `PointCount usize`
- `OrderCount usize`

#### `Play`

The game while it runs.

```foundation
struct Play
```

Fields:

- `Walls [700]Wall`
- `WallCount usize`
- `Old [700]Rigid`
- `Bodies [64]Body`
- `BodyCount usize`
- `At Vec3`

  The feet of the player.
- `Speed Vec3`
- `Yaw f64`
- `Pitch f64`
- `Facing f64`

  Where the body of the player looks, and how fast it goes.
- `Pace f64`
- `Walked f64`
- `Ground bool`
- `Air f64`
- `Wanted f64`
- `Clock f64`
- `Taken i32`
- `Total i32`
- `Falls i32`
- `Won i32`

  0 plays and 1 has won.
- `Note Words`
- `NoteAt f64`
- `Hurt f64`
- `MoveX f64`
- `MoveY f64`
- `Jump bool`
- `Gone [400]i32`
- `Open [400]f64`
- `Chase [400]Vec3`
- `Eye Vec3`
- `Rest f64`
- `Sparks [120]Spark`
- `SparkNext usize`

#### `Project`

Everything that a project saves.

```foundation
struct Project
```

Fields:

- `Things [400]Thing`
- `Count usize`
- `Next i32`
- `Moments [2400]Moment`
- `MomentCount usize`
- `Name Words`
- `Long f64`

  Length of the film in seconds.
- `High f64`

  The sun: degrees above the ground and around it, and how strong it is.
- `Around f64`
- `Sun f64`
- `Fog f64`
- `FogColor Vec3`
- `Bright f64`

  Zero lets the picture find how bright it should be.
- `Behind i32`

  The player: 0 sees with the eyes, 1 is seen from behind.
- `Speed f64`
- `Leap f64`

#### `Spark`

```foundation
struct Spark
```

Fields:

- `At Vec3`
- `Speed Vec3`
- `Color Vec3`
- `Life f64`

#### `Still`

What has moved since the last frame counts only in the next one, not while the components answer.

```foundation
struct Still
```

Fields:

- `MoveX f64`
- `MoveY f64`
- `Wheel f64`
- `Seconds f64`
- `Press bool`
- `Release bool`

#### `Studio`

The whole program. The host owns one, and the rooms that it points to.

```foundation
struct Studio
```

Fields:

- `Kit Kit`
- `Doc Project`
- `Shown Project`

  The project at the moment of the film that is seen, or in the game that runs.
- `Moulds Moulds`
- `Past *Project`

  Room for 40 projects: the ones that undo and redo go back to.
- `PastCount usize`
- `PastAt usize`
- `Changed bool`
- `Version i32`

  Goes up with every change, so that the page knows when to save.
- `Marks [400]i32`
- `MarkCount usize`
- `Main i32`
- `Tool i32`

  0 selects, 1 moves, 2 turns and 3 sizes.
- `Snap bool`
- `Local bool`
- `Grid bool`
- `Eye Vec3`
- `Yaw f64`
- `Pitch f64`
- `Far f64`
- `Through i32`

  The camera of the scene that is looked through, 0 for the free view, or -1 for the camera that is on in the film.
- `View [4]f64`

  The box of the picture in the window: left, top, width and height.
- `ViewWide i32`
- `ViewHigh i32`
- `Share f64`
- `Last [400]Rigid`
- `LastId [400]i32`
- `Clay *Clay`

  Where the boxes around the shapes are. The host owns it.
- `Met Vec3`

  Where the piece that the hand met last stands in the film in code.
- `Heart [400][4]f64`

  The middle of each marked part of the film in code, and how far it reaches.
- `Pieces [400]f64`

  How many pieces of each part the film shows.
- `Grip i32`

  What the hand pulls in the picture: 0 nothing, 1 to 3 an axis, 4 to 6 a plane, 7 the middle and 8 a box around things.
- `GripOver i32`
- `GripStart Vec3`
- `GripValue f64`
- `Pulled Project`
- `Orbit i32`
- `Keys [6]bool`
- `Time f64`
- `Rolling bool`
- `Loop bool`
- `Moment i32`
- `FilmOpen bool`
- `FilmTop f64`
- `LeftTab i32`
- `LeftTop f64`
- `TreeTop f64`
- `SideTop f64`
- `SideLong f64`
- `Rename i32`
- `Bring i32`

  What is pulled out of the library: a kind times 100 with its shape, or 1000 and a material.
- `Moving i32`

  The thing whose row is pulled in the list.
- `PhoneTab i32`
- `Small bool`
- `Toast Words`
- `ToastAt f64`
- `Rows [400]i32`
- `Depths [400]i32`
- `RowCount usize`
- `Wish i32`

  What the page should do: 1 new, 2 open, 3 save to a file, 4 export the game, 5 record the film, 6 full window, 7 take the hand
  and 8 let it go.
- `Mode i32`

  0 edits, 1 plays the game and 2 shows the film alone.
- `Alone i32`

  1 for a page that has only the game.
- `Play Play`
- `Look i32`

  How the picture is shown: 0 is finished, and the others are the ones of Bare in a scene.
- `Flat i32`

  Zero for a view with depth, one for a view without: far things are as large as near ones.
- `Seen [400]i32`
- `Reel i32`

  1 when the editor was built with a film in code, and where its parts are now.
- `Mid [400]Vec3`

#### `Thing`

One thing of a scene. Kinds: 0 a group, 1 a shape, 2 a lamp, 3 a camera, 4 where the player starts and 5 smoke or fire.

```foundation
struct Thing
```

Fields:

- `Id i32`
- `Parent i32`

  The thing that carries it, or 0.
- `Kind i32`
- `Shape i32`
- `Material i32`
- `Role i32`

  What it does while the game runs. See roleName.
- `Hidden i32`
- `Locked i32`
- `Folded i32`
- `Name Words`
- `At Vec3`
- `Turn Vec3`

  Degrees around the three axes.
- `Size Vec3`
- `Color Vec3`
- `Rough f64`
- `Metal f64`

  Share of metal, from zero to one.
- `Coat f64`
- `Glow f64`

  How much light it gives by itself.
- `Strong f64`

  A lamp: how strong it is and how far it reaches. A camera: how many degrees it sees from top to foot.
- `Reach f64`
- `Way Vec3`

  Numbers for the role: a way in meters, how fast, and how much it counts.
- `Pace f64`
- `Worth f64`
- `Alone i32`

  1 when it stands for one piece of a part of the film in code: the one that the film shows at Way.

#### `Wall`

A piece of a thing that stops people and bodies. Kind 0 is a box, 1 a ball and 2 a ramp that climbs towards its back.

```foundation
struct Wall
```

Fields:

- `Thing usize`
- `Kind i32`
- `Frame Rigid`

  The three axes without stretch, and the middle.
- `Half Vec3`
- `Before Rigid`

  How it moved since the step before.
- `Role i32`
- `Body i32`

  The body that it belongs to, or -1.

#### `Words`

A short text that can be edited: the numbers of its letters.

```foundation
struct Words
```

Fields:

- `Codes [40]i32`
- `Count usize`

### Functions

#### `Alone`

Runs the game alone, as in a page that was exported.

```foundation
extern c fn Alone(st *Studio) void
```

#### `Film`

Shows the film alone in the whole window from its start.

```foundation
extern c fn Film(st *Studio) void
```

#### `Fly`

Keys that fly: forward, back, left, right, up and down.

```foundation
extern c fn Fly(st *Studio, which i32, down i32) void
```

#### `Frame`

```foundation
extern c fn Frame(st *Studio, s *Scene, t *Stage, seconds f64) void
```

#### `Hand`

```foundation
extern c fn Hand(st *Studio, x f64, y f64) void
```

#### `Held`

```foundation
extern c fn Held(st *Studio, shift_ i32, command i32, alt i32) void
```

#### `Key`

Keys that do something at once. See the page for their numbers.

```foundation
extern c fn Key(st *Studio, which i32) void
```

#### `Land`

The hand comes to a place without a way from the last one.

```foundation
extern c fn Land(st *Studio, x f64, y f64, touch_ i32) void
```

#### `Letter`

Adds a letter to the text that Strike takes.

```foundation
extern c fn Letter(st *Studio, code i32) void
```

#### `Load`

Reads the project from the text of the host. Returns 0 when it is none, and then nothing has changed.

```foundation
extern c fn Load(st *Studio, l *Line) i32
```

#### `Move`

What moves the player: a way from -1 to 1, how far the hand turned the view, and whether to jump.

```foundation
extern c fn Move(st *Studio, x f64, y f64, turn f64, lift f64, jump i32) void
```

#### `Pinch`

Two fingers move the picture and pull it closer.

```foundation
extern c fn Pinch(st *Studio, s *Scene, dx f64, dy f64, closer f64) void
```

#### `Press`

Buttons: 0 left or a finger, 1 middle and 2 right.

```foundation
extern c fn Press(st *Studio, which i32, down i32, twice i32) void
```

#### `Row`

What a game in code reads of a thing: its kind, shape and material as web.Solid counts them, whether it is hidden, its frame, its color, how rough it is, its metal,
its varnish, how it glows, how strong it is, how far it reaches and its turn. Returns 0 after the last one.

```foundation
extern c fn Row(st *Studio, which i32, into *f64) i32
```

#### `Save`

Writes the project into the text of the host.

```foundation
extern c fn Save(st *Studio) void
```

#### `Shape`

Makes a shape of the list. It takes the place of what lies on the table.

```foundation
fn Shape(&c Clay, which i32) Cast
```

#### `Shapes`

How many shapes the list has. A game that adds what somebody built in the editor makes them with Shape.

```foundation
fn Shapes() i32
```

#### `Shoot`

Opens the film in code: a camera for each of its shots, and a thing for each part that can be moved.

```foundation
extern c fn Shoot(st *Studio, s *Scene) void
```

#### `Size`

The size of the window in units, how many pixels are in one, and the share of them that is drawn.

```foundation
extern c fn Size(st *Studio, w f64, h f64, scale f64, share f64) void
```

#### `Start`

Prepares the engine, the shapes and the first scene.

```foundation
extern c fn Start(st *Studio, s *Scene, t *Stage, c *Clay, size i32) void
```

#### `Strike`

Takes the letters as the name of a key that goes down (0) or up (1), or as a text that somebody writes (2). Returns one when the
panels used it.

```foundation
extern c fn Strike(st *Studio, kind i32) i32
```

#### `Tell`

0 the version of the project, 1 the pointer to show, 2 whether a text is typed, 3 what runs, 4 how many things there are, 5 how many
are marked, 6 the last one that was marked, 7 steps that undo has, 8 whether the player has won, 9 what they took, 10 falls, 11 to 13
where they are, 14 the time of the film, 15 its moments, 16 whether there is smoke, 17 whether the film runs,
18 how long the game has run and 19 whether the keyboard is on a part of the panels.

```foundation
extern c fn Tell(st *Studio, what i32) f64
```

#### `Told`

```foundation
extern c fn Told(st *Studio, which i32) void
```

#### `Wheel`

```foundation
extern c fn Wheel(st *Studio, by f64) void
```

#### `Wish`

What the page should do now, once.

```foundation
extern c fn Wish(st *Studio) i32
```
