# Foundation API Reference

## Package `sinty.media`

### Types

#### `MediaPlayback`

Plays one audio or video file through a GStreamer playbin.

The playback tracks position, duration, mute state and the tags of the
stream, including embedded cover art, and updates the position a few
times per second while it plays. Messages it posts go through the
application emitter; pass each event to Handle. Call Stop when the
playback is no longer shown.

```foundation
struct MediaPlayback
```

Fields:

- `Video VideoFrames`

  The video frames of the stream.
- `Uri String`

  The URI being played, or empty.
- `Playing bool`

  Whether the stream is playing.
- `HasVideo bool`

  Whether the stream has a video track, known once it is ready.
- `Ready bool`

  Whether tracks, duration and tags are known.
- `Duration i64`

  The duration in nanoseconds, or 0 when unknown.
- `Position i64`

  The position in nanoseconds.
- `Cover Option<Texture>`

  The cover art embedded in the tags, if any.
- `Title String`

  The title from the tags, or empty.
- `Artist String`

  The artist from the tags, or empty.
- `Album String`

  The album from the tags, or empty.
- `Loop bool`

  Restarts from the beginning when the end is reached.
- `Muted bool`

  Whether the audio is muted.
- `Volume f64`

  The linear volume between 0 and 1.

##### Methods

###### `Available`

Tells whether the pipeline could be created.

```foundation
fn Available(self) bool
```

###### `Handle`

Handles a message the playback posted; reports what changed, or
nothing when the message belongs to someone else.

```foundation
fn Handle(&self, event Event) Option<PlaybackChange>
```

###### `Open`

Opens a file or stream; without autoplay the first frame is shown and
playback waits for Play.

```foundation
fn Open(&self, uri String, autoplay bool) void
```

###### `Pause`

Pauses playback.

```foundation
fn Pause(&self) void
```

###### `Play`

Starts or resumes playback.

```foundation
fn Play(&self) void
```

###### `Seek`

Seeks to a position in nanoseconds; accurate lands on the exact frame
instead of the nearest key frame.

```foundation
fn Seek(&self, target i64, accurate bool) void
```

###### `SeekFraction`

Seeks to a fraction between 0 and 1 of the duration.

```foundation
fn SeekFraction(&self, fraction f64, accurate bool) void
```

###### `SetMuted`

Mutes or unmutes the audio.

```foundation
fn SetMuted(&self, muted bool) void
```

###### `SetVolume`

Sets the linear volume, kept between 0 and 1.

```foundation
fn SetVolume(&self, volume f64) void
```

###### `Stop`

Stops playback and releases the stream.

```foundation
fn Stop(&self) void
```

###### `Toggle`

Toggles between playing and paused.

```foundation
fn Toggle(&self) void
```

#### `MediaView`

Shows a playback with compact bubble controls.

Video streams fill the view. Audio streams show the embedded cover art,
or the fallback icon when there is none, with the title and the artist
below it. The control row holds play and pause, the elapsed time, a
scrubber, the duration and a mute toggle.

```foundation
struct MediaView
```

Fields:

- `Root Box`

  The root widget.
- `Playback MediaPlayback`

  The playback shown by the view.

##### Methods

###### `Handle`

Handles a message for the view or its playback; reports what changed,
or nothing when the message belongs to someone else.

```foundation
fn Handle(&self, event Event) Option<PlaybackChange>
```

###### `Open`

Opens a file or stream.

```foundation
fn Open(&self, uri String, autoplay bool) void
```

###### `SetFallbackIcon`

Sets the icon drawn for audio without cover art.

```foundation
fn SetFallbackIcon(&self, $icon Option<Icon>) void
```

#### `PlaybackChange`

Tells what a handled message changed.

```foundation
struct PlaybackChange
```

Fields:

- `State bool`

  Playing, paused or mute state changed.
- `Progress bool`

  The position or the duration changed.
- `Stage bool`

  The stream became ready or its kind is now known.
- `Details bool`

  The title, artist, album or cover changed.
- `Finished bool`

  The end of the stream was reached.
- `Failure String`

  Holds a readable message when the stream cannot be played.

#### `VideoFrames`

Shows the video frames of a pipeline in a picture.

Frames reach an app sink as RGBA and are taken on the main loop, about
once per display refresh while playing, so no frame is handled on a
GStreamer thread.

```foundation
struct VideoFrames
```

Fields:

- `Picture Picture`

  The picture showing the frames.
- `Sink Element`

  The element to use as video sink; it wraps null when GStreamer lacks
  videoconvert or appsink.

##### Methods

###### `Clear`

Removes the shown frame.

```foundation
fn Clear(&self) void
```

###### `HasFrame`

Tells whether a frame was shown since the last clear.

```foundation
fn HasFrame(self) bool
```

###### `ShowPreroll`

Shows the frame a paused pipeline prepared, such as after a seek.

```foundation
fn ShowPreroll(self) void
```

###### `Start`

Starts taking frames as they arrive.

```foundation
fn Start(&self) void
```

###### `Stop`

Stops taking frames; the last one stays shown.

```foundation
fn Stop(&self) void
```

### Functions

#### `FormatTime`

Formats a time in nanoseconds as m:ss, or h:mm:ss from one hour.

```foundation
fn FormatTime(nanoseconds i64) String
```

#### `Fraction`

Returns how far a position is into a duration, from 0 to 1.

```foundation
fn Fraction(position i64, duration i64) f64
```

#### `MediaViewCodeCount`

Counts the messages a media view posts from its base code, its playback
included.

```foundation
fn MediaViewCodeCount() u64
```

#### `NewMediaPlayback`

Creates a playback; its messages are posted from base through base plus
PlaybackCodeCount.

```foundation
fn NewMediaPlayback(emitter Emitter, base u64) MediaPlayback
```

#### `NewMediaView`

Creates a media view and its playback; its messages are posted from base
through base plus MediaViewCodeCount.

```foundation
fn NewMediaView(emitter Emitter, base u64) MediaView
```

#### `NewVideoFrames`

Creates a picture and the video sink that feeds it.

```foundation
fn NewVideoFrames() VideoFrames
```

#### `PlaybackCodeCount`

Counts the messages a playback posts from its base code.

```foundation
fn PlaybackCodeCount() u64
```
