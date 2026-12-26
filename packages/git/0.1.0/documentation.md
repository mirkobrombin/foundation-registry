# Foundation API Reference

## Package `git`

### Types

#### `Change`

A file that is not the same in two versions.

```foundation
struct Change
```

Fields:

- `Path String`

  Holds the path of the file.
- `Old Option<Item>`

  Holds what it was. A new file was nothing.
- `New Option<Item>`

  Holds what it is now. A removed file is nothing.

#### `Commit`

A version of all files.

```foundation
struct Commit
```

Fields:

- `Id String`

  Holds its own name. It counts for nothing when a commit is written.
- `Tree String`

  Holds the name of the folder with all files.
- `Parents Vec<String>`

  Holds the names of the commits before it. The first one has none, and a
  merge has several. In a repository that was cloned without all its
  history, the oldest ones have none either.
- `Author Person`

  Tells who made the change.
- `Committer Person`

  Tells who put it into the repository.
- `Headers Vec<Header>`

  Holds what else stands in it.
- `Message String`

  Holds the message as UTF-8, whatever it was written in.

##### Methods

###### `Parent`

Returns the first commit before it, if it has one.

```foundation
fn Parent(self) Option<String>
```

###### `Title`

Returns the first line of the message.

```foundation
fn Title(self) String
```

#### `Header`

Something else that a commit or a tag tells, such as `gpgsig`.

```foundation
struct Header
```

Fields:

- `Name String`

  Holds the name.
- `Value String`

  Holds the value, which can have several lines.

#### `Item`

A file in a folder.

```foundation
struct Item
```

Fields:

- `Name String`

  Holds the name. `List` and `Changes` give whole paths instead.
- `Mode u64`

  Tells what it is, as `FileMode` and the others return it.
- `Id String`

  Holds the name of its object.

##### Methods

###### `Copy`

Returns the same again.

```foundation
fn Copy(self) Item
```

###### `IsFolder`

Tells whether this is a folder.

```foundation
fn IsFolder(self) bool
```

#### `Object`

An object as it is stored.

```foundation
struct Object
```

Fields:

- `Kind Kind`

  Tells what it is.
- `Data Octets`

  Holds all of it, without the line that stands before it in a file.

##### Methods

###### `Copy`

Returns the same again.

```foundation
fn Copy(self) Object
```

#### `Person`

Who did something, and when.

```foundation
struct Person
```

Fields:

- `Name String`

  Holds the name.
- `Email String`

  Holds the address.
- `Time i64`

  Holds the seconds since 1970.
- `Zone String`

  Holds how far the clock of the person was from UTC, such as `+0100`.

##### Methods

###### `Copy`

Returns the same again.

```foundation
fn Copy(self) Person
```

#### `Ref`

A name for an object, such as `refs/heads/main`.

```foundation
struct Ref
```

Fields:

- `Name String`

  Holds the whole name.
- `Id String`

  Holds the name of the object.

#### `Repo`

A repository on this computer. Clone nothing of it: give each task one of
its own, for several can work on the same folder.

```foundation
struct Repo
```

Fields:

- `Folder String`

  Holds the folder with the files of git, which is mostly `.git`.
- `Work Option<String>`

  Holds the folder where the files are that people work on. A bare
  repository has none.
- `Limit usize`

  Counts the bytes that an object may have. It is 1 GiB at first.

##### Methods

###### `Blob`

Returns what a file holds, by the name of its blob.

```foundation
fn Blob(&self, id String) Result<Octets, Error>
```

###### `Changes`

Returns the files that are not the same in two versions, in the order of
their paths. Each version is a commit, a tag or a tree. A file that got
another name was removed and is new.

```foundation
fn Changes(&self, old String, fresh String) Result<Vec<Change>, Error>
```

###### `Check`

Reads an object again and tells whether it still has its own name.

```foundation
fn Check(&self, id String) Result<bool, Error>
```

###### `Commit`

Returns a commit by its whole name.

```foundation
fn Commit(&self, id String) Result<Commit, Error>
```

###### `Find`

Finds a file or a folder by its path, in a commit, a tag or a tree. This
and all others that go through versions take any name that `Resolve`
knows.

```foundation
fn Find(&self, id String, path String) Result<Item, Error>
```

###### `Has`

Tells whether there is an object with this whole name.

```foundation
fn Has(&self, id String) Result<bool, Error>
```

###### `Head`

Tells where the repository is right now.

```foundation
fn Head(self) Result<Head, Error>
```

###### `History`

Returns a walk through the history of a commit.

```foundation
fn History(&self, id String) Result<Walk, Error>
```

