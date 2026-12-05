# Foundation API Reference

## Package `pam`

### Types

#### `Handle`

The PAM handle libpam gives a module, or a transaction gives its
application. A code that is not Success comes back as the error.

```foundation
struct Handle
```

##### Methods

###### `Ask`

Asks for a secret through the conversation without showing what is
typed; the answer comes back as bytes, not text.

```foundation
fn Ask(self, prompt String) Result<own Bytes, i32>
```

###### `AskVisible`

Asks through the conversation, showing what is typed.

```foundation
fn AskVisible(self, prompt String) Result<own Bytes, i32>
```

###### `Keep`

Keeps a secret under a name until the transaction ends, when its
memory is zeroed; a later phase reads it back with `Kept`. Only a
module may keep data: libpam answers SystemError to an application.

```foundation
fn Keep(self, name String, secret Bytes) i32
```

###### `Kept`

Returns a copy of the secret kept under a name.

```foundation
fn Kept(self, name String) Result<own Bytes, i32>
```

###### `Tell`

Shows information through the conversation.

```foundation
fn Tell(self, message String) i32
```

###### `User`

Returns the name of the user, asking for it through the conversation
when the application gave none. A name that is not UTF-8 is refused
with UserUnknown.

```foundation
fn User(self) Result<String, i32>
```

###### `Warn`

Shows an error through the conversation.

```foundation
fn Warn(self, message String) i32
```

#### `KeptSecret`

A secret kept between the phases of a transaction, laid out for the
cleanup libpam runs at `pam_end`.

```foundation
struct KeptSecret
```

Fields:

- `Length u64`

  Holds the number of bytes at `Data`.
- `Data *u8`

  Holds the secret, zeroed when the transaction ends.

#### `Login`

A login: a PAM transaction whose authentication runs on a thread of
its own, so that a program waits for what PAM asks along with its other
work, and whose session the program then opens and closes. End it with
`End`.

```foundation
struct Login
```

##### Methods

###### `Abandon`

Gives up on an authentication that is still asking, and ends the
login.

```foundation
fn Abandon(&self) void
```

###### `Answer`

Answers what PAM asked.

```foundation
fn Answer(self, words String) bool
```

###### `CloseSession`

Runs pam_close_session.

```foundation
fn CloseSession(self, flags i32) i32
```

###### `End`

Ends the login: gives up an authentication still asking, waits for
its thread and ends the transaction.

```foundation
fn End(&self) void
```

###### `Environment`

Returns the environment PAM built for the session, a `NAME=value`
line each.

```foundation
fn Environment(self) String
```

###### `GiveUp`

Tells PAM the user gives no answer.

```foundation
fn GiveUp(self) bool
```

###### `Next`

Waits for what PAM says next while it authenticates the user.

```foundation
fn Next(self) Prompt
```

###### `OpenSession`

Runs pam_open_session.

```foundation
fn OpenSession(self, flags i32) i32
```

###### `Prompts`

Returns the descriptor what PAM says arrives on, to wait on it, or
-1 once the authentication wound up.

```foundation
fn Prompts(self) i32
```

###### `PutEnv`

Sets a variable in the environment of the session. Returns the
status of PAM, Success when it went well.

```foundation
fn PutEnv(self, name String, value String) i32
```

###### `Reason`

Returns what PAM says about its last status.

```foundation
fn Reason(self) String
```

###### `SetCredentials`

Runs pam_setcred with EstablishCredentials or DeleteCredentials.

```foundation
fn SetCredentials(self, flags i32) i32
```

###### `Settle`

Waits for the authentication to wind up, once `Next` gave `done`
or `failed`.

```foundation
fn Settle(&self) void
```

###### `Started`

Reports whether the login could be started.

```foundation
fn Started(self) bool
```

#### `LoginState`

The state of a `Login`, laid out for the thread that authenticates and
the conversation libpam calls on it.

```foundation
struct LoginState
```

Fields:

- `Conversation NativeConversation`

  Holds the conversation libpam calls; its data is this state.
- `Handle *void`

  Holds the handle of the transaction, null until it started.
- `Thread u64`

  Holds the thread that authenticates.
- `Prompts i32`

  Holds the end of the pipe what PAM says is written to.
