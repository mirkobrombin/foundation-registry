# Foundation API Reference

## Package `foundation.registry`

### Types

#### `Registry`

```foundation
service Registry
```

##### Methods

###### `Authorized`

```foundation
fn Authorized(self, $authorization Option<String>) bool
```

###### `Checkpoint`

```foundation
fn Checkpoint(self) Result<checkpoint, registryError>
```

###### `Commit`

```foundation
fn Commit(self, id String) Result<release, registryError>
```

###### `DefineFile`

```foundation
fn DefineFile(self, id String, index u64, body String) Result<packageFile, registryError>
```

###### `Documentation`

```foundation
fn Documentation(self, name String, version String) Result<String, registryError>
```

###### `File`

```foundation
fn File(self, name String, version String, relative String) Result<own Bytes, registryError>
```

###### `Files`

```foundation
fn Files(self, name String, version String) Result<String, registryError>
```

###### `Find`

```foundation
fn Find(self, name String, version String) Result<release, registryError>
```

###### `LogEntry`

```foundation
fn LogEntry(self, sequence u64) Result<String, registryError>
```

###### `New`

```foundation
ctor New()
```

###### `PutChunk`

```foundation
fn PutChunk(self, id String, fileIndex u64, chunkIndex u64, body String) Result<void, registryError>
```

###### `Ready`

```foundation
fn Ready(self) Result<void, registryError>
```

###### `Search`

```foundation
fn Search(self, query String) Result<String, registryError>
```

###### `Start`

```foundation
fn Start(self, body String) Result<session, registryError>
```

###### `Versions`

```foundation
fn Versions(self, name String) Result<String, registryError>
```

### Functions

#### `CommitPublication`

```foundation
@Route(...) fn CommitPublication(@Header(...) $authorization Option<String>, @Path(...) sessionID String, @Inject() registry Registry) Response
```

#### `DefinePublicationFile`

```foundation
@Route(...) fn DefinePublicationFile(@Header(...) $authorization Option<String>, @Path(...) sessionID String, @Path(...) index u64, @Body() body String, @Inject() registry Registry) Response
```

#### `GetCheckpoint`

```foundation
@Route(...) fn GetCheckpoint(@Inject() registry Registry) Response
```

#### `GetLogEntry`

```foundation
@Route(...) fn GetLogEntry(@Path(...) sequence u64, @Inject() registry Registry) Response
```

#### `GetPackageVersions`

```foundation
@Route(...) fn GetPackageVersions(@Path(...) name String, @Inject() registry Registry) Response
```

#### `GetRelease`

```foundation
@Route(...) fn GetRelease(@Path(...) name String, @Path(...) version String, @Inject() registry Registry) Response
```

#### `GetReleaseDocumentation`

```foundation
@Route(...) fn GetReleaseDocumentation(@Path(...) name String, @Path(...) version String, @Inject() registry Registry) Response
```

#### `GetReleaseFile`

```foundation
@Route(...) fn GetReleaseFile(@Path(...) name String, @Path(...) version String, @Path(...) file String, @Inject() registry Registry) Response
```

#### `GetReleaseFiles`

```foundation
@Route(...) fn GetReleaseFiles(@Path(...) name String, @Path(...) version String, @Inject() registry Registry) Response
```

#### `Health`

```foundation
@Route(...) fn Health() Response
```

#### `Ready`

```foundation
@Route(...) fn Ready(@Inject() registry Registry) Response
```

#### `SearchPackages`

```foundation
@Route(...) fn SearchPackages(@Query(...) query String, @Inject() registry Registry) Response
```

#### `StartPublication`

```foundation
@Route(...) fn StartPublication(@Header(...) $authorization Option<String>, @Body() body String, @Inject() registry Registry) Response
```

#### `UploadPublicationChunk`

```foundation
@Route(...) fn UploadPublicationChunk(@Header(...) $authorization Option<String>, @Path(...) sessionID String, @Path(...) fileIndex u64, @Path(...) chunkIndex u64, @Body() body String, @Inject() registry Registry) Response
```
