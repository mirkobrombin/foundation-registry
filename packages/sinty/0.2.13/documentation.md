# Foundation API Reference

## Package `sinty`

### Types

#### `AboutInfo`

Holds what the About dialog shows. Empty fields are left out.

```foundation
struct AboutInfo
```

Fields:

- `Name String`

  Holds the human-readable application name.
- `Icon String`

  Holds the icon name of the application.
- `Version String`

  Holds the version, such as "1.0.0".
- `Description String`

  Holds a one-line description of the application.
- `Website String`

  Holds the project website URI.
- `License String`

  Holds the human-readable license name.
- `Credits String`

  Holds a credits line, such as data providers.

#### `Account`

/ Singularity.Accounts.Account.

```foundation
struct Account
```

Implements: `Cloner<Account>`.

##### Methods

###### `Attention`

/ Account.attention.

```foundation
fn Attention(self) String
```

###### `Auth`

/ Account.auth.

```foundation
fn Auth(self) String
```

###### `Clone`

```foundation
fn Clone(self) Account
```

###### `DisconnectChanged`

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `DisplayName`

/ Account.display_name.

```foundation
fn DisplayName(self) String
```

###### `ForgetTokens`

```foundation
fn ForgetTokens(self) void
```

###### `GetCredentials`

/ Account.get_credentials.

```foundation
fn GetCredentials(self, capability AccountsCapability, refresh bool, $done fn(Result<AccountsCredentials, String>) void) void
```

###### `GetEndpoint`

/ Account.get_endpoint.

```foundation
fn GetEndpoint(self, key String) Option<String>
```

###### `GetEndpointKeys`

/ Account.get_endpoint_keys.

```foundation
fn GetEndpointKeys(self) Vec<String>
```

###### `GetGraphMailCredentials`

/ Account.get_graph_mail_credentials.

```foundation
fn GetGraphMailCredentials(self, refresh bool, $done fn(Result<AccountsCredentials, String>) void) void
```

###### `GetSupported`

/ Account.get_supported.

```foundation
fn GetSupported(self) Vec<AccountsCapability>
```

###### `HasCapability`

/ Account.has_capability.

```foundation
fn HasCapability(self, capability AccountsCapability) bool
```

###### `Healthy`

/ Account.healthy.

```foundation
fn Healthy(self) bool
```

###### `IconName`

/ Account.icon_name.

```foundation
fn IconName(self) String
```

###### `Id`

/ Account.id.

```foundation
fn Id(self) String
```

###### `Identity`

/ Account.identity.

```foundation
fn Identity(self) String
```

###### `OnChanged`

/ Account.changed.

```foundation
fn OnChanged(self, $handler fn() void) i32
```

###### `Provider`

/ Account.provider.

```foundation
fn Provider(self) String
```

###### `ProviderName`

/ Account.provider_name.

```foundation
fn ProviderName(self) String
```

###### `ReportProblem`

/ Account.report_problem.

```foundation
fn ReportProblem(self, capability AccountsCapability, reason String, $done fn() void) void
```

###### `Server`

/ Account.server.

```foundation
fn Server(self) String
```

###### `StepUp`

/ Account.step_up.

```foundation
fn StepUp(self, acr String, $done fn(Result<void, String>) void) void
```

###### `Supports`

/ Account.supports.

```foundation
fn Supports(self, capability AccountsCapability) bool
```

###### `SymbolicIconName`

/ Account.symbolic_icon_name.

```foundation
fn SymbolicIconName(self) String
```

#### `AccountAnswer`

/ The answer to an account request, whatever its status.

```foundation
struct AccountAnswer
```

Fields:

- `Answer HttpAnswer`
- `Url String`

  / Address that answered, after redirects.

##### Methods

###### `StepUpAcr`

/ Returns the assurance level the server asks a new confirmation for: none when it asks nothing, empty when it names no level.

```foundation
fn StepUpAcr(self) Option<String>
```

#### `AccountClient`

/ Sends requests on behalf of one capability of an account: adds its credentials, retries once with a
/ fresh token, follows redirects for every method and keeps credentials on the original host only.

```foundation
struct AccountClient
```

Implements: `Cloner<AccountClient>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) AccountClient
```

###### `Send`

/ Sends a request and hands over the answer whatever its status; rejected credentials are a problem.

```foundation
fn Send(self, $call HttpCall, $done fn(Result<AccountAnswer, AccountProblem>) void) void
```

#### `AccountProblem`

/ The failure of an account request.

```foundation
struct AccountProblem
```

Fields:

- `Kind AccountProblemKind`
- `Message String`

#### `AccountsCredentials`

/ Singularity.Accounts.AccountCredentials.

```foundation
struct AccountsCredentials
```

Fields:

- `Username String`
- `Secret String`
- `Mechanism String`

##### Methods

###### `AuthorizationHeader`

/ AccountCredentials.authorization_header.

```foundation
fn AuthorizationHeader(self) Option<String>
```

###### `IsToken`

/ AccountCredentials.is_token.

```foundation
fn IsToken(self) bool
```

###### `Xoauth2Response`

/ AccountCredentials.xoauth2_response.

```foundation
fn Xoauth2Response(self) String
```

#### `AccountsManager`

/ Singularity.Accounts.Manager.

```foundation
struct AccountsManager
```

##### Methods

###### `AddAccount`

/ Manager.add_account.

```foundation
fn AddAccount(self, provider String, settings Map<String>, secret String, $done fn(Result<String, String>) void) void
```

###### `Available`

/ Manager.available.

```foundation
fn Available(self) bool
```

###### `BeginSignIn`

/ Manager.begin_sign_in.

```foundation
fn BeginSignIn(self, provider String, settings Map<String>, $done fn(String, String, String) void) void
```

###### `CancelSignIn`

/ Manager.cancel_sign_in.

```foundation
fn CancelSignIn(self, flowId String) void
```

###### `CompleteSignIn`

/ Manager.complete_sign_in.

```foundation
fn CompleteSignIn(self, flowId String, address String, $done fn(String) void) void
```

###### `DisconnectAccountAdded`

```foundation
fn DisconnectAccountAdded(self, id i32) void
```

###### `DisconnectAccountChanged`

```foundation
fn DisconnectAccountChanged(self, id i32) void
```

###### `DisconnectAccountRemoved`

```foundation
fn DisconnectAccountRemoved(self, id i32) void
```

###### `DisconnectNeedsAttention`

```foundation
fn DisconnectNeedsAttention(self, id i32) void
```

###### `DisconnectReloaded`

```foundation
fn DisconnectReloaded(self, id i32) void
```

###### `DisconnectSignInFinished`

```foundation
fn DisconnectSignInFinished(self, id i32) void
```

###### `DisconnectSignInWindowClosed`

```foundation
fn DisconnectSignInWindowClosed(self, id i32) void
```

###### `GetAccount`

/ Manager.get_account.

```foundation
fn GetAccount(self, id String) Option<Account>
```

###### `GetAccounts`

/ Manager.get_accounts.

```foundation
fn GetAccounts(self) Vec<Account>
```

###### `GetAccountsFor`

/ Manager.get_accounts_for.

```foundation
fn GetAccountsFor(self, capability AccountsCapability) Vec<Account>
```

###### `LastError`

/ Manager.last_error.

```foundation
fn LastError(self) String
```

###### `ListProviders`

/ Manager.list_providers.

```foundation
fn ListProviders(self, $done fn(Result<Vec<AccountsProviderInfo>, String>) void) void
```

###### `Load`

/ Manager.load.

```foundation
fn Load(self, $done fn() void) void
```

###### `OnAccountAdded`

/ Manager.account_added.

```foundation
fn OnAccountAdded(self, $handler fn(Account) void) i32
```

###### `OnAccountChanged`

/ Manager.account_changed.

```foundation
fn OnAccountChanged(self, $handler fn(Account) void) i32
```

###### `OnAccountRemoved`

/ Manager.account_removed.

```foundation
fn OnAccountRemoved(self, $handler fn(Account) void) i32
```

###### `OnNeedsAttention`

/ Manager.needs_attention.

```foundation
fn OnNeedsAttention(self, $handler fn(Account, String) void) i32
```

###### `OnReloaded`

/ Manager.reloaded.

```foundation
fn OnReloaded(self, $handler fn() void) i32
```

###### `OnSignInFinished`

/ Manager.sign_in_finished.

```foundation
fn OnSignInFinished(self, $handler fn(String, String, String) void) i32
```

###### `OnSignInWindowClosed`

/ Manager.sign_in_window_closed.

```foundation
fn OnSignInWindowClosed(self, $handler fn(String, bool) void) i32
```

###### `OpenSignInWindow`

/ Manager.open_sign_in_window.

```foundation
fn OpenSignInWindow(self, flowId String, url String, providerName String, providerIcon String, $done fn(bool) void) void
```

###### `Reload`

/ Manager.reload.

```foundation
fn Reload(self, $done fn() void) void
```

###### `RemoveAccount`

/ Manager.remove_account.

```foundation
fn RemoveAccount(self, account Account, $done fn(String) void) void
```

###### `SetCapabilityEnabled`

/ Manager.set_capability_enabled.

```foundation
fn SetCapabilityEnabled(self, account Account, capability AccountsCapability, enabled bool, $done fn(String) void) void
```

###### `SetDisplayName`

/ Manager.set_display_name.

```foundation
fn SetDisplayName(self, account Account, name String, $done fn(String) void) void
```

###### `SetMailImapFallback`

/ Manager.set_mail_imap_fallback.

```foundation
fn SetMailImapFallback(self, account Account, enabled bool, $done fn(String) void) void
```

###### `SetOauthClient`

/ Manager.set_oauth_client.

```foundation
fn SetOauthClient(self, provider String, clientId String, clientSecret String, $done fn(String) void) void
```

###### `UpdatePassword`

/ Manager.update_password.

```foundation
fn UpdatePassword(self, account Account, secret String, $done fn(String) void) void
```

#### `AccountsProviderInfo`

/ Singularity.Accounts.ProviderInfo.

```foundation
struct AccountsProviderInfo
```

Implements: `Cloner<AccountsProviderInfo>`.

Fields:

- `Id String`
- `Name String`
- `Description String`
- `IconName String`
- `Auth String`
- `Capabilities Vec<String>`
- `Configured bool`
- `ClientSource String`
- `ClientPath String`
- `ClientId String`
- `ClientHasSecret bool`

##### Methods

###### `Clone`

```foundation
fn Clone(self) AccountsProviderInfo
```

#### `Action`

/ Callback for a step that reports nothing.

```foundation
struct Action
```

##### Methods

###### `Call`

```foundation
fn Call(self) void
```

###### `Clone`

```foundation
fn Clone(self) Action
```

#### `ActionRow`

Holds a row with a title, an optional subtitle and suffix widgets.

```foundation
struct ActionRow
```

Fields:

- `Row ListBoxRow`

  Holds the list row.

##### Methods

###### `Activate`

```foundation
fn Activate(self) void
```

###### `AddPrefix`

Adds a widget before the icon and the labels.

```foundation
fn AddPrefix(self, widget Widget) void
```

###### `AddSuffix`

Adds a widget at the end of the row.

```foundation
fn AddSuffix(self, widget Widget) void
```

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

###### `OnActivated`

```foundation
fn OnActivated(self, $handler fn() void) void
```

###### `PrependSuffix`

Adds a widget before the other suffix widgets.

```foundation
fn PrependSuffix(self, widget Widget) void
```

###### `SetIconName`

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetSubtitle`

```foundation
fn SetSubtitle(self, subtitle String) void
```

###### `SetTitle`

Changes the title. An entry that still shows the title as its placeholder follows it.

```foundation
fn SetTitle(self, title String) void
```

###### `Subtitle`

```foundation
fn Subtitle(self) String
```

###### `Title`

```foundation
fn Title(self) String
```

#### `AdaptiveBin`

Holds a child built for the form factor of its window, and builds it
again when the window moves to a form factor of another kind.

```foundation
struct AdaptiveBin
```

Fields:

- `Widget WidgetRef`

  Holds the bin.

##### Methods

###### `Kind`

Returns the form factor the child was built for.

```foundation
fn Kind(self) FormFactorKind
```

###### `Rebuild`

/ Builds the child again for the current form factor.

```foundation
fn Rebuild(self) void
```

#### `AgentAct`

/ An intent the system agent runs here, with its arguments as a JSON object.

```foundation
struct AgentAct
```

Fields:

- `Intent String`
- `Arguments String`

#### `AgentCall`

Holds one call from the system agent, read with AgentCallOf.

```foundation
struct AgentCall
```

Fields:

- `Call Call`

  Holds the call to answer.
- `Method String`

  Names the method: ListIntents, Context or Invoke.
- `Intent String`

  Names the intent invoked.
- `Arguments String`

  Holds the arguments of the intent as a JSON object.

#### `AgentPresence`

/ Sinty AI as a collaborator of this application. It joins when the system agent runs an intent here.

```foundation
struct AgentPresence
```

##### Methods

###### `Active`

/ Tells whether the agent is working here.

```foundation
fn Active(self) bool
```

###### `Claim`

/ Tells the presence that a session shows the agent among its people.

```foundation
fn Claim(self) void
```

###### `ConnectActing`

/ Adds a handler for every intent the agent runs.

```foundation
fn ConnectActing(self, $handler fn(AgentAct) void) i32
```

###### `ConnectJoined`

/ Adds a handler that runs when the agent starts working here.

```foundation
fn ConnectJoined(self, $handler fn() void) i32
```

###### `ConnectLeft`

/ Adds a handler that runs when the agent stops working here.

```foundation
fn ConnectLeft(self, $handler fn() void) i32
```

###### `DisconnectActing`

/ Removes a handler added with ConnectActing.

```foundation
fn DisconnectActing(self, id i32) void
```

###### `DisconnectJoined`

/ Removes a handler added with ConnectJoined.

```foundation
fn DisconnectJoined(self, id i32) void
```

###### `DisconnectLeft`

/ Removes a handler added with ConnectLeft.

```foundation
fn DisconnectLeft(self, id i32) void
```

###### `Intent`

/ Returns the intent the agent runs, or empty.

```foundation
fn Intent(self) String
```

###### `Name`

/ Returns the name shown for the agent.

```foundation
fn Name(self) String
```

###### `OwnedName`

/ Returns the name other people see for the agent of an owner.

```foundation
fn OwnedName(self, owner String) String
```

###### `Release`

/ Ends a Claim.

```foundation
fn Release(self) void
```

###### `Touch`

/ Notes that the agent runs an intent, and lets it leave after a while without one.

```foundation
fn Touch(self, intent String, arguments String) void
```

#### `AnchoredDrag`

/ Measures drag travel in surface coordinates as the dragged widget moves.

```foundation
struct AnchoredDrag
```

Fields:

- `Gesture GestureDrag`

##### Methods

###### `TravelX`

```foundation
fn TravelX(self) f64
```

###### `TravelY`

```foundation
fn TravelY(self) f64
```

#### `Animation`

Owns a reference to an animation driven by a widget's frame clock or by
the manual clock of Motion.

Progress comes from elapsed time, never from a frame count, so an
animation lasts the same at any refresh rate. Elapsed time follows the
duration scale and the manual clock of Motion. A playing animation keeps
itself alive until it finishes.

```foundation
struct Animation
```

##### Methods

###### `AddFrame`

Adds a keyframe at an offset from 0 to 1, reached with a curve.

```foundation
fn AddFrame(self, offset f64, value f64, curve Curve) void
```

###### `Delay`

Returns the delay in milliseconds.

```foundation
fn Delay(self) u32
```

###### `Drive`

Drives the animation with the frame clock of a widget; without one
it advances only with the manual clock or a fallback timer. The
animation does not keep the widget alive: it resets when the widget
is disposed.

```foundation
fn Drive(self, widget Widget) void
```

###### `Duration`

Returns the duration in milliseconds.

```foundation
fn Duration(self) u32
```

###### `Ease`

Returns the eased progress at a linear progress t.

```foundation
fn Ease(self, t f64) f64
```

###### `Elapsed`

Returns the milliseconds elapsed since the end of the delay.

```foundation
fn Elapsed(self) f64
```

###### `EstimatedDuration`

Returns the milliseconds a spring needs to settle.

```foundation
fn EstimatedDuration(self) f64
```

###### `From`

Returns the start value.

```foundation
fn From(self) f64
```

###### `IsPlaying`

Tells whether the animation is playing.

```foundation
fn IsPlaying(self) bool
```

###### `OnDone`

Runs a handler each time the animation reaches its final value.

```foundation
fn OnDone(self, $handler fn() void) void
```

###### `OnTick`

Runs a handler on every frame while playing.

```foundation
fn OnTick(self, $handler fn() void) void
```

###### `OnValue`

Sends the value to a receiver on every frame and once more at the
end. A spring keeps the receiver for its next target; any other
animation drops it when it finishes or resets.

```foundation
fn OnValue(self, $sink fn(f64) void) void
```

###### `OverrideVelocity`

Replaces the velocity of a running spring, keeping its target.

```foundation
fn OverrideVelocity(self, velocity f64) void
```

###### `Pause`

Pauses at the current frame; Play resumes.

```foundation
fn Pause(self) void
```

###### `Play`

Starts or resumes playback; it does nothing while playing.

```foundation
fn Play(self) void
```

###### `Release`

Lets a tracked spring go towards a value with the measured velocity.

```foundation
fn Release(self, to f64) void
```

###### `ReleaseWith`

Lets a tracked spring go towards a value with a given velocity.

```foundation
fn ReleaseWith(self, to f64, velocity f64) void
```

###### `Reset`

Stops without reaching the end, forgetting the value receiver.

```foundation
fn Reset(self) void
```

###### `Retarget`

Sends a spring towards a new value from where it is, keeping its
velocity; it starts the spring if it is not playing.

```foundation
fn Retarget(self, to f64) void
```

###### `SetBezier`

Follows a CSS-style cubic bezier.

```foundation
fn SetBezier(self, x1 f64, y1 f64, x2 f64, y2 f64) void
```

###### `SetClamp`

Stops a spring the first time it crosses the final value.

```foundation
fn SetClamp(self, clamp bool) void
```

###### `SetCurrent`

Moves a spring to a value, keeping its velocity.

```foundation
fn SetCurrent(self, value f64) void
```

###### `SetCurve`

Follows one of the Motion curves.

```foundation
fn SetCurve(self, curve Curve) void
```

###### `SetDamping`

Sets the damping of a spring.

```foundation
fn SetDamping(self, value f64) void
```

###### `SetDelay`

Sets the delay in milliseconds before the first moving frame.

```foundation
fn SetDelay(self, milliseconds u32) void
```

###### `SetDuration`

Sets the duration in milliseconds of a timed or keyframe animation.

```foundation
fn SetDuration(self, milliseconds u32) void
```

###### `SetEasing`

Sets the easing of a timed animation.

```foundation
fn SetEasing(self, easing Easing) void
```

###### `SetEpsilon`

Sets how close to rest a spring must be to stop; zero lets the length of the way decide.

```foundation
fn SetEpsilon(self, value f64) void
```

###### `SetFrom`

Sets the start value.

```foundation
fn SetFrom(self, value f64) void
```

###### `SetInitialVelocity`

Sets the velocity a spring starts with.

```foundation
fn SetInitialVelocity(self, velocity f64) void
```

###### `SetMass`

Sets the mass of a spring.

```foundation
fn SetMass(self, value f64) void
```

###### `SetReducedMode`

Sets what the animation does while Reduced Motion is on.

```foundation
fn SetReducedMode(self, mode ReducedMode) void
```

###### `SetStiffness`

Sets the stiffness of a spring.

```foundation
fn SetStiffness(self, value f64) void
```

###### `SetTo`

Sets the final value.

```foundation
fn SetTo(self, value f64) void
```

###### `Share`

Returns another owner of the same animation.

```foundation
fn Share(self) Animation
```

###### `Skip`

Jumps to the final value and finishes.

```foundation
fn Skip(self) void
```

###### `State`

Returns the playback state.

```foundation
fn State(self) AnimationState
```

###### `To`

Returns the final value.

```foundation
fn To(self) f64
```

###### `Track`

Follows a value the user drives, such as a finger, measuring its
velocity for Release.

```foundation
fn Track(self, value f64) void
```

###### `TrackAt`

Follows a driven value sampled at a time in microseconds.

```foundation
fn TrackAt(self, time f64, value f64) void
```

###### `Tracking`

Tells whether Track is following a driven value.

```foundation
fn Tracking(self) bool
```

###### `UseSpring`

Uses the physics of a Motion spring.

```foundation
fn UseSpring(self, spring Spring) void
```

###### `Value`

Returns the current value.

```foundation
fn Value(self) f64
```

###### `ValueAt`

Returns the keyframe value at a progress t from 0 to 1.

```foundation
fn ValueAt(self, t f64) f64
```

###### `Velocity`

Returns the current velocity in units per second.

```foundation
fn Velocity(self) f64
```

#### `AnimationGroup`

Plays animations and other groups together or one after the other.

```foundation
struct AnimationGroup
```

##### Methods

###### `Add`

Adds an animation; a running parallel group starts it at once.

```foundation
fn Add(self, $child Animation) void
```

###### `AddGroup`

Adds a group as a child.

```foundation
fn AddGroup(self, $child AnimationGroup) void
```

###### `Delay`

Returns the delay in milliseconds.

```foundation
fn Delay(self) u32
```

###### `IsRunning`

Tells whether the group is playing.

```foundation
fn IsRunning(self) bool
```

###### `Len`

Returns the number of children.

```foundation
fn Len(self) u32
```

###### `Mode`

Tells whether the children play one after the other.

```foundation
fn Mode(self) GroupMode
```

###### `OnDone`

Runs a handler each time the group finishes.

```foundation
fn OnDone(self, $handler fn() void) void
```

###### `Play`

Starts the group; it keeps itself alive until it finishes.

```foundation
fn Play(self) void
```

###### `Reset`

Stops every child without finishing.

```foundation
fn Reset(self) void
```

###### `SetDelay`

Sets the delay before the group moves.

```foundation
fn SetDelay(self, milliseconds u32) void
```

###### `Share`

Returns another owner of the same group.

```foundation
fn Share(self) AnimationGroup
```

###### `Skip`

Jumps every child to its end.

```foundation
fn Skip(self) void
```

#### `AppAgent`

Describes what an application lets the system agent do in it.

```foundation
struct AppAgent
```

##### Methods

###### `AddIntent`

Adds an intent. The schema is a JSON schema of its arguments.

```foundation
fn AddIntent(&self, name String, description String, schema String, risk IntentRisk) void
```

###### `Admit`

Tells whether a call comes from the system agent; when it does
not, it is refused here and false comes back.

```foundation
fn Admit(self, call AgentCall) bool
```

###### `HandleBuiltin`

Runs the intents every app has: the document, the ribbon, batches
and actions. Returns false for any other intent.

```foundation
fn HandleBuiltin(self, call AgentCall) bool
```

###### `ReplyContext`

Answers Context; extra is a JSON value about the app, or empty.

```foundation
fn ReplyContext(self, call AgentCall, extra String) void
```

###### `ReplyList`

Answers ListIntents.

```foundation
fn ReplyList(self, call AgentCall) void
```

#### `AppDialog`

Holds a dialog: a card with a centred title, a close button and
content, kept above its parent window.

```foundation
struct AppDialog
```

Fields:

- `Window Window`

  Holds the window.
- `Content Box`

  Holds the content of the card.

##### Methods

###### `AddCancelButton`

Creates the button that dismisses the dialog, for its footer.

```foundation
fn AddCancelButton(self, label String) Button
```

###### `CloseDialog`

Closes the dialog, shrinking its card away, or runs the handler of OverrideCloseDialog.

```foundation
fn CloseDialog(self) void
```

###### `CloseDialogBase`

/ Closes the dialog without asking the handler of OverrideCloseDialog.

```foundation
fn CloseDialogBase(self) void
```

###### `OpenDialog`

Shows the dialog and focuses its first button when nothing else is.

```foundation
fn OpenDialog(self) void
```

###### `OverrideCloseDialog`

/ Overrides close_dialog, as a subclass does: the close button, Escape, the cancel button and CloseDialog call the handler.

```foundation
fn OverrideCloseDialog(self, $handler fn() void) void
```

###### `SetCancelButton`

Tells which button dismisses the dialog: Escape presses it and the
close button of the title bar is hidden.

```foundation
fn SetCancelButton(self, button Button) void
```

###### `SetShowCloseButton`

Shows or hides the close button of the title bar.

```foundation
fn SetShowCloseButton(self, shown bool) void
```

###### `ShowsCloseButton`

Tells whether the title bar shows the close button.

```foundation
fn ShowsCloseButton(self) bool
```

#### `AppHost`

/ The running application as its state sees it: actions, intents, holds and quitting.

```foundation
struct AppHost
```

Fields:

- `Application Application`

##### Methods

###### `AddCommand`

/ Adds an "app." action that runs a handler.

```foundation
fn AddCommand(self, name String, $handler fn() void) SimpleAction
```

###### `AddIcons`

/ Adds a directory of icons from the data directories, such as "singularity-example/icons".

```foundation
fn AddIcons(self, relative String) void
```

###### `AddIntent`

/ Adds an intent for the system agent; the handler answers with ReplyIntent or FailIntent. Adding a name again replaces it.

```foundation
fn AddIntent(self, name String, description String, schema String, risk IntentRisk, $handler fn(AgentCall) void) void
```

###### `AddValueCommand`

/ Adds an "app." action that takes a value of a variant type, such as "s".

```foundation
fn AddValueCommand(self, name String, kind String, $handler fn(Variant) void) SimpleAction
```

###### `DescribeAction`

/ Names a shortcut for the desktop, which lists the accelerators of the application; group may be empty.

```foundation
fn DescribeAction(self, detailedAction String, label String, group String) void
```

###### `EmitIntentEvent`

/ Tells the system agent that something happened; data is JSON, or empty for null.

```foundation
fn EmitIntentEvent(self, name String, data String) void
```

###### `Emitter`

/ Posts application messages, which reach AppState.Message.

```foundation
fn Emitter(self) Emitter
```

###### `Hold`

/ Keeps the application running without windows.

```foundation
fn Hold(self) void
```

###### `NewWindow`

/ Creates a window of the application; closing it destroys it, unless a close request handler answers true.

```foundation
fn NewWindow(self, title String, width i32, height i32) AppWindow
```

###### `Quit`

/ Ends the application once the current message is handled.

```foundation
fn Quit(self) void
```

###### `Release`

/ Undoes one Hold.

```foundation
fn Release(self) void
```

###### `SetContextProvider`

/ Sets what Context answers beside the active window, as JSON.

```foundation
fn SetContextProvider(self, $provider fn() String) void
```

###### `SetInactivityTimeout`

/ Sets how long the application stays without windows and holds, in milliseconds; a new activation starts the time again.
/ Without a call an application started by the bus stays 10 seconds and any other ends with its last window.
/ Zero keeps an application started by the bus until it quits, and ends any other with its last window.

```foundation
fn SetInactivityTimeout(self, milliseconds u32) void
```

#### `AppLink`

An application to open, with the URI to hand it, or the Store page
of an application that is not installed.

```foundation
struct AppLink
```

Fields:

- `App AppInfo`

  The application that opens the link.
- `Uri String`

  The URI to open, or empty to just start the application.
- `InStore bool`

  Tells that the application is the Store showing the page of a
  missing application.

##### Methods

###### `Launch`

Starts the application with the URI; tells whether it started.

```foundation
fn Launch(self) bool
```

#### `AppMenu`

/ Follows whether the desktop top panel shows application menus.

```foundation
struct AppMenu
```

##### Methods

###### `GlobalMenuInUse`

```foundation
fn GlobalMenuInUse(self) bool
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn() void) void
```

#### `AppNotification`

/ A notification an application sends, as GNotification.

```foundation
struct AppNotification
```

Fields:

- `Title String`
- `Body String`
- `Icon String`

  / Names a themed icon, or holds the path of an image file.
- `Category String`
- `Priority NotificationPriority`

##### Methods

###### `AddButton`

/ Adds a button that activates an action.

```foundation
fn AddButton(&self, label String, command String, $target Option<Variant>) void
```

###### `SetDefaultAction`

/ Sets the action a click activates, such as app.open-queue; without one the application is activated.

```foundation
fn SetDefaultAction(&self, command String, $target Option<Variant>) void
```

#### `AppOptions`

/ The command line options of an application, as add_main_option declares them.

```foundation
struct AppOptions
```

##### Methods

###### `Add`

/ Declares an option; short is one letter or empty, argument names its value or is empty for a flag.

```foundation
fn Add(&self, long String, short String, description String, argument String) void
```

###### `AddHidden`

/ Declares a flag that --help leaves out.

```foundation
fn AddHidden(&self, long String) void
```

###### `Help`

/ Returns the text --help prints.

```foundation
fn Help(self) String
```

###### `HelpAll`

/ Returns the text --help-all prints.

```foundation
fn HelpAll(self) String
```

###### `HelpApplication`

/ Returns the text --help-gapplication prints.

```foundation
fn HelpApplication(self) String
```

###### `Parse`

/ Reads arguments, the first being the program; the error is the message to show.

```foundation
fn Parse(self, arguments List) Result<ParsedOptions, String>
```

###### `Settle`

/ Answers --help and wrong options before the application starts: the exit status, or nothing to go on.

```foundation
fn Settle(self, args [String]) Option<i32>
```

###### `SettleWithoutFiles`

/ Settle for an application without HANDLES_OPEN: an argument that is not an option ends the program too.

```foundation
fn SettleWithoutFiles(self, args [String]) Option<i32>
```

#### `AppPlugin`

/ A plugin of an app, as its .plugin file describes it.

```foundation
struct AppPlugin
```

Implements: `Cloner<AppPlugin>`.

Fields:

- `Module String`

  / The name of its module, without lib and .so.
- `Name String`
- `Description String`
- `IconName String`
- `Version String`
- `Website String`
- `App String`

  / The app that ships it, empty for none.
- `GettextDomain String`
- `Hosts List`
- `Folder String`

  / The folder of the .plugin file and of the module.

##### Methods

###### `Clone`

```foundation
fn Clone(self) AppPlugin
```

###### `IsAppPlugin`

```foundation
fn IsAppPlugin(self) bool
```

###### `IsAppShipped`

/ Tells whether an app ships it, which turns it on by default.

```foundation
fn IsAppShipped(self) bool
```

###### `IsEnabled`

/ Tells whether settings turn it on.

```foundation
fn IsEnabled(self, settings Settings) bool
```

###### `IsHostedBy`

```foundation
fn IsHostedBy(self, appId String) bool
```

###### `SetEnabled`

/ Records the choice of a person. A plugin shipped by an app that is turned off is listed as disabled, so it stays off.

```foundation
fn SetEnabled(self, settings Settings, enabled bool) void
```

#### `AppPluginHost`

/ Finds, loads and unloads the plugins of an app.

```foundation
struct AppPluginHost
```

Implements: `Cloner<AppPluginHost>`.

##### Methods

###### `AddLinked`

/ Gives the entry of a plugin that is linked in the program, used in place of its module file.

```foundation
fn AddLinked(self, module String, $entry fn() void) void
```

###### `Clone`

```foundation
fn Clone(self) AppPluginHost
```

###### `IsActive`

```foundation
fn IsActive(self, module String) bool
```

###### `IsEnabled`

```foundation
fn IsEnabled(self, plugin AppPlugin) bool
```

###### `Load`

/ Reads the .plugin files and loads the plugins that are on.

```foundation
fn Load(self) void
```

###### `OnPluginAdded`

/ Calls a handler after the entry of a plugin ran.

```foundation
fn OnPluginAdded(self, $handler fn(AppPlugin) void) void
```

###### `OnPluginRemoved`

```foundation
fn OnPluginRemoved(self, $handler fn(AppPlugin) void) void
```

###### `OnPluginsChanged`

```foundation
fn OnPluginsChanged(self, $handler fn() void) void
```

###### `Plugins`

/ Lists the plugins made for this app.

```foundation
fn Plugins(self) Vec<AppPlugin>
```

###### `Refresh`

/ Loads and unloads plugins after their settings changed.

```foundation
fn Refresh(self) void
```

###### `SetEnabled`

```foundation
fn SetEnabled(self, plugin AppPlugin, enabled bool) void
```

#### `AppSettingField`

One input of the form that adds an item to a list setting.

```foundation
struct AppSettingField
```

Implements: `Cloner<AppSettingField>`.

Fields:

- `Key String`

  The key the value is passed under.
- `Label String`

  The label shown for it.
- `Placeholder String`

  The hint shown while it is empty.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AppSettingField
```

#### `AppSettingItem`

One setting an app shows in the Settings panel.

```foundation
struct AppSettingItem
```

Implements: `Cloner<AppSettingItem>`.

Fields:

- `Key String`

  The settings key.
- `Label String`

  The label shown beside the control.
- `Subtitle String`

  The line shown under the label, or empty.
- `SettingType String`

  The value type: boolean, int, double or string.
- `Widget String`

  The control: toggle, slider, combo, entry, list and others.
- `ThemeSet String`

  The theme set of a color scheme selector, or empty.
- `Min f64`

  The lowest value of a slider.
- `Max f64`

  The highest value of a slider.
- `Options Vec<AppSettingOption>`

  The values of a combo.
- `SchemaId String`

  The schema when it is not the one of the descriptor, or empty.
- `Path String`

  The settings path of a relocatable schema, or empty.
- `Profile bool`

  Whether profiles can change the setting.
- `ListCommand List`

  The command that lists the items of a list setting.
- `AddCommand List`

  The command that adds an item to a list setting.
- `RemoveCommand List`

  The command that removes an item from a list setting.
- `AddLabel String`

  The label of the add button, or empty.
- `AddDescription String`

  The text of the add form, or empty.
- `RemoveDescription String`

  The question asked before removing, or empty.
- `EmptyLabel String`

  The text shown when the list is empty, or empty.
- `ItemIcon String`

  The icon of every list item, or empty.
- `ItemId String`

  The member holding the id of a listed item.
- `ItemTitle String`

  The member holding the title of a listed item.
- `ItemSubtitle String`

  The member holding the subtitle of a listed item.
- `ItemRemovable String`

  The member telling whether a listed item can be removed.
- `Fields Vec<AppSettingField>`

  The inputs of the add form.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AppSettingItem
```

###### `IsList`

Tells whether the item is a list driven by commands.

```foundation
fn IsList(self) bool
```

#### `AppSettingOption`

One value a combo setting can take.

```foundation
struct AppSettingOption
```

Implements: `Cloner<AppSettingOption>`.

Fields:

- `Id String`

  The value stored in the setting.
- `Label String`

  The label shown for it.
- `Subtitle String`

  The line shown under the label, or empty.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) AppSettingOption
```

#### `AppSettingsDescriptor`

The settings panel an app describes in a JSON file under
singularity/app-settings in a data folder.

```foundation
struct AppSettingsDescriptor
```

Fields:

- `SchemaId String`

  The schema the items belong to unless they name another.
- `Items Vec<AppSettingItem>`

  The items, in the order they are shown.

#### `AppSettingsListGroup`

Shows the entries described by an application settings list.

```foundation
struct AppSettingsListGroup
```

Fields:

- `Group PreferencesGroup`

  Holds the list and its add button.

##### Methods

###### `OnChanged`

Calls the handler after an entry is added or removed.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `Reload`

Fetches the entries again.

```foundation
fn Reload(self) void
```

#### `AppSidebar`

Holds an application sidebar: a scrolled list of rows with an optional
row of bubbles on top that collapses into a more bubble when narrow.

```foundation
struct AppSidebar
```

Fields:

- `Root Box`

  Holds the sidebar.
- `Content Box`

  Holds the box the rows go in.

##### Methods

###### `AddBubbleIcon`

Adds an icon bubble.

```foundation
fn AddBubbleIcon(self, icon String, tooltip String, $handler fn() void) Button
```

###### `AddBubbleLabel`

Adds a label bubble; a dimmed one reads as a caption.

```foundation
fn AddBubbleLabel(self, label String, dimmed bool) Label
```

###### `AddBubbleMenu`

Adds an icon bubble that opens a popover below it.

```foundation
fn AddBubbleMenu(self, icon String, tooltip String, popover Popover) Button
```

###### `AddBubbleSearch`

Adds a search bubble; the handler gets the text on every change.

```foundation
fn AddBubbleSearch(self, placeholder String, $handler fn(String) void) SearchBubble
```

###### `AddBubbleSuggested`

Adds the accent bubble of the main action.

```foundation
fn AddBubbleSuggested(self, label String, $handler fn() void) Button
```

###### `AddBubbleText`

Adds a text bubble.

```foundation
fn AddBubbleText(self, label String, $handler fn() void) Button
```

###### `AddBubbleWidget`

Adds any widget as a bubble.

```foundation
fn AddBubbleWidget(self, widget Widget) void
```

###### `FocusSearch`

Puts the cursor in a search bubble, expanding it when collapsed.

```foundation
fn FocusSearch(self, search SearchBubble) void
```

###### `HasBubbles`

Tells whether the sidebar has bubbles.

```foundation
fn HasBubbles(self) bool
```

###### `SetBubblePriority`

Sets how long a bubble stays in a narrow row; lower moves first.

```foundation
fn SetBubblePriority(self, bubble Widget, priority i32) void
```

###### `SetWidth`

Sets the sidebar width in pixels.

```foundation
fn SetWidth(self, width i32) void
```

###### `Width`

```foundation
fn Width(self) i32
```

#### `AppWindow`

Holds a Singularity application window: a rounded frame with the
sidebar, the content and the bubble bar over the content, or the
classic titlebar when the desktop asks for it.

```foundation
struct AppWindow
```

Fields:

- `Window Window`

  Holds the native window.

##### Methods

###### `AddActionToast`

/ Shows a toast whose button runs a handler; zero seconds keeps it up until it is dismissed.

```foundation
fn AddActionToast(self, title String, label String, seconds u32, $pressed fn() void) void
```

###### `AddBubble`

Adds any widget as a bubble.

```foundation
fn AddBubble(self, widget Widget) void
```

###### `AddBubbleAction`

/ Adds a text bubble that runs a handler when clicked.

```foundation
fn AddBubbleAction(self, label String, $handler fn() void) Button
```

###### `AddBubbleIcon`

Adds an icon bubble.

```foundation
fn AddBubbleIcon(self, icon String, tooltip String, $handler fn() void) Button
```

###### `AddBubbleLabel`

Adds a label bubble; a dimmed one reads as a small caption.

```foundation
fn AddBubbleLabel(self, label String, dimmed bool) Label
```

###### `AddBubbleMenu`

Adds an icon bubble that opens a popover below it, and closes it
when clicked again.

```foundation
fn AddBubbleMenu(self, icon String, tooltip String, popover Popover) Button
```

###### `AddBubbleSearch`

Adds a search bubble; the handler gets the text on every change.

```foundation
fn AddBubbleSearch(self, placeholder String, $handler fn(String) void) SearchBubble
```

###### `AddBubbleSuggested`

Adds the accent bubble of the main action, posting code when
clicked.

```foundation
fn AddBubbleSuggested(self, label String, emitter Emitter, code u64) Button
```

###### `AddBubbleSuggestedAction`

/ Adds the accent bubble of the main action, running a handler when clicked.

```foundation
fn AddBubbleSuggestedAction(self, label String, $handler fn() void) Button
```

###### `AddBubbleText`

Adds a text bubble that posts code when clicked.

```foundation
fn AddBubbleText(self, label String, emitter Emitter, code u64) Button
```

###### `AddBubbleWidget`

Adds any widget as a bubble.

```foundation
fn AddBubbleWidget(self, widget Widget) void
```

###### `AddChoiceCommand`

/ Adds a "win." action that holds one choice of text, as SimpleAction.stateful does with a string.

```foundation
fn AddChoiceCommand(self, name String, initial String, $handler fn(String) void) void
```

###### `AddCommand`

/ Adds a "win." action that runs a handler.

```foundation
fn AddCommand(self, name String, $handler fn() void) void
```

###### `AddLiveToast`

/ Shows a toast that can still change.

```foundation
fn AddLiveToast(self, toast LiveToast) void
```

###### `AddToast`

Shows a toast over the window, one at a time; its action posts its
code through the emitter the window was made with.

```foundation
fn AddToast(self, toast Toast) void
```

###### `AddToggleCommand`

/ Adds a "win." action with an on or off state, shown by its menu items as a check mark.

```foundation
fn AddToggleCommand(self, name String, initial bool, $handler fn(bool) void) void
```

###### `AddTool`

/ Moves a widget to the start or end of the classic titlebar's tool row.

```foundation
fn AddTool(self, widget Widget, trailing bool, first bool) void
```

###### `AddValueCommand`

/ Adds a "win." action that takes a value of a variant type, such as "s".

```foundation
fn AddValueCommand(self, name String, kind String, $handler fn(Variant) void) void
```

###### `ApplicationWindow`

Sets the window title; the toolbar shows it unless the desktop
draws the titlebar.
/ The window as the group of its "win." actions, when it belongs to an application.

```foundation
fn ApplicationWindow(self) Option<ApplicationWindow>
```

###### `BubbleContextMenu`

Returns a context menu pointing at a bubble; it goes away after
it closes.

```foundation
fn BubbleContextMenu(self, bubble Widget) ContextMenu
```

###### `BubblesHidden`

Tells whether the bubble row is hidden.

```foundation
fn BubblesHidden(self) bool
```

###### `ClaimStartEdge`

Counts a view claiming the start edge, so the drawer does not open
from that edge while the claim holds.

```foundation
fn ClaimStartEdge(self, claim bool) void
```

###### `Command`

/ Finds a "win." action by name.

```foundation
fn Command(self, name String) Option<SimpleAction>
```

###### `ContentArea`

Returns the area that holds the content.

```foundation
fn ContentArea(self) Box
```

###### `ContentSize`

Scales a content size for the form factor: twice as large on TV.

```foundation
fn ContentSize(self, size i32) i32
```

###### `ContentWindowControls`

Tells whether the content brings its own window controls.

```foundation
fn ContentWindowControls(self) bool
```

###### `Destroy`

Destroys the window.

```foundation
fn Destroy(self) void
```

###### `DismissToast`

/ Removes the toast on screen and shows the next one.

```foundation
fn DismissToast(self) void
```

###### `EnableCommand`

/ Enables or disables a "win." action.

```foundation
fn EnableCommand(self, name String, enabled bool) void
```

###### `Flat`

Tells whether the window hides its toolbar so the content reaches
the top edge.

```foundation
fn Flat(self) bool
```

###### `FloatingBubbles`

Tells whether the window controls float as bubbles over the
content.

```foundation
fn FloatingBubbles(self) bool
```

###### `ForceSsd`

Tells whether the desktop draws the window titlebar.

```foundation
fn ForceSsd(self) bool
```

###### `FormFactor`

Returns the form factor of the output the window is on.

```foundation
fn FormFactor(self) FormFactorKind
```

###### `FormFactorCompat`

Tells whether the window runs in the compatibility mode of a form
factor it was not made for.

```foundation
fn FormFactorCompat(self) bool
```

###### `FullscreenLocked`

Tells whether the form factor holds the window fullscreen.

```foundation
fn FullscreenLocked(self) bool
```

###### `GlobalMenuInUse`

Tells whether the desktop top panel shows the application menus.

```foundation
fn GlobalMenuInUse(self) bool
```

###### `HasAppMenu`

Tells whether the window offers the application menu itself.

```foundation
fn HasAppMenu(self) bool
```

###### `HasBubbles`

Tells whether the window has a bubble bar.

```foundation
fn HasBubbles(self) bool
```

###### `LeaveFullscreen`

Leaves fullscreen unless the form factor holds it; tells whether
it left.

```foundation
fn LeaveFullscreen(self) bool
```

###### `LegacyTitlebar`

Tells whether the window shows the classic titlebar in place of
the floating bubbles.

```foundation
fn LegacyTitlebar(self) bool
```

###### `MainContainer`

Returns the row that holds the sidebar and the content.

```foundation
fn MainContainer(self) Box
```

###### `OnFormFactorChanged`

Runs a handler with the previous form factor when it changes.

```foundation
fn OnFormFactorChanged(self, $handler fn(FormFactorKind) void) void
```

###### `OnKey`

Posts a message for the keys a mapping recognises.

The mapping gets the key value and the modifier state and returns a
message, or 0 to let the key through.

```foundation
fn OnKey(self, emitter Emitter, $mapping fn(u32, u32) u64) void
```

###### `OnSidebarToggleShown`

/ Runs the handler each time the button that shows the sidebar comes or goes.

```foundation
fn OnSidebarToggleShown(self, $handler fn() void) void
```

###### `OnToastAction`

Runs a handler with the code of a toast action.

```foundation
fn OnToastAction(self, $handler fn(u64) void) void
```

###### `PopupAppMenu`

/ Opens the application menu the window offers.

```foundation
fn PopupAppMenu(self) bool
```

###### `Present`

Shows the window. On a touch-first form factor an editable field
that took the focus on its own gives it back, so no keyboard pops up
before the user asks.

```foundation
fn Present(self) void
```

###### `RestoreWidgetState`

Restores a sidebar state saved by SaveWidgetState.

```foundation
fn RestoreWidgetState(self, state Variant) void
```

###### `RetargetFocus`

Moves the TV focus to the widget a page registered under a key.

```foundation
fn RetargetFocus(self, key String) void
```

###### `RetitleToast`

/ Changes the message of the toast on screen.

```foundation
fn RetitleToast(self, title String) void
```

###### `RunCommand`

/ Runs a "win." action that takes no value.

```foundation
fn RunCommand(self, name String) void
```

###### `SaveWidgetState`

Returns the sidebar state to keep across a move: wanted, hidden by
the user, drawer open.

```foundation
fn SaveWidgetState(self) Variant
```

###### `SetBandColor`

Sets the colour painted behind the band under the bubbles, or
none when empty.

```foundation
fn SetBandColor(self, spec String) void
```

###### `SetBubblePriority`

Sets how long a bubble stays in a narrow row; lower moves first.

```foundation
fn SetBubblePriority(self, bubble Widget, priority i32) void
```

###### `SetBubblesHidden`

Hides the bubble row or shows it again.

```foundation
fn SetBubblesHidden(self, hidden bool) void
```

###### `SetBubblesOnHover`

Shows the bubbles only while the pointer is over the content.

```foundation
fn SetBubblesOnHover(self, onHover bool) void
```

###### `SetChoice`

/ Sets the choice an action holds, which its menu items show as selected.

```foundation
fn SetChoice(self, name String, value String) void
```

###### `SetContent`

Places the main content, replacing the previous one.

```foundation
fn SetContent(self, widget Widget) void
```

###### `SetContentWindowControls`

Lets the content bring its own window controls, so the window
makes no bubble bar of its own.

```foundation
fn SetContentWindowControls(self, enabled bool) void
```

###### `SetFlat`

Hides the toolbar so the content reaches the top edge, or shows it.

```foundation
fn SetFlat(self, flat bool) void
```

###### `SetShowClose`

Offers a close control or not.

```foundation
fn SetShowClose(self, shown bool) void
```

###### `SetSidebar`

Places a widget in the sidebar, replacing the previous one.

```foundation
fn SetSidebar(self, widget Widget) void
```

###### `SetSidebarVisible`

Shows or hides the sidebar; on a narrow window it opens or closes
the drawer.

```foundation
fn SetSidebarVisible(self, visible bool) void
```

###### `SetSidebarWidth`

Sets the sidebar width in pixels.

```foundation
fn SetSidebarWidth(self, width i32) void
```

###### `SetTitle`

```foundation
fn SetTitle(self, title String) void
```

###### `SetToggle`

/ Sets the state of an action made by AddToggleCommand, without calling its handler.

```foundation
fn SetToggle(self, name String, on bool) void
```

###### `SetTvHeadHidden`

Hides the TV head row, for content that shows its own.

```foundation
fn SetTvHeadHidden(self, hidden bool) void
```

###### `SetTvScaleDisabled`

Turns the TV scaling off, for content laid out for the distance.

```foundation
fn SetTvScaleDisabled(self, disabled bool) void
```

###### `ShowClose`

Tells whether the window offers a close control.

```foundation
fn ShowClose(self) bool
```

###### `SidebarArea`

Returns the area that holds the sidebar.

```foundation
fn SidebarArea(self) Box
```

###### `SidebarToggleShown`

Tells whether the window shows its own sidebar toggle bubble.

```foundation
fn SidebarToggleShown(self) bool
```

###### `SidebarVisible`

Tells whether the sidebar shows: the column, or the drawer on a
narrow window.

```foundation
fn SidebarVisible(self) bool
```

###### `ToggleFullscreen`

Enters or leaves fullscreen.

```foundation
fn ToggleFullscreen(self) void
```

###### `ToolBar`

Returns the toolbar: the classic titlebar, or the hidden bar of
a window with floating bubbles.

```foundation
fn ToolBar(self) ToolBar
```

###### `ToolRow`

Returns the row of tools under the classic titlebar, if the window
has one.

```foundation
fn ToolRow(self) Option<WidgetRef>
```

###### `TvHeadHidden`

Tells whether the TV head row stays hidden.

```foundation
fn TvHeadHidden(self) bool
```

###### `TvScaleDisabled`

Tells whether the TV scaling stays off.

```foundation
fn TvScaleDisabled(self) bool
```

#### `Application`

Holds the Sit application: one instance per user unless asked
otherwise, with its actions, accelerators and menu bar.

```foundation
struct Application
```

Fields:

- `Native Application`

  Holds the native application.

##### Methods

###### `AddAction`

Adds an application action that posts a message when activated.

```foundation
fn AddAction(self, name String, code u64) SimpleAction
```

###### `Bus`

Returns the session bus connection of the application.

```foundation
fn Bus(self) Option<Bus>
```

###### `Hold`

Keeps the application alive without windows.

```foundation
fn Hold(self) void
```

###### `Id`

Returns the application id.

```foundation
fn Id(self) String
```

###### `ObjectPath`

Returns the object path of the application on the bus.

```foundation
fn ObjectPath(self) String
```

###### `Release`

Undoes one Hold.

```foundation
fn Release(self) void
```

###### `SendNotification`

/ Shows a notification; one sent before with the same id is replaced.

```foundation
fn SendNotification(self, id String, notification AppNotification) void
```

###### `SetAbout`

Sets what the automatic About dialog shows. Empty fields fall back
to the desktop entry and the application id.

```foundation
fn SetAbout(self, $info AboutInfo) void
```

###### `SetAboutIcon`

Sets the icon shown in the About dialog and on the TV header.

```foundation
fn SetAboutIcon(self, icon String) void
```

###### `SetAccels`

Sets the keyboard shortcuts of an action, such as "app.quit".

```foundation
fn SetAccels(self, detailed String, accels [String]) void
```

###### `SetFormFactors`

Declares the form factors the application is made for, as ids such
as desktop, tablet, phone and tv. On a TV an application without tv
runs in compatibility mode. Undeclared, the X-Sinty-FormFactors key
of the desktop entry is used.

```foundation
fn SetFormFactors(self, ids List) void
```

###### `SetMenubar`

Sets the menu bar, shown in the top panel or the App Menu.

```foundation
fn SetMenubar(self, menu Menu) void
```

###### `ShowAbout`

Opens the About dialog over the active window, filled from info
like the automatic app.about action.

```foundation
fn ShowAbout(self, info AboutInfo) void
```

###### `ShowShortcuts`

Opens the keyboard shortcuts dialog built from the menu bar and the
accelerators, as app.shortcuts and Ctrl+? do.

```foundation
fn ShowShortcuts(self) void
```

###### `WithdrawNotification`

/ Takes back a notification sent with this id.

```foundation
fn WithdrawNotification(self, id String) void
```

#### `Asset`

```foundation
struct Asset
```

Implements: `Cloner<Asset>`.

##### Methods

###### `App`

```foundation
fn App(self) String
```

###### `Clone`

```foundation
fn Clone(self) Asset
```

###### `Copy`

Returns a separate asset with the same id and contents.

```foundation
fn Copy(self) Asset
```

###### `Field`

```foundation
fn Field(self, key String, fallback String) String
```

###### `FieldNames`

```foundation
fn FieldNames(self) List
```

###### `HasField`

```foundation
fn HasField(self, key String) bool
```

###### `Id`

```foundation
fn Id(self) String
```

###### `Kind`

```foundation
fn Kind(self) String
```

###### `Modified`

```foundation
fn Modified(self) i64
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Number`

```foundation
fn Number(self, key String, fallback f64) f64
```

###### `SetApp`

```foundation
fn SetApp(self, value String) void
```

###### `SetField`

```foundation
fn SetField(self, key String, value String) void
```

###### `SetId`

```foundation
fn SetId(self, value String) void
```

###### `SetKind`

```foundation
fn SetKind(self, value String) void
```

###### `SetModified`

```foundation
fn SetModified(self, value i64) void
```

###### `SetName`

```foundation
fn SetName(self, value String) void
```

###### `SetVersion`

```foundation
fn SetVersion(self, value i32) void
```

###### `ToJson`

Returns the asset as JSON text.

```foundation
fn ToJson(self) String
```

###### `Version`

```foundation
fn Version(self) i32
```

###### `WriteJson`

Writes the asset as a JSON object member of a writer, fields sorted
by name.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `AssetLibrary`

/ The assets shared by the creative apps, kept in one JSON file.

```foundation
struct AssetLibrary
```

##### Methods

###### `Add`

```foundation
fn Add(self, asset Asset) bool
```

###### `ConnectChanged`

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `DisconnectChanged`

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Find`

```foundation
fn Find(self, id String) Option<Asset>
```

###### `FromDragText`

```foundation
fn FromDragText(self, value String) Option<Asset>
```

###### `List`

```foundation
fn List(self, kind String, query String) Vec<Asset>
```

###### `Load`

```foundation
fn Load(self) void
```

###### `Path`

```foundation
fn Path(self) String
```

###### `Remove`

```foundation
fn Remove(self, id String) bool
```

###### `Save`

```foundation
fn Save(self) bool
```

###### `Update`

```foundation
fn Update(self, asset Asset) bool
```

#### `Async`

Runs work on worker threads and brings its results to the main loop.

Keep it in the application state and, whenever the loop receives
Code, apply what Next returns to that state. Work of one class of
service starts in the order it was dispatched.

```foundation
struct Async<A>
```

##### Methods

###### `Code`

Returns the message code that announces a finished job.

```foundation
fn Code<A>(self) u64
```

###### `Dispatch`

Runs work on a worker thread, then applies the function it returns
on the main thread. When owner is a widget, the work is cancelled
and its function dropped once the widget is destroyed; pass nothing
for work that must finish anyway, such as writing files.

```foundation
fn Dispatch<A>(&self, owner Option<WidgetRef>, qos Qos, $work AsyncWork<A>) void
```

###### `Next`

Takes the next finished result. Call it once for every Code
message and apply the function, when there is one, to the state.

```foundation
fn Next<A>(&self) Option<transferable fn(&A) void>
```

###### `Poster`

Returns a poster that work can capture to reach the main thread.

```foundation
fn Poster<A>(self) AsyncPoster<A>
```

###### `Run`

Runs work as Dispatch does, cancelled through token instead of a
widget. The work sees the token and decides what a cancelled run
applies.

```foundation
fn Run<A>(&self, qos Qos, $token Cancellation, $work AsyncWork<A>) void
```

###### `Shutdown`

Drops the work that has not started and stops watching widgets.
Work already running finishes before the threads stop.

```foundation
fn Shutdown<A>(&self) void
```

#### `AsyncPoster`

Posts functions to the main thread from any thread.

Capture it in the work to report progress: Post calls arrive in the
order they were made, after the main loop takes them.

```foundation
struct AsyncPoster<A>
```

##### Methods

###### `Post`

Sends a function the main thread applies.

```foundation
fn Post<A>(self, $apply transferable fn(&A) void) void
```

#### `AsyncWork`

Runs on a worker thread and returns what to apply on the main thread.

The work must not touch widgets: it returns data, captured by the
function it returns, which the main loop applies once it is done.
Returning nothing applies nothing.

```foundation
struct AsyncWork<A>
```

#### `AvatarPicture`

/ Singularity.Widgets.Avatar: a round picture picker item.

```foundation
struct AvatarPicture
```

Fields:

- `Widget WidgetRef`
- `Key String`

##### Methods

###### `AddMode`

/ Avatar.add_mode.

```foundation
fn AddMode(self) bool
```

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

###### `Selected`

/ Avatar.selected.

```foundation
fn Selected(self) bool
```

###### `SetAddMode`

```foundation
fn SetAddMode(self, addMode bool) void
```

###### `SetFromFile`

/ Avatar.set_from_file.

```foundation
fn SetFromFile(self, path String) void
```

###### `SetSelected`

```foundation
fn SetSelected(self, selected bool) void
```

#### `BackgroundWork`

Runs long work at idle CPU and disk priority so the desktop stays
responsive, and back at normal priority while a progress bar of it is
on screen in the active window.

```foundation
struct BackgroundWork
```

##### Methods

###### `Enter`

Moves the calling thread under this work, for work made on the main
thread with NewBackgroundWork and handed to a worker.

```foundation
fn Enter(self) void
```

###### `Finish`

Restores normal priority for good; safe from any thread.

```foundation
fn Finish(self) void
```

###### `Follow`

Raises the priority while a progress bar is mapped in the active
window. Call on the main thread.

```foundation
fn Follow(self, bar Widget) void
```

###### `FollowWatched`

/ Follows a bar as Follow does and says each time it comes into view or leaves it.

```foundation
fn FollowWatched(self, bar Widget, $changed fn(bool) void) void
```

###### `Foreground`

Tells whether the work runs at normal priority because its bar is
in view.

```foundation
fn Foreground(self) bool
```

###### `Share`

Returns another handle on the same work, for a worker thread.

```foundation
fn Share(self) BackgroundWork
```

###### `Unfollow`

Stops following the bar and goes back to idle priority.

```foundation
fn Unfollow(self) void
```

#### `Banner`

An inline bar at the top of a content area, with a message, an optional
icon and up to two buttons. Place it above the content it talks about
and toggle its visibility.

```foundation
struct Banner
```

Fields:

- `Root Box`

  Holds the bar.

##### Methods

###### `AsWidget`

Returns the underlying widget reference.

```foundation
fn AsWidget(self) WidgetRef
```

###### `OnButtonClicked`

Adds a handler run when the main button is pressed.

```foundation
fn OnButtonClicked(self, $handler fn() void) void
```

###### `OnSecondaryClicked`

Adds a handler run when the secondary button is pressed.

```foundation
fn OnSecondaryClicked(self, $handler fn() void) void
```

###### `SetButtonLabel`

Shows the main button with a label, or hides it when empty.

```foundation
fn SetButtonLabel(self, label String) void
```

###### `SetIconName`

Shows an icon before the message, or none when empty.

```foundation
fn SetIconName(self, icon String) void
```

###### `SetSecondaryLabel`

Shows the secondary button with a label, or hides it when empty.

```foundation
fn SetSecondaryLabel(self, label String) void
```

###### `SetStyle`

Changes how the banner looks.

```foundation
fn SetStyle(self, style BannerStyle) void
```

###### `SetTitle`

Shows a message; screen readers hear it when the bar is shown.

```foundation
fn SetTitle(self, title String) void
```

###### `Title`

Returns the message.

```foundation
fn Title(self) String
```

#### `BorderBox`

Holds the corners of the border box of a widget.

```foundation
struct BorderBox
```

Fields:

- `Box Bounds`

  Holds the box in widget coordinates.
- `TopLeft f64`

  Holds the top left radius.
- `TopRight f64`

  Holds the top right radius.
- `BottomRight f64`

  Holds the bottom right radius.
- `BottomLeft f64`

  Holds the bottom left radius.

#### `Bounds`

```foundation
struct Bounds
```

Fields:

- `X f64`

  Holds the left edge.
- `Y f64`

  Holds the top edge.
- `Width f64`

  Holds the width.
- `Height f64`

  Holds the height.

#### `BranchInfo`

/ Holds a local or remote branch.

```foundation
struct BranchInfo
```

Implements: `Cloner<BranchInfo>`.

Fields:

- `Name String`
- `IsRemote bool`
- `IsCurrent bool`
- `Upstream String`
- `Ahead i32`
- `Behind i32`
- `Tip String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) BranchInfo
```

#### `BrowserPill`

Holds the floating pill of a browser view: a padlock, the site's
domain and a reload button.

```foundation
struct BrowserPill
```

Fields:

- `Root Box`

  Holds the pill.

##### Methods

###### `OnReloadRequested`

Calls a handler when reload is pressed.

```foundation
fn OnReloadRequested(self, $handler fn() void) void
```

###### `UpdateFromUri`

Shows the domain and security of an address; an empty or internal
address shows New Tab.

```foundation
fn UpdateFromUri(self, uri String) void
```

#### `BubbleBox`

Holds the bubbles of a bubble row. Bubbles sit at their natural width;
when the row is too narrow, search bubbles collapse to an icon, view
switchers to a bubble with the current option, then bubbles move into
an automatic more bubble: lowest priority first, and among equal
priorities the last added first. Suggested actions, search bubbles,
sidebar toggles and other widgets never move.

```foundation
struct BubbleBox
```

Fields:

- `Widget WidgetRef`

  Holds the row.

##### Methods

###### `AddItem`

/ Adds a bubble at the end of the row.

```foundation
fn AddItem(self, widget Widget) void
```

###### `Expanded`

Tells whether a search bubble is expanded across the row.

```foundation
fn Expanded(self) bool
```

###### `ExpandedSearch`

/ Returns the search bubble expanded across the row.

```foundation
fn ExpandedSearch(self) Option<SearchBubble>
```

###### `HasSidebarToggle`

Tells whether a bubble toggles the sidebar.

```foundation
fn HasSidebarToggle(self) bool
```

###### `MarkAppMenu`

Marks the bubble that opens the app menu, kept on welcome pages.

```foundation
fn MarkAppMenu(self, widget Widget) void
```

###### `MarkTrailing`

Places a bubble after the more bubble, at the far end of the row.

```foundation
fn MarkTrailing(self, widget Widget) void
```

###### `OnSearchActivated`

Runs a handler when a collapsed search bubble is clicked.

```foundation
fn OnSearchActivated(self, $handler fn(SearchBubble) void) void
```

###### `OnSearchCloseRequested`

Runs a handler when the close button of an expanded search is hit.

```foundation
fn OnSearchCloseRequested(self, $handler fn() void) void
```

###### `OnSearchFits`

Runs a handler when the row grows wide enough for the whole search.

```foundation
fn OnSearchFits(self, $handler fn() void) void
```

###### `PackStart`

Keeps the bubbles at the start of the row while some overflow.

```foundation
fn PackStart(self) bool
```

###### `SetExpanded`

Expands a search bubble across the row, or collapses it back.

```foundation
fn SetExpanded(self, search Option<SearchBubble>, overhead i32) void
```

###### `SetPackStart`

Keeps the bubbles at the start of the row while some overflow.

```foundation
fn SetPackStart(self, start bool) void
```

###### `SetPriority`

Changes how long a bubble stays in the row; higher stays longer.

```foundation
fn SetPriority(self, widget Widget, priority i32) void
```

###### `SetWelcome`

Hides every bubble but the app menu, for a welcome page.

```foundation
fn SetWelcome(self, welcome bool) void
```

#### `Bus`

/ A connection to a D-Bus message bus.

```foundation
struct Bus
```

Fields:

- `Connection BusConnection`

##### Methods

###### `Call`

```foundation
fn Call(self, name String, path String, iface String, method String, parameters Variant, limit i32, $done fn(Option<Variant>, String) void) void
```

###### `CallPassingDescriptor`

/ Calls a method passing descriptor as handle 0, as g_dbus_connection_call_with_unix_fd_list with one
/ descriptor; the message carries its own duplicate, so the caller still owns and closes descriptor.

```foundation
fn CallPassingDescriptor(self, name String, path String, iface String, method String, parameters Variant, descriptor i32, flags u32, limit i32, $cancel Option<Cancellation>, $done fn(Option<Variant>, String) void) void
```

###### `CallReadingFile`

/ Calls a method passing the file opened to read as handle 0, as g_dbus_connection_call_with_unix_fd_list.

```foundation
fn CallReadingFile(self, name String, path String, iface String, method String, parameters Variant, file String, flags u32, limit i32, $done fn(Option<Variant>, String) void) void
```

###### `CallSync`

```foundation
fn CallSync(self, name String, path String, iface String, method String, parameters Variant, limit i32) Result<Variant, String>
```

###### `CallSyncWith`

```foundation
fn CallSyncWith(self, name String, path String, iface String, method String, parameters Variant, flags u32, limit i32) Result<Variant, String>
```

###### `CallSyncWithFiles`

/ Calls a method and blocks for its reply, passing each file of files opened to read as a
/ handle; the parameters refer to them by their index, as g_dbus_connection_call_with_unix_fd_list_sync.

```foundation
fn CallSyncWithFiles(self, name String, path String, iface String, method String, parameters Variant, files [String], flags u32, limit i32) Result<Variant, String>
```

###### `CallTakingFile`

```foundation
fn CallTakingFile(self, name String, path String, iface String, method String, parameters Variant, limit i32, $done fn(Option<Variant>, i32, String) void) void
```

###### `CallWith`

```foundation
fn CallWith(self, name String, path String, iface String, method String, parameters Variant, flags u32, limit i32, $done fn(Option<Variant>, String) void) void
```

###### `CallWritingFile`

```foundation
fn CallWritingFile(self, name String, path String, iface String, method String, parameters Variant, file String, flags u32, limit i32, $done fn(Option<Variant>, String) void) void
```

###### `DisconnectClosed`

```foundation
fn DisconnectClosed(self, id u32) void
```

###### `Emit`

```foundation
fn Emit(self, path String, iface String, event String, parameters Variant) void
```

###### `EmitTo`

```foundation
fn EmitTo(self, peer String, path String, iface String, event String, parameters Variant) void
```

###### `Export`

```foundation
fn Export(self, path String, xml String, iface String, $handler fn(Invocation, Variant) void) Result<own Export, String>
```

###### `HasOwner`

```foundation
fn HasOwner(self, name String) bool
```

###### `NameOwner`

```foundation
fn NameOwner(self, name String) String
```

###### `OnClosed`

/ GDBusConnection::closed: handler runs once when the connection is lost.

```foundation
fn OnClosed(self, $handler fn() void) u32
```

###### `OwnName`

```foundation
fn OwnName(self, name String) u32
```

###### `OwnNameWith`

```foundation
fn OwnNameWith(self, name String, flags u32, $lost fn() void) u32
```

###### `Share`

/ Another handle to the same connection.

```foundation
fn Share(self) Bus
```

###### `Subscribe`

```foundation
fn Subscribe(self, sender String, iface String, member String, path String, first String, $handler fn(String, Variant) void) u32
```

###### `SubscribeSignal`

/ g_dbus_connection_signal_subscribe: the handler receives where the signal came from.

```foundation
fn SubscribeSignal(self, sender String, iface String, member String, path String, first String, flags u32, $handler fn(BusSignal, Variant) void) u32
```

###### `SubscribeWith`

```foundation
fn SubscribeWith(self, sender String, iface String, member String, path String, first String, flags u32, $handler fn(String, Variant) void) u32
```

###### `UniqueName`

```foundation
fn UniqueName(self) String
```

###### `Unsubscribe`

```foundation
fn Unsubscribe(self, id u32) void
```

###### `WatchName`

```foundation
fn WatchName(self, name String, $changed fn(bool) void) u32
```

###### `WatchNameWith`

/ g_bus_watch_name_on_connection with G_BUS_NAME_WATCHER_FLAGS_NONE: appeared gets the name and its owner when
/ the name gains one, vanished the name when it has none, each only on a change of state and the first once
/ GetNameOwner has answered.

```foundation
fn WatchNameWith(self, name String, $appeared fn(String, String) void, $vanished fn(String) void) u32
```

#### `BusConnection`

/ Identifies a D-Bus connection owned by this UI loop.

```foundation
struct BusConnection
```

##### Methods

###### `Close`

```foundation
fn Close(self) void
```

###### `UniqueName`

```foundation
fn UniqueName(self) String
```

#### `BusProxy`

/ GDBusProxy: a client of one interface of one object, with the cached properties and the owner of its name.

```foundation
struct BusProxy
```

##### Methods

###### `Call`

/ g_dbus_proxy_call.

```foundation
fn Call(self, method String, parameters Variant, flags u32, limit i32, $done fn(Option<Variant>, String) void) void
```

###### `CallSync`

/ g_dbus_proxy_call_sync.

```foundation
fn CallSync(self, method String, parameters Variant, flags u32, limit i32) Result<Variant, String>
```

###### `Dispose`

/ The last reference of a GDBusProxy: stops following its signals and drops the cache.

```foundation
fn Dispose(self) void
```

###### `GetCachedProperty`

/ g_dbus_proxy_get_cached_property.

```foundation
fn GetCachedProperty(self, name String) Option<Variant>
```

###### `GetCachedPropertyNames`

/ g_dbus_proxy_get_cached_property_names.

```foundation
fn GetCachedPropertyNames(self) List
```

###### `GetNameOwner`

/ g_dbus_proxy_get_name_owner.

```foundation
fn GetNameOwner(self) Option<String>
```

###### `OnNameOwnerChanged`

/ notify::g-name-owner.

```foundation
fn OnNameOwnerChanged(self, $handler fn() void) i32
```

###### `OnPropertiesChanged`

/ g-properties-changed.

```foundation
fn OnPropertiesChanged(self, $handler fn(BusProxyPropertiesChange) void) i32
```

###### `OnSignal`

/ g-signal.

```foundation
fn OnSignal(self, $handler fn(BusProxySignal) void) i32
```

###### `SetCachedProperty`

/ g_dbus_proxy_set_cached_property: None drops the cached value.

```foundation
fn SetCachedProperty(self, name String, value Option<Variant>) void
```

#### `BusProxyPropertiesChange`

/ The g-properties-changed arguments.

```foundation
struct BusProxyPropertiesChange
```

Fields:

- `Changed Variant`
- `Invalidated List`

#### `BusProxySignal`

/ The g-signal arguments.

```foundation
struct BusProxySignal
```

Fields:

- `Sender String`
- `Name String`
- `Parameters Variant`

#### `BusSignal`

/ The origin of a received D-Bus signal, as GDBus passes it to a subscriber.

```foundation
struct BusSignal
```

Fields:

- `Sender String`

  / The unique name of the sender.
- `Path String`

  / The object path the signal was emitted on.
- `Interface String`

  / The interface of the signal.
- `Member String`

  / The signal name.

#### `CalendarAgenda`

/ Singularity.Widgets.CalendarAgenda.

```foundation
struct CalendarAgenda
```

Fields:

- `Root Box`

##### Methods

###### `Compact`

```foundation
fn Compact(self) bool
```

###### `DisconnectEventActivated`

```foundation
fn DisconnectEventActivated(self, id i32) void
```

###### `OnEventActivated`

/ Signal event_activated.

```foundation
fn OnEventActivated(self, $handler fn(CalendarEventActivation) void) i32
```

###### `SetCompact`

```foundation
fn SetCompact(self, value bool) void
```

###### `Share`

```foundation
fn Share(self) CalendarAgenda
```

###### `ShowEvents`

/ CalendarAgenda.show_events.

```foundation
fn ShowEvents(self, events Vec<CalendarEvent>) void
```

#### `CalendarAttendee`

/ Singularity.Calendar.CalendarAttendee.

```foundation
struct CalendarAttendee
```

Implements: `Cloner<CalendarAttendee>`.

Fields:

- `Name String`
- `Email String`
- `Role String`
- `Status String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) CalendarAttendee
```

###### `DisplayName`

```foundation
fn DisplayName(self) String
```

#### `CalendarCreateRequest`

/ Payload of create_requested.

```foundation
struct CalendarCreateRequest
```

Fields:

- `Start DateTime`
- `End DateTime`
- `AllDay bool`

#### `CalendarDate`

A calendar date.

```foundation
struct CalendarDate
```

Fields:

- `Year i32`

  Holds the year.
- `Month i32`

  Holds the month, 1 to 12.
- `Day i32`

  Holds the day of the month, 1 to 31.

#### `CalendarEvent`

/ Singularity.Calendar.CalendarEvent.

```foundation
struct CalendarEvent
```

Implements: `Cloner<CalendarEvent>`.

Fields:

- `Id String`
- `Title String`
- `Description String`
- `StartTime DateTime`
- `EndTime DateTime`
- `Color String`
- `AllDay bool`
- `Location String`
- `Recurrence String`
- `Exdates List`
- `Organizer String`
- `OrganizerName String`
- `Attendees Vec<CalendarAttendee>`
- `Alarms Vec<i32>`
- `CalendarId String`
- `OccurrenceStart Option<DateTime>`

##### Methods

###### `Clone`

```foundation
fn Clone(self) CalendarEvent
```

###### `IsRecurring`

```foundation
fn IsRecurring(self) bool
```

###### `SeriesKey`

```foundation
fn SeriesKey(self) String
```

#### `CalendarEventActivation`

/ Payload of event_activated: the event and the widget that shows it.

```foundation
struct CalendarEventActivation
```

Fields:

- `Event CalendarEvent`
- `Source WidgetRef`

#### `CalendarEventChip`

/ Singularity.Widgets.CalendarEventChip.

```foundation
struct CalendarEventChip
```

Fields:

- `Root Button`
- `EventData CalendarEvent`

#### `CalendarEventShift`

/ Payload of event_moved and event_copied.

```foundation
struct CalendarEventShift
```

Fields:

- `Event CalendarEvent`
- `NewStart DateTime`

#### `CalendarManager`

/ Singularity.Calendar.CalendarManager.

```foundation
struct CalendarManager
```

##### Methods

###### `AddLocalEvent`

/ CalendarManager.add_local_event.

```foundation
fn AddLocalEvent(self, evt CalendarEvent) void
```

###### `DeleteLocalEvent`

/ CalendarManager.delete_local_event.

```foundation
fn DeleteLocalEvent(self, id String) void
```

###### `DisconnectEventsChanged`

```foundation
fn DisconnectEventsChanged(self, id i32) void
```

###### `DisconnectProvidersChanged`

```foundation
fn DisconnectProvidersChanged(self, id i32) void
```

###### `GetEvents`

/ CalendarManager.get_events: gathers the visible providers one after another.

```foundation
fn GetEvents(self, start DateTime, end DateTime, $done fn($Vec<CalendarEvent>) void) void
```

###### `GetProvider`

/ CalendarManager.get_provider.

```foundation
fn GetProvider(self, id String) Option<CalendarProvider>
```

###### `GetProviders`

/ CalendarManager.get_providers.

```foundation
fn GetProviders(self) Vec<CalendarProvider>
```

###### `GetWritableProviders`

/ CalendarManager.get_writable_providers.

```foundation
fn GetWritableProviders(self) Vec<WritableCalendarProvider>
```

###### `OnEventsChanged`

/ Signal events_changed.

```foundation
fn OnEventsChanged(self, $handler fn() void) i32
```

###### `OnProvidersChanged`

/ Signal providers_changed.

```foundation
fn OnProvidersChanged(self, $handler fn() void) i32
```

###### `RegisterProvider`

/ CalendarManager.register_provider.

```foundation
fn RegisterProvider(self, provider CalendarProvider) void
```

###### `Search`

/ CalendarManager.search.

```foundation
fn Search(self, query String, start DateTime, end DateTime, $done fn($Vec<CalendarEvent>) void) void
```

###### `UnregisterProvider`

/ CalendarManager.unregister_provider.

```foundation
fn UnregisterProvider(self, id String) void
```

###### `UpdateLocalEvent`

/ CalendarManager.update_local_event.

```foundation
fn UpdateLocalEvent(self, evt CalendarEvent) void
```

#### `CalendarMonthView`

/ Singularity.Widgets.CalendarMonthView.

```foundation
struct CalendarMonthView
```

Fields:

- `Root Box`

##### Methods

###### `DisconnectCreateRequested`

```foundation
fn DisconnectCreateRequested(self, id i32) void
```

###### `DisconnectDaySelected`

```foundation
fn DisconnectDaySelected(self, id i32) void
```

###### `DisconnectEventActivated`

```foundation
fn DisconnectEventActivated(self, id i32) void
```

###### `OnCreateRequested`

/ Signal create_requested.

```foundation
fn OnCreateRequested(self, $handler fn(CalendarCreateRequest) void) i32
```

###### `OnDaySelected`

/ Signal day_selected.

```foundation
fn OnDaySelected(self, $handler fn(DateTime) void) i32
```

###### `OnEventActivated`

/ Signal event_activated.

```foundation
fn OnEventActivated(self, $handler fn(CalendarEventActivation) void) i32
```

###### `Refresh`

/ CalendarMonthView.refresh.

```foundation
fn Refresh(self) void
```

###### `SetDate`

/ CalendarMonthView.set_date.

```foundation
fn SetDate(self, date DateTime) void
```

###### `SetShowWeekends`

/ show_weekends setter.

```foundation
fn SetShowWeekends(self, value bool) void
```

###### `Share`

```foundation
fn Share(self) CalendarMonthView
```

###### `ShowWeekends`

/ show_weekends.

```foundation
fn ShowWeekends(self) bool
```

#### `CalendarNavPicker`

A small month grid with previous and next buttons and a Today button,
for picking one day.

```foundation
struct CalendarNavPicker
```

Fields:

- `Root Box`

  Holds the picker.

##### Methods

###### `DisplayedMonth`

Returns the month shown, 1 to 12.

```foundation
fn DisplayedMonth(self) i32
```

###### `DisplayedYear`

Returns the year of the month shown.

```foundation
fn DisplayedYear(self) i32
```

###### `OnDateSelected`

Adds a handler run with the year, month and day picked.

```foundation
fn OnDateSelected(self, $handler fn(i32, i32, i32) void) void
```

###### `OnMonthChanged`

Adds a handler run with the year and month shown when it changes.

```foundation
fn OnMonthChanged(self, $handler fn(i32, i32) void) void
```

###### `OnTodayClicked`

Adds a handler run when Today is clicked.

```foundation
fn OnTodayClicked(self, $handler fn() void) void
```

###### `SetBusyDays`

Marks days, written as YYYY-MM-DD, as busy.

```foundation
fn SetBusyDays(self, days List) void
```

###### `SetDate`

Shows the month of a day and selects the day.

```foundation
fn SetDate(self, year i32, month i32, day i32) void
```

#### `CalendarProvider`

/ Singularity.Calendar.CalendarProvider: a registered calendar source.

```foundation
struct CalendarProvider
```

##### Methods

###### `Color`

```foundation
fn Color(self) String
```

###### `DisconnectEventsChanged`

```foundation
fn DisconnectEventsChanged(self, id i32) void
```

###### `EmitEventsChanged`

```foundation
fn EmitEventsChanged(self) void
```

###### `GetEvents`

/ CalendarProvider.get_events.

```foundation
fn GetEvents(self, start DateTime, end DateTime, $done fn($Result<Vec<CalendarEvent>, String>) void) void
```

###### `Id`

```foundation
fn Id(self) String
```

###### `ImportFile`

/ CalendarProvider.import_file.

```foundation
fn ImportFile(self, path String, $done fn($Result<void, String>) void) void
```

###### `IsVisible`

```foundation
fn IsVisible(self) bool
```

###### `Kind`

```foundation
fn Kind(self) CalendarProviderKind
```

###### `Name`

```foundation
fn Name(self) String
```

###### `OnEventsChanged`

/ Signal events_changed.

```foundation
fn OnEventsChanged(self, $handler fn() void) i32
```

###### `SetIsVisible`

/ is_visible setter: emits events-changed when the value changes.

```foundation
fn SetIsVisible(self, value bool) void
```

###### `Share`

```foundation
fn Share(self) CalendarProvider
```

###### `StoreColor`

/ Updates the colour kept for the provider.

```foundation
fn StoreColor(self, value String) void
```

###### `StoreName`

/ Updates the display name kept for the provider.

```foundation
fn StoreName(self, value String) void
```

###### `Writable`

/ provider as WritableCalendarProvider.

```foundation
fn Writable(self) Option<WritableCalendarProvider>
```

#### `CalendarProviderOps`

/ The operations a calendar source implements; the writable ones are None on read-only sources.

```foundation
struct CalendarProviderOps
```

Fields:

- `GetEvents fn(DateTime, DateTime, $fn($Result<Vec<CalendarEvent>, String>) void) void`
- `ImportFile fn(String, $fn($Result<void, String>) void) void`
- `VisibilityChanged Option<fn(bool) void>`
- `AddEvent Option<fn(CalendarEvent) void>`
- `DeleteEvent Option<fn(String) void>`
- `UpdateEvent Option<fn(CalendarEvent) void>`
- `FindEvent Option<fn(String) Option<CalendarEvent>>`
- `ExportFile Option<fn(String, $fn($Result<void, String>) void) void>`

#### `CalendarTimeGrid`

/ Singularity.Widgets.CalendarTimeGrid: the hour grid of the week and day views.

```foundation
struct CalendarTimeGrid
```

Fields:

- `Root Box`

##### Methods

###### `DisconnectCreateRequested`

```foundation
fn DisconnectCreateRequested(self, id i32) void
```

###### `DisconnectDaySelected`

```foundation
fn DisconnectDaySelected(self, id i32) void
```

###### `DisconnectEventActivated`

```foundation
fn DisconnectEventActivated(self, id i32) void
```

###### `DisconnectEventCopied`

```foundation
fn DisconnectEventCopied(self, id i32) void
```

###### `DisconnectEventMoved`

```foundation
fn DisconnectEventMoved(self, id i32) void
```

###### `OnCreateRequested`

/ Signal create_requested.

```foundation
fn OnCreateRequested(self, $handler fn(CalendarCreateRequest) void) i32
```

###### `OnDaySelected`

/ Signal day_selected.

```foundation
fn OnDaySelected(self, $handler fn(DateTime) void) i32
```

###### `OnEventActivated`

/ Signal event_activated.

```foundation
fn OnEventActivated(self, $handler fn(CalendarEventActivation) void) i32
```

###### `OnEventCopied`

/ Signal event_copied.

```foundation
fn OnEventCopied(self, $handler fn(CalendarEventShift) void) i32
```

###### `OnEventMoved`

/ Signal event_moved.

```foundation
fn OnEventMoved(self, $handler fn(CalendarEventShift) void) i32
```

###### `RangeStart`

/ range_start.

```foundation
fn RangeStart(self) Option<DateTime>
```

###### `Refresh`

/ CalendarTimeGrid.refresh.

```foundation
fn Refresh(self) void
```

###### `ScrollToTime`

/ CalendarTimeGrid.scroll_to_time: shows `time` near the top with an hour of context above it; before the view
/ is shown the position is kept and applied when it appears.

```foundation
fn ScrollToTime(self, time DateTime) void
```

###### `ScrollToWorkingHours`

/ CalendarTimeGrid.scroll_to_working_hours.

```foundation
fn ScrollToWorkingHours(self) void
```

###### `SetDate`

/ CalendarTimeGrid.set_date.

```foundation
fn SetDate(self, date DateTime) void
```

###### `SetShowWeekends`

/ show_weekends setter.

```foundation
fn SetShowWeekends(self, value bool) void
```

###### `Share`

```foundation
fn Share(self) CalendarTimeGrid
```

###### `ShowWeekends`

/ show_weekends.

```foundation
fn ShowWeekends(self) bool
```

#### `Call`

Carries one D-Bus method call that arrived as an application message.

```foundation
struct Call
```

Fields:

- `Invocation Invocation`

  Replies to the caller, once.
- `Parameters Variant`

  Holds the parameters of the call.

#### `Callback`

/ A callback that every step of an asynchronous chain can hold and call: copies share one function, so a
/ closure can pass it on without consuming what it captured.

```foundation
struct Callback<T>
```

##### Methods

###### `Call`

```foundation
fn Call<T>(self, value T) void
```

###### `Clone`

```foundation
fn Clone<T>(self) Callback<T>
```

#### `Carousel`

Holds pages shown one at a time with sliding transitions and a row of
dots, moved by horizontal scrolling or a swipe.

```foundation
struct Carousel
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `AppendPage`

Adds a page at the end; the first page added is shown.

```foundation
fn AppendPage(self, page Widget) void
```

###### `Clear`

Removes every page.

```foundation
fn Clear(self) void
```

###### `Interactive`

Tells whether scrolling and swiping move between pages.

```foundation
fn Interactive(self) bool
```

###### `NthPage`

Returns the page at an index.

```foundation
fn NthPage(self, index i32) Option<WidgetRef>
```

###### `OnPageChanged`

Calls a handler with the index of each page shown.

```foundation
fn OnPageChanged(self, $handler fn(i32) void) void
```

###### `PageCount`

Returns the number of pages.

```foundation
fn PageCount(self) i32
```

###### `Position`

Returns the index of the page shown.

```foundation
fn Position(self) i32
```

###### `ScrollToIndex`

Shows the page at an index, sliding when animate is set.

```foundation
fn ScrollToIndex(self, index i32, animate bool) void
```

###### `ScrollToPage`

Shows a page that was added before.

```foundation
fn ScrollToPage(self, page Widget, animate bool) void
```

###### `SetInteractive`

Lets scrolling and swiping move between pages, or not.

```foundation
fn SetInteractive(self, interactive bool) void
```

###### `SetShowIndicator`

Shows or hides the dots.

```foundation
fn SetShowIndicator(self, shown bool) void
```

###### `SetTransitionDuration`

Changes the length of a page change in milliseconds.

```foundation
fn SetTransitionDuration(self, milliseconds u32) void
```

###### `ShowIndicator`

Tells whether the dots are shown.

```foundation
fn ShowIndicator(self) bool
```

###### `TransitionDuration`

Returns the length of a page change in milliseconds.

```foundation
fn TransitionDuration(self) u32
```

#### `ChildPlacement`

Holds the size and place a transformed child is laid out at.

```foundation
struct ChildPlacement
```

Fields:

- `Width i32`

  Holds the width.
- `Height i32`

  Holds the height.
- `X f64`

  Holds the horizontal offset.
- `Y f64`

  Holds the vertical offset.

#### `ChildTransform`

Moves and scales a child at layout time without its parent knowing,
for motion that must not change the layout around it.

```foundation
struct ChildTransform
```

Implements: `Animatable`.

Fields:

- `Child WidgetRef`

  Holds the child.

##### Methods

###### `ClockWidget`

```foundation
fn ClockWidget(self) Option<WidgetRef>
```

###### `Hold`

Tells whether the child stays laid out by the transform even at
rest.

```foundation
fn Hold(self) bool
```

###### `IsIdentity`

Tells whether the transform leaves the child untouched.

```foundation
fn IsIdentity(self) bool
```

###### `MotionKey`

Returns the child the motion is remembered on.

```foundation
fn MotionKey(self) String
```

###### `OriginX`

Returns the horizontal origin of the scale, from 0 to 1.

```foundation
fn OriginX(self) f64
```

###### `OriginY`

Returns the vertical origin of the scale, from 0 to 1.

```foundation
fn OriginY(self) f64
```

###### `ReadNumber`

```foundation
fn ReadNumber(self, property String) f64
```

###### `ResetTransform`

Puts the child back where its parent places it.

```foundation
fn ResetTransform(self) void
```

###### `ScaleX`

Returns the horizontal scale.

```foundation
fn ScaleX(self) f64
```

###### `ScaleY`

Returns the vertical scale.

```foundation
fn ScaleY(self) f64
```

###### `SetHold`

Keeps the child laid out by the transform even at rest.

```foundation
fn SetHold(self, hold bool) void
```

###### `SetOriginX`

Changes the horizontal origin of the scale.

```foundation
fn SetOriginX(self, value f64) void
```

###### `SetOriginY`

Changes the vertical origin of the scale.

```foundation
fn SetOriginY(self, value f64) void
```

###### `SetPlacement`

Lays the child out at the size and place a closure returns, instead
of filling its parent.

```foundation
fn SetPlacement(self, $placement fn() ChildPlacement) void
```

###### `SetScaleX`

Changes the horizontal scale.

```foundation
fn SetScaleX(self, value f64) void
```

###### `SetScaleY`

Changes the vertical scale.

```foundation
fn SetScaleY(self, value f64) void
```

###### `SetTranslateX`

Changes the horizontal shift.

```foundation
fn SetTranslateX(self, value f64) void
```

###### `SetTranslateY`

Changes the vertical shift.

```foundation
fn SetTranslateY(self, value f64) void
```

###### `TranslateX`

Returns the horizontal shift.

```foundation
fn TranslateX(self) f64
```

###### `TranslateY`

Returns the vertical shift.

```foundation
fn TranslateY(self) f64
```

###### `WriteNumber`

Writes one of the numbers ReadNumber reads and lays the child out
again.

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `Chip`

/ A single tab chip: a pill with a label and a close button.

```foundation
struct Chip
```

Fields:

- `Root Box`

##### Methods

###### `Active`

```foundation
fn Active(self) bool
```

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

###### `BeginRename`

/ Turns the label into an inline field; Enter or leaving it commits, Escape cancels.

```foundation
fn BeginRename(self) void
```

###### `Closable`

```foundation
fn Closable(self) bool
```

###### `CloseTooltip`

```foundation
fn CloseTooltip(self) String
```

###### `Id`

```foundation
fn Id(self) String
```

###### `Label`

```foundation
fn Label(self) String
```

###### `OnActivated`

```foundation
fn OnActivated(self, $handler fn() void) void
```

###### `OnCloseRequested`

```foundation
fn OnCloseRequested(self, $handler fn() void) void
```

###### `OnContextRequested`

/ Runs handler on secondary click or long press, with the position in chip coordinates.

```foundation
fn OnContextRequested(self, $handler fn(f64, f64) void) void
```

###### `OnDoubleActivated`

```foundation
fn OnDoubleActivated(self, $handler fn() void) void
```

###### `OnRenameCancelled`

```foundation
fn OnRenameCancelled(self, $handler fn() void) void
```

###### `OnRenamed`

/ Runs handler with the new label when an inline rename changed it.

```foundation
fn OnRenamed(self, $handler fn(String) void) void
```

###### `Renaming`

```foundation
fn Renaming(self) bool
```

###### `SetActive`

```foundation
fn SetActive(self, active bool) void
```

###### `SetClosable`

```foundation
fn SetClosable(self, closable bool) void
```

###### `SetCloseTooltip`

/ The tooltip of the close button; an empty text for none.

```foundation
fn SetCloseTooltip(self, tooltip String) void
```

###### `SetColor`

/ Shows a small colour dot before the label, or takes it away.

```foundation
fn SetColor(self, color Option<Color>) void
```

###### `SetEllipsize`

/ Turns the ellipsis of the label on or off; without it the full label always shows.

```foundation
fn SetEllipsize(self, ellipsize bool) void
```

###### `SetLabel`

```foundation
fn SetLabel(self, label String) void
```

###### `SetLabelChars`

/ The visible character bounds when the ellipsis is on.

```foundation
fn SetLabelChars(self, minimum i32, maximum i32) void
```

###### `SetMenuModel`

/ The menu shown on secondary click or long press, or none.

```foundation
fn SetMenuModel(self, menu Option<MenuModel>) void
```

###### `SetPrefix`

/ Shows a widget before the label, such as an icon or a status dot, replacing the previous one.

```foundation
fn SetPrefix(self, widget Option<WidgetRef>) void
```

#### `ChipBar`

/ Holds a bar of chips, one per item, such as the tabs of a pane.
/
/ Each chip carries its id as its widget name. Choosing a chip posts
/ activateCode and its close button posts closeCode, both with the chip
/ as the event item; read the id with ChipId. Reordering by dragging
/ posts reorderCode; read the new order with Ids.

```foundation
struct ChipBar
```

Fields:

- `Root Box`

  Holds the bar.

##### Methods

###### `Add`

/ Adds a chip at the end.

```foundation
fn Add(self, id String, label String) void
```

###### `AddChip`

/ Adds a chip built apart, wired and styled as the others.

```foundation
fn AddChip(self, chip Chip) void
```

###### `BeginRename`

/ Turns the label of a chip into an inline field.

```foundation
fn BeginRename(self, id String) void
```

###### `Chip`

/ The chip with an id, for anchoring popovers or changing it.

```foundation
fn Chip(self, id String) Option<Chip>
```

###### `Clone`

/ Another handle on the same bar.

```foundation
fn Clone(self) ChipBar
```

###### `Count`

```foundation
fn Count(self) i32
```

###### `EllipsizeLabels`

```foundation
fn EllipsizeLabels(self) bool
```

###### `Ids`

/ Lists the chip ids in order.

```foundation
fn Ids(self) List
```

###### `OnActivated`

/ Runs handler with the id of a chip that was clicked.

```foundation
fn OnActivated(self, $handler fn(String) void) void
```

###### `OnClosed`

/ Runs handler with the id of a chip whose close button was clicked.

```foundation
fn OnClosed(self, $handler fn(String) void) void
```

###### `OnContextRequested`

/ Runs handler with the id of a chip on secondary click or long press.

```foundation
fn OnContextRequested(self, $handler fn(String) void) void
```

###### `OnDetached`

/ Runs handler with the id of a chip dropped outside its window.

```foundation
fn OnDetached(self, $handler fn(String) void) void
```

###### `OnDoubleActivated`

/ Runs handler with the id of a chip clicked twice.

```foundation
fn OnDoubleActivated(self, $handler fn(String) void) void
```

###### `OnRenameCancelled`

```foundation
fn OnRenameCancelled(self, $handler fn(String) void) void
```

###### `OnRenamed`

/ Runs handler with the id and the new label when an inline rename changed it.

```foundation
fn OnRenamed(self, $handler fn(String, String) void) void
```

###### `OnReordered`

/ Runs handler with the ids in their new order after the user dragged a chip.

```foundation
fn OnReordered(self, $handler fn(List) void) void
```

###### `Owns`

```foundation
fn Owns(self, item Widget) bool
```

###### `Remove`

/ Takes a chip away.

```foundation
fn Remove(self, id String) void
```

###### `Reorderable`

```foundation
fn Reorderable(self) bool
```

###### `SetActive`

/ Marks one chip as the active one; an empty id marks none.

```foundation
fn SetActive(self, id String) void
```

###### `SetBarStyle`

```foundation
fn SetBarStyle(self, style ChipBarStyle) void
```

###### `SetChipClosable`

```foundation
fn SetChipClosable(self, id String, closable bool) void
```

###### `SetChipColor`

```foundation
fn SetChipColor(self, id String, color Option<Color>) void
```

###### `SetChipMenu`

```foundation
fn SetChipMenu(self, id String, menu Option<MenuModel>) void
```

###### `SetChipPrefix`

```foundation
fn SetChipPrefix(self, id String, widget Option<WidgetRef>) void
```

###### `SetCloseTooltip`

/ The tooltip of every close button; an empty text for none.

```foundation
fn SetCloseTooltip(self, tooltip String) void
```

###### `SetDetachable`

/ Lets a chip dropped outside its window ask to be detached.

```foundation
fn SetDetachable(self, detachable bool) void
```

###### `SetEllipsizeLabels`

```foundation
fn SetEllipsizeLabels(self, ellipsize bool) void
```

###### `SetLabel`

/ Changes the label of a chip.

```foundation
fn SetLabel(self, id String, label String) void
```

###### `SetLabelChars`

/ The visible label width in characters when the ellipsis is on.

```foundation
fn SetLabelChars(self, minimum i32, maximum i32) void
```

###### `SetReorderable`

/ Lets the user drag chips to another place; on at first.

```foundation
fn SetReorderable(self, reorderable bool) void
```

#### `ChoiceAction`

/ Holds an action whose state is one of several named choices.

```foundation
struct ChoiceAction
```

Fields:

- `Native SimpleAction`

##### Methods

###### `SetChoice`

```foundation
fn SetChoice(self, choice String) void
```

###### `SetEnabled`

```foundation
fn SetEnabled(self, enabled bool) void
```

#### `ChoiceButton`

Shows the chosen item of a list and opens the list as a menu with a
check on the chosen one, scrolling when long and filtered by a search
field when asked.

```foundation
struct ChoiceButton
```

Fields:

- `Button Button`

  Holds the button.

##### Methods

###### `AsWidget`

/ Returns the underlying widget reference.

```foundation
fn AsWidget(self) WidgetRef
```

###### `Labels`

/ Returns the texts of the choices in their order.

```foundation
fn Labels(self) List
```

###### `Model`

/ Returns the list the button chooses from.

```foundation
fn Model(self) Option<ListModel>
```

###### `OnSelected`

Runs a handler when the choice changes.

```foundation
fn OnSelected(self, $handler fn(u32) void) void
```

###### `RestoreWidgetState`

Restores a choice saved by SaveWidgetState.

```foundation
fn RestoreWidgetState(self, state Variant) void
```

###### `SaveWidgetState`

Returns the choice to keep across a move.

```foundation
fn SaveWidgetState(self) Variant
```

###### `Selected`

Returns the index of the chosen item, or 4294967295 for none.

```foundation
fn Selected(self) u32
```

###### `SelectedItem`

Returns the chosen item.

```foundation
fn SelectedItem(self) Option<ModelItem>
```

###### `SetDescriptions`

Sets a description per item, shown under the label in the menu.

```foundation
fn SetDescriptions(self, descriptions List) void
```

###### `SetEnableSearch`

Shows a search field over the menu.

```foundation
fn SetEnableSearch(self, enabled bool) void
```

###### `SetIconNames`

Sets an icon per item, by index.

```foundation
fn SetIconNames(self, icons List) void
```

###### `SetIconOnly`

Shows only the icon of the chosen item, when it has one.

```foundation
fn SetIconOnly(self, iconOnly bool) void
```

###### `SetLabelFunc`

Names items with a function instead of their string.

```foundation
fn SetLabelFunc(self, $label fn(ModelItem) String) void
```

###### `SetModel`

Replaces the list; the first item gets chosen.

```foundation
fn SetModel(self, model Option<ListModel>) void
```

###### `SetSelected`

Chooses an item by index.

```foundation
fn SetSelected(self, value u32) void
```

###### `SetStrings`

Replaces the list with plain strings.

```foundation
fn SetStrings(self, strings List) void
```

#### `CircularProgress`

Holds a ring that fills clockwise from the top to show a fraction, with
an optional label in its middle, drawn in the foreground colour unless a
colour is set.

```foundation
struct CircularProgress
```

Fields:

- `Widget WidgetRef`

  Holds the drawing area.

##### Methods

###### `Fraction`

Returns the filled part, from 0 to 1.

```foundation
fn Fraction(self) f64
```

###### `SetColor`

Changes the ring colour, such as "#3584e4"; an empty colour follows
the foreground colour.

```foundation
fn SetColor(self, color String) void
```

###### `SetFraction`

Changes the filled part, from 0 to 1.

```foundation
fn SetFraction(self, fraction f64) void
```

###### `SetLabel`

Changes the text in the middle; an empty text shows none.

```foundation
fn SetLabel(self, label String) void
```

#### `ClockTime`

A local time of day.

```foundation
struct ClockTime
```

Fields:

- `Minutes i32`

  Minutes since local midnight.
- `Seconds i32`

  Seconds into the current minute.

#### `Color`

```foundation
struct Color
```

Fields:

- `Red f64`

  Holds the red component.
- `Green f64`

  Holds the green component.
- `Blue f64`

  Holds the blue component.
- `Alpha f64`

  Holds the opacity.

#### `ColorPick`

Holds how a colour pick ended and the colour when one was picked.

```foundation
struct ColorPick
```

Fields:

- `Outcome ColorPickOutcome`

  Tells how the pick ended.
- `Color Color`

  Holds the colour, opaque, when one was picked.
- `Detail String`

  Holds the error text of a failed call.

#### `ColorPickerButton`

Shows a colour as a rounded swatch and opens the colour chooser and the
recent picks to change it.

```foundation
struct ColorPickerButton
```

Fields:

- `Button Button`

  Holds the button.

##### Methods

###### `Color`

Returns the colour.

```foundation
fn Color(self) Color
```

###### `OnColorChanged`

Runs a handler with each colour the user picks.

```foundation
fn OnColorChanged(self, $handler fn(Color) void) void
```

###### `Pick`

Shows another colour and reports it as chosen.

```foundation
fn Pick(self, color Color) void
```

###### `SetColor`

Shows another colour.

```foundation
fn SetColor(self, color Color) void
```

#### `ColorSchemePreview`

Holds a 140x80 preview swatch for a TerminalTheme.

```foundation
struct ColorSchemePreview
```

Fields:

- `Widget WidgetRef`

  Holds the drawing area widget.

##### Methods

###### `Selected`

Tells whether this swatch is selected.

```foundation
fn Selected(self) bool
```

###### `SetSelected`

Marks this swatch selected or unselected and redraws it.

```foundation
fn SetSelected(self, selected bool) void
```

#### `ColorSchemeRow`

Holds a PreferencesRow displaying a FlowBox of colour-scheme swatches.

```foundation
struct ColorSchemeRow
```

Fields:

- `Row PreferencesRow`

  Holds the underlying PreferencesRow.

##### Methods

###### `CurrentScheme`

Returns the currently selected scheme id.

```foundation
fn CurrentScheme(self) String
```

###### `OnSchemeSelected`

Registers a callback invoked with the chosen scheme id when clicked.

```foundation
fn OnSchemeSelected(self, $handler fn(String) void) void
```

###### `SetCurrentScheme`

Updates the selected scheme id and refreshes swatch selection state.

```foundation
fn SetCurrentScheme(self, schemeId String) void
```

#### `ColorStop`

/ Holds a colour and its position along a gradient.

```foundation
struct ColorStop
```

Implements: `Cloner<ColorStop>`.

Fields:

- `Offset f64`
- `Color Color`

##### Methods

###### `Clone`

```foundation
fn Clone(self) ColorStop
```

#### `ColorSwatch`

Holds a rounded swatch of a colour, drawn over a checkerboard when the
colour is translucent.

```foundation
struct ColorSwatch
```

Fields:

- `Widget WidgetRef`

  Holds the drawing area.

##### Methods

###### `Color`

Returns the colour shown.

```foundation
fn Color(self) Color
```

###### `SetColor`

Shows another colour.

```foundation
fn SetColor(self, color Color) void
```

#### `ColumnBrowser`

/ Holds columns side by side in a horizontal scroller.

```foundation
struct ColumnBrowser
```

Fields:

- `Root Box`

##### Methods

###### `Clear`

```foundation
fn Clear(self) void
```

###### `Hadjustment`

```foundation
fn Hadjustment(self) Adjustment
```

###### `OnPaneAdded`

```foundation
fn OnPaneAdded(self, $handler fn(i32, ColumnBrowserPane) void) void
```

###### `OnPaneRemoved`

```foundation
fn OnPaneRemoved(self, $handler fn(i32) void) void
```

###### `Pane`

```foundation
fn Pane(self, index i32) Option<ColumnBrowserPane>
```

###### `PaneCount`

```foundation
fn PaneCount(self) i32
```

###### `PopTo`

```foundation
fn PopTo(self, index i32) void
```

###### `PushPane`

```foundation
fn PushPane(self, width i32) ColumnBrowserPane
```

###### `SetViewport`

```foundation
fn SetViewport(self, start i32, size i32) void
```

#### `ColumnBrowserPane`

/ Holds a scrolling column or a status page while it is empty.

```foundation
struct ColumnBrowserPane
```

Fields:

- `Root Box`

##### Methods

###### `ListBox`

```foundation
fn ListBox(self) ListBox
```

###### `Scroll`

```foundation
fn Scroll(self) ScrolledWindow
```

###### `SetEmpty`

```foundation
fn SetEmpty(self, iconName String, title String, description String) void
```

###### `SetFilled`

```foundation
fn SetFilled(self) void
```

#### `CommandCapture`

/ Owns the current output capture of a UI action.

```foundation
struct CommandCapture
```

#### `CommandPalette`

Holds a command palette: an overlay search over a set of commands that
runs the one picked.

```foundation
struct CommandPalette
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `Close`

Hides the palette.

```foundation
fn Close(self) void
```

###### `Fill`

Replaces the commands with count of them, each made by item from its
index; run is called with the index of the command picked.

```foundation
fn Fill(self, count i32, item fn(i32) CommandPaletteItem, $run fn(i32) void) void
```

###### `OnCloseRequested`

Calls a handler when the palette asks to be closed.

```foundation
fn OnCloseRequested(self, $handler fn() void) void
```

###### `Open`

Shows the palette and focuses its field.

```foundation
fn Open(self) void
```

###### `SetItems`

Replaces the commands; run is called with the index of the command
picked.

```foundation
fn SetItems(self, items [CommandPaletteItem], $run fn(i32) void) void
```

#### `CommandPaletteItem`

Holds one command of a command palette.

```foundation
struct CommandPaletteItem
```

Fields:

- `IconName String`

  Holds the icon name.
- `Title String`

  Holds the title.
- `Subtitle String`

  Holds an optional line under the title, empty for none.
- `Hotkey String`

  Holds an optional shortcut label, empty for none.
- `Category String`

  Holds the category.

#### `CommandProcess`

/ A child process with optional standard input and output pipes.

```foundation
struct CommandProcess
```

##### Methods

###### `Clone`

```foundation
fn Clone(self) CommandProcess
```

###### `Collect`

```foundation
fn Collect(self, $input Option<own Bytes>, limit u64, $done fn(bool, String) void) void
```

###### `ForceExit`

```foundation
fn ForceExit(self) void
```

###### `Identifier`

```foundation
fn Identifier(self) String
```

###### `ReadBytes`

/ g_input_stream_read_bytes_async on the output pipe: up to count bytes, empty at the end of the stream, None on a
/ read error.

```foundation
fn ReadBytes(self, count u64, $done fn(Option<own Bytes>) void) void
```

###### `ReadLine`

```foundation
fn ReadLine(self, $done fn(Option<String>) void) void
```

###### `ReadOutput`

```foundation
fn ReadOutput(self, $done fn(bool, bool, String) void) void
```

###### `Reload`

```foundation
fn Reload(self) void
```

###### `Terminate`

```foundation
fn Terminate(self) void
```

###### `Wait`

```foundation
fn Wait(self, $done fn(bool) void) void
```

###### `WaitStatus`

```foundation
fn WaitStatus(self, $done fn(i32, String) void) void
```

###### `WriteInput`

/ g_output_stream_write_all_async on the input pipe: done gets whether every byte was written.

```foundation
fn WriteInput(self, $data own Bytes, $done fn(bool) void) void
```

###### `WriteText`

/ Writes text to the input pipe before returning, so that several writes keep their order.

```foundation
fn WriteText(self, value String) bool
```

#### `CommandResult`

/ The exit status and captured streams of a command.

```foundation
struct CommandResult
```

Fields:

- `Succeeded bool`
- `ExitCode i32`
- `Output String`
- `ErrorOutput String`

#### `CommitInfo`

/ Holds one commit of a log.

```foundation
struct CommitInfo
```

Implements: `Cloner<CommitInfo>`.

Fields:

- `Hash String`
- `ShortHash String`
- `Subject String`
- `AuthorName String`
- `AuthorEmail String`
- `DateIso String`
- `RelativeDate String`
- `Parents List`
- `Refs List`
- `Lane i32`

  / Holds the column of the commit in the history graph.

##### Methods

###### `Clone`

```foundation
fn Clone(self) CommitInfo
```

#### `Compute`

Shares computed results between Sinty apps through sinty-compute.

A Compute is a plain value: work on worker threads may capture it.
Without sinty-compute every call simply runs its producer.

```foundation
struct Compute
```

##### Methods

###### `Call`

Returns the bytes stored under key in region, running produce
only when no app has computed them yet.

```foundation
fn Call(self, region u32, key Bytes, $produce fn() own Bytes) own Bytes
```

#### `ConfirmDialog`

Holds an app dialog that asks one question: an optional icon and text,
a custom area, then Cancel, another action and the main action.

```foundation
struct ConfirmDialog
```

Fields:

- `Dialog AppDialog`

  Holds the dialog.

##### Methods

###### `Answer`

/ Answers as if the person had picked a button.

```foundation
fn Answer(self, response ConfirmResponse) void
```

###### `CancelLabel`

Returns the label of Cancel.

```foundation
fn CancelLabel(self) String
```

###### `CloseDialog`

Closes the dialog without an answer of its own.

```foundation
fn CloseDialog(self) void
```

###### `ClosesOnPrimary`

Tells whether the main action closes the dialog.

```foundation
fn ClosesOnPrimary(self) bool
```

###### `CustomArea`

Returns the box between the text and the buttons, for extra
controls.

```foundation
fn CustomArea(self) Box
```

###### `FocusPrimary`

Moves the keyboard focus to the main action.

```foundation
fn FocusPrimary(self) void
```

###### `HasCancel`

Tells whether Cancel is shown.

```foundation
fn HasCancel(self) bool
```

###### `OnResponse`

/ Calls a handler with the answer.

```foundation
fn OnResponse(self, $handler fn(ConfirmResponse) void) void
```

###### `Present`

Shows the dialog.

```foundation
fn Present(self) void
```

###### `PrimaryLabel`

Returns the label of the main action.

```foundation
fn PrimaryLabel(self) String
```

###### `PrimarySensitive`

Tells whether the main action can be pressed.

```foundation
fn PrimarySensitive(self) bool
```

###### `SetCancelLabel`

Changes the label of Cancel.

```foundation
fn SetCancelLabel(self, label String) void
```

###### `SetClosesOnPrimary`

Keeps the dialog open after the main action, for one that checks
what was typed first.

```foundation
fn SetClosesOnPrimary(self, closes bool) void
```

###### `SetHasCancel`

Shows or hides Cancel; without it Escape answers with the main
action.

```foundation
fn SetHasCancel(self, shown bool) void
```

###### `SetPrimaryLabel`

Changes the label of the main action.

```foundation
fn SetPrimaryLabel(self, label String) void
```

###### `SetPrimarySensitive`

Enables or disables the main action.

```foundation
fn SetPrimarySensitive(self, sensitive bool) void
```

###### `SetSecondary`

Shows the other action with a label and a colour.

```foundation
fn SetSecondary(self, label String, style ConfirmActionStyle) void
```

#### `ConfirmRow`

Holds an action row with a delete button that asks for confirmation
in place, both from the button and from activating the row.

```foundation
struct ConfirmRow
```

Fields:

- `Action ActionRow`

  Holds the action row.

##### Methods

###### `OnConfirmed`

Runs a handler once the removal is confirmed.

```foundation
fn OnConfirmed(self, $handler fn() void) void
```

###### `SetCancelLabel`

Changes the label of the cancel button.

```foundation
fn SetCancelLabel(self, label String) void
```

###### `SetConfirmLabel`

Changes the label of the confirm button.

```foundation
fn SetConfirmLabel(self, label String) void
```

###### `SetSuggestConfirm`

Makes the confirm button the suggested one instead of cancel.

```foundation
fn SetSuggestConfirm(self, confirm bool) void
```

#### `ContentBin`

Holds one child and lets the window shrink below the child's minimum
width: the child keeps its minimum and is clipped.

```foundation
struct ContentBin
```

Fields:

- `Widget CustomWidget`

##### Methods

###### `Child`

```foundation
fn Child(self) Option<WidgetRef>
```

###### `ChildMinimumWidth`

```foundation
fn ChildMinimumWidth(self) i32
```

###### `SetChild`

```foundation
fn SetChild(self, child Option<WidgetRef>) void
```

#### `ContentWindow`

Holds an application window whose content brings its own window
controls, as hover bubbles over each pane.

```foundation
struct ContentWindow
```

Fields:

- `Window ApplicationWindow`

  Holds the window.
- `Content Box`

  Holds the content area.

#### `ContextMenu`

Holds a context menu: a popover of rows with icons, opened at a point.

```foundation
struct ContextMenu
```

Fields:

- `Popover Popover`

  Holds the popover.

##### Methods

###### `AddCheckItem`

Adds a row with a check mark shown while active.

```foundation
fn AddCheckItem(self, label String, active bool, $handler fn() void) void
```

###### `AddIconItem`

Adds a row with an icon such as an application icon; without one it
shows a generic program icon.

```foundation
fn AddIconItem(self, label String, $icon Option<Icon>, $handler fn() void) void
```

###### `AddItem`

Adds a row; choosing it closes the menu and runs the handler. An
empty icon shows none.

```foundation
fn AddItem(self, label String, icon String, $handler fn() void) void
```

###### `AddSeparator`

Adds a line between groups of rows.

```foundation
fn AddSeparator(self) void
```

###### `AddStyledItem`

Adds a row with a style class, such as "destructive".

```foundation
fn AddStyledItem(self, label String, icon String, cssClass String, $handler fn() void) void
```

###### `AddSubmenu`

Adds a row that opens a submenu at the same spot, and returns the
submenu to fill.

```foundation
fn AddSubmenu(self, label String, icon String) ContextMenu
```

###### `AddWidget`

Adds any widget to the menu.

```foundation
fn AddWidget(self, widget Widget) void
```

###### `EntryCount`

Returns how many items and submenus the menu holds.

```foundation
fn EntryCount(self) i32
```

###### `EntryLabel`

Returns the label of an item.

```foundation
fn EntryLabel(self, index i32) String
```

###### `EntryRow`

Returns the row of an item.

```foundation
fn EntryRow(self, index i32) WidgetRef
```

###### `EntrySubmenu`

Returns the submenu an item opens, if it opens one.

```foundation
fn EntrySubmenu(self, index i32) Option<ContextMenu>
```

###### `PointAt`

Points the menu at a spot of its parent.

```foundation
fn PointAt(self, x i32, y i32) void
```

###### `Popup`

Opens the menu.

```foundation
fn Popup(self) void
```

###### `RemoveTrailingSeparator`

Drops a separator left at the end of the menu.

```foundation
fn RemoveTrailingSeparator(self) void
```

#### `ContextRibbon`

Holds a contextual ribbon: tabs that switch between strips of tools,
with the toolbar style chosen in Settings for the application.

```foundation
struct ContextRibbon
```

Fields:

- `Root Box`

  Holds the ribbon.

##### Methods

###### `ActiveContext`

Returns the id of the context shown.

```foundation
fn ActiveContext(self) String
```

###### `AddContext`

Adds a context with its tab.

```foundation
fn AddContext(self, id String, title String, icon String) RibbonContext
```

###### `AppId`

Returns the application id the style is kept for.

```foundation
fn AppId(self) String
```

###### `Attach`

Puts the tabs among the bubbles of a window.

```foundation
fn Attach(self, window AppWindow) void
```

###### `Context`

Returns the context with an id.

```foundation
fn Context(self, id String) Option<RibbonContext>
```

###### `ContextAt`

Returns the context at an index.

```foundation
fn ContextAt(self, index i32) RibbonContext
```

###### `ContextCount`

Returns the number of contexts.

```foundation
fn ContextCount(self) i32
```

###### `OnContextChanged`

Runs a handler with the id of each context shown.

```foundation
fn OnContextChanged(self, $handler fn(String) void) void
```

###### `SetActiveContext`

Shows a context by id.

```foundation
fn SetActiveContext(self, id String) void
```

###### `SetTabsInRibbon`

Moves the tabs into a row inside the ribbon, or back where they
were, such as the window bubbles.

```foundation
fn SetTabsInRibbon(self, inside bool) void
```

###### `SetToolbarStyle`

Sets the toolbar style of every item.

```foundation
fn SetToolbarStyle(self, style ToolbarStyle) void
```

###### `Stack`

Returns the stack of strips.

```foundation
fn Stack(self) Stack
```

###### `Tabs`

Returns the tabs, a bubble switcher.

```foundation
fn Tabs(self) Switcher
```

###### `TabsInRibbon`

Tells whether the tabs show in a row inside the ribbon.

```foundation
fn TabsInRibbon(self) bool
```

###### `ToolbarStyle`

Returns the toolbar style.

```foundation
fn ToolbarStyle(self) ToolbarStyle
```

#### `ContractProvider`

Describes the installed app that answers an interface.

```foundation
struct ContractProvider
```

Fields:

- `Interface String`

  The D-Bus interface the app answers.
- `BusName String`

  The well-known bus name the app owns.
- `ObjectPath String`

  The object that answers the interface.
- `AppId String`

  The app id, the name of its desktop file without .desktop.

##### Methods

###### `Copy`

/ Another handle to the same description.

```foundation
fn Copy(self) ContractProvider
```

#### `ControlLayout`

Says which window controls a layout shows and on which side.

```foundation
struct ControlLayout
```

Fields:

- `OnStart bool`

  Tells whether the controls sit at the start.
- `Close bool`

  Shows the close button.
- `Minimize bool`

  Shows the minimize button.
- `Maximize bool`

  Shows the maximize button.

#### `ControlStrip`

Holds a strip of small controls along the top or bottom of a view.

```foundation
struct ControlStrip
```

Fields:

- `Box Box`

  Holds the strip.

##### Methods

###### `AddGroup`

Adds a linked group to put related buttons in.

```foundation
fn AddGroup(self) Box
```

###### `AddIconButton`

Adds a flat icon button.

```foundation
fn AddIconButton(self, iconName String, tooltip String, into Option<Box>) Button
```

###### `AddIconMenu`

Adds an icon button that opens a menu.

```foundation
fn AddIconMenu(self, iconName String, tooltip String, menu IsMenuModel, into Option<Box>) MenuButton
```

###### `AddIconToggle`

Adds a flat icon toggle.

```foundation
fn AddIconToggle(self, iconName String, tooltip String, into Option<Box>) ToggleButton
```

###### `AddNumericLabel`

Adds a label with tabular figures, for counts and positions.

```foundation
fn AddNumericLabel(self) Label
```

###### `AddSeparator`

Adds a thin vertical separator.

```foundation
fn AddSeparator(self) void
```

###### `AddSpacer`

Adds space that pushes what follows to the far end.

```foundation
fn AddSpacer(self) void
```

###### `AddTextButton`

Adds a flat text button.

```foundation
fn AddTextButton(self, label String, tooltip String) Button
```

###### `AddTextToggle`

Adds a flat text toggle.

```foundation
fn AddTextToggle(self, label String, tooltip String) ToggleButton
```

#### `CurveControl`

Holds the control points of a cubic bezier.

```foundation
struct CurveControl
```

Fields:

- `X1 f64`

  Holds the first control x.
- `Y1 f64`

  Holds the first control y.
- `X2 f64`

  Holds the second control x.
- `Y2 f64`

  Holds the second control y.

#### `CustomWidget`

```foundation
struct CustomWidget
```

Fields:

- `Widget CustomWidget`

##### Methods

###### `Adopt`

```foundation
fn Adopt(self, child Widget) void
```

###### `AdoptBefore`

```foundation
fn AdoptBefore(self, child Widget, next Widget) void
```

###### `AskHeightForWidth`

```foundation
fn AskHeightForWidth(self) void
```

###### `FollowChildRequestMode`

```foundation
fn FollowChildRequestMode(self) void
```

###### `OnAllocate`

```foundation
fn OnAllocate(self, $place fn(i32, i32, i32) void) void
```

###### `OnContains`

```foundation
fn OnContains(self, $contains fn(f64, f64) bool) void
```

###### `OnDraw`

```foundation
fn OnDraw(self, $draw fn(Snapshot, i32, i32) void) void
```

###### `OnMeasure`

```foundation
fn OnMeasure(self, $measure fn(i32, i32) Measure) void
```

###### `Redraw`

```foundation
fn Redraw(self) void
```

###### `Relayout`

```foundation
fn Relayout(self) void
```

###### `Release`

```foundation
fn Release(self, child Widget) void
```

#### `DBusActionGroup`

/ GDBusActionGroup: a remote org.gtk.Actions group followed over the session bus.

```foundation
struct DBusActionGroup
```

##### Methods

###### `Clone`

```foundation
fn Clone(self) DBusActionGroup
```

###### `Equal`

/ Reference identity, as GDBusActionGroup compares two proxies of the same group.

```foundation
fn Equal(self, other DBusActionGroup) bool
```

###### `Group`

/ The underlying action group, for menus that register it.

```foundation
fn Group(self) ActionGroup
```

###### `ListActions`

/ GActionGroup::list_actions.

```foundation
fn ListActions(self) own List<String>
```

###### `OnActionStateChanged`

/ GActionGroup::action-state-changed.

```foundation
fn OnActionStateChanged(self, $handler fn(String, Variant) void) Subscription
```

#### `DaemonOptions`

/ How a program without windows presents itself on the session bus.

```foundation
struct DaemonOptions
```

Fields:

- `Identifier String`

  Holds the bus name, which gives the object path too.
- `IdleMs u32`

  Holds how long the program stays with nothing held, in milliseconds.
- `Replaceable bool`

  Lets another copy started with --gapplication-replace take the name over.

#### `DataGridView`

Holds a scrolling grid of items from a list model.

```foundation
struct DataGridView
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `Grid`

```foundation
fn Grid(self) GridView
```

###### `MaxColumns`

Returns the most columns.

```foundation
fn MaxColumns(self) u32
```

###### `MinColumns`

Returns the fewest columns.

```foundation
fn MinColumns(self) u32
```

###### `OnBackgroundRightClicked`

Calls a handler with the point of a secondary click on the
background.

```foundation
fn OnBackgroundRightClicked(self, $handler fn(f64, f64) void) void
```

###### `OnItemActivated`

Calls a handler with the position of an activated item.

```foundation
fn OnItemActivated(self, $handler fn(u32) void) void
```

###### `Scroll`

```foundation
fn Scroll(self) ScrolledWindow
```

###### `SetFactory`

Builds the item widgets with a factory.

```foundation
fn SetFactory(self, factory IsListItemFactory) void
```

###### `SetMaxColumns`

Changes the most columns.

```foundation
fn SetMaxColumns(self, columns u32) void
```

###### `SetMinColumns`

Changes the fewest columns.

```foundation
fn SetMinColumns(self, columns u32) void
```

###### `SetSelectionModel`

Shows the items of a selection model.

```foundation
fn SetSelectionModel(self, model IsSelectionModel) void
```

#### `DataListView`

Holds a scrolling table of rows from a list model, one column per
field.

```foundation
struct DataListView
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `AddColumn`

Adds a column with a title whose cells come from a factory.

```foundation
fn AddColumn(self, title String, factory IsListItemFactory) ColumnViewColumn
```

###### `Columns`

```foundation
fn Columns(self) ColumnView
```

###### `EmitGroupToggle`

/ Requests that the owner toggle the group identified by its model key.

```foundation
fn EmitGroupToggle(self, group u64) void
```

###### `OnBackgroundRightClicked`

Calls a handler with the point of a secondary click on the
background.

```foundation
fn OnBackgroundRightClicked(self, $handler fn(f64, f64) void) void
```

###### `OnGroupToggleRequested`

```foundation
fn OnGroupToggleRequested(self, $handler fn(u64) void) void
```

###### `OnRowActivated`

Calls a handler with the position of an activated row.

```foundation
fn OnRowActivated(self, $handler fn(u32) void) void
```

###### `Scroll`

```foundation
fn Scroll(self) ScrolledWindow
```

###### `SetSelectionModel`

Shows the rows of a selection model.

```foundation
fn SetSelectionModel(self, model IsSelectionModel) void
```

#### `DbusmenuClient`

/ Dbusmenu.Client: follows the com.canonical.dbusmenu menu exported by one application.

```foundation
struct DbusmenuClient
```

##### Methods

###### `Clone`

```foundation
fn Clone(self) DbusmenuClient
```

###### `GetRoot`

/ Dbusmenu.Client.get_root: the root menu item of the last layout Load brought.

```foundation
fn GetRoot(self) Option<DbusmenuMenuitem>
```

###### `Load`

/ Fetches the whole layout, then tells done whether the application answered.

```foundation
fn Load(self, $done fn(bool) void) void
```

###### `OnChanged`

/ Dbusmenu.Client::layout-updated and the property changes of its items, until the subscriptions are released.

```foundation
fn OnChanged(self, $handler fn() void) [2]u32
```

#### `DbusmenuMenuitem`

/ Dbusmenu.Menuitem: one entry of the remote menu tree.

```foundation
struct DbusmenuMenuitem
```

##### Methods

###### `ChildDisplay`

/ Dbusmenu.Menuitem.property_get(child-display).

```foundation
fn ChildDisplay(self) String
```

###### `Clone`

```foundation
fn Clone(self) DbusmenuMenuitem
```

###### `Enabled`

/ Dbusmenu.Menuitem.property_get_bool(enabled).

```foundation
fn Enabled(self) bool
```

###### `GetId`

/ Dbusmenu.Menuitem.get_id.

```foundation
fn GetId(self) i32
```

###### `HandleEvent`

/ Dbusmenu.Menuitem.handle_event: sends the Event method for this item.

```foundation
fn HandleEvent(self, event String, value Variant, timestamp u32) void
```

###### `Label`

/ Dbusmenu.Menuitem.property_get(label).

```foundation
fn Label(self) String
```

###### `SendAboutToShow`

/ Dbusmenu.Menuitem.send_about_to_show.

```foundation
fn SendAboutToShow(self) void
```

###### `Shortcut`

/ Dbusmenu.Menuitem.property_get_variant(shortcut).

```foundation
fn Shortcut(self) Option<Variant>
```

###### `Visible`

/ Dbusmenu.Menuitem.property_get_bool(visible).

```foundation
fn Visible(self) bool
```

#### `DeclarativeShareTarget`

```foundation
struct DeclarativeShareTarget
```

Fields:

- `Id String`
- `Label String`
- `IconName String`
- `Description Option<String>`
- `Priority i32`
- `MimeTypes List`
- `Files bool`
- `Uris bool`
- `Text bool`
- `Multiple bool`
- `AppId Option<String>`
- `FilesAction Option<String>`
- `TextAction Option<String>`
- `CommandLine Option<String>`

##### Methods

###### `Clone`

/ Returns an independent copy.

```foundation
fn Clone(self) DeclarativeShareTarget
```

###### `Installed`

```foundation
fn Installed(self) bool
```

#### `DesktopApp`

An installed application: its desktop id, name, description and icon.

```foundation
struct DesktopApp
```

Implements: `Cloner<DesktopApp>`.

Fields:

- `Id String`

  The desktop id, such as org.example.App.desktop.
- `Name String`

  The name of the application.
- `Description String`

  The description, or empty.
- `Icon Option<Icon>`

  The icon, or nothing.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) DesktopApp
```

#### `DesktopPermission`

/ Holds a PolicyKit permission for the calling desktop process.

```foundation
struct DesktopPermission
```

##### Methods

###### `Allowed`

```foundation
fn Allowed(self) bool
```

###### `Clone`

```foundation
fn Clone(self) DesktopPermission
```

###### `OnAllowedChanged`

```foundation
fn OnAllowedChanged(self, $handler fn() void) PermissionSubscription
```

###### `Request`

```foundation
fn Request(self, acquire bool, $done fn(bool, String) void) void
```

#### `DetailPane`

/ Shows a side panel beside the content or over it in a narrow view.

```foundation
struct DetailPane
```

Fields:

- `Widget WidgetRef`

##### Methods

###### `AttachBackBubble`

```foundation
fn AttachBackBubble(self, window AppWindow) void
```

###### `MainMinWidth`

```foundation
fn MainMinWidth(self) i32
```

###### `OnOverlayModeChanged`

```foundation
fn OnOverlayModeChanged(self, $handler fn() void) void
```

###### `OnPanelClosed`

```foundation
fn OnPanelClosed(self, $handler fn() void) void
```

###### `OnPanelRevealedChanged`

```foundation
fn OnPanelRevealedChanged(self, $handler fn() void) void
```

###### `OverlayMode`

```foundation
fn OverlayMode(self) bool
```

###### `PanelRevealed`

```foundation
fn PanelRevealed(self) bool
```

###### `PanelWidth`

```foundation
fn PanelWidth(self) i32
```

###### `RevealPanel`

```foundation
fn RevealPanel(self) bool
```

###### `SetMainMinWidth`

```foundation
fn SetMainMinWidth(self, width i32) void
```

###### `SetPanel`

```foundation
fn SetPanel(self, panel Option<WidgetRef>) void
```

###### `SetPanelWidth`

```foundation
fn SetPanelWidth(self, width i32) void
```

###### `SetRevealPanel`

```foundation
fn SetRevealPanel(self, reveal bool) void
```

#### `DeviceUseWatch`

/ Watches the use of device files whose names start with a prefix.

```foundation
struct DeviceUseWatch
```

##### Methods

###### `Complete`

```foundation
fn Complete(self) bool
```

###### `Stop`

```foundation
fn Stop(self) void
```

#### `DiffView`

Shows a unified diff read-only: added lines on green, removed lines on
red, hunk headers in blue and file headers dimmed.

```foundation
struct DiffView
```

Fields:

- `Root Box`

  Holds the view with its scrolled window, ready to place.
- `Source SourceView`

  Holds the source view showing the diff.

##### Methods

###### `Clear`

Empties the view.

```foundation
fn Clear(self) void
```

###### `ShowDiff`

Shows a diff and colours its lines.

```foundation
fn ShowDiff(self, diff String) void
```

###### `ShowMessage`

Shows a message instead of a diff.

```foundation
fn ShowMessage(self, message String) void
```

#### `DockMenu`

Publishes a menu of entries the dock shows for the application.

Choosing an entry posts code with a text item holding the entry id;
read it with ItemText.

```foundation
struct DockMenu
```

##### Methods

###### `AddItem`

Adds an entry; an empty icon shows none.

```foundation
fn AddItem(&self, id String, label String, icon String) void
```

###### `AddReplyItem`

/ Adds an entry whose pick is answered by the function given to ServeDockReplies, so its text can be a secret.

```foundation
fn AddReplyItem(&self, id String, label String, icon String) void
```

###### `AddSeparator`

Adds a line between entries.

```foundation
fn AddSeparator(&self) void
```

###### `Clear`

Forgets every entry; Publish sends the new ones.

```foundation
fn Clear(&self) void
```

###### `Publish`

Sends the entries to the dock, now and whenever it starts again.

```foundation
fn Publish(self) void
```

###### `Unpublish`

Takes the menu away from the dock.

```foundation
fn Unpublish(self) void
```

#### `DockPick`

/ A pick of a dock menu entry that waits for its answer.

```foundation
struct DockPick
```

Fields:

- `Id String`

##### Methods

###### `Clone`

/ Returns another handle that answers the same pick.

```foundation
fn Clone(self) DockPick
```

###### `Copy`

/ Has the shell copy a text, tagged as sensitive or cleared after some seconds when asked.

```foundation
fn Copy(self, copied String, sensitive bool, clearAfter u32) void
```

###### `Done`

/ Ends the pick without asking anything of the shell.

```foundation
fn Done(self) void
```

#### `DragLift`

/ Dims the source item and animates its drag card.

```foundation
struct DragLift
```

Fields:

- `Source DragSource`

##### Methods

###### `OnLifted`

```foundation
fn OnLifted(self, $handler fn(MotionBin) void) void
```

###### `SetUseIcon`

```foundation
fn SetUseIcon(self, enabled bool) void
```

###### `UseIcon`

```foundation
fn UseIcon(self) bool
```

#### `DrawnNumbers`

```foundation
struct DrawnNumbers
```

Implements: `Animatable`.

##### Methods

###### `ClockWidget`

```foundation
fn ClockWidget(self) Option<WidgetRef>
```

###### `MotionKey`

```foundation
fn MotionKey(self) String
```

###### `ReadNumber`

```foundation
fn ReadNumber(self, property String) f64
```

###### `WriteNumber`

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `DriveHealth`

The health record of one drive.

```foundation
struct DriveHealth
```

Implements: `Cloner<DriveHealth>`.

Fields:

- `Key String`

  Holds the stable key of the drive.
- `Device String`

  Holds the device node when connected, or empty.
- `Name String`

  Holds the model name.
- `Serial String`

  Holds the serial number.
- `Size u64`

  Holds the size in bytes.
- `Condition DriveCondition`

  Holds how the drive is doing.
- `Reasons List`

  Holds the reasons behind the condition.
- `LastSeen i64`

  Holds when the drive was last seen, in Unix seconds.
- `RealSize u64`

  Holds the real capacity when it is smaller than the reported one.

##### Methods

###### `Clone`

Copies the health value into an independent value.

```foundation
fn Clone(self) DriveHealth
```

#### `DriveHealthMonitor`

Follows the health service and reports every change.

```foundation
struct DriveHealthMonitor
```

Fields:

- `Subscription u32`

  Holds the subscription on the system bus.

#### `EdgeSheet`

Holds a panel that slides in from an edge of a host over a dimming
scrim, following an edge swipe. Its state lives on its widget.

```foundation
struct EdgeSheet
```

Fields:

- `Widget WidgetRef`

  Holds the sheet widget, laid over the host.
- `Swipe EdgeSwipe`

  Holds the swipe that moves the sheet.

##### Methods

###### `CanOpen`

Tells whether a swipe may open the closed sheet.

```foundation
fn CanOpen(self) bool
```

###### `Child`

Returns the content of the sheet, if any.

```foundation
fn Child(self) Option<WidgetRef>
```

###### `Edge`

Returns the edge the sheet slides from.

```foundation
fn Edge(self) PackType
```

###### `EdgeZone`

Returns the width in pixels of the edge strip where a swipe starts.

```foundation
fn EdgeZone(self) i32
```

###### `FromStart`

Tells whether the sheet slides from the start edge.

```foundation
fn FromStart(self) bool
```

###### `Gap`

Returns the space in pixels the open sheet leaves uncovered.

```foundation
fn Gap(self) i32
```

###### `Revealed`

Tells whether the sheet is open or opening.

```foundation
fn Revealed(self) bool
```

###### `SetCanOpen`

Allows or refuses opening the closed sheet with a swipe.

```foundation
fn SetCanOpen(self, canOpen bool) void
```

###### `SetChild`

/ Replaces the content of the sheet.

```foundation
fn SetChild(self, child Option<WidgetRef>) void
```

###### `SetEdgeZone`

Sets the width in pixels of the edge strip where a swipe starts.

```foundation
fn SetEdgeZone(self, zone i32) void
```

###### `SetGap`

Sets the space in pixels the open sheet leaves uncovered.

```foundation
fn SetGap(self, gap i32) void
```

###### `SetRevealed`

Opens or closes the sheet with a spring.

```foundation
fn SetRevealed(self, revealed bool) void
```

#### `EdgeSwipe`

```foundation
struct EdgeSwipe
```

##### Methods

###### `Detach`

```foundation
fn Detach(self) void
```

###### `Direction`

```foundation
fn Direction(self) i32
```

###### `Distance`

```foundation
fn Distance(self) i32
```

###### `Enabled`

```foundation
fn Enabled(self) bool
```

###### `IsOpen`

```foundation
fn IsOpen(self) bool
```

###### `OnBeginTrack`

```foundation
fn OnBeginTrack(self, $handler fn() void) void
```

###### `OnProgress`

```foundation
fn OnProgress(self, $handler fn() void) void
```

###### `OnSettled`

```foundation
fn OnSettled(self, $handler fn(bool) void) void
```

###### `Progress`

```foundation
fn Progress(self) f64
```

###### `SetAccept`

```foundation
fn SetAccept(self, $accept fn(f64, f64) bool) void
```

###### `SetDirection`

```foundation
fn SetDirection(self, direction i32) void
```

###### `SetDistance`

```foundation
fn SetDistance(self, distance i32) void
```

###### `SetEnabled`

```foundation
fn SetEnabled(self, enabled bool) void
```

###### `SetOpen`

```foundation
fn SetOpen(self, value bool, animate bool) void
```

###### `Settling`

```foundation
fn Settling(self) bool
```

###### `Target`

```foundation
fn Target(self) f64
```

###### `Tracking`

```foundation
fn Tracking(self) bool
```

#### `EmailRow`

Holds an EntryRow that validates its input as an email address.

```foundation
struct EmailRow
```

Fields:

- `Row EntryRow`

  Holds the underlying EntryRow.

##### Methods

###### `SetText`

Sets the email text and updates validation state.

```foundation
fn SetText(self, value String) void
```

###### `Text`

Returns the current email text.

```foundation
fn Text(self) String
```

###### `Valid`

Returns whether the current text is a valid email address.

```foundation
fn Valid(self) bool
```

#### `Emitter`

/ Posts application messages from widget callbacks.

```foundation
struct Emitter
```

##### Methods

###### `Emit`

```foundation
fn Emit(self, code u64) void
```

###### `EmitWidget`

```foundation
fn EmitWidget(self, code u64, widget Widget) void
```

###### `EmitWith`

```foundation
fn EmitWith(self, code u64, $item EventItem) void
```

###### `Handler`

```foundation
fn Handler(self, code u64) fn() void
```

#### `EntryRow`

Holds a row that edits one line of text: an action row whose title
sits above the field. Clicking the row focuses the field.

```foundation
struct EntryRow
```

Fields:

- `Row ListBoxRow`

  Holds the list row.
- `Entry Entry`

  Holds the text field.

##### Methods

###### `Action`

Returns the row as an action row, to set its icon or subtitle.

```foundation
fn Action(self) ActionRow
```

###### `AddSuffix`

Adds a widget at the end of the row.

```foundation
fn AddSuffix(self, widget Widget) void
```

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

###### `GrabFocus`

Moves the keyboard focus into the field.

```foundation
fn GrabFocus(self) bool
```

###### `OnChanged`

Calls a handler whenever the text changes.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `OnEntryActivated`

Calls a handler when Enter is pressed in the field.

```foundation
fn OnEntryActivated(self, $handler fn() void) void
```

###### `SetIconName`

Shows an icon before the title.

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetStatusIcon`

Shows a small status icon at the end of the row, or hides it when
the name is empty.

```foundation
fn SetStatusIcon(self, iconName String) void
```

###### `SetText`

Replaces the text in the field.

```foundation
fn SetText(self, value String) void
```

###### `Text`

Returns the text in the field.

```foundation
fn Text(self) String
```

#### `Event`

/ Carries an application message and its optional payload.

```foundation
struct Event
```

Fields:

- `Code u64`
- `Item Option<EventItem>`

##### Methods

###### `FilePath`

```foundation
fn FilePath(self) Option<String>
```

###### `HasItem`

```foundation
fn HasItem(self) bool
```

###### `Texture`

```foundation
fn Texture(self) Option<Texture>
```

###### `Widget`

```foundation
fn Widget(self) Option<WidgetRef>
```

#### `EventQueue`

/ Holds widget events for a controller with its own dispatch loop.

```foundation
struct EventQueue
```

##### Methods

###### `Emitter`

```foundation
fn Emitter(self) Emitter
```

###### `Next`

```foundation
fn Next(self) Option<Event>
```

###### `Stopped`

```foundation
fn Stopped(self) bool
```

#### `ExpanderRow`

Holds a row that reveals more rows below it when clicked.

```foundation
struct ExpanderRow
```

Fields:

- `Action ActionRow`

  Holds the header row.

##### Methods

###### `AddRow`

Adds a row inside.

```foundation
fn AddRow(self, row Widget) void
```

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

###### `ClearRows`

Removes every row inside.

```foundation
fn ClearRows(self) void
```

###### `Expanded`

Tells whether the inner rows are shown.

```foundation
fn Expanded(self) bool
```

###### `OnExpandedChanged`

Calls a handler whenever the row opens or closes.

```foundation
fn OnExpandedChanged(self, $handler fn() void) void
```

###### `Row`

Returns the list row to add to a group.

```foundation
fn Row(self) ListBoxRow
```

###### `SetExpanded`

Shows or hides the inner rows.

```foundation
fn SetExpanded(self, expanded bool) void
```

#### `Export`

/ Keeps a D-Bus object exported until dropped.

```foundation
struct Export
```

#### `FileAction`

/ An entry of the context menu of files, shown for files of the given MIME types.

```foundation
struct FileAction
```

Implements: `Cloner<FileAction>`.

Fields:

- `Id String`
- `Label String`
- `IconName String`
- `MimeTypes List`
- `Multiple bool`
- `AppId String`
- `AppAction String`
- `CommandLine String`

##### Methods

###### `Activate`

/ Runs the entry on files given by address: a command line, an action of an application, or the application itself.

```foundation
fn Activate(self, uris List) void
```

###### `Clone`

```foundation
fn Clone(self) FileAction
```

###### `Matches`

/ Tells whether the entry applies to one file; an unknown content type is "".

```foundation
fn Matches(self, contentType String) bool
```

###### `MatchesAll`

/ Tells whether the entry applies to a whole selection, given the content type of each file.

```foundation
fn MatchesAll(self, contentTypes List) bool
```

#### `FileFilters`

/ The filters a file dialog offers, collected one by one. Copies reach the same list.

```foundation
struct FileFilters
```

##### Methods

###### `Add`

/ Adds a filter after the others.

```foundation
fn Add(self, filter FileFilter) void
```

###### `Apply`

/ Makes a dialog offer these filters in place of the ones it had.

```foundation
fn Apply(self, dialog FileDialog) void
```

###### `Clone`

```foundation
fn Clone(self) FileFilters
```

###### `Len`

/ Returns how many filters there are.

```foundation
fn Len(self) i32
```

#### `FileIconProvider`

/ Makes the icons of some files from their content.

```foundation
struct FileIconProvider
```

Fields:

- `Id u64`

##### Methods

###### `Clone`

```foundation
fn Clone(self) FileIconProvider
```

###### `LoadIcon`

/ Makes the icon of a file and gives it to done, or .None when it has none.

```foundation
fn LoadIcon(self, path String, size i32, $done fn(Option<Texture>) void) void
```

###### `Matches`

/ Tells whether this provider makes the icon of a file; path is "" for a file that is not on this computer.

```foundation
fn Matches(self, path String, contentType String) bool
```

#### `FileStamp`

```foundation
struct FileStamp
```

Fields:

- `Size i64`
- `Seconds i64`
- `Micros i32`

#### `FileWatch`

/ A running watch on a folder or file; it stops when Stop is called.

```foundation
struct FileWatch
```

##### Methods

###### `Stop`

/ Stops reporting events.

```foundation
fn Stop(self) void
```

#### `FilesPlugin`

/ A plugin of Files, made by its module.

```foundation
struct FilesPlugin
```

##### Methods

###### `Activate`

```foundation
fn Activate(self, context FilesPluginContext) void
```

###### `Clone`

```foundation
fn Clone(self) FilesPlugin
```

###### `Deactivate`

```foundation
fn Deactivate(self) void
```

#### `FilesPluginContext`

/ What Files does when a plugin adds or takes back something.

```foundation
struct FilesPluginContext
```

##### Methods

###### `AddFileAction`

/ Adds an entry to the context menu of Files.

```foundation
fn AddFileAction(self, entry FileAction) void
```

###### `AddFileIconProvider`

```foundation
fn AddFileIconProvider(self, provider FileIconProvider) void
```

###### `Clone`

```foundation
fn Clone(self) FilesPluginContext
```

###### `RemoveFileAction`

/ Removes an entry added with AddFileAction.

```foundation
fn RemoveFileAction(self, entry FileAction) void
```

###### `RemoveFileIconProvider`

```foundation
fn RemoveFileIconProvider(self, provider FileIconProvider) void
```

#### `FindReplaceBar`

Holds a find bar that slides down over a document, with an optional
replace row.

```foundation
struct FindReplaceBar
```

Fields:

- `Box Box`

  Holds the bar.

##### Methods

###### `FindText`

Returns the text searched for.

```foundation
fn FindText(self) String
```

###### `OnClosed`

Calls a handler when the bar closes.

```foundation
fn OnClosed(self, $handler fn() void) void
```

###### `OnFindNext`

Calls a handler with the query to find the next match.

```foundation
fn OnFindNext(self, $handler fn(String) void) void
```

###### `OnFindPrevious`

Calls a handler with the query to find the previous match.

```foundation
fn OnFindPrevious(self, $handler fn(String) void) void
```

###### `OnReplaceAll`

Calls a handler with the query and replacement for every match.

```foundation
fn OnReplaceAll(self, $handler fn(String, String) void) void
```

###### `OnReplaceOne`

Calls a handler with the query and replacement for one match.

```foundation
fn OnReplaceOne(self, $handler fn(String, String) void) void
```

###### `OpenFind`

Opens the bar on the find field.

```foundation
fn OpenFind(self) void
```

###### `OpenReplace`

Opens the bar with the replace row, on the replace field.

```foundation
fn OpenReplace(self) void
```

###### `ReplaceText`

Returns the replacement text.

```foundation
fn ReplaceText(self) String
```

###### `RevealChild`

Tells whether the bar is shown.

```foundation
fn RevealChild(self) bool
```

###### `SetFindText`

Replaces the text searched for.

```foundation
fn SetFindText(self, value String) void
```

###### `SetMatchInfo`

Shows which match is current out of how many, or that none matched.

```foundation
fn SetMatchInfo(self, current i32, total i32) void
```

###### `SetRevealChild`

Shows or hides the bar.

```foundation
fn SetRevealChild(self, reveal bool) void
```

#### `FixedWidth`

/ A fixed-width container that clips its child and measures its full height.

```foundation
struct FixedWidth
```

Fields:

- `Root CustomWidget`

##### Methods

###### `SetWidth`

```foundation
fn SetWidth(self, width i32) void
```

###### `Width`

```foundation
fn Width(self) i32
```

#### `FloatingFormatBar`

Holds a bar of text formats that floats over a selection without taking
the focus from the text.

```foundation
struct FloatingFormatBar
```

Fields:

- `Popover Popover`

  Holds the popover.
- `TextColor ColorPickerButton`

  Holds the text colour picker.
- `Highlight ColorPickerButton`

  Holds the highlight colour picker.

##### Methods

###### `OnAlignmentChanged`

Calls a handler with the alignment picked.

```foundation
fn OnAlignmentChanged(self, $handler fn(Justification) void) void
```

###### `OnColorChanged`

Calls a handler with text or highlight and the colour chosen.

```foundation
fn OnColorChanged(self, $handler fn(String, Color) void) void
```

###### `OnFormatToggled`

Calls a handler with a format name (bold, italic, underline or
strikethrough) and whether it is on, each time one is toggled.

```foundation
fn OnFormatToggled(self, $handler fn(String, bool) void) void
```

###### `OnLinkRequested`

Calls a handler when a link is asked for.

```foundation
fn OnLinkRequested(self, $handler fn() void) void
```

###### `SetAlignment`

Shows one alignment as picked.

```foundation
fn SetAlignment(self, justification Justification) void
```

###### `SetFormatState`

Shows a format as on or off without reporting it.

```foundation
fn SetFormatState(self, format String, active bool) void
```

###### `ShowAtRect`

Shows the bar above a rectangle of its parent unless it is open.

```foundation
fn ShowAtRect(self, rect Rectangle) void
```

#### `FloatingPanel`

Holds a panel floating over an overlay, moved by its top strip and
resized by its corner grip.

```foundation
struct FloatingPanel
```

Fields:

- `Root Box`

  Holds the panel.

##### Methods

###### `Dismiss`

Takes the panel off the overlay.

```foundation
fn Dismiss(self) void
```

###### `IsShown`

Tells whether the panel is shown.

```foundation
fn IsShown(self) bool
```

###### `Place`

Shows the panel at a spot of the overlay and focuses its content.

```foundation
fn Place(self, x i32, y i32) void
```

###### `SetContent`

Sets the content of the panel.

```foundation
fn SetContent(self, widget Widget) void
```

###### `SetSize`

Sets the size of the panel.

```foundation
fn SetSize(self, width i32, height i32) void
```

###### `SetTitle`

Sets the title shown at the top left; empty hides it.

```foundation
fn SetTitle(self, value String) void
```

#### `FnModule`

/ FnModule: an open native module handle.

```foundation
struct FnModule
```

Fields:

- `Handle u64`

#### `FocusOrigin`

Remembers where focus was inside a window: the widget, its focus key
and its child index path from the window root.

```foundation
struct FocusOrigin
```

Fields:

- `Key Option<String>`

  Holds the focus key of the widget, if it has one.
- `Path Vec<i32>`

  Holds the child index of each step from the root to the widget.

##### Methods

###### `BestKeyed`

Finds the widget under root with the same focus key whose path
shares the most steps; sibling tells whether it sits beside the
remembered widget or replaces it.

```foundation
fn BestKeyed(self, root Widget, &sibling bool) Option<WidgetRef>
```

###### `Clone`

```foundation
fn Clone(self) FocusOrigin
```

###### `Follow`

Walks the remembered path from root and returns the deepest widget
still there, or nothing when even the first step is gone.

```foundation
fn Follow(self, root Widget) Option<WidgetRef>
```

###### `SharedDepth`

Returns how many leading steps a candidate's path shares with this one.

```foundation
fn SharedDepth(self, candidate Widget, root Widget) i32
```

###### `Widget`

Returns the widget while it is alive.

```foundation
fn Widget(self) Option<WidgetRef>
```

#### `FocusRing`

Draws a ring around the focused widget of a window while focus is
shown, gliding from one widget to the next.

```foundation
struct FocusRing
```

Fields:

- `Widget WidgetRef`

  Holds the ring layer, laid over the window content.

##### Methods

###### `Refresh`

Follows the focus of the window again.

```foundation
fn Refresh(self) void
```

###### `Shown`

Tells whether the ring shows.

```foundation
fn Shown(self) bool
```

###### `Target`

/ Returns the widget the ring is around, if any.

```foundation
fn Target(self) Option<WidgetRef>
```

#### `FocusStatus`

/ The Focus state of the desktop; nothing blocks, and until the shell answers no mode is active.

```foundation
struct FocusStatus
```

##### Methods

###### `Active`

/ Tells whether a Focus mode is on.

```foundation
fn Active(self) bool
```

###### `Available`

/ Tells whether the shell exports the state.

```foundation
fn Available(self) bool
```

###### `DisconnectChanged`

/ Removes a handler added with OnChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `IconName`

/ Returns the symbolic icon of the active mode.

```foundation
fn IconName(self) String
```

###### `ModeId`

/ Returns the id of the active mode, such as do-not-disturb, work, sleep or personal.

```foundation
fn ModeId(self) String
```

###### `ModeName`

/ Returns the translated name of the active mode.

```foundation
fn ModeName(self) String
```

###### `OnChanged`

/ Runs a handler after any property changed.

```foundation
fn OnChanged(self, $handler fn() void) i32
```

###### `Reason`

/ Tells why the mode is on: manual, schedule, presenting, fullscreen, or empty.

```foundation
fn Reason(self) String
```

###### `Until`

/ Returns the Unix time a manually started mode ends, 0 without an end.

```foundation
fn Until(self) i64
```

#### `Fold`

/ Tracks the hinge, lid and tablet switch of the current device.

```foundation
struct Fold
```

##### Methods

###### `Clamshell`

```foundation
fn Clamshell(self) bool
```

###### `Convertible`

```foundation
fn Convertible(self) bool
```

###### `Description`

```foundation
fn Description(self) Option<FoldDescription>
```

###### `DisconnectChanged`

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Foldable`

```foundation
fn Foldable(self) bool
```

###### `HingeAngle`

```foundation
fn HingeAngle(self) f64
```

###### `HingeCrosses`

Tells whether the hinge crosses a monitor while half open.

```foundation
fn HingeCrosses(self, monitor Option<Monitor>) bool
```

###### `HingeCrossesOutput`

Tells whether the hinge crosses an output while half open.

```foundation
fn HingeCrossesOutput(self, connector String, width i32, height i32) bool
```

###### `HingeIsVertical`

Tells whether the hinge runs vertically across a monitor.

```foundation
fn HingeIsVertical(self, monitor Monitor) bool
```

###### `HingeIsVerticalFor`

Tells whether the hinge is vertical on a screen of this size.

```foundation
fn HingeIsVerticalFor(self, width i32, height i32) bool
```

###### `HingeOffset`

Finds where a vertical hinge crosses a widget of a maximized or
fullscreen window, as an x offset inside the widget.

```foundation
fn HingeOffset(self, widget Widget, &offset i32) bool
```

###### `IsCover`

Tells whether a monitor is the cover screen.

```foundation
fn IsCover(self, monitor Option<Monitor>) bool
```

###### `IsCoverOutput`

Tells whether an output is the cover screen.

```foundation
fn IsCoverOutput(self, connector String, width i32, height i32) bool
```

###### `IsInner`

Tells whether a monitor is the inner screen.

```foundation
fn IsInner(self, monitor Option<Monitor>) bool
```

###### `IsInnerOutput`

Tells whether an output is the inner screen.

```foundation
fn IsInnerOutput(self, connector String, width i32, height i32) bool
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn(FoldPosture) void) i32
```

###### `Posture`

```foundation
fn Posture(self) FoldPosture
```

###### `Tabletop`

Finds where a horizontal hinge crosses a widget of a maximized or
fullscreen window, as a y offset inside the widget.

```foundation
fn Tabletop(self, widget Widget, &offset i32) bool
```

###### `Update`

/ Updates the device posture and emits its previous value when it changes.

```foundation
fn Update(self, lidClosed bool, hingeAngle f64, tabletMode bool) void
```

###### `WantsGlance`

Tells whether a monitor should show the glance face of a flip phone.

```foundation
fn WantsGlance(self, monitor Option<Monitor>) bool
```

###### `WantsGlanceOutput`

Tells whether an output should show the glance face of a flip phone.

```foundation
fn WantsGlanceOutput(self, connector String, width i32, height i32) bool
```

###### `WantsTablet`

Tells whether a monitor should be laid out as a tablet.

```foundation
fn WantsTablet(self, monitor Option<Monitor>) bool
```

###### `WantsTabletOutput`

Tells whether an output should be laid out as a tablet.

```foundation
fn WantsTabletOutput(self, connector String, width i32, height i32) bool
```

#### `FoldDescription`

Describes a foldable, convertible or clamshell device.

```foundation
struct FoldDescription
```

Fields:

- `Id String`

  Holds the catalog id.
- `Inner FoldScreen`

  Holds the main screen, shown when open.
- `HasCover bool`

  Tells whether the device has an outer screen.
- `Cover FoldScreen`

  Holds the outer screen when HasCover is set.
- `HingeSplitsLongSide bool`

  Tells whether the hinge runs across the long side of the inner screen.
- `Convertible bool`

  Tells whether the device is a laptop that turns into a tablet.
- `Clamshell bool`

  Tells whether the device is a flip phone.

##### Methods

###### `HingeIsVertical`

Tells whether the hinge is vertical for a screen of this size.

```foundation
fn HingeIsVertical(self, width i32, height i32) bool
```

###### `IsCover`

Tells whether an output is the cover screen.

```foundation
fn IsCover(self, connector String, width i32, height i32) bool
```

###### `IsInner`

Tells whether an output is the inner screen.

```foundation
fn IsInner(self, connector String, width i32, height i32) bool
```

#### `FoldScreen`

Describes one screen of a foldable device, by connector or by size.

```foundation
struct FoldScreen
```

Fields:

- `Connector String`

  Holds the connector, empty to match by size only.
- `LongSide i32`

  Holds the longer side in pixels.
- `ShortSide i32`

  Holds the shorter side in pixels.

##### Methods

###### `Matches`

Tells whether an output with this connector and size is this screen.

```foundation
fn Matches(self, name String, width i32, height i32) bool
```

#### `FormFactor`

/ Tracks device and output form factors.

```foundation
struct FormFactor
```

##### Methods

###### `Choose`

```foundation
fn Choose(self, id String) bool
```

###### `ChooseForOutput`

```foundation
fn ChooseForOutput(self, connector String, id String) bool
```

###### `Configurable`

```foundation
fn Configurable(self) bool
```

###### `DisconnectChanged`

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `DisconnectOutputsChanged`

```foundation
fn DisconnectOutputsChanged(self, id i32) void
```

###### `ForMonitor`

```foundation
fn ForMonitor(self, monitor Option<Monitor>) FormFactorKind
```

###### `Forced`

```foundation
fn Forced(self) bool
```

###### `Kind`

```foundation
fn Kind(self) FormFactorKind
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn(FormFactorKind) void) i32
```

###### `OnOutputsChanged`

```foundation
fn OnOutputsChanged(self, $handler fn() void) i32
```

###### `OutputPreference`

```foundation
fn OutputPreference(self, connector String) String
```

###### `OutputsConfigurable`

```foundation
fn OutputsConfigurable(self) bool
```

###### `Preference`

```foundation
fn Preference(self) String
```

#### `GitFileChange`

/ Holds one changed file.

```foundation
struct GitFileChange
```

Implements: `Cloner<GitFileChange>`.

Fields:

- `Path String`
- `OrigPath String`

  / Holds the path before a rename, or nothing.
- `State GitFileState`
- `Staged bool`
- `Conflicted bool`

##### Methods

###### `Clone`

```foundation
fn Clone(self) GitFileChange
```

#### `GitRepo`

/ Runs git on one working tree. Every operation answers on the calling UI
/ loop; copies of the handle share their Changed handlers.

```foundation
struct GitRepo
```

Implements: `Cloner<GitRepo>`.

Fields:

- `Path String`
- `DisplayName String`

##### Methods

###### `Branches`

/ Lists the local and remote branches.

```foundation
fn Branches(self, $done fn(Vec<BranchInfo>) void) void
```

###### `Checkout`

```foundation
fn Checkout(self, branch String, $done fn(GitResult) void) void
```

###### `Clone`

```foundation
fn Clone(self) GitRepo
```

###### `Commit`

```foundation
fn Commit(self, message String, $done fn(GitResult) void) void
```

###### `CommitAll`

/ Stages every change and commits it.

```foundation
fn CommitAll(self, message String, $done fn(GitResult) void) void
```

###### `CommitFiles`

/ Lists the files a commit changed.

```foundation
fn CommitFiles(self, hash String, $done fn(List) void) void
```

###### `CreateBranch`

```foundation
fn CreateBranch(self, name String, checkout bool, $done fn(GitResult) void) void
```

###### `CurrentBranch`

```foundation
fn CurrentBranch(self, $done fn(String) void) void
```

###### `DiffCommit`

/ Reads what a commit changed, in one file when a path is given.

```foundation
fn DiffCommit(self, hash String, file String, $done fn(String) void) void
```

###### `DiffUntracked`

/ Shows a file git does not track yet as added lines.

```foundation
fn DiffUntracked(self, file String, $done fn(String) void) void
```

###### `DiffWorking`

/ Reads the diff of a file in the working tree, or of what is staged.

```foundation
fn DiffWorking(self, file String, staged bool, $done fn(String) void) void
```

###### `Discard`

/ Throws away the unstaged changes of a file.

```foundation
fn Discard(self, file String, $done fn(GitResult) void) void
```

###### `EmitChanged`

/ Calls the Changed handlers.

```foundation
fn EmitChanged(self) void
```

###### `Fetch`

```foundation
fn Fetch(self, $done fn(GitResult) void) void
```

###### `ForgetChanged`

/ Removes a handler added with OnChanged.

```foundation
fn ForgetChanged(self, id i32) void
```

###### `HeadText`

/ Reads a file as the last commit has it.

```foundation
fn HeadText(self, relative String, $done fn(Option<String>) void) void
```

###### `IsTracked`

```foundation
fn IsTracked(self, relative String, $done fn(bool) void) void
```

###### `Log`

/ Lists the latest commits of every branch, or of one revision.

```foundation
fn Log(self, max i32, revision String, $done fn(Vec<CommitInfo>) void) void
```

###### `OnChanged`

/ Calls a handler after every operation that changes the repository.

```foundation
fn OnChanged(self, $handler fn() void) i32
```

###### `Pull`

```foundation
fn Pull(self, $done fn(GitResult) void) void
```

###### `Push`

```foundation
fn Push(self, $done fn(GitResult) void) void
```

###### `Relative`

/ Returns a path relative to the working tree, or the path itself for a
/ file outside it.

```foundation
fn Relative(self, file String) String
```

###### `Run`

/ Runs git with the given arguments in the working tree.

```foundation
fn Run(self, argv [String], $done fn(GitResult) void) void
```

###### `Same`

/ Tells whether two handles are the same repository object.

```foundation
fn Same(self, other GitRepo) bool
```

###### `Stage`

```foundation
fn Stage(self, file String, $done fn(GitResult) void) void
```

###### `StageAll`

```foundation
fn StageAll(self, $done fn(GitResult) void) void
```

###### `StageConflictResolved`

/ Stages a file whose conflicts were resolved.

```foundation
fn StageConflictResolved(self, file String, $done fn(GitResult) void) void
```

###### `Status`

/ Reads the branch and the changed files.

```foundation
fn Status(self, $done fn(GitStatusReport) void) void
```

###### `Unstage`

```foundation
fn Unstage(self, file String, $done fn(GitResult) void) void
```

#### `GitResult`

/ Holds what a run of git printed and how it ended.

```foundation
struct GitResult
```

Fields:

- `Ok bool`
- `StdoutText String`
- `StderrText String`
- `ExitCode i32`

#### `GitStatusReport`

/ Holds the branch and the changed files of a working tree.

```foundation
struct GitStatusReport
```

Fields:

- `Staged Vec<GitFileChange>`
- `Unstaged Vec<GitFileChange>`
- `Untracked Vec<GitFileChange>`
- `Conflicts Vec<GitFileChange>`
- `Branch String`
- `Ahead i32`
- `Behind i32`

##### Methods

###### `HasConflicts`

```foundation
fn HasConflicts(self) bool
```

###### `Total`

/ Counts the changed files of every kind.

```foundation
fn Total(self) i32
```

#### `Glass`

Holds the parameters of native glass.

```foundation
struct Glass
```

Fields:

- `Blur f64`

  Holds the blur radius.
- `Refraction f64`

  Holds how far the rim bends what is behind it.
- `Bezel f64`

  Holds the width of the bending rim.
- `Zoom f64`

  Holds the magnification.
- `Saturation f64`

  Holds the colour saturation.
- `Opacity f64`

  Holds the opacity.

##### Methods

###### `Append`

```foundation
fn Append(self, snapshot Snapshot, x f64, y f64, width f64, height f64, radius f64) bool
```

###### `Apply`

Puts this glass behind a widget and tells whether native glass is
available; zero opacity removes it.

```foundation
fn Apply(self, widget Widget) bool
```

###### `WithOpacity`

Returns the same glass with another opacity.

```foundation
fn WithOpacity(self, opacity f64) Glass
```

#### `GlassBin`

Holds a widget drawn over native glass; without native glass it keeps
the plain style of its CSS.

```foundation
struct GlassBin
```

Fields:

- `Widget CustomWidget`

  Holds the widget.

##### Methods

###### `ClearChild`

Removes the child.

```foundation
fn ClearChild(self) void
```

###### `Material`

Returns the material.

```foundation
fn Material(self) GlassMaterial
```

###### `SetChild`

Replaces the child.

```foundation
fn SetChild(self, child Widget) void
```

###### `SetMaterial`

Changes the material.

```foundation
fn SetMaterial(self, material GlassMaterial) void
```

#### `GlassIndicator`

Draws the pill that springs between the options of a switcher; it
lifts while it moves and stretches with its speed.

```foundation
struct GlassIndicator
```

##### Methods

###### `Draw`

Draws the pill; the host calls it from its draw handler.

```foundation
fn Draw(self, snapshot Snapshot) void
```

###### `MoveTo`

Moves the pill to an option of the host, springing when the host
shows and motion is allowed.

```foundation
fn MoveTo(self, option Option<WidgetRef>) void
```

###### `SetTint`

Sets the colour of the pill.

```foundation
fn SetTint(self, color Color) void
```

###### `Tint`

Returns the colour of the pill.

```foundation
fn Tint(self) Color
```

#### `GlassTuning`

Holds the glass tuning the user picks in Settings, each from 0 to 1.

```foundation
struct GlassTuning
```

Fields:

- `Vibrancy f64`

  Holds how much colour glass gains.
- `Refraction f64`

  Holds how much glass bends what is behind it.
- `Highlight f64`

  Holds how bright the rim highlight is.
- `Mode String`

  Holds the background effect: "disabled", "blur" or "liquid".

#### `GlassTuningWatch`

```foundation
struct GlassTuningWatch
```

#### `GlobalMenu`

Follows whether the desktop shows application menus in its top panel:
the shell runs and its global menu is on. An application then offers
no menu button of its own.

```foundation
struct GlobalMenu
```

##### Methods

###### `InUse`

Tells whether the top panel shows the menus.

```foundation
fn InUse(self) bool
```

###### `Refresh`

Reads again whether the shell runs, after a change was posted.

```foundation
fn Refresh(&self) void
```

#### `GlobalMenuBar`

/ Shows a row of top-level menu entries with hover switching between open menus.

```foundation
struct GlobalMenuBar
```

Fields:

- `Box Box`

##### Methods

###### `RegisterActionGroup`

```foundation
fn RegisterActionGroup(self, prefix String, group IsActionGroup) void
```

###### `RemoveActionGroup`

```foundation
fn RemoveActionGroup(self, prefix String) void
```

###### `UpdateModel`

/ Rebuilds the row from a menu model.

```foundation
fn UpdateModel(self, model Option<MenuModel>) void
```

#### `GridCell`

Holds a grid cell position.

```foundation
struct GridCell
```

Fields:

- `X i32`

  Holds the horizontal position.
- `Y i32`

  Holds the vertical position.

#### `HandlerBatch`

The handlers a Handlers table held when it was taken for a call.

```foundation
struct HandlerBatch
```

##### Methods

###### `Call`

Calls every handler, in connection order.

```foundation
fn Call(self) void
```

#### `HandlerBatchOf`

The handlers a HandlersOf table held when it was taken for a call.

```foundation
struct HandlerBatchOf<T>
```

##### Methods

###### `Call`

Calls every handler with a value, in connection order.

```foundation
fn Call<T>(self, value T) void
```

#### `Handlers`

Handlers without a value, with the rules of HandlersOf.

```foundation
struct Handlers
```

##### Methods

###### `Add`

Connects a handler and returns its id.

```foundation
fn Add(&self, $handler fn() void) i32
```

###### `Connected`

Counts the connected handlers.

```foundation
fn Connected(self) i32
```

###### `Remove`

Disconnects the handler with an id Add returned.

```foundation
fn Remove(&self, id i32) void
```

###### `Restore`

Releases the handlers Take returned.

```foundation
fn Restore(&self, $batch HandlerBatch) void
```

###### `Take`

Takes the handlers to run for one call; Restore releases them.

```foundation
fn Take(&self) HandlerBatch
```

#### `HandlersOf`

Handlers that take a value, connected by id as ConnectX and DisconnectX
pairs return and take them. An id is never 0, which callers keep for no
handler. A call runs on the handlers taken for it, so they may connect,
disconnect, read the same state and emit again while they run.

```foundation
struct HandlersOf<T>
```

##### Methods

###### `Add`

Connects a handler and returns its id.

```foundation
fn Add<T>(&self, $handler fn(T) void) i32
```

###### `Connected`

Counts the connected handlers.

```foundation
fn Connected<T>(self) i32
```

###### `Remove`

Disconnects the handler with an id Add returned.

```foundation
fn Remove<T>(&self, id i32) void
```

###### `Restore`

Releases the handlers Take returned.

```foundation
fn Restore<T>(&self, $batch HandlerBatchOf<T>) void
```

###### `Take`

Takes the handlers to run for one call; Restore releases them.

```foundation
fn Take<T>(&self) HandlerBatchOf<T>
```

#### `HingeParts`

Splits a height between a top child and a bottom one sized to its
natural height; on a half-open foldable the split follows the hinge.

```foundation
struct HingeParts
```

Fields:

- `TopHeight i32`

  Holds the height of the top child.
- `BottomY i32`

  Holds where the bottom child starts.
- `BottomHeight i32`

  Holds the height of the bottom child.

#### `HingeSplit`

Holds a widget with a top and a bottom child that splits on the hinge
of a foldable standing half open, and stacks them otherwise.

```foundation
struct HingeSplit
```

Fields:

- `Widget WidgetRef`

  Holds the widget.

##### Methods

###### `Bottom`

Returns the bottom child.

```foundation
fn Bottom(self) Option<WidgetRef>
```

###### `OnTabletopChanged`

Calls a handler whenever Tabletop changes.

```foundation
fn OnTabletopChanged(self, $handler fn(bool) void) void
```

###### `OverlayBottom`

Tells whether the bottom child floats over the top one instead of
taking space from it.

```foundation
fn OverlayBottom(self) bool
```

###### `SetBottom`

Changes the bottom child.

```foundation
fn SetBottom(self, child Option<WidgetRef>) void
```

###### `SetOverlayBottom`

Lets the bottom child float over the top one, or not.

```foundation
fn SetOverlayBottom(self, overlay bool) void
```

###### `SetTop`

Changes the top child.

```foundation
fn SetTop(self, child Option<WidgetRef>) void
```

###### `Tabletop`

Tells whether the split currently follows the hinge.

```foundation
fn Tabletop(self) bool
```

###### `Top`

Returns the top child.

```foundation
fn Top(self) Option<WidgetRef>
```

#### `HostedEmitter`

/ Delivers queued widget events on the sit loop run by the hosting application.

```foundation
struct HostedEmitter
```

##### Methods

###### `Emitter`

```foundation
fn Emitter(self) Emitter
```

#### `HotCornerHit`

Holds what a pointer position means for the hot corners.

```foundation
struct HotCornerHit
```

Fields:

- `Corner i32`

  Holds the corner the pointer hints at, or -1.
- `Arm bool`

  Tells whether the action of that corner should arm.

#### `HoverControls`

Lays a row of bubbles over a content widget: window controls placed
after the button layout preference, and the app bubbles. Under
server-side decorations or the classic titlebar the app bubbles go to
the tool row of the window instead.

```foundation
struct HoverControls
```

Fields:

- `Root Box`

  Holds the widget to place.

##### Methods

###### `Add`

Adds a bubble at the end of the row.

```foundation
fn Add(self, widget Widget) void
```

###### `AddCloseMenuItem`

Adds an item to the menu the close bubble opens. With no items the
close bubble closes the window directly.

```foundation
fn AddCloseMenuItem(self, label String, icon String, $handler fn() void) void
```

###### `AddCloseMenuSeparator`

Adds a separator to the menu the close bubble opens.

```foundation
fn AddCloseMenuSeparator(self) void
```

###### `AddSeparator`

Adds a separator between groups of bubbles.

```foundation
fn AddSeparator(self) void
```

###### `AddSuggestedButton`

Adds the accent bubble of the main action.

```foundation
fn AddSuggestedButton(self, label String, $handler fn() void) Button
```

###### `AddTextButton`

Adds a plain text bubble.

```foundation
fn AddTextButton(self, label String, $handler fn() void) Button
```

###### `CollapseSearch`

Closes the expanded search and clears its text.

```foundation
fn CollapseSearch(self) void
```

###### `HasOwnSidebarToggle`

Tells whether the app added its own sidebar toggle.

```foundation
fn HasOwnSidebarToggle(self) bool
```

###### `IsSsdBypass`

```foundation
fn IsSsdBypass(self) bool
```

###### `MarkAppMenu`

Marks the bubble of the app menu, kept on welcome pages.

```foundation
fn MarkAppMenu(self, bubble Widget) void
```

###### `MarkTrailing`

Places a bubble at the far end of the row.

```foundation
fn MarkTrailing(self, bubble Widget) void
```

###### `SearchExpanded`

Tells whether a collapsed search is expanded across the row.

```foundation
fn SearchExpanded(self) bool
```

###### `SetBubblePriority`

Sets how long a bubble stays in a narrow row; lower moves first.

```foundation
fn SetBubblePriority(self, bubble Widget, priority i32) void
```

###### `SetCompactControls`

Keeps only the close and maximize bubbles, for phone widths.

```foundation
fn SetCompactControls(self, compact bool) void
```

###### `SetContent`

/ Sets the content under the bubble row.

```foundation
fn SetContent(self, widget Widget) void
```

###### `SetRowHidden`

Fades the whole row out, or back in.

```foundation
fn SetRowHidden(self, hidden bool) void
```

###### `SetSidebarToggle`

Places the sidebar toggle at the start of the row.

```foundation
fn SetSidebarToggle(self, toggle Button) void
```

###### `SetTv`

Drops the window controls on a TV, where the remote closes apps.

```foundation
fn SetTv(self, tv bool) void
```

###### `SetWelcome`

Hides every bubble but the app menu while a welcome page shows.

```foundation
fn SetWelcome(self, welcome bool) void
```

#### `Hsv`

Holds a colour as hue in degrees from 0 to 360, saturation and value
from 0 to 1.

```foundation
struct Hsv
```

Fields:

- `Hue f64`

  Holds the hue in degrees.
- `Saturation f64`

  Holds the saturation.
- `Value f64`

  Holds the value.

#### `HttpAnswer`

/ The answer to an HttpCall, whatever its status.

```foundation
struct HttpAnswer
```

Implements: `Cloner<HttpAnswer>`.

Fields:

- `Status i32`
- `Headers Vec<HttpHeader>`
- `Data own Bytes`

##### Methods

###### `Clone`

```foundation
fn Clone(self) HttpAnswer
```

###### `Header`

/ Returns the first header with a name, whatever its case.

```foundation
fn Header(self, name String) Option<String>
```

###### `Ok`

/ Tells whether the status is 2xx.

```foundation
fn Ok(self) bool
```

###### `Text`

/ Returns the body as text, or an empty text when it is not UTF-8.

```foundation
fn Text(self) String
```

#### `HttpCall`

/ A request sent from the interface thread with SendHttp.

```foundation
struct HttpCall
```

Fields:

- `Method String`
- `Url String`
- `Headers Vec<HttpHeader>`
- `Body String`
- `TimeoutSeconds u32`
- `Limit u64`

  / Largest accepted answer in bytes.
- `FollowRedirects bool`
- `TrustAny bool`

  / Accepts any certificate of the server.
- `NtlmUser String`

  / User of an NTLM server, empty without NTLM.
- `NtlmSecret String`

##### Methods

###### `SetHeader`

/ Adds a header, replacing one with the same name.

```foundation
fn SetHeader(&self, name String, value String) void
```

#### `HttpConnection`

/ An HTTP/1.1 connection that stays open across requests to one server, as connection-based
/ authentication such as NTLM needs. Every call blocks, so use it from a worker.

```foundation
struct HttpConnection
```

##### Methods

###### `Exchange`

/ Sends request on this connection and reads the whole answer, without following redirects.

```foundation
fn Exchange(&self, &request Request) Result<Response, String>
```

###### `ExchangeFile`

/ Sends request with a body read a piece at a time from an open file, and reads the whole answer.
/ sent hears the bytes that went out and may stop the transfer.

```foundation
fn ExchangeFile(&self, &request Request, descriptor i32, offset u64, length u64, sent fn(u64) Result<void, String>) Result<Response, String>
```

###### `ExchangeStreaming`

/ Sends request on this connection and hands the answer's body to sink a piece at a time once
/ accept, told the status line and headers, lets it through.

```foundation
fn ExchangeStreaming(&self, &request Request, accept fn(HttpHead) Result<bool, String>, sink fn(Bytes, HttpProgress) Result<void, String>) Result<HttpHead, String>
```

###### `Open`

/ Tells whether the server kept the connection open for another request.

```foundation
fn Open(self) bool
```

#### `HttpHead`

/ The status line and headers of an answer.

```foundation
struct HttpHead
```

Fields:

- `Status i32`

  / The status code.
- `Headers Vec<Header>`

  / The headers in the order they came.
- `Length Option<u64>`

  / The length of the body when the server gave it.

##### Methods

###### `Header`

/ The first header with name, any case.

```foundation
fn Header(self, name String) Option<String>
```

###### `HeaderList`

```foundation
fn HeaderList(self) own List<Header>
```

#### `HttpHeader`

/ A header of an HttpCall or of its answer.

```foundation
struct HttpHeader
```

Implements: `Cloner<HttpHeader>`.

Fields:

- `Name String`
- `Value String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) HttpHeader
```

#### `HttpProgress`

/ How much of a body has arrived.

```foundation
struct HttpProgress
```

Fields:

- `Received u64`

  / The bytes received so far, this piece included.
- `Length Option<u64>`

  / The length of the whole body when the server gave it.

#### `HubCardActions`

/ Routes card actions to their item provider.

```foundation
struct HubCardActions
```

##### Methods

###### `Invoke`

```foundation
fn Invoke(self, id String) void
```

#### `IconButton`

Holds a frameless button showing one icon.

```foundation
struct IconButton
```

Fields:

- `Button Button`

  Holds the button.

##### Methods

###### `Icon`

Returns the icon name.

```foundation
fn Icon(self) String
```

###### `OnClicked`

Runs a handler when the button is clicked.

```foundation
fn OnClicked(self, $handler fn() void) void
```

###### `SetIcon`

Changes the icon.

```foundation
fn SetIcon(self, icon String) void
```

###### `SetIconSize`

Changes the icon size in pixels.

```foundation
fn SetIconSize(self, size i32) void
```

#### `IconHover`

/ Plays icon motion once per hover.

```foundation
struct IconHover
```

##### Methods

###### `Activated`

```foundation
fn Activated(self, image Option<Image>) void
```

###### `Clone`

/ Sharing copy of the hover, for callbacks that outlive the current frame.

```foundation
fn Clone(self) IconHover
```

###### `Entered`

```foundation
fn Entered(self, image Option<Image>, detail f64) void
```

###### `Left`

```foundation
fn Left(self) void
```

#### `IcsDocument`

/ Singularity.Calendar.IcsDocument.

```foundation
struct IcsDocument
```

Fields:

- `Method String`
- `Events Vec<CalendarEvent>`

#### `ImageLoadError`

```foundation
struct ImageLoadError
```

Fields:

- `Message String`

#### `ImageViewer`

/ Holds a full-screen viewer for images that may still be loading.

```foundation
struct ImageViewer
```

Fields:

- `Window Window`

##### Methods

###### `SetImage`

```foundation
fn SetImage(self, index i32, paintable IsPaintable) void
```

#### `InfoBar`

/ A bar across the top of a view that shows a message with buttons to answer it.

```foundation
struct InfoBar
```

Fields:

- `Root WidgetRef`

##### Methods

###### `AddButton`

/ Adds a button that answers with a response.

```foundation
fn AddButton(self, label String, response i32) Button
```

###### `AddChild`

/ Adds a widget to the message.

```foundation
fn AddChild(self, child Widget) void
```

###### `OnResponse`

/ Calls a handler with the response chosen.

```foundation
fn OnResponse(self, $handler fn(i32) void) void
```

###### `SetKind`

/ Sets the kind of message.

```foundation
fn SetKind(self, kind InfoBarKind) void
```

###### `SetRevealed`

/ Shows or hides the bar with its animation.

```foundation
fn SetRevealed(self, revealed bool) void
```

###### `SetShowCloseButton`

/ Tells whether the bar shows a close button.

```foundation
fn SetShowCloseButton(self, shown bool) void
```

#### `InspectorPanel`

Holds a side panel of tabbed pages: primary pages get a tab, secondary
ones open from a menu and show a back button in the header.

```foundation
struct InspectorPanel
```

Fields:

- `Widget WidgetRef`

  Holds the panel.
- `Stack Stack`

  Holds the pages.
- `Switcher SidebarTabs`

  Holds the tabs of the primary pages.
- `Top Box`

  Holds a slot under the header for controls shared by every page.

##### Methods

###### `AddPage`

Adds a page; a primary page gets a tab, a secondary one a menu item.

```foundation
fn AddPage(self, name String, title String, icon String, content Widget, primary bool) void
```

###### `CompactTabs`

Tells whether tabs take their own width instead of equal shares.

```foundation
fn CompactTabs(self) bool
```

###### `OnPageChosen`

Runs a handler when someone picks a page from a tab, the menu or
the back button. The handler decides whether to show it.

```foundation
fn OnPageChosen(self, $handler fn(String) void) void
```

###### `Page`

Returns the name of the page shown.

```foundation
fn Page(self) String
```

###### `RemovePage`

Removes a page and its tab or menu item.

```foundation
fn RemovePage(self, name String) void
```

###### `ScrollPages`

Tells whether each page scrolls on its own.

```foundation
fn ScrollPages(self) bool
```

###### `SetCompactTabs`

Lets tabs take their own width instead of equal shares.

```foundation
fn SetCompactTabs(self, compact bool) void
```

###### `SetPage`

Shows a page; a secondary page shows its title and a back button.

```foundation
fn SetPage(self, name String) void
```

###### `SetScrollPages`

Makes each page added afterwards scroll on its own.

```foundation
fn SetScrollPages(self, scroll bool) void
```

#### `Invocation`

/ A D-Bus call that can receive one reply.

```foundation
struct Invocation
```

Fields:

- `Sender String`
- `Path String`
- `Interface String`
- `Method String`

##### Methods

###### `DeferFailure`

```foundation
fn DeferFailure(self) fn(String, String) void
```

###### `DeferReply`

```foundation
fn DeferReply(self) fn(Result<Variant, String>) void
```

###### `Fail`

```foundation
fn Fail(self, name String, message String) void
```

###### `FailNoSuchProperty`

/ The reply GDBus sends to Get or Set of a property the exported interface does not declare.

```foundation
fn FailNoSuchProperty(self, name String) void
```

###### `FailPropertyNotWritable`

/ The reply GDBus sends to Set of a property declared read-only.

```foundation
fn FailPropertyNotWritable(self, name String) void
```

###### `FailUnknownMethod`

/ The reply GDBus sends for a method the exported interface does not declare.

```foundation
fn FailUnknownMethod(self) void
```

###### `Return`

```foundation
fn Return(self, results Variant) void
```

###### `ReturnEmpty`

```foundation
fn ReturnEmpty(self) void
```

###### `ReturnPassingDescriptor`

/ Replies with a descriptor as handle 0; the message carries its own duplicate, so the caller still closes it.

```foundation
fn ReturnPassingDescriptor(self, results Variant, descriptor i32) void
```

###### `ReturnPropertiesAll`

/ Answers org.freedesktop.DBus.Properties.GetAll with the given a{sv}.

```foundation
fn ReturnPropertiesAll(self, properties Variant) void
```

###### `Share`

/ Returns the same call, for a reply given later.

```foundation
fn Share(self) Invocation
```

#### `KeywordAt`

A byte position where a keyword starts or ends.

```foundation
struct KeywordAt
```

Implements: `Cloner<KeywordAt>`.

Fields:

- `At u64`

  The byte offset.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) KeywordAt
```

#### `LedMatrixView`

Holds a grid of round LEDs at seven brightness levels, which a user
can paint when editable.

```foundation
struct LedMatrixView
```

Fields:

- `Widget CustomWidget`

  Holds the widget.

##### Methods

###### `CellSize`

Returns the fixed cell size, or 0 to fit the space.

```foundation
fn CellSize(self) i32
```

###### `Color`

Returns the colour of a lit LED.

```foundation
fn Color(self) Color
```

###### `Columns`

Returns the number of columns.

```foundation
fn Columns(self) i32
```

###### `Editable`

Tells whether a user can paint the grid.

```foundation
fn Editable(self) bool
```

###### `OnPaint`

Calls a handler with a cell a stroke reaches, whether it erases and
whether it starts the stroke.

```foundation
fn OnPaint(self, $handler fn(i32, i32, bool, bool) void) void
```

###### `OnStrokeFinished`

Calls a handler when a stroke ends.

```foundation
fn OnStrokeFinished(self, $handler fn() void) void
```

###### `Padding`

Returns the room around the grid.

```foundation
fn Padding(self) i32
```

###### `Rows`

Returns the number of rows.

```foundation
fn Rows(self) i32
```

###### `SetCellSize`

Fixes the cell size, or fits the space for 0.

```foundation
fn SetCellSize(self, size i32) void
```

###### `SetColor`

Changes the colour of a lit LED.

```foundation
fn SetColor(self, color Color) void
```

###### `SetEditable`

Lets a user paint the grid or not.

```foundation
fn SetEditable(self, editable bool) void
```

###### `SetPadding`

Changes the room around the grid.

```foundation
fn SetPadding(self, padding i32) void
```

###### `SetPixels`

Shows one brightness from 0 to 7 per LED, row by row; data of the
wrong length is ignored.

```foundation
fn SetPixels(self, data String) void
```

###### `SetShowGrid`

Shows or hides lines between the cells.

```foundation
fn SetShowGrid(self, show bool) void
```

###### `SetSize`

Changes the grid size, which turns every LED off.

```foundation
fn SetSize(self, columns i32, rows i32) void
```

###### `ShowGrid`

Tells whether faint lines separate the cells.

```foundation
fn ShowGrid(self) bool
```

#### `LineChange`

/ Holds one run of changed lines between two texts.

```foundation
struct LineChange
```

Implements: `Cloner<LineChange>`.

Fields:

- `Kind LineChangeKind`
- `Start i32`

  / Holds the first changed line of the new text.
- `Count i32`

  / Counts the changed lines of the new text.
- `OldStart i32`

  / Holds the first replaced line of the old text.
- `OldLines List`

  / Holds the replaced lines of the old text.

##### Methods

###### `Clone`

```foundation
fn Clone(self) LineChange
```

#### `ListAnimator`

Animates the rows of a container around a change: rows that move slide
from where they were, new rows grow in and removed rows fade out.

```foundation
struct ListAnimator
```

Fields:

- `Container WidgetRef`

  Holds the container.

##### Methods

###### `Insert`

Runs a change that adds a row, then grows the row in and slides the
rows it pushed.

```foundation
fn Insert(self, row Widget, $change fn() void) void
```

###### `MaxNewRows`

Returns how many new rows a rebuild animates in; more appear at once.

```foundation
fn MaxNewRows(self) u32
```

###### `Move`

Runs a change that reorders rows, then slides each to its place.

```foundation
fn Move(self, $change fn() void) void
```

###### `Rebuild`

Runs a change that rebuilds rows tagged with SetListKey, then slides
kept rows from where they were and grows a few new ones in.

```foundation
fn Rebuild(self, $change fn() void) void
```

###### `Remove`

Fades a row out, then runs the change that removes it and slides
the rows that close the gap.

```foundation
fn Remove(self, row Widget, $change fn() void) void
```

###### `SetMaxNewRows`

Changes how many new rows a rebuild animates in.

```foundation
fn SetMaxNewRows(self, count u32) void
```

#### `ListPopover`

Holds a popover with a title, an add button and a list of entries.

```foundation
struct ListPopover
```

Fields:

- `Popover Popover`

  Holds the popover.

##### Methods

###### `AddRow`

Adds an entry named id. Clicking it posts activateCode, its edit
button editCode and its delete button deleteCode; each message
carries a widget named id, read with WidgetName.

```foundation
fn AddRow(&self, id String, icon String, title String, subtitle String, editIcon String, codes ListPopoverCodes) void
```

###### `Show`

Shows the empty text when no entry was added, then the popover.

```foundation
fn Show(self, emptyText String) void
```

#### `ListPopoverCodes`

Holds the messages the entries of a ListPopover post.

```foundation
struct ListPopoverCodes
```

Fields:

- `Activate u64`

  Posted when an entry is clicked.
- `Edit u64`

  Posted by the editor button.
- `Delete u64`

  Posted by the delete button.

#### `LiveToast`

/ A toast that can change and go away while it shows. Copies name the same toast.

```foundation
struct LiveToast
```

Fields:

- `Code u64`

  / Holds the code of the toast, zero for none.

##### Methods

###### `Clone`

```foundation
fn Clone(self) LiveToast
```

###### `Dismiss`

/ Takes the toast away, whether it shows or waits.

```foundation
fn Dismiss(self) void
```

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `OnButtonClicked`

/ Runs the handler when the button is pressed.

```foundation
fn OnButtonClicked(self, $handler fn() void) void
```

###### `Same`

```foundation
fn Same(self, other LiveToast) bool
```

###### `SetButtonLabel`

/ Gives the toast a button.

```foundation
fn SetButtonLabel(self, label String) void
```

###### `SetTimeout`

/ Sets how long the toast stays; zero keeps it until it is dismissed.

```foundation
fn SetTimeout(self, seconds u32) void
```

###### `SetTitle`

/ Changes the message, also while the toast shows or waits.

```foundation
fn SetTitle(self, title String) void
```

###### `Title`

```foundation
fn Title(self) String
```

#### `LocalProvider`

/ Singularity.Calendar.LocalProvider.

```foundation
struct LocalProvider
```

##### Methods

###### `AddEvent`

/ LocalProvider.add_event.

```foundation
fn AddEvent(self, evt CalendarEvent) void
```

###### `Color`

```foundation
fn Color(self) String
```

###### `Delete`

/ LocalProvider.delete.

```foundation
fn Delete(self) void
```

###### `DeleteEvent`

/ LocalProvider.delete_event.

```foundation
fn DeleteEvent(self, eventId String) void
```

###### `Filename`

```foundation
fn Filename(self) String
```

###### `FindEvent`

/ LocalProvider.find_event.

```foundation
fn FindEvent(self, eventId String) Option<CalendarEvent>
```

###### `Id`

```foundation
fn Id(self) String
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Provider`

```foundation
fn Provider(self) CalendarProvider
```

###### `RememberVisibility`

/ LocalProvider.remember_visibility.

```foundation
fn RememberVisibility(self) void
```

###### `SetColor`

/ LocalProvider.set_color.

```foundation
fn SetColor(self, value String) void
```

###### `SetName`

/ LocalProvider.set_name.

```foundation
fn SetName(self, value String) void
```

###### `Share`

```foundation
fn Share(self) LocalProvider
```

###### `UpdateEvent`

/ LocalProvider.update_event.

```foundation
fn UpdateEvent(self, evt CalendarEvent) void
```

#### `LocalTime`

/ A calendar time in the local time zone.

```foundation
struct LocalTime
```

Fields:

- `Year i32`
- `Month i32`
- `Day i32`
- `Hour i32`
- `Minute i32`
- `Second i32`
- `DayOfWeek i32`
- `UnixSeconds i64`

#### `Measure`

```foundation
struct Measure
```

Fields:

- `Minimum i32`
- `Natural i32`

#### `MediaArt`

Holds the artwork of a media item: an icon until a picture is set, with
an optional progress bar along the bottom.

```foundation
struct MediaArt
```

Fields:

- `Box Box`

  Holds the frame.
- `Icon Image`

  Holds the icon shown without a picture.

##### Methods

###### `Paintable`

Returns the picture, or none while the icon shows.

```foundation
fn Paintable(self) Option<Paintable>
```

###### `Progress`

Returns the progress shown, or -1 when there is none.

```foundation
fn Progress(self) f64
```

###### `SetBare`

Grows the icon to fill most of the tile, without a frame.

```foundation
fn SetBare(self, bare bool) void
```

###### `SetPaintable`

Shows a picture, or the icon again for none.

```foundation
fn SetPaintable(self, paintable Option<Paintable>) void
```

###### `SetProgress`

/ Shows progress or hides the bar when the value is negative.

```foundation
fn SetProgress(self, value f64) void
```

#### `MediaArtwork`

Holds the cover art of what is playing, with the icon of the app that
plays it in a corner.

```foundation
struct MediaArtwork
```

Fields:

- `Widget WidgetRef`

  Holds the widget.

##### Methods

###### `BadgeSize`

Returns the side of the app icon.

```foundation
fn BadgeSize(self) i32
```

###### `SetApp`

Shows the icon of an app by its identifier, with or without
.desktop; an unknown app shows none.

```foundation
fn SetApp(self, appId String) void
```

###### `SetAppIcon`

Shows an app icon in the corner, or none.

```foundation
fn SetAppIcon(self, $icon Option<Icon>) void
```

###### `SetBadgeSize`

Changes the side of the app icon.

```foundation
fn SetBadgeSize(self, size i32) void
```

###### `SetCover`

Shows a cover, or a placeholder note when there is none.

```foundation
fn SetCover(self, cover Option<Paintable>) void
```

###### `SetSize`

Changes the side of the cover.

```foundation
fn SetSize(self, size i32) void
```

###### `Size`

Returns the side of the cover.

```foundation
fn Size(self) i32
```

#### `MediaHero`

Holds the lead item of a media page: large artwork beside a title, a
subtitle and up to two actions.

```foundation
struct MediaHero
```

Fields:

- `Box Box`

  Holds the hero.
- `Art MediaArt`

  Holds the artwork.

##### Methods

###### `Eyebrow`

Returns the small line above the title.

```foundation
fn Eyebrow(self) String
```

###### `FocusPrimary`

Moves the focus to the main action.

```foundation
fn FocusPrimary(self) void
```

###### `OnPrimaryClicked`

Calls a handler when the main action is clicked.

```foundation
fn OnPrimaryClicked(self, $handler fn() void) void
```

###### `OnSecondaryClicked`

Calls a handler when the second action is clicked.

```foundation
fn OnSecondaryClicked(self, $handler fn() void) void
```

###### `PrimaryLabel`

Returns the label of the main action.

```foundation
fn PrimaryLabel(self) String
```

###### `SecondaryLabel`

Returns the label of the second action.

```foundation
fn SecondaryLabel(self) String
```

###### `SetEyebrow`

Changes the small line above the title, hidden when empty.

```foundation
fn SetEyebrow(self, value String) void
```

###### `SetPrimaryLabel`

Changes the label of the main action.

```foundation
fn SetPrimaryLabel(self, value String) void
```

###### `SetSecondaryLabel`

Changes the label of the second action, hidden when empty.

```foundation
fn SetSecondaryLabel(self, value String) void
```

###### `SetSubtitle`

Changes the subtitle, hidden when empty.

```foundation
fn SetSubtitle(self, value String) void
```

###### `SetTitle`

Changes the title.

```foundation
fn SetTitle(self, value String) void
```

###### `Subtitle`

Returns the subtitle.

```foundation
fn Subtitle(self) String
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

#### `MediaShelf`

Holds a titled row of media tiles that scrolls sideways.

```foundation
struct MediaShelf
```

Fields:

- `Box Box`

  Holds the shelf.

##### Methods

###### `AppendTile`

Adds a tile with a name, an optional subtitle and an optional focus
key, and returns its artwork for a picture or progress.

```foundation
fn AppendTile(self, iconName String, title String, subtitle String, key Option<String>) MediaArt
```

###### `Bare`

Tells whether new tiles show bare icons.

```foundation
fn Bare(self) bool
```

###### `Clear`

Removes every tile and scrolls back to the start.

```foundation
fn Clear(self) void
```

###### `Count`

Returns how many tiles the shelf holds.

```foundation
fn Count(self) u32
```

###### `OnItemActivated`

Calls a handler with the index of a tile clicked.

```foundation
fn OnItemActivated(self, $handler fn(u32) void) void
```

###### `SetBare`

Makes new tiles show bare icons, centred under their names.

```foundation
fn SetBare(self, bare bool) void
```

###### `SetTileHeight`

Changes the art height of new tiles.

```foundation
fn SetTileHeight(self, height i32) void
```

###### `SetTitle`

Changes the title.

```foundation
fn SetTitle(self, value String) void
```

###### `TileHeight`

Returns the art height of new tiles, or -1 for square art.

```foundation
fn TileHeight(self) i32
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

#### `MediaStreams`

The audio streams a media stream control found for a player.

```foundation
struct MediaStreams
```

Fields:

- `Found bool`

  Tells whether any stream belongs to the player.
- `Muted bool`

  Tells whether those streams are muted.

#### `Menu`

Holds a popover menu of labelled items.

```foundation
struct Menu
```

Fields:

- `Popover Popover`

  Holds the popover.

##### Methods

###### `AddItem`

Adds an item; choosing it closes the menu and runs the handler.

```foundation
fn AddItem(self, icon String, label String, $handler fn() void) void
```

###### `AddSeparator`

Adds a separator between groups of items.

```foundation
fn AddSeparator(self) void
```

###### `Popup`

Opens the menu.

```foundation
fn Popup(self) void
```

#### `MenuItem`

/ A menu entry with an action, submenu, or section.

```foundation
struct MenuItem
```

##### Methods

###### `AppendTo`

```foundation
fn AppendTo(self, menu Menu) void
```

###### `SetActionAndTarget`

```foundation
fn SetActionAndTarget(self, command String, target Variant) void
```

###### `SetAttribute`

```foundation
fn SetAttribute(self, key String, value Variant) void
```

###### `SetSection`

```foundation
fn SetSection(self, section MenuModel) void
```

###### `SetSubmenu`

```foundation
fn SetSubmenu(self, submenu MenuModel) void
```

#### `MenuLine`

/ One line of a menu: a label and the action it runs.

```foundation
struct MenuLine
```

Fields:

- `Label String`
- `Action String`

#### `MenuRow`

Holds a menu entry with an optional icon, subtitle, check mark and
submenu arrow.

```foundation
struct MenuRow
```

Fields:

- `Button Button`

  Holds the button.

##### Methods

###### `Checked`

Tells whether the check mark shows.

```foundation
fn Checked(self) bool
```

###### `Label`

Returns the label.

```foundation
fn Label(self) String
```

###### `OnClicked`

Runs a handler when the row is clicked.

```foundation
fn OnClicked(self, $handler fn() void) void
```

###### `SetChecked`

Shows or hides the check mark.

```foundation
fn SetChecked(self, checked bool) void
```

###### `SetHasSubmenu`

Shows or hides the submenu arrow.

```foundation
fn SetHasSubmenu(self, submenu bool) void
```

###### `SetIcon`

Changes the icon; empty hides it.

```foundation
fn SetIcon(self, icon String) void
```

###### `SetLabel`

Changes the label.

```foundation
fn SetLabel(self, label String) void
```

###### `SetSubtitle`

Changes the subtitle; empty hides it.

```foundation
fn SetSubtitle(self, subtitle String) void
```

#### `MigrationError`

Holds why an app state could not move.

```foundation
struct MigrationError
```

Fields:

- `Failure MigrationFailure`

  Says what kind of failure it was.
- `Message String`

  Describes the failure.

#### `MigrationExport`

Keeps an app reachable for moves: the object at its path and, for an
app that is not unique, the bus name MigrationAddressOf gives.

```foundation
struct MigrationExport
```

#### `MigrationPicture`

Holds the RGBA pixels of a window, or nothing when it could not be
painted.

```foundation
struct MigrationPicture
```

Fields:

- `Painted bool`

  Tells whether the window was painted.
- `Pixels own Bytes`

  Holds the pixels, four bytes each, row after row.

#### `MigrationPreview`

/ Singularity.Migration.Preview: one picture an application offers of its state for a move to another device.

```foundation
struct MigrationPreview
```

Fields:

- `Kind String`
- `Texture Texture`

#### `MigrationReport`

Holds what a restore or a certification found.

```foundation
struct MigrationReport
```

Fields:

- `Exact bool`

  Tells whether the app came back exactly as it was.
- `Differences List`

  Lists every difference found.

#### `MigrationService`

Answers dev.sinty.Migration1 for an app, one move at a time. Calls
arrive as code from ExportMigration; the waits of a move arrive as
code + 1. Hand every message Owns accepts to Handle.

```foundation
struct MigrationService<A>
```

##### Methods

###### `Handle`

Handles a message the service owns. Returns false for other codes.

```foundation
fn Handle<A Migratable<A>>(&self, &state A, code u64, $item Option<EventItem>) bool
```

###### `Owns`

Tells whether a message belongs to the service.

```foundation
fn Owns<A Migratable<A>>(self, code u64) bool
```

#### `MigrationWidgets`

Captures and restores the state a person sees inside the windows of
an app: text and its undo history, selections, scroll positions,
toggles, pages, and the focus. Widgets are found again by path.

```foundation
struct MigrationWidgets
```

##### Methods

###### `Adapted`

Lists the saved widgets the last Apply left out because the
device has another form factor.

```foundation
fn Adapted(self) List
```

###### `Apply`

Puts saved widget state back into a window, path by path, and
records what it could not find. Scroll positions, open popovers
and the focus that need the window laid out first wait for Settle.

```foundation
fn Apply(&self, window Window, state Variant) void
```

###### `Capture`

Saves every widget of a window that has state, by path.

```foundation
fn Capture(&self, window Window) Variant
```

###### `Missing`

Lists the saved widgets the last Apply did not find.

```foundation
fn Missing(self) List
```

###### `Settle`

Moves pending scroll positions closer and opens pending popovers
and focus once every scroll is in place. Returns true when nothing
is left to do.

```foundation
fn Settle(&self) bool
```

###### `Unsupported`

Lists the widgets whose undo history Capture could not save.

```foundation
fn Unsupported(self) List
```

#### `MiniBar`

Holds a thin vertical bar filled from the bottom to a fraction, in the
accent colour unless a colour is set.

```foundation
struct MiniBar
```

Fields:

- `Widget WidgetRef`

  Holds the drawing area.

##### Methods

###### `SetColor`

Changes the fill colour, such as "#e01b24"; an empty colour follows
the accent.

```foundation
fn SetColor(self, hex String) void
```

###### `SetValue`

Fills the bar to a fraction from 0 to 1.

```foundation
fn SetValue(self, value f64) void
```

###### `Value`

Returns the filled fraction.

```foundation
fn Value(self) f64
```

#### `MorphFit`

Holds the shift and scale that put a widget's content over a target.

```foundation
struct MorphFit
```

Fields:

- `TranslateX f64`

  Holds the horizontal shift.
- `TranslateY f64`

  Holds the vertical shift.
- `Scale f64`

  Holds the uniform scale.

#### `MorphTransform`

Holds the move and scale that turn one rectangle into another.

```foundation
struct MorphTransform
```

Fields:

- `TranslateX f64`

  Holds the horizontal move.
- `TranslateY f64`

  Holds the vertical move.
- `ScaleX f64`

  Holds the horizontal scale.
- `ScaleY f64`

  Holds the vertical scale.

#### `MotionBin`

Holds a widget that moves, scales and squashes its child while it
draws, without changing its layout; animations drive it through the
Animatable properties translate-x, translate-y, scale, scale-x,
scale-y, squash, origin-x, origin-y and opacity.

```foundation
struct MotionBin
```

Implements: `Animatable`.

Fields:

- `Widget CustomWidget`

  Holds the widget.

##### Methods

###### `Child`

```foundation
fn Child(self) Option<WidgetRef>
```

###### `ClearChild`

```foundation
fn ClearChild(self) void
```

###### `ClockWidget`

```foundation
fn ClockWidget(self) Option<WidgetRef>
```

###### `IsIdentity`

Tells whether the child is drawn where it is laid out.

```foundation
fn IsIdentity(self) bool
```

###### `MotionKey`

Returns the object the animation of a property is remembered on.

SAFETY: the pointer is valid while the bin is alive.

```foundation
fn MotionKey(self) String
```

###### `OnScaleChanged`

Calls handler each time the scale of the bin changes.

```foundation
fn OnScaleChanged(self, $handler fn() void) void
```

###### `OnTranslateXChanged`

Calls handler each time the horizontal move of the bin changes.

```foundation
fn OnTranslateXChanged(self, $handler fn() void) void
```

###### `OnTranslateYChanged`

Calls handler each time the vertical move of the bin changes.

```foundation
fn OnTranslateYChanged(self, $handler fn() void) void
```

###### `OriginX`

Returns the horizontal origin of the scale.

```foundation
fn OriginX(self) f64
```

###### `OriginY`

Returns the vertical origin of the scale.

```foundation
fn OriginY(self) f64
```

###### `ReadNumber`

```foundation
fn ReadNumber(self, property String) f64
```

###### `ResetTransform`

Puts the child back where it is laid out.

```foundation
fn ResetTransform(self) void
```

###### `ScaleX`

Returns the horizontal scale.

```foundation
fn ScaleX(self) f64
```

###### `ScaleY`

Returns the vertical scale.

```foundation
fn ScaleY(self) f64
```

###### `SetChild`

Replaces the child.

```foundation
fn SetChild(self, child Widget) void
```

###### `SetOriginX`

Sets the horizontal origin of the scale, from 0 to 1.

```foundation
fn SetOriginX(self, value f64) void
```

###### `SetOriginY`

Sets the vertical origin of the scale, from 0 to 1.

```foundation
fn SetOriginY(self, value f64) void
```

###### `SetScale`

Scales the child in both directions.

```foundation
fn SetScale(self, value f64) void
```

###### `SetScaleX`

Scales the child horizontally.

```foundation
fn SetScaleX(self, value f64) void
```

###### `SetScaleY`

Scales the child vertically.

```foundation
fn SetScaleY(self, value f64) void
```

###### `SetSquash`

Squashes the child: positive widens and flattens it.

```foundation
fn SetSquash(self, value f64) void
```

###### `SetTransformInput`

Moves the child for input too, by allocating it with the transform
instead of only drawing it there.

```foundation
fn SetTransformInput(self, enabled bool) void
```

###### `SetTranslateX`

Moves the child horizontally, in pixels.

```foundation
fn SetTranslateX(self, value f64) void
```

###### `SetTranslateY`

Moves the child vertically, in pixels.

```foundation
fn SetTranslateY(self, value f64) void
```

###### `SetVisualClip`

Clips the drawing of the child to a rounded rectangle, and tells
whether the toolkit can.

```foundation
fn SetVisualClip(self, x f64, y f64, width f64, height f64, radius f64) bool
```

###### `Squash`

Returns the squash.

```foundation
fn Squash(self) f64
```

###### `TransformInput`

Tells whether the transform applies to input too.

```foundation
fn TransformInput(self) bool
```

###### `TranslateX`

Returns the horizontal move.

```foundation
fn TranslateX(self) f64
```

###### `TranslateY`

Returns the vertical move.

```foundation
fn TranslateY(self) f64
```

###### `UsesNativeTransform`

Tells whether the toolkit moves the child itself, without a
transform node in the snapshot.

```foundation
fn UsesNativeTransform(self) bool
```

###### `WriteNumber`

Writes a transform property, or the opacity.

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `MotionOrigin`

Holds the point a popover grows from, from 0 to 1 on each axis.

```foundation
struct MotionOrigin
```

Fields:

- `X f64`

  Holds the horizontal origin.
- `Y f64`

  Holds the vertical origin.

#### `MotionWatch`

/ Disconnects its Motion settings callback on drop.

```foundation
struct MotionWatch
```

#### `NativeText`

```foundation
struct NativeText
```

##### Methods

###### `Pointer`

```foundation
fn Pointer(self) *const u8
```

#### `NetStream`

/ A connected TCP stream, over TLS when asked; closed when dropped. Every call blocks, so use it
/ from a worker.

```foundation
struct NetStream
```

##### Methods

###### `Read`

/ Reads what has arrived, at most capacity bytes; empty once the peer closed the stream.

```foundation
fn Read(&self, capacity u64) Result<own Bytes, String>
```

###### `ReadToEnd`

/ Reads until the peer closes the stream, failing past limit bytes.

```foundation
fn ReadToEnd(&self, limit u64) Result<own Bytes, String>
```

###### `Wait`

/ Waits for something to read, at most milliseconds, or until wake is raised.

```foundation
fn Wait(&self, wake Wake, milliseconds i32) StreamWait
```

###### `Write`

/ Sends every byte of data.

```foundation
fn Write(&self, data Bytes) Result<void, String>
```

#### `Note`

```foundation
struct Note
```

Implements: `Cloner<Note>`.

##### Methods

###### `Body`

```foundation
fn Body(self) String
```

###### `Clone`

```foundation
fn Clone(self) Note
```

###### `Copy`

Returns a separate note with the same id and contents.

```foundation
fn Copy(self) Note
```

###### `Created`

```foundation
fn Created(self) i64
```

###### `Folder`

```foundation
fn Folder(self) String
```

###### `Id`

```foundation
fn Id(self) String
```

###### `Matches`

Tells whether every word of a query is in the text or the folder,
ignoring case.

```foundation
fn Matches(self, query String) bool
```

###### `Modified`

```foundation
fn Modified(self) i64
```

###### `Pinned`

```foundation
fn Pinned(self) bool
```

###### `SameVersion`

Tells whether two notes were read from or written as the same file
contents.

```foundation
fn SameVersion(self, other Note) bool
```

###### `Serialize`

Returns the file contents: a front matter block with the folder, pin
and times, then the markdown text.

```foundation
fn Serialize(self) String
```

###### `SetBody`

```foundation
fn SetBody(self, value String) void
```

###### `SetCreated`

```foundation
fn SetCreated(self, value i64) void
```

###### `SetFolder`

```foundation
fn SetFolder(self, value String) void
```

###### `SetModified`

```foundation
fn SetModified(self, value i64) void
```

###### `SetPinned`

```foundation
fn SetPinned(self, value bool) void
```

###### `Snippet`

Returns the text after the title, without markdown, about 160 bytes.

```foundation
fn Snippet(self) String
```

###### `Title`

Returns the first line with text, without markdown.

```foundation
fn Title(self) String
```

#### `NoteRef`

Describes a note that text was added to.

```foundation
struct NoteRef
```

Fields:

- `Id String`

  The note id.
- `Title String`

  The note title.
- `Created bool`

  Tells whether the note was made for this text.

#### `NoteStore`

The folder of markdown notes shared by Notes, the quick notes widget and
every app that adds to a note. Saving merges edits made meanwhile by
another process, line by line, and keeps a conflicted copy when they
overlap.

```foundation
struct NoteStore
```

Implements: `Cloner<NoteStore>`.

##### Methods

###### `AddFolder`

Adds an empty folder; tells whether it was added.

```foundation
fn AddFolder(self, name String) bool
```

###### `All`

Returns every note, pinned first, then the most recently changed.

```foundation
fn All(self) Vec<Note>
```

###### `AttachmentsDir`

Returns the folder of the files attached to a note.

```foundation
fn AttachmentsDir(self, id String) String
```

###### `Clone`

/ Another owner of the same store.

```foundation
fn Clone(self) NoteStore
```

###### `ConnectChanged`

Runs a handler each time the notes or folders change.

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `Create`

Makes and saves a new note; nothing when it cannot be written.

```foundation
fn Create(self, body String, folder String) Option<Note>
```

###### `Dir`

Returns the folder of the note files.

```foundation
fn Dir(self) String
```

###### `DisconnectChanged`

Removes a handler added with ConnectChanged.

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `Ensure`

Returns the note with an id, or a new unsaved one when there is none.

```foundation
fn Ensure(self, id String, pinned bool) Note
```

###### `EnsureDir`

Makes the notes folder, readable only by its owner.

```foundation
fn EnsureDir(self) void
```

###### `ExtraFolders`

Returns the folders made with AddFolder, in the order they were made.

```foundation
fn ExtraFolders(self) List
```

###### `Folders`

Returns the folders of the notes and the empty folders made with
AddFolder, once each ignoring case, sorted ignoring case.

```foundation
fn Folders(self) List
```

###### `ImportLegacy`

Moves quick-notes.txt and the desktop widget notes of older versions
into the folder, once each; returns how many were moved.

```foundation
fn ImportLegacy(self) i32
```

###### `LegacyDataDir`

Returns the folder that held quick-notes.txt before notes were files.

```foundation
fn LegacyDataDir(self) String
```

###### `LegacyDocumentsDir`

Returns the folder that held the desktop widget notes.

```foundation
fn LegacyDocumentsDir(self) String
```

###### `Load`

Reads every note file again, forgetting the notes kept before.

```foundation
fn Load(self) void
```

###### `Lookup`

Returns the note with an id, if it is in the store.

```foundation
fn Lookup(self, id String) Option<Note>
```

###### `PathFor`

Returns the file of a note.

```foundation
fn PathFor(self, id String) String
```

###### `ReloadExternal`

Reads the files changed by other processes and forgets the deleted
ones; tells whether anything changed.

```foundation
fn ReloadExternal(self) bool
```

###### `Remove`

Deletes a note and its file; tells whether the file is gone.

```foundation
fn Remove(self, id String) bool
```

###### `RemoveFolder`

Removes a folder; its notes move to no folder. Tells whether every
change was written.

```foundation
fn RemoveFolder(self, name String) bool
```

###### `RemoveUnchanged`

Deletes a note only when its file still holds what was read; when
another process changed it, the store keeps the new contents
instead. Tells whether the note was deleted.

```foundation
fn RemoveUnchanged(self, note Note) bool
```

###### `Save`

Writes a note, first merging what another process saved since it
was read, and stamps the change time when touch is set. Tells whether
it was written.

```foundation
fn Save(self, note Note, touch bool) bool
```

###### `Search`

Returns the notes that match a query, in the order of All.

```foundation
fn Search(self, query String) Vec<Note>
```

###### `SearchFolder`

Returns the notes in a folder or below it that match a query.

```foundation
fn SearchFolder(self, query String, folder String) Vec<Note>
```

###### `SetLegacyDataDir`

Sets the folder that held quick-notes.txt.

```foundation
fn SetLegacyDataDir(self, value String) void
```

###### `SetLegacyDocumentsDir`

Sets the folder that held the desktop widget notes.

```foundation
fn SetLegacyDocumentsDir(self, value String) void
```

###### `Watch`

/ Follows changes made by other processes, coalescing changes over 250 ms.

```foundation
fn Watch(self) void
```

#### `ObjectProperties`

```foundation
struct ObjectProperties
```

Implements: `Animatable`.

##### Methods

###### `ClockWidget`

```foundation
fn ClockWidget(self) Option<WidgetRef>
```

###### `MotionKey`

```foundation
fn MotionKey(self) String
```

###### `ReadNumber`

```foundation
fn ReadNumber(self, property String) f64
```

###### `WriteNumber`

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `OneTimeCode`

A one-time code found in a message.

```foundation
struct OneTimeCode
```

Fields:

- `Code String`

  The code to type, without separators or a letter prefix.
- `Service String`

  The service the code is for, or empty when unknown.
- `Domain String`

  The web domain the code is bound to, or empty.
- `Token String`

  The code exactly as the message wrote it.

##### Methods

###### `Mask`

Hides the code in a text, both as written and as typed.

```foundation
fn Mask(self, value String) String
```

#### `OrganizationDevice`

Describes the current organization enrollment.

```foundation
struct OrganizationDevice
```

Fields:

- `Available bool`

  The device agent is installed.
- `Enrolled bool`

  This device has an active enrollment.
- `Server String`

  Address reported by the agent.
- `Device String`

  Device identifier assigned by the organization.
- `Group String`

  Group assigned by the organization.

##### Methods

###### `ServerHost`

Returns the server name without protocol or path.

```foundation
fn ServerHost(self) String
```

#### `OsdOverlay`

Top-centre pill OSD overlay for transient system feedback: volume,
brightness, keyboard backlight and caps/num-lock. It anchors to the top of
the primary monitor through the layer shell and hides itself shortly after.

```foundation
struct OsdOverlay
```

Fields:

- `Window Window`

  Holds the window.

##### Methods

###### `ShowLevel`

Shows a named level, such as the volume, with its value and an
optional note.

```foundation
fn ShowLevel(self, iconName String, value f64, title String, note String, muted bool, max f64) void
```

###### `ShowMedia`

Shows the track that started playing, with its cover or app icon.

```foundation
fn ShowMedia(self, cover Option<Paintable>, appId String, title String, artist String, playing bool) void
```

###### `ShowOsd`

Shows an icon with an optional progress value from 0 to 100, or a
negative value for the icon and label only, and hides after 1.5 s.

```foundation
fn ShowOsd(self, iconName String, value f64, message String) void
```

#### `OverlaySearch`

Holds a floating search card with a list of matches under the field,
moved with the arrow keys and closed with Escape.

```foundation
struct OverlaySearch
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `AddItem`

Adds an item at the end.

```foundation
fn AddItem(self, item OverlaySearchItem) void
```

###### `ClearItems`

Removes every item.

```foundation
fn ClearItems(self) void
```

###### `ClearText`

Empties the field.

```foundation
fn ClearText(self) void
```

###### `Close`

Hides the card.

```foundation
fn Close(self) void
```

###### `EmptyText`

Returns the text shown when nothing matches.

```foundation
fn EmptyText(self) String
```

###### `InternalFilter`

Tells whether the card filters its own items by the text.

```foundation
fn InternalFilter(self) bool
```

###### `OnCloseRequested`

Calls a handler when Escape is pressed.

```foundation
fn OnCloseRequested(self, $handler fn() void) void
```

###### `OnEntryActivated`

Calls a handler with the text when Enter is pressed and no item is
listed.

```foundation
fn OnEntryActivated(self, $handler fn(String) void) void
```

###### `OnItemActivated`

Calls a handler with the identifier of a picked item.

```foundation
fn OnItemActivated(self, $handler fn(String) void) void
```

###### `OnQueryChanged`

Calls a handler with the text after every change.

```foundation
fn OnQueryChanged(self, $handler fn(String) void) void
```

###### `Open`

Shows the card, with an optional starting text, and focuses the
field with everything selected.

```foundation
fn Open(self, prefill String) void
```

###### `Placeholder`

Returns the text in the field's placeholder.

```foundation
fn Placeholder(self) String
```

###### `SetEmptyText`

Changes the text shown when nothing matches.

```foundation
fn SetEmptyText(self, value String) void
```

###### `SetInternalFilter`

Lets the card filter its own items, or leaves filtering to the
owner, who listens to OnQueryChanged and sets the items.

```foundation
fn SetInternalFilter(self, internal bool) void
```

###### `SetItems`

Replaces the items.

```foundation
fn SetItems(self, items [OverlaySearchItem]) void
```

###### `SetPlaceholder`

Changes the text shown while the field is empty.

```foundation
fn SetPlaceholder(self, placeholder String) void
```

###### `SetShowList`

Shows or hides the list of matches, for a search that only takes
text.

```foundation
fn SetShowList(self, shown bool) void
```

###### `SetTopOffset`

Changes the gap above the card.

```foundation
fn SetTopOffset(self, offset i32) void
```

###### `ShowList`

Tells whether the list of matches is shown.

```foundation
fn ShowList(self) bool
```

###### `Text`

Returns the text typed.

```foundation
fn Text(self) String
```

###### `TopOffset`

Returns the gap above the card.

```foundation
fn TopOffset(self) i32
```

#### `OverlaySearchItem`

Holds one entry of an overlay search list.

```foundation
struct OverlaySearchItem
```

Fields:

- `Id String`

  Holds the identifier reported when the entry is picked.
- `IconName String`

  Holds the icon name.
- `Title String`

  Holds the title.
- `Subtitle String`

  Holds an optional line under the title, empty for none.
- `Hotkey String`

  Holds an optional shortcut label, empty for none.
- `Category String`

  Holds an optional category, empty for none.

#### `OverviewInstanceConfigChange`

/ The instance_config_changed signal arguments.

```foundation
struct OverviewInstanceConfigChange
```

Fields:

- `InstanceId String`
- `Config Option<Variant>`

#### `OverviewWidgetConfigStore`

/ OverviewWidgetConfigStore: load_config and save_config for overview widget instances.

```foundation
struct OverviewWidgetConfigStore
```

Implements: `Cloner<OverviewWidgetConfigStore>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) OverviewWidgetConfigStore
```

###### `LoadConfig`

/ OverviewWidgetConfigStore.load_config: the saved configuration, or None.

```foundation
fn LoadConfig(self, instanceId String) Option<Variant>
```

###### `SameAs`

/ Reference identity, as == between two store objects.

```foundation
fn SameAs(self, other OverviewWidgetConfigStore) bool
```

###### `SaveConfig`

/ OverviewWidgetConfigStore.save_config: saves the configuration; None clears it.

```foundation
fn SaveConfig(self, instanceId String, $config Option<Variant>) void
```

#### `OverviewWidgetProvider`

/ OverviewWidgetProvider: a provider of an overview widget.

```foundation
struct OverviewWidgetProvider
```

Implements: `Cloner<OverviewWidgetProvider>`.

##### Methods

###### `CanConfigure`

/ OverviewWidgetProvider.can_configure.

```foundation
fn CanConfigure(self, instanceId String) bool
```

###### `Clone`

```foundation
fn Clone(self) OverviewWidgetProvider
```

###### `ConfigureInstance`

/ OverviewWidgetProvider.configure_instance.

```foundation
fn ConfigureInstance(self, instanceId String) void
```

###### `CreateInstance`

/ OverviewWidgetProvider.create_instance.

```foundation
fn CreateInstance(self, instanceId String, size WidgetSize, $config Option<Variant>) WidgetRef
```

###### `DisplayName`

/ OverviewWidgetProvider.display_name.

```foundation
fn DisplayName(self) String
```

###### `IconName`

/ OverviewWidgetProvider.icon_name.

```foundation
fn IconName(self) String
```

###### `Id`

/ OverviewWidgetProvider.id.

```foundation
fn Id(self) String
```

###### `ProviderId`

/ OverviewWidgetProvider.provider_id.

```foundation
fn ProviderId(self) String
```

###### `SameAs`

/ Reference identity, as == between two provider objects.

```foundation
fn SameAs(self, other OverviewWidgetProvider) bool
```

###### `SupportedSizes`

/ OverviewWidgetProvider.supported_sizes.

```foundation
fn SupportedSizes(self) Vec<WidgetSize>
```

#### `OverviewWidgetRegistry`

/ OverviewWidgetRegistry: global registry of overview widget providers.

```foundation
struct OverviewWidgetRegistry
```

##### Methods

###### `Add`

/ OverviewWidgetRegistry.add: a provider whose id is already present is ignored.

```foundation
fn Add(self, provider OverviewWidgetProvider) void
```

###### `CloseOverview`

/ OverviewWidgetRegistry.close_overview.

```foundation
fn CloseOverview(self) void
```

###### `ConfigStore`

/ OverviewWidgetRegistry.config_store getter.

```foundation
fn ConfigStore(self) Option<OverviewWidgetConfigStore>
```

###### `DisconnectChanged`

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `DisconnectCloseOverviewRequested`

```foundation
fn DisconnectCloseOverviewRequested(self, id i32) void
```

###### `DisconnectInstanceConfigChanged`

```foundation
fn DisconnectInstanceConfigChanged(self, id i32) void
```

###### `Find`

/ OverviewWidgetRegistry.find.

```foundation
fn Find(self, id String) Option<OverviewWidgetProvider>
```

###### `GetInstanceConfig`

/ OverviewWidgetRegistry.get_instance_config.

```foundation
fn GetInstanceConfig(self, instanceId String) Option<Variant>
```

###### `List`

/ OverviewWidgetRegistry.list.

```foundation
fn List(self) Vec<OverviewWidgetProvider>
```

###### `LoadManifests`

/ OverviewWidgetRegistry.load_manifests: idempotent.

```foundation
fn LoadManifests(self) void
```

###### `OnChanged`

/ OverviewWidgetRegistry.changed.

```foundation
fn OnChanged(self, $handler fn() void) i32
```

###### `OnCloseOverviewRequested`

/ OverviewWidgetRegistry.close_overview_requested.

```foundation
fn OnCloseOverviewRequested(self, $handler fn() void) i32
```

###### `OnInstanceConfigChanged`

/ OverviewWidgetRegistry.instance_config_changed.

```foundation
fn OnInstanceConfigChanged(self, $handler fn(String, $Option<Variant>) void) i32
```

###### `Remove`

/ OverviewWidgetRegistry.remove.

```foundation
fn Remove(self, provider OverviewWidgetProvider) void
```

###### `SaveInstanceConfig`

/ OverviewWidgetRegistry.save_instance_config: False when no host store is set.

```foundation
fn SaveInstanceConfig(self, instanceId String, config Option<Variant>) bool
```

###### `SetConfigStore`

/ OverviewWidgetRegistry.config_store setter.

```foundation
fn SetConfigStore(self, store Option<OverviewWidgetConfigStore>) void
```

#### `PageCanvas`

Holds a page of a word processor: a ruler over a sheet of the page size
that holds the content.

```foundation
struct PageCanvas
```

Fields:

- `Box Box`

  Holds the canvas.
- `Ruler RulerWidget`

  Holds the ruler.

##### Methods

###### `LeftMarginMm`

Returns the left margin in millimetres.

```foundation
fn LeftMarginMm(self) f64
```

###### `OnMarginsChanged`

Calls a handler with both margins when the ruler handles move.

```foundation
fn OnMarginsChanged(self, $handler fn(f64, f64) void) void
```

###### `PageWidthMm`

Returns the page width in millimetres.

```foundation
fn PageWidthMm(self) f64
```

###### `RightMarginMm`

Returns the right margin in millimetres.

```foundation
fn RightMarginMm(self) f64
```

###### `SetContentWidget`

Puts a widget on the page in place of the current content.

```foundation
fn SetContentWidget(self, content Widget) void
```

###### `SetLeftMarginMm`

Changes the left margin in millimetres.

```foundation
fn SetLeftMarginMm(self, value f64) void
```

###### `SetPageWidthMm`

Changes the page width in millimetres.

```foundation
fn SetPageWidthMm(self, value f64) void
```

###### `SetRightMarginMm`

Changes the right margin in millimetres.

```foundation
fn SetRightMarginMm(self, value f64) void
```

###### `ShowRuler`

Shows or hides the ruler.

```foundation
fn ShowRuler(self, show bool) void
```

#### `PageHero`

Holds the large icon and title that head a page; it can also show the
state of one of the pages below it.

```foundation
struct PageHero
```

Fields:

- `Root Box`

  Holds the hero, ready to be placed.

##### Methods

###### `DropState`

```foundation
fn DropState(self, owner Widget) void
```

###### `IconName`

Returns the name of the icon.

```foundation
fn IconName(self) String
```

###### `SetIconName`

Changes the icon, playing its motion when it is shown.

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetTitle`

Changes the title.

```foundation
fn SetTitle(self, title String) void
```

###### `ShowState`

/ Shows the first state supplied by a widget below the hero.

```foundation
fn ShowState(self, owner Widget, shown String) void
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

###### `Watch`

/ Makes the hero head a content box.

```foundation
fn Watch(self, content Widget) void
```

#### `PageTransition`

/ Holds the page motion of a stack.

```foundation
struct PageTransition
```

Fields:

- `Stack Stack`

##### Methods

###### `Back`

```foundation
fn Back(self) void
```

###### `Enabled`

```foundation
fn Enabled(self) bool
```

###### `Forward`

```foundation
fn Forward(self) void
```

###### `OnStarted`

```foundation
fn OnStarted(self, $handler fn(WidgetRef, PageDirection) void) void
```

###### `SetEnabled`

```foundation
fn SetEnabled(self, enabled bool) void
```

#### `ParsedOptions`

/ What a command line asked for.

```foundation
struct ParsedOptions
```

Fields:

- `Rest List`

  / Holds the arguments that are not options.

##### Methods

###### `Has`

/ Tells whether an option was given, by its long name.

```foundation
fn Has(self, name String) bool
```

###### `Value`

/ Returns the value of an option.

```foundation
fn Value(self, name String) Option<String>
```

#### `PatternPad`

Lets the user draw an unlock pattern through a three by three grid of
dots; a line between two dots crosses the dot between them.

```foundation
struct PatternPad
```

Fields:

- `Widget WidgetRef`

  Holds the pad.

##### Methods

###### `OnDrawn`

Runs a handler with the drawn sequence, digits 1 to 9.

```foundation
fn OnDrawn(self, $handler fn(String) void) void
```

###### `OnNodeAdded`

Runs a handler each time a dot joins the pattern.

```foundation
fn OnNodeAdded(self, $handler fn() void) void
```

###### `OnTooShort`

Runs a handler when a pattern is shorter than four dots.

```foundation
fn OnTooShort(self, $handler fn() void) void
```

###### `Reset`

Clears the pattern.

```foundation
fn Reset(self) void
```

###### `ShowError`

Shows the pattern as wrong.

```foundation
fn ShowError(self) void
```

#### `PermissionSubscription`

/ Unregisters a desktop permission change handler.

```foundation
struct PermissionSubscription
```

##### Methods

###### `Cancel`

```foundation
fn Cancel(self) void
```

#### `PluginWallpapers`

/ Owns the wallpaper entries registered by one loaded plugin.

```foundation
struct PluginWallpapers
```

##### Methods

###### `Register`

```foundation
fn Register(&self, provider WallpaperProvider) void
```

###### `Remove`

```foundation
fn Remove(&self, id String) void
```

#### `PortalRequest`

/ A file chooser or colour picker request to the desktop portal.

```foundation
struct PortalRequest
```

##### Methods

###### `Close`

```foundation
fn Close(self) void
```

###### `OpenCamera`

/ Asks for the cameras; the handler gets a PipeWire descriptor, which it must close with ClosePortalDescriptor.

```foundation
fn OpenCamera(self, $done fn($Result<i32, PortalProblem>) void) void
```

###### `OpenFile`

/ Opens a file chooser. The callback receives a URI or an empty string.

```foundation
fn OpenFile(self, title String, filterName String, patterns List, $done fn(String) void) void
```

###### `OpenScreen`

/ Lets the user choose a screen or a window to share and gives the stream that shows it.

```foundation
fn OpenScreen(self, options ScreenShareOptions, $done fn($Result<ScreenShare, PortalProblem>) void) void
```

###### `Pending`

```foundation
fn Pending(self) bool
```

###### `PickColor`

```foundation
fn PickColor(self, $done fn(Option<Color>) void) void
```

###### `PickColorOutcome`

```foundation
fn PickColorOutcome(self, $done fn(ColorPick) void) void
```

###### `Screenshot`

/ Lets the user take a screenshot; the handler gets its URI.

```foundation
fn Screenshot(self, parent String, $done fn($Result<String, PortalProblem>) void) void
```

#### `PreferencesGroup`

Holds a group of rows with an optional title and description.

```foundation
struct PreferencesGroup
```

Fields:

- `Root Box`

  Holds the group, ready to be placed in a page.

##### Methods

###### `AddHeaderSuffix`

Adds a widget at the end of the header.

```foundation
fn AddHeaderSuffix(self, widget Widget) void
```

###### `AddRow`

```foundation
fn AddRow(self, row Widget) void
```

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

###### `Clear`

```foundation
fn Clear(self) void
```

###### `Description`

```foundation
fn Description(self) String
```

###### `EndRows`

/ Removes every row for good: Clear leaves the rows alive for who puts them back, this ends them and their handlers.

```foundation
fn EndRows(self) void
```

###### `OnRowAdded`

```foundation
fn OnRowAdded(self, $handler fn(WidgetRef) void) void
```

###### `OnRowSelected`

```foundation
fn OnRowSelected(self, $handler fn(Option<ListBoxRow>) void) void
```

###### `RemoveRow`

```foundation
fn RemoveRow(self, row Widget) void
```

###### `RowAt`

```foundation
fn RowAt(self, index i32) WidgetRef
```

###### `RowCount`

```foundation
fn RowCount(self) i32
```

###### `Rows`

```foundation
fn Rows(self) Vec<WidgetRef>
```

###### `SelectIndex`

```foundation
fn SelectIndex(self, index i32) void
```

###### `Selectable`

Tells whether one row can be picked and stays highlighted.

```foundation
fn Selectable(self) bool
```

###### `SetDescription`

```foundation
fn SetDescription(self, description String) void
```

###### `SetSelectable`

Lets the user pick one row, which stays highlighted.

```foundation
fn SetSelectable(self, selectable bool) void
```

###### `SetSensitive`

```foundation
fn SetSensitive(self, sensitive bool) void
```

###### `SetTitle`

```foundation
fn SetTitle(self, title String) void
```

###### `Title`

```foundation
fn Title(self) String
```

#### `PreferencesPage`

Holds a page of preference groups.

```foundation
struct PreferencesPage
```

Fields:

- `Box Box`

  Holds the page.

##### Methods

###### `AddGroup`

```foundation
fn AddGroup(self, group Widget) void
```

###### `AddWidget`

```foundation
fn AddWidget(self, widget Widget) void
```

###### `AppendGroup`

Adds a group at the end of the page.

```foundation
fn AppendGroup(self, group Widget) void
```

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

#### `PreferencesRow`

Holds a row of a preferences group. Any list row made by this library
can ask for a confirmation in place: its content slides away for a
confirm and a cancel button.

```foundation
struct PreferencesRow
```

Fields:

- `Row ListBoxRow`

  Holds the list row.

##### Methods

###### `AddSwipeAction`

Adds an action shown when the row is swiped, and in its menu.

```foundation
fn AddSwipeAction(self, edge SwipeEdge, choice SwipeAction) void
```

###### `AppendSwipeActions`

Adds the swipe actions to a context menu.

```foundation
fn AppendSwipeActions(self, menu ContextMenu) void
```

###### `AsWidget`

Returns the underlying widget reference.

```foundation
fn AsWidget(self) WidgetRef
```

###### `ClearSwipeActions`

Removes every swipe action.

```foundation
fn ClearSwipeActions(self) void
```

###### `CloseSwipe`

Slides the row back over its swipe actions.

```foundation
fn CloseSwipe(self) void
```

###### `ConfirmationBlocksActivation`

Tells whether activating the row should do nothing, because the
confirmation shows or is closing.

```foundation
fn ConfirmationBlocksActivation(self) bool
```

###### `ConfirmationVisible`

Tells whether the confirmation buttons are showing.

```foundation
fn ConfirmationVisible(self) bool
```

###### `OnConfirmationCancelled`

Runs a handler when the cancel button is pressed.

```foundation
fn OnConfirmationCancelled(self, $handler fn() void) void
```

###### `OnConfirmed`

Runs a handler when the confirm button is pressed.

```foundation
fn OnConfirmed(self, $handler fn() void) void
```

###### `RequestConfirmation`

Slides the row content away for a confirm and a cancel button.

```foundation
fn RequestConfirmation(self, confirmLabel String, cancelLabel String, suggested ConfirmationSuggestedAction) void
```

###### `SetSwipeMenu`

Lists the swipe actions in the context menu, or not.

```foundation
fn SetSwipeMenu(self, enabled bool) void
```

###### `SwipeMenu`

Tells whether the context menu lists the swipe actions.

```foundation
fn SwipeMenu(self) bool
```

#### `Profile`

A set of settings applied together, with the rules that activate it.

```foundation
struct Profile
```

Implements: `Cloner<Profile>`.

Fields:

- `Id String`

  The stable id.
- `Name String`

  The name the user gave it.
- `IconName String`

  The icon name.
- `Builtin bool`

  Whether the system ships it.
- `Shortcut String`

  The keyboard shortcut that activates it, or empty.
- `Announce bool`

  Whether activating it is announced.
- `Rules Vec<ProfileRule>`

  The rules that activate it.
- `Values Vec<ProfileValue>`

  The settings it changes, sorted by area and key.

##### Methods

###### `Areas`

Returns the areas the profile changes, sorted.

```foundation
fn Areas(self) List
```

###### `BestSpecificity`

Returns the specificity of the most specific rule that holds, or 0.

```foundation
fn BestSpecificity(self, facts ProfileFacts) i32
```

###### `ClearArea`

Stops changing every setting of an area.

```foundation
fn ClearArea(&self, area String) void
```

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Profile
```

###### `CountValues`

Returns how many settings the profile changes.

```foundation
fn CountValues(self) i32
```

###### `GetValue`

Returns the JSON text of one setting, or nothing when the profile
does not change it.

```foundation
fn GetValue(self, area String, key String) Option<String>
```

###### `MatchingRule`

Returns the position of the most specific rule that holds, or -1.

```foundation
fn MatchingRule(self, facts ProfileFacts) i32
```

###### `SetValue`

Sets one setting to a JSON value.

```foundation
fn SetValue(&self, area String, key String, json String) void
```

###### `ToData`

Writes the profile as compact JSON.

```foundation
fn ToData(self) String
```

###### `UnsetValue`

Stops changing one setting.

```foundation
fn UnsetValue(&self, area String, key String) void
```

###### `ValuesFor`

Returns the settings of one area, sorted by key.

```foundation
fn ValuesFor(self, area String) Vec<ProfileValue>
```

###### `WriteJson`

Writes the profile as a JSON object.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `ProfileArea`

```foundation
struct ProfileArea
```

##### Methods

###### `Add`

Adds an option whose value the read and write handlers of Export
keep.

```foundation
fn Add(self, option ProfileOption) ProfileOption
```

###### `Apply`

Writes the values into the options that can be written.

```foundation
fn Apply(self, values Map<String>) void
```

###### `BindSetting`

Adds an option kept in a settings key, announced whenever it
changes.

```foundation
fn BindSetting(self, settings Settings, settingsKey String, option ProfileOption) ProfileOption
```

###### `Clone`

Returns an independent handle to the same area.

```foundation
fn Clone(self) ProfileArea
```

###### `Export`

Exports the area on a bus. Options added with Add are read and
written through the handlers; bound options use their settings.
The area stays exported while the returned value is kept.

```foundation
fn Export(self, bus Bus, $read fn(String) Option<String>, $write fn(String, String) void) Option<own Export>
```

###### `ExportBound`

Exports an area whose options are all bound to settings.

```foundation
fn ExportBound(self, bus Bus) Option<own Export>
```

###### `Id`

Returns the area id.

```foundation
fn Id(self) String
```

###### `Info`

Returns what the area is called and which options it has.

```foundation
fn Info(self) ProfileAreaInfo
```

###### `NotifyChanged`

Announces that options changed, locally and once the area is exported.

```foundation
fn NotifyChanged(self, keys List) void
```

###### `ObjectPath`

Returns the object path the area is exported at.

```foundation
fn ObjectPath(self) String
```

###### `OnChanged`

Calls a handler with the keys that changed on this local area.

```foundation
fn OnChanged(self, $handler fn(List) void) void
```

###### `Replace`

Puts an option in place of the one with the same key, such as a
list of VPN connections that changed, and announces it; adds it when
the area has no option with that key.

```foundation
fn Replace(self, option ProfileOption) void
```

###### `SetInfo`

Replaces the area description, keeping its options in place.

```foundation
fn SetInfo(self, info ProfileAreaInfo) void
```

###### `Snapshot`

Returns the current values of the keys that are set, or of every option.

```foundation
fn Snapshot(self, keys List) Map<String>
```

###### `Unexported`

Forgets the bus once the export is dropped.

```foundation
fn Unexported(self) void
```

#### `ProfileAreaInfo`

What a settings area is called and which options it has.

```foundation
struct ProfileAreaInfo
```

Implements: `Cloner<ProfileAreaInfo>`.

Fields:

- `Id String`

  The area id, such as "appearance" or "app:dev.sinty.Write".
- `Label String`

  The label shown for it.
- `IconName String`

  The icon name.
- `Options Vec<ProfileOption>`

  The options, in the order they are shown.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileAreaInfo
```

###### `Find`

Returns the position of an option, or -1.

```foundation
fn Find(self, key String) i32
```

###### `ToData`

Writes the area as compact JSON.

```foundation
fn ToData(self) String
```

###### `WriteJson`

Writes the area as a JSON object.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `ProfileChoice`

One value a choice option can take.

```foundation
struct ProfileChoice
```

Implements: `Cloner<ProfileChoice>`.

Fields:

- `Value String`

  The value, as stored.
- `Label String`

  The label shown for it.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileChoice
```

#### `ProfileCondition`

One condition of a profile rule.

```foundation
struct ProfileCondition
```

Implements: `Cloner<ProfileCondition>`.

Fields:

- `Kind String`

  The kind, one of ProfileConditionKinds.
- `Days i32`

  The days a time condition holds, Monday as the lowest bit.
- `StartMinute i32`

  The minute of the day a time condition starts.
- `EndMinute i32`

  The minute of the day a time condition ends.
- `Match String`

  The network, screen, device or key owner to match, or empty.
- `BelowPercent i32`

  The battery level a battery condition holds below.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileCondition
```

###### `Covers`

Tells whether a moment falls inside a time condition.

```foundation
fn Covers(self, time LocalTime) bool
```

###### `HasDay`

Tells whether the condition includes a day, 1 for Monday.

```foundation
fn HasDay(self, dayOfWeek i32) bool
```

###### `Holds`

Tells whether the condition holds for the facts.

```foundation
fn Holds(self, facts ProfileFacts) bool
```

###### `WriteJson`

Writes the condition as a JSON object.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `ProfileFacts`

What is true now, for deciding which profile applies.

```foundation
struct ProfileFacts
```

Fields:

- `Now LocalTime`

  The local time.
- `WifiSsid String`

  The Wi-Fi network in use, or empty.
- `Screens List`

  The names of the connected screens.
- `Devices List`

  The names of the connected devices.
- `Fullscreen bool`

  Whether an app is full screen.
- `Game bool`

  Whether a game runs.
- `Presenting bool`

  Whether the screen is presented or shared.
- `KeyPresent bool`

  Whether a Sinty Key is inserted.
- `KeyOwner String`

  The owner of the inserted Sinty Key.
- `OnBattery bool`

  Whether the device runs on battery.
- `BatteryPercent i32`

  The battery charge in percent.

#### `ProfileOption`

One setting of an area that a profile can change.

```foundation
struct ProfileOption
```

Implements: `Cloner<ProfileOption>`.

Fields:

- `Key String`

  The key inside the area.
- `Label String`

  The label shown for it.
- `Subtitle String`

  The line shown under the label, or empty.
- `Kind String`

  The kind: boolean, integer, number, text, choice or structured.
- `Min f64`

  The lowest value of a number.
- `Max f64`

  The highest value of a number.
- `ReadOnly bool`

  Whether profiles can only record it.
- `Choices Vec<ProfileChoice>`

  The values of a choice.

##### Methods

###### `AddChoice`

Returns the option with one more choice.

```foundation
fn AddChoice(self, value String, label String) ProfileOption
```

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileOption
```

###### `LabelFor`

Returns the label of a choice value, or nothing for other kinds.

```foundation
fn LabelFor(self, json String) Option<String>
```

###### `WithRange`

Returns the option with a range.

```foundation
fn WithRange(self, low f64, high f64) ProfileOption
```

###### `WithSubtitle`

Returns the option with a subtitle.

```foundation
fn WithSubtitle(self, subtitle String) ProfileOption
```

###### `WriteJson`

Writes the option as a JSON object.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `ProfileRule`

A rule that activates a profile when all its conditions hold.

```foundation
struct ProfileRule
```

Implements: `Cloner<ProfileRule>`.

Fields:

- `Conditions Vec<ProfileCondition>`

  The conditions, all of which must hold.
- `Enabled bool`

  Whether the rule is in use.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileRule
```

###### `Holds`

Tells whether the rule holds for the facts.

```foundation
fn Holds(self, facts ProfileFacts) bool
```

###### `Specificity`

Returns how specific the rule is: its number of conditions.

```foundation
fn Specificity(self) i32
```

###### `WriteJson`

Writes the rule as a JSON object.

```foundation
fn WriteJson(self, &writer Writer) void
```

#### `ProfileSelection`

The profile chosen for the current facts.

```foundation
struct ProfileSelection
```

Fields:

- `Profile i32`

  The position of the profile in the set, or -1 for none.
- `Rule i32`

  The position of the rule that chose it, or -1.
- `Manual bool`

  Whether the user chose it by hand.

#### `ProfileSet`

The profiles of the user.

```foundation
struct ProfileSet
```

Implements: `Cloner<ProfileSet>`.

Fields:

- `Profiles Vec<Profile>`

  The profiles, in the order the user sees them.

##### Methods

###### `Choose`

Chooses the profile to apply: the manual one when it exists, else
the profile with the most specific rule that holds.

```foundation
fn Choose(self, manualId String, suppressedId String, facts ProfileFacts) ProfileSelection
```

###### `Clone`

```foundation
fn Clone(self) ProfileSet
```

###### `Find`

Returns the position of a profile, or -1.

```foundation
fn Find(self, id String) i32
```

###### `ToData`

Writes the set as the pretty JSON the profile file holds.

```foundation
fn ToData(self) String
```

###### `UniqueId`

Returns a new id derived from a name that no profile uses.

```foundation
fn UniqueId(self, name String) String
```

#### `ProfileValue`

One setting a profile changes, as the JSON text of its value.

```foundation
struct ProfileValue
```

Implements: `Cloner<ProfileValue>`.

Fields:

- `Area String`

  The area the setting belongs to.
- `Key String`

  The key of the setting inside its area.
- `Json String`

  The value, as JSON text.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) ProfileValue
```

#### `ProfilesClient`

Talks to the profiles service for the whole process: follows which
profile is active and why, and asks the service to load, save and
switch profiles.

```foundation
struct ProfilesClient
```

##### Methods

###### `Activate`

Activates a profile; a source names who asked, or is empty.

```foundation
fn Activate(self, id String, source String, $done fn(String) void) void
```

###### `ActiveProfile`

```foundation
fn ActiveProfile(self) String
```

###### `Areas`

Lists the settings areas profiles can change.

```foundation
fn Areas(self, $done fn(Vec<ProfileAreaInfo>, String) void) void
```

###### `Available`

```foundation
fn Available(self) bool
```

###### `Capture`

Captures the current settings into a profile with an id.

```foundation
fn Capture(self, id String, $done fn(Option<Profile>, String) void) void
```

###### `Deactivate`

Leaves the active profile.

```foundation
fn Deactivate(self, $done fn(String) void) void
```

###### `Detail`

```foundation
fn Detail(self) String
```

###### `DisconnectProfilesChanged`

```foundation
fn DisconnectProfilesChanged(self, id i32) void
```

###### `DisconnectStatusChanged`

```foundation
fn DisconnectStatusChanged(self, id i32) void
```

###### `Facts`

Reads the facts the service decides with, as a JSON object.

```foundation
fn Facts(self, $done fn(String, String) void) void
```

###### `Load`

Loads the saved profiles; the handler gets them, or nothing and
the error.

```foundation
fn Load(self, $done fn(Option<ProfileSet>, String) void) void
```

###### `OnProfilesChanged`

```foundation
fn OnProfilesChanged(self, $handler fn() void) i32
```

###### `OnStatusChanged`

```foundation
fn OnStatusChanged(self, $handler fn() void) i32
```

###### `Reason`

```foundation
fn Reason(self) String
```

###### `Remove`

Deletes a profile; the handler gets the error, or empty.

```foundation
fn Remove(self, id String, $done fn(String) void) void
```

###### `Save`

Saves a profile; the handler gets its id, or nothing and the error.

```foundation
fn Save(self, profile Profile, $done fn(Option<String>, String) void) void
```

#### `QuickSettingTile`

Holds a quick setting tile: an icon, a title and an optional subtitle,
cycling through states when clicked.

```foundation
struct QuickSettingTile
```

Fields:

- `Button Button`

  Holds the button.

##### Methods

###### `Active`

Tells whether the tile is in its last state.

```foundation
fn Active(self) bool
```

###### `AutoToggle`

Tells whether a click moves to the next state.

```foundation
fn AutoToggle(self) bool
```

###### `IconName`

Returns the icon name.

```foundation
fn IconName(self) String
```

###### `OnActiveChanged`

Runs a handler when the state changes.

```foundation
fn OnActiveChanged(self, $handler fn() void) void
```

###### `SetActive`

Moves to the last state, or back to the first.

```foundation
fn SetActive(self, active bool) void
```

###### `SetAutoToggle`

Lets a click move to the next state, or leaves it to the caller.

```foundation
fn SetAutoToggle(self, auto bool) void
```

###### `SetCompact`

Shows only the icon, for a narrow grid.

```foundation
fn SetCompact(self, compact bool) void
```

###### `SetIconName`

Shows another icon.

```foundation
fn SetIconName(self, icon String) void
```

###### `SetState`

Sets the state, kept within the states.

```foundation
fn SetState(self, state i32) void
```

###### `SetStateCount`

Sets how many states the tile cycles through, two or more.

```foundation
fn SetStateCount(self, count i32) void
```

###### `SetSubtitle`

Shows a subtitle under the title, or none when empty.

```foundation
fn SetSubtitle(self, subtitle String) void
```

###### `SetTitle`

Shows another title.

```foundation
fn SetTitle(self, title String) void
```

###### `State`

Returns the state, from zero.

```foundation
fn State(self) i32
```

###### `StateCount`

Returns how many states the tile cycles through.

```foundation
fn StateCount(self) i32
```

###### `Subtitle`

Returns the subtitle.

```foundation
fn Subtitle(self) String
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

#### `ReadAloudButton`

Reads text aloud through the desktop speech service and stops when
clicked again, reporting each word as it is spoken.

```foundation
struct ReadAloudButton
```

Fields:

- `Icon IconButton`

  Holds the icon button.

##### Methods

###### `OnDone`

Runs a handler when reading ends, telling whether it reached the
end.

```foundation
fn OnDone(self, $handler fn(bool) void) void
```

###### `OnWord`

Runs a handler with the offset and length of each word read.

```foundation
fn OnWord(self, $handler fn(i32, i32) void) void
```

###### `Reading`

Tells whether it is reading.

```foundation
fn Reading(self) bool
```

###### `SetText`

Sets the text to read.

```foundation
fn SetText(self, value String) void
```

###### `SetTextFunc`

Reads the text a function returns at the time of the click instead.

```foundation
fn SetTextFunc(self, $source fn() String) void
```

###### `Text`

Returns the text to read.

```foundation
fn Text(self) String
```

###### `Toggle`

Starts reading, or stops.

```foundation
fn Toggle(self) void
```

#### `RecentColorsRow`

Shows the colours picked last with the desktop colour picker, as
swatches that report their colour when clicked. Hidden while empty.

```foundation
struct RecentColorsRow
```

Fields:

- `Root Box`

  Holds the row.

##### Methods

###### `OnPicked`

Runs a handler with the hex code of a picked swatch.

```foundation
fn OnPicked(self, $handler fn(String) void) void
```

#### `RecentDocument`

A document the recent files list holds.

```foundation
struct RecentDocument
```

Implements: `Cloner<RecentDocument>`.

Fields:

- `Uri String`

  Holds the URI of the document.
- `DisplayName String`

  Holds the name to show.
- `Description String`

  Holds the description, or "".
- `MimeType String`

  Holds the MIME type, or "".
- `Modified i64`

  Holds when it was last changed, in seconds since 1970.

##### Methods

###### `Clone`

Returns a separate copy.

```foundation
fn Clone(self) RecentDocument
```

#### `RecurrenceRule`

/ Singularity.Calendar.RecurrenceRule: an RRULE with the expansion the calendar uses.

```foundation
struct RecurrenceRule
```

Implements: `Cloner<RecurrenceRule>`.

Fields:

- `Frequency RecurrenceFrequency`
- `Interval i32`
- `Count i32`
- `Until Option<DateTime>`
- `ByWeekday Vec<RecurrenceWeekday>`
- `ByMonthDay Vec<i32>`
- `ByMonth Vec<i32>`
- `BySetPos Vec<i32>`

##### Methods

###### `Clone`

```foundation
fn Clone(self) RecurrenceRule
```

###### `Describe`

/ RecurrenceRule.describe.

```foundation
fn Describe(self, start DateTime) String
```

###### `Occurrences`

/ RecurrenceRule.occurrences.

```foundation
fn Occurrences(self, dtstart DateTime, rangeStart DateTime, rangeEnd DateTime, exdates Option<List>, duration i64, limit i32) Vec<DateTime>
```

###### `ToRrule`

/ RecurrenceRule.to_rrule.

```foundation
fn ToRrule(self) String
```

#### `RecurrenceWeekday`

/ Singularity.Calendar.RecurrenceWeekday: a weekday 1 (Monday) to 7, with an optional nth position.

```foundation
struct RecurrenceWeekday
```

Fields:

- `Position i32`
- `Weekday i32`

#### `RibbonButton`

Holds a ribbon button that runs an action or a handler.

```foundation
struct RibbonButton
```

Fields:

- `Item RibbonItem`

  Holds the item.

##### Methods

###### `Button`

Returns the button.

```foundation
fn Button(self) Button
```

#### `RibbonContext`

Holds one context of a ribbon: a named strip of items, with its tab.

```foundation
struct RibbonContext
```

Fields:

- `Strip WidgetRef`

  Holds the strip.

##### Methods

###### `Add`

Adds an item at the end.

```foundation
fn Add(self, item RibbonItem) RibbonItem
```

###### `AddButton`

Adds a button.

```foundation
fn AddButton(self, icon String, label String, tooltip String, command String, target Option<Variant>) RibbonButton
```

###### `AddMenu`

Adds a menu button.

```foundation
fn AddMenu(self, icon String, label String, tooltip String) RibbonMenu
```

###### `AddSelector`

Adds a selector.

```foundation
fn AddSelector(self, tooltip String, widthChars i32, icon String) RibbonSelector
```

###### `AddSeparator`

Adds a separator.

```foundation
fn AddSeparator(self) RibbonItem
```

###### `AddToggle`

Adds a toggle.

```foundation
fn AddToggle(self, icon String, label String, tooltip String, command String, target Option<Variant>) RibbonToggle
```

###### `AddWidget`

Adds any widget.

```foundation
fn AddWidget(self, widget Widget, label String, icon String) RibbonItem
```

###### `IconName`

Returns the icon name.

```foundation
fn IconName(self) String
```

###### `Id`

Returns the id.

```foundation
fn Id(self) String
```

###### `ItemAt`

Returns the item at an index.

```foundation
fn ItemAt(self, index i32) RibbonItem
```

###### `ItemCount`

Returns the number of items.

```foundation
fn ItemCount(self) i32
```

###### `SetShown`

Shows or hides the tab, such as for a context that applies only to
a selection.

```foundation
fn SetShown(self, shown bool) void
```

###### `Shown`

Tells whether the tab shows.

```foundation
fn Shown(self) bool
```

###### `Title`

Returns the title shown on the tab.

```foundation
fn Title(self) String
```

#### `RibbonItem`

Holds one item of a ribbon context: a button, toggle, selector, menu,
separator or any widget. Items that do not fit go to the More menu.

```foundation
struct RibbonItem
```

Fields:

- `Widget WidgetRef`

  Holds the widget the strip shows.

##### Methods

###### `IconName`

Returns the icon name.

```foundation
fn IconName(self) String
```

###### `Id`

Returns the id of the item.

```foundation
fn Id(self) String
```

###### `Kind`

Returns the kind: button, toggle, selector, menu, separator or
widget.

```foundation
fn Kind(self) String
```

###### `Label`

Returns the label.

```foundation
fn Label(self) String
```

###### `OnActivated`

Runs a handler when the item is used.

```foundation
fn OnActivated(self, $handler fn() void) void
```

###### `SetIconName`

Shows another icon.

```foundation
fn SetIconName(self, icon String) void
```

###### `SetLabel`

Shows another label.

```foundation
fn SetLabel(self, label String) void
```

###### `SetLabelInCompact`

Shows the label next to the icon in the compact style too.

```foundation
fn SetLabelInCompact(self, shown bool) void
```

###### `SetShortcut`

Sets the shortcut shown in the tooltip, in place of the one of the
action.

```foundation
fn SetShortcut(self, shortcut String) void
```

###### `SetTooltip`

Sets the tooltip; the label is used when empty.

```foundation
fn SetTooltip(self, tooltip String) void
```

###### `Tooltip`

Returns the tooltip.

```foundation
fn Tooltip(self) String
```

#### `RibbonMenu`

Holds a ribbon menu button: its menu comes from a builder run each time
it opens, or from a menu model.

```foundation
struct RibbonMenu
```

Fields:

- `Item RibbonItem`

  Holds the item.

##### Methods

###### `Popup`

Opens the menu.

```foundation
fn Popup(self) void
```

###### `SetBuilder`

Builds the menu with a function each time it opens.

```foundation
fn SetBuilder(self, $build fn(ContextMenu) void) void
```

###### `SetFace`

Shows a widget, such as a colour swatch, in place of the icon.

```foundation
fn SetFace(self, face Widget) void
```

###### `SetMenuModel`

Shows a menu model as the menu.

```foundation
fn SetMenuModel(self, model IsMenuModel) void
```

#### `RibbonSelector`

Holds a ribbon selector: the chosen option and a menu of options,
separators and extra rows.

```foundation
struct RibbonSelector
```

Fields:

- `Item RibbonItem`

  Holds the item.

##### Methods

###### `AddExtra`

Adds rows built by a function each time the menu opens.

```foundation
fn AddExtra(self, $build fn(ContextMenu) void) void
```

###### `AddOption`

Adds an option.

```foundation
fn AddOption(self, id String, label String) void
```

###### `AddSeparator`

Adds a separator between options.

```foundation
fn AddSeparator(self) void
```

###### `Choose`

Chooses an option by id or label as if the user picked it; tells
whether one matched.

```foundation
fn Choose(self, option String) bool
```

###### `ClearOptions`

Removes every option.

```foundation
fn ClearOptions(self) void
```

###### `OnChanged`

Runs a handler with the id of each option the user chooses.

```foundation
fn OnChanged(self, $handler fn(String) void) void
```

###### `Selected`

Returns the id of the chosen option.

```foundation
fn Selected(self) String
```

###### `SetSelected`

Chooses an option by id and shows its label.

```foundation
fn SetSelected(self, id String) void
```

###### `SetText`

Shows a text, such as a value that is not among the options.

```foundation
fn SetText(self, value String) void
```

###### `Text`

Returns the text shown.

```foundation
fn Text(self) String
```

#### `RibbonToggle`

Holds a ribbon toggle.

```foundation
struct RibbonToggle
```

Fields:

- `Item RibbonItem`

  Holds the item.

##### Methods

###### `Active`

Tells whether it is on.

```foundation
fn Active(self) bool
```

###### `Button`

Returns the toggle button.

```foundation
fn Button(self) ToggleButton
```

###### `OnToggled`

Runs a handler with the new state when it changes.

```foundation
fn OnToggled(self, $handler fn(bool) void) void
```

###### `SetActive`

Turns it on or off.

```foundation
fn SetActive(self, active bool) void
```

#### `RowSwipe`

/ The swipe actions and gestures attached to a list row.

```foundation
struct RowSwipe
```

##### Methods

###### `Add`

Adds an action to one side.

```foundation
fn Add(self, edge SwipeEdge, choice SwipeAction) void
```

###### `AppendTo`

Adds every action to a context menu.

```foundation
fn AppendTo(self, menu ContextMenu) void
```

###### `Clear`

Removes every action.

```foundation
fn Clear(self) void
```

###### `Close`

Slides the row back over its actions.

```foundation
fn Close(self) void
```

###### `CloseNow`

Puts the row back over its actions at once.

```foundation
fn CloseNow(self) void
```

###### `IsOpen`

Tells whether the actions show.

```foundation
fn IsOpen(self) bool
```

###### `MenuEnabled`

Tells whether the context menu lists the swipe actions.

```foundation
fn MenuEnabled(self) bool
```

###### `SetMenuEnabled`

Lists the swipe actions in the context menu, or not.

```foundation
fn SetMenuEnabled(self, enabled bool) void
```

#### `RulerWidget`

Holds a ruler over a page, in millimetres, whose margin handles drag.

```foundation
struct RulerWidget
```

Fields:

- `Area WidgetRef`

  Holds the drawing area.

##### Methods

###### `LeftMarginMm`

Returns the left margin in millimetres.

```foundation
fn LeftMarginMm(self) f64
```

###### `OnMarginsChanged`

Calls a handler with both margins each time a handle moves.

```foundation
fn OnMarginsChanged(self, $handler fn(f64, f64) void) void
```

###### `PageWidthMm`

Returns the page width in millimetres.

```foundation
fn PageWidthMm(self) f64
```

###### `RightMarginMm`

Returns the right margin in millimetres.

```foundation
fn RightMarginMm(self) f64
```

###### `SetLeftMarginMm`

Changes the left margin in millimetres.

```foundation
fn SetLeftMarginMm(self, value f64) void
```

###### `SetPageWidthMm`

Changes the page width in millimetres.

```foundation
fn SetPageWidthMm(self, value f64) void
```

###### `SetRightMarginMm`

Changes the right margin in millimetres.

```foundation
fn SetRightMarginMm(self, value f64) void
```

#### `Runtime`

/ Owns the toolkit loop and the message queue of an application.

```foundation
struct Runtime
```

##### Methods

###### `Accent`

Returns the accent colour in use, as #rrggbb.

```foundation
fn Accent(self) String
```

###### `After`

Posts a message after a delay in milliseconds.

```foundation
fn After(self, milliseconds u32, code u64) u32
```

###### `AppDark`

Tells whether the application shows its dark look.

```foundation
fn AppDark(self) bool
```

###### `Emitter`

```foundation
fn Emitter(self) Emitter
```

###### `FollowScheme`

Lets the application follow the desktop light or dark look again.

```foundation
fn FollowScheme(self) void
```

###### `FollowShellTone`

Makes the look follow the shell tone, for the desktop shell.

```foundation
fn FollowShellTone(self) void
```

###### `ForceAccent`

Keeps one accent colour, as #rrggbb, whatever the desktop says.

```foundation
fn ForceAccent(self, hex String) void
```

###### `ForceScheme`

Keeps the application light or dark whatever the desktop says.

```foundation
fn ForceScheme(self, dark bool) void
```

###### `Next`

/ Waits for the next message and runs toolkit events while the queue is empty.

```foundation
fn Next(self) Option<Event>
```

###### `NotifyThemeChanges`

Posts code whenever the light or dark look or the accent changes;
zero stops it. The code must fit in 32 bits.

```foundation
fn NotifyThemeChanges(self, code u64) void
```

###### `Quit`

```foundation
fn Quit(self) void
```

#### `SandboxApp`

An installed sandbox app and its desktop and portal identifiers.

```foundation
struct SandboxApp
```

Implements: `Cloner<SandboxApp>`.

Fields:

- `Backend String`

  Identifies the provider.
- `Id String`

  Names the app in its provider.
- `Name String`

  Holds the name displayed to the user.
- `DesktopId String`

  Names the desktop entry.
- `PortalId String`

  Identifies the app in portal grants.
- `IconName String`

  Holds the icon of the desktop entry.
- `Version String`

  Holds the installed version.

##### Methods

###### `BackendLabel`

Returns the provider name for badges.

```foundation
fn BackendLabel(self) String
```

###### `Clone`

Copies the app and its declared permissions.

```foundation
fn Clone(self) SandboxApp
```

###### `Matches`

Compares a desktop, package or portal identifier.

```foundation
fn Matches(self, id String) bool
```

#### `SandboxPermission`

One sandbox permission and the defaults used to reset it.

```foundation
struct SandboxPermission
```

Implements: `Cloner<SandboxPermission>`.

Fields:

- `Group String`

  Section identifier.
- `Key String`

  Name within the section.
- `Kind String`

  Toggle, filesystem, bus policy or value.
- `Label String`

  Short display label.
- `Detail String`

  Explanation of the permission.
- `Enabled bool`

  Whether the permission is currently allowed.
- `DefaultEnabled bool`

  Whether the application requested it.
- `Value String`

  Effective access mode or value.
- `DefaultValue String`

  Original access mode or value.
- `Overridden bool`

  Whether a user override is active.
- `Editable bool`

  Whether this row supports a switch.
- `Revocable bool`

  Whether this is a file picker grant.
- `NativeKey String`

  Provider-specific setting.
- `Category String`

  Privacy category, if any.

##### Methods

###### `Clone`

Returns a copy of the permission.

```foundation
fn Clone(self) SandboxPermission
```

#### `ScaleBin`

Holds a bin that draws its child larger by a factor, as a TV window
and its dialogs do, while the child keeps laying out at its own size.

```foundation
struct ScaleBin
```

Fields:

- `Custom CustomWidget`

  Holds the widget to place in a parent.

##### Methods

###### `Factor`

Returns the scale factor, 1 when the child is drawn at its size.

```foundation
fn Factor(self) f64
```

###### `SetFactor`

Changes the scale factor and lays the child out again.

```foundation
fn SetFactor(self, factor f64) void
```

#### `ScaledImage`

The pixels of a decoded and scaled image, straight red, green, blue and
alpha bytes in every row.

```foundation
struct ScaledImage
```

Fields:

- `Width i32`

  Width of the image in pixels.
- `Height i32`

  Height of the image in pixels.
- `HasAlpha bool`

  Tells whether every pixel holds an alpha byte.
- `Pixels scaledPixels`

  Holds the rows of pixels.

##### Methods

###### `AddAlpha`

/ gdk_pixbuf_add_alpha without a substitute colour: every pixel opaque.

```foundation
fn AddAlpha(self) ScaledImage
```

###### `BoxBlur`

/ One separable box blur pass of the given radius, rows then columns.

```foundation
fn BoxBlur(self, radius i32) ScaledImage
```

###### `ByteAt`

/ gdk_pixbuf_get_byte: one byte of the rows, 0 past the end.

```foundation
fn ByteAt(self, index u64) u64
```

###### `Channels`

/ gdk_pixbuf_get_n_channels.

```foundation
fn Channels(self) i32
```

###### `Copy`

/ gdk_pixbuf_copy.

```foundation
fn Copy(self) ScaledImage
```

###### `Grayscale`

/ The image with every pixel replaced by its Rec. 709 luma.

```foundation
fn Grayscale(self) ScaledImage
```

###### `PixelBytes`

/ gdk_pixbuf_read_pixel_bytes.

```foundation
fn PixelBytes(self) own Bytes
```

###### `Rowstride`

/ gdk_pixbuf_get_rowstride.

```foundation
fn Rowstride(self) u64
```

###### `SubImage`

/ gdk_pixbuf_new_subpixbuf as a copy of the region; nothing when it leaves the image.

```foundation
fn SubImage(self, x i32, y i32, width i32, height i32) Option<ScaledImage>
```

###### `ToTexture`

/ Singularity.Imaging.texture_from_pixbuf.

```foundation
fn ToTexture(self) Texture
```

#### `ScreenFlash`

/ ScreenFlash: faint veil over the whole screen shown after a screenshot.

```foundation
struct ScreenFlash
```

Fields:

- `Window Window`

#### `ScreenReaderConfig`

/ Holds how the system set up its screen reader, from singularity/screen-reader.conf.

```foundation
struct ScreenReaderConfig
```

Fields:

- `Backend String`
- `Profile String`
- `JsonPath String`
- `VoicesCommand String`

  / Names the program that lists the voices and speaks a text.
- `InstallHint String`
- `SourcePath String`

  / Names the file read, empty when none was there.

#### `ScreenShare`

/ A running screen share: the PipeWire remote and the stream to read. Close it with CloseScreenShare.

```foundation
struct ScreenShare
```

Fields:

- `Session String`
- `Descriptor i32`
- `Node u32`

#### `ScreenShareOptions`

/ What a screen share offers the user: PortalScreens and PortalWindows added up, and one of the cursor modes.

```foundation
struct ScreenShareOptions
```

Fields:

- `Kinds u32`
- `Several bool`
- `Cursor u32`

#### `ScreenshotCarousel`

/ Holds screenshots with navigation and a full-screen viewer.

```foundation
struct ScreenshotCarousel
```

Fields:

- `Root Box`

##### Methods

###### `Count`

```foundation
fn Count(self) i32
```

###### `OpenViewer`

```foundation
fn OpenViewer(self) void
```

###### `SetImage`

```foundation
fn SetImage(self, index i32, paintable IsPaintable) void
```

#### `ScrollFade`

Fades the edges of a scrolled window where more content is hidden.

```foundation
struct ScrollFade
```

Fields:

- `Widget WidgetRef`

  Holds the bin.

##### Methods

###### `FadeSize`

Returns the height of each fade.

```foundation
fn FadeSize(self) i32
```

###### `SetFadeSize`

Sets the height of each fade.

```foundation
fn SetFadeSize(self, size i32) void
```

###### `SetTopOffset`

Sets the band at the top left unfaded, such as under a header.

```foundation
fn SetTopOffset(self, offset i32) void
```

###### `TopOffset`

Returns the band at the top left unfaded.

```foundation
fn TopOffset(self) i32
```

#### `SearchAction`

/ SearchAction: a secondary button on a search result row.

```foundation
struct SearchAction
```

Implements: `Cloner<SearchAction>`.

Fields:

- `Id String`
- `Label String`
- `IconName Option<String>`
- `KeepsOpen bool`

##### Methods

###### `Activate`

/ SearchAction.activate.

```foundation
fn Activate(self) void
```

###### `Clone`

```foundation
fn Clone(self) SearchAction
```

###### `OnActivated`

/ SearchAction.activated.

```foundation
fn OnActivated(self, $handler fn() void) i32
```

###### `SetActivateOverride`

/ The work an overriding activate runs after the activated signal.

```foundation
fn SetActivateOverride(self, $handler fn() void) void
```

#### `SearchActions`

Collects the secondary buttons of one search result.

```foundation
struct SearchActions
```

##### Methods

###### `Add`

Adds a button. The label is the tooltip, or the button text when
there is no icon; the icon is a symbolic icon name or nothing.

```foundation
fn Add(&self, id String, label String, icon String) void
```

#### `SearchBubble`

Holds a search field shaped as a bubble for the floating bar.

```foundation
struct SearchBubble
```

Fields:

- `Root Box`

  Holds the bubble.

##### Methods

###### `Clear`

Empties the field.

```foundation
fn Clear(self) void
```

###### `Entry`

Returns the toolkit search field.

```foundation
fn Entry(self) SearchEntry
```

###### `GrabFocusEntry`

Moves keyboard focus into the field.

```foundation
fn GrabFocusEntry(self) void
```

###### `Large`

Tells whether the bubble is the large, row-filling kind.

```foundation
fn Large(self) bool
```

###### `OnSearchChanged`

Calls a handler with the text whenever the search changes.

```foundation
fn OnSearchChanged(self, $handler fn(String) void) Subscription
```

###### `Placeholder`

Returns the placeholder shown while the field is empty.

```foundation
fn Placeholder(self) String
```

###### `SetExpanded`

Lets the bubble fill its row or keeps it at the end.

```foundation
fn SetExpanded(self, expanded bool) void
```

###### `SetLarge`

Makes the bubble large and filling its row, or small again.

```foundation
fn SetLarge(self, value bool) void
```

###### `SetPlaceholder`

Replaces the placeholder shown while the field is empty.

```foundation
fn SetPlaceholder(self, value String) void
```

###### `SetText`

Replaces the text of the field.

```foundation
fn SetText(self, value String) void
```

###### `Text`

Returns the text typed in the field.

```foundation
fn Text(self) String
```

#### `SearchCall`

Holds one call from the desktop search, read with SearchCallOf.

```foundation
struct SearchCall
```

Fields:

- `Call Call`

  Holds the call to answer.
- `Method String`

  Names the method: GetInitialResultSet, GetSubsearchResultSet,
  GetResultMetas, ActivateResult, ActivateAction or LaunchSearch.
- `Terms List`

  Holds the query split on whitespace.
- `Ids List`

  Holds the result ids asked for by GetResultMetas, or the earlier results of GetSubsearchResultSet.
- `Id String`

  Holds the result activated.
- `Action String`

  Holds the action activated by ActivateAction.

#### `SearchEntry`

Holds a search field.

```foundation
struct SearchEntry
```

Fields:

- `Root Box`

  Holds the widget to place.
- `Entry SearchEntry`

  Holds the search field.

##### Methods

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

#### `SearchMeta`

Describes one search result for the desktop search. Keep secrets out
of every field: the shell shows them in the launcher.

```foundation
struct SearchMeta
```

Fields:

- `Id String`

  Identifies the result when it is activated.
- `Name String`

  Holds the title of the row.
- `Description String`

  Holds the second line of the row, or nothing.
- `Icon String`

  Names a themed icon for the row, or nothing for the app icon.
- `Score f64`

  Ranks the result within the app; higher comes first.

#### `SearchMetaDetails`

/ What a result shows beside its texts: a preview, a full icon, and whether the search stays open after activation.

```foundation
struct SearchMetaDetails
```

Fields:

- `Icon Option<Icon>`
- `KeepsOpen bool`
- `PreviewColor String`
- `PreviewIcon Option<Icon>`
- `PreviewImage String`
- `PreviewText String`
- `PreviewLarge bool`

#### `SearchMetas`

Collects the metas answering GetResultMetas.

```foundation
struct SearchMetas
```

##### Methods

###### `Add`

Adds one result.

```foundation
fn Add(&self, meta SearchMeta) void
```

###### `AddDetailed`

/ Adds one result with its preview details and secondary buttons.

```foundation
fn AddDetailed(&self, meta SearchMeta, $details SearchMetaDetails, &actions SearchActions) void
```

###### `AddWithActions`

Adds one result with secondary buttons; clicking one sends
ActivateAction with its id.

```foundation
fn AddWithActions(&self, meta SearchMeta, &actions SearchActions) void
```

#### `SearchProvider`

/ SearchProvider: a source of results; search answers once per query through done.

```foundation
struct SearchProvider
```

Implements: `Cloner<SearchProvider>`.

##### Methods

###### `Clone`

```foundation
fn Clone(self) SearchProvider
```

###### `Id`

/ SearchProvider.id.

```foundation
fn Id(self) String
```

###### `Kind`

/ The concrete class of the provider, for the start delays of the search manager.

```foundation
fn Kind(self) SearchProviderKind
```

###### `Name`

/ SearchProvider.name.

```foundation
fn Name(self) String
```

###### `SameAs`

/ Reference identity, as == between two provider objects.

```foundation
fn SameAs(self, other SearchProvider) bool
```

###### `Search`

/ SearchProvider.search.

```foundation
fn Search(self, query String, $cancellation Option<Cancellation>, $done fn($Vec<SearchResult>) void) void
```

#### `SearchProviderRegistry`

/ SearchProviderRegistry: providers contributed by plugins; the search manager follows added and removed.

```foundation
struct SearchProviderRegistry
```

##### Methods

###### `Add`

/ SearchProviderRegistry.add: a provider whose id is already present is ignored.

```foundation
fn Add(self, provider SearchProvider) void
```

###### `List`

/ SearchProviderRegistry.list.

```foundation
fn List(self) Vec<SearchProvider>
```

###### `OnAdded`

/ SearchProviderRegistry.added.

```foundation
fn OnAdded(self, $handler fn(SearchProvider) void) i32
```

###### `OnRemoved`

/ SearchProviderRegistry.removed.

```foundation
fn OnRemoved(self, $handler fn(SearchProvider) void) i32
```

###### `Remove`

/ SearchProviderRegistry.remove.

```foundation
fn Remove(self, provider SearchProvider) void
```

#### `SearchResult`

/ SearchResult: one entry a provider returns for a query.

```foundation
struct SearchResult
```

Implements: `Cloner<SearchResult>`.

Fields:

- `Title String`
- `Description Option<String>`
- `IconName Option<String>`
- `Gicon Option<Icon>`
- `ActionId Option<String>`
- `Score f64`
- `MimeType Option<String>`
- `ProviderId String`
- `ProviderName String`
- `Preview Option<SearchResultPreview>`
- `KeepsOpen bool`

##### Methods

###### `Activate`

/ SearchResult.activate.

```foundation
fn Activate(self) void
```

###### `AddAction`

/ SearchResult.add_action.

```foundation
fn AddAction(&self, entry SearchAction) void
```

###### `Clone`

```foundation
fn Clone(self) SearchResult
```

###### `GetActions`

/ SearchResult.get_actions.

```foundation
fn GetActions(self) Vec<SearchAction>
```

###### `Key`

/ The identity of the result: its copies share it, as the one GObject a Vala SearchResult reference names.

```foundation
fn Key(self) String
```

###### `OnActivated`

/ SearchResult.activated.

```foundation
fn OnActivated(self, $handler fn() void) i32
```

###### `SameAs`

/ Whether other is a copy of this result.

```foundation
fn SameAs(self, other SearchResult) bool
```

###### `SetActivateOverride`

/ The work an overriding activate runs after the activated signal.

```foundation
fn SetActivateOverride(self, $handler fn() void) void
```

#### `SearchResultPreview`

/ SearchResultPreview: a colour swatch, picture, large icon or monospace text shown in a result row.

```foundation
struct SearchResultPreview
```

Fields:

- `Kind SearchResultPreviewKind`
- `Color Rgba`
- `Paintable Option<Paintable>`
- `Icon Option<Icon>`
- `Text Option<String>`
- `Large bool`

##### Methods

###### `Clone`

```foundation
fn Clone(self) SearchResultPreview
```

#### `SearchableExpanderRow`

Holds an expander row with a search field and a list of rows below it.

```foundation
struct SearchableExpanderRow
```

Fields:

- `Expander ExpanderRow`

  Holds the expander.
- `Search SearchEntry`

  Holds the search field.
- `List ListBox`

  Holds the list the rows go in.

##### Methods

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

#### `SectionedList`

Holds a searchable list of choices grouped under headers, with the
header of the section scrolled past kept pinned at the top.

```foundation
struct SectionedList
```

Fields:

- `Root Box`

  Holds the outer box.

##### Methods

###### `AddItem`

Adds a row to the last section, with an optional line under it.

```foundation
fn AddItem(self, id String, label String, subtitle String) void
```

###### `AddSection`

Starts a new section with a title; later rows go under it.

```foundation
fn AddSection(self, title String) void
```

###### `OnSelected`

Calls a handler with the identifier of each chosen row.

```foundation
fn OnSelected(self, $handler fn(String) void) void
```

###### `Select`

Chooses the row with an identifier and scrolls its section into
view.

```foundation
fn Select(self, id String) void
```

###### `SelectedId`

Returns the identifier of the chosen row, or an empty text.

```foundation
fn SelectedId(self) String
```

#### `SelectionItem`

One choice of a selection row.

```foundation
struct SelectionItem
```

Implements: `Cloner<SelectionItem>`.

Fields:

- `Id String`

  The value reported when it is picked.
- `Label String`

  The text shown.
- `Subtitle String`

  The line under the text, or empty.
- `Icon Option<Icon>`

  The icon shown before the text, or nothing.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) SelectionItem
```

#### `SelectionRow`

Holds an expander row that lets the user pick one value from a list;
the chosen value is shown dimmed in the header.

```foundation
struct SelectionRow
```

Fields:

- `Expander ExpanderRow`

  Holds the expander.

##### Methods

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

###### `Choose`

Chooses the item at a position as the user would, telling the handlers.

```foundation
fn Choose(self, position i32) void
```

###### `CurrentLabel`

Returns the text of the chosen item, or its value when no item has it.

```foundation
fn CurrentLabel(self) String
```

###### `CurrentValue`

Returns the value of the chosen item.

```foundation
fn CurrentValue(self) String
```

###### `Labels`

Returns the texts of the items in their order.

```foundation
fn Labels(self) List
```

###### `OnSelected`

Calls a handler with the value the user picks.

```foundation
fn OnSelected(self, $handler fn(String) void) void
```

###### `Row`

Returns the list row to add to a group.

```foundation
fn Row(self) ListBoxRow
```

###### `SelectedIndex`

Returns the position of the chosen item, or -1.

```foundation
fn SelectedIndex(self) i32
```

###### `SetCurrentValue`

Chooses the item with a value, showing its text in the header.

```foundation
fn SetCurrentValue(self, chosen String) void
```

###### `SetDetailedItems`

Replaces the items with values, texts, subtitles and icons.

```foundation
fn SetDetailedItems(self, items Vec<SelectionItem>) void
```

###### `SetItems`

Replaces the items, each value being its text.

```foundation
fn SetItems(self, labels List) void
```

###### `SetSelectedIndex`

Chooses the item at a position.

```foundation
fn SetSelectedIndex(self, position i32) void
```

###### `ShowValue`

Shows a value in the header without choosing it.

```foundation
fn ShowValue(self, shown String) void
```

#### `ShadeBin`

Darkens a child by drawing black over it at a given strength.

```foundation
struct ShadeBin
```

Fields:

- `Widget WidgetRef`

  Holds the bin.

##### Methods

###### `SetShade`

Sets the strength, from 0 to 1.

```foundation
fn SetShade(self, shade f64) void
```

###### `Shade`

Returns the strength, from 0 to 1.

```foundation
fn Shade(self) f64
```

#### `ShareTargets`

/ ShareTargets.

```foundation
struct ShareTargets
```

##### Methods

###### `List`

/ Copies of the declared targets, in the order they were found.

```foundation
fn List(self) Vec<DeclarativeShareTarget>
```

###### `Lookup`

/ ShareTargets.lookup.

```foundation
fn Lookup(self, id String) Option<DeclarativeShareTarget>
```

###### `OnChanged`

/ ShareTargets.changed.

```foundation
fn OnChanged(self, $handler fn() void) i32
```

###### `Register`

/ ShareTargets.register.

```foundation
fn Register(self, target DeclarativeShareTarget) void
```

###### `Unregister`

/ ShareTargets.unregister.

```foundation
fn Unregister(self, id String) void
```

#### `SharedClock`

/ Ticks once at the start of each local minute.

```foundation
struct SharedClock
```

##### Methods

###### `ConnectMinuteChanged`

```foundation
fn ConnectMinuteChanged(self, $handler fn() void) i32
```

###### `Disconnect`

```foundation
fn Disconnect(self, id i32) void
```

#### `SharedCounter`

/ A number several threads read and write without locks; every clone refers to the same value.

```foundation
struct SharedCounter
```

##### Methods

###### `Clone`

/ Another handle on the same value.

```foundation
fn Clone(self) SharedCounter
```

###### `Get`

/ The value last stored through any handle.

```foundation
fn Get(self) i32
```

###### `Set`

/ Stores value for every handle to see.

```foundation
fn Set(self, value i32) void
```

#### `ShellConfirmDialog`

Holds a full-screen shell confirmation: an icon, a title, a description,
optional choices and Cancel, another action and the main action.

```foundation
struct ShellConfirmDialog
```

Fields:

- `Dialog ShellDialog`

  Holds the dialog.

##### Methods

###### `ActivatePrimary`

Presses the main action when it can be pressed.

```foundation
fn ActivatePrimary(self) void
```

###### `AddOption`

Adds a choice above the buttons, with an optional line under it.

```foundation
fn AddOption(self, title String, subtitle String) Button
```

###### `Body`

Returns the description.

```foundation
fn Body(self) String
```

###### `CancelButton`

Returns the Cancel button.

```foundation
fn CancelButton(self) Button
```

###### `CloseDialog`

Answers Cancel unless already answered, then fades the dialog out.

```foundation
fn CloseDialog(self) void
```

###### `ClosesOnPrimary`

Tells whether the main action closes the dialog.

```foundation
fn ClosesOnPrimary(self) bool
```

###### `ClosesOnResponse`

Tells whether an answer closes the dialog.

```foundation
fn ClosesOnResponse(self) bool
```

###### `CustomArea`

Returns the area between the text and the buttons.

```foundation
fn CustomArea(self) Box
```

###### `FadeOut`

Fades the dialog out and hides it.

```foundation
fn FadeOut(self) void
```

###### `FocusPrimary`

Moves the keyboard focus to the main action.

```foundation
fn FocusPrimary(self) void
```

###### `HasCancel`

Tells whether Cancel is shown.

```foundation
fn HasCancel(self) bool
```

###### `Heading`

Returns the title.

```foundation
fn Heading(self) String
```

###### `OnResponse`

Calls a handler with the answer.

```foundation
fn OnResponse(self, $handler fn(ConfirmResponse) void) void
```

###### `OpenDialog`

Fades the dialog in.

```foundation
fn OpenDialog(self) void
```

###### `Present`

Shows the dialog.

```foundation
fn Present(self) void
```

###### `PrimaryButton`

Returns the main action button.

```foundation
fn PrimaryButton(self) Button
```

###### `PrimarySensitive`

Tells whether the main action can be pressed.

```foundation
fn PrimarySensitive(self) bool
```

###### `SetBody`

Changes the description, hidden when empty.

```foundation
fn SetBody(self, body String) void
```

###### `SetClosesOnPrimary`

Keeps the dialog open after the main action, for one that checks
what was typed first.

```foundation
fn SetClosesOnPrimary(self, closes bool) void
```

###### `SetClosesOnResponse`

Keeps the dialog open after any answer.

```foundation
fn SetClosesOnResponse(self, closes bool) void
```

###### `SetHasCancel`

Shows or hides Cancel.

```foundation
fn SetHasCancel(self, shown bool) void
```

###### `SetHeading`

Changes the title.

```foundation
fn SetHeading(self, heading String) void
```

###### `SetPrimarySensitive`

Lets the main action be pressed or not.

```foundation
fn SetPrimarySensitive(self, sensitive bool) void
```

###### `SetSecondary`

Shows the other action with a label and a style.

```foundation
fn SetSecondary(self, label String, style ConfirmActionStyle) void
```

#### `ShellDialog`

Holds a layer-shell window used as a dialog in the shell: above the
normal windows, closed with Escape.

```foundation
struct ShellDialog
```

Fields:

- `Window Window`

  Holds the window.

##### Methods

###### `CloseDialog`

/ close_dialog: the override set with OverrideCloseDialog, otherwise CloseDialogBase.

```foundation
fn CloseDialog(self) void
```

###### `CloseDialogBase`

/ ShellDialog.close_dialog itself, the base an override chains to: hides the dialog; a confirmation answers Cancel first.

```foundation
fn CloseDialogBase(self) void
```

###### `ContentBox`

Returns the area to put the content in.

```foundation
fn ContentBox(self) Box
```

###### `FadeIn`

/ Shows the dialog, fading it in.

```foundation
fn FadeIn(self) void
```

###### `FadeOut`

/ Fades the dialog out and hides it.

```foundation
fn FadeOut(self) void
```

###### `MarginBottom`

Returns the bottom-edge margin in pixels.

```foundation
fn MarginBottom(self) i32
```

###### `MarginLeft`

Returns the left-edge margin in pixels.

```foundation
fn MarginLeft(self) i32
```

###### `MarginRight`

Returns the right-edge margin in pixels.

```foundation
fn MarginRight(self) i32
```

###### `MarginTop`

Returns the top-edge margin in pixels.

```foundation
fn MarginTop(self) i32
```

###### `OpenDialog`

/ open_dialog: the override set with OverrideOpenDialog, otherwise OpenDialogBase.

```foundation
fn OpenDialog(self) void
```

###### `OpenDialogBase`

/ ShellDialog.open_dialog itself: shows the dialog; a confirmation fades in.

```foundation
fn OpenDialogBase(self) void
```

###### `OverrideCloseDialog`

/ Overrides close_dialog, as a subclass does; Escape and CloseDialog call the handler.

```foundation
fn OverrideCloseDialog(self, $handler fn() void) void
```

###### `OverrideOpenDialog`

/ Overrides open_dialog, as a subclass does.

```foundation
fn OverrideOpenDialog(self, $handler fn() void) void
```

###### `SetMargins`

Sets layer-shell edge margins in pixels.

```foundation
fn SetMargins(self, top i32, bottom i32, left i32, right i32) void
```

#### `SidebarRow`

Holds a navigation row of an application sidebar: one icon and one
label on a flat button, with an optional detail line and badge.

```foundation
struct SidebarRow
```

Fields:

- `Button Button`

  Holds the clickable row.

##### Methods

###### `AddSuffix`

Adds a widget after the title, such as a count.

```foundation
fn AddSuffix(self, widget Widget) void
```

###### `Badge`

```foundation
fn Badge(self) String
```

###### `Detail`

```foundation
fn Detail(self) String
```

###### `IconName`

Returns the icon name the row was made with.

```foundation
fn IconName(self) String
```

###### `SetActive`

Marks the row as the current destination.

```foundation
fn SetActive(self, active bool) void
```

###### `SetBadge`

```foundation
fn SetBadge(self, value String) void
```

###### `SetDetail`

```foundation
fn SetDetail(self, value String) void
```

###### `Text`

```foundation
fn Text(self) String
```

###### `UpdateIconName`

Swaps the icon of the row, such as an empty or a full trash.

```foundation
fn UpdateIconName(self, name String) void
```

#### `SidebarTabs`

Switches the pages of a sidebar with evenly sized bubbles.

```foundation
struct SidebarTabs
```

Fields:

- `Switcher Switcher`

  Holds the switcher.

##### Methods

###### `SetCompact`

/ Lays the tabs out at the start, each as wide as its label.

```foundation
fn SetCompact(self) void
```

###### `SetHomogeneous`

/ Gives every tab the same width, or each the width of its label.

```foundation
fn SetHomogeneous(self, homogeneous bool) void
```

###### `SetReserveBubbleBand`

Reserves the band under the window bubbles above the tabs.

```foundation
fn SetReserveBubbleBand(self, reserve bool) void
```

#### `Signal`

Calls every connected handler, with the same rules as SignalOf.

```foundation
struct Signal
```

##### Methods

###### `Connect`

Connects a handler until the returned watch is dropped.

```foundation
fn Connect(&self, $handler fn() void) SignalWatch
```

###### `Connected`

Counts the handlers still connected.

```foundation
fn Connected(self) i32
```

###### `Emit`

Calls the handlers connected before this call, in connection order.

```foundation
fn Emit(&self) void
```

#### `SignalOf`

Calls every connected handler with a value. Handlers connected while it
emits wait for the next emission; handlers disconnected while it emits
are not called again.

```foundation
struct SignalOf<T>
```

##### Methods

###### `Connect`

Connects a handler until the returned watch is dropped.

```foundation
fn Connect<T>(&self, $handler fn(T) void) SignalWatch
```

###### `Connected`

Counts the handlers still connected.

```foundation
fn Connected<T>(self) i32
```

###### `Emit`

Calls the handlers connected before this call, in connection order.

```foundation
fn Emit<T>(&self, value T) void
```

#### `SignalWatch`

Keeps a handler connected to a signal; dropping it disconnects the
handler, also while the signal is emitting.

```foundation
struct SignalWatch
```

#### `Skeleton`

Holds a placeholder that marks content still loading, with a slow sheen
unless Reduced Motion is on.

```foundation
struct Skeleton
```

Fields:

- `Widget WidgetRef`

  Holds the widget.

##### Methods

###### `Animating`

Tells whether the sheen is moving.

```foundation
fn Animating(self) bool
```

###### `Radius`

Returns the corner radius of a line or block.

```foundation
fn Radius(self) i32
```

###### `SetRadius`

Changes the corner radius of a line or block.

```foundation
fn SetRadius(self, radius i32) void
```

#### `Snapshot`

```foundation
struct Snapshot
```

Fields:

- `Native Snapshot`

##### Methods

###### `Child`

```foundation
fn Child(self, child Widget) void
```

###### `Children`

```foundation
fn Children(self) void
```

###### `Fill`

```foundation
fn Fill(self, color Color, x f64, y f64, width f64, height f64) void
```

###### `FillRounded`

```foundation
fn FillRounded(self, color Color, x f64, y f64, width f64, height f64, radius f64) void
```

###### `InsetShadow`

```foundation
fn InsetShadow(self, color Color, x f64, y f64, width f64, height f64, radius f64, offset [2]f64, spread f64, blur f64) void
```

###### `Outline`

```foundation
fn Outline(self, color Color, x f64, y f64, width f64, height f64, radius f64, thickness f64) void
```

###### `Paintable`

```foundation
fn Paintable(self, paintable IsPaintable, width f64, height f64) void
```

###### `Pop`

```foundation
fn Pop(self) void
```

###### `PushBlur`

```foundation
fn PushBlur(self, radius f64) void
```

###### `PushClip`

```foundation
fn PushClip(self, x f64, y f64, width f64, height f64) void
```

###### `PushOpacity`

```foundation
fn PushOpacity(self, opacity f64) void
```

###### `PushRoundedClip`

```foundation
fn PushRoundedClip(self, x f64, y f64, width f64, height f64, radius f64) void
```

###### `PushSaturation`

```foundation
fn PushSaturation(self, amount f64) void
```

###### `Restore`

```foundation
fn Restore(self) void
```

###### `Rotate`

```foundation
fn Rotate(self, degrees f64) void
```

###### `Save`

```foundation
fn Save(self) void
```

###### `Scale`

```foundation
fn Scale(self, x f64, y f64) void
```

###### `Translate`

```foundation
fn Translate(self, x f64, y f64) void
```

#### `SoundPlayback`

/ A sound file that is being played.

```foundation
struct SoundPlayback
```

##### Methods

###### `Clone`

```foundation
fn Clone(self) SoundPlayback
```

###### `Playing`

/ Tells whether the sound still plays.

```foundation
fn Playing(self) bool
```

###### `Stop`

```foundation
fn Stop(self) void
```

#### `SourceCompletionRequest`

/ What a completion provider is asked: the typed word, where the cursor is, and whether the user asked for it.

```foundation
struct SourceCompletionRequest
```

Fields:

- `Buffer TextBuffer`
- `Word String`
- `Offset i32`
- `Requested bool`

#### `SourceGutterColumn`

/ A column beside the text of a source view.

```foundation
struct SourceGutterColumn
```

Fields:

- `Area CustomWidget`

  / Holds the drawn widget.

##### Methods

###### `OnActivated`

/ Calls a handler with the line and the button of a click, on the lines a test accepts.

```foundation
fn OnActivated(self, $accepts fn(i32) bool, $activated fn(i32, u32) void) void
```

###### `Redraw`

/ Draws the column again.

```foundation
fn Redraw(self) void
```

###### `Remove`

/ Takes the column away.

```foundation
fn Remove(self) void
```

#### `SourceLanguageCatalog`

The languages described by the definition files in the search folders,
in GtkSourceView's language-spec 2.0 format.

```foundation
struct SourceLanguageCatalog
```

##### Methods

###### `Find`

Returns the position of a language, or -1.

```foundation
fn Find(self, id String) i32
```

###### `Guess`

Picks the language for a file from its name and content type, the
way GtkSourceView does: a name match whose type also fits wins, then
the first name match, then the first type match. Returns "" when no
language fits.

```foundation
fn Guess(self, fileName String, contentType String) String
```

###### `IdAt`

Returns the id of a language, such as "c".

```foundation
fn IdAt(self, index i32) String
```

###### `IsHiddenAt`

Tells whether a language is only meant to be included by others.

```foundation
fn IsHiddenAt(self, index i32) bool
```

###### `Len`

Counts the languages.

```foundation
fn Len(self) i32
```

###### `NameAt`

Returns the name of a language for people.

```foundation
fn NameAt(self, index i32) String
```

###### `PathOf`

Returns the definition file of a language, or "".

```foundation
fn PathOf(self, id String) String
```

###### `SectionAt`

Returns the section of a language, such as "Source" or "Markup".

```foundation
fn SectionAt(self, index i32) String
```

#### `SourceMap`

/ A small picture of the whole text beside a source view; its slider shows and moves the visible part.

```foundation
struct SourceMap
```

Fields:

- `Root Overlay`

  / Holds the widget to place beside the text.

##### Methods

###### `Restyle`

/ Reads the colours of the slider again after a change of the style scheme.

```foundation
fn Restyle(self) void
```

#### `SourceMatch`

/ A match in a source buffer, and whether the search went past an end of the text to find it.

```foundation
struct SourceMatch
```

Fields:

- `Start TextIter`
- `End TextIter`
- `Wrapped bool`

#### `SourceProposal`

/ A text that completion offers.

```foundation
struct SourceProposal
```

Fields:

- `Label String`

  / Holds the text shown and matched with what is typed.
- `Icon String`

  / Names the icon before the text, or "".
- `After String`

  / Holds the dimmed text at the end of the row.
- `Details String`

  / Holds the longer explanation shown with Details.
- `Comment String`

  / Holds the short comment below the list.
- `Filter String`

  / Holds the text compared with the typed word.
- `AnyCase bool`

  / Ignores the case when comparing with the typed word.
- `Insert String`

  / Holds the text put in place of the typed word.
- `Snippet bool`

  / Treats the inserted text as a snippet with places to fill in.

#### `SourceSearch`

/ Finds, counts, highlights and replaces a text in a source buffer.

```foundation
struct SourceSearch
```

##### Methods

###### `Backward`

/ Finds the last match that ends at a place or before it.

```foundation
fn Backward(self, from TextIter) Option<SourceMatch>
```

###### `Close`

/ Ends the search and removes its highlight.

```foundation
fn Close(self) void
```

###### `Count`

/ Returns how many times the text occurs, or -1 while the text is still being searched.

```foundation
fn Count(self) i32
```

###### `Forward`

/ Finds the first match that starts at a place or after it.

```foundation
fn Forward(self, from TextIter) Option<SourceMatch>
```

###### `Replace`

/ Replaces a match; a range that is not a match stays as it is.

```foundation
fn Replace(self, start TextIter, end TextIter, replacement String) Result<bool, GioError>
```

###### `ReplaceAll`

/ Replaces every match in one undo step and returns how many there were.

```foundation
fn ReplaceAll(self, replacement String) Result<i32, GioError>
```

###### `SetSettings`

/ Changes what the search looks for and highlights the new matches.

```foundation
fn SetSettings(self, settings SourceSearchSettings) void
```

###### `Settings`

/ Returns what the search looks for.

```foundation
fn Settings(self) SourceSearchSettings
```

#### `SourceSearchSettings`

/ What a search in a source buffer looks for.

```foundation
struct SourceSearchSettings
```

Fields:

- `Text String`
- `CaseSensitive bool`
- `WholeWords bool`
- `Regex bool`
- `Wrap bool`

#### `SourceSnippet`

/ A template of text that completion can insert.

```foundation
struct SourceSnippet
```

Fields:

- `Group String`
- `Name String`
- `Trigger String`
- `Description String`
- `Languages String`
- `Text String`

#### `SourceStyle`

/ The colours and the shape a style scheme gives to a style; an empty colour and false mean nothing is set.

```foundation
struct SourceStyle
```

Fields:

- `Foreground String`
- `Background String`
- `Bold bool`
- `Italic bool`

#### `SourceStyleScheme`

The styles of a GtkSourceView style scheme, with every colour resolved
and the parent scheme's styles merged under its own.

```foundation
struct SourceStyleScheme
```

Fields:

- `Id String`

  Identifies the scheme, such as "classic" or "sinty-nord".
- `Name String`

  Names the scheme for people.

##### Methods

###### `BackgroundAt`

Returns the background colour of a style at a position, or "".

```foundation
fn BackgroundAt(self, index i32) String
```

###### `ForegroundAt`

Returns the text colour of a style at a position, or "".

```foundation
fn ForegroundAt(self, index i32) String
```

###### `Has`

Tells whether the scheme defines a style, such as "def:comment".

```foundation
fn Has(self, name String) bool
```

###### `IndexOf`

Returns the position of a style, or -1.

```foundation
fn IndexOf(self, name String) i32
```

#### `SourceView`

A text view set up for editing code and other plain text: monospace,
automatic indentation, spaces for tabs, a smart backspace that removes
a whole indentation step, the Singularity context menu, and optional
line numbers and current line highlight.

```foundation
struct SourceView
```

Fields:

- `View TextView`

  Holds the text view, ready to be put in a scrolled window.

##### Methods

###### `AutoIndent`

Tells whether a new line keeps the indentation of the one before.

```foundation
fn AutoIndent(self) bool
```

###### `Buffer`

Returns the buffer of the view.

```foundation
fn Buffer(self) TextBuffer
```

###### `CompletionWords`

Tells whether typing proposes words already in the text.

```foundation
fn CompletionWords(self) bool
```

###### `HighlightCurrentLine`

Tells whether the line with the cursor is highlighted.

```foundation
fn HighlightCurrentLine(self) bool
```

###### `IndentWidth`

Returns how many columns one indentation step is; 0 or less means
the tab width.

```foundation
fn IndentWidth(self) i32
```

###### `InsertSpaces`

Tells whether Tab inserts spaces instead of a tab character.

```foundation
fn InsertSpaces(self) bool
```

###### `Language`

Returns the language id of the text, or "".

```foundation
fn Language(self) String
```

###### `SetAutoIndent`

Turns automatic indentation on or off.

```foundation
fn SetAutoIndent(self, value bool) void
```

###### `SetBuffer`

Replaces the buffer of the view.

```foundation
fn SetBuffer(self, buffer TextBuffer) void
```

###### `SetCompletionWords`

Proposes words already in the text while typing, after three
characters, or stops.

```foundation
fn SetCompletionWords(self, value bool) void
```

###### `SetHighlightCurrentLine`

Highlights the line with the cursor, or stops.

```foundation
fn SetHighlightCurrentLine(self, value bool) void
```

###### `SetIndentWidth`

Sets how many columns one indentation step is.

```foundation
fn SetIndentWidth(self, value i32) void
```

###### `SetInsertSpaces`

Makes Tab insert spaces or a tab character.

```foundation
fn SetInsertSpaces(self, value bool) void
```

###### `SetLanguage`

Highlights the text with a language by id, such as "c" or "python";
"" stops highlighting.

```foundation
fn SetLanguage(self, id String) void
```

###### `SetLanguageForFile`

Highlights the text with the language that fits a file name, and
returns its id, or "" when none fits.

```foundation
fn SetLanguageForFile(self, fileName String) String
```

###### `SetShowLineNumbers`

Shows or hides the line numbers.

```foundation
fn SetShowLineNumbers(self, value bool) void
```

###### `SetSmartBackspace`

Turns the smart backspace on or off.

```foundation
fn SetSmartBackspace(self, value bool) void
```

###### `SetStyleScheme`

Colours the highlighted text with a style scheme by id.

```foundation
fn SetStyleScheme(self, id String) void
```

###### `SetTabWidth`

Sets how many spaces wide a tab is drawn.

```foundation
fn SetTabWidth(self, value i32) void
```

###### `SetToolbarTopPadding`

Sets the room above the first line.

```foundation
fn SetToolbarTopPadding(self, value i32) void
```

###### `SetUseContextMenu`

Turns the Singularity context menu on or off.

```foundation
fn SetUseContextMenu(self, value bool) void
```

###### `ShowLineNumbers`

Tells whether line numbers are shown.

```foundation
fn ShowLineNumbers(self) bool
```

###### `SmartBackspace`

Tells whether Backspace in the indentation removes a whole step.

```foundation
fn SmartBackspace(self) bool
```

###### `StyleScheme`

Returns the id of the style scheme, or "".

```foundation
fn StyleScheme(self) String
```

###### `TabWidth`

Returns how many spaces wide a tab is drawn.

```foundation
fn TabWidth(self) i32
```

###### `ToolbarTopPadding`

Returns the room above the first line, kept for a floating toolbar.

```foundation
fn ToolbarTopPadding(self) i32
```

###### `UseContextMenu`

Tells whether a right click opens the Singularity context menu.

```foundation
fn UseContextMenu(self) bool
```

#### `SparkLine`

A compact line chart that plots a rolling history of normalised values.

```foundation
struct SparkLine
```

Fields:

- `Area WidgetRef`

  Holds the drawing area.

#### `SparqlConnection`

/ TrackerSparqlConnection over D-Bus, as tracker_sparql_connection_bus_new.

```foundation
struct SparqlConnection
```

##### Methods

###### `Clone`

/ Sharing copy of the connection for callers outside this package.

```foundation
fn Clone(self) SparqlConnection
```

###### `QueryAsync`

/ tracker_sparql_connection_query_async: runs a SELECT and reads the rows the endpoint writes to a pipe.

```foundation
fn QueryAsync(self, sparql String, $cancellation Option<Cancellation>, $done fn($Result<SparqlCursor, String>) void) void
```

#### `SparqlCursor`

/ TrackerSparqlCursor of a bus connection: the rows an endpoint wrote for one query.

```foundation
struct SparqlCursor
```

##### Methods

###### `GetString`

/ tracker_sparql_cursor_get_string.

```foundation
fn GetString(self, column i32) String
```

###### `GetValueType`

/ tracker_sparql_cursor_get_value_type.

```foundation
fn GetValueType(self, column i32) SparqlValueType
```

###### `GetVariableName`

/ tracker_sparql_cursor_get_variable_name.

```foundation
fn GetVariableName(self, column i32) String
```

###### `NColumns`

/ tracker_sparql_cursor_get_n_columns.

```foundation
fn NColumns(self) i32
```

###### `Next`

/ tracker_sparql_cursor_next.

```foundation
fn Next(&self) bool
```

#### `SpatialFocus`

Moves the keyboard focus of a surface to the nearest control in the
direction of an arrow key, as a remote control needs.

```foundation
struct SpatialFocus
```

Fields:

- `Root WidgetRef`

  Holds the widget whose descendants take the focus.

##### Methods

###### `Find`

Returns the control the focus would move to.

```foundation
fn Find(self, from WidgetRef, direction DirectionType) Option<WidgetRef>
```

###### `Move`

Moves the focus one step; tells whether it moved.

```foundation
fn Move(self, direction DirectionType) bool
```

#### `Speech`

/ Talks to the desktop speech service and reports the progress of its jobs.

```foundation
struct Speech
```

##### Methods

###### `Announce`

Speaks a short announcement over what is being read.

```foundation
fn Announce(self, text String) void
```

###### `Disconnect`

Removes a handler added by one of the On functions.

```foundation
fn Disconnect(self, event String, id i32) void
```

###### `HasFinished`

Tells whether a job of this client already ended.

```foundation
fn HasFinished(self, job u32) bool
```

###### `OnFinished`

Runs a handler when a job of this client ends, telling whether it
was spoken to the end.

```foundation
fn OnFinished(self, $handler fn(u32, bool) void) i32
```

###### `OnSentence`

Runs a handler with the job, offset and length of each sentence.

```foundation
fn OnSentence(self, $handler fn(u32, i32, i32) void) i32
```

###### `OnStarted`

Runs a handler when a job of this client starts; returns an id for
Disconnect.

```foundation
fn OnStarted(self, $handler fn(u32) void) i32
```

###### `OnWord`

Runs a handler with the job, offset and length of each word spoken.

```foundation
fn OnWord(self, $handler fn(u32, i32, i32) void) i32
```

###### `Pause`

Pauses the current job.

```foundation
fn Pause(self) void
```

###### `Paused`

Tells whether the service holds a paused job.

```foundation
fn Paused(self) bool
```

###### `Preview`

Speaks a sample with a voice.

```foundation
fn Preview(self, voice String) void
```

###### `Resume`

Resumes a paused job.

```foundation
fn Resume(self) void
```

###### `Say`

Speaks text and runs the handler once it ends, telling whether it
was spoken to the end.

```foundation
fn Say(self, text String, voice String, rate f64, pitch f64, $done fn(bool) void) void
```

###### `Speak`

Speaks text with a voice, rate and pitch, empty and zero for the
defaults; the handler gets the job, or zero and the reason.

```foundation
fn Speak(self, text String, voice String, rate f64, pitch f64, $done fn(u32, String) void) void
```

###### `Speaking`

Tells whether the service is speaking.

```foundation
fn Speaking(self) bool
```

###### `Stop`

Stops speaking.

```foundation
fn Stop(self) void
```

###### `Voices`

Lists the voices; the handler gets them, or none and the reason.

```foundation
fn Voices(self, $done fn(Vec<SpeechVoiceInfo>, String) void) void
```

#### `SpeechVoiceInfo`

Holds a voice the speech service offers.

```foundation
struct SpeechVoiceInfo
```

Fields:

- `Id String`

  Holds the id to pass to Speak.
- `Name String`

  Holds the name to show.
- `Language String`

  Holds the language tag.
- `Engine String`

  Holds the engine that speaks it.

#### `SpellChecker`

/ Checks spelling using the configured Enchant dictionaries.

```foundation
struct SpellChecker
```

##### Methods

###### `AddToDictionary`

```foundation
fn AddToDictionary(self, word String) void
```

###### `Available`

```foundation
fn Available(self) bool
```

###### `Check`

```foundation
fn Check(self, word String) bool
```

###### `Disconnect`

```foundation
fn Disconnect(self, id i32) void
```

###### `Enabled`

```foundation
fn Enabled(self) bool
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn() void) i32
```

###### `Suggest`

```foundation
fn Suggest(self, word String, limit i32) List
```

#### `SpinRow`

Holds a row with a number field.

```foundation
struct SpinRow
```

Fields:

- `Row ListBoxRow`

  Holds the list row.
- `Spin SpinButton`

  Holds the number field.
- `Action ActionRow`

  Holds the row with its title and its ends.

##### Methods

###### `AsWidget`

Returns the underlying widget reference.

```foundation
fn AsWidget(self) WidgetRef
```

#### `SplitView`

Shows a list and a detail side by side, or one at a time when narrow.

```foundation
struct SplitView
```

Fields:

- `Widget WidgetRef`

  Holds the view.

##### Methods

###### `AttachBackBubble`

Adds a back bubble to the window, shown when collapsed on the detail.

```foundation
fn AttachBackBubble(self, window AppWindow) void
```

###### `Collapsed`

Tells whether only one of list and detail fits.

```foundation
fn Collapsed(self) bool
```

###### `DetailMinWidth`

Returns the narrowest the detail may be before the view collapses.

```foundation
fn DetailMinWidth(self) i32
```

###### `GoBack`

Returns to the list when collapsed on the detail.

```foundation
fn GoBack(self) void
```

###### `ListFraction`

Returns the share of the width the list takes, or 0 for a fixed width.

```foundation
fn ListFraction(self) f64
```

###### `ListWidth`

Returns the width of the list beside the detail.

```foundation
fn ListWidth(self) i32
```

###### `OnBackRequested`

Runs a handler when the view returns to the list.

```foundation
fn OnBackRequested(self, $handler fn() void) void
```

###### `OnCollapsedChanged`

Runs a handler when the view collapses or expands.

```foundation
fn OnCollapsedChanged(self, $handler fn() void) void
```

###### `SetDetailMinWidth`

Sets the narrowest the detail may be before the view collapses.

```foundation
fn SetDetailMinWidth(self, width i32) void
```

###### `SetListFraction`

Sets the share of the width the list takes; 0 keeps the fixed width.

```foundation
fn SetListFraction(self, fraction f64) void
```

###### `SetListWidth`

Sets the width of the list beside the detail.

```foundation
fn SetListWidth(self, width i32) void
```

###### `SetShowDetail`

Shows the detail instead of the list when collapsed.

```foundation
fn SetShowDetail(self, show bool) void
```

###### `ShowDetail`

Tells whether the detail shows when collapsed.

```foundation
fn ShowDetail(self) bool
```

#### `SpringState`

Holds the position and speed of a spring at one instant.

```foundation
struct SpringState
```

Fields:

- `Position f64`

  Holds the displacement from the rest point.
- `Speed f64`

  Holds the speed in units per second.

#### `StartupBoot`

Runs the start-up plan of an application for every request it gets:
the first request builds and starts a plan, later ones wait until the
app is interactive and then reach the app. A request that comes while
a service start-up is still settling waits for it too.

```foundation
struct StartupBoot<A>
```

##### Methods

###### `Cancel`

Cancels the running start-up, if any.

```foundation
fn Cancel<A StartupBootable<A>>(&self) void
```

###### `Handle`

Handles a message the boot owns. Returns false for other codes.

```foundation
fn Handle<A StartupBootable<A>>(&self, &state A, code u64) bool
```

###### `Owns`

Tells whether the boot owns a message code, so the loop hands it to
Handle.

```foundation
fn Owns<A StartupBootable<A>>(self, code u64) bool
```

###### `Report`

Returns the start-up report as JSON.

```foundation
fn Report<A StartupBootable<A>>(self) String
```

###### `Request`

Handles a request: an activation, files to open, or a service call.

```foundation
fn Request<A StartupBootable<A>>(&self, &state A, request StartupRequest) void
```

###### `WaitFor`

Posts code once a milestone is reached, or at once when the app has
already reached it, has settled or failed. An app that has not
started yet starts for a service request first.

```foundation
fn WaitFor<A StartupBootable<A>>(&self, &state A, milestone StartupMilestone, code u64) void
```

#### `StartupContext`

/ Shared state for startup tasks and main-thread callbacks.

```foundation
struct StartupContext
```

##### Methods

###### `App`

```foundation
fn App(self) Application
```

###### `Cancelled`

Tells whether start-up was cancelled.

```foundation
fn Cancelled(self) bool
```

###### `Disable`

Drops a feature: tasks that provide it are skipped.

```foundation
fn Disable(self, feature String) void
```

###### `Get`

```foundation
fn Get(self, key String) Option<Variant>
```

###### `Hold`

Keeps the running main task open after it returns, until every hold
is released or one fails. Only valid inside a main task.

```foundation
fn Hold(self) StartupHold
```

###### `Put`

```foundation
fn Put(self, key String, value Variant) void
```

###### `Request`

```foundation
fn Request(self) StartupRequest
```

###### `SetWindow`

```foundation
fn SetWindow(self, window Option<Window>) void
```

###### `Window`

```foundation
fn Window(self) Option<Window>
```

#### `StartupError`

Carries why a task did not finish.

```foundation
struct StartupError
```

Fields:

- `Message String`

  Describes the problem.
- `Cancelled bool`

  Tells whether start-up was cancelled rather than failed.

#### `StartupHold`

Keeps a main task open after it returns, until the work it started
calls Release or Fail.

```foundation
struct StartupHold
```

##### Methods

###### `Fail`

Ends the hold with an error; the task fails once every hold ended.

```foundation
fn Fail(self, error StartupError) void
```

###### `Release`

Ends the hold; the task finishes once every hold ended.

```foundation
fn Release(self) void
```

#### `StartupMilestoneAt`

Holds a milestone and when it was reached.

```foundation
struct StartupMilestoneAt
```

Fields:

- `Milestone StartupMilestone`

  Names the milestone.
- `AtUs i64`

  Holds when it was reached, from the start of the process.

#### `StartupPlan`

Holds the start-up plan of an app: its tasks in declaration order.

```foundation
struct StartupPlan<A>
```

Fields:

- `Kind StartupPlanKind`

  Says how the plan was made.
- `Version String`

  Changes when the plan changes, so recorded durations start over.

##### Methods

###### `Add`

Adds a task.

```foundation
fn Add<A>(&self, $step StartupStep<A>) void
```

###### `At`

Returns the task at a position in declaration order.

```foundation
fn At<A>(self, index i32) StartupTask
```

###### `DependentsOf`

Returns the positions of the tasks that wait for a task.

```foundation
fn DependentsOf<A>(self, index i32) Vec<i32>
```

###### `IndexOf`

Returns the position of the first task with an id, or -1.

```foundation
fn IndexOf<A>(self, id String) i32
```

###### `Len`

Counts the tasks.

```foundation
fn Len<A>(self) i32
```

###### `Task`

Returns the task with an id.

```foundation
fn Task<A>(self, id String) Option<StartupTask>
```

###### `Validate`

Checks the plan: unique ids, known dependencies, no cycles, every
early milestone gated, and no early milestone waiting on deferred
work. Service requests do not require milestones.

```foundation
fn Validate<A>(self, requireMilestones bool) Result<void, String>
```

#### `StartupPolicy`

Says which start-up policies are on.

```foundation
struct StartupPolicy
```

Fields:

- `Compute bool`

  Reuses results other apps computed through sinty-compute.
- `Scheduler bool`

  Runs deferred work at background priority.
- `Memory bool`

  Returns start-up memory to the system once start-up settles.

#### `StartupProfile`

Holds how long the tasks of an app took on earlier start-ups, per
request condition, so the runner can schedule the longest path first.
A profile resets when the plan or the app binary changes.

```foundation
struct StartupProfile
```

##### Methods

###### `Trusted`

Tells whether enough start-ups were recorded to trust the times.

```foundation
fn Trusted(self) bool
```

#### `StartupRequest`

Holds one request to start or wake the app.

```foundation
struct StartupRequest
```

Fields:

- `Kind StartupRequestKind`

  Says what started the app.
- `Hint String`

  Carries a hint from the caller, such as a page to show.

##### Methods

###### `Clone`

Returns a copy of the request.

```foundation
fn Clone(self) StartupRequest
```

###### `Files`

Returns the URIs of the files to open.

```foundation
fn Files(self) List
```

#### `StartupResult`

Holds what a worker task returned, which may be nothing, while the main
thread applies it.

```foundation
struct StartupResult
```

##### Methods

###### `Value`

```foundation
fn Value(self) Option<Variant>
```

#### `StartupRunner`

Runs a start-up plan: main tasks on the main thread in order of the
milestones they gate and the longest path after them, worker tasks on
up to MaxWorkers threads. The application loop starts it with Start and
hands it every message whose code it owns through Handle.

```foundation
struct StartupRunner<A>
```

Fields:

- `Plan StartupPlan<A>`

  Holds the plan being run.
- `Context StartupContext`

  Holds what the tasks share.
- `Running bool`

  Tells whether tasks still run.
- `Failed bool`

  Tells whether an essential task failed.
- `MaxWorkers i32`

  Holds how many worker tasks may run at once.
- `StartedUs i64`

  Holds when the plan started, from the start of the process, or -1.
- `Policies StartupPolicy`

  Holds the start-up policies in force.

##### Methods

###### `Cancel`

Cancels start-up: tasks not started are cancelled, running workers
see their token cancelled.

```foundation
fn Cancel<A>(&self) void
```

###### `Code`

```foundation
fn Code<A>(self) u64
```

###### `DisabledFeatures`

Returns the features dropped so far.

```foundation
fn DisabledFeatures<A>(self) List
```

###### `Handle`

Handles a message the runner owns. Returns false for other codes.

```foundation
fn Handle<A>(&self, &state A, code u64) bool
```

###### `HasReached`

Tells whether a milestone was reached.

```foundation
fn HasReached<A>(self, milestone StartupMilestone) bool
```

###### `LongestSliceUs`

Returns the longest time a main slice took, in microseconds.

```foundation
fn LongestSliceUs<A>(self) i64
```

###### `Owns`

Tells whether a message belongs to the runner.

```foundation
fn Owns<A>(self, code u64) bool
```

###### `Predict`

Tells the runner how long a task took on earlier start-ups, so the
longest path is scheduled first.

```foundation
fn Predict<A>(&self, id String, durationUs i64) void
```

###### `ReachedAt`

Returns when a milestone was reached, or -1.

```foundation
fn ReachedAt<A>(self, milestone StartupMilestone) i64
```

###### `Start`

Checks the plan and starts it. Service requests do not need
milestones.

```foundation
fn Start<A>(&self, &state A) Result<void, String>
```

###### `TakeEvents`

Takes the events since the last call.

```foundation
fn TakeEvents<A>(&self) Vec<StartupEvent>
```

#### `StartupStep`

Holds a task together with the work it does, ready for Plan.Add.

```foundation
struct StartupStep<A>
```

##### Methods

###### `Budget`

Sets how long a main slice may take, in milliseconds.

```foundation
fn Budget<A>(&self, milliseconds u32) void
```

###### `Cache`

Sets the key a cached result is stored under.

```foundation
fn Cache<A>(&self, key String) void
```

###### `DependsOn`

Makes the task wait for another one.

```foundation
fn DependsOn<A>(&self, other String) void
```

###### `HeavyIo`

Marks the task as one that mostly waits on storage.

```foundation
fn HeavyIo<A>(&self) void
```

###### `Memory`

Sets the memory the task expects to use, in bytes.

```foundation
fn Memory<A>(&self, size u64) void
```

###### `Reaches`

Makes a milestone wait for the task.

```foundation
fn Reaches<A>(&self, milestone StartupMilestone) void
```

###### `Recoverable`

Lets start-up go on without the task, dropping a feature when it
fails. An empty feature drops nothing.

```foundation
fn Recoverable<A>(&self, feature String) void
```

###### `Uncancellable`

Keeps the task running when start-up is cancelled.

```foundation
fn Uncancellable<A>(&self) void
```

#### `StartupTask`

Describes one start-up task: what it waits for, which milestones it
gates, and how it may fail. Build it with MainTask, StepsTask,
WorkerTask or CachedTask and add it to a plan.

```foundation
struct StartupTask
```

Implements: `Cloner<StartupTask>`.

Fields:

- `Id String`

  Names the task inside its plan.
- `Category StartupCategory`

  Says what part of start-up the task belongs to.
- `Placement StartupPlacement`

  Says where the task runs.
- `Failure StartupFailure`

  Says what a failure does to start-up.
- `Cancellable bool`

  Tells whether cancelling start-up cancels the task.
- `BudgetMs u32`

  Holds the time a main slice may take, in milliseconds; 0 is none.
- `CacheKey String`

  Holds the key a cached task stores its result under.
- `IoHeavy bool`

  Tells whether the task mostly waits on storage.
- `MemoryHint u64`

  Holds the memory the task expects to use, in bytes.
- `Feature String`

  Names the feature that goes away when the task fails or is skipped.
- `State StartupTaskState`

  Says where the task stands.
- `StartedUs i64`

  Holds when the task started, from the start of the process, or -1.
- `FinishedUs i64`

  Holds when the task finished, from the start of the process, or -1.
- `OverrunUs i64`

  Holds how far the task went past its budget.
- `Error String`

  Holds the message of the error the task failed with.
- `HasError bool`

  Tells whether the task failed.
- `Cached bool`

  Tells whether a cached task reused a result another app computed.
- `Lingering bool`

  Tells whether the task kept running after start-up was cancelled.

##### Methods

###### `Clone`

Returns a copy of the task.

```foundation
fn Clone(self) StartupTask
```

###### `Dependencies`

Returns the ids of the tasks this one waits for.

```foundation
fn Dependencies(self) List
```

###### `DurationUs`

Returns how long the task ran, in microseconds.

```foundation
fn DurationUs(self) i64
```

###### `Finished`

Tells whether the task will not run any more.

```foundation
fn Finished(self) bool
```

###### `HasMilestones`

Tells whether the task gates any milestone.

```foundation
fn HasMilestones(self) bool
```

###### `ReachesMilestone`

Tells whether the task gates a milestone.

```foundation
fn ReachesMilestone(self, milestone StartupMilestone) bool
```

#### `StatusPage`

Holds a status page: an icon, a title, a description and a child area.

```foundation
struct StatusPage
```

Fields:

- `Root Box`

  Holds the page.

##### Methods

###### `Add`

Adds a widget below the description.

```foundation
fn Add(self, widget Widget) void
```

###### `Compact`

Returns whether the page uses the compact variant.

```foundation
fn Compact(self) bool
```

###### `Description`

Returns the description.

```foundation
fn Description(self) String
```

###### `GetChild`

The widget below the description.

```foundation
fn GetChild(self) Option<WidgetRef>
```

###### `SetChild`

Places the widget shown below the description, replacing any other.

```foundation
fn SetChild(self, child Option<WidgetRef>) void
```

###### `SetCompact`

Makes the page fit a small panel: a smaller icon, a heading-sized
title and tighter spacing.

```foundation
fn SetCompact(self, compact bool) void
```

###### `SetDescription`

Sets the description; an empty description hides it.

```foundation
fn SetDescription(self, description String) void
```

###### `SetIconName`

Shows an icon at the top, in its full-color version when the theme
has one; an empty name hides it.

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetTitle`

Sets the title; an empty title hides it.

```foundation
fn SetTitle(self, title String) void
```

###### `Title`

Returns the title.

```foundation
fn Title(self) String
```

#### `StepIsland`

Holds the floating bar of a multi-step flow: Back, a row of step dots
with the current step's title, and Next.

```foundation
struct StepIsland
```

Fields:

- `Root Box`

  Holds the bar.

##### Methods

###### `BackVisible`

Tells whether Back is shown.

```foundation
fn BackVisible(self) bool
```

###### `NextEnabled`

Tells whether Next can be pressed.

```foundation
fn NextEnabled(self) bool
```

###### `NextLabel`

Returns the label of Next.

```foundation
fn NextLabel(self) String
```

###### `OnBackClicked`

Calls a handler when Back is pressed.

```foundation
fn OnBackClicked(self, $handler fn() void) void
```

###### `OnNextClicked`

Calls a handler when Next is pressed.

```foundation
fn OnNextClicked(self, $handler fn() void) void
```

###### `SetBackVisible`

Shows or hides Back.

```foundation
fn SetBackVisible(self, shown bool) void
```

###### `SetNextEnabled`

Enables or disables Next.

```foundation
fn SetNextEnabled(self, enabled bool) void
```

###### `SetNextLabel`

Changes the label of Next, such as Finish on the last step.

```foundation
fn SetNextLabel(self, label String) void
```

###### `SetStep`

Moves to a step, sliding the dots and changing the title.

```foundation
fn SetStep(self, step i32) void
```

###### `Step`

Returns the current step.

```foundation
fn Step(self) i32
```

#### `StyleChooser`

Holds a menu button that picks a paragraph style.

```foundation
struct StyleChooser
```

Fields:

- `Box Box`

  Holds the chooser.

##### Methods

###### `OnStyleSelected`

Calls a handler with the identifier and name of a style picked.

```foundation
fn OnStyleSelected(self, $handler fn(String, String) void) void
```

###### `SetCurrentStyle`

Shows the name of the style with an identifier.

```foundation
fn SetCurrentStyle(self, id String) void
```

#### `SwipeAction`

/ An action shown by a swipeable row and its context menu.

```foundation
struct SwipeAction
```

##### Methods

###### `Activate`

```foundation
fn Activate(self) void
```

###### `IconName`

```foundation
fn IconName(self) String
```

###### `Label`

```foundation
fn Label(self) String
```

###### `OnActivated`

```foundation
fn OnActivated(self, $handler fn() void) void
```

###### `Style`

```foundation
fn Style(self) SwipeStyle
```

#### `SwipeNavigation`

Wraps content so a two finger horizontal swipe goes back or forward,
with an arrow that grows from the edge as the swipe goes on.

```foundation
struct SwipeNavigation
```

Fields:

- `Root Box`

  Holds the wrapper.

##### Methods

###### `OnBack`

Runs a handler when a swipe goes back.

```foundation
fn OnBack(self, $handler fn() void) void
```

###### `OnForward`

Runs a handler when a swipe goes forward.

```foundation
fn OnForward(self, $handler fn() void) void
```

###### `SetCanGoBack`

Lets the swipe go back.

```foundation
fn SetCanGoBack(self, can bool) void
```

###### `SetCanGoForward`

Lets the swipe go forward.

```foundation
fn SetCanGoForward(self, can bool) void
```

#### `SwitchMotion`

```foundation
struct SwitchMotion
```

Fields:

- `Target Switch`

  Holds the switch.

##### Methods

###### `Lens`

Returns how much the lens is shown, from 0 to 1.

```foundation
fn Lens(self) f64
```

###### `Position`

Returns where the knob is, 0 off and 1 on.

```foundation
fn Position(self) f64
```

###### `Press`

Swells or settles the knob as a press starts or ends.

```foundation
fn Press(self, pressed bool) void
```

#### `SwitchRow`

Holds a row with a switch; clicking anywhere on the row toggles it.

```foundation
struct SwitchRow
```

Fields:

- `Action ActionRow`

  Holds the row.
- `Switch Switch`

  Holds the switch, for binding it to a setting.

##### Methods

###### `Active`

Tells whether the switch is on.

```foundation
fn Active(self) bool
```

###### `AsWidget`

```foundation
fn AsWidget(self) WidgetRef
```

###### `GetActive`

```foundation
fn GetActive(self) bool
```

###### `OnActiveChanged`

```foundation
fn OnActiveChanged(self, $handler fn() void) void
```

###### `SetActive`

Turns the switch on or off.

```foundation
fn SetActive(self, active bool) void
```

#### `Switcher`

Holds a row of options with a springing pill under the current one;
it can follow the pages of a stack.

```foundation
struct Switcher
```

Fields:

- `Root WidgetRef`

  Holds the widget to place.

##### Methods

###### `Active`

Returns the current option, or an empty text.

```foundation
fn Active(self) String
```

###### `AddOption`

Adds an option.

```foundation
fn AddOption(self, name String, label String) void
```

###### `Clone`

/ Another handle on the same switcher.

```foundation
fn Clone(self) Switcher
```

###### `IsOptionVisible`

Tells whether an option exists and shows.

```foundation
fn IsOptionVisible(self, name String) bool
```

###### `OnSelected`

Runs a handler with the name of an option the user picks when no
stack drives the switcher.

```foundation
fn OnSelected(self, $handler fn(String) void) void
```

###### `RemoveOption`

Removes an option.

```foundation
fn RemoveOption(self, name String) void
```

###### `SetActive`

Makes an option current.

```foundation
fn SetActive(self, name String) void
```

###### `SetOptionLabel`

Changes the label of an option.

```foundation
fn SetOptionLabel(self, name String, label String) void
```

###### `SetOptionVisible`

Shows or hides an option; hiding the current one moves to the
next visible option.

```foundation
fn SetOptionVisible(self, name String, visible bool) void
```

###### `SetStack`

Follows the pages of a stack: one option per page, named and
titled after it.

```foundation
fn SetStack(self, stack Stack) void
```

#### `TabBar`

Holds a row of tabs that mirrors the pages of a notebook.

```foundation
struct TabBar
```

Fields:

- `Box Box`

  Holds the bar.

#### `TabButton`

Holds a tab inside a tab bar: an ellipsized label and a close button.

```foundation
struct TabButton
```

Fields:

- `Box Box`

  Holds the tab.

##### Methods

###### `OnClicked`

Runs a handler when the tab is picked.

```foundation
fn OnClicked(self, $handler fn() void) void
```

###### `OnCloseClicked`

Runs a handler when the close button is pressed.

```foundation
fn OnCloseClicked(self, $handler fn() void) void
```

###### `Page`

Returns the page the tab stands for.

```foundation
fn Page(self) WidgetRef
```

###### `SetActive`

Marks the tab as the active one.

```foundation
fn SetActive(self, active bool) void
```

###### `SetLabel`

Changes the label.

```foundation
fn SetLabel(self, text String) void
```

###### `SetSingleMode`

Hides the close button and drops the active look for a lone tab.

```foundation
fn SetSingleMode(self, single bool) void
```

#### `TabContainer`

Holds pages under a tab bar that appears once two or more pages exist.

```foundation
struct TabContainer
```

Fields:

- `Box Box`

  Holds the container.
- `TabScroll ScrolledWindow`

  Holds the scroller around the tab bar.
- `TabBar TabBar`

  Holds the tab bar.
- `Notebook Notebook`

  Holds the notebook with its own tabs hidden.

##### Methods

###### `AddTab`

Adds a page with a title.

```foundation
fn AddTab(self, content Widget, title String) void
```

###### `CurrentPage`

Returns the page shown.

```foundation
fn CurrentPage(self) Option<WidgetRef>
```

###### `OnPageAdded`

Runs a handler when a page is added.

```foundation
fn OnPageAdded(self, $handler fn(WidgetRef, u32) void) void
```

###### `OnPageRemoved`

Runs a handler when a page is removed.

```foundation
fn OnPageRemoved(self, $handler fn(WidgetRef, u32) void) void
```

###### `OnSwitchPage`

Runs a handler after the shown page changes.

```foundation
fn OnSwitchPage(self, $handler fn(WidgetRef, u32) void) void
```

###### `PageCount`

Returns the number of pages.

```foundation
fn PageCount(self) i32
```

###### `RemoveTab`

Removes the page holding a widget.

```foundation
fn RemoveTab(self, content Widget) void
```

###### `SetTabTitle`

Changes the title of the page holding a widget.

```foundation
fn SetTabTitle(self, content Widget, title String) void
```

#### `TerminalTheme`

Describes the colours of a terminal: background, text and the sixteen
palette entries, each as a #rrggbb string.

```foundation
struct TerminalTheme
```

Fields:

- `Id String`

  Identifies the theme in settings, such as "nord".
- `Name String`

  Names the theme for people.
- `Background String`

  Holds the background colour.
- `Foreground String`

  Holds the text colour.
- `Palette List`

  Holds the sixteen palette colours in order.

##### Methods

###### `PaletteValue`

Returns a palette entry as a 0xRRGGBB number.

```foundation
fn PaletteValue(self, index i32) u32
```

#### `TextSelected`

/ The selection of a text: its two ends in order and whether anything is selected.

```foundation
struct TextSelected
```

Fields:

- `Start TextIter`
- `End TextIter`
- `Any bool`

#### `ThemeModeWatch`

/ Disconnects its handler when dropped.

```foundation
struct ThemeModeWatch
```

#### `ThemePreview`

Holds a small drawing of the desktop in a light or dark shell with a
light or dark app window, tinted with an accent colour.

```foundation
struct ThemePreview
```

Fields:

- `Widget WidgetRef`

  Holds the drawing area.

##### Methods

###### `AppDark`

Tells whether the app window is drawn dark.

```foundation
fn AppDark(self) bool
```

###### `SetAccentHex`

Changes the accent colour, such as "#3584e4"; an invalid colour is
ignored.

```foundation
fn SetAccentHex(self, hex String) void
```

###### `SetAppDark`

Draws the app window dark or light.

```foundation
fn SetAppDark(self, dark bool) void
```

###### `SetShellDark`

Draws the shell dark or light.

```foundation
fn SetShellDark(self, dark bool) void
```

###### `ShellDark`

Tells whether the shell is drawn dark.

```foundation
fn ShellDark(self) bool
```

#### `ThemeWatch`

/ Watches the display theme and posts application messages when the look changes.

```foundation
struct ThemeWatch
```

##### Methods

###### `Accent`

```foundation
fn Accent(self) String
```

###### `AppDark`

```foundation
fn AppDark(self) bool
```

###### `FollowScheme`

```foundation
fn FollowScheme(self) void
```

###### `FollowShellTone`

```foundation
fn FollowShellTone(self) void
```

###### `ForceAccent`

```foundation
fn ForceAccent(self, hex String) void
```

###### `ForceScheme`

```foundation
fn ForceScheme(self, dark bool) void
```

###### `NotifyChanges`

```foundation
fn NotifyChanges(self, code u64) void
```

#### `TileCache`

```foundation
struct TileCache
```

##### Methods

###### `Invalidate`

```foundation
fn Invalidate(self) void
```

###### `InvalidateArea`

```foundation
fn InvalidateArea(self, x f64, y f64, width f64, height f64) void
```

###### `MaxTiles`

```foundation
fn MaxTiles(self) i32
```

###### `RenderedLastFrame`

```foundation
fn RenderedLastFrame(self) i32
```

###### `ReusedLastFrame`

```foundation
fn ReusedLastFrame(self) i32
```

###### `SetMaxTiles`

```foundation
fn SetMaxTiles(self, count i32) void
```

###### `Snapshot`

/ Draws the visible rectangle, rendering a tile only when it is missing.

```foundation
fn Snapshot(self, snapshot Snapshot, widget Widget, viewport Bounds, contentX f64, contentY f64, draw fn(Canvas, f64, f64, f64, f64) void) void
```

###### `TileSize`

```foundation
fn TileSize(self) i32
```

#### `TileRect`

/ The area of a tile as fractions of the whole layout.

```foundation
struct TileRect
```

Fields:

- `X f64`
- `Y f64`
- `Width f64`
- `Height f64`

#### `TileTree`

Splits an area among tiles, as a binary tree of side by side and
stacked splits. A tree is a value: changing it returns nothing and
edits it in place.

```foundation
struct TileTree
```

##### Methods

###### `Add`

Adds a tile after the last one, alternating side by side and
stacked splits.

```foundation
fn Add(&self, id String) void
```

###### `Clone`

/ The same tree, to change it apart.

```foundation
fn Clone(self) TileTree
```

###### `Contains`

Tells whether a tile is in the tree.

```foundation
fn Contains(self, id String) bool
```

###### `Count`

Counts the tiles of the subtree that starts at a node.

```foundation
fn Count(self, node i32) i32
```

###### `Find`

Finds the node of a tile, or -1.

```foundation
fn Find(self, id String) i32
```

###### `First`

Returns the first child of a split node.

```foundation
fn First(self, node i32) i32
```

###### `Geometry`

/ The area of a tile, none when it is not in the tree.

```foundation
fn Geometry(self, id String) Option<TileRect>
```

###### `Horizontal`

Tells whether a split node is side by side.

```foundation
fn Horizontal(self, node i32) bool
```

###### `IsEmpty`

Tells whether the tree has no tile.

```foundation
fn IsEmpty(self) bool
```

###### `IsTile`

Tells whether a node is a tile.

```foundation
fn IsTile(self, node i32) bool
```

###### `Len`

Counts the tiles.

```foundation
fn Len(self) i32
```

###### `Move`

Moves a tile beside another one.

```foundation
fn Move(&self, id String, target String, zone TileZone) bool
```

###### `Neighbor`

/ The nearest tile in a direction, or an empty text.

```foundation
fn Neighbor(self, id String, direction TileDirection) String
```

###### `Nodes`

Returns the node list, for saving the tree.

```foundation
fn Nodes(self) List
```

###### `Ratio`

Returns the share of the first child of a split node.

```foundation
fn Ratio(self, node i32) f64
```

###### `Remove`

Takes a tile out; its sibling takes the place of their split.

```foundation
fn Remove(&self, id String) bool
```

###### `Second`

Returns the second child of a split node.

```foundation
fn Second(self, node i32) i32
```

###### `SetRatio`

Changes the share of the first child of a split node.

```foundation
fn SetRatio(&self, node i32, ratio f64) void
```

###### `Span`

Counts the nodes of the subtree that starts at a node.

```foundation
fn Span(self, node i32) i32
```

###### `Split`

Puts a tile beside another one; without that one, the whole tree
is split. Returns false for the centre or a tile already present.

```foundation
fn Split(&self, target String, id String, zone TileZone) bool
```

###### `Swap`

Swaps the places of two tiles.

```foundation
fn Swap(&self, first String, second String) bool
```

###### `Tile`

Returns the id of a tile node.

```foundation
fn Tile(self, node i32) String
```

###### `Tiles`

Lists the tile ids in order.

```foundation
fn Tiles(self) List
```

#### `TimePicker`

A compact HH:MM time picker: two zero-padded fields with stacked
steppers, separated by a colon. Hours wrap 0-23 and minutes 0-59.

```foundation
struct TimePicker
```

Fields:

- `Root Box`

  Holds the picker.

##### Methods

###### `AsWidget`

Returns the underlying widget reference.

```foundation
fn AsWidget(self) WidgetRef
```

###### `Hour`

Returns the hour.

```foundation
fn Hour(self) i32
```

###### `Minute`

Returns the minute.

```foundation
fn Minute(self) i32
```

###### `OnChanged`

Adds a handler run when the user changes the hour or minute.

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `SetHour`

Sets the hour.

```foundation
fn SetHour(self, hour i32) void
```

###### `SetMinute`

Sets the minute.

```foundation
fn SetMinute(self, minute i32) void
```

###### `SetTime`

Sets the time from "HH:MM"; other text is ignored.

```foundation
fn SetTime(self, value String) void
```

###### `Time`

Returns the time as a zero-padded "HH:MM".

```foundation
fn Time(self) String
```

#### `Toast`

Says one thing that just happened, with an optional action.

```foundation
struct Toast
```

Implements: `Cloner<Toast>`.

Fields:

- `Title String`

  The message.
- `Action String`

  The label of the action button, or empty for none.
- `ActionCode u64`

  The code posted when the action is pressed.
- `Seconds u32`

  How many seconds the toast stays up.

##### Methods

###### `Clone`

Returns an independent copy.

```foundation
fn Clone(self) Toast
```

#### `ToastBar`

Shows toasts one at a time at the bottom of a window.

Put Root over the content with an overlay. The application passes the
bar every message whose code is between the base code and the base code
plus ToastCodeCount.

```foundation
struct ToastBar
```

Fields:

- `Root Box`

  The bar to place over the content.

##### Methods

###### `Dismiss`

Hides the toast on screen and shows the next one.

```foundation
fn Dismiss(&self) void
```

###### `Handle`

Handles a message for the bar; reports whether it belonged here.

```foundation
fn Handle(&self, code u64) bool
```

###### `Show`

Shows a toast, after the ones already waiting.

```foundation
fn Show(&self, $toast Toast) void
```

#### `ToastHost`

Shows toasts over a widget, one at a time, with a fade and slide.
Toasts added while one shows wait in a queue. Screen readers announce
each toast when it appears.

```foundation
struct ToastHost
```

Fields:

- `Slot WidgetRef`

  / Holds the slot to lay over the content, such as in an overlay.

##### Methods

###### `Add`

/ Shows a toast, or queues it while another one shows.

```foundation
fn Add(self, toast Toast) void
```

###### `Dismiss`

/ Removes the toast on screen and shows the next one.

```foundation
fn Dismiss(self) void
```

#### `ToastOverlay`

Holds a widget with a toast host over it, for toasts over one area
such as a pane of a split view.

```foundation
struct ToastOverlay
```

Fields:

- `Root Overlay`

  Holds the overlay.

##### Methods

###### `AddToast`

Shows a toast, or queues it while another one shows.

```foundation
fn AddToast(self, toast Toast) void
```

###### `DismissToast`

/ Removes the toast on screen and shows the next one.

```foundation
fn DismissToast(self) void
```

###### `SetChild`

Places the widget the toasts show over.

```foundation
fn SetChild(self, child Option<WidgetRef>) void
```

#### `ToggleAction`

/ Holds an action with an on or off state, such as fullscreen.

```foundation
struct ToggleAction
```

Fields:

- `Native SimpleAction`

##### Methods

###### `SetState`

```foundation
fn SetState(self, active bool) void
```

#### `ToolBar`

Holds the toolbar of a window: a leading area, a centred title and a
trailing area with the window controls.

```foundation
struct ToolBar
```

Fields:

- `Box Box`

  Holds the bar.
- `TitleLabel Label`

  Holds the title.
- `StartBox Box`

  Holds the leading area.
- `EndBox Box`

  Holds the trailing area.
- `MinimizeButton Button`

  Holds the minimize button, hidden by default.
- `MaximizeButton Button`

  Holds the maximize button, hidden by default.
- `CloseButton Button`

  Holds the close button.

##### Methods

###### `EnableWindowControls`

Shows the minimize and maximize controls that the button layout
preference asks for, and follows its changes.

```foundation
fn EnableWindowControls(self) void
```

###### `Height`

Returns the height of the bar.

```foundation
fn Height(self) i32
```

###### `IsStatic`

Tells whether the bar sits in the layout or floats over content.

```foundation
fn IsStatic(self) bool
```

###### `OnIsStaticChanged`

Runs a handler when the bar moves in or out of the layout.

```foundation
fn OnIsStaticChanged(self, $handler fn() void) void
```

###### `PackEnd`

Adds a widget to the trailing area, before the window controls.

```foundation
fn PackEnd(self, widget Widget) void
```

###### `PackStart`

Adds a widget to the leading area.

```foundation
fn PackStart(self, widget Widget) void
```

###### `SetIsStatic`

Puts the bar in the layout, or floats it over the content.

```foundation
fn SetIsStatic(self, value bool) void
```

###### `SetSsdMode`

Turns the bar into the strip under server-side decorations.

```foundation
fn SetSsdMode(self, enabled bool) void
```

###### `SetTitle`

Shows a title in the centre.

```foundation
fn SetTitle(self, title String) void
```

###### `SetTitleWidget`

Puts a widget in place of the title, or the title back when none.

```foundation
fn SetTitleWidget(self, widget Option<WidgetRef>) void
```

#### `ToolPalette`

Holds a floating palette of tools in a grid of one or more columns,
with an optional footer under a separator.

```foundation
struct ToolPalette
```

Fields:

- `Box Box`

  Holds the palette.

##### Methods

###### `AddSeparator`

Adds a line between groups of tools.

```foundation
fn AddSeparator(self) void
```

###### `AddTool`

Adds a tool button the caller manages.

```foundation
fn AddTool(self, iconName String, tooltip String) ToggleButton
```

###### `AddToolId`

Adds a tool that stays selected until another one is picked.

```foundation
fn AddToolId(self, id String, iconName String, label String) ToggleButton
```

###### `AppendFooter`

Adds a widget under the tools.

```foundation
fn AppendFooter(self, widget Widget) void
```

###### `Inset`

Keeps the palette clear of an edge of the given size.

```foundation
fn Inset(self, edge i32) void
```

###### `OnToolSelected`

Runs a handler when a tool added by id is picked.

```foundation
fn OnToolSelected(self, $handler fn(String) void) void
```

###### `RowsFor`

Returns how many rows the tools need in a number of columns.

```foundation
fn RowsFor(self, columns i32) i32
```

###### `SetActive`

Selects a tool without telling the handlers.

```foundation
fn SetActive(self, id String) void
```

###### `SetColumns`

Lays the tools out in a number of columns.

```foundation
fn SetColumns(self, columns i32) void
```

###### `SetTooltip`

Changes the tooltip and the spoken label of a tool.

```foundation
fn SetTooltip(self, id String, tooltip String, label String) void
```

#### `TvTextKeys`

/ Connects the remote control to the screen keyboard for one window.

```foundation
struct TvTextKeys
```

##### Methods

###### `Dispose`

```foundation
fn Dispose(self) void
```

###### `Key`

```foundation
fn Key(self, window Window, keyval u32) bool
```

###### `Release`

```foundation
fn Release(self) void
```

#### `Variant`

/ A serialized D-Bus or settings value.

```foundation
struct Variant
```

##### Methods

###### `At`

```foundation
fn At(self, index i32) Variant
```

###### `Bool`

```foundation
fn Bool(self) bool
```

###### `Byte`

```foundation
fn Byte(self) u8
```

###### `ByteText`

```foundation
fn ByteText(self) String
```

###### `Copy`

```foundation
fn Copy(self) Variant
```

###### `DataAsBytes`

/ g_variant_get_data_as_bytes: the serialized form, the raw elements of an array of fixed-size items.

```foundation
fn DataAsBytes(self) own Bytes
```

###### `Double`

```foundation
fn Double(self) f64
```

###### `Equal`

```foundation
fn Equal(self, other Variant) bool
```

###### `Handle`

```foundation
fn Handle(self) i32
```

###### `Int16`

```foundation
fn Int16(self) i16
```

###### `Int32`

```foundation
fn Int32(self) i32
```

###### `Int64`

```foundation
fn Int64(self) i64
```

###### `Is`

```foundation
fn Is(self, kind String) bool
```

###### `Len`

```foundation
fn Len(self) i32
```

###### `Lookup`

Looks up an entry of an "a{sv}" dictionary and unboxes it.

```foundation
fn Lookup(self, key String) Option<Variant>
```

###### `LookupBool`

Returns the boolean of a dictionary entry, or a fallback.

```foundation
fn LookupBool(self, key String, fallback bool) bool
```

###### `LookupText`

Returns the text of a dictionary entry, or a fallback.

```foundation
fn LookupText(self, key String, fallback String) String
```

###### `Print`

```foundation
fn Print(self) String
```

###### `PrintPlain`

```foundation
fn PrintPlain(self) String
```

###### `Strings`

Returns the strings of an "as" value.

```foundation
fn Strings(self) List
```

###### `Text`

```foundation
fn Text(self) String
```

###### `TypeString`

```foundation
fn TypeString(self) String
```

###### `Uint16`

```foundation
fn Uint16(self) u16
```

###### `Uint32`

```foundation
fn Uint32(self) u32
```

###### `Uint64`

```foundation
fn Uint64(self) u64
```

###### `Unboxed`

```foundation
fn Unboxed(self) Variant
```

#### `VariantBuilder`

```foundation
struct VariantBuilder
```

##### Methods

###### `Add`

```foundation
fn Add(&self, value Variant) void
```

###### `AddEntry`

```foundation
fn AddEntry(&self, key String, value Variant) void
```

###### `AddPlainEntry`

/ Adds an entry whose value is not boxed, for dictionaries of one value type.

```foundation
fn AddPlainEntry(&self, key String, value Variant) void
```

###### `End`

```foundation
fn End(&self) Variant
```

#### `VelocityTracker`

Estimates a velocity from recent samples of a value, such as a finger
position, with a least-squares fit over the last 100 ms.

```foundation
struct VelocityTracker
```

##### Methods

###### `Add`

Adds a sample taken at a time in microseconds.

```foundation
fn Add(&self, time i64, value f64) void
```

###### `Reset`

Forgets every sample.

```foundation
fn Reset(&self) void
```

###### `Velocity`

Returns the estimated velocity in units per second.

```foundation
fn Velocity(self) f64
```

#### `ViewHeading`

The heading above the content of a window whose sidebar picks what
shows: a title and a line of detail. The title stays hidden while the
sidebar already shows it as the selected row.

```foundation
struct ViewHeading
```

Fields:

- `Root Box`
- `Title Label`
- `Subtitle Label`

##### Methods

###### `Show`

Shows a title; named tells that it is the selected row of the
sidebar, not something the sidebar does not say, as search results.

```foundation
fn Show(self, title String, named bool) void
```

#### `VpnConnection`

/ A single VPN connection exposed by a VpnProvider.

```foundation
struct VpnConnection
```

Fields:

- `IdValue String`
- `DisplayNameValue String`
- `StateValue VpnState`
- `IconNameValue String`
- `CanRemoveValue bool`
- `OnActivate fn($fn(bool, String) void) void`
- `OnDeactivate fn($fn(bool, String) void) void`
- `OnRemove fn($fn(bool, String) void) void`

##### Methods

###### `Activate`

```foundation
fn Activate(self, $done fn(bool, String) void) void
```

###### `CanRemove`

```foundation
fn CanRemove(self) bool
```

###### `Deactivate`

```foundation
fn Deactivate(self, $done fn(bool, String) void) void
```

###### `DisplayName`

```foundation
fn DisplayName(self) String
```

###### `IconName`

```foundation
fn IconName(self) String
```

###### `Id`

```foundation
fn Id(self) String
```

###### `Remove`

```foundation
fn Remove(self, $done fn(bool, String) void) void
```

###### `State`

```foundation
fn State(self) VpnState
```

#### `VpnProvider`

/ A source of VPN connections shown in the Network settings page.

```foundation
struct VpnProvider
```

Fields:

- `IdValue String`
- `DisplayNameValue String`

##### Methods

###### `Clone`

```foundation
fn Clone(self) VpnProvider
```

###### `Connections`

```foundation
fn Connections(self) Vec<VpnConnection>
```

###### `DisconnectActionResult`

```foundation
fn DisconnectActionResult(self, handlerId i32) void
```

###### `DisconnectChanged`

```foundation
fn DisconnectChanged(self, handlerId i32) void
```

###### `DisplayName`

```foundation
fn DisplayName(self) String
```

###### `EmitActionResult`

/ Reports how a connection action ended.

```foundation
fn EmitActionResult(self, success bool, message String) void
```

###### `EmitChanged`

/ Tells the settings that the connections or their state changed.

```foundation
fn EmitChanged(self) void
```

###### `Id`

```foundation
fn Id(self) String
```

###### `OnActionResult`

```foundation
fn OnActionResult(self, $handler fn(bool, String) void) i32
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn() void) i32
```

#### `VpnProviderRegistry`

/ Global registry of VPN providers.

```foundation
struct VpnProviderRegistry
```

##### Methods

###### `Add`

/ VpnProviderRegistry.add.

```foundation
fn Add(self, provider VpnProvider) void
```

###### `List`

/ VpnProviderRegistry.list.

```foundation
fn List(self) Vec<VpnProvider>
```

###### `OnAdded`

/ VpnProviderRegistry.added.

```foundation
fn OnAdded(self, $handler fn(String) void) i32
```

###### `OnRemoved`

/ VpnProviderRegistry.removed.

```foundation
fn OnRemoved(self, $handler fn(String) void) i32
```

###### `Remove`

/ VpnProviderRegistry.remove.

```foundation
fn Remove(self, providerId String) void
```

#### `Wake`

/ A signal that ends the waits of a worker from another thread; every clone is the same signal.

```foundation
struct Wake
```

##### Methods

###### `Clone`

/ Another handle on the same signal.

```foundation
fn Clone(self) Wake
```

###### `Raise`

/ Ends the running wait and every later one.

```foundation
fn Raise(self) void
```

###### `Raised`

/ Tells whether Raise was called.

```foundation
fn Raised(self) bool
```

#### `WallpaperBrowseReply`

```foundation
struct WallpaperBrowseReply
```

##### Methods

###### `Reject`

```foundation
fn Reject(self, message String) void
```

###### `Resolve`

```foundation
fn Resolve(self, $result WallpaperProviderResult) void
```

###### `Share`

/ Another handle to the same reply, for the code that answers later.

```foundation
fn Share(self) WallpaperBrowseReply
```

#### `WallpaperChoicesReply`

```foundation
struct WallpaperChoicesReply
```

##### Methods

###### `Reject`

```foundation
fn Reject(self, message String) void
```

###### `Resolve`

```foundation
fn Resolve(self, $choices Vec<WallpaperProviderChoice>) void
```

###### `SetDisplayName`

```foundation
fn SetDisplayName(self, name String) void
```

###### `Share`

/ Another handle to the same reply, for the code that answers later.

```foundation
fn Share(self) WallpaperChoicesReply
```

#### `WallpaperHelperProvider`

```foundation
struct WallpaperHelperProvider
```

Fields:

- `Helper String`

##### Methods

###### `Command`

```foundation
fn Command(self, argv List, cancel Option<Cancellation>, limitSeconds u32, forceRefresh bool, input Option<String>, $done fn(Result<String, String>) void) void
```

#### `WallpaperImportReply`

```foundation
struct WallpaperImportReply
```

##### Methods

###### `Reject`

```foundation
fn Reject(self, message String) void
```

###### `Resolve`

```foundation
fn Resolve(self, imported String) void
```

###### `Share`

/ Another handle to the same reply, for the code that answers later.

```foundation
fn Share(self) WallpaperImportReply
```

#### `WallpaperItem`

A single wallpaper offered by a WallpaperProvider, ready to display or
import.

```foundation
struct WallpaperItem
```

Implements: `Cloner<WallpaperItem>`.

Fields:

- `OwnerId String`

  Provider that owns the item.
- `ProviderId String`

  Network or source provider identifier.
- `Id String`

  Provider-scoped item identifier.
- `Name String`

  Display title of the wallpaper.
- `Author String`

  Author or copyright credit.
- `License String`

  License name or summary.
- `Preview String`

  Remote preview URL, when served over the network.
- `FullResUrl String`

  Full-resolution download URL, when available.
- `Attribution String`

  Pre-formatted attribution text.
- `PageUrl String`

  Detail page URL.
- `CreatorUrl String`

  Creator profile URL.
- `LicenseUrl String`

  License text URL.
- `Width i32`

  Pixel width, or zero when unknown.
- `Height i32`

  Pixel height, or zero when unknown.
- `Tags List`

  Normalized tags associated with the item.
- `ThumbnailPath String`

  Local filesystem thumbnail path for local/Bing providers.
- `LocalPath String`

  Local image path applied directly with LocalWallpaperApply.
- `Pinned bool`

  Whether the item is pinned in the provider archive.
- `Market String`

  Regional market code for Bing items.
- `ArchiveDate String`

  Archive date string for Bing items.
- `BingImageId String`

  Bing image identifier when present.

##### Methods

###### `Clone`

Returns a copy of this wallpaper item.

```foundation
fn Clone(self) WallpaperItem
```

###### `Key`

Canonical identity key: "<provider_id>:<id>".

```foundation
fn Key(self) String
```

#### `WallpaperOcsError`

Error returned when parsing untrusted wallpaper provider payloads.

```foundation
struct WallpaperOcsError
```

Fields:

- `Message String`

  Human-readable description of the parse or validation error.

#### `WallpaperProvider`

```foundation
struct WallpaperProvider
```

Implements: `Cloner<WallpaperProvider>`.

##### Methods

###### `Browse`

```foundation
fn Browse(self, choiceId String, query String, page i32, forceRefresh bool, cancel Option<Cancellation>, $done fn(Result<WallpaperProviderResult, String>) void) void
```

###### `Choices`

```foundation
fn Choices(self, categoryIndex String, cancel Option<Cancellation>, $done fn(Result<Vec<WallpaperProviderChoice>, String>) void) void
```

###### `Clone`

```foundation
fn Clone(self) WallpaperProvider
```

###### `DisplayName`

```foundation
fn DisplayName(self) String
```

###### `Id`

```foundation
fn Id(self) String
```

###### `ImportItem`

```foundation
fn ImportItem(self, item WallpaperItem, cancel Option<Cancellation>, $done fn(Result<String, String>) void) void
```

###### `RequiresCredentials`

```foundation
fn RequiresCredentials(self) bool
```

###### `SameAs`

```foundation
fn SameAs(self, other WallpaperProvider) bool
```

###### `SupportsSearch`

```foundation
fn SupportsSearch(self) bool
```

#### `WallpaperProviderChoice`

A single browsable category, market, or collection offered by a provider.

```foundation
struct WallpaperProviderChoice
```

Implements: `Cloner<WallpaperProviderChoice>`.

Fields:

- `Id String`

  Stable identifier for the choice.
- `Name String`

  Human-readable name shown in the UI.

##### Methods

###### `Clone`

Returns a copy of this choice.

```foundation
fn Clone(self) WallpaperProviderChoice
```

#### `WallpaperProviderRegistry`

```foundation
struct WallpaperProviderRegistry
```

##### Methods

###### `Add`

```foundation
fn Add(self, provider WallpaperProvider) void
```

###### `ConnectChanged`

```foundation
fn ConnectChanged(self, $handler fn() void) i32
```

###### `Count`

```foundation
fn Count(self) i32
```

###### `DisconnectChanged`

```foundation
fn DisconnectChanged(self, id i32) void
```

###### `List`

```foundation
fn List(self) Vec<WallpaperProvider>
```

###### `Lookup`

```foundation
fn Lookup(self, id String) Option<WallpaperProvider>
```

###### `OnChanged`

```foundation
fn OnChanged(self, $handler fn() void) void
```

###### `Remove`

```foundation
fn Remove(self, provider WallpaperProvider) void
```

#### `WallpaperProviderResult`

Result of one WallpaperProvider.Browse call.

```foundation
struct WallpaperProviderResult
```

Fields:

- `Items Vec<WallpaperItem>`

  Wallpapers returned for the requested page.
- `PageCount i32`

  Total number of pages available.
- `Stale bool`

  True when served from stale cached data.
- `Warning String`

  Optional non-fatal warning message.

#### `WatchFaceFrame`

/ The local time, geometry and current inputs for a Foundation watch face.

```foundation
struct WatchFaceFrame
```

Fields:

- `Width i32`
- `Height i32`
- `Year i32`
- `Month i32`
- `Day i32`
- `Hour i32`
- `Minute i32`
- `Seconds f64`
- `UnixTime i64`
- `Elapsed f64`
- `Battery f64`
- `Charging bool`
- `Notifications u32`
- `Wallpaper Option<Texture>`

##### Methods

###### `ColorValue`

```foundation
fn ColorValue(self, key String, fallback Color) Color
```

###### `Flag`

```foundation
fn Flag(self, key String, fallback bool) bool
```

###### `Value`

```foundation
fn Value(self, key String, fallback String) String
```

#### `WatchFaceOption`

A setting offered by one watch face.

```foundation
struct WatchFaceOption
```

Implements: `Cloner<WatchFaceOption>`.

Fields:

- `Key String`

  Persistent key.
- `Label String`

  Translated title.
- `Kind String`

  Either choice, color or toggle.
- `DefaultValue String`

  Default stored value.
- `Values List`

  Stored values in presentation order.
- `Labels List`

  Display labels in the same order.

##### Methods

###### `Clone`

Copies the option and its choices.

```foundation
fn Clone(self) WatchFaceOption
```

#### `WatchFaceProvider`

One registered watch face.

```foundation
struct WatchFaceProvider
```

Implements: `Cloner<WatchFaceProvider>`.

Fields:

- `Id String`

  Stable watch face id.
- `Name String`

  Localized display name.
- `Options Vec<WatchFaceOption>`

  User-configurable settings.
- `External bool`

  True when the provider came from a watch face manifest.

##### Methods

###### `Clone`

Copies the face description.

```foundation
fn Clone(self) WatchFaceProvider
```

#### `WebCalendarProvider`

/ Singularity.Calendar.WebCalendarProvider.

```foundation
struct WebCalendarProvider
```

##### Methods

###### `Color`

```foundation
fn Color(self) String
```

###### `Id`

```foundation
fn Id(self) String
```

###### `LastError`

/ WebCalendarProvider.last_error.

```foundation
fn LastError(self) String
```

###### `Name`

```foundation
fn Name(self) String
```

###### `Provider`

```foundation
fn Provider(self) CalendarProvider
```

###### `Refresh`

/ WebCalendarProvider.refresh.

```foundation
fn Refresh(self) void
```

###### `RefreshThen`

/ Refresh that calls done once the download ended, at once when one is already running.

```foundation
fn RefreshThen(self, $done fn() void) void
```

###### `RememberVisibility`

/ WebCalendarProvider.remember_visibility.

```foundation
fn RememberVisibility(self) void
```

###### `SetColor`

/ WebCalendarProvider.set_color.

```foundation
fn SetColor(self, value String) void
```

###### `SetName`

/ WebCalendarProvider.set_name.

```foundation
fn SetName(self, value String) void
```

###### `Share`

```foundation
fn Share(self) WebCalendarProvider
```

###### `Unsubscribe`

/ WebCalendarProvider.unsubscribe.

```foundation
fn Unsubscribe(self, manager CalendarManager) void
```

###### `Url`

/ WebCalendarProvider.url.

```foundation
fn Url(self) String
```

#### `WebSocket`

/ The client side of a WebSocket.

```foundation
struct WebSocket
```

##### Methods

###### `Clone`

```foundation
fn Clone(self) WebSocket
```

###### `Close`

/ Closes the connection; its events are not told any more.

```foundation
fn Close(self) void
```

#### `WebSocketEvents`

/ What happens on a WebSocket, told on the interface thread.

```foundation
struct WebSocketEvents
```

Fields:

- `Opened fn(bool) void`

  / Tells whether the server accepted the connection.
- `Received fn(String) void`

  / Gives each text message.
- `Lost fn() void`

  / The connection ended without a call to Close.

#### `WelcomePage`

Holds a welcome page: the app icon, a title and a list of actions.

```foundation
struct WelcomePage
```

Fields:

- `Root Box`

  Holds the page.

##### Methods

###### `ActionCount`

Returns how many actions the page holds.

```foundation
fn ActionCount(self) i32
```

###### `ActionDescription`

Returns the description of the action at a position.

```foundation
fn ActionDescription(self, index i32) String
```

###### `ActionIconName`

Returns the icon name of the action at a position.

```foundation
fn ActionIconName(self, index i32) String
```

###### `ActionLabel`

Returns the title of the action at a position.

```foundation
fn ActionLabel(self, index i32) String
```

###### `ActionWidget`

Returns the row of the action at a position, or nothing.

```foundation
fn ActionWidget(self, index i32) Option<WidgetRef>
```

###### `AddAction`

Adds an action with an icon, a title and a short description.

```foundation
fn AddAction(self, icon String, title String, description String, $handler fn() void) void
```

###### `AddActionWithCaption`

/ Adds an action with a caption dimmed at the right of its row, such as its keyboard shortcut.

```foundation
fn AddActionWithCaption(self, icon String, title String, description String, caption String, $handler fn() void) void
```

###### `ClearExtraWidget`

/ Takes the extra widget away.

```foundation
fn ClearExtraWidget(self) void
```

###### `IsSection`

Tells whether the page starts a section.

```foundation
fn IsSection(self) bool
```

###### `IsState`

Tells whether the page reports a state.

```foundation
fn IsState(self) bool
```

###### `OnCloseRequested`

/ Calls a handler when the Close button above the page is pressed.

```foundation
fn OnCloseRequested(self, $handler fn() void) void
```

###### `SetActionDescription`

Changes the description of the action at a position.

```foundation
fn SetActionDescription(self, index i32, description String) void
```

###### `SetCompact`

Lays the page out for a narrow column, such as the shell sidebar.

```foundation
fn SetCompact(self, compact bool) void
```

###### `SetEmbedded`

Lays the page out inside another scrolling view, such as a settings
page: it stops scrolling and reports the full height of its content.

```foundation
fn SetEmbedded(self, embedded bool) void
```

###### `SetExtraWidget`

/ Shows a widget beside the actions, or below them on a narrow page, in place of the one before.

```foundation
fn SetExtraWidget(self, widget Widget) void
```

###### `SetIconName`

Shows an icon above the title.

```foundation
fn SetIconName(self, iconName String) void
```

###### `SetSection`

Marks the page as the start of a section inside the app rather than
the app's start screen.

```foundation
fn SetSection(self, section bool) void
```

###### `SetState`

Marks a section page as reporting a state, such as an empty list.

```foundation
fn SetState(self, state bool) void
```

###### `SetSubtitle`

Changes the line under the title; an empty text hides it.

```foundation
fn SetSubtitle(self, subtitle String) void
```

###### `SetTitle`

Changes the title.

```foundation
fn SetTitle(self, title String) void
```

###### `Title`

Returns the title of the page.

```foundation
fn Title(self) String
```

###### `TriggerAction`

Runs the action at a position, as if its row had been clicked.

```foundation
fn TriggerAction(self, index i32) void
```

#### `WidgetNumbers`

```foundation
struct WidgetNumbers
```

Implements: `Animatable`.

##### Methods

###### `ClockWidget`

```foundation
fn ClockWidget(self) Option<WidgetRef>
```

###### `MotionKey`

```foundation
fn MotionKey(self) String
```

###### `ReadNumber`

```foundation
fn ReadNumber(self, property String) f64
```

###### `WriteNumber`

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `WidgetSize`

/ Grid footprint of an OverviewWidget instance, measured in overview grid cells.

```foundation
struct WidgetSize
```

Fields:

- `W i32`
- `H i32`

#### `WindowForm`

```foundation
struct WindowForm
```

##### Methods

###### `Compat`

Tells whether the window is on a TV and its application is not
made for TV.

```foundation
fn Compat(self) bool
```

###### `HoldsFullscreen`

Tells whether the TV mode keeps the window fullscreen.

```foundation
fn HoldsFullscreen(self) bool
```

###### `Kind`

Returns the form factor of the output the window is on.

```foundation
fn Kind(self) FormFactorKind
```

###### `OnChanged`

Runs a handler with the previous form factor when it changes.

```foundation
fn OnChanged(self, $handler fn(FormFactorKind) void) void
```

###### `Release`

Stops following the form factor.

```foundation
fn Release(self) void
```

###### `Retarget`

Points the last remembered focus at a focus key, for pages that
rebuild their widgets.

```foundation
fn Retarget(self, key String) void
```

#### `WorkerAnswer`

/ Carries the answer to a question a worker waits on.

```foundation
struct WorkerAnswer<T>
```

##### Methods

###### `Clone`

```foundation
fn Clone<T>(self) WorkerAnswer<T>
```

###### `Give`

/ Lets the worker go on with value; only the first answer counts.

```foundation
fn Give<T>(self, $value T) void
```

#### `WorkerProgress`

/ Shows the progress of a worker on the thread of the interface, at most ten times a second.

```foundation
struct WorkerProgress
```

##### Methods

###### `Clone`

```foundation
fn Clone(self) WorkerProgress
```

###### `Close`

/ Forgets the function that shows the progress; call it on the thread of the interface.

```foundation
fn Close(self) void
```

###### `Report`

/ Tells how far the work is; call it from the worker as often as needed.

```foundation
fn Report(self, done i64, total i64) void
```

#### `WritableCalendarProvider`

/ Singularity.Calendar.WritableCalendarProvider.

```foundation
struct WritableCalendarProvider
```

##### Methods

###### `AddEvent`

```foundation
fn AddEvent(self, evt CalendarEvent) void
```

###### `DeleteEvent`

```foundation
fn DeleteEvent(self, id String) void
```

###### `ExportFile`

```foundation
fn ExportFile(self, path String, $done fn($Result<void, String>) void) void
```

###### `FindEvent`

```foundation
fn FindEvent(self, id String) Option<CalendarEvent>
```

###### `Provider`

```foundation
fn Provider(self) CalendarProvider
```

###### `UpdateEvent`

```foundation
fn UpdateEvent(self, evt CalendarEvent) void
```

### Enums

#### `AccountProblemKind`

/ Why an account request did not get an answer.

```foundation
enum AccountProblemKind
```

Variants:

- `NeedsReauth`

  / The saved credentials were rejected.
- `Network`

  / The server could not be reached.
- `Invalid`

  / The address is not valid.
- `Protocol`

  / The server broke the protocol.
- `Service`

  / The accounts service answered with an error.

#### `AccountsCapability`

/ Singularity.Accounts.Capability.

```foundation
enum AccountsCapability
```

Variants:

- `Mail`
- `Calendar`
- `Contacts`
- `Tasks`
- `Files`
- `Notes`
- `Photos`
- `Music`
- `Videos`
- `Chat`
- `Devices`

#### `AnimationState`

Tells where an animation is in its life.

```foundation
enum AnimationState
```

Variants:

- `Idle`

  Has not started yet.
- `Paused`

  Is suspended; Play resumes it.
- `Playing`

  Is running.
- `Finished`

  Has reached its final value.

#### `BackgroundEffectMode`

Picks what the compositor draws behind translucent surfaces.

```foundation
enum BackgroundEffectMode
```

Variants:

- `Disabled`

  Draws nothing behind the surface.
- `Glass`

  Draws frosted glass.
- `Blur`

  Draws a plain blur.
- `Liquid`

  Draws refracting glass.

#### `BannerStyle`

Says how a banner looks.

```foundation
enum BannerStyle
```

Variants:

- `Info`

  Neutral information, such as working offline.
- `Warning`

  Something needs attention but the content still works.
- `Error`

  Something failed, such as a server refusing a password.

#### `BubbleKind`

Says what a bubble is, which decides how it gives way when the row is
too narrow.

```foundation
enum BubbleKind
```

Variants:

- `Button`

  A button or menu button; moves into the more bubble.
- `Search`

  A search bubble; collapses to an icon.
- `Switcher`

  A view switcher; collapses to a bubble showing the current option.
- `Label`

  A status label; moves into the more bubble as a caption.
- `Separator`

  A separator between groups.
- `Other`

  Any other widget; stays and gives up width.

#### `CalendarProviderKind`

/ Which implementation stands behind a CalendarProvider.

```foundation
enum CalendarProviderKind
```

Variants:

- `Local`
- `Web`
- `Account`
- `Other`

#### `ChipBarStyle`

/ The looks of a ChipBar: a tinted bottom bar for tabs, or a bare compact row for filters.

```foundation
enum ChipBarStyle
```

Variants:

- `Bar`
- `Filter`

#### `ColorFormat`

Names a notation for writing a colour as text.

```foundation
enum ColorFormat
```

Variants:

- `Hex`

  Writes #rrggbb, with alpha when the colour is translucent.
- `Rgb`

  Writes rgb() or rgba() with bytes.
- `Hsl`

  Writes hsl() with degrees and percentages.
- `Hsv`

  Writes hsv() with degrees and percentages.
- `Cmyk`

  Writes cmyk() with percentages.
- `Lab`

  Writes CIELAB lab().
- `Lch`

  Writes CIE LCh lch().
- `Oklch`

  Writes OKLCH oklch().

#### `ColorMode`

Names how the desktop picks light and dark.

```foundation
enum ColorMode
```

Variants:

- `Dual`

  Light apps on a dark shell.
- `Light`

  Light everywhere.
- `Dark`

  Dark everywhere.

#### `ColorPickOutcome`

Tells how a colour pick through the desktop portal ended.

```foundation
enum ColorPickOutcome
```

Variants:

- `Picked`

  A colour was picked.
- `Cancelled`

  The user cancelled.
- `Unsupported`

  The desktop portal is missing or cannot pick colours.
- `Refused`

  The portal answered that the pick failed.
- `Missing`

  The portal answered without a colour.
- `Invalid`

  The portal answered with a colour that is not a number.
- `Failed`

  The call to the portal failed; the detail tells why.

#### `CommandStreams`

```foundation
enum CommandStreams
```

Variants:

- `Inherit`
- `Quiet`
- `QuietOutput`
- `Capture`
- `Control`
- `Pipe`

#### `ConfirmActionStyle`

Colours the action button of a confirmation.

```foundation
enum ConfirmActionStyle
```

Variants:

- `Default`

  A plain button.
- `Suggested`

  The action the user most likely wants.
- `Destructive`

  An action that loses data.

#### `ConfirmResponse`

Tells which button closed a confirmation.

```foundation
enum ConfirmResponse
```

Variants:

- `Primary`

  The main action.
- `Secondary`

  The other action.
- `Cancel`

  Cancel, Escape or closing the window.

#### `ConfirmationSuggestedAction`

Which button of a row confirmation is the suggested one.

```foundation
enum ConfirmationSuggestedAction
```

Variants:

- `Confirm`

  The confirm button.
- `Cancel`

  The cancel button.

#### `Curve`

Names the shared easing curves.

```foundation
enum Curve
```

Variants:

- `Linear`

  Moves at a constant speed.
- `Standard`

  Eases out, the default for most changes.
- `Enter`

  Decelerates, for things that arrive.
- `Exit`

  Accelerates, for things that leave.
- `Emphasized`

  Overshoots softly, for emphasis.

#### `DriveCondition`

How a drive is doing, as the disk health service reports it.

```foundation
enum DriveCondition
```

Variants:

- `Unknown`

  Holds no verdict yet.
- `Good`

  Holds a healthy drive.
- `Watch`

  Holds a drive with a few errors.
- `Worn`

  Holds a worn drive.
- `Failing`

  Holds a failing drive.

#### `Duration`

Names the shared motion durations.

```foundation
enum Duration
```

Variants:

- `Instant`

  Takes no time.
- `Micro`

  Takes 90 ms, for presses and toggles.
- `Small`

  Takes 140 ms, for small state changes.
- `Medium`

  Takes 220 ms, the default.
- `Large`

  Takes 320 ms, for larger surfaces.
- `Page`

  Takes 380 ms, for page changes.
- `Scene`

  Takes 600 ms, for whole-scene changes.

#### `Easing`

Names the easing of a timed animation.

```foundation
enum Easing
```

Variants:

- `Linear`

  Moves at a constant speed.
- `EaseInQuad`

  Starts slowly, quadratic.
- `EaseOutQuad`

  Ends slowly, quadratic.
- `EaseInOutQuad`

  Starts and ends slowly, quadratic.
- `EaseInCubic`

  Starts slowly, cubic.
- `EaseOutCubic`

  Ends slowly, cubic.
- `EaseInOutCubic`

  Starts and ends slowly, cubic.
- `CubicBezier`

  Follows the bezier set with SetBezier.

#### `EventItem`

```foundation
enum EventItem
```

Variants:

- `Text(String)`
- `Widget(widgetItem)`
- `File(String)`
- `CommandLine(commandLineItem)`
- `Request(Call)`
- `Texture(Texture)`

#### `FileEvent`

Tells what happened to a watched file.

```foundation
enum FileEvent
```

Variants:

- `Changed`

  The contents changed.
- `ChangesDone`

  A series of changes is done.
- `Deleted`

  The file was deleted.
- `Created`

  The file was created.
- `AttributeChanged`

  An attribute changed.
- `PreUnmount`

  The file will be unmounted.
- `Unmounted`

  The file was unmounted.
- `Moved`

  The file was moved; the other name is the destination.
- `Renamed`

  The file was renamed inside the folder.
- `MovedIn`

  A file was moved into the folder.
- `MovedOut`

  A file was moved out of the folder.

#### `FoldPosture`

Names how a foldable or convertible device is held.

```foundation
enum FoldPosture
```

Variants:

- `Unfoldable`

  The device does not fold.
- `Closed`

  The device is shut.
- `HalfOpen`

  The device is partly open, like a book being read.
- `Flat`

  The device is open flat.
- `Tent`

  The device stands on its two halves.
- `FoldedBack`

  The device is folded back on itself.

#### `FormFactorKind`

Names the kind of device a screen belongs to.

```foundation
enum FormFactorKind
```

Variants:

- `Desktop`

  A desktop or laptop screen.
- `Tablet`

  A tablet.
- `Phone`

  A phone.
- `Tv`

  A television.
- `Watch`

  A watch.
- `Car`

  A car dashboard.
- `Home`

  A home hub.

#### `GitFileState`

/ Tells what happened to a file in a repository.

```foundation
enum GitFileState
```

Variants:

- `Untracked`
- `Modified`
- `Added`
- `Deleted`
- `Renamed`
- `Conflicted`
- `TypeChange`

#### `GlassMaterial`

Names how a glass surface looks.

```foundation
enum GlassMaterial
```

Variants:

- `Lens`

  Bends what is behind it without blur, for small moving parts.
- `Frosted`

  Blurs what is behind it, for panels.

#### `GroupMode`

Tells how a group plays its children.

```foundation
enum GroupMode
```

Variants:

- `Parallel`

  Plays every child at once and finishes with the last one.
- `Sequence`

  Plays the children one after the other.

#### `InfoBarKind`

/ The kind of message of an info bar, which picks its style.

```foundation
enum InfoBarKind
```

Variants:

- `Info`
- `Warning`
- `Question`
- `Error`
- `Other`

#### `IntentFailure`

Says why an intent failed; the system agent reads the kind.

```foundation
enum IntentFailure
```

Variants:

- `Failed`

  Something went wrong.
- `NotFound`

  The thing asked for does not exist.
- `InvalidArgument`

  An argument is missing or wrong.
- `PermissionDenied`

  The intent needs the confirmed variant.
- `Busy`

  The thing is busy right now.
- `NotSupported`

  The thing cannot do what was asked.
- `Exists`

  The thing is there already.
- `HostUnreachable`

  The other device cannot be reached now.
- `TimedOut`

  It took too long.

#### `IntentRisk`

Says how much an intent can change.

```foundation
enum IntentRisk
```

Variants:

- `Read`

  Only reads.
- `Undoable`

  Changes something the person can undo.
- `Irreversible`

  Changes something for good; the person confirms it first.

#### `LineChangeKind`

/ Tells how a run of lines changed.

```foundation
enum LineChangeKind
```

Variants:

- `Added`
- `Modified`
- `Deleted`

#### `MigrationFailure`

Says why an app state could not move.

```foundation
enum MigrationFailure
```

Variants:

- `Unsupported`

  The app cannot move or receive state.
- `Invalid`

  The state is not one this app can read.
- `Failed`

  Moving failed.

#### `NotificationPriority`

/ Says how urgent a notification of an application is.

```foundation
enum NotificationPriority
```

Variants:

- `Low`
- `Normal`
- `High`
- `Urgent`

#### `PageDirection`

Holds the way a page change moves.

```foundation
enum PageDirection
```

Variants:

- `Auto`

  Follows the order of the pages.
- `Forward`

  Moves on to a later page.
- `Back`

  Moves back to an earlier page.

#### `PortalProblem`

/ Why the desktop portal gave no screenshot and no camera.

```foundation
enum PortalProblem
```

Variants:

- `Unsupported`

  / The portal is missing, or does not offer the feature.
- `Cancelled`

  / The user closed the request.
- `Denied`

  / The system refused the call.
- `Refused`

  / The portal ended the request without a result.
- `Missing`

  / The portal answered without the file or the descriptor.
- `Failed(String)`

  / The call failed with this message.

#### `Preset`

Names the entrance and exit presets of Reveal and Conceal.

```foundation
enum Preset
```

Variants:

- `Fade`

  Fades only.
- `FadeSlide`

  Fades and slides up.
- `ScaleFade`

  Fades and grows.

#### `Qos`

Says how urgent background work is. Interactive and user work always
start before utility work, and background work runs at idle CPU and
I/O priority.

```foundation
enum Qos
```

Variants:

- `Interactive`

  Work the person is waiting on right now, such as a first frame.
- `User`

  Work that follows from something the person did.
- `Utility`

  Work that may take a while, such as indexing.
- `Background`

  Work nobody waits on, such as cache cleanup.

#### `RecurrenceFrequency`

/ Singularity.Calendar.RecurrenceFrequency.

```foundation
enum RecurrenceFrequency
```

Variants:

- `None`
- `Daily`
- `Weekly`
- `Monthly`
- `Yearly`

#### `ReducedMode`

Tells how an animation behaves while Reduced Motion is on.

```foundation
enum ReducedMode
```

Variants:

- `Jump`

  Skips straight to the final value.
- `Shorten`

  Plays a short linear change instead.
- `Full`

  Ignores Reduced Motion; only for motion the user drives directly.

#### `SearchProviderKind`

/ SearchProviderKind: where a provider comes from, for the start delays of the search manager.

```foundation
enum SearchProviderKind
```

Variants:

- `Builtin`
- `Remote`
- `Script`
- `Plugin`

#### `SearchResultPreviewKind`

/ SearchResultPreviewKind.

```foundation
enum SearchResultPreviewKind
```

Variants:

- `Color`
- `Image`
- `Icon`
- `Text`

#### `SkeletonShape`

Names the outline of a loading placeholder.

```foundation
enum SkeletonShape
```

Variants:

- `Line`

  A line of text.
- `Block`

  A rectangle with rounded corners.
- `Circle`

  A circle, such as an avatar.

#### `SparqlValueType`

/ TrackerSparqlValueType.

```foundation
enum SparqlValueType
```

Variants:

- `Unbound`
- `Uri`
- `String`
- `Integer`
- `Double`
- `Datetime`
- `BlankNode`
- `Boolean`

#### `Spring`

Names the shared springs.

```foundation
enum Spring
```

Variants:

- `Gentle`

  Settles slowly without bouncing.
- `Snappy`

  Settles quickly, the default.
- `Bouncy`

  Bounces before settling.

#### `StartupCategory`

Says what part of start-up a task belongs to.

```foundation
enum StartupCategory
```

Variants:

- `Prepare`

  Work that must finish before anything shows.
- `Shell`

  Work that builds the window shell.
- `Content`

  Work that fills the window with content.
- `Deferred`

  Work that can wait until the window is in use.

#### `StartupEvent`

Says what happened while start-up ran, in the order it happened.

```foundation
enum StartupEvent
```

Variants:

- `MilestoneReached(StartupMilestoneAt)`

  A milestone was reached, at a time from the start of the process.
- `TaskFinished(i32)`

  The task at a position finished, failed or was skipped.
- `EssentialFailure(i32)`

  The essential task at a position failed.
- `Settled`

  Every task finished.

#### `StartupFailure`

Says what a failed task does to start-up.

```foundation
enum StartupFailure
```

Variants:

- `Essential`

  Start-up fails and the app shows the error.
- `Recoverable`

  Start-up goes on without the feature of the task.

#### `StartupMilestone`

Names a point of start-up that tasks reach together.

```foundation
enum StartupMilestone
```

Variants:

- `ShellReady`

  The window shell shows.
- `ContentReady`

  The window shows its content.
- `Interactive`

  The window answers input.
- `Settled`

  Every task finished.

#### `StartupPlacement`

Says where a task runs.

```foundation
enum StartupPlacement
```

Variants:

- `Main`

  On the main thread, where it may touch widgets.
- `Worker`

  On a worker thread, returning what the main thread applies.

#### `StartupPlanKind`

Says how a plan was made.

```foundation
enum StartupPlanKind
```

Variants:

- `Structured`

  The app declares its start-up as tasks.
- `LegacyWrapped`

  The app activates in one step, wrapped as a single task.

#### `StartupRequestKind`

Says what started the app.

```foundation
enum StartupRequestKind
```

Variants:

- `Activate`

  The app was launched without files.
- `Open`

  The app was asked to open files.
- `Service`

  Another program woke the app for a service, without a window.

#### `StartupTaskState`

Says where a task stands.

```foundation
enum StartupTaskState
```

Variants:

- `Waiting`

  The task waits for its dependencies.
- `Running`

  The task runs.
- `Done`

  The task finished.
- `Failed`

  The task failed.
- `Skipped`

  The task did not run because a dependency or its feature is gone.
- `Cancelled`

  Start-up was cancelled before the task finished.

#### `StreamWait`

/ How a wait on a stream ended.

```foundation
enum StreamWait
```

Variants:

- `Ready`
- `TimedOut`
- `Woken`
- `Failed`

#### `SwipeEdge`

Names the side a swipe action shows on.

```foundation
enum SwipeEdge
```

Variants:

- `Leading`

  The start of the row, revealed by swiping towards the end.
- `Trailing`

  The end of the row, revealed by swiping towards the start.

#### `SwipeStyle`

Names how a swipe action looks.

```foundation
enum SwipeStyle
```

Variants:

- `Neutral`

  Plain.
- `Accent`

  In the accent color.
- `Warning`

  As a warning.
- `Destructive`

  As a destructive action.

#### `TileDirection`

/ A direction to move between tiles.

```foundation
enum TileDirection
```

Variants:

- `Left`
- `Right`
- `Up`
- `Down`

#### `TileSnap`

Names the place a tiled window takes on its output.

```foundation
enum TileSnap
```

Variants:

- `None`

  Leaves the window where it is.
- `Left`

  Takes the left half.
- `Right`

  Takes the right half.
- `Top`

  Takes the top half.
- `Bottom`

  Takes the bottom half.
- `TopLeft`

  Takes the top left quarter.
- `TopRight`

  Takes the top right quarter.
- `BottomLeft`

  Takes the bottom left quarter.
- `BottomRight`

  Takes the bottom right quarter.
- `Maximize`

  Fills the output.

#### `TileZone`

Names where a tile goes relative to another one.

```foundation
enum TileZone
```

Variants:

- `Left`

  Places the tile on the left.
- `Right`

  Places the tile on the right.
- `Top`

  Places the tile above.
- `Bottom`

  Places the tile below.
- `Center`

  Stacks the tile on the other one.

#### `ToolbarStyle`

Chooses how ribbon items show: icons, icons with labels, or labels.

```foundation
enum ToolbarStyle
```

Variants:

- `Compact`
- `Expanded`
- `TextOnly`

#### `VpnState`

/ Link state of a VPN entry, normalized across providers.

```foundation
enum VpnState
```

Variants:

- `Disconnected`
- `Connecting`
- `Connected`

#### `WatchFaceRefresh`

/ Determines which clock changes cause a custom face to redraw.

```foundation
enum WatchFaceRefresh
```

Variants:

- `Minute`
- `Second`
- `Continuous`

### Contracts

#### `Animatable`

/ Reads and writes numbers driven by an animation.

```foundation
contract Animatable
```

Methods:

##### `ClockWidget`

```foundation
fn ClockWidget(self) Option<WidgetRef>
```

##### `MotionKey`

```foundation
fn MotionKey(self) String
```

##### `ReadNumber`

```foundation
fn ReadNumber(self, property String) f64
```

##### `WriteNumber`

```foundation
fn WriteNumber(self, property String, value f64) void
```

#### `AppState`

/ The state of an application run by RunApp: how it starts, moves to another device, and answers the desktop.

```foundation
contract AppState<A>
```

Extends: `StartupBootable<A>`, `Migratable<A>`.

Methods:

##### `CommandLine`

/ Turns a command line into a start-up request, or nothing when the arguments were dealt with here.

```foundation
fn CommandLine(&self, arguments List, directory String) Option<StartupRequest>
```

##### `HasMigration`

/ Tells whether the application can move to another device.

```foundation
fn HasMigration(self) bool
```

##### `HasSearch`

/ Tells whether the application offers results to the desktop search.

```foundation
fn HasSearch(self) bool
```

##### `Message`

/ Handles a message posted with the emitter of the host.

```foundation
fn Message(&self, code u64, $item Option<EventItem>) void
```

##### `Search`

/ Answers one call of the desktop search.

```foundation
fn Search(&self, call SearchCall) void
```

##### `Shutdown`

/ Runs once when the application ends.

```foundation
fn Shutdown(&self) void
```

##### `Startup`

/ Adds the style, actions, menus, shortcuts and intents; runs once, before the first request.

```foundation
fn Startup(&self, host AppHost) void
```

#### `Migratable`

Is implemented by the state of an app whose windows can move to
another device. WindowKind names what each window is, or returns ""
for a window that stays behind; RebuildWindow builds a window of a
kind from what SaveWindow kept, without presenting it.

```foundation
contract Migratable<A>
```

Methods:

##### `MigrationFiles`

Lists the files the app has open, as portable paths.

```foundation
fn MigrationFiles(&self) List
```

##### `MovedAway`

Runs once the app moved to another device and let go of its
windows; an app with nothing left to show ends here.

```foundation
fn MovedAway(&self) void
```

##### `PrepareMove`

Gets ready to move, or says why the app cannot move now.

```foundation
fn PrepareMove(&self) Result<void, MigrationError>
```

##### `RebuildFault`

Says why the window asked for last could not be built, when that
must stop the move; without a reason the other windows go on.

```foundation
fn RebuildFault(&self) Option<MigrationError>
```

##### `RebuildWindow`

Builds a window of a kind from saved data, or nothing.

```foundation
fn RebuildWindow(&self, kind String, data Variant) Option<Window>
```

##### `ReleaseWindow`

Lets go of a window that is about to be destroyed.

```foundation
fn ReleaseWindow(&self, window Window) void
```

##### `RestoreModel`

Puts back the data of the app before its windows are rebuilt.

```foundation
fn RestoreModel(&self, model Variant) Result<void, MigrationError>
```

##### `SaveModel`

Returns the data of the app that lives outside its windows.

```foundation
fn SaveModel(&self) Variant
```

##### `SaveWindow`

Returns what a window needs to be rebuilt on another device.

```foundation
fn SaveWindow(&self, window Window) Variant
```

##### `WaitForContent`

Posts code once the app shows its content and returns true, or
returns false when it already does.

```foundation
fn WaitForContent(&self, code u64) bool
```

##### `WaitForWindow`

Posts code once a rebuilt window shows its content and returns
true, or returns false when it already does.

```foundation
fn WaitForWindow(&self, window Window, code u64) bool
```

##### `WindowKind`

Names the kind of a window, or returns "" for one that stays.

```foundation
fn WindowKind(&self, window Window) String
```

#### `StartupBootable`

Is implemented by the state of an application that starts from a
plan. BuildPlan makes the plan for the first request, HandleRequest
receives every later request once the app is interactive, and
ShowStartupError shows an essential failure, usually by calling
ShowStartupErrorDialog.

```foundation
contract StartupBootable<A>
```

Methods:

##### `BuildPlan`

Builds the start-up plan for the first request.

```foundation
fn BuildPlan(&self, $request StartupRequest) StartupPlan<A>
```

##### `HandleRequest`

Handles a request that comes once the app is interactive.

```foundation
fn HandleRequest(&self, $request StartupRequest) void
```

##### `ShowStartupError`

Shows that a task the app needs failed.

```foundation
fn ShowStartupError(&self, $window Option<Window>, $entry StartupTask, $error StartupError) void
```

#### `StartupBytesWork`

Makes the bytes of a cached task on a worker thread. A copy may run
more than once when a stored result cannot be used.

```foundation
contract StartupBytesWork<W>
```

Methods:

##### `Clone`

Returns a separate copy of the work.

```foundation
fn Clone(self) W
```

##### `Produce`

Makes the bytes, stopping early once the token is cancelled.

```foundation
fn Produce(self, token Cancellation) Result<own Bytes, StartupError>
```

### Functions

#### `AcceleratorLabel`

/ Turns an accelerator such as "<Control>q" into a label such as "Ctrl+Q".

```foundation
fn AcceleratorLabel(accel String) String
```

#### `AccentDarkForeground`

Returns the text colour that reads on a dark accent.

```foundation
fn AccentDarkForeground() String
```

#### `AccentHexFor`

Maps a palette name or a #rrggbb value to the accent colour as #rrggbb.

```foundation
fn AccentHexFor(value String) String
```

#### `AccessibilityBus`

Connects to the accessibility bus that the session bus announces. Blocks
for up to a second when nobody answers.

```foundation
fn AccessibilityBus() Result<Bus, String>
```

#### `AccessibilityBusProblem`

Tells why the accessibility bus cannot be reached, or an empty text when
it can. Blocks for up to a second.

```foundation
fn AccessibilityBusProblem() String
```

#### `AccountCryptSha512`

Computes a SHA-512 crypt(3) hash ($6$) for a setting such as "$6$salt$".

```foundation
fn AccountCryptSha512(password String, setting String) Option<String>
```

#### `AccountPassword`

Prepares an AccountsService password with the platform crypt provider.

SAFETY: provider must implement crypt(3) and run on the calling thread.

```foundation
fn AccountPassword(password String, provider extern c fn(*const u8, *const u8) *const u8) Option<String>
```

#### `AccountsCapabilityAll`

/ Capability.all.

```foundation
fn AccountsCapabilityAll() Vec<AccountsCapability>
```

#### `AccountsCapabilityIconName`

/ Capability.icon_name.

```foundation
fn AccountsCapabilityIconName(cap AccountsCapability) String
```

#### `AccountsCapabilityId`

/ Capability.to_id.

```foundation
fn AccountsCapabilityId(cap AccountsCapability) String
```

#### `AccountsCapabilityLabel`

/ Capability.label.

```foundation
fn AccountsCapabilityLabel(cap AccountsCapability) String
```

#### `AccountsCapabilityTryParse`

/ Capability.try_parse.

```foundation
fn AccountsCapabilityTryParse(id String) Option<AccountsCapability>
```

#### `AccountsErrorNeedsReauth`

/ Singularity.Accounts.AccountsError.NEEDS_REAUTH from a D-Bus failure message.

```foundation
fn AccountsErrorNeedsReauth(problem String) bool
```

#### `AccountsManagerBusName`

/ Singularity.Accounts.Manager.BUS_NAME.

```foundation
fn AccountsManagerBusName() String
```

#### `AccountsManagerDefault`

/ Singularity.Accounts.Manager.get_default.

```foundation
fn AccountsManagerDefault() AccountsManager
```

#### `AccountsManagerObjectPath`

/ Singularity.Accounts.Manager.OBJECT_PATH.

```foundation
fn AccountsManagerObjectPath() String
```

#### `AccountsServiceInterface`

```foundation
fn AccountsServiceInterface() String
```

#### `ActionEnabled`

/ Tells whether an action can be activated now.

```foundation
fn ActionEnabled(command SimpleAction) bool
```

#### `ActionGroupHas`

```foundation
fn ActionGroupHas(group IsActionGroup, name String) bool
```

#### `ActionGroupList`

```foundation
fn ActionGroupList(group IsActionGroup) own List<String>
```

#### `ActionRowOf`

```foundation
fn ActionRowOf(widget Widget) Option<ActionRow>
```

#### `ActivateAppAction`

/ Activates an exported action, launching its application first when requested.

```foundation
fn ActivateAppAction(appId String, actionName String, parameter Option<Variant>, start bool) void
```

#### `ActivateRemoteAction`

Activates an action an application exports on the session bus through
org.gtk.Actions, with an optional parameter; done gets whether the call
went through. The application starts through D-Bus activation when it
is not running.

```foundation
fn ActivateRemoteAction(name String, path String, actionName String, parameter Option<Variant>, limit i32, $done fn(bool) void) void
```

#### `ActiveAnimationCount`

Returns how many animations are running.

```foundation
fn ActiveAnimationCount() u32
```

#### `AddAppCss`

/ Adds a style sheet of the application, above the themes; none is returned without a display.

```foundation
fn AddAppCss(css String) Option<CssProvider>
```

#### `AddChoiceAction`

/ Posts the choice target as a text event when activated.

```foundation
fn AddChoiceAction(map IsActionGroup, name String, choice String, emitter Emitter, code u64) ChoiceAction
```

#### `AddFileToNote`

Attaches a file to a note and appends Markdown linking it. A {link} in
the Markdown is replaced by the link; without one the link goes on its
own line at the end.

```foundation
fn AddFileToNote(noteId String, newTitle String, path String, name String, markdown String, $done fn(Option<NoteRef>, String) void) void
```

#### `AddIconSearchPath`

/ Adds an icon theme search path.

```foundation
fn AddIconSearchPath(path String) void
```

#### `AddSourceColumn`

/ Adds a column beside the text; the drawing gets the line, its top, its height and the width of the column.

```foundation
fn AddSourceColumn(source SourceView, position i32, width i32, $draw fn(Snapshot, i32, i32, i32, i32) void) SourceGutterColumn
```

#### `AddSourceCompletion`

/ Adds a source of proposals; the higher priority comes first. The answer may come later.

```foundation
fn AddSourceCompletion(source SourceView, id String, priority i32, $trigger fn(u32) bool, $populate fn(SourceCompletionRequest, $fn(Vec<SourceProposal>) void) void) void
```

#### `AddSourceHover`

/ Adds a source of what is shown when the pointer rests on the text. It gets the place, the box to fill and a callback
/ to call, now or later, with whether it added anything.

```foundation
fn AddSourceHover(source SourceView, id String, $populate fn(TextIter, Box, $fn(bool) void) void) void
```

#### `AddSourceMark`

/ Puts a mark of a category at a place of a buffer; it follows the text.

```foundation
fn AddSourceMark(buffer TextBuffer, category String, at TextIter) void
```

#### `AddSourceSnippetCompletion`

/ Offers the snippets of the language of the text while typing.

```foundation
fn AddSourceSnippetCompletion(source SourceView) void
```

#### `AddSourceWords`

/ Offers the words of some buffers while typing, once the typed word has the given number of characters.

```foundation
fn AddSourceWords(source SourceView, title String, minimum i32, buffers [TextBuffer]) void
```

#### `AddToNote`

Appends Markdown to a note, or to a new note with a title when the id is
empty. The handler gets the note, or nothing and the reason.

```foundation
fn AddToNote(noteId String, newTitle String, markdown String, $done fn(Option<NoteRef>, String) void) void
```

#### `AddToggleAction`

/ Adds an action with an on or off state. Activating it posts a message.

```foundation
fn AddToggleAction(map IsActionGroup, name String, active bool, emitter Emitter, code u64) ToggleAction
```

#### `AddWindowAction`

/ Adds a command that posts a message when activated.

```foundation
fn AddWindowAction(map IsActionGroup, name String, emitter Emitter, code u64) SimpleAction
```

#### `AddWindowBubbleIcon`

Adds an icon bubble to the window bubbles, running an action on click.

```foundation
fn AddWindowBubbleIcon(window AppWindow, iconName String, tooltip String, $handler fn() void) Button
```

#### `AddWindowControls`

/ Installs win.close and win.fullscreen and keeps the fullscreen action state in sync.

```foundation
fn AddWindowControls(window ApplicationWindow) void
```

#### `AdoptCommandStreams`

/ Treats connected descriptors as the output and input of a command that has no process here; they are closed with it.

```foundation
fn AdoptCommandStreams(output i32, input i32) CommandProcess
```

#### `AdvanceDispatch`

Applies a completed job on the main thread.

```foundation
fn AdvanceDispatch(&queue Async<u8>) void
```

#### `AdvanceMotion`

Moves the manual clock forward, in frames at hz or in one step when hz
is zero.

```foundation
fn AdvanceMotion(milliseconds u32, hz u32) void
```

#### `AgentArguments`

Parses the arguments of an intent; anything but an object is empty.

```foundation
fn AgentArguments(call AgentCall) own Object
```

#### `AgentBool`

Takes a true or false argument.

```foundation
fn AgentBool(&arguments Object, key String) bool
```

#### `AgentCallOf`

Reads a call from the system agent that came with a message.

```foundation
fn AgentCallOf($item EventItem) AgentCall
```

#### `AgentCardHandle`

/ The text a card module returns for the widget it made.

```foundation
fn AgentCardHandle(card Option<WidgetRef>) String
```

#### `AgentNumber`

Takes a whole number argument clamped between low and high.

```foundation
fn AgentNumber(&arguments Object, key String, fallback i64, low i64, high i64) i64
```

#### `AgentPresenceColor`

/ The color that marks what Sinty AI does.

```foundation
fn AgentPresenceColor() String
```

#### `AgentPresenceDefault`

/ Returns the presence of Sinty AI in this application.

```foundation
fn AgentPresenceDefault() AgentPresence
```

#### `AgentPresenceId`

/ The id Sinty AI has in a live session.

```foundation
fn AgentPresenceId() String
```

#### `AgentRaw`

Takes an argument as JSON text, or empty when it is missing.

```foundation
fn AgentRaw(&arguments Object, key String) String
```

#### `AgentText`

Takes a text argument, or empty.

```foundation
fn AgentText(&arguments Object, key String) String
```

#### `AllocateChild`

```foundation
fn AllocateChild(child Widget, x i32, y i32, width i32, height i32) void
```

#### `AllocateChildScaled`

```foundation
fn AllocateChildScaled(child Widget, width i32, height i32, centerX f64, centerY f64, scale f64) void
```

#### `AllocateChildShifted`

```foundation
fn AllocateChildShifted(child Widget, x f64, y f64, width i32, height i32, baseline i32) void
```

#### `Angle`

Returns the angle of a point from the x axis, in radians.

```foundation
fn Angle(y f64, x f64) f64
```

#### `AnimationsEnabled`

Tells whether the toolkit runs animations at all.

```foundation
fn AnimationsEnabled() bool
```

#### `AnswerConfirmDialog`

/ Answers the question a window asks, as if its button was pressed; does nothing for a window that asks none.

```foundation
fn AnswerConfirmDialog(window Window, response ConfirmResponse) void
```

#### `AppById`

Returns the installed application with a desktop id such as
dev.sinty.store.desktop, hidden ones included.

```foundation
fn AppById(id String) Option<AppInfo>
```

#### `AppDescription`

/ Returns the application description, or its name if no description is available.

```foundation
fn AppDescription(info AppInfo) String
```

#### `AppInstalled`

Tells whether an application with this id is installed.

```foundation
fn AppInstalled(appId String) bool
```

#### `AppLookupFind`

Finds an installed application by its application id.

```foundation
fn AppLookupFind(appId String) Option<AppInfo>
```

#### `AppMenuDefault`

/ Returns the shared application menu state.

```foundation
fn AppMenuDefault() AppMenu
```

#### `AppPluginBaseFolders`

/ The folders that hold the plugins of every app.

```foundation
fn AppPluginBaseFolders() List
```

#### `AppPluginCatalog`

/ Lists the plugins of every app.

```foundation
fn AppPluginCatalog() Vec<AppPlugin>
```

#### `AppPluginEnabled`

/ Tells whether settings turn a plugin on; without settings only those shipped by apps are on.

```foundation
fn AppPluginEnabled(settings Option<Settings>, plugin AppPlugin) bool
```

#### `AppPluginFolders`

/ The folders searched for the plugins of one app.

```foundation
fn AppPluginFolders(name String) List
```

#### `AppPluginVariable`

/ The variable that adds plugin folders for an app, such as SINGULARITY_MUSIC_PLUGIN_PATH.

```foundation
fn AppPluginVariable(name String) String
```

#### `AppSettingItemFromJson`

Reads one item of a settings descriptor.

```foundation
fn AppSettingItemFromJson(&object Object) AppSettingItem
```

#### `AppSettings`

Opens the settings of an application. When the schema is not
installed, a data/gschemas.compiled beside the executable is used, as
in a development build.

```foundation
fn AppSettings(schema String) Option<Settings>
```

#### `AppSettingsFor`

Returns the settings an item is stored in: its own schema at its path,
or the schema of the descriptor. Nothing when the schema is not
installed or lacks the key.

```foundation
fn AppSettingsFor(descriptor AppSettingsDescriptor, item AppSettingItem) Option<Settings>
```

#### `AppSettingsFromData`

Reads a settings descriptor from JSON text, or nothing when it is not
a JSON object.

```foundation
fn AppSettingsFromData(data String) Option<AppSettingsDescriptor>
```

#### `AppSidebarOf`

/ Returns the application sidebar a widget represents.

```foundation
fn AppSidebarOf(widget Widget) Option<AppSidebar>
```

#### `AppWindowOf`

/ Returns the libsinty window associated with a native window.

```foundation
fn AppWindowOf(window IsWindow) Option<AppWindow>
```

#### `ApplicationAboutIcon`

/ Returns the icon name declared by an application for its About dialog.

```foundation
fn ApplicationAboutIcon(application Option<Application>) String
```

#### `ApplicationFormFactors`

/ Returns the form factors from the application's declaration or desktop entry.

```foundation
fn ApplicationFormFactors(application Option<Application>) Option<List>
```

#### `ApplicationHandle`

/ Returns another handle on an application.

```foundation
fn ApplicationHandle(application Application) Application
```

#### `ApplicationWindows`

Returns the windows of an application, the most recently focused first.

```foundation
fn ApplicationWindows(application Application) Vec<Window>
```

#### `ApplyBackgroundEffect`

Sets the background effect of the surface of a widget over an area of
it, or over the whole surface when the area is empty.

```foundation
fn ApplyBackgroundEffect(widget Widget, mode BackgroundEffectMode, x i32, y i32, width i32, height i32) void
```

#### `ApplyBackgroundShapes`

Sets the background effect of a window behind the border boxes of some
of its widgets, with their CSS corners. Changes nothing until the widgets
have a size, and falls back to the whole surface when the toolkit cannot
shape the effect.

```foundation
fn ApplyBackgroundShapes(window Widget, &shapes Vec<WidgetRef>, mode BackgroundEffectMode) void
```

#### `ApplyBubbleInset`

/ Keeps the top margin of a widget clear of the window bubbles.

```foundation
fn ApplyBubbleInset(widget Widget, floating i32, classic i32) void
```

#### `ApplyDefaultBubbleInset`

Keeps a widget clear of the window bubbles with the standard bands.

```foundation
fn ApplyDefaultBubbleInset(widget Widget) void
```

#### `ApplyImageEffect`

Caches grayscale or three box blur passes by pixel content.

```foundation
fn ApplyImageEffect($image ScaledImage, effect String, blurRadius i32) Option<ScaledImage>
```

#### `ApplyStartupProfile`

Hands the recorded times of a profile to a runner once they can be
trusted.

```foundation
fn ApplyStartupProfile<A>(profile StartupProfile, &runner StartupRunner<A>) void
```

#### `ApplyTitlebarInset`

Keeps the top margin of a full-height content surface clear of the
bubble strip of its window, following the window state.

```foundation
fn ApplyTitlebarInset(widget Widget) void
```

#### `ApplyViewEdge`

Marks a content surface that sits right under the bubble bar: it gets
the view edge class and, with floating bubbles, a top margin so its
content starts below them.

```foundation
fn ApplyViewEdge(widget Widget) void
```

#### `AppsForType`

/ Lists recommended applications, with all associated applications as fallback.

```foundation
fn AppsForType(mime String) Vec<DesktopApp>
```

#### `AskAuthorization`

/ Asks PolicyKit whether this process may do an action, with one detail for the message, and lets the person confirm.

```foundation
fn AskAuthorization(actionName String, detail String, value String, $done fn(bool, String) void) void
```

#### `AskFromWorker`

/ Asks a question on the UI loop from a worker thread and waits for the answer; none when the question was dropped.

```foundation
fn AskFromWorker<T transferable>(dispatcher UiDispatcher, $ask transferable fn(WorkerAnswer<T>) void) Option<T>
```

#### `AssetDragText`

Returns the text an asset is dragged as between apps.

```foundation
fn AssetDragText(asset Asset) String
```

#### `AssetFromJson`

Reads an asset from a JSON object; nothing when the value is not an
object. A missing id gets a new one.

```foundation
fn AssetFromJson(json String) Option<Asset>
```

#### `AttachAnchoredDrag`

/ Starts measuring surface travel for an attached gesture.

```foundation
fn AttachAnchoredDrag(gesture GestureDrag) AnchoredDrag
```

#### `AttachChipDrop`

/ Accepts chips dragged from any bar and hands over the id of the chip.

```foundation
fn AttachChipDrop(widget Widget, $moved fn(f64, f64) void, $left fn() void, $dropped fn(String, f64, f64) bool) DropTarget
```

#### `AttachDragLift`

Returns the lift of a drag source, attaching it on first use; item is
the widget that dims, the source widget when none.

```foundation
fn AttachDragLift(source DragSource, item Option<WidgetRef>) DragLift
```

#### `AttachDragSource`

/ Attaches a drag source carrying an application-local payload of the given kind.

```foundation
fn AttachDragSource(widget Widget, kind String, id String, dragClass String) DragSource
```

#### `AttachDragSourceWhen`

/ Attaches a moving drag that starts only when allowed.

```foundation
fn AttachDragSourceWhen(widget Widget, kind String, id String, dragClass String, $allowed fn() bool) DragSource
```

#### `AttachDropTarget`

/ Accepts local drags carrying the given kind of payload.

```foundation
fn AttachDropTarget(widget Widget, kind String, $moved fn(f64, f64) void, $left fn() void, $dropped fn(String, f64, f64) bool) DropTarget
```

#### `AttachEditableMenu`

Gives a text widget the usual right-click menu: cut, copy, paste and
select all, with undo and redo first when asked.

```foundation
fn AttachEditableMenu(host Widget, withUndo bool) void
```

#### `AttachFileDropTarget`

/ Accepts file URIs and nonempty lists of dropped text lines.

```foundation
fn AttachFileDropTarget(widget Widget, $dropped fn(List, f64, f64) bool) DropTarget
```

#### `AttachFileOrTextDropTarget`

/ Accepts file URIs or text and indicates which kind was dropped.

```foundation
fn AttachFileOrTextDropTarget(widget Widget, $dropped fn(List, bool, f64, f64) bool) DropTarget
```

#### `AttachIconHover`

/ Plays the motion of an image when the pointer rests on a widget.

```foundation
fn AttachIconHover(target Widget, image Image) void
```

#### `AttachIconPress`

Squashes the motion bin of a pressed widget and springs it back on
release, unless its icon is already moving. bin finds the bin and icon
the image at the moment of the press.

```foundation
fn AttachIconPress(target Widget, $bin fn() Option<MotionBin>, $icon fn() Option<Image>) void
```

#### `AttachPageTransition`

/ Returns the page motion of a stack, attaching it on first use.

```foundation
fn AttachPageTransition(stack Stack) PageTransition
```

#### `AttachPictureDragSource`

/ Attaches a moving drag whose icon comes from the picture.

```foundation
fn AttachPictureDragSource(widget Widget, kind String, id String, picture Picture, maxSide f64) DragSource
```

#### `AttachSnapLayouts`

/ Opens the compositor snap layout picker when the pointer rests over the button.

```foundation
fn AttachSnapLayouts(button Widget) void
```

#### `AttachSpatialFocus`

Lets the arrow keys move the focus among the descendants of a widget.

```foundation
fn AttachSpatialFocus(root Widget) SpatialFocus
```

#### `AttachSpelling`

/ Spell checks a widget now if it is a text field that wants it.

```foundation
fn AttachSpelling(widget Widget) void
```

#### `AttachSwitchMotion`

Returns the motion of a switch, attaching it on first use.

```foundation
fn AttachSwitchMotion(target Switch) SwitchMotion
```

#### `AttachTextDragSource`

/ Attaches a text drag. An empty string declines the drag.

```foundation
fn AttachTextDragSource(widget Widget, $read fn() String) DragSource
```

#### `AttachTextDrop`

/ Accepts text dropped with copy or move.

```foundation
fn AttachTextDrop(widget Widget, $dropped fn(String, f64, f64) bool) DropTarget
```

#### `AttachTextDropTarget`

/ Accepts moving text at positions accepted by the supplied handlers.

```foundation
fn AttachTextDropTarget(widget Widget, $entered fn(f64, f64) bool, $moved fn(f64, f64) bool, $left fn() void, $dropped fn(String, f64, f64) bool) DropTarget
```

#### `AttachTextMoveSource`

/ Attaches a moving text drag that can decline to provide a payload.

```foundation
fn AttachTextMoveSource(widget Widget, $payload fn() Option<String>) DragSource
```

#### `AttachWindowDrag`

Lets the pointer move the window by dragging a widget.

```foundation
fn AttachWindowDrag(widget Widget) void
```

#### `AutoTerminalTheme`

Builds the "auto" theme from a #rrggbb accent colour, light or dark.

```foundation
fn AutoTerminalTheme(accent String, dark bool) TerminalTheme
```

#### `BackgroundEffect`

Names the background effect of the desktop: "disabled", "blur" or
"liquid".

```foundation
fn BackgroundEffect() String
```

#### `BackgroundEffectModeFromToken`

Reads a background effect from its settings token, Disabled when the
token is unknown. The desktop has one glass: "glass", an older token,
reads as Liquid.

```foundation
fn BackgroundEffectModeFromToken(token String) BackgroundEffectMode
```

#### `BackgroundEffectToken`

Returns the settings token of a background effect.

```foundation
fn BackgroundEffectToken(mode BackgroundEffectMode) String
```

#### `BackgroundWorkForProcess`

Lowers a whole process with its threads and children.

```foundation
fn BackgroundWorkForProcess(pid i32) BackgroundWork
```

#### `BalancedTileTree`

Lays tiles out evenly, alternating side by side and stacked splits.

```foundation
fn BalancedTileTree(ids List, horizontal bool) TileTree
```

#### `BannerFrom`

/ Reopens a banner through its typed root.

```foundation
fn BannerFrom(widget Widget) Option<Banner>
```

#### `Base64Decode`

/ Decodes Base64 into a text, leaving invalid UTF-8 empty.

```foundation
fn Base64Decode(value String) String
```

#### `Base64DecodeBytes`

/ Decodes Base64 into bytes, skipping characters outside the alphabet as g_base64_decode does.

```foundation
fn Base64DecodeBytes(value String) own Bytes
```

#### `Base64Encode`

/ Encodes the bytes of a text as Base64.

```foundation
fn Base64Encode(value String) String
```

#### `Base64EncodeBytes`

/ Encodes bytes as Base64.

```foundation
fn Base64EncodeBytes(data Bytes) String
```

#### `BeginPresenting`

/ Tells the shell that the application presents or shares the screen; done gets a cookie, 0 without an answer.

```foundation
fn BeginPresenting(reason String, $done fn(u32) void) void
```

#### `BezierDerivative`

Returns the slope of a cubic bezier easing at time t.

```foundation
fn BezierDerivative(x1 f64, y1 f64, x2 f64, y2 f64, t f64) f64
```

#### `BezierParameter`

Solves the curve parameter whose x coordinate is x, for a cubic bezier
running from (0, 0) to (1, 1) with control points x1 and x2.

```foundation
fn BezierParameter(x1 f64, x2 f64, x f64) f64
```

#### `BezierSolve`

Returns the eased progress of a CSS-style cubic bezier at time t.

```foundation
fn BezierSolve(x1 f64, y1 f64, x2 f64, y2 f64, t f64) f64
```

#### `BindPluginTranslations`

/ Points the translations of a plugin at the folder that holds them and gives their domain.

```foundation
fn BindPluginTranslations(plugin AppPlugin) String
```

#### `BubbleBandHeight`

Height of the band floating window bubbles cover at the top of a page.

```foundation
fn BubbleBandHeight() i32
```

#### `BubblePrepare`

/ Styles a widget for a floating bubble bar.

```foundation
fn BubblePrepare(widget Widget) void
```

#### `BubblePriorityPinned`

Priority that keeps a bubble in the row whatever the width.

```foundation
fn BubblePriorityPinned() i32
```

#### `BuildDragLiftIcon`

Builds the card of an item a drag carries: a picture of it with room
for a shadow, in a motion bin.

```foundation
fn BuildDragLiftIcon(item Widget) MotionBin
```

#### `BuildHubCard`

Builds a card for the Hub item dictionary or falls back to a text card.

```foundation
fn BuildHubCard(item Variant, $activate fn(String) void) WidgetRef
```

#### `BusAt`

/ Opens a connection of its own to the bus at an address, as g_dbus_connection_new_for_address_sync.

```foundation
fn BusAt(address String) Result<Bus, String>
```

#### `BusCallNoAutoStart`

Returns the call flag that keeps the bus from starting a missing service.

```foundation
fn BusCallNoAutoStart() u32
```

#### `BusErrorAccessDenied`

Makes the error reply name for a refused call.

```foundation
fn BusErrorAccessDenied() String
```

#### `BusErrorFailed`

```foundation
fn BusErrorFailed() String
```

#### `BusErrorUnknownMethod`

Makes the error reply name for an unknown method.

```foundation
fn BusErrorUnknownMethod() String
```

#### `BusForAddress`

/ Connects to a bus address of its own, as g_dbus_connection_new_for_address_sync does for a message bus.

```foundation
fn BusForAddress(address String) Result<Bus, String>
```

#### `BusMatchArgumentNamespace`

Returns the signal flag that matches the first argument as a bus name
namespace instead of a whole name.

```foundation
fn BusMatchArgumentNamespace() u32
```

#### `BusProbeAddress`

/ Connects to a bus address as an authenticated message bus client and closes the connection again, as
/ g_dbus_connection_new_for_address_sync followed by g_dbus_connection_close_sync; the error tells why it failed.

```foundation
fn BusProbeAddress(address String) Result<void, String>
```

#### `BusProxyFlagsDoNotAutoStart`

/ G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START.

```foundation
fn BusProxyFlagsDoNotAutoStart() u32
```

#### `BusProxyFlagsDoNotAutoStartAtConstruction`

/ G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START_AT_CONSTRUCTION.

```foundation
fn BusProxyFlagsDoNotAutoStartAtConstruction() u32
```

#### `BusProxyFlagsDoNotConnectSignals`

/ G_DBUS_PROXY_FLAGS_DO_NOT_CONNECT_SIGNALS.

```foundation
fn BusProxyFlagsDoNotConnectSignals() u32
```

#### `BusProxyFlagsDoNotLoadProperties`

/ G_DBUS_PROXY_FLAGS_DO_NOT_LOAD_PROPERTIES.

```foundation
fn BusProxyFlagsDoNotLoadProperties() u32
```

#### `BusProxyFlagsGetInvalidatedProperties`

/ G_DBUS_PROXY_FLAGS_GET_INVALIDATED_PROPERTIES.

```foundation
fn BusProxyFlagsGetInvalidatedProperties() u32
```

#### `BusProxyFlagsNone`

/ G_DBUS_PROXY_FLAGS_NONE.

```foundation
fn BusProxyFlagsNone() u32
```

#### `CachedTask`

Declares a worker task whose bytes another app may already have
computed: with sinty-compute, the bytes stored under the id and key are
reused, otherwise work makes them. The main thread then applies them.

```foundation
fn CachedTask<A, W transferable StartupBytesWork<W>>(id String, category StartupCategory, key String, $work W, $apply fn(&A, StartupContext, Bytes) Result<void, StartupError>) StartupStep<A>
```

#### `CalendarAgendaDayHeader`

/ CalendarAgenda.day_header.

```foundation
fn CalendarAgendaDayHeader(day DateTime, compact bool) Label
```

#### `CalendarAgendaEventRow`

/ CalendarAgenda.event_row.

```foundation
fn CalendarAgendaEventRow(evt CalendarEvent) Button
```

#### `CalendarCopyEvents`

/ Copies a list of events.

```foundation
fn CalendarCopyEvents(values Vec<CalendarEvent>) Vec<CalendarEvent>
```

#### `CalendarCopyTexts`

/ Copies a text list.

```foundation
fn CalendarCopyTexts(values List) List
```

#### `CalendarCoversDay`

/ CalendarLayout.covers_day.

```foundation
fn CalendarCoversDay(evt CalendarEvent, day DateTime) bool
```

#### `CalendarDayStart`

/ CalendarLayout.day_start.

```foundation
fn CalendarDayStart(date DateTime) Option<DateTime>
```

#### `CalendarDaysInMonth`

Returns how many days a month has.

```foundation
fn CalendarDaysInMonth(year i32, month i32) i32
```

#### `CalendarDir`

/ LocalProvider.calendar_dir.

```foundation
fn CalendarDir() String
```

#### `CalendarExpand`

/ LocalProvider.expand.

```foundation
fn CalendarExpand(source Vec<CalendarEvent>, start DateTime, end DateTime, calendarId String, fallbackColor String) Vec<CalendarEvent>
```

#### `CalendarFirstWeekday`

Returns the first day of the week for the time locale: 1 for Monday,
7 for Sunday.

```foundation
fn CalendarFirstWeekday() i32
```

#### `CalendarGenerateColor`

/ CalendarManager.generate_color.

```foundation
fn CalendarGenerateColor(seed String) String
```

#### `CalendarHourHeight`

/ CalendarTimeGrid.HOUR_H.

```foundation
fn CalendarHourHeight() i32
```

#### `CalendarManagerDefault`

/ CalendarManager.get_default.

```foundation
fn CalendarManagerDefault() CalendarManager
```

#### `CalendarNavPickerFrom`

/ Reopens a calendar picker through its typed root.

```foundation
fn CalendarNavPickerFrom(widget Widget) Option<CalendarNavPicker>
```

#### `CalendarSameDay`

/ CalendarLayout.same_day.

```foundation
fn CalendarSameDay(a DateTime, b DateTime) bool
```

#### `CalendarSpansDays`

/ CalendarLayout.spans_days.

```foundation
fn CalendarSpansDays(evt CalendarEvent) bool
```

#### `CalendarTimeLabel`

/ CalendarLayout.time_label.

```foundation
fn CalendarTimeLabel(time DateTime) String
```

#### `CalendarTimeRange`

/ CalendarLayout.time_range.

```foundation
fn CalendarTimeRange(evt CalendarEvent) String
```

#### `CalendarTint`

/ CalendarLayout.tint.

```foundation
fn CalendarTint(widget Widget, color String) void
```

#### `CalendarWeekStart`

/ CalendarLayout.week_start.

```foundation
fn CalendarWeekStart(date DateTime) Option<DateTime>
```

#### `CalendarWeekdayLabel`

Returns the name of the weekday shown in a column of a month grid.

```foundation
fn CalendarWeekdayLabel(column i32, abbreviated bool) String
```

#### `CalendarWeekdayName`

Returns the name of a weekday, 1 for Monday to 7 for Sunday.

```foundation
fn CalendarWeekdayName(weekday i32, abbreviated bool) String
```

#### `CallCancellable`

Calls a bus method and allows the caller to cancel it before the timeout.

```foundation
fn CallCancellable(bus Bus, name String, path String, iface String, method String, parameters Variant, flags u32, limit i32, cancel Cancellation, $done fn(Option<Variant>, String) void) void
```

#### `CallCapability`

Calls a method of the app that answers an interface, starting the app
first when it is not running. The handler gets the reply, or nothing and
the reason.

```foundation
fn CallCapability(named String, method String, parameters Variant, $done fn(Option<Variant>, String) void) void
```

#### `CallCapabilityAndForget`

Calls a method of the app that answers an interface and reports only
failures, as warnings.

```foundation
fn CallCapabilityAndForget(named String, method String, parameters Variant) void
```

#### `CallCapabilitySync`

Calls a method of the app that answers an interface and waits for the
reply, starting the app first when it is not running.

```foundation
fn CallCapabilitySync(named String, method String, parameters Variant) Result<Variant, String>
```

#### `CallOf`

/ Reads the call sent by ExportCalls.

```foundation
fn CallOf($item EventItem) Call
```

#### `CancelCapturedCommand`

/ Cancels the current command and suppresses its completion.

```foundation
fn CancelCapturedCommand(&owner CommandCapture) void
```

#### `CancelMotion`

```foundation
fn CancelMotion<T Animatable>(target T, property String) void
```

#### `CapabilityAvailable`

Tells whether an installed app answers an interface.

```foundation
fn CapabilityAvailable(named String) bool
```

#### `CapabilityProvider`

Finds the installed app that answers an interface. The user's
capability files come first, then the system's in their order.

```foundation
fn CapabilityProvider(named String) Option<ContractProvider>
```

#### `CaptureWidget`

Renders a mapped widget into a PNG file and tells whether it worked.

```foundation
fn CaptureWidget(widget Widget, path String) bool
```

#### `CaptureWidgetTexture`

Renders a mapped widget as it shows now, at its own size, or none when
it has no size, no renderer or is not mapped.

```foundation
fn CaptureWidgetTexture(widget Widget) Option<Texture>
```

#### `CarouselFrom`

/ Reopens a carousel through its typed root.

```foundation
fn CarouselFrom(widget Widget) Option<Carousel>
```

#### `Cascade`

Reveals widgets one after the other with a stagger.

```foundation
fn Cascade(widgets Vec<WidgetRef>, preset Preset, step u32, cap u32) AnimationGroup
```

#### `CastI32`

/ The low 32 bits of a 64-bit number read as signed, what the C cast (int) int64 gives.

```foundation
fn CastI32(value i64) i32
```

#### `CastU64`

/ A 64-bit number read as unsigned, what the C cast (uint64) int64 gives.

```foundation
fn CastU64(value i64) u64
```

#### `CastU8`

/ The low 8 bits of a number, what the C cast (char) or (guchar) keeps.

```foundation
fn CastU8(value i64) u8
```

#### `CeilToInt`

Rounds a number up to the next integer, clamped to the i32 range.

```foundation
fn CeilToInt(value f64) i32
```

#### `ChangeOrganization`

Enrolls with a server, code and device name or leaves the organization.

```foundation
fn ChangeOrganization(bus Bus, enroll bool, server String, code String, name String, $done fn(bool, String) void) void
```

#### `CheckModuleAbi`

/ CheckModuleAbi: refuses a module built for another ABI.

```foundation
fn CheckModuleAbi(module FnModule) Result<void, String>
```

#### `ChildTransformOf`

/ Returns the transform of a child, creating it on first use.

```foundation
fn ChildTransformOf(child Widget) ChildTransform
```

#### `ChipId`

/ Returns the id of the chip that came with an event.

```foundation
fn ChipId(item Widget) String
```

#### `ChipOf`

/ Finds the chip a widget is the root of.

```foundation
fn ChipOf(widget Widget) Option<Chip>
```

#### `ChoiceButtonFrom`

/ Reopens a choice control through its typed button.

```foundation
fn ChoiceButtonFrom(widget Widget) Option<ChoiceButton>
```

#### `ChooseOpenFile`

/ Asks for a file to open and posts the chosen path.

```foundation
fn ChooseOpenFile(window IsWindow, title String, filterName String, suffix String, emitter Emitter, code u64) void
```

#### `ChooseSaveFile`

/ Asks where to save a file and posts the chosen path.

```foundation
fn ChooseSaveFile(window IsWindow, title String, initialName String, emitter Emitter, code u64) void
```

#### `ChooseWatchFace`

Makes a watch face current.

```foundation
fn ChooseWatchFace(face WatchFaceProvider) void
```

#### `CircularProgressFrom`

Wraps a ring made by NewCircularProgress.

```foundation
fn CircularProgressFrom(widget Widget) CircularProgress
```

#### `ClaimWindowStartEdge`

Counts a view claiming the start edge of its window, so the window
stops opening its sidebar drawer from that edge while the claim holds.

```foundation
fn ClaimWindowStartEdge(widget Widget, claim bool) bool
```

#### `ClampMaximum`

Returns the widest a clamp lets its child grow.

```foundation
fn ClampMaximum(clamp Widget) i32
```

#### `ClearBox`

Removes every child of a box.

```foundation
fn ClearBox(box Box) void
```

#### `ClearThemeOverride`

/ Drops the forced colour mode.

```foundation
fn ClearThemeOverride() void
```

#### `ClipboardHasOnlyImage`

/ Reports whether clipboard data offers an image and no text.

```foundation
fn ClipboardHasOnlyImage(widget Widget) bool
```

#### `CloneOption`

/ Returns another owner of what an option holds.

```foundation
fn CloneOption<T>(value Option<T>, clone fn(T) T) Option<T>
```

#### `CloseCommandInput`

```foundation
fn CloseCommandInput(process CommandProcess) void
```

#### `CloseDialogOf`

/ Closes the dialog a window belongs to, as its CloseDialog does. False when the window is not a dialog.

```foundation
fn CloseDialogOf(window Window) bool
```

#### `ClosePortalDescriptor`

/ Closes a descriptor that OpenCamera gave.

```foundation
fn ClosePortalDescriptor(descriptor i32) void
```

#### `CloseScreenShare`

/ Ends a screen share for everyone who sees it, waiting at most two seconds.

```foundation
fn CloseScreenShare(session String) void
```

#### `ColorCss`

Formats a colour for CSS as rgba(r, g, b, a).

```foundation
fn ColorCss(color Color) String
```

#### `ColorFormatFromId`

Returns the format with an identifier, or Hex when none matches.

```foundation
fn ColorFormatFromId(id String) ColorFormat
```

#### `ColorFormatId`

Returns the stable identifier of a format, as stored in settings.

```foundation
fn ColorFormatId(notation ColorFormat) String
```

#### `ColorFormatLabel`

Returns the name of a format as shown to people.

```foundation
fn ColorFormatLabel(notation ColorFormat) String
```

#### `ColorFromHex`

Parses #rgb, #rgba, #rrggbb or #rrggbbaa, with or without the #.

```foundation
fn ColorFromHex(source String) Option<Color>
```

#### `ColorHex`

Formats a colour as #rrggbb, ignoring alpha.

```foundation
fn ColorHex(color Color) String
```

#### `ColorHexWith`

Formats a colour as #rrggbb, adding the alpha byte when the colour is
translucent or when alpha is asked for.

```foundation
fn ColorHexWith(color Color, alpha bool, upper bool) String
```

#### `ColorSchemePreviewFrom`

Reconstructs a ColorSchemePreview handle from its widget pointer.

SAFETY: pointer must be a widget created by NewColorSchemePreview.

```foundation
fn ColorSchemePreviewFrom(widget Widget) ColorSchemePreview
```

#### `ColorSchemeRowFrom`

Reconstructs a ColorSchemeRow handle from its list row pointer.

SAFETY: pointer must be a list row created by NewColorSchemeRow.

```foundation
fn ColorSchemeRowFrom(widget Widget) ColorSchemeRow
```

#### `ColorSwatchFrom`

Wraps a swatch made by NewColorSwatch.

```foundation
fn ColorSwatchFrom(widget Widget) ColorSwatch
```

#### `ColorValue`

Converts a #rrggbb colour to a 0xRRGGBB number.

```foundation
fn ColorValue(hex String) u32
```

#### `CommandFlagsCapture`

/ Captures the standard output and error of the program.

```foundation
fn CommandFlagsCapture() u32
```

#### `CommandFlagsQuiet`

/ Hides the output of the program.

```foundation
fn CommandFlagsQuiet() u32
```

#### `CommandLineArguments`

/ Reads the arguments of a command line forwarded by another instance.

```foundation
fn CommandLineArguments(item EventItem) List
```

#### `CommandLineDirectory`

/ Reads the working directory of a forwarded command line.

```foundation
fn CommandLineDirectory(item EventItem) String
```

#### `CommandLineRequest`

/ Reads the files among command line arguments as an open request, or an activation when there are none.

```foundation
fn CommandLineRequest(arguments List, directory String) Option<StartupRequest>
```

#### `CommandList`

/ Copies a text list into the form LaunchCommand takes for its words.

```foundation
fn CommandList(values List) own List<String>
```

#### `CommandPaletteFrom`

Wraps a palette made by NewCommandPalette.

```foundation
fn CommandPaletteFrom(pointer Widget) CommandPalette
```

#### `CommandVector`

/ Copies a text list into the form LaunchSubprocess takes for its arguments and its environment.

```foundation
fn CommandVector(values List) Vec<String>
```

#### `CompareFilenames`

/ Compares file names the way people read them: numbers by their value, a dot before anything else.

```foundation
fn CompareFilenames(left String, right String) i32
```

#### `CompareLines`

/ Lists the runs of lines that differ between two texts.

```foundation
fn CompareLines(oldText String, newText String) Vec<LineChange>
```

#### `ComposeMessage`

/ Starts writing to a person in the messaging app.

```foundation
fn ComposeMessage(person String, address String, content String) void
```

#### `ComputeAvailable`

Tells whether sinty-compute is installed.

```foundation
fn ComputeAvailable() bool
```

#### `ComputeKey`

Derives a cache key from a kind and the bytes that identify the input.

```foundation
fn ComputeKey(kind String, data Bytes) own Bytes
```

#### `ComputePrimaryColor`

Finds the most vibrant pixel of an image and returns it as a CSS hex
string, "#555555" when every pixel is muted and "#3584e4" when the image
cannot be loaded.

```foundation
fn ComputePrimaryColor(path String) String
```

#### `Conceal`

Fades a widget out; a motion bin around it also slides or shrinks it
with the preset.

```foundation
fn Conceal(widget Widget, preset Preset, delay u32) AnimationGroup
```

#### `ConfigureWatchFace`

Updates a native view after a setting changes.

```foundation
fn ConfigureWatchFace(widget Widget, face WatchFaceProvider) void
```

#### `ConflictedCopyBody`

Returns the body of a copy kept when two edits of a note cannot be
merged: the first line is marked as a conflicted copy.

```foundation
fn ConflictedCopyBody(content String) String
```

#### `ConicGradient`

/ Paints a gradient around a centre, rotated by an angle in degrees.

```foundation
fn ConicGradient(snapshot Snapshot, x f64, y f64, radius f64, angle f64, stops Vec<ColorStop>) void
```

#### `ConnectActionStateChanged`

```foundation
fn ConnectActionStateChanged(group IsActionGroup, $handler fn(String, Variant) void) Subscription
```

#### `ConnectMenuChanged`

```foundation
fn ConnectMenuChanged(model MenuModel, $changed fn(MenuModel) void) Subscription
```

#### `ConnectThemeModeChanged`

```foundation
fn ConnectThemeModeChanged($handler fn() void) i32
```

#### `ContainBounds`

Returns the largest rectangle of a content aspect that fits a size,
centred in it.

```foundation
fn ContainBounds(width f64, height f64, contentWidth f64, contentHeight f64) Bounds
```

#### `ContentBinFloor`

Floor under which a content bin clips its child instead of forcing the
window wider.

```foundation
fn ContentBinFloor() i32
```

#### `ContentTypeIcon`

Returns the themed icon of a content type, or the generic text icon when
the type is unknown.

```foundation
fn ContentTypeIcon(kind String) Icon
```

#### `ContextMenuFrom`

```foundation
fn ContextMenuFrom(widget Widget) ContextMenu
```

#### `ContextRibbonOf`

Returns the ribbon a widget is, if it was made by NewContextRibbon.

```foundation
fn ContextRibbonOf(widget Widget) Option<ContextRibbon>
```

#### `ContractCalendar`

The interface of apps that keep a calendar.

```foundation
fn ContractCalendar() String
```

#### `ContractCollab`

The interface of apps that share documents for editing together.

```foundation
fn ContractCollab() String
```

#### `ContractColors`

The interface of apps that pick colours.

```foundation
fn ContractColors() String
```

#### `ContractMail`

The interface of apps that send mail.

```foundation
fn ContractMail() String
```

#### `ContractMaps`

The interface of apps that show places on a map.

```foundation
fn ContractMaps() String
```

#### `ContractMessages`

The interface of apps that send messages.

```foundation
fn ContractMessages() String
```

#### `ContractNotes`

The interface of apps that keep notes.

```foundation
fn ContractNotes() String
```

#### `ContractProviderFromFile`

Reads a provider from a capability file; files that do not name a
valid interface, bus name and object path give nothing.

```foundation
fn ContractProviderFromFile(path String) Option<ContractProvider>
```

#### `ContractSpreadsheet`

The interface of apps that edit spreadsheets.

```foundation
fn ContractSpreadsheet() String
```

#### `ContractTasks`

The interface of apps that keep tasks.

```foundation
fn ContractTasks() String
```

#### `ContractTranslate`

The interface of apps that translate text for people.

```foundation
fn ContractTranslate() String
```

#### `ContractTranslation`

The interface of services that translate text for other apps.

```foundation
fn ContractTranslation() String
```

#### `ContractWeather`

The interface of apps that report the weather.

```foundation
fn ContractWeather() String
```

#### `ContrastForegroundFor`

Returns white or the dark accent text colour, whichever reads better
on a background; white wins from a ratio of 3.

```foundation
fn ContrastForegroundFor(background String) String
```

#### `ContrastRatio`

Returns the WCAG contrast ratio of two colours, from 1 to 21.

```foundation
fn ContrastRatio(first Color, second Color) f64
```

#### `CopyDispatcher`

/ Another handle on a UI loop, when there is one.

```foundation
fn CopyDispatcher(dispatcher Option<UiDispatcher>) Option<UiDispatcher>
```

#### `CopyText`

/ Copies text to the clipboard of a widget's display.

```foundation
fn CopyText(widget Widget, value String) void
```

#### `CopyTextToDisplay`

/ Copies text to the default display clipboard.

```foundation
fn CopyTextToDisplay(value String) void
```

#### `Cosine`

Returns the cosine of an angle in radians.

```foundation
fn Cosine(value f64) f64
```

#### `CreateAppMenuPopover`

Creates a popover with the menu bar of an application, if it has one.

```foundation
fn CreateAppMenuPopover(application Application) Option<PopoverMenu>
```

#### `Crossfade`

Fades one widget out and another in; the first is hidden at the end.

```foundation
fn Crossfade(from Widget, to Widget) AnimationGroup
```

#### `CurrentAccent`

Returns the accent colour the desktop uses now.

```foundation
fn CurrentAccent() Color
```

#### `CurrentAccentForeground`

Returns the text colour drawn over the current accent.

```foundation
fn CurrentAccentForeground() Color
```

#### `CurrentAccentForegroundHex`

Returns the text colour drawn over the current accent as #rrggbb.

```foundation
fn CurrentAccentForegroundHex() String
```

#### `CurrentAccentHex`

Returns the accent colour the desktop uses now as #rrggbb.

```foundation
fn CurrentAccentHex() String
```

#### `CurrentEnvironment`

/ Lists the process environment as NAME=value entries.

```foundation
fn CurrentEnvironment() List
```

#### `CurrentGlassTuning`

```foundation
fn CurrentGlassTuning() GlassTuning
```

#### `CurrentWatchFace`

Returns the selected face, falling back to Meridian for a missing provider.

```foundation
fn CurrentWatchFace(faces Vec<WatchFaceProvider>) String
```

#### `CurveCss`

Returns a curve as a CSS timing function.

```foundation
fn CurveCss(curve Curve) String
```

#### `CurveCssName`

Returns the CSS name of a curve, as in --motion-curve-enter.

```foundation
fn CurveCssName(curve Curve) String
```

#### `CurveEase`

Returns the eased progress of a curve at a linear progress t.

```foundation
fn CurveEase(curve Curve, t f64) f64
```

#### `CurvePoints`

Returns the bezier control points of a curve.

```foundation
fn CurvePoints(curve Curve) CurveControl
```

#### `CustomWidgetOf`

```foundation
fn CustomWidgetOf(widget Widget) CustomWidget
```

#### `DBusActionGroupGet`

/ g_dbus_action_group_get: the remote action group exported at path by the owner.

```foundation
fn DBusActionGroupGet(owner String, path String) DBusActionGroup
```

#### `DBusMenuModelGet`

/ g_dbus_menu_model_get: the remote org.gtk.Menus model exported at path by the owner.

```foundation
fn DBusMenuModelGet(owner String, path String) MenuModel
```

#### `DaemonHold`

/ Keeps the running program alive until DaemonRelease.

```foundation
fn DaemonHold() void
```

#### `DaemonQuit`

/ Ends the running program after the current event.

```foundation
fn DaemonQuit() void
```

#### `DaemonRelease`

/ Ends one DaemonHold; the program ends when nothing holds it for the idle time.

```foundation
fn DaemonRelease() void
```

#### `DaemonRunning`

```foundation
fn DaemonRunning(owner Widget, key String) bool
```

#### `DataGridViewFrom`

/ Reopens a data grid through its typed root.

```foundation
fn DataGridViewFrom(widget Widget) Option<DataGridView>
```

#### `DataListViewFrom`

/ Reopens a table through its typed root.

```foundation
fn DataListViewFrom(widget Widget) Option<DataListView>
```

#### `DbusmenuMenuitemChild`

/ Dbusmenu.Menuitem.get_children entry at index.

```foundation
fn DbusmenuMenuitemChild(item DbusmenuMenuitem, itemIndex i32) Option<DbusmenuMenuitem>
```

#### `DbusmenuMenuitemChildCount`

/ Dbusmenu.Menuitem.get_children count.

```foundation
fn DbusmenuMenuitemChildCount(item DbusmenuMenuitem) i32
```

#### `DbusmenuMenuitemEventActivated`

/ Dbusmenu.MENUITEM_EVENT_ACTIVATED.

```foundation
fn DbusmenuMenuitemEventActivated() String
```

#### `DbusmenuMenuitemEventClosed`

/ Dbusmenu.MENUITEM_EVENT_CLOSED.

```foundation
fn DbusmenuMenuitemEventClosed() String
```

#### `DbusmenuMenuitemEventOpened`

/ Dbusmenu.MENUITEM_EVENT_OPENED.

```foundation
fn DbusmenuMenuitemEventOpened() String
```

#### `DeclarativeShareTargetFromFile`

/ DeclarativeShareTarget.from_file.

```foundation
fn DeclarativeShareTargetFromFile(filePath String) Option<DeclarativeShareTarget>
```

#### `DeclarativeShareTargetGroup`

/ DeclarativeShareTarget.GROUP.

```foundation
fn DeclarativeShareTargetGroup() String
```

#### `DecodeScaledImage`

Decodes an image held in memory and scales it to fit a size in pixels.

```foundation
fn DecodeScaledImage(data Bytes, width i32, height i32) Result<ScaledImage, ImageLoadError>
```

#### `DecorationLayout`

Returns the window button layout, such as ":minimize,maximize,close":
the desktop preference first, then the toolkit setting.

```foundation
fn DecorationLayout() String
```

#### `DefaultAppForType`

/ Returns the default application for the content type.

```foundation
fn DefaultAppForType(mime String) Option<DesktopApp>
```

#### `DefaultApplication`

/ Returns the registered application of the current process.

```foundation
fn DefaultApplication() Option<Application>
```

#### `DefaultAssetLibrary`

/ Returns the shared asset library for the UI loop.

```foundation
fn DefaultAssetLibrary() AssetLibrary
```

#### `DefaultAssetLibraryPath`

Returns the library file: SINGULARITY_ASSET_LIBRARY when set, otherwise
singularity/library/assets.json in the user data folder.

```foundation
fn DefaultAssetLibraryPath() String
```

#### `DefaultFocusStatus`

/ Returns the shared Focus state, connected on first use.

```foundation
fn DefaultFocusStatus() FocusStatus
```

#### `DefaultNoteStore`

/ Returns the shared store, loading notes and starting its directory watch.

```foundation
fn DefaultNoteStore() NoteStore
```

#### `DefaultNotesDir`

Returns the notes folder: SINGULARITY_NOTES_DIR when set, otherwise
singularity/notes in the user data folder.

```foundation
fn DefaultNotesDir() String
```

#### `DefaultScreenReaderConfig`

/ Returns the configuration of a system that says nothing about its screen reader.

```foundation
fn DefaultScreenReaderConfig() ScreenReaderConfig
```

#### `DefaultSpellChecker`

```foundation
fn DefaultSpellChecker() SpellChecker
```

#### `DescribeAction`

/ Gives a shortcut the name and the group the desktop lists it under; an empty group keeps the one of the menu bar.

```foundation
fn DescribeAction(detailedAction String, label String, group String) void
```

#### `DescribedAppArea`

Returns the area of an app whose described settings carry the profile
flag, or nothing when the app describes none.

```foundation
fn DescribedAppArea(appId String, label String, iconName String) Option<ProfileArea>
```

#### `DescribedApps`

Returns the ids of the apps that describe their settings, each once,
the user folder first.

```foundation
fn DescribedApps() List
```

#### `DesktopAppForExecutable`

/ Finds an installed application by desktop id, then by executable basename.

```foundation
fn DesktopAppForExecutable(name String) Option<DesktopApp>
```

#### `DesktopAppForFile`

/ Finds the application whose desktop file is at the given path.

```foundation
fn DesktopAppForFile(filename String) Option<DesktopApp>
```

#### `DesktopAppForId`

/ Finds an installed application by desktop id and uses its display name.

```foundation
fn DesktopAppForId(id String) Option<DesktopApp>
```

#### `DesktopAppForProcess`

Finds the app a process belongs to: the desktop file its launcher
recorded in its environment, then the app for its program name.

```foundation
fn DesktopAppForProcess(pid i32) Option<DesktopApp>
```

#### `DesktopAppInstalled`

Tells whether an application with this id, without .desktop, is
installed.

```foundation
fn DesktopAppInstalled(appId String) bool
```

#### `DesktopApps`

/ Lists installed applications with a desktop id in system order.

```foundation
fn DesktopApps() Vec<DesktopApp>
```

#### `DetailPaneFrom`

/ Wraps a detail pane found by walking the widget tree.

```foundation
fn DetailPaneFrom(widget Widget) DetailPane
```

#### `DeviceScale`

Returns the scale of the surface a widget draws on, such as 2 on a
HiDPI output, or its integer scale factor before it is shown.

```foundation
fn DeviceScale(widget Widget) f64
```

#### `DeviceTreeCompatibles`

/ The names in /proc/device-tree/compatible, in order; empty when the file cannot be read.

```foundation
fn DeviceTreeCompatibles() List
```

#### `DisconnectThemeModeChanged`

```foundation
fn DisconnectThemeModeChanged(id i32) void
```

#### `DiscoverGitRepo`

/ Finds the top folder of the repository a folder belongs to.

```foundation
fn DiscoverGitRepo(directory String, $done fn(Option<String>) void) void
```

#### `DispatchWork`

Cancels work with its widget and applies the result on the main thread.

```foundation
fn DispatchWork(&queue Async<u8>, owner Widget, qos Qos, $work transferable fn(Cancellation) Option<transferable fn() void>) void
```

#### `DockMenuReplyPathFor`

/ Returns the D-Bus reply object path for a dock menu app id.

```foundation
fn DockMenuReplyPathFor(appId String) String
```

#### `DragLiftDimOpacity`

Returns the opacity an item keeps in place while it is dragged.

```foundation
fn DragLiftDimOpacity() f64
```

#### `DragLiftScale`

Returns how much a dragged item grows as it lifts.

```foundation
fn DragLiftScale() f64
```

#### `DragLiftShadowRoom`

Returns the room around a drag icon for its shadow.

```foundation
fn DragLiftShadowRoom() i32
```

#### `DrawnNumbersOf`

/ Animates custom numbers stored by a drawn widget.

```foundation
fn DrawnNumbersOf(widget Widget) DrawnNumbers
```

#### `DriveConditionParse`

Reads the condition text the service reports.

```foundation
fn DriveConditionParse(value String) DriveCondition
```

#### `DriveHealthAll`

Lists every drive the health service knows.

```foundation
fn DriveHealthAll($done fn(Option<Vec<DriveHealth>>, String) void) void
```

#### `DriveHealthBusName`

Returns the bus name of the disk health service.

```foundation
fn DriveHealthBusName() String
```

#### `DriveHealthExplain`

Explains every reason behind the condition, one per line.

```foundation
fn DriveHealthExplain(health DriveHealth) String
```

#### `DriveHealthFrom`

Reads one drive record from a variant.

```foundation
fn DriveHealthFrom(value Variant) Option<DriveHealth>
```

#### `DriveHealthIcon`

Returns the icon that marks the condition.

```foundation
fn DriveHealthIcon(health DriveHealth) String
```

#### `DriveHealthInterface`

Returns the interface of the disk health service.

```foundation
fn DriveHealthInterface() String
```

#### `DriveHealthLookup`

Asks the health of one device; nothing when it is not known.

```foundation
fn DriveHealthLookup(device String, $done fn(Option<DriveHealth>, String) void) void
```

#### `DriveHealthMonitorNew`

Starts following the health service.

```foundation
fn DriveHealthMonitorNew($changed fn(String, DriveCondition, List, bool) void) DriveHealthMonitor
```

#### `DriveHealthMonitorStop`

Stops following the health service.

```foundation
fn DriveHealthMonitorStop(monitor DriveHealthMonitor) void
```

#### `DriveHealthObjectPath`

Returns the object path of the disk health service.

```foundation
fn DriveHealthObjectPath() String
```

#### `DriveHealthReasonText`

Explains one reason code.

```foundation
fn DriveHealthReasonText(reason String) String
```

#### `DriveHealthServiceRunning`

Tells whether the health service owns its name on the system bus.

```foundation
fn DriveHealthServiceRunning($done fn(bool) void) void
```

#### `DriveHealthSummary`

Describes the condition in one line.

```foundation
fn DriveHealthSummary(health DriveHealth) String
```

#### `DriveHealthTroubled`

Tells whether the drive is worn or failing.

```foundation
fn DriveHealthTroubled(health DriveHealth) bool
```

#### `DropChildren`

/ Removes every child of a box and ends the ones nothing takes over by the next turn of the loop.

```foundation
fn DropChildren(box Box) void
```

#### `DurationCssName`

Returns the CSS name of a duration, as in --motion-duration-medium.

```foundation
fn DurationCssName(duration Duration) String
```

#### `DurationExitMs`

Returns the milliseconds of a duration when something leaves.

```foundation
fn DurationExitMs(duration Duration) u32
```

#### `DurationMs`

Returns the milliseconds of a duration.

```foundation
fn DurationMs(duration Duration) u32
```

#### `EmailRowFrom`

Reconstructs an EmailRow handle from its list row pointer.

SAFETY: pointer must be a list row created by NewEmailRow.

```foundation
fn EmailRowFrom(widget Widget) EmailRow
```

#### `EndPresenting`

/ Ends a presentation started with BeginPresenting.

```foundation
fn EndPresenting(cookie u32) void
```

#### `EnterBackgroundWork`

Lowers the calling thread now; Finish restores it.

```foundation
fn EnterBackgroundWork() BackgroundWork
```

#### `EnterPopover`

Fades a popover in and grows its content from its anchor.

```foundation
fn EnterPopover(popover Popover) void
```

#### `EnterScale`

Returns the scale something enters from.

```foundation
fn EnterScale() f64
```

#### `EntryRowOf`

```foundation
fn EntryRowOf(widget Widget) Option<EntryRow>
```

#### `EvaluateHotCorner`

Decides which hot corner a pointer at x hints at on an output of width
w, and whether it pushed far enough into the edge to arm it. lastX is
the previous position, or a negative number when unknown.

```foundation
fn EvaluateHotCorner(w i32, x f64, lastX f64, cornerSize i32, edgeTrigger i32, leftEnabled bool, rightEnabled bool, leftCorner i32, rightCorner i32) HotCornerHit
```

#### `ExchangeHttp`

/ Sends a call and returns the answer. Blocks: call it from a worker.

```foundation
fn ExchangeHttp(call HttpCall) Result<HttpAnswer, String>
```

#### `ExchangeHttpBytes`

/ ExchangeHttp with body in place of the Body of the call.

```foundation
fn ExchangeHttpBytes(call HttpCall, $body own Bytes) Result<HttpAnswer, String>
```

#### `ExchangeOverSocket`

/ Connects, sends request and returns what the peer sends back until it closes the connection, at
/ most limit bytes. Blocks: call it from a worker.

```foundation
fn ExchangeOverSocket(host String, port u16, tls bool, trustAny bool, request Bytes, limit u64, timeoutSeconds u32) Result<own Bytes, String>
```

#### `ExchangeOverUnixSocket`

/ Exchanges one byte request with a local stream and reads until EOF.

```foundation
fn ExchangeOverUnixSocket(path String, request Bytes, limit u64, seconds u32) Result<own Bytes, String>
```

#### `ExchangeOverUnixSocketCancellable`

/ Exchanges one byte request with a local stream, interruptible by the token.

```foundation
fn ExchangeOverUnixSocketCancellable(path String, request Bytes, limit u64, seconds u32, cancel Cancellation) Result<own Bytes, String>
```

#### `ExcludePageTransition`

/ Keeps page motion off a stack.

```foundation
fn ExcludePageTransition(stack Stack) void
```

#### `ExcludePopoverMotion`

Keeps the entrance motion off a popover.

```foundation
fn ExcludePopoverMotion(popover Popover) void
```

#### `ExitFactor`

Returns how much shorter an exit is than an entrance.

```foundation
fn ExitFactor() f64
```

#### `ExitScale`

Returns the scale something leaves to.

```foundation
fn ExitScale() f64
```

#### `ExpanderRowFrom`

Returns the expander row whose list row is a widget.

```foundation
fn ExpanderRowFrom(row Widget) ExpanderRow
```

#### `Exponential`

Returns e raised to a power.

```foundation
fn Exponential(value f64) f64
```

#### `ExportActionAccels`

/ Exports the keyboard shortcuts of an application on its object path, for the lists the desktop shows.

```foundation
fn ExportActionAccels(app Application, bus Bus, path String) Result<own Export, String>
```

#### `ExportAppAgent`

Serves the system agent at the application path. Every call reaches
the loop as code; read it with AgentCallOf.

```foundation
fn ExportAppAgent(application Application, emitter Emitter, code u64) Result<own Export, String>
```

#### `ExportCalls`

Exports an object implementing one interface of an introspection
document. Every call reaches the application loop as code, with the
call as the event item; read it with CallOf and reply from the loop.

```foundation
fn ExportCalls(bus Bus, path String, xml String, iface String, emitter Emitter, code u64) Result<own Export, String>
```

#### `ExportMigration`

Serves dev.sinty.Migration1 at the object path of an application.
Every call reaches the loop as code; hand it to MigrationService.

```foundation
fn ExportMigration(application Application, emitter Emitter, code u64) Result<own MigrationExport, String>
```

#### `ExportMotionDebugIfRequested`

Exports dev.sinty.MotionDebug on the session bus once, when
SINGULARITY_MOTION_DEBUG is 1, so tests can drive the motion clock and
capture windows.

```foundation
fn ExportMotionDebugIfRequested() void
```

#### `ExportSearchProvider`

Serves the desktop search at the application path plus
"/SearchProvider". Every call reaches the loop as code; read it with
SearchCallOf and answer with the Reply functions.

```foundation
fn ExportSearchProvider(application Application, emitter Emitter, code u64) Result<own Export, String>
```

#### `ExportStartupBoot`

Exports the start-up state of an application as dev.sinty.Startup1 at
its object path: the plan kind, the state, the report, and a Milestone
signal for every milestone reached. The export lasts until dropped.

```foundation
fn ExportStartupBoot(app Application, bus Bus, path String) Result<own Export, String>
```

#### `ExtractPrimaryColor`

Returns the dominant colour of an image as a CSS hex string, from memory,
the accent-colors cache file or a new computation.

```foundation
fn ExtractPrimaryColor(path String) String
```

#### `FailIntent`

Answers an intent with a failure the system agent shows.

```foundation
fn FailIntent(call AgentCall, failure IntentFailure, message String) void
```

#### `FailIntentWithCode`

/ Answers an intent with a failure of GIO by its number, as an error of the domain G_IO_ERROR.

```foundation
fn FailIntentWithCode(call AgentCall, code i32, message String) void
```

#### `FailUnknownIntent`

Answers an unknown intent.

```foundation
fn FailUnknownIntent(call AgentCall) void
```

#### `FileActionFromFile`

/ Reads an entry declared in a key file; none when it is not valid or names no way to run it.

```foundation
fn FileActionFromFile(path String) Option<FileAction>
```

#### `FileEventArrived`

Tells whether an event created or brought a file into the folder.

```foundation
fn FileEventArrived(event FileEvent) bool
```

#### `FileExists`

Tells whether a path exists.

```foundation
fn FileExists(path String) bool
```

#### `FileHistoryEnabled`

Tells whether the desktop keeps a history of opened files, so apps
and the dock may list recent documents. Unknown means yes.

```foundation
fn FileHistoryEnabled() bool
```

#### `FileStem`

Returns a file name without its last extension.

```foundation
fn FileStem(name String) String
```

#### `FilesPluginHandle`

/ The text the entry of a module returns for its plugin.

```foundation
fn FilesPluginHandle(plugin FilesPlugin) String
```

#### `FillCheckerboard`

Fills the current path with a light checkerboard of 8 pixel cells, the
backdrop for translucent colours, and clears the path.

```foundation
fn FillCheckerboard(canvas Canvas, width f64, height f64) void
```

#### `FindApp`

Finds an installed application by id, with or without .desktop, also
among the desktop files of the user that the menu has not indexed yet.

```foundation
fn FindApp(appId String) Option<AppInfo>
```

#### `FindData`

Finds a data file below the XDG data directories.

Returns an empty String when no directory has it.

```foundation
fn FindData(relative String) String
```

#### `FindFreeCell`

Walks down then right from a cell, one grid step at a time, until taken
reports a free cell; a column that passes bottom wraps to originY.

```foundation
fn FindFreeCell(start GridCell, originY i32, grid i32, bottom i32, taken fn(i32, i32) bool) GridCell
```

#### `FindLocaleFolder`

/ Gives the first folder that holds a catalog of a domain for one of the languages.

```foundation
fn FindLocaleFolder(domain String, folders List, languages List) Option<String>
```

#### `FindOneTimeCode`

Finds the one-time code in a message: the candidate closest to a code
keyword, or a web OTP line bound to a domain. Title and sender help name
the service and may be empty.

```foundation
fn FindOneTimeCode(title String, body String, sender String) Option<OneTimeCode>
```

#### `FindThemeDirectory`

Returns the folder of an installed theme that ships a Singularity
style sheet, or an empty text.

```foundation
fn FindThemeDirectory(name String) String
```

#### `FinishProcess`

Ends the process with status once its loop is over, leaving the memory
it still holds to the system.

```foundation
fn FinishProcess(status i32) void
```

#### `FinishSnapshotCrossfades`

/ Ends all running crossfades.

```foundation
fn FinishSnapshotCrossfades() void
```

#### `FlashScreen`

Shows the faint veil of a screenshot over every window.

```foundation
fn FlashScreen() void
```

#### `FloatOf`

Converts a 64-bit integer to a float.

```foundation
fn FloatOf(value i64) f64
```

#### `FloatOfInt`

Converts a 32-bit integer to a float.

```foundation
fn FloatOfInt(value i32) f64
```

#### `FloatOfUnsigned`

Converts an unsigned 32-bit integer to a float.

```foundation
fn FloatOfUnsigned(value u32) f64
```

#### `FnModuleAbiVersion`

/ FnModuleAbiVersion: the ABI major expected from every Fn module.

```foundation
fn FnModuleAbiVersion() u32
```

#### `FocusBusName`

/ The bus name of the Focus state of the shell.

```foundation
fn FocusBusName() String
```

#### `FocusInterface`

/ The interface of the Focus state of the shell.

```foundation
fn FocusInterface() String
```

#### `FocusIsCancel`

/ Tells whether a widget is marked as the cancel one.

```foundation
fn FocusIsCancel(widget Widget) bool
```

#### `FocusIsCovered`

Tells whether something drawn over an overlay covers the centre of a
widget, seen from a root widget.

```foundation
fn FocusIsCovered(widget Widget, root Widget) bool
```

#### `FocusIsPrimary`

/ Tells whether a widget is marked primary or is a suggested action.

```foundation
fn FocusIsPrimary(widget Widget) bool
```

#### `FocusKey`

/ Returns the widget's focus key, if it has one.

```foundation
fn FocusKey(widget Widget) Option<String>
```

#### `FocusObjectPath`

/ The object path of the Focus state of the shell.

```foundation
fn FocusObjectPath() String
```

#### `FocusPathOf`

Returns the child index of each step from root down to target.

```foundation
fn FocusPathOf(target Widget, root Widget) Vec<i32>
```

#### `FocusRetarget`

/ Asks the window of a widget to move focus to the widget with the key.

```foundation
fn FocusRetarget(widget Widget, key String) void
```

#### `FocusRingInterpolate`

```foundation
fn FocusRingInterpolate(from ringRect, to ringRect, t f64) ringRect
```

#### `FocusRingTarget`

/ Returns the widget the ring goes around for a focused widget.

```foundation
fn FocusRingTarget(focus Widget) WidgetRef
```

#### `FocusSetCancel`

/ Marks a widget as the one that cancels its surface.

```foundation
fn FocusSetCancel(widget Widget, cancel bool) void
```

#### `FocusSetKey`

/ Tags a widget with the key windows use to find it again.

```foundation
fn FocusSetKey(widget Widget, key Option<String>) void
```

#### `FocusSetPrimary`

/ Marks a widget as the one a window focuses first.

```foundation
fn FocusSetPrimary(widget Widget, primary bool) void
```

#### `FoldAngleProperty`

Returns the D-Bus property with the hinge angle.

```foundation
fn FoldAngleProperty() String
```

#### `FoldCatalogEnv`

Returns the environment variable naming a fold catalog to use instead
of the installed ones.

```foundation
fn FoldCatalogEnv() String
```

#### `FoldClosedBelow`

Returns the hinge angle below which the device counts as closed.

```foundation
fn FoldClosedBelow() f64
```

#### `FoldDefault`

/ Returns the shared fold tracker, loading its device description on first use.

```foundation
fn FoldDefault() Fold
```

#### `FoldDescriptionForConvertible`

Returns the description used for a convertible laptop without a
catalog entry.

```foundation
fn FoldDescriptionForConvertible() FoldDescription
```

#### `FoldDescriptionPick`

Picks the catalog entry for the running device from its device-tree
compatibles, its DMI product name or its model; a single entry without
match rules always applies.

```foundation
fn FoldDescriptionPick(catalog String, compatibles List, product String, model String) Option<FoldDescription>
```

#### `FoldFlatFrom`

Returns the hinge angle from which the device counts as flat.

```foundation
fn FoldFlatFrom() f64
```

#### `FoldHingeOffset`

Returns where a vertical hinge crosses a widget, from its left edge, when
the widget fills a maximized window on the inner screen of a half-open
foldable.

```foundation
fn FoldHingeOffset(widget Widget) Option<i32>
```

#### `FoldIsBuiltin`

Tells whether a connector names a built-in panel.

```foundation
fn FoldIsBuiltin(connector String) bool
```

#### `FoldIsConvertibleChassis`

Tells whether a DMI chassis type is a convertible or a detachable.

```foundation
fn FoldIsConvertibleChassis(chassisType String) bool
```

#### `FoldLoadDescription`

Finds the description of the running device: from the catalog named by
SINTY_FOLD_CATALOG, or from /etc/sinty/fold.json and the installed
singularity/folds.json files, or from a convertible chassis type.

```foundation
fn FoldLoadDescription() Option<FoldDescription>
```

#### `FoldModelMatches`

Tells whether a model name is a catalog model name, whole: Flip7 FE
matches Flip7, Flip70 does not.

```foundation
fn FoldModelMatches(model String, wanted String) bool
```

#### `FoldMonitorHeight`

Returns the height of a monitor in device pixels.

```foundation
fn FoldMonitorHeight(monitor Monitor) i32
```

#### `FoldMonitorWidth`

Returns the width of a monitor in device pixels.

```foundation
fn FoldMonitorWidth(monitor Monitor) i32
```

#### `FoldPostureFor`

Returns the posture for a lid state, a hinge angle in degrees, negative
when unknown, and the tablet mode switch.

```foundation
fn FoldPostureFor(lidClosed bool, hingeAngle f64, tabletMode bool) FoldPosture
```

#### `FoldPostureId`

Returns the id of a posture, such as half-open.

```foundation
fn FoldPostureId(posture FoldPosture) String
```

#### `FoldPostureIsOpen`

Tells whether a posture shows the inner screen.

```foundation
fn FoldPostureIsOpen(posture FoldPosture) bool
```

#### `FoldPostureIsTablet`

Tells whether a posture is used as a tablet.

```foundation
fn FoldPostureIsTablet(posture FoldPosture) bool
```

#### `FoldScreenBuiltin`

Returns the connector name that stands for any built-in panel.

```foundation
fn FoldScreenBuiltin() String
```

#### `FoldTabletProperty`

Returns the D-Bus property with the tablet mode switch.

```foundation
fn FoldTabletProperty() String
```

#### `FoldTabletop`

Returns where a horizontal hinge crosses a widget, from its top edge,
when a foldable stands half open like a laptop.

```foundation
fn FoldTabletop(widget Widget) Option<i32>
```

#### `FoldTentFrom`

Returns the hinge angle from which the device counts as a tent.

```foundation
fn FoldTentFrom() f64
```

#### `FoldTentUntil`

Returns the hinge angle from which the device counts as folded back.

```foundation
fn FoldTentUntil() f64
```

#### `FolderNames`

/ Lists the names in a directory.

```foundation
fn FolderNames(path String) List
```

#### `FontFileIcon`

/ The icon of a font file: a sample written in that font, kept until the file changes.

```foundation
fn FontFileIcon(file String, size i32) Option<Texture>
```

#### `ForegroundColor`

Returns the foreground colour the style gives a widget.

```foundation
fn ForegroundColor(widget Widget) Color
```

#### `ForgetSourceStyleScheme`

/ Stops a function started with OnSourceStyleScheme.

```foundation
fn ForgetSourceStyleScheme(buffer TextBuffer, id i32) void
```

#### `FormFactorApplyCssClass`

/ Keeps the form factor CSS class in sync with the current output.

```foundation
fn FormFactorApplyCssClass(widget Widget, monitor Option<Monitor>) void
```

#### `FormFactorAt`

```foundation
fn FormFactorAt(monitor Option<Monitor>) FormFactorKind
```

#### `FormFactorAuto`

Returns the preference that picks the form factor from the hardware.

```foundation
fn FormFactorAuto() String
```

#### `FormFactorClassify`

Guesses the kind of a screen from its connector and size in
millimetres.

```foundation
fn FormFactorClassify(connector String, widthMm i32, heightMm i32) FormFactorKind
```

#### `FormFactorClassifyMain`

Guesses the kind of the main screen: only handheld kinds stand, the
rest count as desktop.

```foundation
fn FormFactorClassifyMain(connector String, widthMm i32, heightMm i32) FormFactorKind
```

#### `FormFactorCurrent`

```foundation
fn FormFactorCurrent() FormFactorKind
```

#### `FormFactorDefault`

/ Returns the shared tracker, reading environment and settings on first use.

```foundation
fn FormFactorDefault() FormFactor
```

#### `FormFactorDetect`

```foundation
fn FormFactorDetect(monitor Monitor) FormFactorKind
```

#### `FormFactorEnv`

Returns the environment variable that forces a form factor.

```foundation
fn FormFactorEnv() String
```

#### `FormFactorIsMain`

/ Reports whether this is the output hosting the shell.

```foundation
fn FormFactorIsMain(monitor Monitor) bool
```

#### `FormFactorIsProjection`

Tells whether an output description marks a projection.

```foundation
fn FormFactorIsProjection(description String) bool
```

#### `FormFactorIsProjectionMonitor`

```foundation
fn FormFactorIsProjectionMonitor(monitor Monitor) bool
```

#### `FormFactorKey`

Returns the desktop settings key with the chosen form factor.

```foundation
fn FormFactorKey() String
```

#### `FormFactorKindAt`

Returns a kind by its position in declaration order.

```foundation
fn FormFactorKindAt(index i32) FormFactorKind
```

#### `FormFactorKindCount`

Counts the kinds.

```foundation
fn FormFactorKindCount() i32
```

#### `FormFactorKindEquals`

Tells whether two kinds are the same.

```foundation
fn FormFactorKindEquals(first FormFactorKind, second FormFactorKind) bool
```

#### `FormFactorKindId`

Returns the id of a kind, such as phone.

```foundation
fn FormFactorKindId(kind FormFactorKind) String
```

#### `FormFactorKindIsFullScreen`

Tells whether a kind runs every window full screen.

```foundation
fn FormFactorKindIsFullScreen(kind FormFactorKind) bool
```

#### `FormFactorKindIsHandheld`

Tells whether a kind is held in the hand.

```foundation
fn FormFactorKindIsHandheld(kind FormFactorKind) bool
```

#### `FormFactorKindIsTouchFirst`

Tells whether a kind is used mostly by touch.

```foundation
fn FormFactorKindIsTouchFirst(kind FormFactorKind) bool
```

#### `FormFactorKindParse`

Reads a kind id, ignoring case and surrounding spaces.

```foundation
fn FormFactorKindParse(id String) Option<FormFactorKind>
```

#### `FormFactorMainMonitor`

```foundation
fn FormFactorMainMonitor() Option<Monitor>
```

#### `FormFactorMonitorOf`

```foundation
fn FormFactorMonitorOf(widget Widget) Option<Monitor>
```

#### `FormFactorOfWidget`

```foundation
fn FormFactorOfWidget(widget Widget) FormFactorKind
```

#### `FormFactorOutputsEnv`

Returns the environment variable that forces per-output form factors.

```foundation
fn FormFactorOutputsEnv() String
```

#### `FormFactorOutputsKey`

Returns the desktop settings key with the per-output form factors.

```foundation
fn FormFactorOutputsKey() String
```

#### `FormFactorProjectedKind`

Reads the kind a projected output asks for from its description.

```foundation
fn FormFactorProjectedKind(description String) Option<FormFactorKind>
```

#### `FormFactorProjectedMonitorKind`

```foundation
fn FormFactorProjectedMonitorKind(monitor Monitor) Option<FormFactorKind>
```

#### `FormFactorProjectionPrefix`

Returns the description prefix of projected outputs.

```foundation
fn FormFactorProjectionPrefix() String
```

#### `FormFactorShellMonitorKey`

Returns the desktop settings key with the monitor that holds the shell.

```foundation
fn FormFactorShellMonitorKey() String
```

#### `FormFactorsSupport`

Tells whether declared form factor ids include a kind; nothing declared
supports every kind.

```foundation
fn FormFactorsSupport(ids Option<List>, kind FormFactorKind) bool
```

#### `FormatColor`

Writes a colour in a notation, with upper-case digits for Hex when
asked.

```foundation
fn FormatColor(color Color, notation ColorFormat, upperHex bool) String
```

#### `FormatNoteTime`

Formats seconds since 1970 as UTC, such as 2026-12-14T09:30:00Z.

```foundation
fn FormatNoteTime(seconds i64) String
```

#### `FormatUnixLocal`

Formats a Unix time in the local time zone; empty when the time or the
format is not valid.

```foundation
fn FormatUnixLocal(seconds i64, format String) String
```

#### `FormatUnixUtc`

Formats a Unix timestamp in UTC.

```foundation
fn FormatUnixUtc(seconds i64, format String) String
```

#### `FormatUtcAsLocal`

Formats a moment given as a UTC date plus seconds after its midnight in
the local time zone; empty when it cannot be formatted.

```foundation
fn FormatUtcAsLocal(year i32, month i32, day i32, seconds f64, format String) String
```

#### `FrostedGlass`

Returns the frosted glass for panels, tuned by the user.

```foundation
fn FrostedGlass() Glass
```

#### `GettextDomainForApp`

/ The translations an app uses: the name of its program, or singularity- and the last part of its id.

```foundation
fn GettextDomainForApp(appId String, program String) String
```

#### `GitFileStateOf`

/ Reads a state back from its number.

```foundation
fn GitFileStateOf(code i32) GitFileState
```

#### `GlassAccelerated`

```foundation
fn GlassAccelerated(widget Widget) bool
```

#### `GlassOf`

Returns the glass of a material.

```foundation
fn GlassOf(material GlassMaterial) Glass
```

#### `GlassSupported`

```foundation
fn GlassSupported() bool
```

#### `GlobMatch`

/ Matches a name against a glob with * and ?.

```foundation
fn GlobMatch(pattern String, name String) bool
```

#### `GuessSourceLanguage`

Picks the language id for a file from its name and guessed content
type, or "" when none fits.

```foundation
fn GuessSourceLanguage(fileName String) String
```

#### `HandlesUriScheme`

/ Reports whether an installed application opens links of the given scheme.

```foundation
fn HandlesUriScheme(scheme String) bool
```

#### `HasApp`

Tells whether an app with this id is installed.

```foundation
fn HasApp(appId String) bool
```

#### `HasChosenDefaultApp`

Tells whether someone chose a default app for a kind of file in a
mimeapps.list file, instead of leaving it to the system order.

```foundation
fn HasChosenDefaultApp(contentType String) bool
```

#### `HasDesktopApp`

Tells whether a desktop entry such as "dev.sinty.calendar" is installed.

```foundation
fn HasDesktopApp(appId String) bool
```

#### `HasFloatingBubbles`

Tells whether the window of a widget draws its bubbles over the content.

```foundation
fn HasFloatingBubbles(widget Widget) bool
```

#### `HasGuide`

/ Reports whether Help has a guide of the given application installed.

```foundation
fn HasGuide(identifier String) bool
```

#### `HighlightSourceBufferNow`

```foundation
fn HighlightSourceBufferNow(buffer TextBuffer) void
```

#### `HingeSplitFrom`

Wraps a split made by NewHingeSplit.

```foundation
fn HingeSplitFrom(widget Widget) HingeSplit
```

#### `HingeSplitParts`

Works out the split of a HingeSplit of a height.

```foundation
fn HingeSplitParts(height i32, bottomNatural i32, overlay bool, onFold bool, foldAt i32) HingeParts
```

#### `HoldTvDark`

/ Keeps one dark-theme hold per window in TV mode.

```foundation
fn HoldTvDark(entering bool) void
```

#### `HoverControlsForWindow`

/ Creates a bubble row with the window controls requested by the desktop.

```foundation
fn HoverControlsForWindow(widget Widget, withDrag bool, withClose bool) HoverControls
```

#### `HsvToColor`

Converts hue, saturation and value into an opaque colour.

```foundation
fn HsvToColor(hue f64, saturation f64, value f64) Color
```

#### `HsvToHex`

Formats hue, saturation and value as #rrggbb.

```foundation
fn HsvToHex(hue f64, saturation f64, value f64) String
```

#### `HttpExchange`

/ Sends request over HTTP or verified HTTPS and returns the complete answer, or the failure as text.
/ Blocks: call it from a worker.

```foundation
fn HttpExchange($request Request) Result<Response, String>
```

#### `HttpExchangeNtlm`

/ Sends request with NTLM authentication as libsoup's SoupAuthNTLM does: the plain request first,
/ then on an NTLM challenge the negotiate and authenticate messages over one kept connection.
/ user may carry the domain as DOMAIN\user. Blocks: call it from a worker.

```foundation
fn HttpExchangeNtlm($request Request, user String, secret String) Result<Response, String>
```

#### `HttpExchangeNtlmWith`

/ HttpExchangeNtlm that accepts any certificate when trustAny is set.

```foundation
fn HttpExchangeNtlmWith($request Request, user String, secret String, trustAny bool) Result<Response, String>
```

#### `HttpStream`

/ Sends request and hands the body of the final answer to sink a piece at a time, following
/ redirects as the request allows. accept sees the head of the final answer first and may refuse
/ its body. Gives up between pieces once stop is requested. Blocks: call it from a worker.

```foundation
fn HttpStream($request Request, stop Cancellation, accept fn(HttpHead) Result<bool, String>, sink fn(Bytes, HttpProgress) Result<void, String>) Result<HttpHead, String>
```

#### `IconColor`

/ Returns the weighted average of an icon's vivid pixels, falling back to all visible pixels.

```foundation
fn IconColor(&icon Icon) Option<Color>
```

#### `IconForString`

/ Parses a named, file or serialized icon as stored in a desktop entry.

```foundation
fn IconForString(value String) Option<Icon>
```

#### `IconHoverDwellMs`

Returns how long the pointer rests on an icon before it moves.

```foundation
fn IconHoverDwellMs() u32
```

#### `IconMotionAnimated`

Tells whether an image shows an icon with motion.

```foundation
fn IconMotionAnimated(image Image) bool
```

#### `IconMotionDockLimit`

The longest motion, in milliseconds, an icon plays in the dock.

```foundation
fn IconMotionDockLimit() u32
```

#### `IconMotionEnabled`

Tells whether the user lets icons move; on when the setting is missing.

```foundation
fn IconMotionEnabled() bool
```

#### `IconMotionPlay`

Plays the motion of an animated icon once; returns whether it plays.

```foundation
fn IconMotionPlay(image Image, limitMs u32, detail f64, delayMs u32) bool
```

#### `IconMotionPlayWhenShown`

/ Plays the motion of an image each time it is shown.

```foundation
fn IconMotionPlayWhenShown(image Image) void
```

#### `IconMotionSetSource`

Records the file an image was loaded from, for playing its motion.

```foundation
fn IconMotionSetSource(image Image, file Option<String>) void
```

#### `IconMotionStop`

Stops the motion an image plays.

```foundation
fn IconMotionStop(image Image) void
```

#### `IconPressSquash`

Returns how much an icon squashes while pressed.

```foundation
fn IconPressSquash() f64
```

#### `IconVariant`

/ Serializes an icon as g_icon_serialize does.

```foundation
fn IconVariant(icon Icon) Variant
```

#### `IcsEscape`

/ Ics.escape.

```foundation
fn IcsEscape(value String) String
```

#### `IcsParse`

/ Ics.parse.

```foundation
fn IcsParse(source String) IcsDocument
```

#### `IcsParseDuration`

/ Ics.parse_duration, in microseconds.

```foundation
fn IcsParseDuration(value String) i64
```

#### `IcsReply`

/ Ics.reply.

```foundation
fn IcsReply(evt CalendarEvent, attendeeEmail String, status String) String
```

#### `IcsSerialize`

/ Ics.serialize.

```foundation
fn IcsSerialize(events Vec<CalendarEvent>, method String) String
```

#### `IcsUnescape`

/ Ics.unescape.

```foundation
fn IcsUnescape(value String) String
```

#### `IcsWithString`

/ Ics.with_string.

```foundation
fn IcsWithString(values List, item String) List
```

#### `IndicatorLift`

Returns how many pixels the indicator grows while it moves.

```foundation
fn IndicatorLift() f64
```

#### `IndicatorMaxStretch`

Returns the most the indicator stretches.

```foundation
fn IndicatorMaxStretch() f64
```

#### `IndicatorMovingClass`

Returns the class a host carries while its indicator moves.

```foundation
fn IndicatorMovingClass() String
```

#### `IndicatorStretch`

Returns how much the indicator stretches per pixel a second.

```foundation
fn IndicatorStretch() f64
```

#### `InfoBarResponseClose`

/ The response of the close button of an info bar.

```foundation
fn InfoBarResponseClose() i32
```

#### `InsertSourceSnippet`

/ Inserts a snippet at the cursor and selects its first place to fill in.

```foundation
fn InsertSourceSnippet(source SourceView, body String) void
```

#### `InspectorEmptyState`

Creates the compact empty state an inspector page shows when it has
nothing to inspect.

```foundation
fn InspectorEmptyState(icon String, title String, description String) WidgetRef
```

#### `InstallBubbleButtons`

```foundation
fn InstallBubbleButtons() void
```

#### `InstallFocusRing`

/ Lays a focus ring over a window, following its focus.

```foundation
fn InstallFocusRing(window Window, overlay Overlay) FocusRing
```

#### `InstallMotionCss`

/ Installs and keeps the motion CSS variables in sync.

```foundation
fn InstallMotionCss() void
```

#### `InstallOverviewWidgetModuleLoader`

/ InstallOverviewWidgetModuleLoader: registers the Fn module loader with the registry.

```foundation
fn InstallOverviewWidgetModuleLoader() void
```

#### `InstallSpellIntegration`

/ Spell checks eligible text fields as they take focus in an application's windows.

```foundation
fn InstallSpellIntegration(application Application) void
```

#### `InstallWidgetMotion`

/ Gives each switch, page stack and popover its motion when it maps.

```foundation
fn InstallWidgetMotion() void
```

#### `InstalledStorePage`

Returns the Store page of an installed application; nothing for a part of the system or
without the Store.

```foundation
fn InstalledStorePage(app AppInfo) Option<AppLink>
```

#### `IsActionRow`

Tells whether a widget is a row made by NewActionRow.

```foundation
fn IsActionRow(widget Widget) bool
```

#### `IsBusName`

Checks a bus name as g_dbus_is_name does.

```foundation
fn IsBusName(name String) bool
```

#### `IsDarkBackground`

Tells whether a #rrggbb background reads as dark.

```foundation
fn IsDarkBackground(hex String) bool
```

#### `IsExecutable`

/ Tells whether a path can be executed, also when it is a link.

```foundation
fn IsExecutable(path String) bool
```

#### `IsFolder`

Tells whether a path is a folder.

```foundation
fn IsFolder(path String) bool
```

#### `IsFontFile`

/ Tells whether a file is a font that FontFileIcon can show.

```foundation
fn IsFontFile(file String, mime String) bool
```

#### `IsObjectPath`

Checks a D-Bus object path.

```foundation
fn IsObjectPath(path String) bool
```

#### `IsOpenRequest`

/ Tells whether a request asks to open files.

```foundation
fn IsOpenRequest(request StartupRequest) bool
```

#### `IsPageLikeTransition`

Tells whether a stack transition moves whole pages sideways or fades
them, the kinds page motion replaces.

```foundation
fn IsPageLikeTransition(kind StackTransitionType) bool
```

#### `IsPlainButton`

Tells whether a button is a plain one that takes the bubble look: it
carries only neutral classes and sits in no control that draws its own
buttons.

```foundation
fn IsPlainButton(widget Widget) bool
```

#### `IsPreferencesGroup`

/ Reports whether a widget is the root of a preferences group.

```foundation
fn IsPreferencesGroup(widget Widget) bool
```

#### `IsPresent`

Tells whether an option holds a value.

```foundation
fn IsPresent<T>(value Option<T>) bool
```

#### `IsSearchBubble`

/ Reports whether the widget is a search bubble.

```foundation
fn IsSearchBubble(widget Widget) bool
```

#### `IsSegmentedControl`

Tells whether a widget is a segmented control made by NewSegmentedControl.

```foundation
fn IsSegmentedControl(widget Widget) bool
```

#### `IsSelectionRow`

Reports whether a widget is the list row of a selection control.

```foundation
fn IsSelectionRow(widget Widget) bool
```

#### `IsServiceRequest`

/ Tells whether a request comes from a service activation, which shows no window.

```foundation
fn IsServiceRequest(request StartupRequest) bool
```

#### `IsSidebarToggle`

Tells whether a bubble toggles the window sidebar.

```foundation
fn IsSidebarToggle(widget Widget) bool
```

#### `IsSwitcher`

Tells whether a widget is a bubble switcher or a segmented control.

```foundation
fn IsSwitcher(widget Widget) bool
```

#### `IsWelcomePage`

Tells whether a widget is the root of a welcome page.

```foundation
fn IsWelcomePage(widget Widget) bool
```

#### `ItemText`

/ Reads the text sent in an application message.

```foundation
fn ItemText(item EventItem) String
```

#### `KeepAgentCall`

/ Keeps an agent call to answer asynchronously.

```foundation
fn KeepAgentCall(call AgentCall) AgentCall
```

#### `KeepSearchCall`

/ Keeps a search call to answer after the current message.

```foundation
fn KeepSearchCall(call SearchCall) SearchCall
```

#### `LargeIconName`

Returns the full colour form of a symbolic icon when the Singularity
icon theme draws one, for icons shown large; otherwise the name itself.

```foundation
fn LargeIconName(name String) String
```

#### `Launch`

/ Opens a URI with the application that handles it.

```foundation
fn Launch(window Widget, uri String) void
```

#### `LaunchBoundCommand`

/ Starts a program that ends when the app ends; its output and its errors are read together, line by line.

```foundation
fn LaunchBoundCommand(argv List) Result<CommandProcess, String>
```

#### `LaunchCommand`

```foundation
fn LaunchCommand($args own List<String>, streams CommandStreams) Result<CommandProcess, String>
```

#### `LaunchCommandWithErrorFd`

```foundation
fn LaunchCommandWithErrorFd($args own List<String>, streams CommandStreams, stderr i32) Result<CommandProcess, String>
```

#### `LaunchDesktopApp`

Starts the application of a desktop entry such as "dev.sinty.calendar"
on the default display; returns why it could not, or nothing.

```foundation
fn LaunchDesktopApp(appId String) String
```

#### `LaunchDesktopAppAction`

Starts an action of an application, such as the updates action of a
store, or the application itself when it does not declare the action.
Returns an empty text, or what went wrong.

```foundation
fn LaunchDesktopAppAction(appId String, actionName String) String
```

#### `LaunchDesktopAppWithUri`

Opens a URI with the application of a desktop entry such as
"dev.sinty.files"; returns why it could not, or nothing.

```foundation
fn LaunchDesktopAppWithUri(appId String, uri String) String
```

#### `LaunchSessionHelper`

```foundation
fn LaunchSessionHelper($args own List<String>) Result<CommandProcess, String>
```

#### `LaunchSubprocess`

/ g_subprocess_launcher_spawnv: flags are GSubprocessFlags bits (stdin pipe or inherit, stdout pipe or silence,
/ stderr pipe, silence or merge); a piped stderr is read as the output of the command, so it excludes a piped
/ stdout. environment is the launcher's full environment.

```foundation
fn LaunchSubprocess(argv Vec<String>, flags u32, environment Vec<String>) Result<CommandProcess, String>
```

#### `LedMatrixViewFrom`

/ Wraps the widget of an existing LED matrix view.

```foundation
fn LedMatrixViewFrom(widget Widget) LedMatrixView
```

#### `LensGlass`

Returns the lens glass for small moving parts, tuned by the user.

```foundation
fn LensGlass() Glass
```

#### `LiftDragIcon`

Marks a drag card as lifted and grows it.

```foundation
fn LiftDragIcon(bin MotionBin) void
```

#### `LimitProcessPools`

Limits retained memory before starting the desktop worker threads.

```foundation
fn LimitProcessPools(count i32) void
```

#### `LinearGradient`

/ Paints a gradient over a rectangle, running from one point to another.

```foundation
fn LinearGradient(snapshot Snapshot, x f64, y f64, width f64, height f64, fromX f64, fromY f64, toX f64, toY f64, stops Vec<ColorStop>) void
```

#### `ListKeyOf`

Returns the tag of a row, empty when untagged.

```foundation
fn ListKeyOf(row Widget) String
```

#### `ListSingularityThemes`

Lists the installed themes that ship a Singularity style sheet, sorted
and without the built-in Singularity theme.

```foundation
fn ListSingularityThemes() List
```

#### `LoadAgentCard`

/ Asks a card module for the card of an intent result; .None when it has nothing to show. The entry named symbol takes the intent,
/ its arguments and its result as texts that end with a zero, and returns an AgentCardHandle.

```foundation
fn LoadAgentCard(path String, symbol String, intent String, args String, result String) Result<Option<WidgetRef>, String>
```

#### `LoadAppSettings`

Reads the settings descriptor of an app, with or without a .desktop
suffix; apps with a toolbar also get the toolbar style item. Nothing
when the app describes no settings.

```foundation
fn LoadAppSettings(appId String) Option<AppSettingsDescriptor>
```

#### `LoadCss`

Loads application style rules above the shared theme.

```foundation
fn LoadCss(css String) void
```

#### `LoadCssUnderTheme`

Loads application style rules beneath the shared theme, so theme rules win.

```foundation
fn LoadCssUnderTheme(css String) void
```

#### `LoadFileActions`

/ Lists the entries installed in singularity/files-actions under the data directories; a user copy hides a system one.

```foundation
fn LoadFileActions() Vec<FileAction>
```

#### `LoadFilesPlugin`

/ Opens the module of a plugin and returns what its entry, singularity_files_plugin_new, made; .None for a module of something else.

```foundation
fn LoadFilesPlugin(path String) Result<Option<FilesPlugin>, String>
```

#### `LoadOverviewWidgetModule`

/ LoadOverviewWidgetModule: opens an overview widget module and resolves its factory symbol.

```foundation
fn LoadOverviewWidgetModule(path String, symbol String) Result<OverviewWidgetProvider, String>
```

#### `LoadScaledImage`

Loads an image from a file, scaled to fit a size in pixels while keeping
its aspect ratio, or stretched to that size.

```foundation
fn LoadScaledImage(path String, width i32, height i32, keepAspect bool) Result<ScaledImage, ImageLoadError>
```

#### `LoadScaledTexture`

Loads an image from a file as a texture, scaled to fit a size in pixels
while keeping its aspect ratio, or stretched to that size.

```foundation
fn LoadScaledTexture(path String, width i32, height i32, keepAspect bool) Result<Texture, ImageLoadError>
```

#### `LoadScreenReaderConfig`

/ Reads the first configuration file found in the system directories.

```foundation
fn LoadScreenReaderConfig() ScreenReaderConfig
```

#### `LoadStartupProfile`

Loads the profile of an app for the condition of a request. Times of
tasks the plan no longer has are dropped.

```foundation
fn LoadStartupProfile<A>(appId String, plan StartupPlan<A>, request StartupRequest) StartupProfile
```

#### `LoadStyle`

Loads an application style sheet above the shared theme.

```foundation
fn LoadStyle(path String) void
```

#### `LoadTheme`

/ Watches the theme already owned by the display.

```foundation
fn LoadTheme() ThemeWatch
```

#### `LocalAccount`

/ An account that only this application knows, such as a folder another person shares; the manager does not list it. The facts
/ are the ones the accounts service gives.

```foundation
fn LocalAccount(id String, facts Variant) Account
```

#### `LocalClock`

Reads the local wall clock time of day.

```foundation
fn LocalClock() ClockTime
```

#### `LocalDate`

Reads today's local date; 1 January 1970 when the clock cannot be read.

```foundation
fn LocalDate() CalendarDate
```

#### `LocalNow`

```foundation
fn LocalNow() LocalTime
```

#### `LocalProviderCreate`

/ LocalProvider.create.

```foundation
fn LocalProviderCreate(manager CalendarManager, displayName String, color String) LocalProvider
```

#### `LocalProviderFrom`

/ provider as LocalProvider.

```foundation
fn LocalProviderFrom(provider CalendarProvider) Option<LocalProvider>
```

#### `LocalProviderRegisterAll`

/ LocalProvider.register_all.

```foundation
fn LocalProviderRegisterAll(manager CalendarManager) void
```

#### `LocalTimeAt`

```foundation
fn LocalTimeAt(seconds i64) LocalTime
```

#### `LocalWallpaperApply`

Sets the regular file at path as the desktop wallpaper directly.

```foundation
fn LocalWallpaperApply(path String) bool
```

#### `LocalWallpaperFallBackIfMissing`

Resets the wallpaper to the default when the current local file no longer
exists; returns true when reset.

```foundation
fn LocalWallpaperFallBackIfMissing() bool
```

#### `LocalWallpaperIsActive`

Reports whether the active wallpaper is the local file at path.

```foundation
fn LocalWallpaperIsActive(path String) bool
```

#### `LookupChildTransform`

/ Returns the transform of a child if one was made.

```foundation
fn LookupChildTransform(child Widget) Option<ChildTransform>
```

#### `LookupPageTransition`

/ Returns the page motion of a stack if it has one.

```foundation
fn LookupPageTransition(stack Stack) Option<PageTransition>
```

#### `LookupSwitchMotion`

Returns the motion of a switch if it has one.

```foundation
fn LookupSwitchMotion(target Switch) Option<SwitchMotion>
```

#### `LowerProcessPriority`

Lowers the CPU and disk priority of the whole process for good.

```foundation
fn LowerProcessPriority() void
```

#### `MainTask`

Declares a task that runs once on the main thread.

```foundation
fn MainTask<A>(id String, category StartupCategory, $work fn(&A, StartupContext) Result<void, StartupError>) StartupStep<A>
```

#### `MakeFolder`

/ Makes a directory and its parents.

```foundation
fn MakeFolder(path String) bool
```

#### `MakePrivateFolder`

/ Makes a directory and its parents with private permissions.

```foundation
fn MakePrivateFolder(path String) bool
```

#### `MarkMigrationLive`

Marks a widget whose pixels change on their own, such as a clock or a
graph: a move does not compare what it and its children show.

```foundation
fn MarkMigrationLive(widget Widget) void
```

#### `MeasureChild`

```foundation
fn MeasureChild(child Widget, orientation i32, forSize i32) Measure
```

#### `MediaBackdrop`

Scales the blur to the output width before applying the color gain.

```foundation
fn MediaBackdrop(path String, width i32, blur i32, gain f64) Option<Texture>
```

#### `MediaPlayerCardAlwaysVisible`

Tells whether a media player card stays shown while nothing plays.

```foundation
fn MediaPlayerCardAlwaysVisible(card Widget) bool
```

#### `MediaStreamsChanged`

```foundation
fn MediaStreamsChanged() void
```

#### `MenuAction`

```foundation
fn MenuAction(name String) SimpleAction
```

#### `MenuCount`

```foundation
fn MenuCount(model IsMenuModel) i32
```

#### `MenuInt32Action`

```foundation
fn MenuInt32Action(name String, $handler fn(i32) void) SimpleAction
```

#### `MenuLink`

```foundation
fn MenuLink(model IsMenuModel, index i32, key String) Option<MenuModel>
```

#### `MenuOf`

/ Builds a menu, or a menu section, from its lines.

```foundation
fn MenuOf(lines [MenuLine]) Menu
```

#### `MenuRemoveAll`

```foundation
fn MenuRemoveAll(menu Menu) void
```

#### `MenuSection`

/ Builds a menu section from label and detailed command pairs.

```foundation
fn MenuSection(entries List) Menu
```

#### `MenuString`

```foundation
fn MenuString(model IsMenuModel, index i32, key String) String
```

#### `MergeNoteLines`

Merges two edits of a text made from the same base, line by line. None
when both changed the same lines differently, or when a text has more
than 4000 lines.

```foundation
fn MergeNoteLines(base String, local String, remote String) Option<String>
```

#### `MessagingInstalled`

/ Tells whether an installed app serves conversations.

```foundation
fn MessagingInstalled() bool
```

#### `MigrationAddressOf`

Returns the bus name an app instance that is not unique owns to
receive moves.

```foundation
fn MigrationAddressOf(appId String) String
```

#### `MigrationCapture`

Captures the state of an app that implements Migratable: its data,
the files it uses, and every window it can rebuild, with the state
of their widgets and which window each one belongs to.

```foundation
fn MigrationCapture<A Migratable<A>>(app Application, &state A) Result<Variant, MigrationError>
```

#### `MigrationCompare`

Compares two captured app states and lists what differs: the app
data, the windows, and every saved widget value except on live
widgets.

```foundation
fn MigrationCompare(before Variant, after Variant, &differences List) void
```

#### `MigrationComparedPicture`

Returns the picture of a window with live widgets and overlay
scrollbars blanked, so two pictures compare only what stays still.

```foundation
fn MigrationComparedPicture(window Window) MigrationPicture
```

#### `MigrationLocalPath`

Returns where a portable path is on this device, as a path, or as the
URI it was kept as.

```foundation
fn MigrationLocalPath(portable String) String
```

#### `MigrationMarkLive`

Marks the tiles whose pixels differ between two pictures of the same
size as live.

```foundation
fn MigrationMarkLive(first MigrationPicture, second MigrationPicture, width i32, &live Vec<bool>) void
```

#### `MigrationPathOf`

Returns the path of a widget below a root, or "/" for the root.

```foundation
fn MigrationPathOf(root Widget, widget Widget) String
```

#### `MigrationPictureOf`

Returns the pixels of a window as it is drawn now, four bytes each.

```foundation
fn MigrationPictureOf(window Window) MigrationPicture
```

#### `MigrationPortablePath`

Returns a path that means the same file on another device: inside the
home folder it starts with "~". A file without a path is kept as its
URI.

```foundation
fn MigrationPortablePath(path String) String
```

#### `MigrationPreviewFetch`

/ Preview.fetch: asks app_id on the session bus for its migration snapshot pictures; done receives them, or an error.

```foundation
fn MigrationPreviewFetch(appId String, cancel Option<Cancellation>, $done fn(Vec<MigrationPreview>, String) void) void
```

#### `MigrationRelease`

Lets go of every window an app can rebuild, after it moved away.

```foundation
fn MigrationRelease<A Migratable<A>>(app Application, &state A) void
```

#### `MigrationSamePicture`

Tells whether two pictures are the same, except in live tiles.

```foundation
fn MigrationSamePicture(first MigrationPicture, second MigrationPicture, width i32, live Vec<bool>) bool
```

#### `MigrationSegment`

Returns the step of a widget in a path: its name and its place among
the siblings that share it, or its type and its place among the
siblings of that type that have no name of their own.

```foundation
fn MigrationSegment(widget Widget) String
```

#### `MigrationSnapshot`

Returns a picture of every window that can move, for the preview a
device shows before it takes the app.

```foundation
fn MigrationSnapshot<A Migratable<A>>(app Application, &state A) Variant
```

#### `MigrationStateType`

Returns the type of a captured app state.

```foundation
fn MigrationStateType() String
```

#### `MigrationVersion`

Returns the version of the app state format.

```foundation
fn MigrationVersion() u32
```

#### `MigrationWidgetsType`

Returns the type of the saved widgets of a window.

```foundation
fn MigrationWidgetsType() String
```

#### `MigrationWindowsOf`

/ Returns the windows of an application, oldest first.

```foundation
fn MigrationWindowsOf(app Application) Vec<windowAt>
```

#### `MillimetrePixels`

Returns how many pixels a millimetre takes at 96 dots per inch.

```foundation
fn MillimetrePixels() f64
```

#### `MiniBarFrom`

Wraps a bar made by NewMiniBar.

```foundation
fn MiniBarFrom(widget Widget) MiniBar
```

#### `MissingMigrationPicture`

Returns the picture of a window that could not be painted.

```foundation
fn MissingMigrationPicture() MigrationPicture
```

#### `MixColor`

Mixes two colours, with progress 0 giving the first and 1 the second.

```foundation
fn MixColor(from Color, to Color, progress f64) Color
```

#### `ModuleClose`

/ ModuleClose: dlclose the handle with a textual error.

```foundation
fn ModuleClose(module FnModule) Result<void, String>
```

#### `ModuleHandle`

/ ModuleHandle: the handle a module factory without arguments returns; empty when it made nothing.

```foundation
fn ModuleHandle(entry usize) String
```

#### `ModuleOpen`

/ ModuleOpen: dlopen path with a textual error.

```foundation
fn ModuleOpen(path String) Result<FnModule, String>
```

#### `ModuleSymbol`

/ ModuleSymbol: dlsym address with a textual error.

```foundation
fn ModuleSymbol(module FnModule, name String) Result<usize, String>
```

#### `Morph`

Morphs a motion bin from a rectangle into its place, or from its place
into the rectangle when towards is set; a spring drives the arrival.

```foundation
fn Morph(bin MotionBin, rect Bounds, relative Widget, towards bool, spring bool) AnimationGroup
```

#### `MorphBetween`

Returns the transform that draws a rectangle laid out at to where from
is.

```foundation
fn MorphBetween(from Bounds, to Bounds) MorphTransform
```

#### `MorphFitFor`

Returns the shift and scale, from a top left origin, that put the part
content of a widget at bounds over target, or none for empty content.

```foundation
fn MorphFitFor(widget Bounds, content Bounds, target Bounds) Option<MorphFit>
```

#### `MorphGrow`

Grows a widget out of a rectangle of relative, such as a thumbnail it
opens from, while it fades in.

```foundation
fn MorphGrow(widget Widget, target Bounds, relative Widget, content Option<Bounds>) AnimationGroup
```

#### `MorphShrink`

Shrinks a widget back into a rectangle of relative while it fades out,
then puts it back as it was.

```foundation
fn MorphShrink(widget Widget, target Bounds, relative Widget, content Option<Bounds>) AnimationGroup
```

#### `MotionBinFor`

```foundation
fn MotionBinFor(widget Widget) Option<MotionBin>
```

#### `MotionCss`

Returns the CSS variables of the motion tokens, honouring reduced
motion and the duration scale.

```foundation
fn MotionCss() String
```

#### `MotionCssVariablesSupported`

Tells whether the toolkit understands CSS variables.

```foundation
fn MotionCssVariablesSupported() bool
```

#### `MotionDebugPath`

Returns the object path the motion debug interface is exported at.

```foundation
fn MotionDebugPath() String
```

#### `MotionDurationScale`

/ Returns the duration multiplier.

```foundation
fn MotionDurationScale() f64
```

#### `MotionManualClock`

Tells whether animations follow the manual clock.

```foundation
fn MotionManualClock() bool
```

#### `MotionManualTime`

Returns the manual clock time in microseconds.

```foundation
fn MotionManualTime() f64
```

#### `MotionPaper`

/ Reports whether the paper look calls for zero-length transitions.

```foundation
fn MotionPaper() bool
```

#### `MotionPaused`

Tells whether animations are paused on the manual clock.

```foundation
fn MotionPaused() bool
```

#### `MotionReduced`

Tells whether motion should be reduced: the user asked for it, the
paper look is on or the toolkit runs no animations.

```foundation
fn MotionReduced() bool
```

#### `MotionRunning`

```foundation
fn MotionRunning<T Animatable>(target T, property String) bool
```

#### `MotionScale`

Scales a duration by the duration scale; the paper look gives zero.

```foundation
fn MotionScale(milliseconds u32) u32
```

#### `MultiarchWidgetDirs`

/ The libdir/multiarch triplet/singularity/widgets directories that exist under libdirs.

```foundation
fn MultiarchWidgetDirs(libdirs List) List
```

#### `NetworkAvailable`

/ Tells whether a default route exists, which is what GLib.NetworkMonitor calls an available network. Any thread may ask.

```foundation
fn NetworkAvailable() bool
```

#### `NewAboutDialog`

Creates a dialog presenting an application: icon, name, version,
description and a Project group with the website, license and credits.

```foundation
fn NewAboutDialog(parent Option<Window>, info AboutInfo) AppDialog
```

#### `NewAboutInfo`

Returns an AboutInfo with every field empty.

```foundation
fn NewAboutInfo() AboutInfo
```

#### `NewAccountClient`

/ Makes a client for a capability of an account.

```foundation
fn NewAccountClient(account Account, capability AccountsCapability) AccountClient
```

#### `NewAction`

```foundation
fn NewAction($callback fn() void) Action
```

#### `NewActionRow`

Creates a row with a title and a subtitle, which may be empty.

```foundation
fn NewActionRow(title String, subtitle String) ActionRow
```

#### `NewActionToast`

Makes a toast with a button that posts code when pressed.

```foundation
fn NewActionToast(title String, label String, code u64) Toast
```

#### `NewAdaptiveBin`

/ Creates a bin whose child comes from a builder, called again on change.

```foundation
fn NewAdaptiveBin($builder fn(FormFactorKind) WidgetRef) AdaptiveBin
```

#### `NewAnchoredShellDialog`

Creates a shell dialog anchored to some edges; all four cover the
screen and centre the content.

```foundation
fn NewAnchoredShellDialog(application Option<Application>, top bool, bottom bool, left bool, right bool) ShellDialog
```

#### `NewAnchoredShellDialogWithMargins`

Creates an anchored shell dialog with explicit top/bottom/left/right margins.

```foundation
fn NewAnchoredShellDialogWithMargins(application Option<Application>, top bool, bottom bool, left bool, right bool, topMargin i32, bottomMargin i32, leftMargin i32, rightMargin i32) ShellDialog
```

#### `NewAnimationGroup`

Creates an empty group.

```foundation
fn NewAnimationGroup(mode GroupMode) AnimationGroup
```

#### `NewAppAgent`

Describes an application to the system agent, with the intents every
app has.

```foundation
fn NewAppAgent(application Application) AppAgent
```

#### `NewAppDialog`

Creates a dialog for a parent window. Escape and the close button
destroy it.

```foundation
fn NewAppDialog(parent IsWindow, title String, width i32, modal bool) AppDialog
```

#### `NewAppNotification`

/ Creates a notification with the icon, body and actions still unset.

```foundation
fn NewAppNotification(title String) AppNotification
```

#### `NewAppOptions`

/ Starts the option list of a program.

```foundation
fn NewAppOptions(program String) AppOptions
```

#### `NewAppPluginHost`

/ Makes the plugin host of an app; name is its folder under app-plugins.

```foundation
fn NewAppPluginHost(appId String, name String, $settings Option<Settings>) AppPluginHost
```

#### `NewAppSettingItem`

Returns an item with no values set.

```foundation
fn NewAppSettingItem() AppSettingItem
```

#### `NewAppSettingsListGroup`

Creates the list for one item in the settings descriptor.

```foundation
fn NewAppSettingsListGroup(item AppSettingItem) AppSettingsListGroup
```

#### `NewAppSidebar`

Creates an application sidebar of a width in pixels.

```foundation
fn NewAppSidebar(width i32) AppSidebar
```

#### `NewAppWindow`

Creates an application window.

Closing it, by the close bubble or by the system, posts closeCode; the
application destroys the window when it is ready.

```foundation
fn NewAppWindow(title String, width i32, height i32, emitter Emitter, closeCode u64) AppWindow
```

#### `NewAppWindowFor`

Creates an application window that belongs to an application: it keeps
the application running while open and carries "win." actions. The
menu bar shows in the desktop top panel, in the app menu bubble, or in
the classic titlebar.

Closing it, by the close bubble or by the system, posts closeCode; the
application destroys the window when it is ready.

```foundation
fn NewAppWindowFor(application Application, title String, width i32, height i32, emitter Emitter, closeCode u64) AppWindow
```

#### `NewApplication`

Creates the application. Activation and command lines forwarded by
other instances post activateCode and commandCode; the command line
comes as the event item, read with CommandLineArguments.

```foundation
fn NewApplication(identifier String, emitter Emitter, single bool, activateCode u64, commandCode u64) Application
```

#### `NewApplicationConfirmDialog`

/ Creates a question of an application that may have no window yet.

```foundation
fn NewApplicationConfirmDialog(application Application, title String, iconName String, description String, primaryLabel String, primaryStyle ConfirmActionStyle) ConfirmDialog
```

#### `NewApplicationDialog`

Creates a dialog of an application, with no parent window.

```foundation
fn NewApplicationDialog(application Option<Application>, title String, width i32, modal bool) AppDialog
```

#### `NewAsset`

/ Makes an empty colour asset at version 1.

```foundation
fn NewAsset() Asset
```

#### `NewAssetLibrary`

/ Opens an asset file and follows changes made by other applications.

```foundation
fn NewAssetLibrary(file String) AssetLibrary
```

#### `NewAsync`

Creates the worker threads for an application loop. Finished work is
announced on the loop with code; see Async.Next.

```foundation
fn NewAsync<A>(emitter Emitter, code u64) Async<A>
```

#### `NewAsyncWork`

Wraps a function as work for Dispatch or Run.

```foundation
fn NewAsyncWork<A>($run transferable fn(Cancellation) Option<transferable fn(&A) void>) AsyncWork<A>
```

#### `NewAvatar`

Creates a round avatar showing initials on a colour picked from seed.

Size is 36 or 112 pixels; other sizes use the 36 pixel lettering.

```foundation
fn NewAvatar(initials String, seed String, size i32) Label
```

#### `NewAvatarPicture`

/ new Singularity.Widgets.Avatar(size).

```foundation
fn NewAvatarPicture(size i32) AvatarPicture
```

#### `NewBackgroundWork`

Makes work on the main thread that follows a progress bar; a worker
thread joins it with Share and Enter.

```foundation
fn NewBackgroundWork(bar Widget) BackgroundWork
```

#### `NewBanner`

Creates a banner with a message and a look.

```foundation
fn NewBanner(title String, style BannerStyle) Banner
```

#### `NewBottomShellDialog`

Creates a shell dialog anchored to the bottom edge, a margin above it.

```foundation
fn NewBottomShellDialog(application Option<Application>, margin i32) ShellDialog
```

#### `NewBrowserPill`

Creates a pill showing New Tab.

```foundation
fn NewBrowserPill() BrowserPill
```

#### `NewBubbleBox`

Creates an empty bubble row.

```foundation
fn NewBubbleBox() BubbleBox
```

#### `NewBubbleButton`

Creates a bubble button showing a symbolic icon, sized and styled for
hover controls.

```foundation
fn NewBubbleButton(icon String, tooltip String) Button
```

#### `NewBubbleSwitcher`

Creates the pill row of options that switches pages.

```foundation
fn NewBubbleSwitcher() Switcher
```

#### `NewBusProxyForBus`

/ g_dbus_proxy_new_for_bus: ready gets the proxy once its name owner is known and, unless
/ DO_NOT_LOAD_PROPERTIES, its properties are cached, or the error that stopped it.

```foundation
fn NewBusProxyForBus(system bool, flags u32, name String, path String, iface String, $ready fn(Result<BusProxy, String>) void) void
```

#### `NewBusProxyForBusSync`

/ g_dbus_proxy_new_for_bus_sync.

```foundation
fn NewBusProxyForBusSync(system bool, flags u32, name String, path String, iface String) Result<BusProxy, String>
```

#### `NewCalendarAgenda`

/ new CalendarAgenda().

```foundation
fn NewCalendarAgenda() CalendarAgenda
```

#### `NewCalendarAttendee`

/ new CalendarAttendee(email, name, status).

```foundation
fn NewCalendarAttendee(email String, name String, status String) CalendarAttendee
```

#### `NewCalendarDayView`

/ Singularity.Widgets.CalendarDayView.

```foundation
fn NewCalendarDayView(mgr CalendarManager) CalendarTimeGrid
```

#### `NewCalendarEvent`

/ CalendarEvent() with every text empty, spanning start to end.

```foundation
fn NewCalendarEvent(start DateTime, end DateTime) CalendarEvent
```

#### `NewCalendarEventChip`

/ new CalendarEventChip(evt, show_time).

```foundation
fn NewCalendarEventChip(evt CalendarEvent, showTime bool) CalendarEventChip
```

#### `NewCalendarMonthView`

/ new CalendarMonthView(mgr).

```foundation
fn NewCalendarMonthView(mgr CalendarManager) CalendarMonthView
```

#### `NewCalendarNavPicker`

/ Creates a picker showing the current month with today selected.

```foundation
fn NewCalendarNavPicker() CalendarNavPicker
```

#### `NewCalendarProvider`

/ Creates the provider handle for a calendar source. The source keeps it and registers it with the manager.

```foundation
fn NewCalendarProvider(id String, name String, color String, visible bool, kind CalendarProviderKind, $ops CalendarProviderOps) CalendarProvider
```

#### `NewCalendarTimeGrid`

/ new CalendarTimeGrid(mgr, days).

```foundation
fn NewCalendarTimeGrid(mgr CalendarManager, days i32) CalendarTimeGrid
```

#### `NewCalendarWeekView`

/ Singularity.Widgets.CalendarWeekView.

```foundation
fn NewCalendarWeekView(mgr CalendarManager) CalendarTimeGrid
```

#### `NewCallback`

```foundation
fn NewCallback<T>($callback fn(T) void) Callback<T>
```

#### `NewCarousel`

Creates an empty carousel.

```foundation
fn NewCarousel() Carousel
```

#### `NewChip`

/ Creates a chip that is not in a bar.

```foundation
fn NewChip(id String, label String) Chip
```

#### `NewChipBar`

/ Creates an empty chip bar whose chips can be reordered by dragging.

```foundation
fn NewChipBar(emitter Emitter, activateCode u64, closeCode u64, reorderCode u64) ChipBar
```

#### `NewChoiceButton`

Creates a choice button over a list, or empty.

```foundation
fn NewChoiceButton(model Option<ListModel>) ChoiceButton
```

#### `NewChoiceButtonFromStrings`

Creates a choice button over plain strings.

```foundation
fn NewChoiceButtonFromStrings(strings List) ChoiceButton
```

#### `NewCircularButton`

Creates the round icon button used for secondary actions.

```foundation
fn NewCircularButton(icon String, tooltip String, size i32) IconButton
```

#### `NewCircularProgress`

Creates a ring of a diameter in pixels, at least 12.

```foundation
fn NewCircularProgress(diameter i32) CircularProgress
```

#### `NewClamp`

Centres a child and caps its width, for reading-width columns. The child
shrinks below the maximum when the space is narrower.

```foundation
fn NewClamp(child Widget, maximum i32) WidgetRef
```

#### `NewCloseButton`

Creates the button that closes a window or panel.

```foundation
fn NewCloseButton() IconButton
```

#### `NewColorPickerButton`

Creates a colour picker button showing a colour.

```foundation
fn NewColorPickerButton(initial Color) ColorPickerButton
```

#### `NewColorSchemePreview`

Creates a 140x80 colour-scheme preview swatch for theme.

```foundation
fn NewColorSchemePreview(theme TerminalTheme) ColorSchemePreview
```

#### `NewColorSchemeRow`

Creates a PreferencesRow with a FlowBox of colour-scheme swatches.

```foundation
fn NewColorSchemeRow(title String, themes Vec<TerminalTheme>, current String) ColorSchemeRow
```

#### `NewColorStop`

/ Returns a stop at a position with a colour.

```foundation
fn NewColorStop(offset f64, color Color) ColorStop
```

#### `NewColorSwatch`

Creates a black swatch of a size, with corners of a radius.

```foundation
fn NewColorSwatch(width i32, height i32, radius f64) ColorSwatch
```

#### `NewColumnBrowser`

/ Creates a browser without columns.

```foundation
fn NewColumnBrowser() ColumnBrowser
```

#### `NewColumnBrowserPane`

/ Creates an empty column of the requested width.

```foundation
fn NewColumnBrowserPane(width i32) ColumnBrowserPane
```

#### `NewCommandCapture`

```foundation
fn NewCommandCapture() CommandCapture
```

#### `NewCommandPalette`

Creates a hidden command palette.

```foundation
fn NewCommandPalette() CommandPalette
```

#### `NewConfirmDialog`

Creates a question for a parent window with a title, an optional icon
and description (empty for none) and the label and colour of the main
action.

```foundation
fn NewConfirmDialog(parent IsWindow, title String, iconName String, description String, primaryLabel String, primaryStyle ConfirmActionStyle) ConfirmDialog
```

#### `NewConfirmRow`

Creates a row that removes something after a confirmation; an empty
icon shows none.

```foundation
fn NewConfirmRow(title String, subtitle String, iconName String) ConfirmRow
```

#### `NewContentBin`

```foundation
fn NewContentBin() ContentBin
```

#### `NewContentWindow`

Creates an application window with no bubble row of its own. Closing
it by the system posts closeCode with the window as the event item;
the application destroys it when ready.

```foundation
fn NewContentWindow(application Application, title String, width i32, height i32, emitter Emitter, closeCode u64) ContentWindow
```

#### `NewContextMenu`

Creates a context menu attached to a widget. Once closed, the menu
takes itself off the widget.

```foundation
fn NewContextMenu(parent Widget) ContextMenu
```

#### `NewContextRibbon`

Creates a ribbon for an application; an empty id uses the running
application, whose toolbar settings then choose the style.

```foundation
fn NewContextRibbon(appId String) ContextRibbon
```

#### `NewControlStrip`

Creates a control strip with the given top and bottom margins.

```foundation
fn NewControlStrip(top i32, bottom i32) ControlStrip
```

#### `NewCurveAnimation`

Creates a timed animation that follows one of the Motion curves.

```foundation
fn NewCurveAnimation(from f64, to f64, milliseconds u32, curve Curve) Animation
```

#### `NewCustomAnimation`

Creates an animation whose frames come from a closure that gets the
elapsed milliseconds and returns whether to keep going.

```foundation
fn NewCustomAnimation($update fn(f64) bool) Animation
```

#### `NewCustomWidget`

```foundation
fn NewCustomWidget(cssClass String) CustomWidget
```

#### `NewDataGridView`

Creates an empty grid of two to eight columns.

```foundation
fn NewDataGridView() DataGridView
```

#### `NewDataListView`

Creates an empty table with row separators.

```foundation
fn NewDataListView() DataListView
```

#### `NewDbusmenuClient`

/ Dbusmenu.Client(bus_name, object_path).

```foundation
fn NewDbusmenuClient(busName String, objectPath String) DbusmenuClient
```

#### `NewDescribedPreferencesGroup`

Creates a group of rows with a title and a line under it; either may be
empty.

```foundation
fn NewDescribedPreferencesGroup(title String, description String) PreferencesGroup
```

#### `NewDesktopPermission`

/ Creates a permission for the calling process and begins watching authority changes.

```foundation
fn NewDesktopPermission(name String) Result<own DesktopPermission, String>
```

#### `NewDetailPane`

/ Creates a detail pane around the main view.

```foundation
fn NewDetailPane(main Widget) DetailPane
```

#### `NewDetailedSelectionRow`

Creates a selection row whose choices carry values, subtitles and
icons.

```foundation
fn NewDetailedSelectionRow(title String, items Vec<SelectionItem>, current String) SelectionRow
```

#### `NewDiffView`

Makes an empty diff view.

```foundation
fn NewDiffView() DiffView
```

#### `NewDockMenu`

Creates an empty dock menu for an application id. Nothing shows until
Publish.

```foundation
fn NewDockMenu(bus Bus, identifier String, emitter Emitter, code u64) DockMenu
```

#### `NewDrawingArea`

/ Creates a drawing area painted by draw with its current width and height.

```foundation
fn NewDrawingArea($draw fn(Canvas, i32, i32) void) DrawingArea
```

#### `NewEdgeSheet`

/ Creates a sheet that slides over a host from the given edge.

```foundation
fn NewEdgeSheet(host Widget, edge PackType) EdgeSheet
```

#### `NewEdgeSwipe`

/ Creates an edge swipe that tracks touches on a host widget.

```foundation
fn NewEdgeSwipe(host Widget) EdgeSwipe
```

#### `NewEmailRow`

Creates an EntryRow that validates input as an email address.

```foundation
fn NewEmailRow(title String) EmailRow
```

#### `NewEmptyMotionBin`

```foundation
fn NewEmptyMotionBin() MotionBin
```

#### `NewEntryRow`

Creates a row that edits text, showing the title as its placeholder.

```foundation
fn NewEntryRow(title String, value String) EntryRow
```

#### `NewEventQueue`

/ Creates an empty queue for widget events.

```foundation
fn NewEventQueue() EventQueue
```

#### `NewExpanderRow`

Creates a row that reveals rows added with AddRow; an icon name may be
empty.

```foundation
fn NewExpanderRow(title String, subtitle String, iconName String) ExpanderRow
```

#### `NewFileFilters`

/ Starts an empty list of filters.

```foundation
fn NewFileFilters() FileFilters
```

#### `NewFileIconProvider`

/ Creates a provider. load gives its icon to the callback it receives, once.

```foundation
fn NewFileIconProvider($matches fn(String, String) bool, $load fn(String, i32, Callback<Option<Texture>>) void) FileIconProvider
```

#### `NewFilesPlugin`

```foundation
fn NewFilesPlugin($activate fn(FilesPluginContext) void, $deactivate fn() void) FilesPlugin
```

#### `NewFilesPluginContext`

```foundation
fn NewFilesPluginContext($providerAdded fn(FileIconProvider) void, $providerRemoved fn(FileIconProvider) void, $actionAdded fn(FileAction) void, $actionRemoved fn(FileAction) void) FilesPluginContext
```

#### `NewFindReplaceBar`

Creates a find and replace bar, hidden until opened.

```foundation
fn NewFindReplaceBar() FindReplaceBar
```

#### `NewFixedWidth`

/ Wraps a child in a fixed-width container.

```foundation
fn NewFixedWidth(child Widget, width i32, name String) FixedWidth
```

#### `NewFloatingFormatBar`

Creates the floating format bar.

```foundation
fn NewFloatingFormatBar() FloatingFormatBar
```

#### `NewFloatingPanel`

Creates a floating panel for an overlay. The close button takes the
panel off and posts closeCode.

```foundation
fn NewFloatingPanel(overlay Overlay, emitter Emitter, closeCode u64) FloatingPanel
```

#### `NewFocusOrigin`

/ Remembers the focused widget and its position inside the root.

```foundation
fn NewFocusOrigin(target Widget, root Widget) FocusOrigin
```

#### `NewFoldScreen`

Creates a screen description; the sides can be given in any order.

```foundation
fn NewFoldScreen(connector String, width i32, height i32) FoldScreen
```

#### `NewGitRepo`

/ Opens a repository at the top folder of its working tree.

```foundation
fn NewGitRepo(root String) GitRepo
```

#### `NewGlassBin`

Creates a glass bin around a child with a material.

```foundation
fn NewGlassBin(child Option<WidgetRef>, material GlassMaterial) GlassBin
```

#### `NewGlassIndicator`

Creates the indicator of a host widget whose draw handler calls Draw.

```foundation
fn NewGlassIndicator(host Widget) GlassIndicator
```

#### `NewGlobalMenuBar`

/ Creates an empty menu bar.

```foundation
fn NewGlobalMenuBar() GlobalMenuBar
```

#### `NewGroupExpanderImage`

Returns the small hidden arrow a group header shows once it has rows.

```foundation
fn NewGroupExpanderImage() Image
```

#### `NewGroupedDataListView`

Creates an empty table whose rows can be grouped under expandable
headers.

```foundation
fn NewGroupedDataListView() DataListView
```

#### `NewHandledChipBar`

/ Creates an empty chip bar that reports through its handlers alone.

```foundation
fn NewHandledChipBar() ChipBar
```

#### `NewHandlers`

Creates an empty handler table.

```foundation
fn NewHandlers() Handlers
```

#### `NewHandlersOf`

Creates an empty table of handlers that take a value.

```foundation
fn NewHandlersOf<T>() HandlersOf<T>
```

#### `NewHingeSplit`

Creates an empty split.

```foundation
fn NewHingeSplit() HingeSplit
```

#### `NewHostWindow`

/ Creates a window for an application that saves its state and closes by itself, without a message to the application.

```foundation
fn NewHostWindow(application Application, title String, width i32, height i32) AppWindow
```

#### `NewHostedEmitter`

/ Creates an emitter that dispatches messages on the hosting application's sit loop.

```foundation
fn NewHostedEmitter($handler fn($Event) void) own HostedEmitter
```

#### `NewHoverControls`

/ Creates an empty bubble row.

```foundation
fn NewHoverControls() HoverControls
```

#### `NewHttpCall`

/ Makes a call with an empty body, a minute of patience and redirects followed.

```foundation
fn NewHttpCall(method String, url String) HttpCall
```

#### `NewHttpRequest`

/ Builds a request that follows up to twenty redirects, gives up after timeoutSeconds and accepts
/ at most limit bytes of body.

```foundation
fn NewHttpRequest(method String, url String, $body own Bytes, timeoutSeconds u32, limit u64) Result<Request, String>
```

#### `NewIconBubble`

Creates an icon bubble for the floating bar.

```foundation
fn NewIconBubble(icon String, tooltip String) Button
```

#### `NewIconButton`

Creates a frameless icon button; an empty tooltip sets none.

```foundation
fn NewIconButton(icon String, tooltip String, size i32) IconButton
```

#### `NewIconHover`

/ Creates a hover that plays at most limitMs of motion.

```foundation
fn NewIconHover(limitMs u32) IconHover
```

#### `NewIconMenuRow`

Creates a menu row showing an icon such as an application icon; without
one it shows a generic program icon.

```foundation
fn NewIconMenuRow(label String, $icon Option<Icon>) Button
```

#### `NewImageViewer`

Creates a viewer over a parent window for count images, showing the one
at index; images arrive with SetImage.

```foundation
fn NewImageViewer(parent Option<Window>, count i32, index i32) ImageViewer
```

#### `NewInfoBar`

/ Creates an info bar with no message and no buttons.

```foundation
fn NewInfoBar() InfoBar
```

#### `NewInspectorPanel`

Creates an inspector panel of a fixed width. With an inset header the
header clears the window bubbles, otherwise the whole body does.

```foundation
fn NewInspectorPanel(width i32, insetHeader bool) InspectorPanel
```

#### `NewKeyframeAnimation`

Creates a keyframe animation that starts at a value; add frames with
AddFrame.

```foundation
fn NewKeyframeAnimation(milliseconds u32, start f64) Animation
```

#### `NewLedMatrixView`

Creates a 13 by 8 grid of dark LEDs in orange.

```foundation
fn NewLedMatrixView() LedMatrixView
```

#### `NewListAnimator`

Creates an animator for the rows of a container.

```foundation
fn NewListAnimator(container Widget) ListAnimator
```

#### `NewListPopover`

Creates a list popover pointing at anchor; its add button posts
addCode.

```foundation
fn NewListPopover(anchor Widget, title String, addTooltip String, emitter Emitter, addCode u64) ListPopover
```

#### `NewLiveToast`

/ Makes a toast that stays for five seconds.

```foundation
fn NewLiveToast(title String) LiveToast
```

#### `NewLocalProvider`

/ new LocalProvider(name, id, filename, color).

```foundation
fn NewLocalProvider(name String, id String, filename String, color String) LocalProvider
```

#### `NewLooseWindow`

/ Creates a window outside any application that closes by itself; a close handler added to it can keep it.

```foundation
fn NewLooseWindow(title String, width i32, height i32) AppWindow
```

#### `NewMediaArt`

Creates artwork of a size showing an icon; round makes it a circle and
a positive height makes it taller or shorter than wide.

```foundation
fn NewMediaArt(size i32, iconName String, round bool, height i32) MediaArt
```

#### `NewMediaArtwork`

Creates an artwork with a cover side and an app icon side.

```foundation
fn NewMediaArtwork(size i32, badgeSize i32) MediaArtwork
```

#### `NewMediaHero`

Creates a hero with artwork of a size showing an icon.

```foundation
fn NewMediaHero(iconName String, artSize i32, artHeight i32) MediaHero
```

#### `NewMediaPlayerCard`

Creates the card that shows the media player playing now over the
MPRIS bus: cover, title, artist, transport buttons, a seek bar, the
player's app with a dot per player when several run, and a mute button.
It hides itself while nothing plays.

```foundation
fn NewMediaPlayerCard() WidgetRef
```

#### `NewMediaShelf`

Creates a shelf with a title whose tiles are tileSize wide, round for
people and artists.

```foundation
fn NewMediaShelf(title String, tileSize i32, round bool) MediaShelf
```

#### `NewMenu`

Creates a menu that opens below an anchor widget.

```foundation
fn NewMenu(anchor Widget) Menu
```

#### `NewMenuItem`

/ Creates a labelled entry with an optional detailed action.

```foundation
fn NewMenuItem(label String, detailedAction String) own MenuItem
```

#### `NewMenuLine`

/ Makes a menu line from a label and a detailed action such as "win.open".

```foundation
fn NewMenuLine(label String, command String) MenuLine
```

#### `NewMenuRow`

Creates a menu row; an empty icon shows none.

```foundation
fn NewMenuRow(label String, icon String) MenuRow
```

#### `NewMessageDialog`

Creates a message with a single button, OK unless a label is given.

```foundation
fn NewMessageDialog(parent IsWindow, title String, iconName String, description String, buttonLabel String) ConfirmDialog
```

#### `NewMigrationPicture`

Returns a picture of the given pixels.

```foundation
fn NewMigrationPicture($pixels own Bytes) MigrationPicture
```

#### `NewMigrationService`

Starts serving moves for an app. Calls reach the loop as code and the
waits of a move as code + 1.

```foundation
fn NewMigrationService<A Migratable<A>>(application Application, emitter Emitter, code u64) MigrationService<A>
```

#### `NewMigrationWidgets`

Returns an empty widget state.

```foundation
fn NewMigrationWidgets() MigrationWidgets
```

#### `NewMiniBar`

Creates an empty bar with an optional colour, empty for the accent.

```foundation
fn NewMiniBar(color String) MiniBar
```

#### `NewMotionBin`

```foundation
fn NewMotionBin(child Widget) MotionBin
```

#### `NewNavigation`

Creates the box that holds the rows of an application sidebar.

```foundation
fn NewNavigation() Box
```

#### `NewNote`

/ Makes an empty note with an id.

```foundation
fn NewNote(id String) Note
```

#### `NewNoteId`

/ Makes a version 4 UUID for a new note.

```foundation
fn NewNoteId() String
```

#### `NewNoteStore`

/ Makes a note store and records the default paths for older notes.

```foundation
fn NewNoteStore(dir String) NoteStore
```

#### `NewOptionsSelectionRow`

Creates a selection row from app setting options: values are option
ids, texts their labels.

```foundation
fn NewOptionsSelectionRow(title String, options Vec<AppSettingOption>, current String) SelectionRow
```

#### `NewOverlaySearch`

Creates a hidden overlay search card.

```foundation
fn NewOverlaySearch() OverlaySearch
```

#### `NewOverviewWidgetConfigStore`

/ NewOverviewWidgetConfigStore(load_config, save_config).

```foundation
fn NewOverviewWidgetConfigStore($load fn(String) Option<Variant>, $save fn(String, $Option<Variant>) void) OverviewWidgetConfigStore
```

#### `NewOverviewWidgetProvider`

/ NewOverviewWidgetProvider(id, provider_id, display_name, icon_name, supported_sizes, create_instance, configure_instance, can_configure).

```foundation
fn NewOverviewWidgetProvider(id String, providerId String, displayName String, iconName String, supportedSizes Vec<WidgetSize>, $createInstance fn(String, WidgetSize, $Option<Variant>) WidgetRef, $configureInstance fn(String) void, $canConfigure fn(String) bool) OverviewWidgetProvider
```

#### `NewPageCanvas`

Creates an A4 page with its ruler.

```foundation
fn NewPageCanvas() PageCanvas
```

#### `NewPageHero`

Creates a hero with a large icon and a title.

```foundation
fn NewPageHero(iconName String, title String) PageHero
```

#### `NewPasswordRow`

Creates a row that edits a hidden password, with a button that shows
it.

```foundation
fn NewPasswordRow(title String, value String) EntryRow
```

#### `NewPatternPad`

Creates an empty pattern pad.

```foundation
fn NewPatternPad() PatternPad
```

#### `NewPluginWallpapers`

```foundation
fn NewPluginWallpapers(registry WallpaperProviderRegistry) PluginWallpapers
```

#### `NewPortalRequest`

/ Creates a handle for a portal request.

```foundation
fn NewPortalRequest() PortalRequest
```

#### `NewPreferencesGroup`

Creates a group of rows; an empty title or description is left out.

```foundation
fn NewPreferencesGroup(title String) PreferencesGroup
```

#### `NewPreferencesPage`

Creates an empty preferences page with the standard margins.

```foundation
fn NewPreferencesPage() PreferencesPage
```

#### `NewPreferencesRow`

Creates an empty preferences row; give it a child with SetChild.

```foundation
fn NewPreferencesRow() PreferencesRow
```

#### `NewPreferencesWindow`

Creates a Preferences dialog that scrolls a page; it is meant for the
settings an app keeps outside the system Settings.

```foundation
fn NewPreferencesWindow(parent Option<Window>, page Widget, modal bool) AppDialog
```

#### `NewProfile`

Returns a profile with no rules and no settings.

```foundation
fn NewProfile(id String, name String, iconName String, builtin bool) Profile
```

#### `NewProfileArea`

Returns an area with no options, not yet exported.

```foundation
fn NewProfileArea(id String, label String, iconName String) ProfileArea
```

#### `NewProfileAreaInfo`

Returns an area with no options.

```foundation
fn NewProfileAreaInfo(id String, label String, iconName String) ProfileAreaInfo
```

#### `NewProfileCondition`

Returns a condition of a kind with its default values.

```foundation
fn NewProfileCondition(kind String) ProfileCondition
```

#### `NewProfileFacts`

Returns the facts of a moment with nothing connected or running.

```foundation
fn NewProfileFacts() ProfileFacts
```

#### `NewProfileOption`

Returns an option with the default range and no choices.

```foundation
fn NewProfileOption(key String, label String, kind String) ProfileOption
```

#### `NewProfileRule`

Returns an enabled rule without conditions.

```foundation
fn NewProfileRule() ProfileRule
```

#### `NewQuickSettingTile`

Creates a quick setting tile with a title and an icon.

```foundation
fn NewQuickSettingTile(title String, icon String, active bool) QuickSettingTile
```

#### `NewReadAloudButton`

Creates a read aloud button.

```foundation
fn NewReadAloudButton() ReadAloudButton
```

#### `NewRecentColorsRow`

Creates a row of up to max recent colours, filled once the colour
picker answers.

```foundation
fn NewRecentColorsRow(max i32) RecentColorsRow
```

#### `NewRecurrenceRule`

/ new RecurrenceRule(frequency, interval).

```foundation
fn NewRecurrenceRule(frequency RecurrenceFrequency, interval i32) RecurrenceRule
```

#### `NewRibbonButton`

Creates a ribbon button; an empty action leaves the click to
OnActivated.

```foundation
fn NewRibbonButton(id String, icon String, label String, tooltip String, command String, target Option<Variant>) RibbonButton
```

#### `NewRibbonMenu`

Creates a ribbon menu button.

```foundation
fn NewRibbonMenu(id String, icon String, label String, tooltip String) RibbonMenu
```

#### `NewRibbonSelector`

Creates a ribbon selector showing widthChars characters of the chosen
option.

```foundation
fn NewRibbonSelector(id String, tooltip String, widthChars i32, icon String) RibbonSelector
```

#### `NewRibbonSeparator`

Creates a vertical separator between groups of items.

```foundation
fn NewRibbonSeparator(id String) RibbonItem
```

#### `NewRibbonToggle`

Creates a ribbon toggle; an empty action leaves the state to
OnToggled.

```foundation
fn NewRibbonToggle(id String, icon String, label String, tooltip String, command String, target Option<Variant>) RibbonToggle
```

#### `NewRibbonWidget`

Places any widget in a ribbon; with a label, a button child shows in
the More menu when it does not fit.

```foundation
fn NewRibbonWidget(id String, child Widget, label String, icon String) RibbonItem
```

#### `NewRulerWidget`

Creates a ruler for an A4 page with 25 mm margins.

```foundation
fn NewRulerWidget() RulerWidget
```

#### `NewScaleBin`

Creates a bin around a child, at factor 1.

```foundation
fn NewScaleBin(child Widget) ScaleBin
```

#### `NewScreenFlash`

/ new ScreenFlash(app).

```foundation
fn NewScreenFlash(app Application) ScreenFlash
```

#### `NewScreenshotCarousel`

Creates a carousel for count screenshots; with none it stays hidden.

```foundation
fn NewScreenshotCarousel(count i32) ScreenshotCarousel
```

#### `NewScrollFade`

Creates a fade around a scrolled window.

```foundation
fn NewScrollFade(scrolled ScrolledWindow) ScrollFade
```

#### `NewSearchAction`

/ new SearchAction(id, label, icon_name).

```foundation
fn NewSearchAction(id String, label String, iconName Option<String>) SearchAction
```

#### `NewSearchActions`

Starts an empty set of secondary buttons.

```foundation
fn NewSearchActions() SearchActions
```

#### `NewSearchBubble`

Creates a search bubble; an empty placeholder shows "Search…".

```foundation
fn NewSearchBubble(placeholder String) SearchBubble
```

#### `NewSearchEntry`

Creates a search field that fills its row.

```foundation
fn NewSearchEntry(placeholder String) SearchEntry
```

#### `NewSearchMetaDetails`

/ Details that change nothing until one is set.

```foundation
fn NewSearchMetaDetails() SearchMetaDetails
```

#### `NewSearchMetas`

Starts an empty answer to GetResultMetas.

```foundation
fn NewSearchMetas() SearchMetas
```

#### `NewSearchProvider`

/ A provider that answers through search.

```foundation
fn NewSearchProvider(id String, name String, kind SearchProviderKind, $search fn(String, $Option<Cancellation>, $fn($Vec<SearchResult>) void) void) SearchProvider
```

#### `NewSearchResult`

/ new SearchResult(provider, title, description, icon_name, gicon, action_id).

```foundation
fn NewSearchResult(provider SearchProvider, title String, description Option<String>, iconName Option<String>, gicon Option<Icon>, actionId Option<String>) SearchResult
```

#### `NewSearchResultFrom`

/ A result of the provider with the given id and name, for providers that build results inside their own search.

```foundation
fn NewSearchResultFrom(providerId String, providerName String, title String, description Option<String>, iconName Option<String>, gicon Option<Icon>, actionId Option<String>) SearchResult
```

#### `NewSearchableExpanderRow`

Creates an expander row with a search field above a scrolling list.

```foundation
fn NewSearchableExpanderRow(title String, subtitle String, iconName String) SearchableExpanderRow
```

#### `NewSectionedList`

Creates an empty list with a search field.

```foundation
fn NewSectionedList() SectionedList
```

#### `NewSegmentedControl`

Creates the segmented control: buttons in one track with a springing
accent pill under the current one.

```foundation
fn NewSegmentedControl() Switcher
```

#### `NewSelectionItem`

Returns a choice whose value is its text.

```foundation
fn NewSelectionItem(label String) SelectionItem
```

#### `NewSelectionRow`

Creates a selection row of plain choices, each value being its text.

```foundation
fn NewSelectionRow(title String, labels List, current String) SelectionRow
```

#### `NewShadeBin`

Creates a shade bin around a child.

```foundation
fn NewShadeBin(child Widget) ShadeBin
```

#### `NewSharedCounter`

/ A counter holding initial.

```foundation
fn NewSharedCounter(initial i32) SharedCounter
```

#### `NewShellConfirmDialog`

Creates a full-screen confirmation, hidden; an empty icon or
description is left out.

```foundation
fn NewShellConfirmDialog(application Option<Application>, title String, iconName String, description String, primaryLabel String, primaryStyle ConfirmActionStyle) ShellConfirmDialog
```

#### `NewShellDialog`

Creates a shell dialog that draws its content on a card, with no
anchors.

```foundation
fn NewShellDialog(application Option<Application>) ShellDialog
```

#### `NewShortcutsDialog`

Creates a dialog listing the keyboard shortcuts of an application.
Every top-level menu of the menu bar becomes a group holding the items
that have an accelerator.

```foundation
fn NewShortcutsDialog(parent Option<Window>, application Application) AppDialog
```

#### `NewSidebarRow`

Creates a sidebar navigation row with an icon and a title.

```foundation
fn NewSidebarRow(icon String, title String) SidebarRow
```

#### `NewSidebarSectionLabel`

Creates an uppercase section heading for a sidebar.

```foundation
fn NewSidebarSectionLabel(title String) Box
```

#### `NewSidebarTabs`

Creates sidebar tabs, bound to a stack when one is given.

```foundation
fn NewSidebarTabs(stack Option<Stack>) SidebarTabs
```

#### `NewSignal`

Creates a signal without a value.

```foundation
fn NewSignal() Signal
```

#### `NewSignalOf`

Creates a signal that carries a value.

```foundation
fn NewSignalOf<T>() SignalOf<T>
```

#### `NewSkeleton`

Creates a placeholder of a shape and size; a negative width fills the
row.

```foundation
fn NewSkeleton(shape SkeletonShape, width i32, height i32) Skeleton
```

#### `NewSkeletonGrid`

Creates a grid of placeholder tiles of a size, each with an optional
caption line.

```foundation
fn NewSkeletonGrid(count u32, tileWidth i32, tileHeight i32, caption bool) FlowBox
```

#### `NewSkeletonList`

Creates a list of placeholder rows, each with an optional avatar and two
lines of different lengths.

```foundation
fn NewSkeletonList(rows u32, avatar bool) Box
```

#### `NewSnapshotCover`

/ Paints a texture at its own size and lets events through.

```foundation
fn NewSnapshotCover(texture Texture) CustomWidget
```

#### `NewSourceMap`

/ Makes the small picture of the text of a source view.

```foundation
fn NewSourceMap(source SourceView) SourceMap
```

#### `NewSourceSearch`

/ Starts a search in a buffer; its matches follow every change of the text.

```foundation
fn NewSourceSearch(buffer TextBuffer, settings SourceSearchSettings) SourceSearch
```

#### `NewSourceView`

Makes a source view with a new buffer.

```foundation
fn NewSourceView() SourceView
```

#### `NewSourceViewWithBuffer`

Makes a source view showing a buffer.

```foundation
fn NewSourceViewWithBuffer(buffer TextBuffer) SourceView
```

#### `NewSparkLine`

Creates a sparkline holding size points; an empty colour follows the
system accent colour.

```foundation
fn NewSparkLine(size i32, color String) SparkLine
```

#### `NewSpinRow`

Creates a row with a number field between min and max.

```foundation
fn NewSpinRow(title String, subtitle String, min f64, max f64, step f64, value f64) SpinRow
```

#### `NewSplitView`

Creates a split view of a list and a detail.

```foundation
fn NewSplitView(list Widget, detail Widget) SplitView
```

#### `NewSpringAnimation`

Creates a spring animation between two values with a Motion spring.
While Reduced Motion is on it plays a short linear change.

```foundation
fn NewSpringAnimation(from f64, to f64, spring Spring) Animation
```

#### `NewSpringAnimationWith`

Creates a spring animation with explicit physics.

```foundation
fn NewSpringAnimationWith(from f64, to f64, damping f64, stiffness f64, mass f64) Animation
```

#### `NewStartupBoot`

Creates the boot of an application whose state implements
StartupBootable. The runner posts code and code + 1, which the loop
hands to Handle.

```foundation
fn NewStartupBoot<A StartupBootable<A>>(app Application, emitter Emitter, code u64) StartupBoot<A>
```

#### `NewStartupPlan`

Creates an empty plan of a kind.

```foundation
fn NewStartupPlan<A>(kind StartupPlanKind) StartupPlan<A>
```

#### `NewStartupRequest`

Creates a request of a kind, with the URIs of files to open and a hint.

```foundation
fn NewStartupRequest(kind StartupRequestKind, files List, hint String) StartupRequest
```

#### `NewStartupRunner`

Creates a runner for a plan, posting its messages through emitter with
code and the code after it.

```foundation
fn NewStartupRunner<A>($plan StartupPlan<A>, app Application, request StartupRequest, emitter Emitter, code u64) StartupRunner<A>
```

#### `NewStateId`

Returns an id distinct from every other id this thread issued, for keying
the typed state of a service or a view.

```foundation
fn NewStateId() u64
```

#### `NewStatusPage`

Creates a status page with an icon, a title and a description; an
empty value leaves that part hidden.

```foundation
fn NewStatusPage(iconName String, title String, description String) StatusPage
```

#### `NewStepIsland`

Creates the bar of a flow with the titles of its steps.

```foundation
fn NewStepIsland(steps [String]) StepIsland
```

#### `NewStepIslandOf`

/ Creates the bar of a flow whose steps are known only while the program runs.

```foundation
fn NewStepIslandOf(steps List) StepIsland
```

#### `NewStyleChooser`

Creates a paragraph style chooser showing Body.

```foundation
fn NewStyleChooser() StyleChooser
```

#### `NewSuggestedBubble`

Creates the highlighted text bubble that confirms an edit.

```foundation
fn NewSuggestedBubble(label String) Button
```

#### `NewSwipeAction`

/ Creates a labelled swipe action with an icon and style.

```foundation
fn NewSwipeAction(label String, iconName String, style SwipeStyle) SwipeAction
```

#### `NewSwipeNavigation`

Wraps content with swipe navigation.

```foundation
fn NewSwipeNavigation(content Widget) SwipeNavigation
```

#### `NewSwitchRow`

Creates a row with a switch.

```foundation
fn NewSwitchRow(title String, subtitle String, active bool) SwitchRow
```

#### `NewTabBar`

/ Creates a tab bar bound to a notebook.

```foundation
fn NewTabBar(notebook Notebook) TabBar
```

#### `NewTabButton`

Creates a tab for a page.

```foundation
fn NewTabButton(page Widget) TabButton
```

#### `NewTabContainer`

Creates an empty tab container.

```foundation
fn NewTabContainer() TabContainer
```

#### `NewTextBubble`

Creates a text bubble for the floating bar.

```foundation
fn NewTextBubble(label String) Button
```

#### `NewTextItem`

/ Creates a text payload for an application message.

```foundation
fn NewTextItem(value String) EventItem
```

#### `NewThemePreview`

Creates a preview with the shell and app window dark or light.

```foundation
fn NewThemePreview(shellDark bool, appDark bool) ThemePreview
```

#### `NewTileCache`

/ Creates an empty cache of square tiles.

```foundation
fn NewTileCache(tileSize i32) TileCache
```

#### `NewTileTree`

Makes an empty tree.

```foundation
fn NewTileTree() TileTree
```

#### `NewTimePicker`

Creates a time picker showing an "HH:MM" time.

```foundation
fn NewTimePicker(initial String) TimePicker
```

#### `NewTimedAnimation`

Creates a timed animation between two values.

```foundation
fn NewTimedAnimation(from f64, to f64, milliseconds u32, easing Easing) Animation
```

#### `NewToast`

Makes a toast that says a message for five seconds.

```foundation
fn NewToast(title String) Toast
```

#### `NewToastBar`

Makes a toast bar that posts its messages with codes from base up to
base plus ToastCodeCount.

```foundation
fn NewToastBar(emitter Emitter, base u64) ToastBar
```

#### `NewToastHost`

Creates a toast host; pressing the action of a toast runs the handler
with the code of the toast before the toast goes away.

```foundation
fn NewToastHost($handler fn(u64) void) ToastHost
```

#### `NewToastOverlay`

Creates a toast overlay; toast actions post their code to the emitter.

```foundation
fn NewToastOverlay(emitter Emitter) ToastOverlay
```

#### `NewToastOverlayActing`

Creates a toast overlay; toast actions call the handler with their code.

```foundation
fn NewToastOverlayActing($acted fn(u64) void) ToastOverlay
```

#### `NewToolBar`

Creates a toolbar.

```foundation
fn NewToolBar() ToolBar
```

#### `NewToolPalette`

Creates an empty tool palette.

```foundation
fn NewToolPalette() ToolPalette
```

#### `NewTvTextKeys`

/ Makes a remote keyboard link for a window.

```foundation
fn NewTvTextKeys() TvTextKeys
```

#### `NewVariantBuilder`

```foundation
fn NewVariantBuilder(kind String) VariantBuilder
```

#### `NewVelocityTracker`

Creates an empty velocity tracker.

```foundation
fn NewVelocityTracker() VelocityTracker
```

#### `NewViewHeading`

Creates a heading for a window that already has its sidebar.

```foundation
fn NewViewHeading(window AppWindow, margin i32) ViewHeading
```

#### `NewVpnProvider`

/ Creates a provider whose connections come from a function the settings call each time.

```foundation
fn NewVpnProvider(id String, displayName String, $connections fn() Vec<VpnConnection>) VpnProvider
```

#### `NewWake`

/ A signal nobody has raised yet.

```foundation
fn NewWake() Wake
```

#### `NewWallpaperHelperProvider`

```foundation
fn NewWallpaperHelperProvider(helper String) WallpaperHelperProvider
```

#### `NewWallpaperItem`

Creates an empty WallpaperItem with default values.

```foundation
fn NewWallpaperItem() WallpaperItem
```

#### `NewWallpaperProvider`

```foundation
fn NewWallpaperProvider(id String, displayName String, requiresCredentials bool, supportsSearch bool, $onChoices fn(String, Option<Cancellation>, WallpaperChoicesReply) void, $onBrowse fn(String, String, i32, bool, Option<Cancellation>, WallpaperBrowseReply) void, $onImport fn(WallpaperItem, Option<Cancellation>, WallpaperImportReply) void) WallpaperProvider
```

#### `NewWallpaperProviderChoice`

Creates a wallpaper provider choice with the given id and display name.

```foundation
fn NewWallpaperProviderChoice(id String, name String) WallpaperProviderChoice
```

#### `NewWallpaperProviderResult`

Creates an empty WallpaperProviderResult with page count 1.

```foundation
fn NewWallpaperProviderResult() WallpaperProviderResult
```

#### `NewWatchFaceView`

Creates the drawing surface for a face or its preview.

```foundation
fn NewWatchFaceView(face WatchFaceProvider) DrawingArea
```

#### `NewWebCalendarProvider`

/ new WebCalendarProvider(id, name, url, color).

```foundation
fn NewWebCalendarProvider(id String, name String, url String, color String, visible bool) WebCalendarProvider
```

#### `NewWelcomePage`

Creates a welcome page.

```foundation
fn NewWelcomePage(icon String, title String, subtitle String) WelcomePage
```

#### `NewWidgetDrawingArea`

/ Creates a drawing area whose callback can query the style of the area.

```foundation
fn NewWidgetDrawingArea($draw fn(DrawingArea, Canvas, i32, i32) void) DrawingArea
```

#### `NewWidgetSize`

/ WidgetSize(width, height).

```foundation
fn NewWidgetSize(width i32, height i32) WidgetSize
```

#### `NewWindowForm`

Starts following the form factor of a window.

```foundation
fn NewWindowForm(native Window) WindowForm
```

#### `NewWorkerProgress`

/ Prepares to show the progress of a worker with show; create it on the thread of the interface.

```foundation
fn NewWorkerProgress($show fn(i64, i64) void) WorkerProgress
```

#### `NoLiveToast`

```foundation
fn NoLiveToast() LiveToast
```

#### `NoteAddedMessage`

Describes where text went, for a toast: the new note or the note title.

```foundation
fn NoteAddedMessage(note NoteRef, what String) String
```

#### `NoteAddedToast`

Makes the toast that tells where text went and opens the note.

```foundation
fn NoteAddedToast(note NoteRef, what String) LiveToast
```

#### `NoteAttachmentName`

Names an attachment with a prefix, the current time and an extension.

```foundation
fn NoteAttachmentName(prefix String, extension String) String
```

#### `NoteExtension`

The extension of the note files.

```foundation
fn NoteExtension() String
```

#### `NoteSnippetOf`

Returns the lines after the title joined by spaces, without markdown,
stopping after about 160 bytes.

```foundation
fn NoteSnippetOf(body String) String
```

#### `NoteStoreProblem`

/ Tells why the last change a note store refused on this thread was not written, or "" when it was.

```foundation
fn NoteStoreProblem() String
```

#### `NoteTitleOf`

Returns the first line of a note with text, without markdown.

```foundation
fn NoteTitleOf(body String) String
```

#### `NotesAvailable`

Tells whether an installed app keeps notes.

```foundation
fn NotesAvailable() bool
```

#### `NulSeparated`

Joins entries into one String, each ended by a NUL byte, as programs
take their arguments and environment.

```foundation
fn NulSeparated(entries List) String
```

#### `NullObjectPointer`

Returns an empty handle for an optional native object.

SAFETY: the result denotes absence and must never be dereferenced.

```foundation
fn NullObjectPointer() *void
```

#### `ObjectPropertiesOf`

/ Animates numeric properties of an adjustment.

```foundation
fn ObjectPropertiesOf(object Adjustment) ObjectProperties
```

#### `ObserveBackgroundWork`

Tracks whether a bar is in view without changing any priority.

```foundation
fn ObserveBackgroundWork() BackgroundWork
```

#### `OfferingPlugin`

/ Names the plugin whose entry runs now, for the registries that keep what a plugin offers.

```foundation
fn OfferingPlugin() String
```

#### `OnAccentChanged`

Calls the handler whenever the desktop accent colour changes, for as long
as the widget lives.

```foundation
fn OnAccentChanged(widget Widget, $handler fn() void) void
```

#### `OnGlassTuningChanged`

```foundation
fn OnGlassTuningChanged($handler fn() void) GlassTuningWatch
```

#### `OnMotionChanged`

/ Watches changes to reduced motion, timing scale and the paper look.

```foundation
fn OnMotionChanged($handler fn() void) MotionWatch
```

#### `OnMotionChangedFor`

/ Watches motion settings for the lifetime of the widget.

```foundation
fn OnMotionChangedFor(widget Widget, $handler fn() void) void
```

#### `OnNetworkChanged`

/ Calls a handler each time the network becomes available or unavailable.

```foundation
fn OnNetworkChanged($handler fn(bool) void) void
```

#### `OnNextFrame`

```foundation
fn OnNextFrame(widget Widget, $handler fn() void) void
```

#### `OnSettingsChanged`

Calls handler with the key each time a setting changes, and returns the
handler id.

```foundation
fn OnSettingsChanged(settings Settings, $handler fn(String) void) u64
```

#### `OnSourceMarkActivated`

/ Calls a handler with the line and the button of a click on the column with the line marks.

```foundation
fn OnSourceMarkActivated(source SourceView, $activated fn(i32, u32) void) void
```

#### `OnSourceStyleScheme`

/ Calls a function after every change of the style scheme of a text and returns the number to stop it with.

```foundation
fn OnSourceStyleScheme(buffer TextBuffer, $changed fn() void) i32
```

#### `OnStyleRecolored`

/ Runs a handler after the display look changes.

```foundation
fn OnStyleRecolored($handler fn() void) void
```

#### `OnThemeModeChanged`

```foundation
fn OnThemeModeChanged($handler fn() void) ThemeModeWatch
```

#### `OnTrackedPaint`

/ Runs handler in the paint phase of each frame of a window kept by TrackBackgroundEffect.

```foundation
fn OnTrackedPaint(window Widget, $handler fn() void) void
```

#### `OneTimeDomainMatches`

Tells whether a host is the domain or one of its subdomains, ignoring
case and a leading www.

```foundation
fn OneTimeDomainMatches(host String, domain String) bool
```

#### `OpenAddressBus`

```foundation
fn OpenAddressBus(address String, $done fn($Result<Bus, String>) void) void
```

#### `OpenAppSettings`

Opens the settings page of an application in the Settings app of the
shell. Returns false when the shell is not reachable.

```foundation
fn OpenAppSettings(identifier String) bool
```

#### `OpenConversation`

/ Opens a conversation of a channel in the messaging app.

```foundation
fn OpenConversation(channel String, conversation String) void
```

#### `OpenFile`

Opens a file, given as a path or an address, with the app chosen for its
kind: the default for folders, the one picked in mimeapps.list, the only
app that declares the kind, and otherwise asks with ShowOpenWithDialog,
offering to remember the choice.

```foundation
fn OpenFile(file String, parent Option<Window>) void
```

#### `OpenFileWith`

Asks which app opens a file, without offering to remember the choice
by default.

```foundation
fn OpenFileWith(file String, parent Option<Window>) void
```

#### `OpenHttpConnection`

/ Opens a connection to the server of url, over verified TLS for https.

```foundation
fn OpenHttpConnection(url String, timeoutSeconds u32) Result<own HttpConnection, String>
```

#### `OpenNetStream`

/ Connects to host and port, over TLS when tls is set. With trustAny any certificate is accepted,
/ as devices on a local network such as printers use self-signed ones.

```foundation
fn OpenNetStream(host String, port u16, tls bool, trustAny bool, timeoutSeconds u32) Result<own NetStream, String>
```

#### `OpenSettings`

/ Opens a page of the Settings app of the shell, such as "desktop". Returns false when the shell is not reachable.

```foundation
fn OpenSettings(page String) bool
```

#### `OpenShellSettings`

/ Opens a page of the system settings, or says why it could not.

```foundation
fn OpenShellSettings(page String) Result<void, String>
```

#### `OpenUnverifiedHttpConnection`

/ Opens a connection to the server of url, accepting any certificate for https.

```foundation
fn OpenUnverifiedHttpConnection(url String, timeoutSeconds u32) Result<own HttpConnection, String>
```

#### `OpenWebSocket`

/ Opens a WebSocket at a ws or wss address, asking for protocol when it is not empty.

```foundation
fn OpenWebSocket(url String, protocol String, agent String, $events WebSocketEvents) WebSocket
```

#### `OrganizationPath`

Returns the device object on the system bus.

```foundation
fn OrganizationPath() String
```

#### `OrganizationService`

Returns the system service used for device management.

```foundation
fn OrganizationService() String
```

#### `OsdOverlayDefault`

/ Returns the shared overlay of the process.

```foundation
fn OsdOverlayDefault() OsdOverlay
```

#### `OverlaySearchFrom`

Wraps a card made by NewOverlaySearch.

```foundation
fn OverlaySearchFrom(pointer Widget) OverlaySearch
```

#### `OverviewWidgetProviderHandle`

/ OverviewWidgetProviderHandle: the shared sinty handle for provider.

```foundation
fn OverviewWidgetProviderHandle(provider OverviewWidgetProvider) String
```

#### `OverviewWidgetRegistryDefault`

/ OverviewWidgetRegistry.get_default.

```foundation
fn OverviewWidgetRegistryDefault() OverviewWidgetRegistry
```

#### `PackScaledImage`

/ Compute.pack_pixbuf.

```foundation
fn PackScaledImage(image ScaledImage) own Bytes
```

#### `PageDirectionBetween`

Returns the direction of a move from one page position to another.

```foundation
fn PageDirectionBetween(from i32, to i32) PageDirection
```

#### `PageHeroAbove`

/ Returns the hero that heads a widget.

```foundation
fn PageHeroAbove(widget Widget) Option<PageHero>
```

#### `PageHeroIconSize`

The size of the icon of a page hero, in pixels.

```foundation
fn PageHeroIconSize() i32
```

#### `PageHeroOf`

```foundation
fn PageHeroOf(widget Widget) Option<PageHero>
```

#### `PageIndex`

Returns the position of a page in a stack, or -1.

```foundation
fn PageIndex(stack Stack, page Widget) i32
```

#### `PageSizeBytes`

Returns the size of a memory page in bytes, as the kernel reports it.

```foundation
fn PageSizeBytes() i64
```

#### `PageTransitionDistance`

Returns how far a page slides in, in pixels.

```foundation
fn PageTransitionDistance() f64
```

#### `PageTransitionExcluded`

/ Tells whether page motion is kept off a stack.

```foundation
fn PageTransitionExcluded(stack Stack) bool
```

#### `ParentDirectory`

Returns the folder part of a path, or nothing when it has none.

```foundation
fn ParentDirectory(path String) String
```

#### `ParseColor`

Parses a CSS colour such as #3584e4 or rgba(0,0,0,0.5).

```foundation
fn ParseColor(spec String) Option<Color>
```

#### `ParseControlLayout`

Reads a button layout such as "close:" or ":minimize,maximize,close".

```foundation
fn ParseControlLayout(layout String) ControlLayout
```

#### `ParseDouble`

/ double.parse: g_ascii_strtod; 0 when nothing parses.

```foundation
fn ParseDouble(value String) f64
```

#### `ParseInt`

/ int.parse: g_ascii_strtoll in base 10 narrowed as the C cast (int) does; 0 when nothing parses.

```foundation
fn ParseInt(value String) i32
```

#### `ParseNote`

Reads a note file: the front matter when present, then the markdown text.

```foundation
fn ParseNote(id String, contents String) Note
```

#### `ParseNoteTime`

Reads an ISO 8601 time as seconds since 1970, UTC when it names no
offset; 0 when it is not a time.

```foundation
fn ParseNoteTime(value String) i64
```

#### `ParseUint64`

/ uint64.parse: g_ascii_strtoull in base 10; 0 when nothing parses.

```foundation
fn ParseUint64(value String) u64
```

#### `ParseVariant`

```foundation
fn ParseVariant(kind String, source String) Option<Variant>
```

#### `PasteText`

/ Posts the nonempty clipboard text as a text event.

```foundation
fn PasteText(widget Widget, emitter Emitter, code u64) void
```

#### `PathFromUri`

Converts a file URI to a local path; nothing when it is not one.

```foundation
fn PathFromUri(uri String) String
```

#### `PathSettings`

Opens a relocatable schema at a path, when the schema is installed.

```foundation
fn PathSettings(schema String, path String) Option<Settings>
```

#### `Pi`

Returns pi.

```foundation
fn Pi() f64
```

#### `PickNote`

Opens a menu at a spot of a widget to pick a recent note, or a new one.
The handler gets the note id, or an empty id for a new note.

```foundation
fn PickNote(anchor Widget, x i32, y i32, $picked fn(String) void) void
```

#### `PickNoteUnder`

Opens the same menu under a widget, such as the button that asks for a
note. Closed runs once the menu is gone.

```foundation
fn PickNoteUnder(anchor Widget, $picked fn(String) void, $closed fn() void) void
```

#### `PickNoteValue`

Picks one value from two edits made from the same base: the one that
changed it, or the remote one when both did.

```foundation
fn PickNoteValue(base String, local String, remote String) String
```

#### `PinBrandThemes`

/ StyleManager.pin_brand_themes: first-party surfaces use the empty SingularityShell toolkit
/ theme, so the theme layer contributes nothing and the Singularity style sheets alone style
/ them; a later change of the name is put back.

```foundation
fn PinBrandThemes() void
```

#### `PlaceInParent`

Lays a transformed child out where its parent placed it, margins
included, as measured now.

```foundation
fn PlaceInParent(transform ChildTransform) void
```

#### `PlainMarkupText`

/ Returns the text of valid Pango markup without formatting.

```foundation
fn PlainMarkupText(markup String) Option<String>
```

#### `PlaySoundFile`

/ Plays a sound file, again and again when loop is set. When no media backend can open it, the player
/ of the sound server is used; failed gets the reason when that is missing too.

```foundation
fn PlaySoundFile(path String, loop bool, $failed fn(String) void) SoundPlayback
```

#### `PluginAppKey`

/ The key of a .plugin file that names the app shipping it.

```foundation
fn PluginAppKey() String
```

#### `PluginGettextDomain`

/ The translations a plugin uses, or an empty text for a plugin that names none.

```foundation
fn PluginGettextDomain(plugin AppPlugin) String
```

#### `PluginGettextDomainKey`

/ The key of a .plugin file that names the translations of its texts.

```foundation
fn PluginGettextDomainKey() String
```

#### `PluginHostKey`

/ The key of a .plugin file that names the apps hosting it.

```foundation
fn PluginHostKey() String
```

#### `PluginSettings`

/ The settings of the desktop that hold the choices about plugins.

```foundation
fn PluginSettings() Option<Settings>
```

#### `PopoverMotionOrigin`

Returns the point a popover grows from for the side it opens on: the
edge nearest its anchor.

```foundation
fn PopoverMotionOrigin(position PositionType) MotionOrigin
```

#### `PopupAppMenu`

Opens the menu bar of an application in a popover below an anchor,
styled like the App Menu bubble. The popover goes away when closed.

```foundation
fn PopupAppMenu(application Application, anchor Widget) bool
```

#### `PopupAppMenuAt`

Opens the menu bar of an application as a popover on a widget; tells
whether there was one.

```foundation
fn PopupAppMenuAt(application Application, anchor Widget) bool
```

#### `PortalCameraPresent`

/ Asks the desktop portal whether a camera is present.

```foundation
fn PortalCameraPresent($done fn(bool) void) void
```

#### `PortalCursorApart`

```foundation
fn PortalCursorApart() u32
```

#### `PortalCursorDrawn`

```foundation
fn PortalCursorDrawn() u32
```

#### `PortalCursorHidden`

```foundation
fn PortalCursorHidden() u32
```

#### `PortalScreens`

```foundation
fn PortalScreens() u32
```

#### `PortalWindows`

```foundation
fn PortalWindows() u32
```

#### `Power`

Raises a number to a power.

```foundation
fn Power(base f64, power f64) f64
```

#### `PowerSaverEnabled`

/ Reports the power saver state published by the desktop power profile monitor.

```foundation
fn PowerSaverEnabled() bool
```

#### `PreferencesGroupOf`

```foundation
fn PreferencesGroupOf(widget Widget) Option<PreferencesGroup>
```

#### `PreferencesRowOf`

Returns the preferences row behind any list row.

```foundation
fn PreferencesRowOf(row Widget) PreferencesRow
```

#### `PrepareBubble`

Gives a widget the look of a bubble in a bubble row.

```foundation
fn PrepareBubble(widget Widget) void
```

#### `PresenceColorsForId`

/ PresenceColors.for_id: the same id always gets the same color.

```foundation
fn PresenceColorsForId(id String) String
```

#### `PresenceColorsPalette`

/ PresenceColors.PALETTE: the colors that tell collaborators and remote pointers apart.

```foundation
fn PresenceColorsPalette() [8]String
```

#### `PresenceColorsRandom`

/ PresenceColors.random.

```foundation
fn PresenceColorsRandom() String
```

#### `PresenceColorsRgbaForId`

/ PresenceColors.rgba_for_id.

```foundation
fn PresenceColorsRgbaForId(id String) Rgba
```

#### `ProcessCommandName`

Returns the command name of a process, or "" when it is gone.

```foundation
fn ProcessCommandName(pid i32) String
```

#### `ProcessExecutableName`

Returns the file name of the program a process runs, or "" when it
cannot be read.

```foundation
fn ProcessExecutableName(pid i32) String
```

#### `ProcessId`

Returns the id of the running process.

```foundation
fn ProcessId() i32
```

#### `ProfileAllDays`

Returns the day mask of a condition that holds every day.

```foundation
fn ProfileAllDays() i32
```

#### `ProfileAreaAgent`

Returns the id of the agent area.

```foundation
fn ProfileAreaAgent() String
```

#### `ProfileAreaAppPrefix`

Returns the prefix of the areas apps register.

```foundation
fn ProfileAreaAppPrefix() String
```

#### `ProfileAreaAppearance`

Returns the id of the appearance area.

```foundation
fn ProfileAreaAppearance() String
```

#### `ProfileAreaApps`

Returns the id of the apps and windows area.

```foundation
fn ProfileAreaApps() String
```

#### `ProfileAreaAudio`

Returns the id of the sound area.

```foundation
fn ProfileAreaAudio() String
```

#### `ProfileAreaBluetooth`

Returns the id of the Bluetooth area.

```foundation
fn ProfileAreaBluetooth() String
```

#### `ProfileAreaDisplay`

Returns the id of the display area.

```foundation
fn ProfileAreaDisplay() String
```

#### `ProfileAreaDock`

Returns the id of the dock area.

```foundation
fn ProfileAreaDock() String
```

#### `ProfileAreaEnergy`

Returns the id of the energy area.

```foundation
fn ProfileAreaEnergy() String
```

#### `ProfileAreaInfoFromData`

Reads an area from JSON text.

```foundation
fn ProfileAreaInfoFromData(data String) Option<ProfileAreaInfo>
```

#### `ProfileAreaInfoFromJson`

Reads an area from a JSON object, or nothing without an id.

```foundation
fn ProfileAreaInfoFromJson(&object Object) Option<ProfileAreaInfo>
```

#### `ProfileAreaInfosFromData`

Reads a list of areas from a JSON array; unreadable items are skipped.

```foundation
fn ProfileAreaInfosFromData(data String) Vec<ProfileAreaInfo>
```

#### `ProfileAreaInterface`

Returns the D-Bus interface a settings area implements.

```foundation
fn ProfileAreaInterface() String
```

#### `ProfileAreaLabel`

Returns the label of a settings area.

```foundation
fn ProfileAreaLabel(id String) String
```

#### `ProfileAreaLauncher`

Returns the id of the launcher area.

```foundation
fn ProfileAreaLauncher() String
```

#### `ProfileAreaNoRead`

```foundation
fn ProfileAreaNoRead(key String) Option<String>
```

#### `ProfileAreaNoWrite`

```foundation
fn ProfileAreaNoWrite(key String, json String) void
```

#### `ProfileAreaNotifications`

Returns the ids of the setting areas a profile can change.

```foundation
fn ProfileAreaNotifications() String
```

#### `ProfileAreaOf`

Returns a handle to the area with the given id.

```foundation
fn ProfileAreaOf(id String) ProfileArea
```

#### `ProfileAreaPathPrefix`

Returns the object path settings areas are exported under.

```foundation
fn ProfileAreaPathPrefix() String
```

#### `ProfileAreaPathSegment`

Returns the object path segment of an area id: letters and digits kept,
everything else turned into underscores.

```foundation
fn ProfileAreaPathSegment(id String) String
```

#### `ProfileAreaPrinter`

Returns the id of the printing area.

```foundation
fn ProfileAreaPrinter() String
```

#### `ProfileAreaState`

Returns the id of the area that keeps state between activations.

```foundation
fn ProfileAreaState() String
```

#### `ProfileAreaSystem`

Returns the id of the system area.

```foundation
fn ProfileAreaSystem() String
```

#### `ProfileAreaVpn`

Returns the id of the VPN area.

```foundation
fn ProfileAreaVpn() String
```

#### `ProfileAreaWidgets`

Returns the id of the widgets area.

```foundation
fn ProfileAreaWidgets() String
```

#### `ProfileBoolValue`

Writes a boolean as a JSON value.

```foundation
fn ProfileBoolValue(value bool) String
```

#### `ProfileConditionFromJson`

Reads a condition from a JSON object, or nothing when its type is
missing or unknown.

```foundation
fn ProfileConditionFromJson(&object Object) Option<ProfileCondition>
```

#### `ProfileConditionKindKnown`

Tells whether an id names a condition kind.

```foundation
fn ProfileConditionKindKnown(id String) bool
```

#### `ProfileConditionKindLabel`

Returns the label of a condition kind.

```foundation
fn ProfileConditionKindLabel(kind String) String
```

#### `ProfileConditionKinds`

Returns the ids of the condition kinds, in the order the editor lists
them.

```foundation
fn ProfileConditionKinds() List
```

#### `ProfileDaysText`

Describes a day mask, such as "on weekdays".

```foundation
fn ProfileDaysText(days i32) String
```

#### `ProfileDescribeCondition`

Describes a condition in a sentence.

```foundation
fn ProfileDescribeCondition(condition ProfileCondition) String
```

#### `ProfileDescribeRule`

Describes a rule as its conditions joined by "and".

```foundation
fn ProfileDescribeRule(rule ProfileRule) String
```

#### `ProfileDisplayName`

Returns the name to show for a profile, translated for built-in ones.

```foundation
fn ProfileDisplayName(profile Profile) String
```

#### `ProfileDoubleValue`

Writes a number as a JSON value.

```foundation
fn ProfileDoubleValue(value f64) String
```

#### `ProfileFormatMinute`

Writes a minute of the day as HH:MM.

```foundation
fn ProfileFormatMinute(minute i32) String
```

#### `ProfileFormatVersion`

Returns the version of the profile file format.

```foundation
fn ProfileFormatVersion() i64
```

#### `ProfileFromData`

Reads a profile from JSON text.

```foundation
fn ProfileFromData(data String) Option<Profile>
```

#### `ProfileFromJson`

Reads a profile from a JSON object, or nothing without an id.

```foundation
fn ProfileFromJson(&object Object) Option<Profile>
```

#### `ProfileIntValue`

Writes an integer as a JSON value.

```foundation
fn ProfileIntValue(value i64) String
```

#### `ProfileListContains`

Tells whether a list holds an item containing the needle, ignoring case;
an empty needle matches any non-empty list.

```foundation
fn ProfileListContains(list List, needle String) bool
```

#### `ProfileNormalizeValue`

Returns a JSON value as compact text; text that is not JSON becomes a
JSON string.

```foundation
fn ProfileNormalizeValue(json String) String
```

#### `ProfileNotificationsRules`

Returns the notification rules value of a built-in profile.

```foundation
fn ProfileNotificationsRules(timeSensitive bool, repeatedCalls bool, badges bool, muteSounds bool) String
```

#### `ProfileOptionFromJson`

Reads an option from a JSON object, or nothing without a key.

```foundation
fn ProfileOptionFromJson(&object Object) Option<ProfileOption>
```

#### `ProfileOptionKind`

Returns the id of an option kind, falling back to structured.

```foundation
fn ProfileOptionKind(id String) String
```

#### `ProfileParseMinute`

Reads HH:MM as a minute of the day, or the fallback when it is not a
valid time.

```foundation
fn ProfileParseMinute(value String, fallback i32) i32
```

#### `ProfileRuleFromJson`

Reads a rule from a JSON object; unreadable conditions are skipped.

```foundation
fn ProfileRuleFromJson(&object Object) ProfileRule
```

#### `ProfileSameValue`

Tells whether two JSON values are equal; nothing equals only nothing.

```foundation
fn ProfileSameValue(first Option<String>, second Option<String>) bool
```

#### `ProfileSetDefaults`

Returns the built-in profiles: Work, Evening, Game, Presentation and
Sleep.

```foundation
fn ProfileSetDefaults() ProfileSet
```

#### `ProfileSetFromData`

Reads a profile set, or nothing when the text is not a profile file of
a version this code reads. Profiles with a repeated id are skipped.

```foundation
fn ProfileSetFromData(data String) Option<ProfileSet>
```

#### `ProfileStringValue`

Writes a string as a JSON value.

```foundation
fn ProfileStringValue(value String) String
```

#### `ProfilesClientDefault`

/ Returns the process-wide profiles client, connected on first use.

```foundation
fn ProfilesClientDefault() ProfilesClient
```

#### `ProfilesServiceInterface`

Returns the D-Bus interface of the profiles service.

```foundation
fn ProfilesServiceInterface() String
```

#### `ProfilesServiceName`

Returns the bus name of the profiles service.

```foundation
fn ProfilesServiceName() String
```

#### `ProfilesServicePath`

Returns the object path of the profiles service.

```foundation
fn ProfilesServicePath() String
```

#### `PushAlphaMask`

/ Starts an alpha mask. The first Pop ends the mask and the second ends the source.

```foundation
fn PushAlphaMask(snapshot Snapshot) void
```

#### `PushBorderClip`

```foundation
fn PushBorderClip(snapshot Snapshot, box BorderBox) void
```

#### `PushCornerClip`

Clips a snapshot with separate horizontal and vertical radii
for each corner, clockwise from the top left.

```foundation
fn PushCornerClip(snapshot Snapshot, bounds [12]f32) void
```

#### `PushSpark`

Adds a point in the range 0 to 1 and redraws the line.

```foundation
fn PushSpark(line SparkLine, value f64) void
```

#### `QuickNoteId`

The id of the note shown by the quick notes widget.

```foundation
fn QuickNoteId() String
```

#### `QuickSettingTileFrom`

/ Reopens a tile through its typed button.

```foundation
fn QuickSettingTileFrom(widget Widget) Option<QuickSettingTile>
```

#### `QuitApplication`

/ Ends the application run by RunApp once the current message is handled.

```foundation
fn QuitApplication() void
```

#### `RadialGradient`

/ Paints a circular gradient from the centre to the outer radius.

```foundation
fn RadialGradient(snapshot Snapshot, x f64, y f64, radius f64, stops Vec<ColorStop>) void
```

#### `ReadAloudButtonFrom`

/ Reopens a read-aloud control through its typed button.

```foundation
fn ReadAloudButtonFrom(widget Widget) Option<ReadAloudButton>
```

#### `ReadAppPlugin`

/ Reads a .plugin file.

```foundation
fn ReadAppPlugin(path String) Option<AppPlugin>
```

#### `ReadBackgroundEffect`

Reads the background effect from settings, Disabled when they lack the
key or ask for the plain look.

```foundation
fn ReadBackgroundEffect(settings Option<Settings>) BackgroundEffectMode
```

#### `ReadBackgroundStrength`

Reads the blur strength from 0 to 100 from settings, or from the
desktop settings when none are given, 60 when the key is missing.

```foundation
fn ReadBackgroundStrength(settings Option<Settings>) i32
```

#### `ReadCommandBlock`

```foundation
fn ReadCommandBlock(process CommandProcess, length u64, stop Cancellation, $done fn(Option<own Bytes>) void) void
```

#### `ReadFileStamp`

/ Reads size and modification time from one filesystem snapshot.

```foundation
fn ReadFileStamp(path String) Result<FileStamp, String>
```

#### `ReadOrganization`

Reads enrollment only when the agent is present or activatable.

```foundation
fn ReadOrganization(bus Bus, $done fn(OrganizationDevice) void) void
```

#### `ReadScreenReaderConfig`

/ Reads one configuration file; None when it cannot be read.

```foundation
fn ReadScreenReaderConfig(path String) Option<ScreenReaderConfig>
```

#### `ReadSourceSnippets`

/ Reads the snippets of a snippet file.

```foundation
fn ReadSourceSnippets(source String) Vec<SourceSnippet>
```

#### `ReadTextFile`

/ Reads a whole text file.

```foundation
fn ReadTextFile(path String) String
```

#### `ReadableAccent`

Returns the accent, lightened on dark surfaces or darkened on light
ones until it reaches a contrast of 3 with the window background.

```foundation
fn ReadableAccent(hex String, dark bool) String
```

#### `RecentDocumentsFor`

Lists the recent documents an app opened, newest first and at most
limit of them. The app is named by its program and its desktop id
without ".desktop"; local files that no longer exist are left out.

```foundation
fn RecentDocumentsFor(executable String, appId String, limit i32) Vec<RecentDocument>
```

#### `RecentNotes`

Lists the notes changed last, as known since the last look.

```foundation
fn RecentNotes() Vec<NoteRef>
```

#### `RecordStartupProfile`

Folds the times of a finished start-up into a profile and writes it
on a worker thread.

```foundation
fn RecordStartupProfile<A>(&profile StartupProfile, &runner StartupRunner<A>) void
```

#### `RecurrenceFrequencyFromRrule`

/ RecurrenceFrequency.from_rrule.

```foundation
fn RecurrenceFrequencyFromRrule(value String) RecurrenceFrequency
```

#### `RecurrenceFrequencyToRrule`

/ RecurrenceFrequency.to_rrule.

```foundation
fn RecurrenceFrequencyToRrule(value RecurrenceFrequency) String
```

#### `RecurrenceOccurrenceKey`

/ RecurrenceRule.occurrence_key.

```foundation
fn RecurrenceOccurrenceKey(value DateTime) String
```

#### `RecurrenceOrdinal`

/ RecurrenceRule.ordinal.

```foundation
fn RecurrenceOrdinal(position i32) String
```

#### `RecurrenceRuleParse`

/ RecurrenceRule.parse.

```foundation
fn RecurrenceRuleParse(source Option<String>) Option<RecurrenceRule>
```

#### `RecurrenceWeekdayName`

/ RecurrenceRule.weekday_name.

```foundation
fn RecurrenceWeekdayName(weekday i32, abbreviated bool) String
```

#### `RedirectProcessLog`

Sends both output streams to a newly truncated session log.

```foundation
fn RedirectProcessLog(path String) bool
```

#### `RefreshRecentNotes`

Asks for the notes changed last, for the next look.

```foundation
fn RefreshRecentNotes() void
```

#### `RegisterHubCardProvider`

/ Registers a renderer for Hub items in the current application.

```foundation
fn RegisterHubCardProvider($handles fn($Variant) bool, $build fn($Variant, HubCardActions) WidgetRef) void
```

#### `RegisterOverviewWidgetModuleLoader`

/ Registers the loader that resolves a module path and symbol to a provider.
/
/ OverviewWidgetRegistry.load_manifest calls it in place of GLib.Module.open,
/ Module.symbol and the C factory; the loader keeps the module alive for the
/ life of the registry. It returns an error message such as dlopen failed,
/ symbol not found or factory did not return an OverviewWidgetProvider.

```foundation
fn RegisterOverviewWidgetModuleLoader($loader fn(String, String) Result<OverviewWidgetProvider, String>) void
```

#### `RegisterProfileArea`

Exports an app's settings area and registers it with the profiles
service, so profiles can change it. The area stays exported while the
returned value is kept, even when the service does not take it; the
handler learns whether it did.

```foundation
fn RegisterProfileArea(area ProfileArea, $read fn(String) Option<String>, $write fn(String, String) void, $done fn(bool) void) Option<own Export>
```

#### `RegisterToolbar`

Records that an app has a toolbar whose style can be chosen.

```foundation
fn RegisterToolbar(appId String) void
```

#### `RegisterWatchFace`

/ Registers a Foundation provider and its rendering functions for this UI loop.

```foundation
fn RegisterWatchFace($face WatchFaceProvider, $refresh fn(WatchFaceFrame) WatchFaceRefresh, $draw fn(Canvas, WatchFaceFrame) void) bool
```

#### `RelativeLuminance`

Returns the WCAG relative luminance of a colour, from 0 to 1.

```foundation
fn RelativeLuminance(color Color) f64
```

#### `RemoteActionGroup`

```foundation
fn RemoteActionGroup(bus Bus, name String, path String) Option<ActionGroup>
```

#### `RemoteErrorName`

/ g_dbus_error_get_remote_error: the D-Bus error name a remote failure message carries, None for a local failure.

```foundation
fn RemoteErrorName(message String) Option<String>
```

#### `RemoteMenu`

```foundation
fn RemoteMenu(bus Bus, name String, path String) Option<MenuModel>
```

#### `RemoveFile`

Removes a file; tells whether it went away.

```foundation
fn RemoveFile(path String) bool
```

#### `RemoveGlass`

Removes the glass behind a widget.

```foundation
fn RemoveGlass(widget Widget) void
```

#### `RemoveSourceCompletion`

/ Takes a source of proposals away.

```foundation
fn RemoveSourceCompletion(source SourceView, id String) void
```

#### `RemoveSourceHover`

/ Takes a hover source away.

```foundation
fn RemoveSourceHover(source SourceView, id String) void
```

#### `RemoveSourceMarks`

/ Removes the marks of a category between two places, both included.

```foundation
fn RemoveSourceMarks(buffer TextBuffer, start TextIter, end TextIter, category String) void
```

#### `RenderFontSample`

/ Draws "Aa" on a light card, written in a family or in a font file, as PNG data.

```foundation
fn RenderFontSample(family String, file String, width i32, height i32) Option<own Bytes>
```

#### `RenderWindow`

/ Renders a mapped window into a texture.

```foundation
fn RenderWindow(window Window) Option<Texture>
```

#### `ReplyIntent`

Answers an intent with a JSON result.

```foundation
fn ReplyIntent(call AgentCall, result String) void
```

#### `ReplySearchCopy`

Answers ActivateResult or ActivateAction by asking the shell to copy
text. A sensitive text is tagged so clipboard managers skip it;
clearAfter is the number of seconds before the shell clears it, or 0
to keep it.

```foundation
fn ReplySearchCopy(call SearchCall, copied String, sensitive bool, clearAfter u32) void
```

#### `ReplySearchDone`

Answers ActivateResult or ActivateAction when the app handled it, and
LaunchSearch.

```foundation
fn ReplySearchDone(call SearchCall) void
```

#### `ReplySearchMetas`

Answers GetResultMetas.

```foundation
fn ReplySearchMetas(call SearchCall, &metas SearchMetas) void
```

#### `ReplySearchResults`

Answers GetInitialResultSet or GetSubsearchResultSet.

```foundation
fn ReplySearchResults(call SearchCall, ids List) void
```

#### `ReserveStartEdge`

/ Reserves the start edge for the window's sidebar gesture.

```foundation
fn ReserveStartEdge(widget Widget, reserved bool) bool
```

#### `ResetSandboxPermission`

Restores a declared permission or revokes a file picker grant.

```foundation
fn ResetSandboxPermission(app SandboxApp, permission SandboxPermission) bool
```

#### `ResetSandboxPermissions`

Restores app defaults without revoking file picker grants.

```foundation
fn ResetSandboxPermissions(app SandboxApp) bool
```

#### `ResetSettings`

Resets every key of a schema to its default.

```foundation
fn ResetSettings(settings Settings, schema String) void
```

#### `ResolveAppLink`

Returns the application to open a URI with, the URI dropped when it
takes none, or its Store page when it is not installed. An empty URI
just starts the application.

```foundation
fn ResolveAppLink(appId String, uri String) Option<AppLink>
```

#### `ResolveIconThemeFor`

```foundation
fn ResolveIconThemeFor(theme String, accent String) String
```

#### `RestEpsilon`

Returns the distance below which a spring counts as settled.

```foundation
fn RestEpsilon() f64
```

#### `Reveal`

Fades a widget in; a motion bin around it also slides or grows it with
the preset.

```foundation
fn Reveal(widget Widget, preset Preset, delay u32) AnimationGroup
```

#### `RevealSkeleton`

Fades a placeholder out and the real content in.

```foundation
fn RevealSkeleton(placeholder Widget, content Widget) AnimationGroup
```

#### `RgbToHsv`

Converts red, green and blue from 0 to 1 into hue, saturation and value.

```foundation
fn RgbToHsv(red f64, green f64, blue f64) Hsv
```

#### `Rgba`

Creates a colour from its components, each from 0 to 1.

```foundation
fn Rgba(red f64, green f64, blue f64, alpha f64) Color
```

#### `RoundToInt`

Rounds a number to the nearest integer, clamped to the i32 range.

```foundation
fn RoundToInt(value f64) i32
```

#### `RoundToUnsigned`

Rounds a number to the nearest unsigned integer, clamped at zero.

```foundation
fn RoundToUnsigned(value f64) u32
```

#### `RoundedRectangle`

Adds a rectangle with rounded corners to the path, the radius kept
within half the shorter side.

```foundation
fn RoundedRectangle(canvas Canvas, x f64, y f64, width f64, height f64, radius f64) void
```

#### `RowHasAction`

Tells whether something happens when an action row is activated.

```foundation
fn RowHasAction(widget Widget) bool
```

#### `RowKind`

Returns the kind of a preferences row: switch, expander, spin, entry,
or empty for a plain row.

```foundation
fn RowKind(widget Widget) String
```

#### `RowSwipeOf`

/ Returns the swipe actions of a row and wraps its content on first use.

```foundation
fn RowSwipeOf(row Widget) RowSwipe
```

#### `RowSwitch`

Returns the switch of a row made by NewSwitchRow, or nothing.

```foundation
fn RowSwitch(widget Widget) Option<Switch>
```

#### `RunApp`

/ Runs an application to its end: one instance owns the name, serves the desktop and leaves when its last window
/ closes. The program ends there with the status: nothing after this call runs.

```foundation
fn RunApp<A AppState<A>>(identifier String, program String, name String, single bool, args [String], $make fn(AppHost) A) i32
```

#### `RunApplication`

/ Runs the primary instance, forwards invocations to a running instance and ends the program with the status, as
/ returning it from main does in C: nothing after this call runs.

```foundation
fn RunApplication($application Application, arguments List, $serve fn(Application) i32) i32
```

#### `RunCancellable`

Keeps a worker cancellation request alive through the blocking call.

```foundation
fn RunCancellable<T>(stop Cancellation, $work transferable fn(Cancellation) T, $done fn(T) void) bool
```

#### `RunCommand`

/ Runs a program to completion and collects its output on the calling thread.

```foundation
fn RunCommand(argv List, flags u32) Result<CommandResult, String>
```

#### `RunCommandCancellable`

/ Runs a command without pipes and terminates the child on cancellation.

```foundation
fn RunCommandCancellable(argv List, flags u32, stop Cancellation) bool
```

#### `RunCommandWithInput`

/ Feeds input to a command. An empty environment inherits the caller's environment.

```foundation
fn RunCommandWithInput(argv List, input String, environment List) Result<CommandResult, String>
```

#### `RunDaemon`

/ Runs a program without windows on the session bus: register exports its objects before the name is taken, activate
/ answers each activation. The options are those of an application service: --gapplication-service and
/ --gapplication-replace. A second copy activates the first and ends. The program ends when it is idle, with the
/ status, as returning it from main does in C: nothing after this call runs.

```foundation
fn RunDaemon(options DaemonOptions, arguments List, register fn(Bus) void, $activate fn() void) i32
```

#### `RunForResult`

Runs work on a worker thread, then gives what it returns to done, which owns it, on the
thread of the interface. Returns false when the job could not be queued.

```foundation
fn RunForResult<T>($work transferable fn() T, $done fn($T) void) bool
```

#### `RunGitIn`

/ Runs a git command in a folder and answers on the calling UI loop.

```foundation
fn RunGitIn(directory String, argv [String], $done fn(GitResult) void) void
```

#### `RunInThread`

/ Runs work on a worker thread and delivers done on the calling UI loop.

```foundation
fn RunInThread($work fn() void, $done fn() void) bool
```

#### `RunInTurn`

/ Does a piece of interface work after the window has been drawn, such as a preview that
/ takes time to render. The pieces run in the order they were given, one at a time, and
/ clicks and redraws go before each of them.

```foundation
fn RunInTurn($work fn() void) void
```

#### `RunSnapshotCrossfade`

/ Captures visible windows, runs a change and crossfades into the new state.

```foundation
fn RunSnapshotCrossfade($change fn() void, milliseconds u32) void
```

#### `RunWithResult`

Runs work on a worker thread, then hands what it returns to done on the
thread of the default main context. Work must not touch widgets. Returns
false when the job could not be queued.

```foundation
fn RunWithResult<T>($work transferable fn() T, $done fn(T) void) bool
```

#### `RunningSandboxApps`

Returns the unique origins of running containers.

```foundation
fn RunningSandboxApps() List
```

#### `RuntimeDataDirs`

/ Runtime.data_dirs: the directories that may hold subdir under a data directory, most specific first.

```foundation
fn RuntimeDataDirs(subdir String) List
```

#### `RuntimeFindDataFiles`

/ Runtime.find_data_files: the files ending in suffix under RuntimeDataDirs(subdir); a name found twice keeps its most specific copy.

```foundation
fn RuntimeFindDataFiles(subdir String, suffix String) List
```

#### `SafeSetString`

Writes a string key, or warns and does nothing when the schema has no
such key.

```foundation
fn SafeSetString(settings Settings, key String, value String) bool
```

#### `SafeSetStrings`

Writes a string list key, or warns and does nothing when the schema has
no such key.

```foundation
fn SafeSetStrings(settings Settings, key String, values List) bool
```

#### `SafeSetValue`

Writes a key of any type, or warns and does nothing when the schema has
no such key.

```foundation
fn SafeSetValue(settings Settings, key String, value Variant) bool
```

#### `SafeSettings`

Opens a settings schema when it is installed.

```foundation
fn SafeSettings(schema String) Option<Settings>
```

#### `SandboxAppForDesktop`

Resolves portal and desktop aliases, including exported cpak launchers.

```foundation
fn SandboxAppForDesktop(desktopId String) Option<SandboxApp>
```

#### `SandboxAppIdForPid`

Resolves a process to its Flatpak scope or the nearest cpak container.

```foundation
fn SandboxAppIdForPid(pid i32) String
```

#### `SandboxApps`

Returns installed apps in configured backend order.

```foundation
fn SandboxApps() Vec<SandboxApp>
```

#### `SandboxDomains`

Returns the domain allow list for a cpak application.

```foundation
fn SandboxDomains(app SandboxApp) List
```

#### `SandboxFilesystemLabel`

Describes a filesystem token, including read-only and create modes.

```foundation
fn SandboxFilesystemLabel(token String) String
```

#### `SandboxGrantList`

Returns the file picker grants for an app as a cacheable snapshot.

```foundation
fn SandboxGrantList(app SandboxApp) String
```

#### `SandboxGroupTitle`

Returns the heading of a sandbox section.

```foundation
fn SandboxGroupTitle(group String) String
```

#### `SandboxGroups`

Returns the sandbox sections in display order.

```foundation
fn SandboxGroups() List
```

#### `SandboxNetworkDomains`

```foundation
fn SandboxNetworkDomains(app SandboxApp) List
```

#### `SandboxPermissions`

Reads the permissions currently effective for the app.

```foundation
fn SandboxPermissions(app SandboxApp) Vec<SandboxPermission>
```

#### `SandboxPermissionsWithGrants`

Reads permissions using a previously fetched list of file picker grants.

```foundation
fn SandboxPermissionsWithGrants(app SandboxApp, grants String) Vec<SandboxPermission>
```

#### `SandboxSetNetworkDomains`

```foundation
fn SandboxSetNetworkDomains(app SandboxApp, domains List) bool
```

#### `SaveClipboardImage`

/ Saves a clipboard image as PNG and posts the tag and resulting path.

```foundation
fn SaveClipboardImage(widget Widget, folder String, tag String, emitter Emitter, code u64) void
```

#### `ScaledImageFromPixels`

/ Makes an image from rows of straight red, green, blue and alpha bytes.

```foundation
fn ScaledImageFromPixels(width i32, height i32, $pixels own Bytes, stride u64) ScaledImage
```

#### `ScaledImageTexture`

Turns decoded pixels into a texture of the calling thread.

```foundation
fn ScaledImageTexture(image ScaledImage) Result<Texture, ImageLoadError>
```

#### `SchemaKeys`

Returns every key of an installed schema.

```foundation
fn SchemaKeys(schema String) List
```

#### `ScreenFlashRun`

/ ScreenFlash.flash: shows the veil briefly and closes it.

```foundation
fn ScreenFlashRun() void
```

#### `SearchActionCopyText`

/ SearchAction.copy_text: an action that puts the text on the clipboard.

```foundation
fn SearchActionCopyText(value String, label Option<String>) SearchAction
```

#### `SearchBubbleOf`

/ Wraps a search bubble found by walking the widget tree.

```foundation
fn SearchBubbleOf(widget Widget) SearchBubble
```

#### `SearchCallOf`

Reads a desktop search call that came with a message.

```foundation
fn SearchCallOf($item EventItem) SearchCall
```

#### `SearchProviderRegistryDefault`

/ SearchProviderRegistry.get_default.

```foundation
fn SearchProviderRegistryDefault() SearchProviderRegistry
```

#### `SearchResultPreviewForColor`

/ SearchResultPreview.for_color: None when spec is not a colour Gdk.RGBA.parse understands.

```foundation
fn SearchResultPreviewForColor(spec String) Option<SearchResultPreview>
```

#### `SearchResultPreviewForIcon`

/ SearchResultPreview.for_icon.

```foundation
fn SearchResultPreviewForIcon(icon Icon) SearchResultPreview
```

#### `SearchResultPreviewForPaintable`

/ SearchResultPreview.for_paintable.

```foundation
fn SearchResultPreviewForPaintable(paintable Paintable) SearchResultPreview
```

#### `SearchResultPreviewForText`

/ SearchResultPreview.for_text.

```foundation
fn SearchResultPreviewForText(value String) SearchResultPreview
```

#### `SearchResultPreviewLargeSize`

/ SearchResultPreview.LARGE_SIZE.

```foundation
fn SearchResultPreviewLargeSize() i32
```

#### `SectionedListFrom`

/ Reopens a sectioned list through its typed root.

```foundation
fn SectionedListFrom(widget Widget) Option<SectionedList>
```

#### `SelectRowLabel`

Selects an option by its visible label and notifies the row's handlers.

```foundation
fn SelectRowLabel(row SelectionRow, label String) bool
```

#### `SelectionLabels`

Returns all labels in selection order, including hidden search results.

```foundation
fn SelectionLabels(row SelectionRow) List
```

#### `SelectionRowFrom`

Returns the selection row whose list row is a widget.

```foundation
fn SelectionRowFrom(row Widget) SelectionRow
```

#### `SelectionRowOf`

Returns the selection row a widget is, or nothing.

```foundation
fn SelectionRowOf(widget Widget) Option<SelectionRow>
```

#### `SendAppNotification`

/ Shows a notification of the running application, in place of the one sent before with the same id. False without an application.

```foundation
fn SendAppNotification(id String, notification AppNotification) bool
```

#### `SendHttp`

/ Sends a call and hands the answer, or the failure as text, to done on the interface thread.

```foundation
fn SendHttp($call HttpCall, $done fn(Result<HttpAnswer, String>) void) void
```

#### `SendHttpBytes`

/ Sends a call with body in place of its Body, as uploads of files need.

```foundation
fn SendHttpBytes($call HttpCall, $body own Bytes, $done fn(Result<HttpAnswer, String>) void) void
```

#### `SendMessage`

/ Sends a text to a conversation; done gets an empty text, or why it was not sent.

```foundation
fn SendMessage(channel String, conversation String, content String, $done fn(String) void) void
```

#### `ServeApp`

/ Does what RunApp does and returns the status, for a program that goes on after its application.

```foundation
fn ServeApp<A AppState<A>>(identifier String, program String, name String, single bool, args [String], $make fn(AppHost) A) i32
```

#### `ServeApplication`

/ Does what RunApplication does and returns the status, for a program that goes on after its application.

```foundation
fn ServeApplication($application Application, arguments List, $serve fn(Application) i32) i32
```

#### `ServeDaemon`

/ Does what RunDaemon does and returns the status, for a program that goes on after its service.

```foundation
fn ServeDaemon(options DaemonOptions, arguments List, register fn(Bus) void, $activate fn() void) i32
```

#### `ServeDockReplies`

/ Serves the entries answered at the moment of the click for an application id; only the process that owns the dock
/ can trigger them. Call it before the application runs so a dock action that starts it over D-Bus finds it.

```foundation
fn ServeDockReplies(bus Bus, identifier String, $handler fn(DockPick) void) Result<void, String>
```

#### `ServicePlan`

/ The plan of a start-up that shows nothing, for an application started to answer a service call.

```foundation
fn ServicePlan<A>(version String) StartupPlan<A>
```

#### `SessionBus`

```foundation
fn SessionBus() Option<Bus>
```

#### `SessionBusResult`

/ g_bus_get_sync (G_BUS_TYPE_SESSION): the shared session bus, or the message of the GError GLib sets.

```foundation
fn SessionBusResult() Result<Bus, String>
```

#### `SetAccessibleLabel`

/ Gives a widget an accessible label for screen readers.

```foundation
fn SetAccessibleLabel(widget Widget, label String) void
```

#### `SetClampMaximum`

Sets the widest a clamp lets its child grow.

```foundation
fn SetClampMaximum(clamp Widget, maximum i32) void
```

#### `SetDefaultAppForType`

/ Sets the default application and returns an error message on failure.

```foundation
fn SetDefaultAppForType(id String, mime String) String
```

#### `SetDragIconFitted`

/ Sets a centred drag icon and scales it down to the requested maximum size.

```foundation
fn SetDragIconFitted(source DragSource, widget Widget, paintable Paintable, maxSide f64) void
```

#### `SetDragIconSnapshot`

/ Sets a centred still image of the widget as the drag icon.

```foundation
fn SetDragIconSnapshot(source DragSource, widget Widget) bool
```

#### `SetEnvironment`

Sets one NAME=value entry in an environment list, replacing an old one.

```foundation
fn SetEnvironment(entries List, name String, value String) List
```

#### `SetFocusRingTarget`

/ Draws the focus ring of a widget around another widget.

```foundation
fn SetFocusRingTarget(focus Widget, target Widget) void
```

#### `SetListKey`

Tags a row so a rebuild recognizes it across new widgets.

```foundation
fn SetListKey(row Widget, key String) void
```

#### `SetMediaPlayerCardAlwaysVisible`

Keeps a media player card shown while nothing plays, or lets it hide.

```foundation
fn SetMediaPlayerCardAlwaysVisible(card Widget, always bool) void
```

#### `SetMediaStreamControl`

```foundation
fn SetMediaStreamControl($find fn(i32, List) MediaStreams, $mute fn(i32, List, bool) void) void
```

#### `SetMigrationStateful`

/ Saves and restores a widget's own state when it moves between windows.

```foundation
fn SetMigrationStateful(widget Widget, $save fn() Option<Variant>, $restore fn($Variant) void) void
```

#### `SetMotionDurationScale`

/ Changes the factor applied to every duration.

```foundation
fn SetMotionDurationScale(scale f64) void
```

#### `SetMotionPaused`

Pauses or resumes every animation.

```foundation
fn SetMotionPaused(paused bool) void
```

#### `SetMotionReduced`

/ Changes the desktop reduced-motion preference.

```foundation
fn SetMotionReduced(reduce bool) void
```

#### `SetSandboxDomains`

Replaces the cpak network allow list. An empty list allows all domains.

```foundation
fn SetSandboxDomains(app SandboxApp, domains List) bool
```

#### `SetSandboxPermission`

Allows or blocks one editable permission.

```foundation
fn SetSandboxPermission(app SandboxApp, permission SandboxPermission, enabled bool) bool
```

#### `SetScaleFactorOf`

Changes the scale factor of the bin a widget pointer refers to.

```foundation
fn SetScaleFactorOf(owner Widget, factor f64) void
```

#### `SetScaleFormat`

/ Shows the value of a scale as the format function writes it.

```foundation
fn SetScaleFormat(scale IsScale, $format fn(f64) String) void
```

#### `SetServiceIdle`

/ Changes how long a process started for a service call waits without a window or a hold before it ends. Call it
/ before the application runs; without it the wait is 10000 milliseconds, and zero keeps the process until it quits.

```foundation
fn SetServiceIdle(milliseconds u32) void
```

#### `SetSettingsStrings`

Writes a list of strings.

```foundation
fn SetSettingsStrings(settings Settings, key String, values List) void
```

#### `SetSettingsValue`

/ Writes a value when it matches the type of the settings key.

```foundation
fn SetSettingsValue(settings Settings, key String, value Variant) bool
```

#### `SetSettingsVariant`

Stores a value of any type in a settings key; false when the key does
not take it.

```foundation
fn SetSettingsVariant(settings Settings, key String, value Variant) bool
```

#### `SetSourceBufferHighlighted`

/ Turns the colours of the language of a text on or off.

```foundation
fn SetSourceBufferHighlighted(buffer TextBuffer, highlighted bool) void
```

#### `SetSourceBufferLanguage`

/ Highlights a buffer using the language named by id.

```foundation
fn SetSourceBufferLanguage(buffer TextBuffer, id String) void
```

#### `SetSourceBufferLanguageForFile`

```foundation
fn SetSourceBufferLanguageForFile(buffer TextBuffer, fileName String) String
```

#### `SetSourceBufferStyleScheme`

```foundation
fn SetSourceBufferStyleScheme(buffer TextBuffer, id String) void
```

#### `SetSourceBufferStyleSchemeXml`

```foundation
fn SetSourceBufferStyleSchemeXml(buffer TextBuffer, source String) void
```

#### `SetSourceLanguageFolders`

/ Sets the folders searched for language definitions, the first one wins; an empty list means the standard ones.

```foundation
fn SetSourceLanguageFolders(folders List) void
```

#### `SetSourceLineMarks`

/ Shows or hides the column with the line marks of a source view.

```foundation
fn SetSourceLineMarks(source SourceView, visible bool) void
```

#### `SetSourceMarkIcon`

/ Gives the marks of a category their icon, their place among the others and the text of their tooltip.

```foundation
fn SetSourceMarkIcon(source SourceView, category String, icon String, priority i32, $tooltip Option<fn(i32) String>) void
```

#### `SetSourceMatchingBrackets`

/ Turns the highlight of the bracket that matches the one at the cursor on or off.

```foundation
fn SetSourceMatchingBrackets(source SourceView, active bool) void
```

#### `SetSourceRightMargin`

/ Sets the column of the right margin.

```foundation
fn SetSourceRightMargin(source SourceView, column i32) void
```

#### `SetSourceRightMarginVisible`

/ Shows the line at the right margin, or hides it.

```foundation
fn SetSourceRightMarginVisible(source SourceView, visible bool) void
```

#### `SetSourceSnippetFolders`

/ Sets the folders with the snippet files, which end in .snippets.

```foundation
fn SetSourceSnippetFolders(folders List) void
```

#### `SetSourceSpacesVisible`

/ Draws a dot on every space and an arrow on every tab, or stops.

```foundation
fn SetSourceSpacesVisible(source SourceView, visible bool) void
```

#### `SetSparkColor`

/ Draws the line in a colour; an empty text follows the system accent.

```foundation
fn SetSparkColor(line SparkLine, color String) void
```

#### `SetSpellLanguage`

/ Sets a field's spell checking language. An empty language uses the desktop languages.

```foundation
fn SetSpellLanguage(widget Widget, language String) void
```

#### `SetSystemThemeName`

Writes gtk-theme-name for a GTK version directory in settings.ini.

```foundation
fn SetSystemThemeName(version String, theme String) void
```

#### `SetThemeOverride`

/ Forces a colour mode when the desktop schema is missing.

```foundation
fn SetThemeOverride(mode ColorMode) void
```

#### `SetWatchFaceInputs`

/ Updates the battery, notification count and wallpaper shown by a watch face.

```foundation
fn SetWatchFaceInputs(widget Widget, battery f64, charging bool, notifications u32, wallpaper Option<Texture>) void
```

#### `SetWatchFaceValue`

Stores one customization and notifies the provider's views.

```foundation
fn SetWatchFaceValue(face WatchFaceProvider, key String, value String) void
```

#### `SetWidgetCss`

Gives a widget a CSS class and rules of its own, such as a colour read
at run time, at application priority.

```foundation
fn SetWidgetCss(widget Widget, className String, css String) void
```

#### `SetWidgetData`

/ g_object_set_data for a text value on a widget; dropped with the widget.

```foundation
fn SetWidgetData(widget Widget, name String, value String) void
```

#### `SetWindowBandColor`

/ Sets the color painted behind the band under the window's bubbles.

```foundation
fn SetWindowBandColor(window Widget, spec String) void
```

#### `SetWindowBorderWidget`

Hands the frame of a window to the toolkit, so the compositor sees its
rounded card as the window.

```foundation
fn SetWindowBorderWidget(window IsWindow, frame Widget) bool
```

#### `SettingToggleAction`

/ Settings.create_action for an on or off key: the action shows the key and activating it flips it.

```foundation
fn SettingToggleAction(settings Settings, key String) SimpleAction
```

#### `SettingsAcceptsString`

/ Reports whether the installed schema accepts a string for the given key.

```foundation
fn SettingsAcceptsString(settings Settings, key String, value String) bool
```

#### `SettingsStrings`

Reads a list of strings.

```foundation
fn SettingsStrings(settings Settings, key String) List
```

#### `SettingsValue`

Reads a key as a variant; nothing when the key does not exist.

```foundation
fn SettingsValue(settings Settings, key String) Option<Variant>
```

#### `ShareTargetsActivateAppAction`

/ ShareTargets.activate_app_action.

```foundation
fn ShareTargetsActivateAppAction(appId String, actionName String, parameter Option<Variant>) void
```

#### `ShareTargetsDefault`

/ ShareTargets.get_default.

```foundation
fn ShareTargetsDefault() ShareTargets
```

#### `ShareTargetsFindAppInfo`

/ ShareTargets.find_app_info.

```foundation
fn ShareTargetsFindAppInfo(appId String) Option<AppInfo>
```

#### `SharedClockDefault`

/ Returns the clock shared by the UI loop.

```foundation
fn SharedClockDefault() SharedClock
```

#### `SharedCompute`

Returns the shared computation cache of this process. Call it first on
the main thread; workers then capture the value it returns.

```foundation
fn SharedCompute() Compute
```

#### `ShellConfirmDialogFrom`

Returns the confirmation whose window is the given one.

```foundation
fn ShellConfirmDialogFrom(window Window) ShellConfirmDialog
```

#### `ShellDialogFrom`

Returns the shell dialog whose window is the given one.

```foundation
fn ShellDialogFrom(window Window) ShellDialog
```

#### `ShellSplit`

/ Splits shell arguments and returns an empty list when parsing fails.

```foundation
fn ShellSplit(command String) List
```

#### `ShowInVisibleView`

/ Gives a selection model to the table or the grid that a stack shows and takes it from the hidden one, which then builds no rows.

```foundation
fn ShowInVisibleView(stack Stack, table DataListView, grid DataGridView, model MultiSelection) void
```

#### `ShowNote`

Shows a note in the notes app.

```foundation
fn ShowNote(noteId String) void
```

#### `ShowOpenWithDialog`

Asks which app opens a file, listing the suggested apps, the others that
declare the kind of file and then every app. The handler gets the chosen
app and whether to make it the default for the kind; it is not run when
the dialog is closed.

```foundation
fn ShowOpenWithDialog(parent Option<Window>, contentType String, fileName String, rememberDefault bool, $chosen fn(AppInfo, bool) void) AppDialog
```

#### `ShowStartupErrorDialog`

/ Shows that a task the application needs failed. Without a window the
/ application quits once the dialog is answered.

```foundation
fn ShowStartupErrorDialog(app Application, window Option<Window>, error StartupError) void
```

#### `ShrinkTexture`

Shrinks a texture to fit a size in pixels, keeping its aspect ratio; a
texture that already fits comes back unchanged.

```foundation
fn ShrinkTexture(texture Texture, maxWidth i32, maxHeight i32) Texture
```

#### `SidebarRowOf`

Returns the sidebar row a widget is, if it was made by NewSidebarRow.

```foundation
fn SidebarRowOf(widget Widget) Option<SidebarRow>
```

#### `Sine`

Returns the sine of an angle in radians.

```foundation
fn Sine(value f64) f64
```

#### `SingleTaskPlan`

/ Adds one main thread task that reaches every milestone: the whole start-up of an application that has a single step.

```foundation
fn SingleTaskPlan<A>(version String, id String, category StartupCategory, $work fn(&A, StartupContext) Result<void, StartupError>) StartupPlan<A>
```

#### `SkeletonSheenPeriodMs`

Returns the length of one sheen sweep in milliseconds.

```foundation
fn SkeletonSheenPeriodMs() u32
```

#### `SkeletonSheenPhase`

Returns where the sheen is in its sweep at a time in microseconds, from
0 to 1; scale stretches the sweep like the Motion duration scale.

```foundation
fn SkeletonSheenPhase(timeUs i64, scale f64) f64
```

#### `SkipAllAnimations`

Jumps every running animation to its end.

```foundation
fn SkipAllAnimations() void
```

#### `SlideDistance`

Returns the distance in pixels of a slide.

```foundation
fn SlideDistance() f64
```

#### `SnapLayoutsAvailable`

/ Reports whether the compositor can show snap layouts for this widget.

```foundation
fn SnapLayoutsAvailable(widget Widget) bool
```

#### `SnapToGrid`

Snaps a coordinate to the nearest cell of a grid that starts at origin,
never before the first cell.

```foundation
fn SnapToGrid(value f64, origin i32, grid i32) i32
```

#### `SnapToPixels`

Rounds a length to the device pixel grid of a scale.

```foundation
fn SnapToPixels(value f64, scale f64) f64
```

#### `SnapshotCrossfadeActiveCount`

/ Returns how many snapshot crossfades are running.

```foundation
fn SnapshotCrossfadeActiveCount() u32
```

#### `SnapshotPaintable`

/ Returns a still image of a widget with a nonzero size.

```foundation
fn SnapshotPaintable(widget Widget) Option<Paintable>
```

#### `SourceBufferLanguage`

```foundation
fn SourceBufferLanguage(buffer TextBuffer) String
```

#### `SourceBufferStyle`

/ Returns what the style scheme of a text says about a style, such as "def:keyword".

```foundation
fn SourceBufferStyle(buffer TextBuffer, style String) SourceStyle
```

#### `SourceBufferStyleScheme`

```foundation
fn SourceBufferStyleScheme(buffer TextBuffer) String
```

#### `SourceLanguageFolders`

/ Lists the folders searched for language definitions, the first one wins.

```foundation
fn SourceLanguageFolders() List
```

#### `SourceLanguages`

Reads the language definitions in the search folders; a definition in
an earlier folder hides one with the same id in a later folder.

```foundation
fn SourceLanguages() SourceLanguageCatalog
```

#### `SourceMarkLines`

/ Returns the lines with a mark of a category, in order.

```foundation
fn SourceMarkLines(buffer TextBuffer, category String) Vec<i32>
```

#### `SourceRightMargin`

/ Returns the column of the right margin.

```foundation
fn SourceRightMargin(source SourceView) i32
```

#### `SourceRightMarginVisible`

/ Tells whether a source view shows the line at the right margin.

```foundation
fn SourceRightMarginVisible(source SourceView) bool
```

#### `SourceSchemeXml`

Writes the style scheme of a terminal theme by id, or "" for an
unknown id; "auto" follows the desktop accent and light or dark look.

```foundation
fn SourceSchemeXml(themeId String) String
```

#### `SourceSchemeXmlFor`

Writes a GtkSourceView style scheme for a terminal theme, with the id
"sinty-" followed by the theme id.

```foundation
fn SourceSchemeXmlFor(theme TerminalTheme) String
```

#### `SourceSnippetFolders`

/ Returns the folders with the snippet files.

```foundation
fn SourceSnippetFolders() List
```

#### `SourceSnippetsFor`

/ Returns the snippets for a language.

```foundation
fn SourceSnippetsFor(language String) Vec<SourceSnippet>
```

#### `SourceSpacesVisible`

/ Tells whether a source view draws a dot on every space and an arrow on every tab.

```foundation
fn SourceSpacesVisible(source SourceView) bool
```

#### `SourceStyleSchemeById`

Finds a style scheme by id in the search folders; "sinty-" ids are made
from the terminal theme of the same name.

```foundation
fn SourceStyleSchemeById(id String) Option<SourceStyleScheme>
```

#### `SourceStyleSchemeFolders`

Lists the folders searched for style schemes, the user's first.

```foundation
fn SourceStyleSchemeFolders() List
```

#### `SourceStyleSchemeFromXml`

Reads a style scheme from its XML text.

```foundation
fn SourceStyleSchemeFromXml(source String) Option<SourceStyleScheme>
```

#### `SourceStyleSchemeIds`

Lists the ids of the style schemes in the search folders followed by
one "sinty-" scheme per terminal theme.

```foundation
fn SourceStyleSchemeIds() List
```

#### `SourceViewFrom`

/ Wraps a typed text view configured as a source view.

```foundation
fn SourceViewFrom(textView TextView) SourceView
```

#### `SparqlConnectionBusNewAsync`

/ tracker_sparql_connection_bus_new_async: binds an endpoint on the session bus once it answers a ping.

```foundation
fn SparqlConnectionBusNewAsync(serviceName String, objectPath Option<String>, $done fn(Result<SparqlConnection, String>) void) void
```

#### `SpawnSilenced`

```foundation
fn SpawnSilenced(argv List) Result<bool, String>
```

#### `SpawnWatched`

/ Starts command with the streams of this process and calls exited with its exit code once it ends;
/ returns the process id.

```foundation
fn SpawnWatched($command own Queue<String>, $exited fn(i32) void) Result<i32, String>
```

#### `SpawnWatchedSilent`

/ SpawnWatched with the output and errors of the command discarded.

```foundation
fn SpawnWatchedSilent($command own Queue<String>, $exited fn(i32) void) Result<i32, String>
```

#### `SpeechDefault`

Returns the shared client of the speech service.

```foundation
fn SpeechDefault() Speech
```

#### `SpellCheckerForLanguage`

Returns the checker for one language, such as en_US or it; the tag is
normalised and the checker is shared.

```foundation
fn SpellCheckerForLanguage(language String) SpellChecker
```

#### `SpellCheckingAvailable`

Tells whether spell checking can run: it needs libenchant at run time.

```foundation
fn SpellCheckingAvailable() bool
```

#### `SplitDiffLines`

/ Splits a text into lines without the empty one after a final line break.

```foundation
fn SplitDiffLines(value String) List
```

#### `SplitViewFrom`

Wraps a split view found by walking the tree.

```foundation
fn SplitViewFrom(widget Widget) SplitView
```

#### `SpringAtRest`

Tells whether a spring is close enough to rest to stop.

```foundation
fn SpringAtRest(displacement f64, velocity f64, epsilon f64) bool
```

#### `SpringDamping`

Returns the damping of a spring.

```foundation
fn SpringDamping(spring Spring) f64
```

#### `SpringDampingRatio`

Returns the damping ratio of a spring; below 1 it bounces.

```foundation
fn SpringDampingRatio(spring Spring) f64
```

#### `SpringEvaluate`

Evaluates a damped spring released with a displacement and a velocity,
after a number of seconds.

```foundation
fn SpringEvaluate(damping f64, stiffness f64, mass f64, displacement f64, velocity f64, seconds f64) SpringState
```

#### `SpringMass`

Returns the mass of a spring.

```foundation
fn SpringMass(spring Spring) f64
```

#### `SpringSettleTime`

Returns the seconds a spring needs to come to rest, at most ten.

```foundation
fn SpringSettleTime(damping f64, stiffness f64, mass f64, displacement f64, velocity f64, epsilon f64) f64
```

#### `SpringStiffness`

Returns the stiffness of a spring.

```foundation
fn SpringStiffness(spring Spring) f64
```

#### `SpringTo`

/ Retargets a running spring or starts a new one for the property.

```foundation
fn SpringTo<T Animatable>($target T, property String, to f64, spring Spring, velocity Option<f64>) Animation
```

#### `SquareRoot`

Returns the square root of a number.

```foundation
fn SquareRoot(value f64) f64
```

#### `SrgbLuminance`

Returns the relative luminance of red, green and blue from 0 to 1.

```foundation
fn SrgbLuminance(red f64, green f64, blue f64) f64
```

#### `Stagger`

Gives each animation the delay of its index in a staggered entrance.

```foundation
fn Stagger(items [Animation], step u32, cap u32) void
```

#### `StaggerCap`

Returns the index after which the stagger stops growing.

```foundation
fn StaggerCap() u32
```

#### `StaggerDelay`

Returns the delay of the item at an index of a staggered entrance.

```foundation
fn StaggerDelay(index u32, step u32, cap u32) u32
```

#### `StaggerStep`

Returns the default stagger step in milliseconds.

```foundation
fn StaggerStep() u32
```

#### `Start`

/ Starts the toolkit for an application and loads the Singularity theme.

```foundation
fn Start(identifier String, name String) Runtime
```

#### `StartCapturedCommand`

/ Starts a replacement command and delivers its result on the calling UI loop.
/ Returns false if the worker could not be started.

```foundation
fn StartCapturedCommand(&owner CommandCapture, argv List, environment List, $done fn(Result<CommandResult, String>) void) bool
```

#### `StartDaemon`

```foundation
fn StartDaemon(owner Widget, key String, argv List) Result<bool, String>
```

#### `StartDispatch`

Creates the worker queue for a main loop.

```foundation
fn StartDispatch(emitter Emitter, code u64) Async<u8>
```

#### `StartPipeCommand`

```foundation
fn StartPipeCommand($args own List<String>, input bool) Result<CommandProcess, String>
```

#### `StartUiTask`

/ Runs a task beside the UI loop until it ends, without holding the loop.

```foundation
fn StartUiTask($pending Task<void>) void
```

#### `StartupBootReport`

Returns the start-up report of an application as JSON: its plan, its
state, the milestones reached and every task with its times.

```foundation
fn StartupBootReport(app Application) String
```

#### `StartupCancelled`

Returns an error for a task that stopped because start-up was cancelled.

```foundation
fn StartupCancelled(message String) StartupError
```

#### `StartupConditionOf`

Returns the condition a profile is kept for: the request kind, and
whether it opens files.

```foundation
fn StartupConditionOf(request StartupRequest) String
```

#### `StartupFailed`

Returns an error for a task that failed.

```foundation
fn StartupFailed(message String) StartupError
```

#### `StartupLingerMs`

Holds how long a worker keeps running after start-up is cancelled
before it is reported as lingering, in milliseconds.

```foundation
fn StartupLingerMs() u32
```

#### `StartupObserverAttach`

Hands the observer the report of the plan, written with the trace.

```foundation
fn StartupObserverAttach(report String) void
```

#### `StartupObserverElapsedUs`

Returns the time since the process started, or since the launcher
started it when SINGULARITY_STARTUP_T0 says when, in microseconds.

```foundation
fn StartupObserverElapsedUs() i64
```

#### `StartupObserverEnabled`

Tells whether start-up tracing is on, through SINGULARITY_STARTUP_TRACE.

```foundation
fn StartupObserverEnabled() bool
```

#### `StartupObserverExpectPlan`

Tells the observer a start-up plan runs, so it waits for its report.

```foundation
fn StartupObserverExpectPlan() void
```

#### `StartupObserverLayout`

Records the time a frame spent in layout, in microseconds.

```foundation
fn StartupObserverLayout(spentUs i64) void
```

#### `StartupObserverMark`

Records a named event in the trace, with a detail when not empty.

```foundation
fn StartupObserverMark(name String, detail String) void
```

#### `StartupObserverOnFinished`

Calls a handler with the report once the trace is written.

```foundation
fn StartupObserverOnFinished($handler fn(String) void) void
```

#### `StartupObserverPainted`

Records that a window painted a frame. The first paint and frame
counter mark first-paint; presentedUs, when known, marks
first-presented.

```foundation
fn StartupObserverPainted(frame i64, presentedUs i64) void
```

#### `StartupObserverRender`

Records the time a frame spent rendering, in microseconds.

```foundation
fn StartupObserverRender(spentUs i64) void
```

#### `StartupObserverSetApp`

Records the id of the application the trace belongs to.

```foundation
fn StartupObserverSetApp(id String) void
```

#### `StartupObserverSettled`

Tells whether the trace was written and no more events are kept.

```foundation
fn StartupObserverSettled() bool
```

#### `StartupPolicyActive`

Reads the policies from SINGULARITY_STARTUP_POLICIES, a comma list of
compute, scheduler, memory or all. Unset means all.

```foundation
fn StartupPolicyActive() StartupPolicy
```

#### `StartupReuseRegion`

Returns the shared computation region start-up results are kept in.

```foundation
fn StartupReuseRegion() u32
```

#### `StaticBandHeight`

Height of the band left at the top of a page with a classic titlebar.

```foundation
fn StaticBandHeight() i32
```

#### `StepIslandFrom`

/ Reopens a step indicator through its typed root.

```foundation
fn StepIslandFrom(widget Widget) Option<StepIsland>
```

#### `StepsTask`

Declares a task that runs on the main thread in slices: the work
returns true while it has more to do.

```foundation
fn StepsTask<A>(id String, category StartupCategory, $work fn(&A, StartupContext) Result<bool, StartupError>) StartupStep<A>
```

#### `StopAttributeWatch`

/ Stops an attribute or device descriptor source.

```foundation
fn StopAttributeWatch(id u32) void
```

#### `StopDaemon`

```foundation
fn StopDaemon(owner Widget, key String) void
```

#### `StoreAppId`

The desktop id of the Store.

```foundation
fn StoreAppId() String
```

#### `StorePage`

Returns the Store page of an application; nothing when the Store is
not installed.

```foundation
fn StorePage(appId String) Option<AppLink>
```

#### `StorePageId`

Returns the application id a Store page names; nothing when the URI is
not a Store page or names nothing.

```foundation
fn StorePageId(uri String) Option<String>
```

#### `StorePageUri`

Returns the Store page of an application.

```foundation
fn StorePageUri(appId String) String
```

#### `StoreScheme`

The URI scheme of Store pages, as in appstream://dev.sinty.notes.

```foundation
fn StoreScheme() String
```

#### `StripNoteMarkup`

Returns a markdown line as plain text: no headings, list markers, links,
images, emphasis, callout tags or inline HTML. Comments become empty.

```foundation
fn StripNoteMarkup(line String) String
```

#### `StripRemoteError`

```foundation
fn StripRemoteError(message String) String
```

#### `SwipeStyleCssClass`

Returns the style class of a swipe style.

```foundation
fn SwipeStyleCssClass(style SwipeStyle) String
```

#### `SwitchLensScale`

Returns how much a switch knob grows while held.

```foundation
fn SwitchLensScale() f64
```

#### `SwitchMaxStretch`

Returns the most a moving switch knob stretches.

```foundation
fn SwitchMaxStretch() f64
```

#### `SwitchRowFrom`

Returns the switch row whose list row is a widget.

```foundation
fn SwitchRowFrom(row Widget) SwitchRow
```

#### `SwitchStretch`

Returns how much a moving switch knob stretches per unit of speed.

```foundation
fn SwitchStretch() f64
```

#### `SwitcherOf`

Wraps a switcher found by walking the tree.

```foundation
fn SwitcherOf(widget Widget) Option<Switcher>
```

#### `SwitcherOptionLabel`

Returns the label of an option of a switcher.

```foundation
fn SwitcherOptionLabel(switcher Switcher, name String) String
```

#### `SwitcherOptionNames`

Returns the names of the options of a switcher, in order.

```foundation
fn SwitcherOptionNames(switcher Switcher) List
```

#### `SymbolicIconForMimeType`

/ Returns the symbolic icon for a MIME type, with the generic text icon as fallback.

```foundation
fn SymbolicIconForMimeType(mime String) Icon
```

#### `SyncSystemBars`

Paints the system bars of a hosted window with the window colour.

```foundation
fn SyncSystemBars(widget Widget) bool
```

#### `SystemBus`

```foundation
fn SystemBus() Option<Bus>
```

#### `SystemBusResult`

/ g_bus_get_sync (G_BUS_TYPE_SYSTEM): the shared system bus, or the message of the GError GLib sets.

```foundation
fn SystemBusResult() Result<Bus, String>
```

#### `SystemDataDirs`

```foundation
fn SystemDataDirs() List
```

#### `SystemThemeFollow`

Follows desktop theme, accent, contrast and glass settings, keeping GTK
themes and settings.ini in sync.

```foundation
fn SystemThemeFollow() void
```

#### `SystemThemeName`

Returns the base name of the generated GTK system theme.

```foundation
fn SystemThemeName() String
```

#### `SystemThemePublish`

Publishes an accent-tinted GTK 3/4 theme variant under the user themes
directory and returns its theme name.

```foundation
fn SystemThemePublish(scheme String, accent String, accentFg String, glass bool) String
```

#### `SystemThemeSync`

Synchronizes GNOME interface settings, the published GTK theme variant,
and GTK 3/4 settings.ini files.

```foundation
fn SystemThemeSync(dark bool, contrast bool, singularityTheme bool, accent String, accentFg String, glass bool) void
```

#### `TakeCallDescriptor`

/ Takes a descriptor passed with the call that is being handled, or gives -1; the receiver closes it. Call it before the
/ handler of the call returns: descriptors that were not taken are closed then.

```foundation
fn TakeCallDescriptor(index i32) i32
```

#### `TerminalThemeById`

Finds a terminal theme by identifier; "auto" is built from the accent
colour, light or dark.

```foundation
fn TerminalThemeById(id String, accent String, dark bool) Option<TerminalTheme>
```

#### `TerminalThemeIds`

Lists the identifiers of the built-in terminal themes, "auto" first.

```foundation
fn TerminalThemeIds() List
```

#### `TextBufferFind`

/ The places of a text in a buffer from an offset on, as pairs of offsets in characters without overlaps; objects inside a match are skipped, as TextSearchFlags.TEXT_ONLY does.

```foundation
fn TextBufferFind(buffer TextBuffer, from i32, query String, caseless bool, most i32) Numbers
```

#### `TextBufferIterAtLine`

/ The start of a line, or the end of the text when there is no such line.

```foundation
fn TextBufferIterAtLine(buffer TextBuffer, line i32) TextIterStep
```

#### `TextBufferIterAtLineOffset`

/ A place inside a line, kept within the line and the text; Done tells whether the place exists.

```foundation
fn TextBufferIterAtLineOffset(buffer TextBuffer, line i32, offset i32) TextIterStep
```

#### `TextIterHasTag`

/ Tells whether a place carries a tag.

```foundation
fn TextIterHasTag(at TextIter, tag TextTag) bool
```

#### `TextIterLineLength`

/ The number of characters of the line of a place, without its line break.

```foundation
fn TextIterLineLength(at TextIter) i32
```

#### `TextIterMoved`

/ Moves a place by a number of characters; Done tells whether the whole way was there.

```foundation
fn TextIterMoved(at TextIter, count i32) TextIterStep
```

#### `TextIterToTagToggle`

/ Moves to the next place where the tag, or any tag without one, begins or ends; without a further one the place is the end of the text.

```foundation
fn TextIterToTagToggle(at TextIter, tag Option<TextTag>) TextIterStep
```

#### `TextSelection`

/ The selection of a text; both ends are the cursor when nothing is selected.

```foundation
fn TextSelection(buffer TextBuffer) TextSelected
```

#### `ThemeAppDark`

Tells whether applications are dark now.

```foundation
fn ThemeAppDark() bool
```

#### `ThemeBaseMode`

Returns the colour mode the user picked, before any schedule.

```foundation
fn ThemeBaseMode() ColorMode
```

#### `ThemeColor`

/ Reads a named color from the widget's active theme.

```foundation
fn ThemeColor(widget Widget, name String) Option<Color>
```

#### `ThemeEffectiveMode`

Returns the colour mode in effect now, after the adaptive and night
light schedules.

```foundation
fn ThemeEffectiveMode() ColorMode
```

#### `ThemePreviewFrom`

Wraps a preview made by NewThemePreview.

```foundation
fn ThemePreviewFrom(widget Widget) ThemePreview
```

#### `ThemeShellDark`

Tells whether the shell is dark now.

```foundation
fn ThemeShellDark() bool
```

#### `TileLeafNode`

Builds a tile node entry for TileTreeFromNodes.

```foundation
fn TileLeafNode(id String) String
```

#### `TileSnapCode`

Returns the number the compositor uses for a snap place.

```foundation
fn TileSnapCode(snap TileSnap) u32
```

#### `TileSnapFor`

Returns where the window at index goes when count windows share an
output: one fills it, two split it, three put the first on the left,
four take the quarters and any further one fills the output.

```foundation
fn TileSnapFor(count i32, index i32) TileSnap
```

#### `TileSplitNode`

Builds a split node entry for TileTreeFromNodes.

```foundation
fn TileSplitNode(horizontal bool, ratio f64) String
```

#### `TileTreeFromNodes`

Rebuilds a tree from a saved node list; nothing when it is damaged.

```foundation
fn TileTreeFromNodes(nodes List) Option<TileTree>
```

#### `TileZoneAt`

Picks the zone under a point of a rectangle: the middle half is the
centre, the rest goes to the nearest edge.

```foundation
fn TileZoneAt(x f64, y f64, width f64, height f64) TileZone
```

#### `TileZoneBefore`

Tells whether a zone puts the new tile first.

```foundation
fn TileZoneBefore(zone TileZone) bool
```

#### `TileZoneCenter`

Tells whether a zone is the centre, which stacks instead of splitting.

```foundation
fn TileZoneCenter(zone TileZone) bool
```

#### `TileZoneHorizontal`

Tells whether a zone splits side by side rather than one above the other.

```foundation
fn TileZoneHorizontal(zone TileZone) bool
```

#### `TilingLayoutSnapBottom`

/ TilingLayout.SNAP_BOTTOM: the compositor snap direction for the bottom half.

```foundation
fn TilingLayoutSnapBottom() u32
```

#### `TilingLayoutSnapBottomLeft`

/ TilingLayout.SNAP_BOTTOM_LEFT: the compositor snap direction for a quarter.

```foundation
fn TilingLayoutSnapBottomLeft() u32
```

#### `TilingLayoutSnapBottomRight`

/ TilingLayout.SNAP_BOTTOM_RIGHT: the compositor snap direction for a quarter.

```foundation
fn TilingLayoutSnapBottomRight() u32
```

#### `TilingLayoutSnapFor`

/ TilingLayout.snap_for: the snap direction for window index of count windows.

```foundation
fn TilingLayoutSnapFor(count i32, index i32) u32
```

#### `TilingLayoutSnapLeft`

/ TilingLayout.SNAP_LEFT: the compositor snap direction for the left half.

```foundation
fn TilingLayoutSnapLeft() u32
```

#### `TilingLayoutSnapMaximize`

/ TilingLayout.SNAP_MAXIMIZE: the compositor snap direction for maximizing.

```foundation
fn TilingLayoutSnapMaximize() u32
```

#### `TilingLayoutSnapNone`

/ TilingLayout.SNAP_NONE: no snap.

```foundation
fn TilingLayoutSnapNone() u32
```

#### `TilingLayoutSnapRight`

/ TilingLayout.SNAP_RIGHT: the compositor snap direction for the right half.

```foundation
fn TilingLayoutSnapRight() u32
```

#### `TilingLayoutSnapTop`

/ TilingLayout.SNAP_TOP: the compositor snap direction for the top half.

```foundation
fn TilingLayoutSnapTop() u32
```

#### `TilingLayoutSnapTopLeft`

/ TilingLayout.SNAP_TOP_LEFT: the compositor snap direction for a quarter.

```foundation
fn TilingLayoutSnapTopLeft() u32
```

#### `TilingLayoutSnapTopRight`

/ TilingLayout.SNAP_TOP_RIGHT: the compositor snap direction for a quarter.

```foundation
fn TilingLayoutSnapTopRight() u32
```

#### `TimePickerFrom`

Returns the time picker whose root box is a widget.

```foundation
fn TimePickerFrom(widget Widget) TimePicker
```

#### `TitlebarInsetFor`

Returns the top inset a widget needs now: the strip height when its
window is flat with floating bubbles, otherwise none.

```foundation
fn TitlebarInsetFor(widget Widget) i32
```

#### `TitlebarInsetHeight`

Returns the height a content surface leaves for the bubble strip of a
flat window.

```foundation
fn TitlebarInsetHeight() i32
```

#### `ToastCodeCount`

How many message codes a toast bar uses, starting at its base code.

```foundation
fn ToastCodeCount() u64
```

#### `ToolbarRegistered`

Tells whether an app has a toolbar whose style can be chosen.

```foundation
fn ToolbarRegistered(appId String) bool
```

#### `ToolbarRegistrySchema`

Returns the schema that lists the apps with a toolbar style.

```foundation
fn ToolbarRegistrySchema() String
```

#### `ToolbarSchema`

Returns the schema of the per-app toolbar settings.

```foundation
fn ToolbarSchema() String
```

#### `ToolbarSettingsFor`

Returns the toolbar settings of an app, or nothing without the schema.

```foundation
fn ToolbarSettingsFor(appId String) Option<Settings>
```

#### `ToolbarSettingsPath`

Returns the settings path of the toolbar of an app.

```foundation
fn ToolbarSettingsPath(appId String) String
```

#### `ToolbarStyleFromKey`

Returns the toolbar style of a settings key, compact when unknown.

```foundation
fn ToolbarStyleFromKey(key String) ToolbarStyle
```

#### `ToolbarStyleKey`

Returns the settings key of a toolbar style.

```foundation
fn ToolbarStyleKey(style ToolbarStyle) String
```

#### `TrackBackgroundEffect`

/ Keeps the background effect behind the current border boxes of the supplied widgets.

```foundation
fn TrackBackgroundEffect(window Widget, $shapes fn() Vec<WidgetRef>) void
```

#### `TrackMigrationWindows`

/ Numbers application windows as they open.

```foundation
fn TrackMigrationWindows(app Application) void
```

#### `TrackPopoverEffect`

Keeps the background effect of a menu popover behind its contents, or
behind the whole popover for the global menu.

```foundation
fn TrackPopoverEffect(popover Widget) void
```

#### `TranslatePoint`

Returns a point of widget in the coordinates of target, or none when
they share no ancestor.

```foundation
fn TranslatePoint(widget Widget, target Widget, x f64, y f64) Option<[2]f64>
```

#### `TriggerWelcomeAction`

Runs an action of the welcome page rooted at a widget.

```foundation
fn TriggerWelcomeAction(widget Widget, index i32) void
```

#### `TrimProcessHeap`

Returns unused heap pages to the system after an idle period.

```foundation
fn TrimProcessHeap() void
```

#### `TruncateToInt`

Drops the fraction of a number, as a cast to int does, clamped to the
i32 range.

```foundation
fn TruncateToInt(value f64) i32
```

#### `TryParseDouble`

/ double.try_parse: g_ascii_strtod that must consume the whole text without ERANGE.

```foundation
fn TryParseDouble(value String) Option<f64>
```

#### `TryParseInt64`

/ int64.try_parse: g_ascii_strtoll in base 0 that must consume the whole text without ERANGE or EINVAL.

```foundation
fn TryParseInt64(value String) Option<i64>
```

#### `TryParseUint64`

/ uint64.try_parse: g_ascii_strtoull in base 0 that must consume the whole text without ERANGE or EINVAL.

```foundation
fn TryParseUint64(value String) Option<u64>
```

#### `TryReadTextFile`

/ Reads a text file and distinguishes an empty file from a read failure.

```foundation
fn TryReadTextFile(path String) Option<String>
```

#### `Tween`

/ Replaces the animation of a property with a tween to a new value.

```foundation
fn Tween<T Animatable>($target T, property String, to f64, milliseconds u32, curve Curve) Animation
```

#### `TweenColor`

Animates between two colours, handing each mixed colour to a closure.

```foundation
fn TweenColor(widget Widget, from Color, to Color, $apply fn(Color) void, milliseconds u32, curve Curve) Animation
```

#### `TweenSize`

Animates the size request of a widget; a negative target leaves that
direction free.

```foundation
fn TweenSize(widget Widget, width i32, height i32, milliseconds u32, curve Curve) Animation
```

#### `UnexportStartupBoot`

Forgets the bus a start-up export used, once it is dropped.

```foundation
fn UnexportStartupBoot(app Application) void
```

#### `UnownBusName`

```foundation
fn UnownBusName(id u32) void
```

#### `UnpackScaledImage`

/ Compute.unpack_pixbuf.

```foundation
fn UnpackScaledImage(packed Bytes) Option<ScaledImage>
```

#### `UnregisterProfileArea`

Tells the profiles service an area is gone.

```foundation
fn UnregisterProfileArea(area ProfileArea) void
```

#### `UnwatchBusName`

/ Stops a watch made with Bus.WatchNameWith, as g_bus_unwatch_name: no handler runs after it returns.

```foundation
fn UnwatchBusName(id u32) void
```

#### `UpdateBackgroundEffectClasses`

Sets the style classes of a widget for a background effect.

```foundation
fn UpdateBackgroundEffectClasses(widget Widget, mode BackgroundEffectMode) void
```

#### `UpdatedServiceAvailable`

Tells whether the update service of the running system is listening.

```foundation
fn UpdatedServiceAvailable() bool
```

#### `UpdatedServiceRequest`

Sends one request to the update service and returns its answer. It
blocks, so call it from a worker thread.

```foundation
fn UpdatedServiceRequest(method String, path String, timeoutSeconds u32) Result<String, String>
```

#### `UpdatedServiceSocket`

The socket of the update service that reports and changes the boot
loader and system slots.

```foundation
fn UpdatedServiceSocket() String
```

#### `UseFrameClock`

Gives animations back to the frame clock.

```foundation
fn UseFrameClock() void
```

#### `UseManualClock`

Freezes animations on a manual clock starting at a time in
microseconds; Advance moves it.

```foundation
fn UseManualClock(start f64) void
```

#### `UserShell`

Returns the login shell of the user: the account entry, then $SHELL,
then /bin/sh.

```foundation
fn UserShell() String
```

#### `ValidNoteId`

Tells whether a text can be a note id: up to 200 ASCII letters, digits,
dashes, underscores and dots, not starting with a dot.

```foundation
fn ValidNoteId(id String) bool
```

#### `ValidSandboxDomain`

Checks each DNS label before it is added to a sandbox allow list.

```foundation
fn ValidSandboxDomain(domain String) bool
```

#### `VariantBool`

```foundation
fn VariantBool(value bool) Variant
```

#### `VariantBoxed`

```foundation
fn VariantBoxed(value Variant) Variant
```

#### `VariantByte`

```foundation
fn VariantByte(value u8) Variant
```

#### `VariantByteString`

```foundation
fn VariantByteString(data Bytes) Variant
```

#### `VariantBytes`

```foundation
fn VariantBytes(value Variant) own Bytes
```

#### `VariantDouble`

```foundation
fn VariantDouble(value f64) Variant
```

#### `VariantFromFoundation`

/ Converts a gvariant.Variant to a sinty.Variant.

```foundation
fn VariantFromFoundation(value Variant) Option<Variant>
```

#### `VariantFromJson`

Reads JSON text as a value of a type, such as "as" or "a{sv}", the way
json-glib's json_gvariant_deserialize does, or nothing when the JSON does
not fit the type.

```foundation
fn VariantFromJson(json String, kind String) Option<Variant>
```

#### `VariantHandle`

```foundation
fn VariantHandle(index i32) Variant
```

#### `VariantIcon`

/ Reads a serialized icon from a search result.

```foundation
fn VariantIcon(value Variant) Option<Icon>
```

#### `VariantInt32`

```foundation
fn VariantInt32(value i32) Variant
```

#### `VariantInt64`

```foundation
fn VariantInt64(value i64) Variant
```

#### `VariantObjectPath`

```foundation
fn VariantObjectPath(value String) Variant
```

#### `VariantStrings`

```foundation
fn VariantStrings(values List) Variant
```

#### `VariantText`

```foundation
fn VariantText(value String) Variant
```

#### `VariantToJson`

Writes a value as JSON the way json-glib's json_gvariant_serialize does:
numbers and booleans as themselves, strings as strings, dictionaries
with string keys as objects, maybes as the value or null, and every
other container as an array.

```foundation
fn VariantToJson(value Variant) String
```

#### `VariantTuple0`

Makes a tuple of the given values.

```foundation
fn VariantTuple0() Variant
```

#### `VariantTuple1`

Makes a tuple of one value.

```foundation
fn VariantTuple1(first Variant) Variant
```

#### `VariantTuple2`

Makes a tuple of two values.

```foundation
fn VariantTuple2(first Variant, second Variant) Variant
```

#### `VariantTuple3`

Makes a tuple of three values.

```foundation
fn VariantTuple3(first Variant, second Variant, third Variant) Variant
```

#### `VariantTypeLength`

Returns the length of the single complete type at the start of a type
string, or zero when it is not one.

```foundation
fn VariantTypeLength(kind String, start u64) u64
```

#### `VariantUint16`

```foundation
fn VariantUint16(value u32) Variant
```

#### `VariantUint32`

```foundation
fn VariantUint32(value u32) Variant
```

#### `VariantUint64`

```foundation
fn VariantUint64(value u64) Variant
```

#### `ViewEdgeInsetHeight`

Returns the height a content surface under the bubble bar leaves free.

```foundation
fn ViewEdgeInsetHeight() i32
```

#### `VpnProviderRegistryDefault`

/ VpnProviderRegistry.get_default.

```foundation
fn VpnProviderRegistryDefault() VpnProviderRegistry
```

#### `WallpaperBingCombinedView`

Returns a single-item list holding the consolidated Bing market when
present, or none otherwise.

```foundation
fn WallpaperBingCombinedView(choices Vec<WallpaperProviderChoice>) Option<Vec<WallpaperProviderChoice>>
```

#### `WallpaperBingConsolidatedId`

Pseudo-market id for Bing's de-duplicated combined view.

```foundation
fn WallpaperBingConsolidatedId() String
```

#### `WallpaperBingItems`

Parses the Bing helper's JSON array response into WallpaperItems.

```foundation
fn WallpaperBingItems(data String) Result<Vec<WallpaperItem>, WallpaperOcsError>
```

#### `WallpaperBingMarkets`

Parses the Bing helper's TSV markets listing into sorted choices.

```foundation
fn WallpaperBingMarkets(data String) Result<Vec<WallpaperProviderChoice>, WallpaperOcsError>
```

#### `WallpaperBingProviderId`

Synthetic provider id used by every Bing item.

```foundation
fn WallpaperBingProviderId() String
```

#### `WallpaperOcsArray`

Reads an array member from an OCS JSON object.

```foundation
fn WallpaperOcsArray(&obj Object, field String) Result<own Array, WallpaperOcsError>
```

#### `WallpaperOcsCategories`

Parses the OCS categories JSON response for a provider.

```foundation
fn WallpaperOcsCategories(data String, provider String) Result<Vec<WallpaperProviderChoice>, WallpaperOcsError>
```

#### `WallpaperOcsDocument`

Parses a JSON document and optionally verifies schema == 1.

```foundation
fn WallpaperOcsDocument(data String, checkSchema bool) Result<own Object, WallpaperOcsError>
```

#### `WallpaperOcsItems`

Parses the OCS browse items JSON response.

```foundation
fn WallpaperOcsItems(data String, provider String, category String) Result<Vec<WallpaperItem>, WallpaperOcsError>
```

#### `WallpaperOcsNumericId`

Reports whether an id consists solely of ASCII decimal digits.

```foundation
fn WallpaperOcsNumericId(id String) bool
```

#### `WallpaperOcsObjectNode`

Validates that a JSON value is an object and returns it.

```foundation
fn WallpaperOcsObjectNode($node Value) Result<own Object, WallpaperOcsError>
```

#### `WallpaperOcsOptionalInt`

Reads an optional non-negative 32-bit integer field from an OCS object.

```foundation
fn WallpaperOcsOptionalInt(&obj Object, field String) Result<i32, WallpaperOcsError>
```

#### `WallpaperOcsProviderId`

Reports whether an id is a known OCS provider identifier.

```foundation
fn WallpaperOcsProviderId(id String) bool
```

#### `WallpaperOcsProviders`

Parses the OCS providers JSON response.

```foundation
fn WallpaperOcsProviders(data String) Result<Vec<WallpaperProviderChoice>, WallpaperOcsError>
```

#### `WallpaperOcsTagArray`

Parses and sanitizes an optional OCS tags array.

```foundation
fn WallpaperOcsTagArray(&obj Object, field String) Result<List, WallpaperOcsError>
```

#### `WallpaperOcsText`

Reads a string member from an OCS JSON object, checking type and presence.

```foundation
fn WallpaperOcsText(&obj Object, field String, required bool) Result<String, WallpaperOcsError>
```

#### `WallpaperOpenverseItems`

Parses an Openverse/Unsplash helper JSON response into WallpaperItems.

```foundation
fn WallpaperOpenverseItems(data String, expectedProvider String) Result<Vec<WallpaperItem>, WallpaperOcsError>
```

#### `WallpaperProviderRegistryDefault`

```foundation
fn WallpaperProviderRegistryDefault() WallpaperProviderRegistry
```

#### `WatchAttribute`

/ Watches a sysfs attribute that signals changes with POLLPRI.

```foundation
fn WatchAttribute(path String, $changed fn() bool) u32
```

#### `WatchContext`

/ Lets a loop without a display answer setting changes and file monitors, which the loop of a display does by itself. A
/ service that runs its own loop calls it once; ServeDaemon already does.

```foundation
fn WatchContext() void
```

#### `WatchDecorationLayout`

Runs a handler when the window button layout preference changes.

```foundation
fn WatchDecorationLayout($changed fn() void) void
```

#### `WatchDeviceUse`

/ Starts watching matching devices and reports once a burst of events settles.

```foundation
fn WatchDeviceUse(prefix String, $changed fn() void) DeviceUseWatch
```

#### `WatchFaceAnimated`

Reports whether a face needs smooth animation between whole seconds.

```foundation
fn WatchFaceAnimated(widget Widget) bool
```

#### `WatchFaceValue`

Reads a setting with the face's default.

```foundation
fn WatchFaceValue(face String, option WatchFaceOption) String
```

#### `WatchFaces`

Returns built-in faces followed by installed providers.

```foundation
fn WatchFaces() Vec<WatchFaceProvider>
```

#### `WatchGlobalMenu`

Starts following the global menu; changes post a message.

```foundation
fn WatchGlobalMenu(emitter Emitter, code u64) GlobalMenu
```

#### `WatchPath`

/ Watches a folder or file; the caller keeps the watch and stops it when done.

```foundation
fn WatchPath(path String, folder bool, $changed fn(String, String, FileEvent) void) Option<FileWatch>
```

#### `WatchSetting`

Calls a handler whenever a key changes; returns the handler id.

```foundation
fn WatchSetting(settings Settings, key String, $changed fn() void) u64
```

#### `WatchUnixSignal`

Delivers a Unix signal to the application's main loop until removed.

```foundation
fn WatchUnixSignal(number i32, $received fn() void) u32
```

#### `WatchUnmanagedStartup`

Watches an application that has no start-up plan: the first window it
maps is reported as the observed shell-ready milestone.

```foundation
fn WatchUnmanagedStartup(app Application) void
```

#### `WebAppId`

Returns the desktop id of the web app installed from a catalog entry.

```foundation
fn WebAppId(catalogId String) String
```

#### `WebAppPrefix`

The prefix of the desktop ids of web apps installed by the browser.

```foundation
fn WebAppPrefix() String
```

#### `WebCalendarDownload`

/ WebCalendarProvider.download: fetches the calendar text on a worker.

```foundation
fn WebCalendarDownload(url String, $done fn($Result<String, String>) void) void
```

#### `WebCalendarNormalizeUrl`

/ WebCalendarProvider.normalize_url.

```foundation
fn WebCalendarNormalizeUrl(address String) String
```

#### `WebCalendarProviderFrom`

/ provider as WebCalendarProvider.

```foundation
fn WebCalendarProviderFrom(provider CalendarProvider) Option<WebCalendarProvider>
```

#### `WebCalendarRegisterAll`

/ WebCalendarProvider.register_all.

```foundation
fn WebCalendarRegisterAll(manager CalendarManager) void
```

#### `WebCalendarSubscribe`

/ WebCalendarProvider.subscribe.

```foundation
fn WebCalendarSubscribe(manager CalendarManager, name String, address String, color Option<String>, $done fn($Result<WebCalendarProvider, String>) void) void
```

#### `WebTokenProperty`

Returns the custom property that carries a toolkit colour on the web.

```foundation
fn WebTokenProperty(name String) String
```

#### `WebTokenTranslate`

Turns a toolkit colour expression, with @names, alpha() and mix(), into
the CSS a browser understands.

```foundation
fn WebTokenTranslate(expression String) String
```

#### `WebTokensCss`

Returns the theme of the desktop as CSS custom properties for web
content: light and dark colours, every accent, the motion tokens and a
reduced motion variant. A page picks a theme or an accent with the
data-sinty-theme and data-sinty-accent attributes on its root.

```foundation
fn WebTokensCss() String
```

#### `WelcomeActionCount`

Counts the actions of the welcome page rooted at a widget.

```foundation
fn WelcomeActionCount(widget Widget) i32
```

#### `WelcomeActionDescription`

Returns the description of an action of the welcome page rooted at a widget.

```foundation
fn WelcomeActionDescription(widget Widget, index i32) String
```

#### `WelcomeActionKey`

Returns the event key a welcome page emits when an action runs.

```foundation
fn WelcomeActionKey(index i32) String
```

#### `WelcomeActionLabel`

Returns the title of an action of the welcome page rooted at a widget.

```foundation
fn WelcomeActionLabel(widget Widget, index i32) String
```

#### `WelcomeTitle`

Returns the title of the welcome page rooted at a widget.

```foundation
fn WelcomeTitle(widget Widget) String
```

#### `WidgetBorderBox`

Returns the border box of a widget with its CSS radii, when the
toolkit can tell.

```foundation
fn WidgetBorderBox(widget Widget) Option<BorderBox>
```

#### `WidgetBounds`

Measures where a widget is drawn relative to another widget.

```foundation
fn WidgetBounds(widget Widget, relative Widget) Option<Bounds>
```

#### `WidgetData`

/ g_object_get_data for a text value set with SetWidgetData.

```foundation
fn WidgetData(widget Widget, name String) Option<String>
```

#### `WidgetFont`

Returns a copy of the font a widget draws its text with.

```foundation
fn WidgetFont(widget Widget) FontDescription
```

#### `WidgetKey`

/ A text key naming a live widget, unique for its lifetime.

```foundation
fn WidgetKey(widget Widget) String
```

#### `WidgetName`

Returns the name of a widget that came with a message.

```foundation
fn WidgetName(item EventItem) String
```

#### `WidgetNotePrefix`

The prefix of the ids of notes kept by desktop note widgets.

```foundation
fn WidgetNotePrefix() String
```

#### `WidgetProperties`

/ Animates numeric properties of a widget.

```foundation
fn WidgetProperties(widget Widget) WidgetNumbers
```

#### `WindowBandColor`

Returns the colour a window paints behind the band under its bubbles.

```foundation
fn WindowBandColor(widget Widget) Option<Color>
```

#### `WindowStartEdgeClaimed`

Tells whether a view holds the start edge of a window.

```foundation
fn WindowStartEdgeClaimed(window Widget) bool
```

#### `WithAlpha`

Returns the same colour with another opacity.

```foundation
fn WithAlpha(color Color, alpha f64) Color
```

#### `WithDecodedImage`

Runs load, decoding the image file at path at most once for every size
it is loaded at.

```foundation
fn WithDecodedImage(path String, load fn() void) void
```

#### `WithFileLock`

/ Serializes edits to a file shared by multiple applications.

```foundation
fn WithFileLock(path String, work fn() bool) bool
```

#### `WithdrawAppNotification`

/ Takes back a notification sent with this id.

```foundation
fn WithdrawAppNotification(id String) void
```

#### `WorkerTask`

Declares a task that runs on a worker thread. Its result, which may be
nothing, reaches apply on the main thread once the work is done.

```foundation
fn WorkerTask<A>(id String, category StartupCategory, $work transferable fn(Cancellation) Result<Option<Variant>, StartupError>, $apply Option<fn(&A, StartupContext, StartupResult) Result<void, StartupError>>) StartupStep<A>
```

#### `WrapListRow`

Wraps row content in a motion bin so the animator can move it.

```foundation
fn WrapListRow(content Widget) MotionBin
```

#### `WrappedStartupPlan`

Wraps a single activate step as a plan, for apps that do not declare
their start-up as tasks.

```foundation
fn WrappedStartupPlan<A>($activate fn(&A, StartupContext) Result<void, StartupError>) StartupPlan<A>
```

#### `WriteCommandBlock`

```foundation
fn WriteCommandBlock(process CommandProcess, $block own Bytes, $done fn(bool) void) void
```

#### `WriteKernelFile`

/ Writes value to an existing kernel interface file (cgroup, sysfs, procfs) with a single write(2): opened
/ write-only and close-on-exec, never created or truncated; false when it cannot be opened or the write does not
/ take all of value.

```foundation
fn WriteKernelFile(path String, value String) bool
```

#### `WritePrivateFile`

/ Writes a private file and replaces the destination atomically.

```foundation
fn WritePrivateFile(pathName String, contents String) bool
```

#### `WriteTextFile`

/ Replaces the contents of a text file atomically.

```foundation
fn WriteTextFile(path String, contents String) bool
```