###### `IsBefore`

Tells whether a commit is the other one or somewhere before it.

```foundation
fn IsBefore(&self, old String, fresh String) Result<bool, Error>
```

###### `List`

Returns all files in a commit, a tag or a tree, with their whole paths
and without the folders.

```foundation
fn List(&self, id String) Result<Vec<Item>, Error>
```

###### `MergeBases`

Returns the last commits that two histories have in common. Mostly there
is one. After merges across each other there can be several, and there
are none when the histories have nothing to do with each other.

```foundation
fn MergeBases(&self, left String, right String) Result<Vec<String>, Error>
```

###### `Object`

Returns an object by its whole name.

```foundation
fn Object(&self, id String) Result<Object, Error>
```

###### `Put`

Puts a file into a version of all files, and returns the name of the new
tree. Folders that do not exist yet are made. The version is a commit, a
tag or a tree, or an empty text for nothing at all.

```foundation
fn Put(&self, id String, path String, mode u64, blob String) Result<String, Error>
```

###### `Read`

Returns what a file held in a commit, a tag or a tree.

```foundation
fn Read(&self, id String, path String) Result<Octets, Error>
```

###### `Record`

Makes a commit on top of a reference such as `HEAD`, lets the reference
stand for it, and returns its name. When there is no commit yet, this is
the first one. When someone else was faster, this fails with `Moved`.

```foundation
fn Record(&self, name String, tree String, person Person, message String) Result<String, Error>
```

###### `Ref`

Returns the name of the object that a reference stands for, by its whole
name.

```foundation
fn Ref(self, name String) Result<String, Error>
```

###### `Refs`

Returns the references whose names begin like this, in order. All
branches begin with `refs/heads/`, all tags with `refs/tags/`, and those
of others with `refs/remotes/`.

```foundation
fn Refs(self, start String) Result<Vec<Ref>, Error>
```

###### `RemoveRef`

Removes a reference. The objects stay.

```foundation
fn RemoveRef(self, name String, before Before) Result<void, Error>
```

###### `Resolve`

Returns the name of the object that somebody means. It knows whole names
and their first digits, `HEAD`, branches, tags and other references, and
what can stand behind them: `~2`, `^2`, `^{commit}`, and `:` with the
path of a file.

```foundation
fn Resolve(&self, name String) Result<String, Error>
```

###### `SetHead`

Tells the repository where it is. The files that people work on stay as
they are.

```foundation
fn SetHead(self, head Head) Result<void, Error>
```

###### `SetRef`

Lets a reference stand for an object. Its whole name is given, such as
`refs/heads/main`. For `HEAD` this changes the branch that it is on. A
branch can only stand for a commit.

```foundation
fn SetRef(&self, name String, id String, before Before) Result<void, Error>
```

###### `Setting`

Returns a setting of this repository, such as `remote.origin.url`. The
settings of the user and the computer are not looked at.

```foundation
fn Setting(self, name String) Option<String>
```

###### `Tag`

Returns a tag by the name of its object. A tag without a message has no
object of its own.

```foundation
fn Tag(&self, id String) Result<Tag, Error>
```

###### `Tree`

Returns the files in a folder, by the name of its tree.

```foundation
fn Tree(&self, id String) Result<Vec<Item>, Error>
```

###### `Without`

Takes a file or a folder out of a version of all files, and returns the
name of the new tree. Folders that have nothing left in them go too.

```foundation
fn Without(&self, id String, path String) Result<String, Error>
```

###### `Write`

Stores an object and returns its name. One that is there already is not
written again.

```foundation
fn Write(&self, kind Kind, data Octets) Result<String, Error>
```

###### `WriteBlob`

Stores what a file holds, and returns the name of the blob.

```foundation
fn WriteBlob(&self, data Octets) Result<String, Error>
```

###### `WriteCommit`

Stores a commit and returns its name. No branch knows of it until
`SetRef` is called.

```foundation
fn WriteCommit(&self, commit Commit) Result<String, Error>
```

###### `WriteTag`

Stores a tag with a message, and returns the name of its object. No
reference knows of it until `SetRef` is called.

```foundation
fn WriteTag(&self, tag Tag) Result<String, Error>
```

###### `WriteTree`

Stores a folder, and returns the name of the tree. The items can come in
any order.

```foundation
fn WriteTree(&self, items Vec<Item>) Result<String, Error>
```

#### `Tag`

A name for an object, with a message.

```foundation
struct Tag
```

Fields:

- `Target String`

  Holds the name of the object that it stands for.
- `Kind Kind`

  Tells what kind of object that is.
