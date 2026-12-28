# Foundation API Reference

## Package `strata.graph`

### Types

#### `Build`

/ The result of compiling: a program without problems, or the list of problems.

```foundation
struct Build
```

Fields:

- `Program Program`
- `Problems Vec<Problem>`

#### `Catalog`

/ The node types that a program offers to its graphs.

```foundation
struct Catalog
```

##### Methods

###### `AddAction`

/ Adds a node that runs in order and asks the host for the numbered action.

```foundation
fn AddAction(&self, name String, code i32, pins String) void
```

###### `AddEvent`

/ Adds an event that the program fires by name. The pins are its outputs without the flow pin.

```foundation
fn AddEvent(&self, name String, pins String) void
```

###### `AddValue`

/ Adds a node that asks the host for values whenever another node reads them.

```foundation
fn AddValue(&self, name String, code i32, pins String) void
```

###### `At`

```foundation
fn At(self, index i32) Design
```

###### `Find`

```foundation
fn Find(self, name String) Option<Design>
```

###### `Len`

```foundation
fn Len(self) i32
```

#### `Cell`

```foundation
struct Cell
```

Implements: `Cloner<Cell>`.

Fields:

- `Name String`
- `Kind PinKind`
- `Index i32`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Cell
```

#### `Constant`

/ The value typed into an input pin without a wire.

```foundation
struct Constant
```

Implements: `Cloner<Constant>`.

Fields:

- `Node i32`
- `Pin String`
- `Value String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Constant
```

#### `Design`

/ A node type with its pins.

```foundation
struct Design
```

Implements: `Cloner<Design>`.

Fields:

- `Name String`
- `Role Role`
- `Code i32`
- `Pins Vec<Pin>`
- `Taken i32`

  / Registers used by the input pins.
- `Given i32`

  / Registers used by the output pins.

##### Methods

###### `Clone`

```foundation
fn Clone(self) Design
```

###### `Find`

```foundation
fn Find(self, name String, output bool) i32
```

###### `Has`

```foundation
fn Has(self, kind PinKind, output bool) bool
```

#### `Document`

/ An editable graph. Node identifiers stay the same for the life of the file.

```foundation
struct Document
```

Fields:

- `Nodes Vec<Node>`
- `Links Vec<Link>`
- `Constants Vec<Constant>`
- `Variables Vec<Variable>`
- `Functions Vec<Function>`

##### Methods

###### `AddFunction`

/ Adds a function without inputs and outputs, with its first and last node, and returns the name.

```foundation
fn AddFunction(&self, catalog Catalog) String
```

###### `AddNode`

/ Adds a node and returns its identifier.

```foundation
fn AddNode(&self, kind String, scope String, x f64, y f64) i32
```

###### `AddVariable`

/ Adds a number with a free name and returns the name.

```foundation
fn AddVariable(&self) String
```

###### `Connect`

/ Connects two pins. A value input and a flow output hold one wire, so the earlier wire goes away.

```foundation
fn Connect(&self, catalog Catalog, from i32, out String, to i32, into String) Result<void, String>
```

###### `Constant`

```foundation
fn Constant(self, node i32, pin String) Option<String>
```

###### `Design`

/ Finds the node type, including those made by variables and functions of this graph.

```foundation
fn Design(self, catalog Catalog, node Node) Option<Design>
```

###### `Disconnect`

```foundation
fn Disconnect(&self, to i32, into String) bool
```

###### `Encode`

/ Writes the graph as text. The values of a node follow it, so that a change stays in one place.

```foundation
fn Encode(self) String
```

###### `Function`

```foundation
fn Function(self, name String) Option<Function>
```

###### `IndexOf`

```foundation
fn IndexOf(self, id i32) i32
```

###### `MoveNode`

```foundation
fn MoveNode(&self, id i32, x f64, y f64) bool
```

###### `RemoveFunction`

/ Removes a function that nothing calls, with the nodes inside it.

```foundation
fn RemoveFunction(&self, name String) Result<void, String>
```

###### `RemoveNode`

/ Removes a node with its wires and values.

```foundation
fn RemoveNode(&self, id i32) bool
```

###### `RemoveVariable`

/ Removes a variable that no node uses.

```foundation
fn RemoveVariable(&self, name String) Result<void, String>
```

###### `RenameFunction`

/ Renames a function together with its nodes and its calls.

```foundation
fn RenameFunction(&self, old String, fresh String) Result<void, String>
```

###### `RenameVariable`

/ Renames a variable together with the nodes that read and write it.

```foundation
fn RenameVariable(&self, old String, fresh String) Result<void, String>
```

###### `Save`

```foundation
fn Save(self, path String) bool
```

###### `SetConstant`

/ Sets the value of an input. A known value keeps its place in the file.

```foundation
fn SetConstant(&self, node i32, pin String, value String) void
```

###### `SetPins`

/ Changes the inputs and outputs of a function, written as "a:number > b:flag". Wires that no longer fit are removed.

```foundation
fn SetPins(&self, catalog Catalog, name String, pins String) Result<void, String>
```

###### `SetVariable`

/ Sets the first value of a variable.

```foundation
fn SetVariable(&self, name String, value String) bool
```

###### `SetVariableKind`

/ Changes the type of a variable and clears its value. Wires that no longer fit are removed.

```foundation
fn SetVariableKind(&self, catalog Catalog, name String, kind PinKind) bool
```

###### `Source`

/ Finds the wire that ends at an input pin.

```foundation
fn Source(self, node i32, pin String) Option<Link>
```

###### `Target`

/ Finds the first wire that starts at an output pin.

```foundation
fn Target(self, node i32, pin String) Option<Link>
```

###### `Variable`

```foundation
fn Variable(self, name String) Option<Variable>
```

#### `Entry`

```foundation
struct Entry
```

Implements: `Cloner<Entry>`.

Fields:

- `Event String`
- `Address i32`
- `Output i32`

  / First register for the values of the event.
- `Count i32`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Entry
```

