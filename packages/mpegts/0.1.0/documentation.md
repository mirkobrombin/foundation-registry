# Foundation API Reference

## Package `mpegts`

### Types

#### `Muxer`

Writes H.264 access units as one MPEG transport stream program.

```foundation
struct Muxer
```

##### Methods

###### `H264`

Writes one access unit in Annex B form as transport packets.
`timestamp` counts 90 kHz ticks and becomes the clock reference;
the unit is presented `delay` ticks later. The program tables
come before the first unit and before every key frame, and an
access unit delimiter is added when the unit starts without one.

```foundation
fn H264(&self, unit Bytes, timestamp u64) own Bytes
```

### Functions

#### `NewMuxer`

Makes a muxer that presents every unit `delay` 90 kHz ticks after its
clock reference.

```foundation
fn NewMuxer(delay u64) own Muxer
```

#### `VideoPid`

The packet identifier of the video stream.

```foundation
fn VideoPid() u64
```