- `Answers i32`

  Holds the end of the pipe the answers are read from.
- `Threaded i32`

  Holds 1 until the thread that authenticates is joined.
- `Status i32`

  Holds the status of the last step.
- `ServiceName *u8`

  Holds the name of the service.
- `User *u8`

  Holds the name of the user.
- `Directory *const u8`

  Holds the directory of the service files, null for the system's.

#### `NativeConversation`

A conversation as libpam calls it, laid out as `struct pam_conv`.

```foundation
struct NativeConversation
```

Fields:

- `Converse extern c fn(i32, *const *const NativeMessage, **NativeResponse, *void) i32`

  Answers `count` messages, setting the responses to an array of
  `count` entries the caller frees.
- `Data *void`

  Holds what libpam passes back to `Converse`.

#### `NativeMessage`

A message libpam hands a conversation, laid out as `struct pam_message`.

```foundation
struct NativeMessage
```

Fields:

- `Style i32`

  Holds the style: HiddenPrompt, VisiblePrompt, ErrorMessage or
  InfoMessage.
- `Text *const u8`

  Holds the NUL-terminated text.

#### `NativeResponse`

The answer a conversation gives one message, laid out as
`struct pam_response`. libpam frees `Text` with `free`.

```foundation
struct NativeResponse
```

Fields:

- `Text *u8`

  Holds the NUL-terminated answer, or null for a message that asks
  nothing.
- `Code i32`

  Holds a code libpam does not read; always 0.

#### `Prompt`

What PAM says while a user is being authenticated.

```foundation
struct Prompt
```

Fields:

- `Kind String`

  Tells what the text is: `secret` for a question whose answer must
  not show, `visible` for one whose answer may, `info` and `error`
  for something to tell the user, `done` when the user is
  authenticated, `failed` when not.
- `Text String`

  Holds the question or the message; for `failed`, what PAM said.
- `Code i32`

  Holds the status of PAM for `failed`.

#### `ScriptState`

The state of a transaction started by `Start`, laid out for the
conversation libpam calls.

```foundation
struct ScriptState
```

Fields:

- `Conversation NativeConversation`

  Holds the conversation libpam calls; its data is this state.
- `Handle *void`

  Holds the handle of the transaction.
- `Answers *u8`

  Holds the answers, each before a NUL.
- `AnswersLength u64`

  Holds the number of bytes at `Answers`.
- `Offset u64`

  Holds the offset of the next answer.
- `Shown *u8`

  Holds the messages shown, NUL-terminated.
- `ShownLength u64`

  Holds the number of bytes at `Shown` before its NUL.
- `Last i32`

  Holds the status of the last step.

#### `Transaction`

An application's PAM transaction whose prompts are answered, in order,
from a list given at the start. It ends when dropped.

```foundation
struct Transaction
```

##### Methods

###### `Authenticate`

Runs pam_authenticate.

```foundation
fn Authenticate(self, flags i32) i32
```

###### `CheckAccount`

Runs pam_acct_mgmt.

```foundation
fn CheckAccount(self, flags i32) i32
```

###### `CloseSession`

Runs pam_close_session.

```foundation
fn CloseSession(self, flags i32) i32
```

###### `Handle`

Returns the handle the modules of this transaction receive.

```foundation
fn Handle(self) Handle
```

###### `OpenSession`

Runs pam_open_session.

```foundation
fn OpenSession(self, flags i32) i32
```

###### `SetCredentials`

Runs pam_setcred.

```foundation
fn SetCredentials(self, flags i32) i32
```

###### `Shown`

Returns what the modules showed, one message per line after the
digit of its style.

```foundation
fn Shown(self) String
```

### Functions

#### `Abort`

Tells that the transaction must stop: PAM_ABORT.

```foundation
fn Abort() i32
```

#### `AccountExpired`

Tells that the account has expired or is locked: PAM_ACCT_EXPIRED.

```foundation
fn AccountExpired() i32
```

#### `Arguments`

Returns the arguments a module entry point receives, as the service
file lists them.

SAFETY: `count` and `values` must be the argc and argv libpam passed to
the entry point, used during that call.

```foundation
fn Arguments(count i32, values *const *const u8) List
```

#### `AuthError`