#### `Function`

/ A reusable subgraph with typed inputs and outputs, written like the pins of a node type.

```foundation
struct Function
```

Implements: `Cloner<Function>`.

Fields:

- `Name String`
- `Pins String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Function
```

#### `Link`

/ A wire from an output pin to an input pin.

```foundation
struct Link
```

Implements: `Cloner<Link>`.

Fields:

- `From i32`
- `Out String`
- `To i32`
- `In String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Link
```

#### `Machine`

/ Runs one instance of a graph with its own variables.

```foundation
struct Machine
```

Fields:

- `Faults Vec<Problem>`

  / Problems found while running.
- `Log Vec<String>`

##### Methods

###### `Clock`

```foundation
fn Clock(self) f64
```

###### `Fire`

/ Fires an event at once. Values fill its outputs in order.

```foundation
fn Fire(&self, &host Host, event String, values [12]f64) void
```

###### `PausedAt`

/ Node where execution stopped, or zero while running.

```foundation
fn PausedAt(self) i32
```

###### `Resume`

/ Goes on after a breakpoint.

```foundation
fn Resume(&self, &host Host) void
```

###### `SetBreakpoint`

```foundation
fn SetBreakpoint(&self, node i32, enabled bool) void
```

###### `SetVariable`

/ Changes a variable from outside, for example for the properties of a placed object.

```foundation
fn SetVariable(&self, name String, part i32, value f64) bool
```

###### `Step`

/ Runs one node after a breakpoint and stops again.

```foundation
fn Step(&self, &host Host) void
```

###### `TakeVisited`

/ Nodes that ran since the last call.

```foundation
fn TakeVisited(&self) Vec<i32>
```

###### `Tick`

/ Advances time, wakes sleeping events and fires event.tick.

```foundation
fn Tick(&self, &host Host, seconds f64) void
```

###### `Variable`

/ Reads a variable, or part of a vector.

```foundation
fn Variable(self, name String, part i32) Option<f64>
```

###### `Waiting`

/ Events that sleep or wait at a breakpoint.

```foundation
fn Waiting(self) i32
```

###### `Watch`

/ Shows the last value of a pin as text.

```foundation
fn Watch(self, node i32, pin String, output bool) Option<String>
```

#### `Node`

/ A placed node. Scope is the function that holds it, or empty for the event graph.

```foundation
struct Node
```

Implements: `Cloner<Node>`.

Fields:

- `Id i32`
- `Kind String`
- `Scope String`
- `X f64`
- `Y f64`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Node
```

#### `Pin`

/ A pin of a node type. Offset counts registers from the first pin on the same side.

```foundation
struct Pin
```

Implements: `Cloner<Pin>`.

Fields:

- `Name String`
- `Kind PinKind`
- `Output bool`
- `Offset i32`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Pin
```

#### `Problem`

/ A problem in a graph. Node and pin say where it is; node zero means the whole file.

```foundation
struct Problem
```

Implements: `Cloner<Problem>`.

Fields:

- `Node i32`
- `Pin String`
- `Message String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Problem
```

###### `Text`

```foundation
fn Text(self) String
```

#### `Program`

/ A graph ready to run. It does not refer to the document.

```foundation
struct Program
```

##### Methods

###### `Len`

/ Number of instructions.

```foundation
fn Len(self) i32
```

#### `Reply`

/ The answer of the host. Failure stops the event and is shown on the node.

```foundation
struct Reply
```

Fields:

- `Values [12]f64`
- `Failure String`

#### `Request`

/ What a graph asks of its host. Text holds the first text input.

