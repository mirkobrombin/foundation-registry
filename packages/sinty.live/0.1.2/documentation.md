# Foundation API Reference

## Package `sinty.live`

### Types

#### `LivePeer`

```foundation
struct LivePeer
```

Implements: `Handle<LivePeer>`.

##### Methods

###### `Agent`

```foundation
fn Agent(self) bool
```

###### `Clone`

```foundation
fn Clone(self) LivePeer
```

###### `Color`

```foundation
fn Color(self) String
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IdValue`

```foundation
fn IdValue(self) String
```

###### `Info`

```foundation
fn Info(self) Object
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Owner`

```foundation
fn Owner(self) String
```

###### `Same`

```foundation
fn Same(self, other LivePeer) bool
```

###### `Seen`

```foundation
fn Seen(self) i64
```

###### `SetAgent`

```foundation
fn SetAgent(self, value bool) void
```

###### `SetColor`

```foundation
fn SetColor(self, value String) void
```

###### `SetIdValue`

```foundation
fn SetIdValue(self, value String) void
```

###### `SetInfo`

```foundation
fn SetInfo(self, value Object) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetOwner`

```foundation
fn SetOwner(self, value String) void
```

###### `SetSeen`

```foundation
fn SetSeen(self, value i64) void
```

#### `LiveSession`

```foundation
struct LiveSession
```

Implements: `Handle<LiveSession>`.

##### Methods

###### `AgentArrived`

```foundation
fn AgentArrived(self) void
```

###### `AgentDeparted`

```foundation
fn AgentDeparted(self) void
```

###### `AgentId`

```foundation
fn AgentId(self) String
```

###### `AgentJoinedId`

```foundation
fn AgentJoinedId(self) i32
```

###### `AgentLeftId`

```foundation
fn AgentLeftId(self) i32
```

###### `AgentPresenceJson`

```foundation
fn AgentPresenceJson(self) Object
```

###### `Broadcast`

```foundation
fn Broadcast(self, o Object, except Option<String>) void
```

###### `Clone`

```foundation
fn Clone(self) LiveSession
```

###### `CollabEndedId`

```foundation
fn CollabEndedId(self) u64
```

###### `CollabHosting`

```foundation
fn CollabHosting(self) bool
```

###### `CollabJoinedId`

```foundation
fn CollabJoinedId(self) u64
```

###### `CollabLink`

```foundation
fn CollabLink(self, stateValue Object, kind String, title String) Result<String, Fault>
```

###### `CollabRawId`

```foundation
fn CollabRawId(self) u64
```

###### `CollabSent`

```foundation
fn CollabSent(self) i32
```

###### `CollabSession`

```foundation
fn CollabSession(self) String
```

###### `CollabUnwire`

```foundation
fn CollabUnwire(self) void
```

###### `CollabWire`

```foundation
fn CollabWire(self, session String) void
```

###### `Color`

```foundation
fn Color(self) String
```

###### `CurrentState`

```foundation
fn CurrentState(self) Object
```

###### `DisconnectHandler`

```foundation
fn DisconnectHandler(self, id u64) void
```

###### `DropPeer`

```foundation
fn DropPeer(self, id String) void
```

###### `EmitEnded`

```foundation
fn EmitEnded(self, reason String) void
```

###### `EmitMessage`

```foundation
fn EmitMessage(self, o Object) void
```

###### `EmitPeerJoined`

```foundation
fn EmitPeerJoined(self, p LivePeer) void
```

###### `EmitPeerLeft`

```foundation
fn EmitPeerLeft(self, p LivePeer) void
```

###### `EmitPeersChanged`

```foundation
fn EmitPeersChanged(self) void
```

###### `EmitStateRequested`

```foundation
fn EmitStateRequested(self) void
```

###### `EmitWelcome`

```foundation
fn EmitWelcome(self, stateValue Object) void
```

###### `Fingerprint`

```foundation
fn Fingerprint(self) String
```

###### `Folder`

```foundation
fn Folder(self) String
```

###### `ForgetEnded`

```foundation
fn ForgetEnded(self, id u64) void
```

###### `ForgetMessage`

```foundation
fn ForgetMessage(self, id u64) void
```

###### `ForgetPeerJoined`

```foundation
fn ForgetPeerJoined(self, id u64) void
```

###### `ForgetPeerLeft`