Tells that authentication failed: PAM_AUTH_ERR.

```foundation
fn AuthError() i32
```

#### `AuthInfoUnavailable`

Tells that what authentication needs cannot be reached:
PAM_AUTHINFO_UNAVAIL.

```foundation
fn AuthInfoUnavailable() i32
```

#### `BufferError`

Tells that memory ran out: PAM_BUF_ERR.

```foundation
fn BufferError() i32
```

#### `ConversationError`

Tells that the conversation failed: PAM_CONV_ERR.

```foundation
fn ConversationError() i32
```

#### `CredentialError`

Tells that credentials could not be set: PAM_CRED_ERR.

```foundation
fn CredentialError() i32
```

#### `DeleteCredentials`

Names the pam_setcred flag that deletes the credentials of the user:
PAM_DELETE_CRED.

```foundation
fn DeleteCredentials() i32
```

#### `ErrorMessage`

Names the message style of an error: PAM_ERROR_MSG.

```foundation
fn ErrorMessage() i32
```

#### `EstablishCredentials`

Names the pam_setcred flag that establishes the credentials of the
user: PAM_ESTABLISH_CRED.

```foundation
fn EstablishCredentials() i32
```

#### `HandleOf`

Wraps the handle a module entry point receives.

SAFETY: `raw` must be the pam_handle_t libpam passed to the entry point,
and the result must not outlive that call.

```foundation
fn HandleOf(raw *void) Handle
```

#### `HasArgument`

Tells whether `name` is among the module arguments.

```foundation
fn HasArgument(arguments List, name String) bool
```

#### `HiddenPrompt`

Names the prompt style whose answer is not shown: PAM_PROMPT_ECHO_OFF.

```foundation
fn HiddenPrompt() i32
```

#### `Ignore`

Asks libpam to leave this module out of the verdict: PAM_IGNORE.

```foundation
fn Ignore() i32
```

#### `InfoMessage`

Names the message style of plain information: PAM_TEXT_INFO.

```foundation
fn InfoMessage() i32
```

#### `MaxTries`

Tells that too many attempts were made: PAM_MAXTRIES.

```foundation
fn MaxTries() i32
```

#### `NewTokenRequired`

Tells that the new password must be set first: PAM_NEW_AUTHTOK_REQD.

```foundation
fn NewTokenRequired() i32
```

#### `NoLogin`

Returns a login that holds nothing, to stand where none was started.

```foundation
fn NoLogin() Login
```

#### `NoModuleData`

Tells that no data is kept under the name asked for: PAM_NO_MODULE_DATA.

```foundation
fn NoModuleData() i32
```

#### `OpenLogin`

Starts a transaction for a user nobody is asked about, for a session
that starts without a login.

```foundation
fn OpenLogin(serviceName String, user String, directory String) Login
```

#### `PermissionDenied`

Tells that access is refused: PAM_PERM_DENIED.

```foundation
fn PermissionDenied() i32
```

#### `ServiceError`

Tells that the service is misconfigured: PAM_SERVICE_ERR.

```foundation
fn ServiceError() i32
```

#### `SessionError`

Tells that a session could not be set up: PAM_SESSION_ERR.

```foundation
fn SessionError() i32
```

#### `Start`

Starts a transaction for a service and a user, reading the services
from `directory`, or from the system configuration when it is empty.

```foundation
fn Start(serviceName String, user String, answers List, directory String) Result<own Transaction, i32>
```

#### `StartLogin`

Starts authenticating a user for a service, reading the service files
from `directory`, or from the system configuration when it is empty.
What PAM asks comes through `Next`.

```foundation
fn StartLogin(serviceName String, user String, directory String) Login
```

#### `Success`

Tells that a step succeeded: PAM_SUCCESS.

```foundation
fn Success() i32
```

#### `SystemError`

Tells that the system failed: PAM_SYSTEM_ERR.

```foundation
fn SystemError() i32
```

#### `UserUnknown`

Tells that the user is not known: PAM_USER_UNKNOWN.

```foundation
fn UserUnknown() i32
```

#### `VisiblePrompt`

Names the prompt style whose answer is shown: PAM_PROMPT_ECHO_ON.

```foundation
fn VisiblePrompt() i32
```