```foundation
struct Request
```

Fields:

- `Code i32`
- `Values [12]f64`
- `Text String`
- `Node i32 = 0`

  / Node that asks.

#### `Routine`

/ A compiled function, or the event graph at index zero.

```foundation
struct Routine
```

Implements: `Cloner<Routine>`.

Fields:

- `Name String`
- `Address i32`
- `Origin i32`

  / First cell of this routine in the table of watched values.
- `Size i32`
- `Input i32`

  / First register of the inputs and how many there are.
- `Taken i32`
- `Result i32`

  / First register of the results and how many there are.
- `Given i32`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Routine
```

#### `Shape`

/ The registers that a host operation uses. Text is the position of its first text input, or -1.

```foundation
struct Shape
```

Implements: `Cloner<Shape>`.

Fields:

- `Code i32`
- `Taken i32`
- `Given i32`
- `Text i32`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Shape
```

#### `Slot`

/ Where the last value of a pin is kept.

```foundation
struct Slot
```

Implements: `Cloner<Slot>`.

Fields:

- `Node i32`
- `Pin String`
- `Kind PinKind`
- `Output bool`
- `Cell i32`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Slot
```

#### `Variable`

/ A variable of the graph. Every running graph has its own copy.

```foundation
struct Variable
```

Implements: `Cloner<Variable>`.

Fields:

- `Name String`
- `Kind PinKind`
- `Value String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) Variable
```

### Enums

#### `Op`

/ Instructions of a compiled graph. Each takes four numbers: the operation and three operands.

```foundation
enum Op
```

Variants:

- `Done`

  / Ends the current block.
- `Mark`

  / Marks the start of node A.
- `Jump`

  / Continues at A.
- `Unless`

  / Continues at B when register A is false.
- `Block`

  / Runs the block at A, then goes on.
- `Constant`

  / Stores constant B in register A.
- `Move`

  / Copies register B to register A.
- `Load`

  / Copies variable cell B to register A.
- `Store`

  / Copies register B to variable cell A.
- `Call`

  / Runs function A with inputs at B and outputs at C.
- `Leave`

  / Leaves the current function.
- `Run`

  / Runs operation A with inputs at B and outputs at C.
- `Wait`

  / Sleeps for the seconds in register A.
- `Next`

  / Adds one to register A.
- `Less`

  / Sets register A to whether register B is less than register C.

#### `PinKind`

/ The type of a pin. Flow pins carry execution, the others carry values.

```foundation
enum PinKind
```

Variants:

- `Flow`
- `Number`
- `Flag`
- `Object`
- `Text`
- `Vector`

#### `Role`

/ How the compiler treats a node type.

```foundation
enum Role
```

Variants:

- `Event`
- `Action`
- `Value`
- `Branch`
- `Sequence`
- `Count`
- `While`
- `Wait`
- `Enter`
- `Leave`
- `Call`
- `Get`
- `Set`
- `Note`

### Contracts

#### `Host`

/ Gives a graph access to the game that runs it.

```foundation
contract Host
```

Methods:

##### `Answer`

```foundation
fn Answer(&self, request Request) Reply
```

### Functions

#### `Accept`

```foundation
fn Accept() Reply
```

#### `Compile`

/ Compiles a graph. Every problem names its node and pin.

```foundation
fn Compile(document Document, catalog Catalog) Build
```

#### `Decode`

/ Reads a graph file. Wrong wires and types are left to Compile, which can name the node.

```foundation
fn Decode(source String) Result<Document, Problem>
```

#### `EmptyCatalog`

/ Makes a catalog without any node types, for graphs that are not games.

```foundation
fn EmptyCatalog() Catalog
```

#### `Idle`

/ Prepares a compiled graph. Fire event.start to begin.
/ A machine without a program. It takes the place of another one while that runs.

```foundation
fn Idle() Machine
```

#### `KindName`

/ Name of a pin type as written in files.

```foundation
fn KindName(kind PinKind) String
```

#### `Load`

```foundation
fn Load(path String) Result<Document, Problem>
```

#### `NewCatalog`

/ Makes a catalog with the node types that need no host. Host codes start at zero.

```foundation
fn NewCatalog() Catalog
```

#### `NewDocument`

```foundation
fn NewDocument() Document
```

#### `NewMachine`

```foundation
fn NewMachine($program Program) Machine
```

#### `NextKind`

/ The type after this one, for a control that goes through all of them.

```foundation
fn NextKind(kind PinKind) PinKind
```

#### `NoValues`

```foundation
fn NoValues() [12]f64
```

#### `Refuse`

```foundation
fn Refuse(reason String) Reply
```

#### `ValidName`

/ Accepts lowercase letters, digits, dots, dashes and underscores, at most 48 bytes.

```foundation
fn ValidName(name String) bool
```