```foundation
fn ForgetPeerLeft(self, id u64) void
```

###### `ForgetPeersChanged`

```foundation
fn ForgetPeersChanged(self, id u64) void
```

###### `ForgetStateRequested`

```foundation
fn ForgetStateRequested(self, id u64) void
```

###### `ForgetWelcome`

```foundation
fn ForgetWelcome(self, id u64) void
```

###### `Handle`

```foundation
fn Handle(self, o Object) void
```

###### `Host`

```foundation
fn Host(self, stateValue Object, port u32, address Option<String>) Result<bool, Fault>
```

###### `HostCollab`

```foundation
fn HostCollab(self, stateValue Object, person Person, kind String, title String) Result<bool, Fault>
```

###### `HostSecure`

```foundation
fn HostSecure(self, stateValue Object, port u32, address Option<String>) Result<bool, Fault>
```

###### `Id`

```foundation
fn Id(self) u64
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Join`

```foundation
fn Join(self, link String) Result<bool, Fault>
```

###### `JoinCollab`

```foundation
fn JoinCollab(self, session String, snapshot String) void
```

###### `Leave`

```foundation
fn Leave(self) void
```

###### `Link`

```foundation
fn Link(self) String
```

###### `ListNames`

```foundation
fn ListNames(self) List<String>
```

###### `Mode`

```foundation
fn Mode(self) LiveMode
```

###### `MyId`

```foundation
fn MyId(self) String
```

###### `MyPresence`

```foundation
fn MyPresence(self) Object
```

###### `Name`

```foundation
fn Name(self) String
```

###### `NextId`

```foundation
fn NextId(self) i32
```

###### `OnEnded`

```foundation
fn OnEnded(self, $handler fn(String) void) u64
```

###### `OnMessage`

```foundation
fn OnMessage(self, $handler fn(Object) void) u64
```

###### `OnPeerJoined`

```foundation
fn OnPeerJoined(self, $handler fn(LivePeer) void) u64
```

###### `OnPeerLeft`

```foundation
fn OnPeerLeft(self, $handler fn(LivePeer) void) u64
```

###### `OnPeersChanged`

```foundation
fn OnPeersChanged(self, $handler fn() void) u64
```

###### `OnSocket`

```foundation
fn OnSocket(self, conn Connection) void
```

###### `OnStateRequested`

```foundation
fn OnStateRequested(self, $handler fn() void) u64
```

###### `OnWelcome`

```foundation
fn OnWelcome(self, $handler fn(Object) void) u64
```

###### `Path`

```foundation
fn Path(self) String
```

###### `Peers`

```foundation
fn Peers(self) Map<String, LivePeer>
```

###### `Poll`

```foundation
fn Poll(self) void
```

###### `PollId`

```foundation
fn PollId(self) u32
```

###### `Presence`

```foundation
fn Presence(self, info Object) void
```

###### `PresenceJson`

```foundation
fn PresenceJson(self, id String, nm String, colValue String, info Object) Object
```

###### `Processed`

```foundation
fn Processed(self) Set<String>
```

###### `PublishState`

```foundation
fn PublishState(self, stateValue Object) void
```

###### `ReadFile`

```foundation
fn ReadFile(self, n String) Object
```

###### `ReadPresence`

```foundation
fn ReadPresence(self, o Object, ownValue bool) void
```

###### `Same`

```foundation
fn Same(self, other LiveSession) bool
```

###### `Scheme`

```foundation
fn Scheme(self) String
```

###### `Secure`

```foundation
fn Secure(self) bool
```

###### `Send`

```foundation
fn Send(self, o Object) void
```

###### `SendBye`

```foundation
fn SendBye(self, id String) void
```

###### `SendPresence`

```foundation
fn SendPresence(self, o Object, id String) void
```

###### `Seq`

```foundation
fn Seq(self) i32
```

###### `Server`

```foundation
fn Server(self) Server
```

###### `SetAgentJoinedId`

```foundation
fn SetAgentJoinedId(self, value i32) void
```

###### `SetAgentLeftId`

```foundation
fn SetAgentLeftId(self, value i32) void
```

###### `SetCollabEndedId`

```foundation
fn SetCollabEndedId(self, value u64) void
```

###### `SetCollabHosting`

```foundation
fn SetCollabHosting(self, value bool) void
```

