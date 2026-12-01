# Foundation API Reference

## Package `xdg`

### Functions

#### `CacheHome`

Returns where the user's cache lives: `XDG_CACHE_HOME`, or `~/.cache`.

```foundation
fn CacheHome() String
```

#### `ConfigDirectories`

Lists the system configuration directories, most important first:
`XDG_CONFIG_DIRS`, or `/etc/xdg`.

```foundation
fn ConfigDirectories() List
```

#### `ConfigHome`

Returns where the user's configuration lives: `XDG_CONFIG_HOME`, or
`~/.config`.

```foundation
fn ConfigHome() String
```

#### `DataDirectories`

Lists the system data directories, most important first:
`XDG_DATA_DIRS`, or `/usr/local/share/` and `/usr/share/`.

```foundation
fn DataDirectories() List
```

#### `DataHome`

Returns where the user's data lives: `XDG_DATA_HOME`, or
`~/.local/share`.

```foundation
fn DataHome() String
```

#### `Home`

Returns the home directory: `HOME` when it is set, otherwise the one
the user database gives the user running this process.

```foundation
fn Home() String
```

#### `RuntimeDirectory`

Returns the user's runtime directory: `XDG_RUNTIME_DIR`, or the cache
directory when it is not set, as GLib does.

```foundation
fn RuntimeDirectory() String
```

#### `StateHome`

Returns where the user's state lives: `XDG_STATE_HOME`, or
`~/.local/state`.

```foundation
fn StateHome() String
```