- `Name String`

  Holds the name of the tag.
- `Tagger Option<Person>`

  Tells who made it. Very old ones do not know.
- `Message String`

  Holds the message, and the signature behind it.

#### `Walk`

Goes through history, from the newest commits to the oldest.

```foundation
struct Walk
```

##### Methods

###### `Add`

Goes on from another commit too.

```foundation
fn Add(&self, &from Repo, id String) Result<void, Error>
```

###### `Hide`

Leaves out a commit and all before it. Do this first, for it does not
take back what waits already. It looks at the whole history of it.

```foundation
fn Hide(&self, &from Repo, id String) Result<void, Error>
```

###### `Next`

Returns the next commit, or nothing when there are no more. The one that
was made last comes first. When the clocks were wrong, a commit can come
before one that was built on it.

```foundation
fn Next(&self, &from Repo) Result<Option<Commit>, Error>
```

### Enums

#### `Before`

Tells what a reference must be before it is changed, so that nobody undoes
what someone else did in the meantime.

```foundation
enum Before
```

Variants:

- `Anything`

  It can be anything.
- `Nothing`

  It must not exist.
- `Id(id String)`

  It must stand for this object.

#### `Error`

Tells why something did not work.

```foundation
enum Error
```

Variants:

- `NoRepository(path String)`

  There is no repository in the folder given.
- `Missing(name String)`

  There is no object, reference or file with this name.
- `Ambiguous(name String)`

  Several objects begin with these digits.
- `OtherKind(name String)`

  The object is of another kind than the one asked for.
- `Damaged(name String)`

  A file of the repository is not as it should be.
- `Unknown(name String)`

  The repository uses something that is not known here.
- `TooLarge(name String)`

  The object is larger than `Limit` allows.
- `BadName(name String)`

  The name cannot be used for a reference or a file.
- `Moved(name String)`

  Someone else has changed the reference in the meantime.
- `Busy(name String)`

  Someone else is changing it right now. When nobody is, then a program
  has left its file with the ending `.lock`.
- `Failed(path String)`

  The file could not be read or written.

#### `Head`

Where a repository is right now.

```foundation
enum Head
```

Variants:

- `Branch(name String)`

  It is on a branch. The branch has no commit yet when `Resolve` does not
  find `HEAD`.
- `Detached(id String)`

  It is on a commit without a branch.

#### `Kind`

The kinds of objects.

```foundation
enum Kind
```

Variants:

- `Commit`

  A version of all files, with those before it.
- `Tree`

  A folder.
- `Blob`

  What a file holds.
- `Tag`

  A name for another object, with a message.

### Functions

#### `Discover`

Opens the repository that a folder belongs to: its own, or that of the next
one above it that has one.

```foundation
fn Discover(path String) Result<Repo, Error>
```

#### `FileMode`

Holds the mode of a plain file.

```foundation
fn FileMode() u64
```

#### `FolderMode`

Holds the mode of a folder.

```foundation
fn FolderMode() u64
```

#### `IdOf`

Returns the name that an object has, which is made from what it holds.

```foundation
fn IdOf(kind Kind, data Octets) String
```

#### `Init`

Makes a new repository in a folder, for a branch that has no commits yet. A
bare one holds only the files of git. A repository that is there already is
opened as it is.

```foundation
fn Init(path String, branch String, isBare bool) Result<Repo, Error>
```

#### `IsId`

Tells whether a text is a whole name of an object: 40 small hex digits.

```foundation
fn IsId(value String) bool
```

#### `IsRefName`

Tells whether a text can be the whole name of a reference. It has at least
one slash in it, or is one of the names in big letters such as `HEAD`.

```foundation
fn IsRefName(name String) bool
```

#### `LinkMode`

Holds the mode of a link, whose blob holds where it leads to.

```foundation
fn LinkMode() u64
```

#### `ModuleMode`

Holds the mode of a submodule, which names a commit of another repository.

```foundation
fn ModuleMode() u64
```

#### `NewItem`

Makes an item to write it in a tree.

```foundation
fn NewItem(name String, mode u64, id String) Item
```

#### `NewWalk`

Makes a walk that begins nowhere yet.

```foundation
fn NewWalk() Walk
```

#### `Open`

Opens the repository of a folder: one with `.git` in it, a worktree or
submodule, or a bare one.

```foundation
fn Open(path String) Result<Repo, Error>
```

#### `ProgramMode`

Holds the mode of a file that can be run.

```foundation
fn ProgramMode() u64
```

#### `Reason`

Returns an error in words.

```foundation
fn Reason(error Error) String
```