###### `SetCollabJoinedId`

```foundation
fn SetCollabJoinedId(self, value u64) void
```

###### `SetCollabRawId`

```foundation
fn SetCollabRawId(self, value u64) void
```

###### `SetCollabSent`

```foundation
fn SetCollabSent(self, value i32) void
```

###### `SetCollabSession`

```foundation
fn SetCollabSession(self, value String) void
```

###### `SetColor`

```foundation
fn SetColor(self, value String) void
```

###### `SetCurrentState`

```foundation
fn SetCurrentState(self, value Object) void
```

###### `SetFingerprint`

```foundation
fn SetFingerprint(self, value String) void
```

###### `SetFolder`

```foundation
fn SetFolder(self, value String) void
```

###### `SetLink`

```foundation
fn SetLink(self, value String) void
```

###### `SetMode`

```foundation
fn SetMode(self, value LiveMode) void
```

###### `SetMyId`

```foundation
fn SetMyId(self, value String) void
```

###### `SetMyPresence`

```foundation
fn SetMyPresence(self, value Object) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetNextId`

```foundation
fn SetNextId(self, value i32) void
```

###### `SetPath`

```foundation
fn SetPath(self, value String) void
```

###### `SetPeers`

```foundation
fn SetPeers(self, value Map<String, LivePeer>) void
```

###### `SetPollId`

```foundation
fn SetPollId(self, value u32) void
```

###### `SetProcessed`

```foundation
fn SetProcessed(self, value Set<String>) void
```

###### `SetScheme`

```foundation
fn SetScheme(self, value String) void
```

###### `SetSecure`

```foundation
fn SetSecure(self, value bool) void
```

###### `SetSeq`

```foundation
fn SetSeq(self, value i32) void
```

###### `SetServer`

```foundation
fn SetServer(self, value Server) void
```

###### `SetSockets`

```foundation
fn SetSockets(self, value Map<String, Connection>) void
```

###### `SetToken`

```foundation
fn SetToken(self, value String) void
```

###### `SetWs`

```foundation
fn SetWs(self, value Connection) void
```

###### `Sockets`

```foundation
fn Sockets(self) Map<String, Connection>
```

###### `StartFolder`

```foundation
fn StartFolder(self, dir String, stateValue Object) Result<bool, Fault>
```

###### `Token`

```foundation
fn Token(self) String
```

###### `WriteFile`

```foundation
fn WriteFile(self, n String, o Object) void
```

###### `Ws`

```foundation
fn Ws(self) Connection
```

#### `SharedDocument`

/ A JSON document that several people edit at the same time.

```foundation
struct SharedDocument
```

Implements: `Handle<SharedDocument>`.

##### Methods

###### `Active`

/ Tells whether the document is shared now.

```foundation
fn Active(self) bool
```

###### `Changed`

/ Tells that this person changed the document; the others get it in a moment.

```foundation
fn Changed(self) void
```

###### `Clone`

/ Returns another owner of the same document.

```foundation
fn Clone(self) SharedDocument
```

###### `Ended`

/ Tells whether the session is over.

```foundation
fn Ended(self) bool
```

###### `Hosting`

/ Tells whether this person started the session.

```foundation
fn Hosting(self) bool
```

###### `Id`

/ Returns a number of its own for every document.

```foundation
fn Id(self) u64
```

###### `IsNull`

/ Tells whether there is no document.

```foundation
fn IsNull(self) bool
```

###### `Join`

/ Joins the document of another person.

```foundation
fn Join(self, session String, snapshot String, from String) void
```

###### `Rebase`

/ Returns a state of the undo list with what other people changed since.

```foundation
fn Rebase(self, older String) String
```

###### `Remember`

/ Notes when a state for the undo list was taken.

```foundation
fn Remember(self, older String) void
```

###### `Same`

/ Tells whether both are the same document.

```foundation
fn Same(self, other SharedDocument) bool
```

###### `Session`

/ Returns the session that carries the changes.

```foundation
fn Session(self) LiveSession
```

###### `Share`

/ Asks who should work on the document and invites them, or makes a link.

```foundation
fn Share(self, anchor WidgetRef) void
```

###### `Stop`

/ Leaves the session; the document stays as it is.

```foundation
fn Stop(self) void
```

#### `SharedDocumentHooks`

