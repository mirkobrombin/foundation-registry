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

#### `ErrorMessage`

Names the message style of an error: PAM_ERROR_MSG.

```foundation
fn ErrorMessage() i32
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