/ What an app does for a document it shares.
/
/ The functions live as long as the sharing, so they capture weak references to
/ the window.

```foundation
struct SharedDocumentHooks
```

Fields:

- `Read fn() String`

  / Returns the document as JSON.
- `Write fn(String) Result<bool, Fault>`

  / Shows a document that other people changed.
- `Title fn() String`

  / Returns the title of the document.
- `Busy fn() bool`

  / Tells whether an edit is going on, such as a drag.
- `Claim fn(i32) void`

  / Raises the number that new ids start from.
- `Tell fn(String) void`

  / Tells the person something.

### Enums

#### `LiveMode`

```foundation
enum LiveMode
```

Variants:

- `Host`
- `Guest`
- `Folder`
- `Collab`

### Functions

#### `AddWorkTogether`

/ Adds the button that shares the document of a window, when this system can share.
/
/ The function returns the shared document of the window, made anew when the last
/ one ended, or a null one when no document is open.

```foundation
fn AddWorkTogether(window AppWindow, $document fn() SharedDocument) Option<WidgetRef>
```

#### `CloseInvitations`

/ Stops taking invitations.

```foundation
fn CloseInvitations() void
```

#### `JoinTree`

/ Joins the values of a shared document in one JSON document.
/
/ The paths in alone come from current, the document of this person. Entries that
/ no order names go after the others.

```foundation
fn JoinTree(units Map<String, String>, current String, alone List<String>) String
```

#### `LiveModeOf`

/ Returns the value with a number, or the first one.

```foundation
fn LiveModeOf(value i32) LiveMode
```

#### `LiveSessionCertificateFingerprint`

```foundation
fn LiveSessionCertificateFingerprint(cert Certificate) String
```

#### `LiveSessionDecode`

```foundation
fn LiveSessionDecode(data Octets) Object
```

#### `LiveSessionDecodeText`

```foundation
fn LiveSessionDecodeText(text String) Object
```

#### `LiveSessionEncode`

```foundation
fn LiveSessionEncode(o Object) String
```

#### `LiveSessionLanAddress`

/ Returns the address this computer has on its network.

```foundation
fn LiveSessionLanAddress() String
```

#### `LiveSessionLinkFingerprint`

```foundation
fn LiveSessionLinkFingerprint(link String) String
```

#### `LiveSessionParseLink`

```foundation
fn LiveSessionParseLink(link String, scheme String, path String, &url String, &key String) bool
```

#### `LiveSessionStamp`

```foundation
fn LiveSessionStamp() String
```

#### `NewLivePeer`

```foundation
fn NewLivePeer() LivePeer
```

#### `NewLiveSession`

```foundation
fn NewLiveSession(name String, scheme String, path String) LiveSession
```

#### `NewSharedDocument`

/ Makes a document ready to be shared or joined.
/
/ The kind names what is shared, such as "Artwork", and the scheme the links of
/ a session. The root members named in alone belong to each person: the active
/ page, the next id.

```foundation
fn NewSharedDocument(kind String, scheme String, alone List<String>, $hooks SharedDocumentHooks) SharedDocument
```

#### `NoLivePeer`

```foundation
fn NoLivePeer() LivePeer
```

#### `NoLiveSession`

```foundation
fn NoLiveSession() LiveSession
```

#### `NoSharedDocument`

/ Returns the missing document.

```foundation
fn NoSharedDocument() SharedDocument
```

#### `RebaseTree`

/ Puts the changes other people made in an older state of a document.

```foundation
fn RebaseTree(older String, changes Map<String, Option<String>>, alone List<String>) String
```

#### `ServeInvitations`

/ Takes the invitations to documents of a kind, at the object the capability file names.
/
/ The handler gets the session, the state of the document and who invited; it
/ opens a window and joins.

```foundation
fn ServeInvitations(host AppHost, kind String, path String, $join fn(String, String, String) void) void
```

#### `SplitTree`

/ Splits a JSON document in the values that people can change at the same time.
/
/ The members of the document and of the objects in it are values of their own.
/ A list whose entries all have an id gives one value for its order and one for
/ each entry, at any depth. The paths in alone belong to each person and are left
/ out: "view/zoom", or "sheets/*/next" for a member of every entry of a list.

```foundation
fn SplitTree(source String, alone List<String>) Map<String, String>
```
