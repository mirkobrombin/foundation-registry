# Foundation API Reference

## Package `sit.gio`

### Types

#### `AppInfo`

/ GDesktopAppInfo: a desktop entry loaded from a .desktop file, with the fields GIO reads.

```foundation
struct AppInfo
```

##### Methods

###### `AddSupportsType`

/ g_app_info_add_supports_type.

```foundation
fn AddSupportsType(self, contentType String) Result<void, GioError>
```

###### `GetActionName`

/ g_desktop_app_info_get_action_name.

```foundation
fn GetActionName(self, actionName String) String
```

###### `GetBoolean`

/ g_desktop_app_info_get_boolean.

```foundation
fn GetBoolean(self, key String) bool
```

###### `GetCategories`

/ g_desktop_app_info_get_categories.

```foundation
fn GetCategories(self) Option<String>
```

###### `GetCommandline`

/ g_app_info_get_commandline.

```foundation
fn GetCommandline(self) Option<String>
```

###### `GetDescription`

/ g_app_info_get_description: the Comment key.

```foundation
fn GetDescription(self) Option<String>
```

###### `GetDisplayName`

/ g_app_info_get_display_name.

```foundation
fn GetDisplayName(self) String
```

###### `GetExecutable`

/ g_app_info_get_executable.

```foundation
fn GetExecutable(self) Option<String>
```

###### `GetFilename`

/ g_desktop_app_info_get_filename.

```foundation
fn GetFilename(self) Option<String>
```

###### `GetGenericName`

/ g_desktop_app_info_get_generic_name.

```foundation
fn GetGenericName(self) Option<String>
```

###### `GetIcon`

/ g_app_info_get_icon.

```foundation
fn GetIcon(self) Option<Icon>
```

###### `GetId`

/ g_app_info_get_id.

```foundation
fn GetId(self) Option<String>
```

###### `GetIsHidden`

/ g_desktop_app_info_get_is_hidden.

```foundation
fn GetIsHidden(self) bool
```

###### `GetKeywords`

/ g_desktop_app_info_get_keywords.

```foundation
fn GetKeywords(self) Option<Vec<String>>
```

###### `GetLocaleString`

/ g_desktop_app_info_get_locale_string.

```foundation
fn GetLocaleString(self, key String) Option<String>
```

###### `GetName`

/ g_app_info_get_name: "Unnamed" when the entry has no Name.

```foundation
fn GetName(self) String
```

###### `GetNodisplay`

/ g_desktop_app_info_get_nodisplay.

```foundation
fn GetNodisplay(self) bool
```

###### `GetShowIn`

/ g_desktop_app_info_get_show_in, with desktop_env none standing for XDG_CURRENT_DESKTOP.

```foundation
fn GetShowIn(self, desktopEnv Option<String>) bool
```

###### `GetStartupWMClass`

/ g_desktop_app_info_get_startup_wm_class.

```foundation
fn GetStartupWMClass(self) Option<String>
```

###### `GetStartupWmClass`

/ g_desktop_app_info_get_startup_wm_class: the StartupWMClass key.

```foundation
fn GetStartupWmClass(self) Option<String>
```

###### `GetString`

/ g_desktop_app_info_get_string.

```foundation
fn GetString(self, key String) Option<String>
```

###### `HasAction`

/ Whether actionName appears in the Actions key.

```foundation
fn HasAction(self, actionName String) bool
```

###### `HasKey`

/ g_desktop_app_info_has_key.

```foundation
fn HasKey(self, key String) bool
```

###### `Launch`

/ g_app_info_launch: launches the given URIs with a null context.

```foundation
fn Launch(self, uris Vec<String>) Result<void, GioError>
```

###### `LaunchAction`

/ g_desktop_app_info_launch_action.

```foundation
fn LaunchAction(self, actionName String, context AppLaunchContext) void
```

###### `LaunchUris`

/ g_app_info_launch_uris.

```foundation
fn LaunchUris(self, uris Vec<String>, context AppLaunchContext) Result<void, GioError>
```

###### `LaunchUrisAsManager`

/ g_desktop_app_info_launch_uris_as_manager.

```foundation
fn LaunchUrisAsManager(self, uris Vec<String>, context AppLaunchContext, spawnFlags u32, $userSetup Option<fn() void>, $pidCallback Option<fn($AppInfo, i32) void>) Result<void, GioError>
```

###### `ListActions`

/ g_desktop_app_info_list_actions.

```foundation
fn ListActions(self) Vec<String>
```

###### `RemoveSupportsType`

/ g_app_info_remove_supports_type.

```foundation
fn RemoveSupportsType(self, contentType String) Result<void, GioError>
```

###### `SetAsDefaultForType`

/ g_app_info_set_as_default_for_type.

```foundation
fn SetAsDefaultForType(self, contentType String) Result<void, GioError>
```

###### `SetAsLastUsedForType`

/ g_app_info_set_as_last_used_for_type.

```foundation
fn SetAsLastUsedForType(self, contentType String) Result<void, GioError>
```

###### `ShouldShow`

/ g_app_info_should_show.

```foundation
fn ShouldShow(self) bool
```

###### `SupportsFiles`

/ g_app_info_supports_files.

```foundation
fn SupportsFiles(self) bool
```

###### `SupportsUris`

/ g_app_info_supports_uris.

```foundation
fn SupportsUris(self) bool
```

#### `AppInfoMonitor`

/ GAppInfoMonitor: announces that the installed applications changed.

```foundation
struct AppInfoMonitor
```

##### Methods

###### `Disconnect`

/ g_signal_handler_disconnect for a changed handler.

```foundation
fn Disconnect(self, id u64) void
```

###### `OnChanged`

/ The changed signal.

```foundation
fn OnChanged(self, $handler fn() void) u64
```

#### `AppLaunchContext`

/ GAppLaunchContext: environment overrides, launch signals and the subclass hooks of GdkAppLaunchContext.

```foundation
struct AppLaunchContext
```

##### Methods

###### `GetDesktop`

/ gdk_app_launch_context_get_desktop.

```foundation
fn GetDesktop(self) i32
```

###### `GetDisplayName`

/ g_app_launch_context_get_display.

```foundation
fn GetDisplayName(self, info Option<AppInfo>, files Vec<String>) Option<String>
```

###### `GetEnvironment`

/ g_app_launch_context_get_environment.

```foundation
fn GetEnvironment(self) Vec<String>
```

###### `GetIcon`

/ gdk_app_launch_context_get_icon.

```foundation
fn GetIcon(self) Option<Icon>
```

###### `GetIconName`

/ gdk_app_launch_context_get_icon_name.

```foundation
fn GetIconName(self) Option<String>
```

###### `GetTimestamp`

/ gdk_app_launch_context_get_timestamp.

```foundation
fn GetTimestamp(self) u32
```

###### `LaunchFailed`

/ g_app_launch_context_launch_failed: emits launch-failed.

```foundation
fn LaunchFailed(self, startupNotifyId String) void
```

###### `OnLaunchFailed`

/ Connects the launch-failed handler; only the last handler is kept.

```foundation
fn OnLaunchFailed(&self, $handler fn(String) void) void
```

###### `OnLaunchStarted`

/ Connects the launch-started handler; only the last handler is kept.

```foundation
fn OnLaunchStarted(&self, $handler fn($AppInfo, $Option<LaunchPlatformData>) void) void
```

###### `OnLaunched`

/ Connects the launched handler; only the last handler is kept.

```foundation
fn OnLaunched(&self, $handler fn($AppInfo, $Option<LaunchPlatformData>) void) void
```

###### `SetDesktop`

/ gdk_app_launch_context_set_desktop.

```foundation
fn SetDesktop(&self, desktop i32) void
```

###### `SetDisplayNameProvider`

/ Installs the get_display vfunc used by GdkAppLaunchContext.

```foundation
fn SetDisplayNameProvider(&self, $provider fn() String) void
```

###### `SetIcon`

/ gdk_app_launch_context_set_icon.

```foundation
fn SetIcon(&self, $icon Icon) void
```

###### `SetIconName`

/ gdk_app_launch_context_set_icon_name.

```foundation
fn SetIconName(&self, iconName String) void
```

###### `SetStartupNotifyIdProvider`

/ Installs the get_startup_notify_id vfunc used by GdkAppLaunchContext.

```foundation
fn SetStartupNotifyIdProvider(&self, $provider fn() Option<String>) void
```

###### `SetTimestamp`

/ gdk_app_launch_context_set_timestamp.

```foundation
fn SetTimestamp(&self, timestamp u32) void
```

###### `Setenv`

/ g_app_launch_context_setenv.

```foundation
fn Setenv(&self, variable String, value String) void
```

###### `StartupNotifyId`

/ g_app_launch_context_get_startup_notify_id.

```foundation
fn StartupNotifyId(self, info Option<AppInfo>, files Vec<String>) Option<String>
```

###### `Unsetenv`

/ g_app_launch_context_unsetenv.

```foundation
fn Unsetenv(&self, variable String) void
```

#### `Application`

```foundation
struct Application
```

Implements: `IsObject`.

##### Methods

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Pointer`

```foundation
fn Pointer(self) *void
```

#### `AsciiDouble`

/ The outcome of g_ascii_strtod: the number, the byte offset of endptr and the errno it set.

```foundation
struct AsciiDouble
```

Fields:

- `Value f64`
- `End u64`
- `Errno i32`

#### `AsciiNumber`

/ The outcome of g_ascii_strtoll and g_ascii_strtoull: the number, the byte offset of endptr and the errno they set.

```foundation
struct AsciiNumber
```

Fields:

- `Value i64`
- `Unsigned u64`
- `End u64`
- `Errno i32`

#### `Cancellable`

```foundation
struct Cancellable
```

Implements: `IsCancellable`.

##### Methods

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Pointer`

```foundation
fn Pointer(self) *void
```

#### `Checksum`

/ GChecksum: an incremental digest. The first GetString or GetDigest closes it; Update is then ignored
/ until Reset.

```foundation
struct Checksum
```

##### Methods

###### `Copy`

/ g_checksum_copy: an independent checksum with the same input so far.

```foundation
fn Copy(self) Checksum
```

###### `GetDigest`

/ g_checksum_get_digest: the raw digest, ChecksumTypeGetLength bytes; closes the checksum.

```foundation
fn GetDigest(&self) own Bytes
```

###### `GetString`

/ g_checksum_get_string: the digest in lowercase hexadecimal; closes the checksum.

```foundation
fn GetString(&self) String
```

###### `Reset`

/ g_checksum_reset: back to the empty input, open again.

```foundation
fn Reset(&self) void
```

###### `Update`

/ g_checksum_update: feeds data; ignored once the checksum is closed.

```foundation
fn Update(&self, data Bytes) void
```

###### `UpdateRaw`

/ g_checksum_update over length raw bytes, without a copy; ignored once the checksum is closed.
SAFETY: data must be readable for length bytes during the call.

```foundation
fn UpdateRaw(&self, data *const u8, length u64) void
```

###### `UpdateText`

/ g_checksum_update over the UTF-8 bytes of value, as with a length of -1.

```foundation
fn UpdateText(&self, value String) void
```

#### `ContentTypeGuessResult`

/ The result of g_content_type_guess: the type and whether it is a guess.

```foundation
struct ContentTypeGuessResult
```

Fields:

- `Mime String`
- `Uncertain bool`

#### `DBusAnnotationInfo`

/ GDBusAnnotationInfo; an absent array is the NULL array of GLib, which generate_xml writes differently.

```foundation
struct DBusAnnotationInfo
```

Fields:

- `Key String`
- `Value String`
- `Annotations Option<Vec<DBusAnnotationInfo>>`

#### `DBusArgInfo`

/ GDBusArgInfo.

```foundation
struct DBusArgInfo
```

Fields:

- `Name Option<String>`
- `Signature String`
- `Annotations Option<Vec<DBusAnnotationInfo>>`

#### `DBusInterfaceInfo`

/ GDBusInterfaceInfo.

```foundation
struct DBusInterfaceInfo
```

Fields:

- `Name String`
- `Methods Option<Vec<DBusMethodInfo>>`
- `Signals Option<Vec<DBusSignalInfo>>`
- `Properties Option<Vec<DBusPropertyInfo>>`
- `Annotations Option<Vec<DBusAnnotationInfo>>`

##### Methods

###### `GenerateXml`

/ g_dbus_interface_info_generate_xml.

```foundation
fn GenerateXml(self, indent u32, &builder Builder) void
```

###### `LookupMethod`

/ g_dbus_interface_info_lookup_method: the index of the method named name.

```foundation
fn LookupMethod(self, name String) Option<i32>
```

###### `LookupProperty`

/ g_dbus_interface_info_lookup_property: the index of the property named name.

```foundation
fn LookupProperty(self, name String) Option<i32>
```

###### `LookupSignal`

/ g_dbus_interface_info_lookup_signal: the index of the signal named name.

```foundation
fn LookupSignal(self, name String) Option<i32>
```

#### `DBusMethodInfo`

/ GDBusMethodInfo.

```foundation
struct DBusMethodInfo
```

Fields:

- `Name String`
- `InArgs Option<Vec<DBusArgInfo>>`
- `OutArgs Option<Vec<DBusArgInfo>>`
- `Annotations Option<Vec<DBusAnnotationInfo>>`

#### `DBusNodeInfo`

/ GDBusNodeInfo.

```foundation
struct DBusNodeInfo
```

Fields:

- `Path Option<String>`
- `Interfaces Option<Vec<DBusInterfaceInfo>>`
- `Nodes Option<Vec<DBusNodeInfo>>`
- `Annotations Option<Vec<DBusAnnotationInfo>>`

##### Methods

###### `GenerateXml`

/ g_dbus_node_info_generate_xml.

```foundation
fn GenerateXml(self, indent u32, &builder Builder) void
```

###### `LookupInterface`

/ g_dbus_node_info_lookup_interface: the index of the interface named name.

```foundation
fn LookupInterface(self, name String) Option<i32>
```

#### `DBusPropertyInfo`

/ GDBusPropertyInfo.

```foundation
struct DBusPropertyInfo
```

Fields:

- `Name String`
- `Signature String`
- `Flags u32`
- `Annotations Option<Vec<DBusAnnotationInfo>>`

#### `DBusSignalInfo`

/ GDBusSignalInfo.

```foundation
struct DBusSignalInfo
```

Fields:

- `Name String`
- `Args Option<Vec<DBusArgInfo>>`
- `Annotations Option<Vec<DBusAnnotationInfo>>`

#### `DateTime`

/ GDateTime: a day counted from 0001-01-01 and the microseconds into it, local to an interval of a zone.

```foundation
struct DateTime
```

Implements: `Cloner<DateTime>`.

##### Methods

###### `Add`

/ g_date_time_add.

```foundation
fn Add(self, timespan i64) Option<DateTime>
```

###### `AddDays`

/ g_date_time_add_days.

```foundation
fn AddDays(self, days i32) Option<DateTime>
```

###### `AddFull`

/ g_date_time_add_full: years, months and days on the calendar, then hours, minutes and seconds on the
/ clock.

```foundation
fn AddFull(self, years i32, months i32, days i32, hours i32, minutes i32, seconds f64) Option<DateTime>
```

###### `AddHours`

/ g_date_time_add_hours.

```foundation
fn AddHours(self, hours i32) Option<DateTime>
```

###### `AddMinutes`

/ g_date_time_add_minutes.

```foundation
fn AddMinutes(self, minutes i32) Option<DateTime>
```

###### `AddMonths`

/ g_date_time_add_months.

```foundation
fn AddMonths(self, months i32) Option<DateTime>
```

###### `AddSeconds`

/ g_date_time_add_seconds.

```foundation
fn AddSeconds(self, seconds f64) Option<DateTime>
```

###### `AddWeeks`

/ g_date_time_add_weeks.

```foundation
fn AddWeeks(self, weeks i32) Option<DateTime>
```

###### `AddYears`

/ g_date_time_add_years.

```foundation
fn AddYears(self, years i32) Option<DateTime>
```

###### `Clone`

```foundation
fn Clone(self) DateTime
```

###### `Compare`

/ g_date_time_compare: -1, 0 or 1.

```foundation
fn Compare(self, other DateTime) i32
```

###### `Difference`

/ g_date_time_difference: microseconds from begin to self.

```foundation
fn Difference(self, begin DateTime) i64
```

###### `Equal`

/ g_date_time_equal.

```foundation
fn Equal(self, other DateTime) bool
```

###### `Format`

/ g_date_time_format: strftime-like conversions with GLib's extensions, names from the LC_TIME locale;
/ None when the format is invalid or the locale data cannot be converted to UTF-8.

```foundation
fn Format(self, pattern String) Option<String>
```

###### `FormatIso8601`

/ g_date_time_format_iso8601.

```foundation
fn FormatIso8601(self) Option<String>
```

###### `GetDayOfMonth`

/ g_date_time_get_day_of_month.

```foundation
fn GetDayOfMonth(self) i32
```

###### `GetDayOfWeek`

/ g_date_time_get_day_of_week: Monday 1 to Sunday 7.

```foundation
fn GetDayOfWeek(self) i32
```

###### `GetDayOfYear`

/ g_date_time_get_day_of_year.

```foundation
fn GetDayOfYear(self) i32
```

###### `GetHour`

/ g_date_time_get_hour.

```foundation
fn GetHour(self) i32
```

###### `GetMicrosecond`

/ g_date_time_get_microsecond.

```foundation
fn GetMicrosecond(self) i32
```

###### `GetMinute`

/ g_date_time_get_minute.

```foundation
fn GetMinute(self) i32
```

###### `GetMonth`

/ g_date_time_get_month.

```foundation
fn GetMonth(self) i32
```

###### `GetSecond`

/ g_date_time_get_second.

```foundation
fn GetSecond(self) i32
```

###### `GetSeconds`

/ g_date_time_get_seconds.

```foundation
fn GetSeconds(self) f64
```

###### `GetTimezone`

/ g_date_time_get_timezone.

```foundation
fn GetTimezone(self) TimeZone
```

###### `GetTimezoneAbbreviation`

/ g_date_time_get_timezone_abbreviation.

```foundation
fn GetTimezoneAbbreviation(self) String
```

###### `GetUtcOffset`

/ g_date_time_get_utc_offset: microseconds east of UTC.

```foundation
fn GetUtcOffset(self) i64
```

###### `GetWeekNumberingYear`

/ g_date_time_get_week_numbering_year.

```foundation
fn GetWeekNumberingYear(self) i32
```

###### `GetWeekOfYear`

/ g_date_time_get_week_of_year.

```foundation
fn GetWeekOfYear(self) i32
```

###### `GetYear`

/ g_date_time_get_year.

```foundation
fn GetYear(self) i32
```

###### `GetYmd`

/ g_date_time_get_ymd.

```foundation
fn GetYmd(self) DateTimeYmd
```

###### `Hash`

/ g_date_time_hash.

```foundation
fn Hash(self) u32
```

###### `IsDaylightSavings`

/ g_date_time_is_daylight_savings.

```foundation
fn IsDaylightSavings(self) bool
```

###### `ToLocal`

/ g_date_time_to_local.

```foundation
fn ToLocal(self) Option<DateTime>
```

###### `ToTimezone`

/ g_date_time_to_timezone.

```foundation
fn ToTimezone(self, tz TimeZone) Option<DateTime>
```

###### `ToUnix`

/ g_date_time_to_unix.

```foundation
fn ToUnix(self) i64
```

###### `ToUnixUsec`

/ g_date_time_to_unix_usec.

```foundation
fn ToUnixUsec(self) i64
```

###### `ToUtc`

/ g_date_time_to_utc.

```foundation
fn ToUtc(self) Option<DateTime>
```

#### `DateTimeYmd`

/ The year, month and day of a DateTime.

```foundation
struct DateTimeYmd
```

Fields:

- `Year i32`
- `Month i32`
- `Day i32`

#### `FileContentInfo`

/ The content-type side of g_file_query_info.

```foundation
struct FileContentInfo
```

Fields:

- `Content String`
- `FastContent String`
- `Icon Icon`
- `Symbolic Icon`

#### `FileMonitor`

/ A GFileMonitor on a local path; events stop after Cancel.

```foundation
struct FileMonitor
```

##### Methods

###### `Cancel`

/ g_file_monitor_cancel.

```foundation
fn Cancel(self) void
```

#### `FilenameFromUriResult`

/ The path and the host that g_filename_from_uri returns.

```foundation
struct FilenameFromUriResult
```

Fields:

- `Filename String`
- `Hostname Option<String>`

#### `FilesystemInfo`

/ The filesystem::size, filesystem::free and filesystem::used attributes of a local file.

```foundation
struct FilesystemInfo
```

Fields:

- `Size u64`
- `Free u64`
- `Used u64`
- `HasSize bool`
- `Type String`

  / The filesystem::type attribute, or "" when GIO has no name for it.

#### `GioError`

/ A GError: its domain, code and message.

```foundation
struct GioError
```

Fields:

- `Domain ErrorDomain`

  / Names the GError domain.
- `Code i32`

  / Holds the numeric error code inside the domain.
- `Message String`

  / Holds the message GLib sets on the error.

#### `LaunchPlatformData`

/ The platform data GAppLaunchContext passes to the launch-started and launched signals.

```foundation
struct LaunchPlatformData
```

Fields:

- `HasPid bool`

  / Whether a pid entry is present.
- `Pid i32`

  / Holds the pid entry, 0 for a D-Bus activation.
- `HasStartupId bool`

  / Whether a startup-notification-id entry is present.
- `StartupId String`

  / Holds the startup notification id or activation token.

#### `ListStore`

```foundation
struct ListStore
```

Implements: `IsListStore`.

##### Methods

###### `IsNull`

```foundation
fn IsNull(self) bool
```

###### `Pointer`

```foundation
fn Pointer(self) *void
```

#### `MappedFile`

/ GMappedFile: a read-only private mapping of a file, released when dropped.

```foundation
struct MappedFile
```

##### Methods

###### `ByteAt`

/ The byte at index, or 0 past the end.

```foundation
fn ByteAt(self, index u64) u64
```

###### `Find`

/ The first offset at or after from where needle occurs, or -1.

```foundation
fn Find(self, needle Bytes, from u64) i64
```

###### `GetLength`

/ g_mapped_file_get_length.

```foundation
fn GetLength(self) u64
```

###### `Slice`

/ A copy of the bytes in [start, end).

```foundation
fn Slice(self, start u64, end u64) Result<own Bytes, Error>
```

#### `MarkupCollectSpec`

/ One attribute requested from g_markup_collect_attributes: its collect type and name.

```foundation
struct MarkupCollectSpec
```

Fields:

- `Type u32`
- `Name String`

#### `MarkupParseContext`

/ GMarkupParseContext: parses XML-like markup in chunks and reports elements, text and passthrough to a parser.

```foundation
struct MarkupParseContext<T>
```

Fields:

- `Data T`

  / The user data given to g_markup_parse_context_new.

##### Methods

###### `EndParse`

/ g_markup_parse_context_end_parse: reports an error when the document is incomplete.

```foundation
fn EndParse<T>(&self) Result<void, GioError>
```

###### `GetCharNumber`

/ The character of g_markup_parse_context_get_position.

```foundation
fn GetCharNumber<T>(self) i32
```

###### `GetElement`

/ g_markup_parse_context_get_element.

```foundation
fn GetElement<T>(self) Option<String>
```

###### `GetElementStack`

/ g_markup_parse_context_get_element_stack: the open elements, the current one first.

```foundation
fn GetElementStack<T>(self) Vec<String>
```

###### `GetLineNumber`

/ The line of g_markup_parse_context_get_position.

```foundation
fn GetLineNumber<T>(self) i32
```

###### `Parse`

/ g_markup_parse_context_parse: feeds one chunk of the document.

```foundation
fn Parse<T>(&self, chunk String) Result<void, GioError>
```

###### `Pop`

/ g_markup_parse_context_pop.

```foundation
fn Pop<T>(&self) void
```

###### `Push`

/ g_markup_parse_context_push.

```foundation
fn Push<T>(&self, $parser MarkupParser<T>) void
```

#### `MarkupParser`

/ GMarkupParser: the callbacks of a markup parse; they reach the user data through the context.

```foundation
struct MarkupParser<T>
```

Fields:

- `StartElement Option<fn(&MarkupParseContext<T>, $String, $Vec<String>, $Vec<String>) Result<void, GioError>>`
- `EndElement Option<fn(&MarkupParseContext<T>, $String) Result<void, GioError>>`
- `Text Option<fn(&MarkupParseContext<T>, $String) Result<void, GioError>>`
- `Passthrough Option<fn(&MarkupParseContext<T>, $String) Result<void, GioError>>`
- `Error Option<fn(&MarkupParseContext<T>, $GioError) GioError>`

#### `MimeDbState`

/ The process's MIME database: text databases and loaded caches.

```foundation
struct MimeDbState
```

#### `MimeGlobHash`

/ Glob hash over the text globs2/globs database.

```foundation
struct MimeGlobHash
```

#### `MimeMagic`

/ Text magic database.

```foundation
struct MimeMagic
```

#### `NativeIntPair`

/ A C layout pair of two ints for pipe and pid transfer.

```foundation
struct NativeIntPair
```

Fields:

- `First i32`
- `Second i32`

#### `Rand`

/ GRand: the Mersenne Twister MT19937 generator of GLib.

```foundation
struct Rand
```

##### Methods

###### `Double`

/ g_rand_double: uniform in [0, 1).

```foundation
fn Double(&self) f64
```

###### `DoubleRange`

/ g_rand_double_range: uniform in [begin, end).

```foundation
fn DoubleRange(&self, begin f64, end f64) f64
```

###### `Int`

/ g_rand_int: 32 random bits.

```foundation
fn Int(&self) u32
```

###### `IntRange`

/ g_rand_int_range: uniform in [begin, end).

```foundation
fn IntRange(&self, begin i32, end i32) i32
```

###### `SetSeed`

/ g_rand_set_seed.

```foundation
fn SetSeed(&self, seed u32) void
```

###### `SetSeedArray`

/ g_rand_set_seed_array.

```foundation
fn SetSeedArray(&self, seeds Vec<u32>) void
```

#### `Regex`

/ GRegex: a compiled pattern.

```foundation
struct Regex
```

##### Methods

###### `GetCaptureCount`

/ g_regex_get_capture_count.

```foundation
fn GetCaptureCount(self) i32
```

###### `GetPattern`

/ g_regex_get_pattern.

```foundation
fn GetPattern(self) String
```

###### `GroupNumber`

/ g_regex_get_string_number: the number of a named group, -1 when no group has that name.

```foundation
fn GroupNumber(self, name String) i32
```

###### `IsMatch`

/ g_regex_match_simple on the compiled pattern.

```foundation
fn IsMatch(self, subject String) bool
```

###### `Match`

/ g_regex_match: every match of the subject in order, positioned on the first one.

```foundation
fn Match(self, subject String) RegexMatch
```

###### `MatchAt`

/ g_regex_match_full from a byte offset: the first match starting at or after from.

```foundation
fn MatchAt(self, subject RegexSubject, from i32) Option<RegexHit>
```

###### `ReplaceLiteral`

/ g_regex_replace_literal: every match from startPosition on replaced by replacement taken as plain text.

```foundation
fn ReplaceLiteral(self, value String, startPosition i32, replacement String) Result<String, GioError>
```

#### `RegexHit`

/ One match found by Regex.MatchAt.

```foundation
struct RegexHit
```

##### Methods

###### `End`

```foundation
fn End(self) i32
```

###### `Span`

/ The offsets of a group: None outside the pattern, -1 and -1 when the group took no part.

```foundation
fn Span(self, group i32) Option<RegexSpan>
```

###### `Start`

```foundation
fn Start(self) i32
```

#### `RegexMatch`

/ GMatchInfo: the matches of a pattern against a subject and the current one.

```foundation
struct RegexMatch
```

##### Methods

###### `Fetch`

/ g_match_info_fetch: the text of a group, empty when the group took no part.

```foundation
fn Fetch(self, group i32) Option<String>
```

###### `FetchPos`

/ g_match_info_fetch_pos: None outside the pattern's groups or without a match.

```foundation
fn FetchPos(self, group i32) Option<RegexSpan>
```

###### `Matches`

/ g_match_info_matches.

```foundation
fn Matches(self) bool
```

###### `Next`

/ g_match_info_next: moves to the next match, false when there is none.

```foundation
fn Next(&self) Result<bool, GioError>
```

#### `RegexSpan`

/ Byte offsets of a match or of one of its groups; -1 for both when the group took no part.

```foundation
struct RegexSpan
```

Fields:

- `Start i32`
- `End i32`

#### `RegexSubject`

/ A text prepared once for many MatchAt searches.

```foundation
struct RegexSubject
```

#### `Settings`

/ GSettings: a view of one schema at one path of the settings backend.

```foundation
struct Settings
```

##### Methods

###### `Apply`

/ g_settings_apply: every held back write reaches the backend at once.

```foundation
fn Apply(self) void
```

###### `Close`

/ g_signal_handler_disconnect for a changed handler.
/ g_object_unref of the last reference: the object and every handler connected to it go.

```foundation
fn Close(self) void
```

###### `Delay`

/ g_settings_delay.

```foundation
fn Delay(self) void
```

###### `Disconnect`

```foundation
fn Disconnect(self, id u64) void
```

###### `GetBoolean`

/ g_settings_get_boolean.

```foundation
fn GetBoolean(self, key String) bool
```

###### `GetChild`

/ g_settings_get_child: the child schema at this object's path plus name and a slash.

```foundation
fn GetChild(self, name String) Settings
```

###### `GetDefaultValue`

/ g_settings_get_default_value.

```foundation
fn GetDefaultValue(self, key String) Option<Variant>
```

###### `GetDouble`

/ g_settings_get_double.

```foundation
fn GetDouble(self, key String) f64
```

###### `GetEnum`

/ g_settings_get_enum: the value of the nick stored, 0 for a key that is not an enum.

```foundation
fn GetEnum(self, key String) i32
```

###### `GetFlags`

/ g_settings_get_flags.

```foundation
fn GetFlags(self, key String) u32
```

###### `GetHasUnapplied`

/ g_settings_get_has_unapplied.

```foundation
fn GetHasUnapplied(self) bool
```

###### `GetInt`

/ g_settings_get_int.

```foundation
fn GetInt(self, key String) i32
```

###### `GetInt64`

/ g_settings_get_int64.

```foundation
fn GetInt64(self, key String) i64
```

###### `GetPath`

/ The path of this object.

```foundation
fn GetPath(self) String
```

###### `GetSchemaId`

/ The schema id of this object.

```foundation
fn GetSchemaId(self) String
```

###### `GetSettingsSchema`

/ The settings-schema property of the object.

```foundation
fn GetSettingsSchema(self) SettingsSchema
```

###### `GetString`

/ g_settings_get_string.

```foundation
fn GetString(self, key String) String
```

###### `GetStrv`

/ g_settings_get_strv.

```foundation
fn GetStrv(self, key String) List
```

###### `GetUint`

/ g_settings_get_uint.

```foundation
fn GetUint(self, key String) u32
```

###### `GetUint64`

/ g_settings_get_uint64.

```foundation
fn GetUint64(self, key String) u64
```

###### `GetUserValue`

/ g_settings_get_user_value: the value the user set, held back writes of a delay-mode object
/ first; nothing when the key is at its default.

```foundation
fn GetUserValue(self, key String) Option<Variant>
```

###### `GetValue`

/ g_settings_get_value.

```foundation
fn GetValue(self, key String) Variant
```

###### `HasUserValue`

/ Reports whether the user set a value for the key.

```foundation
fn HasUserValue(self, key String) bool
```

###### `IsWritable`

/ g_settings_is_writable.

```foundation
fn IsWritable(self, key String) bool
```

###### `ListChildren`

/ g_settings_list_children.

```foundation
fn ListChildren(self) List
```

###### `ListKeys`

/ g_settings_list_keys.

```foundation
fn ListKeys(self) List
```

###### `OnChanged`

/ The changed signal, for one key when detail names it, for every key when detail is empty.

```foundation
fn OnChanged(self, detail String, $handler fn(String) void) u64
```

###### `Reset`

/ g_settings_reset.

```foundation
fn Reset(self, key String) void
```

###### `Revert`

/ g_settings_revert: the held back writes are dropped and their keys announced again.

```foundation
fn Revert(self) void
```

###### `SetBoolean`

/ g_settings_set_boolean.

```foundation
fn SetBoolean(self, key String, value bool) bool
```

###### `SetDouble`

/ g_settings_set_double.

```foundation
fn SetDouble(self, key String, value f64) bool
```

###### `SetEnum`

/ g_settings_set_enum.

```foundation
fn SetEnum(self, key String, value i32) bool
```

###### `SetFlags`

/ g_settings_set_flags: false when a bit has no nick.

```foundation
fn SetFlags(self, key String, value u32) bool
```

###### `SetInt`

/ g_settings_set_int.

```foundation
fn SetInt(self, key String, value i32) bool
```

###### `SetInt64`

/ g_settings_set_int64.

```foundation
fn SetInt64(self, key String, value i64) bool
```

###### `SetString`

/ g_settings_set_string.

```foundation
fn SetString(self, key String, value String) bool
```

###### `SetStrv`

/ g_settings_set_strv.

```foundation
fn SetStrv(self, key String, values List) bool
```

###### `SetUint`

/ g_settings_set_uint.

```foundation
fn SetUint(self, key String, value u32) bool
```

###### `SetUint64`

/ g_settings_set_uint64.

```foundation
fn SetUint64(self, key String, value u64) bool
```

###### `SetValue`

/ g_settings_set_value: false when the key is unknown, locked, of another type or out of range.

```foundation
fn SetValue(self, key String, value Variant) bool
```

###### `Share`

```foundation
fn Share(self) Settings
```

#### `SettingsSchema`

/ GSettingsSchema: the keys, defaults and path of one schema, and the schemas it extends.

```foundation
struct SettingsSchema
```

Fields:

- `Id String`

##### Methods

###### `Copy`

/ g_settings_schema_ref: another handle on the tables the source keeps.

```foundation
fn Copy(self) SettingsSchema
```

###### `GetId`

/ g_settings_schema_get_id.

```foundation
fn GetId(self) String
```

###### `GetKey`

/ g_settings_schema_get_key.

```foundation
fn GetKey(self, name String) Option<SettingsSchemaKey>
```

###### `GetPath`

/ g_settings_schema_get_path: empty for a relocatable schema.

```foundation
fn GetPath(self) String
```

###### `HasKey`

/ g_settings_schema_has_key.

```foundation
fn HasKey(self, name String) bool
```

###### `ListChildren`

/ g_settings_schema_list_children: the child names, without their trailing slash.

```foundation
fn ListChildren(self) List
```

###### `ListKeys`

/ g_settings_schema_list_keys.

```foundation
fn ListKeys(self) List
```

#### `SettingsSchemaKey`

/ GSettingsSchemaKey.

```foundation
struct SettingsSchemaKey
```

Fields:

- `Name String`

##### Methods

###### `GetDefaultValue`

/ g_settings_schema_key_get_default_value: the per-desktop override for the first desktop of
/ XDG_CURRENT_DESKTOP that has one, else the schema default.

```foundation
fn GetDefaultValue(self) Variant
```

###### `GetDescription`

/ g_settings_schema_key_get_description.

```foundation
fn GetDescription(self) String
```

###### `GetName`

/ g_settings_schema_key_get_name.

```foundation
fn GetName(self) String
```

###### `GetRange`

/ g_settings_schema_key_get_range: ("type", @as []), ("enum", choices), ("flags", choices) or
/ ("range", (minimum, maximum)).

```foundation
fn GetRange(self) Variant
```

###### `GetSummary`

/ g_settings_schema_key_get_summary.

```foundation
fn GetSummary(self) String
```

###### `GetValueType`

/ g_settings_schema_key_get_value_type, as a type string.

```foundation
fn GetValueType(self) String
```

###### `RangeCheck`

/ g_settings_schema_key_range_check.

```foundation
fn RangeCheck(self, value Variant) bool
```

#### `SettingsSchemaSource`

/ GSettingsSchemaSource: the gschemas.compiled files of the schema directories, searched in order.

```foundation
struct SettingsSchemaSource
```

##### Methods

###### `ListSchemas`

/ g_settings_schema_source_list_schemas: the ids of every schema with a path, then of every
/ relocatable one, each once.

```foundation
fn ListSchemas(self) [2]List
```

###### `Lookup`

/ g_settings_schema_source_lookup: the first schema called id along the chain.

```foundation
fn Lookup(self, id String) Option<SettingsSchema>
```

#### `StatBuf`

/ GStatBuf: the fields of a file's status the callers read.

```foundation
struct StatBuf
```

Fields:

- `Mode u32`
- `Uid u32`
- `Gid u32`
- `Nlink u32`
- `Ino u64`
- `Size u64`
- `Dev u64`
- `Atime i64`
- `Mtime i64`
- `Ctime i64`
- `AtimeNsec u32`
- `MtimeNsec u32`
- `CtimeNsec u32`
- `Blocks u64`

#### `StrHashTable`

/ GHashTable created with g_str_hash and g_str_equal: string keys, any value, walked in the order
/ g_hash_table_foreach visits its buckets.

```foundation
struct StrHashTable<V>
```

##### Methods

###### `Contains`

/ g_hash_table_contains.

```foundation
fn Contains<V>(self, key String) bool
```

###### `Edit`

/ Changes the value of a key in place, when present.

```foundation
fn Edit<V>(&self, key String, change fn(&V) void) bool
```

###### `Insert`

/ g_hash_table_insert: a key already present keeps its slot and gets the new value.

```foundation
fn Insert<V>(&self, key String, $value V) void
```

###### `Keys`

/ The keys in g_hash_table_foreach order.

```foundation
fn Keys<V>(self) Vec<String>
```

###### `Len`

/ g_hash_table_size.

```foundation
fn Len<V>(self) i32
```

###### `Remove`

/ g_hash_table_remove: false when the key is absent.

```foundation
fn Remove<V>(&self, key String) bool
```

###### `RemoveAll`

/ g_hash_table_remove_all.

```foundation
fn RemoveAll<V>(&self) void
```

###### `Visit`

/ Reads the value of a key, when present.

```foundation
fn Visit<V>(self, key String, reader fn(V) void) bool
```

#### `ThemedIcon`

/ GThemedIcon: the requested names, the expanded names and the default fallbacks flag.

```foundation
struct ThemedIcon
```

##### Methods

###### `AppendName`

/ g_themed_icon_append_name.

```foundation
fn AppendName(&self, name String) void
```

###### `DefaultFallbacks`

/ Whether g_themed_icon_new_with_default_fallbacks set the flag.

```foundation
fn DefaultFallbacks(self) bool
```

###### `ExpandedAt`

/ An expanded name by index.

```foundation
fn ExpandedAt(self, index i32) String
```

###### `ExpandedCount`

/ The count of expanded names.

```foundation
fn ExpandedCount(self) i32
```

###### `Names`

/ g_themed_icon_get_names.

```foundation
fn Names(self) Vec<String>
```

###### `PrependName`

/ g_themed_icon_prepend_name.

```foundation
fn PrependName(&self, name String) void
```

###### `RequestedAt`

/ A requested name by index.

```foundation
fn RequestedAt(self, index i32) String
```

###### `RequestedCount`

/ The count of requested names.

```foundation
fn RequestedCount(self) i32
```

#### `TimeZone`

/ GTimeZone: a list of intervals, each with an offset from UTC, a daylight flag and an abbreviation.
/ A zone without transitions has a single interval 0.

```foundation
struct TimeZone
```

Implements: `Cloner<TimeZone>`.

##### Methods

###### `AdjustTime`

/ g_time_zone_adjust_time: like FindInterval, but a local time that does not exist moves forward to
/ the start of the next interval.

```foundation
fn AdjustTime(self, kind TimeType, time i64) TimeZoneAdjustment
```

###### `Clone`

```foundation
fn Clone(self) TimeZone
```

###### `FindInterval`

/ g_time_zone_find_interval: the interval holding time, read as UTC for Universal and as local time
/ otherwise; -1 when that local time does not exist.

```foundation
fn FindInterval(self, kind TimeType, time i64) i32
```

###### `GetAbbreviation`

/ g_time_zone_get_abbreviation; empty for an invalid interval.

```foundation
fn GetAbbreviation(self, interval i32) String
```

###### `GetIdentifier`

/ g_time_zone_get_identifier.

```foundation
fn GetIdentifier(self) String
```

###### `GetOffset`

/ g_time_zone_get_offset: seconds east of UTC; 0 for an invalid interval.

```foundation
fn GetOffset(self, interval i32) i32
```

###### `IsDst`

/ g_time_zone_is_dst.

```foundation
fn IsDst(self, interval i32) bool
```

#### `TimeZoneAdjustment`

/ The result of TimeZone.AdjustTime: the interval and the time, moved forward when it did not exist.

```foundation
struct TimeZoneAdjustment
```

Fields:

- `Interval i32`
- `Time i64`

#### `UnixMountEntry`

/ GUnixMountEntry: one line of the mount table.

```foundation
struct UnixMountEntry
```

Fields:

- `MountPath String`
- `DevicePath String`
- `FsType String`
- `Root String`
- `Options String`

##### Methods

###### `IsSystemInternal`

```foundation
fn IsSystemInternal(self) bool
```

#### `UnixPacketSocket`

/ A connected Unix socket that preserves packet boundaries: a GSocket of G_SOCKET_FAMILY_UNIX and
/ G_SOCKET_TYPE_SEQPACKET, non-blocking underneath, waiting in poll while blocking is on.

```foundation
struct UnixPacketSocket
```

##### Methods

###### `Close`

/ g_socket_close.

```foundation
fn Close(&self) void
```

###### `IsClosed`

/ g_socket_is_closed.

```foundation
fn IsClosed(self) bool
```

###### `Receive`

/ g_socket_receive: reads one packet, truncated to the supplied limit; nothing on end of stream, failure, timeout
/ or, on a socket that does not wait, when no packet is queued.

```foundation
fn Receive(&self, limit u32) Option<own Bytes>
```

###### `Send`

/ Sends a single packet and tells whether all of it went out.

```foundation
fn Send(&self, data Bytes) bool
```

###### `SendPacket`

/ g_socket_send: sends a single packet and tells whether it went out, the buffer was full on a socket that does
/ not wait, or the connection failed.

```foundation
fn SendPacket(&self, data Bytes) PacketSend
```

###### `SetBlocking`

/ g_socket_set_blocking.

```foundation
fn SetBlocking(&self, enabled bool) void
```

###### `SetTimeout`

/ g_socket_set_timeout: how many seconds blocking calls wait; 0 waits without limit.

```foundation
fn SetTimeout(&self, seconds u32) void
```

#### `UriParts`

/ GUri as g_uri_parse with G_URI_FLAGS_NONE fills it: the scheme in lowercase, every other component decoded, the
/ port -1 when the URI names none.

```foundation
struct UriParts
```

Fields:

- `Scheme String`
- `Userinfo Option<String>`
- `Host Option<String>`
- `Port i32`
- `Path String`
- `Query Option<String>`
- `Fragment Option<String>`

#### `Utsname`

/ The fields of struct utsname that uname(2) fills.

```foundation
struct Utsname
```

Fields:

- `Sysname String`
- `Nodename String`
- `Release String`
- `Version String`
- `Machine String`

### Enums

#### `ChecksumType`

/ GChecksumType: the digests GChecksum computes, in GLib order.

```foundation
enum ChecksumType
```

Variants:

- `Md5`
- `Sha1`
- `Sha256`
- `Sha512`
- `Sha384`

#### `ErrorDomain`

/ The GError domains the application lookup and launch code reports.

```foundation
enum ErrorDomain
```

Variants:

- `Io`

  / G_IO_ERROR.
- `Spawn`

  / G_SPAWN_ERROR.
- `Shell`

  / G_SHELL_ERROR.
- `Uri`

  / G_URI_ERROR.
- `KeyFile`

  / G_KEY_FILE_ERROR.
- `Convert`

  / G_CONVERT_ERROR.
- `Regex`

  / G_REGEX_ERROR.
- `File`

  / G_FILE_ERROR.
- `Markup`

  / G_MARKUP_ERROR.
- `DBus`

  / G_DBUS_ERROR.

#### `FileEvent`

/ GFileMonitorEvent.

```foundation
enum FileEvent
```

Variants:

- `Changed`
- `ChangesDone`
- `Deleted`
- `Created`
- `AttributeChanged`
- `PreUnmount`
- `Unmounted`
- `Moved`
- `Renamed`
- `MovedIn`
- `MovedOut`

#### `Icon`

/ GIcon: GThemedIcon, GFileIcon (a canonical path or a URI) or GBytesIcon.

```foundation
enum Icon
```

Variants:

- `Themed(ThemedIcon)`
- `File(String)`
- `Bytes(own Bytes)`

#### `PacketSend`

/ How a packet send ended.

```foundation
enum PacketSend
```

Variants:

- `Sent`
- `WouldBlock`
- `Failed`

#### `PrintfArg`

/ One argument of StrdupPrintf, as the C varargs of g_strdup_printf carry it.

```foundation
enum PrintfArg
```

Variants:

- `Text(String)`
- `Signed(i64)`
- `Unsigned(u64)`
- `Double(f64)`
- `Pointer(u64)`

#### `TimeType`

/ GTimeType: how a local time is read against a zone's daylight intervals.

```foundation
enum TimeType
```

Variants:

- `Standard`
- `Daylight`
- `Universal`

#### `UserDirectory`

/ GUserDirectory.

```foundation
enum UserDirectory
```

Variants:

- `Desktop`
- `Documents`
- `Download`
- `Music`
- `Pictures`
- `PublicShare`
- `Templates`
- `Videos`

### Contracts

#### `IsCancellable`

```foundation
contract IsCancellable
```

Extends: `IsObject`.

Methods:

##### `Cancel`

```foundation
fn Cancel(self) void
```

#### `IsListModel`

```foundation
contract IsListModel
```

Extends: `IsObject`.

Methods:

##### `GetItemType`

```foundation
fn GetItemType(self) usize
```

##### `GetNItems`

```foundation
fn GetNItems(self) u32
```

##### `GetObject`

```foundation
fn GetObject(self, position u32) Option<Object>
```

##### `ItemsChanged`

```foundation
fn ItemsChanged(self, position u32, removed u32, added u32) void
```

#### `IsListStore`

```foundation
contract IsListStore
```

Extends: `IsObject`, `IsListModel`.

Methods:

##### `Append`

```foundation
fn Append(self, item IsObject) void
```

##### `Find`

```foundation
fn Find(self, item IsObject) Option<u32>
```

##### `Insert`

```foundation
fn Insert(self, position u32, item IsObject) void
```

##### `Remove`

```foundation
fn Remove(self, position u32) void
```

##### `RemoveAll`

```foundation
fn RemoveAll(self) void
```

### Functions

#### `Access`

/ g_access.

```foundation
fn Access(filename String, mode i32) i32
```

#### `AppInfoCreateFromCommandline`

/ g_app_info_create_from_commandline: an app info that runs a command line, with %u or %f appended.

```foundation
fn AppInfoCreateFromCommandline(commandline String, applicationName Option<String>, flags u32) Result<AppInfo, GioError>
```

#### `AppInfoCreateNeedsTerminal`

/ G_APP_INFO_CREATE_NEEDS_TERMINAL.

```foundation
fn AppInfoCreateNeedsTerminal() u32
```

#### `AppInfoCreateSupportsStartupNotification`

/ G_APP_INFO_CREATE_SUPPORTS_STARTUP_NOTIFICATION.

```foundation
fn AppInfoCreateSupportsStartupNotification() u32
```

#### `AppInfoCreateSupportsUris`

/ G_APP_INFO_CREATE_SUPPORTS_URIS.

```foundation
fn AppInfoCreateSupportsUris() u32
```

#### `AppInfoGetAll`

/ g_app_info_get_all: every visible application in the data directories.
/ g_app_info_get_all: each directory adds its apps in the order its app_names GHashTable iterates,
/ into one GHashTable keyed by desktop id; that table is then walked with g_list_prepend, so the
/ list is its iteration order reversed.

```foundation
fn AppInfoGetAll() Vec<AppInfo>
```

#### `AppInfoGetAllForType`

/ g_app_info_get_all_for_type.

```foundation
fn AppInfoGetAllForType(contentType String) Vec<AppInfo>
```

#### `AppInfoGetDefaultForType`

/ g_app_info_get_default_for_type.

```foundation
fn AppInfoGetDefaultForType(contentType String, mustSupportUris bool) Option<AppInfo>
```

#### `AppInfoGetDefaultForUriScheme`

/ g_app_info_get_default_for_uri_scheme.

```foundation
fn AppInfoGetDefaultForUriScheme(uriScheme String) Option<AppInfo>
```

#### `AppInfoGetFallbackForType`

/ g_app_info_get_fallback_for_type.

```foundation
fn AppInfoGetFallbackForType(contentType String) Vec<AppInfo>
```

#### `AppInfoGetRecommendedForType`

/ g_app_info_get_recommended_for_type.

```foundation
fn AppInfoGetRecommendedForType(contentType String) Vec<AppInfo>
```

#### `AppInfoLaunchDefaultForUri`

/ g_app_info_launch_default_for_uri.

```foundation
fn AppInfoLaunchDefaultForUri(uri String, context AppLaunchContext) Result<void, GioError>
```

#### `AppInfoLaunchDefaultForUriAsync`

/ g_app_info_launch_default_for_uri_async.

```foundation
task AppInfoLaunchDefaultForUriAsync($uri String, $context AppLaunchContext) Result<void, GioError>
```

#### `AppInfoLaunchUrisAsync`

/ g_app_info_launch_uris_async.

```foundation
task AppInfoLaunchUrisAsync($info AppInfo, $uris Vec<String>, $context AppLaunchContext) Result<void, GioError>
```

#### `AppInfoMonitorDispatch`

/ Emits a pending changed signal of the application info monitor.

```foundation
fn AppInfoMonitorDispatch() void
```

#### `AppInfoMonitorGet`

/ g_app_info_monitor_get.

```foundation
fn AppInfoMonitorGet() AppInfoMonitor
```

#### `ApplicationFrom`

```foundation
fn ApplicationFrom(pointer *void, full bool) Application
```

#### `ApplicationFromOptional`

```foundation
fn ApplicationFromOptional(pointer *void, full bool) Option<Application>
```

#### `ApplicationGetDefault`

```foundation
fn ApplicationGetDefault() Option<Application>
```

#### `AsciiIsalnum`

/ g_ascii_isalnum: an ASCII letter or digit.

```foundation
fn AsciiIsalnum(byte u64) bool
```

#### `AsciiIsspace`

/ g_ascii_isspace: space, tab, newline, vertical tab, form feed or carriage return.

```foundation
fn AsciiIsspace(byte u64) bool
```

#### `AsciiIsxdigit`

/ g_ascii_isxdigit.

```foundation
fn AsciiIsxdigit(byte u64) bool
```

#### `AsciiStrdown`

/ g_ascii_strdown: ASCII letters lowered, every other byte kept.

```foundation
fn AsciiStrdown(value String) String
```

#### `AsciiStrtod`

/ g_ascii_strtod: strtod_l in the C locale, as GLib does where newlocale exists.

```foundation
fn AsciiStrtod(value String) AsciiDouble
```

#### `AsciiStrtoll`

/ g_ascii_strtoll: a signed 64-bit number in the C locale, clamped to the i64 range with ERANGE.

```foundation
fn AsciiStrtoll(value String, base u32) AsciiNumber
```

#### `AsciiStrtoull`

/ g_ascii_strtoull: an unsigned 64-bit number in the C locale; a leading minus negates it as strtoull does.

```foundation
fn AsciiStrtoull(value String, base u32) AsciiNumber
```

#### `AsciiStrup`

/ g_ascii_strup: ASCII letters raised, every other byte kept.

```foundation
fn AsciiStrup(value String) String
```

#### `AsciiXdigitValue`

/ g_ascii_xdigit_value: the value of a hexadecimal digit, -1 for any other byte.

```foundation
fn AsciiXdigitValue(byte u64) i32
```

#### `Base64Decode`

/ g_base64_decode: characters outside the alphabet are skipped; '=' ends a group short.

```foundation
fn Base64Decode(value String) own Bytes
```

#### `BuildFilename`

/ g_build_filename of two elements: joins them with one slash, dropping the leading slashes of second.

```foundation
fn BuildFilename(first String, second String) String
```

#### `BuildFilename3`

/ g_build_filename of three elements.

```foundation
fn BuildFilename3(first String, second String, third String) String
```

#### `BuildFilename4`

/ g_build_filename with four elements.

```foundation
fn BuildFilename4(first String, second String, third String, fourth String) String
```

#### `CacheGetGenericIcon`

/ _xdg_mime_cache_get_generic_icon.

```foundation
fn CacheGetGenericIcon(&db MimeDbState, mime String) Option<String>
```

#### `CacheGetIcon`

/ _xdg_mime_cache_get_icon.

```foundation
fn CacheGetIcon(&db MimeDbState, mime String) Option<String>
```

#### `CacheGetMimeTypeForData`

/ cache_get_mime_type_for_data.

```foundation
fn CacheGetMimeTypeForData(&db MimeDbState, data Bytes, len u64, candidates Vec<String>, hasCandidates bool) cacheMagicMatch
```

#### `CacheGlobLookupFileNames`

/ cache_glob_lookup_file_name.

```foundation
fn CacheGlobLookupFileNames(&db MimeDbState, fileName String, limit i32) Vec<String>
```

#### `CacheListMimeParents`

/ _xdg_mime_cache_list_mime_parents.

```foundation
fn CacheListMimeParents(&db MimeDbState, mime String) Vec<String>
```

#### `CacheMimeTypeSubclass`

/ _xdg_mime_cache_mime_type_subclass.

```foundation
fn CacheMimeTypeSubclass(&db MimeDbState, mime String, base String) bool
```

#### `CancellableFrom`

```foundation
fn CancellableFrom(pointer *void, full bool) Cancellable
```

#### `CanonicalizeFilename`

/ g_canonicalize_filename: an absolute path without ".", ".." or repeated separators, relative paths taken from
/ relativeTo or the working directory; "//" at the start is kept as POSIX allows.

```foundation
fn CanonicalizeFilename(filename String, relativeTo Option<String>) String
```

#### `ChecksumFile`

/ The digest of a file's contents as lower-case hexadecimal, read in blocks so a large file is
/ never held whole.

```foundation
fn ChecksumFile(kind ChecksumType, path String) Result<String, String>
```

#### `ChecksumTypeGetLength`

/ g_checksum_type_get_length: the digest size in bytes.

```foundation
fn ChecksumTypeGetLength(kind ChecksumType) i64
```

#### `Chmod`

/ g_chmod: sets the permission bits of a file; 0 on success, -1 with errno set otherwise.

```foundation
fn Chmod(filename String, mode i32) i32
```

#### `CloneAppInfo`

/ A copy of an AppInfo, as g_desktop_app_info_dup makes. Copies read the same key file, which never changes.

```foundation
fn CloneAppInfo(info AppInfo) AppInfo
```

#### `CompileRegex`

/ g_regex_new with no flags.

```foundation
fn CompileRegex(pattern String) Result<Regex, GioError>
```

#### `ComputeChecksumForData`

/ g_compute_checksum_for_data and g_compute_checksum_for_bytes.

```foundation
fn ComputeChecksumForData(kind ChecksumType, data Bytes) String
```

#### `ComputeChecksumForString`

/ g_compute_checksum_for_string.

```foundation
fn ComputeChecksumForString(kind ChecksumType, value String) String
```

#### `ConnectUnixPacket`

/ g_socket_new for G_SOCKET_FAMILY_UNIX and G_SOCKET_TYPE_SEQPACKET, then g_socket_set_timeout and g_socket_connect
/ to a path address: a blocking connection whose calls wait at most seconds, 0 without limit.

```foundation
fn ConnectUnixPacket(path String, seconds u32) Option<own UnixPacketSocket>
```

#### `ContentTypeCanBeExecutable`

/ g_content_type_can_be_executable.

```foundation
fn ContentTypeCanBeExecutable(mime String) bool
```

#### `ContentTypeEquals`

/ g_content_type_equals.

```foundation
fn ContentTypeEquals(first String, second String) bool
```

#### `ContentTypeFromMimeType`

/ g_content_type_from_mime_type.

```foundation
fn ContentTypeFromMimeType(mime String) String
```

#### `ContentTypeGetDescription`

/ g_content_type_get_description.

```foundation
fn ContentTypeGetDescription(mime String) String
```

#### `ContentTypeGetGenericIconName`

/ g_content_type_get_generic_icon_name.

```foundation
fn ContentTypeGetGenericIconName(mime String) String
```

#### `ContentTypeGetIcon`

/ g_content_type_get_icon.

```foundation
fn ContentTypeGetIcon(mime String) Icon
```

#### `ContentTypeGetMimeDirs`

/ g_content_type_get_mime_dirs.

```foundation
fn ContentTypeGetMimeDirs() Vec<String>
```

#### `ContentTypeGetMimeType`

/ g_content_type_get_mime_type.

```foundation
fn ContentTypeGetMimeType(mime String) String
```

#### `ContentTypeGetSymbolicIcon`

/ g_content_type_get_symbolic_icon.

```foundation
fn ContentTypeGetSymbolicIcon(mime String) Icon
```

#### `ContentTypeGuess`

/ g_content_type_guess.

```foundation
fn ContentTypeGuess(filename Option<String>, data Option<Bytes>, dataSize u64) ContentTypeGuessResult
```

#### `ContentTypeGuessData`

/ g_content_type_guess with present data.

```foundation
fn ContentTypeGuessData(filename Option<String>, data Bytes, dataSize u64) ContentTypeGuessResult
```

#### `ContentTypeIsA`

/ g_content_type_is_a.

```foundation
fn ContentTypeIsA(mime String, supertype String) bool
```

#### `ContentTypeIsUnknown`

/ g_content_type_is_unknown.

```foundation
fn ContentTypeIsUnknown(mime String) bool
```

#### `ContentTypeListParents`

/ xdg_mime_list_mime_parents.

```foundation
fn ContentTypeListParents(mime String) Vec<String>
```

#### `ContentTypeSetMimeDirs`

/ g_content_type_set_mime_dirs.

```foundation
fn ContentTypeSetMimeDirs(dirs Option<Vec<String>>) void
```

#### `ContentTypesGetRegistered`

/ g_content_types_get_registered.

```foundation
fn ContentTypesGetRegistered() Vec<String>
```

#### `ContextDescriptors`

/ The descriptors a main loop polls for input: the settings watch, the inotify source (-1 while it rests) and the
/ context wakeup, read again after every ContextDispatch.

```foundation
fn ContextDescriptors() [3]i32
```

#### `ContextDispatch`

/ Runs what the settings watch and the file monitors have ready: settings changes are announced, kernel events
/ are read, paired and turned into monitor events, and every due event reaches its callback.

```foundation
fn ContextDispatch() void
```

#### `ContextWait`

/ How many milliseconds a main loop may wait before calling ContextDispatch, -1 for no limit.

```foundation
fn ContextWait() i32
```

#### `ConvertErrorBadUri`

/ G_CONVERT_ERROR_BAD_URI.

```foundation
fn ConvertErrorBadUri() i32
```

#### `ConvertErrorNotAbsolutePath`

/ G_CONVERT_ERROR_NOT_ABSOLUTE_PATH.

```foundation
fn ConvertErrorNotAbsolutePath() i32
```

#### `Critical`

/ g_critical in a caller's log domain.

```foundation
fn Critical(domain String, message String) void
```

#### `CurrentErrno`

/ The current errno.

```foundation
fn CurrentErrno() i32
```

#### `CurrentProcessId`

/ getpid.

```foundation
fn CurrentProcessId() i32
```

#### `CurrentUserId`

/ getuid.

```foundation
fn CurrentUserId() u32
```

#### `DBusAnnotationInfoLookup`

/ g_dbus_annotation_info_lookup: the value of the annotation named name.

```foundation
fn DBusAnnotationInfoLookup(annotations Option<Vec<DBusAnnotationInfo>>, name String) Option<String>
```

#### `DBusPropertyInfoFlagsNone`

/ G_DBUS_PROPERTY_INFO_FLAGS_NONE.

```foundation
fn DBusPropertyInfoFlagsNone() u32
```

#### `DBusPropertyInfoFlagsReadable`

/ G_DBUS_PROPERTY_INFO_FLAGS_READABLE.

```foundation
fn DBusPropertyInfoFlagsReadable() u32
```

#### `DBusPropertyInfoFlagsWritable`

/ G_DBUS_PROPERTY_INFO_FLAGS_WRITABLE.

```foundation
fn DBusPropertyInfoFlagsWritable() u32
```

#### `DbIsWellKnownName`

/ g_dbus_is_name for well-known names.

```foundation
fn DbIsWellKnownName(name String) bool
```

#### `DbusIsName`

/ g_dbus_is_name: a unique name such as :1.42 or a well-known name such as org.example.App, at most 255 bytes.

```foundation
fn DbusIsName(value String) bool
```

#### `DbusIsUniqueName`

/ g_dbus_is_unique_name: a name such as :1.42, at most 255 bytes.

```foundation
fn DbusIsUniqueName(value String) bool
```

#### `Debug`

/ g_debug in a caller's log domain, shown only when G_MESSAGES_DEBUG names the domain or "all".

```foundation
fn Debug(domain String, message String) void
```

#### `DebugDomainEnabled`

/ Whether G_MESSAGES_DEBUG enables debug messages of a domain.

```foundation
fn DebugDomainEnabled(domain String) bool
```

#### `DeserializeIcon`

/ g_icon_deserialize: a plain string, or the (sv) form with the themed, file and bytes tags.

```foundation
fn DeserializeIcon(value Variant) Option<Icon>
```

#### `Dgettext`

/ g_dgettext with a domain.

```foundation
fn Dgettext(domain String, message String) String
```

#### `Dngettext`

/ g_dngettext: the singular or plural message for count, translated in a domain.

```foundation
fn Dngettext(domain String, singular String, plural String, count u64) String
```

#### `Dpgettext`

/ g_dpgettext2: a message with its context, translated in a domain.

```foundation
fn Dpgettext(domain String, context String, message String) String
```

#### `Dup2`

/ dup2: duplicates oldDescriptor onto newDescriptor.

```foundation
fn Dup2(oldDescriptor i32, newDescriptor i32) i32
```

#### `EmptyMarkupParser`

/ A GMarkupParser with no callbacks, as the ignore parser of G_MARKUP_IGNORE_QUALIFIED.

```foundation
fn EmptyMarkupParser<T>() MarkupParser<T>
```

#### `EnvironGetenv`

/ g_environ_getenv: the value of variable in envp.

```foundation
fn EnvironGetenv(envp Vec<String>, variable String) Option<String>
```

#### `EnvironSetenv`

/ g_environ_setenv: sets variable to value, replacing the entry only when overwrite is set.

```foundation
fn EnvironSetenv(envp Vec<String>, variable String, value String, overwrite bool) Vec<String>
```

#### `EnvironUnsetenv`

/ g_environ_unsetenv: removes every entry for variable.

```foundation
fn EnvironUnsetenv(envp Vec<String>, variable String) Vec<String>
```

#### `ErrorDomainName`

/ The quark name of an error domain.

```foundation
fn ErrorDomainName(domain ErrorDomain) String
```

#### `ErrorStringForErrno`

/ g_strerror for an errno value.

```foundation
fn ErrorStringForErrno(number i32) String
```

#### `FileCopy`

/ g_file_copy for local paths: regular files are copied through a stream, symbolic links are
/ recreated with NOFOLLOW_SYMLINKS, directories and special files are refused as GIO refuses them.

```foundation
fn FileCopy(source String, destination String, flags u32) Result<void, GioError>
```

#### `FileCopyFlagsAllMetadata`

/ G_FILE_COPY_ALL_METADATA.

```foundation
fn FileCopyFlagsAllMetadata() u32
```

#### `FileCopyFlagsBackup`

/ G_FILE_COPY_BACKUP.

```foundation
fn FileCopyFlagsBackup() u32
```

#### `FileCopyFlagsNofollowSymlinks`

/ G_FILE_COPY_NOFOLLOW_SYMLINKS.

```foundation
fn FileCopyFlagsNofollowSymlinks() u32
```

#### `FileCopyFlagsNone`

/ G_FILE_COPY_NONE.

```foundation
fn FileCopyFlagsNone() u32
```

#### `FileCopyFlagsOverwrite`

/ G_FILE_COPY_OVERWRITE.

```foundation
fn FileCopyFlagsOverwrite() u32
```

#### `FileCopyFlagsTargetDefaultModifiedTime`

/ G_FILE_COPY_TARGET_DEFAULT_MODIFIED_TIME.

```foundation
fn FileCopyFlagsTargetDefaultModifiedTime() u32
```

#### `FileCopyFlagsTargetDefaultPerms`

/ G_FILE_COPY_TARGET_DEFAULT_PERMS.

```foundation
fn FileCopyFlagsTargetDefaultPerms() u32
```

#### `FileCopyWatched`

/ FileCopy that can be stopped and tells how far it is.

```foundation
fn FileCopyWatched(source String, destination String, flags u32, stop Cancellation, report fn(i64, i64) void) Result<void, GioError>
```

#### `FileErrorFromErrno`

/ g_file_error_from_errno.

```foundation
fn FileErrorFromErrno(errno i32) i32
```

#### `FileFindTopdirFor`

/ _g_local_file_find_topdir_for: the mount point of the filesystem holding file.

```foundation
fn FileFindTopdirFor(file String) Option<String>
```

#### `FileGetContents`

/ g_file_get_contents: the whole file, read until end of file.

```foundation
fn FileGetContents(filename String) Result<own Bytes, GioError>
```

#### `FileIsHidden`

/ standard::is-hidden of a local file: a dot name, a name listed in its directory's .hidden file, or a filesystem's lost+found.

```foundation
fn FileIsHidden(path String) bool
```

#### `FileMove`

/ g_file_move for local paths: renames, or copies and deletes across file systems; a folder that would
/ have to be copied gives the error 25 as GIO does.

```foundation
fn FileMove(source String, destination String, flags u32, stop Cancellation, report fn(i64, i64) void) Result<void, GioError>
```

#### `FilePathUri`

/ g_filename_to_uri without a hostname: None for a relative path.

```foundation
fn FilePathUri(path String) Option<String>
```

#### `FileQueryContentInfo`

/ The standard::content-type, standard::icon and standard::symbolic-icon attributes of a file.

```foundation
fn FileQueryContentInfo(path String) Option<FileContentInfo>
```

#### `FileQueryIconName`

/ The first expanded name of the standard::icon of a file.

```foundation
fn FileQueryIconName(path String) Option<String>
```

#### `FileReadLink`

/ g_file_read_link.

```foundation
fn FileReadLink(filename String) Result<String, GioError>
```

#### `FileReadPrefix`

/ g_file_read followed by g_input_stream_read_all of limit bytes: the first limit bytes of the file, fewer when it
/ ends sooner.

```foundation
fn FileReadPrefix(filename String, limit u64) Result<own Bytes, GioError>
```

#### `FileSetContents`

/ g_file_set_contents: an atomic replace that keeps an existing file's owner and mode, 0666 otherwise.

```foundation
fn FileSetContents(path String, data Bytes) Result<void, GioError>
```

#### `FileSetContentsFlagsConsistent`

/ G_FILE_SET_CONTENTS_CONSISTENT.

```foundation
fn FileSetContentsFlagsConsistent() u32
```

#### `FileSetContentsFlagsDurable`

/ G_FILE_SET_CONTENTS_DURABLE.

```foundation
fn FileSetContentsFlagsDurable() u32
```

#### `FileSetContentsFlagsOnlyExisting`

/ G_FILE_SET_CONTENTS_ONLY_EXISTING.

```foundation
fn FileSetContentsFlagsOnlyExisting() u32
```

#### `FileSetContentsFull`

/ g_file_set_contents_full: with CONSISTENT the bytes go to a temporary file beside the target,
/ synced when DURABLE or when replacing an existing file, then renamed over it. With ONLY_EXISTING
/ a file that is not there yet is written directly, without those guarantees.

```foundation
fn FileSetContentsFull(path String, data Bytes, flags u32, mode i32) Result<void, GioError>
```

#### `FileSetModificationTime`

/ g_file_set_attribute_uint64 (G_FILE_ATTRIBUTE_TIME_MODIFIED) on a local path: utimensat with the
/ new modification seconds and the access time the file already has, or the errno it sets.

```foundation
fn FileSetModificationTime(filename String, seconds u64) Result<void, i32>
```

#### `FileTest`

/ g_file_test: whether any of the tests holds for the file, following symbolic links except for
/ G_FILE_TEST_IS_SYMLINK; root needs an executable bit as well as access.

```foundation
fn FileTest(filename String, testValue u32) bool
```

#### `FileTestExists`

/ G_FILE_TEST_EXISTS.

```foundation
fn FileTestExists() u32
```

#### `FileTestIsDir`

/ G_FILE_TEST_IS_DIR.

```foundation
fn FileTestIsDir() u32
```

#### `FileTestIsExecutable`

/ G_FILE_TEST_IS_EXECUTABLE.

```foundation
fn FileTestIsExecutable() u32
```

#### `FileTestIsRegular`

/ G_FILE_TEST_IS_REGULAR.

```foundation
fn FileTestIsRegular() u32
```

#### `FileTestIsSymlink`

/ G_FILE_TEST_IS_SYMLINK.

```foundation
fn FileTestIsSymlink() u32
```

#### `FileTrash`

/ g_file_trash on a local path: moves it to the freedesktop trash of its filesystem with a .trashinfo record.

```foundation
fn FileTrash(filename String) Result<void, GioError>
```

#### `FileUriPath`

/ g_file_get_path of g_file_new_for_uri.

```foundation
fn FileUriPath(uri String) Option<String>
```

#### `FileXattrUser`

/ The xattr::NAME attribute of a file info queried with G_FILE_QUERY_INFO_NOFOLLOW_SYMLINKS: the user.NAME
/ extended attribute, with bytes outside printable ASCII and the backslash written as \xNN as GIO does.

```foundation
fn FileXattrUser(path String, name String) Option<String>
```

#### `FilenameFromUri`

/ g_filename_from_uri on Unix: the local path of a file URI with its query and fragment dropped, and the host
/ when the URI names one. None when the URI is not an absolute file URI, its host is invalid, it escapes a
/ slash or a NUL, or the path is not UTF-8.

```foundation
fn FilenameFromUri(uri String) Option<FilenameFromUriResult>
```

#### `FilenameToUri`

/ g_filename_to_uri: the file URI of an absolute path.

```foundation
fn FilenameToUri(path String) String
```

#### `FindProgramForPath`

/ g_find_program_for_path: the absolute path of program looked up in path or, when none is given, in PATH.

```foundation
fn FindProgramForPath(originalProgram String, path Option<String>, workingDir Option<String>) Option<String>
```

#### `FindProgramInPath`

/ g_find_program_in_path: the absolute path of an executable found through PATH, or the empty text.

```foundation
fn FindProgramInPath(program String) String
```

#### `FollowPath`

/ The path a read opens: the end of the chain when path is a symbolic link, as fopen follows it.

```foundation
fn FollowPath(path String) String
```

#### `FormatSize`

/ g_format_size: a size in bytes in units of 1000, with one decimal from the kilobyte up.

```foundation
fn FormatSize(size u64) String
```

#### `GetCurrentDir`

/ g_get_current_dir: the working directory, or the root when it cannot be read.

```foundation
fn GetCurrentDir() String
```

#### `GetHostName`

/ g_get_host_name.

```foundation
fn GetHostName() String
```

#### `GetMonotonicTime`

/ g_get_monotonic_time: microseconds on CLOCK_MONOTONIC.

```foundation
fn GetMonotonicTime() i64
```

#### `GetOsInfo`

/ g_get_os_info: one key of /etc/os-release (or /usr/lib/os-release), with the uname fallback when neither file exists.

```foundation
fn GetOsInfo(keyName String) Option<String>
```

#### `GetRealName`

/ g_get_real_name: the first field of the GECOS entry with every '&' replaced by the capitalised user name, or
/ "Unknown".

```foundation
fn GetRealName() String
```

#### `GetRealTime`

/ g_get_real_time: microseconds since the epoch on the wall clock.

```foundation
fn GetRealTime() i64
```

#### `GetTmpDir`

/ g_get_tmp_dir: G_TEST_TMPDIR, then TMPDIR, then P_tmpdir; read once and kept for the life of the process.

```foundation
fn GetTmpDir() String
```

#### `GetUserName`

/ g_get_user_name: the passwd entry of LOGNAME when it belongs to the real user, else the entry
/ of the real user id, else "somebody".

```foundation
fn GetUserName() String
```

#### `GetUserSpecialDir`

/ g_get_user_special_dir: the directory user-dirs.dirs sets, None when unset; the desktop falls back to
/ HOME/Desktop.

```foundation
fn GetUserSpecialDir(directory UserDirectory) Option<String>
```

#### `Getenv`

/ g_getenv: the value, or the empty text when unset.

```foundation
fn Getenv(variable String) String
```

#### `GetenvValue`

/ g_getenv keeping the difference between an unset variable (None) and an empty one.

```foundation
fn GetenvValue(variable String) Option<String>
```

#### `Gettext`

/ _() of glib/gi18n.h: message translated in the domain textdomain() selected.

```foundation
fn Gettext(message String) String
```

#### `HomeDirectory`

/ g_get_home_dir: HOME, or the root when it is unset.

```foundation
fn HomeDirectory() String
```

#### `HostnameIsNonAscii`

/ g_hostname_is_non_ascii.

```foundation
fn HostnameIsNonAscii(hostname String) bool
```

#### `HostnameToAscii`

/ g_hostname_to_ascii: each internationalized label of the nameprep'd name punycode encoded behind "xn--"; none
/ when the name is too long, holds a prohibited character, or a label would pass 63 bytes.

```foundation
fn HostnameToAscii(hostname String) Option<String>
```

#### `IconCopy`

/ g_object_ref on a GIcon: another handle to the same icon.

```foundation
fn IconCopy(icon Icon) Option<Icon>
```

#### `IconEqual`

/ g_icon_equal.

```foundation
fn IconEqual(&first Icon, &second Icon) bool
```

#### `IconHash`

/ g_icon_hash.

```foundation
fn IconHash(&icon Icon) u32
```

#### `IconNames`

/ The expanded names of a themed icon, empty for other kinds.

```foundation
fn IconNames(&icon Icon) Vec<String>
```

#### `IconNewForString`

/ g_icon_new_for_string.

```foundation
fn IconNewForString(value String) Option<Icon>
```

#### `IconToString`

/ g_icon_to_string.

```foundation
fn IconToString(&icon Icon) Option<String>
```

#### `IoErrorCancelled`

/ G_IO_ERROR_CANCELLED.

```foundation
fn IoErrorCancelled() i32
```

#### `IoErrorCodeFromErrno`

/ g_io_error_from_errno.

```foundation
fn IoErrorCodeFromErrno(errno i32) i32
```

#### `IoErrorExists`

/ G_IO_ERROR_EXISTS.

```foundation
fn IoErrorExists() i32
```

#### `IoErrorFailed`

/ G_IO_ERROR_FAILED.

```foundation
fn IoErrorFailed() i32
```

#### `IoErrorFromErrno`

/ g_io_error_from_errno.

```foundation
fn IoErrorFromErrno(errno i32) i32
```

#### `IoErrorFromFileError`

/ g_io_error_from_file_error.

```foundation
fn IoErrorFromFileError(fileError i32) i32
```

#### `IoErrorInvalidArgument`

/ G_IO_ERROR_INVALID_ARGUMENT.

```foundation
fn IoErrorInvalidArgument() i32
```

#### `IoErrorIsDirectory`

/ G_IO_ERROR_IS_DIRECTORY.

```foundation
fn IoErrorIsDirectory() i32
```

#### `IoErrorNotFound`

/ G_IO_ERROR_NOT_FOUND.

```foundation
fn IoErrorNotFound() i32
```

#### `IoErrorNotSupported`

/ G_IO_ERROR_NOT_SUPPORTED.

```foundation
fn IoErrorNotSupported() i32
```

#### `IoErrorPermissionDenied`

/ G_IO_ERROR_PERMISSION_DENIED.

```foundation
fn IoErrorPermissionDenied() i32
```

#### `LanguageNames`

/ g_get_language_names: the session's locale fallback chain for messages, ending with "C".

```foundation
fn LanguageNames() own List<String>
```

#### `ListStoreFrom`

```foundation
fn ListStoreFrom(pointer *void, full bool) ListStore
```

#### `LocalFileUri`

/ g_file_get_uri of a local file path.

```foundation
fn LocalFileUri(path String) String
```

#### `Lstat`

/ g_lstat: the status of the path itself, without following a final symbolic link.

```foundation
fn Lstat(filename String) Result<StatBuf, i32>
```

#### `MagicLookupFull`

/ _xdg_mime_magic_lookup_data returning the match priority.

```foundation
fn MagicLookupFull(&magic MimeMagic, data Bytes, len u64) magicLookupResult
```

#### `MarkupCollectAttributes`

/ g_markup_collect_attributes: the value of each requested attribute in order, or the error GLib sets.

```foundation
fn MarkupCollectAttributes(elementName String, names Vec<String>, values Vec<String>, specs Vec<MarkupCollectSpec>) Result<Vec<Option<String>>, GioError>
```

#### `MarkupCollectBoolean`

/ G_MARKUP_COLLECT_BOOLEAN.

```foundation
fn MarkupCollectBoolean() u32
```

#### `MarkupCollectOptional`

/ G_MARKUP_COLLECT_OPTIONAL.

```foundation
fn MarkupCollectOptional() u32
```

#### `MarkupCollectString`

/ G_MARKUP_COLLECT_STRING.

```foundation
fn MarkupCollectString() u32
```

#### `MarkupCollectTristate`

/ G_MARKUP_COLLECT_TRISTATE.

```foundation
fn MarkupCollectTristate() u32
```

#### `MarkupError`

/ A G_MARKUP_ERROR with the given code and message.

```foundation
fn MarkupError(code i32, message String) GioError
```

#### `MarkupErrorBadUtf8`

/ G_MARKUP_ERROR_BAD_UTF8.

```foundation
fn MarkupErrorBadUtf8() i32
```

#### `MarkupErrorEmpty`

/ G_MARKUP_ERROR_EMPTY.

```foundation
fn MarkupErrorEmpty() i32
```

#### `MarkupErrorInvalidContent`

/ G_MARKUP_ERROR_INVALID_CONTENT.

```foundation
fn MarkupErrorInvalidContent() i32
```

#### `MarkupErrorMissingAttribute`

/ G_MARKUP_ERROR_MISSING_ATTRIBUTE.

```foundation
fn MarkupErrorMissingAttribute() i32
```

#### `MarkupErrorParse`

/ G_MARKUP_ERROR_PARSE.

```foundation
fn MarkupErrorParse() i32
```

#### `MarkupErrorUnknownAttribute`

/ G_MARKUP_ERROR_UNKNOWN_ATTRIBUTE.

```foundation
fn MarkupErrorUnknownAttribute() i32
```

#### `MarkupErrorUnknownElement`

/ G_MARKUP_ERROR_UNKNOWN_ELEMENT.

```foundation
fn MarkupErrorUnknownElement() i32
```

#### `MarkupEscapeText`

/ g_markup_escape_text: escapes the five XML specials and writes the C0 and C1 control
/ characters GMarkup cannot carry literally as character references.

```foundation
fn MarkupEscapeText(value String) String
```

#### `MarkupIgnoreQualified`

/ G_MARKUP_IGNORE_QUALIFIED.

```foundation
fn MarkupIgnoreQualified() u32
```

#### `MarkupParseBoolean`

/ g_markup_parse_boolean.

```foundation
fn MarkupParseBoolean(value String) Option<bool>
```

#### `MarkupPrefixErrorPosition`

/ G_MARKUP_PREFIX_ERROR_POSITION.

```foundation
fn MarkupPrefixErrorPosition() u32
```

#### `MarkupTreatCdataAsText`

/ G_MARKUP_TREAT_CDATA_AS_TEXT.

```foundation
fn MarkupTreatCdataAsText() u32
```

#### `Message`

/ g_message in a caller's log domain.

```foundation
fn Message(domain String, message String) void
```

#### `MimeGlobAppend`

/ _xdg_glob_hash_append_glob.

```foundation
fn MimeGlobAppend(&hash MimeGlobHash, glob String, mime String, weight i32, cs bool) void
```

#### `MimeGlobLookupNames`

/ _xdg_glob_hash_lookup_file_name.

```foundation
fn MimeGlobLookupNames(&hash MimeGlobHash, fileName String, limit i32) Vec<String>
```

#### `MimeGlobReadFromFile`

/ _xdg_mime_glob_read_from_file over a 254-byte fgets chunking.

```foundation
fn MimeGlobReadFromFile(&hash MimeGlobHash, path String, versionTwo bool) void
```

#### `MimeMagicLookupData`

/ _xdg_mime_magic_lookup_data over the magic database alone.

```foundation
fn MimeMagicLookupData(&magic MimeMagic, data Bytes, len u64) Option<String>
```

#### `MimeMagicReadFromFile`

/ _xdg_mime_magic_read_from_file.

```foundation
fn MimeMagicReadFromFile(&magic MimeMagic, path String) void
```

#### `Mkdir`

/ g_mkdir: 0, or -1 with errno set.

```foundation
fn Mkdir(filename String, mode i32) i32
```

#### `MkdirWithParents`

/ g_mkdir_with_parents: 0 once the directory and its parents exist, -1 with errno set otherwise.

```foundation
fn MkdirWithParents(pathname String, mode i32) i32
```

#### `MonitorPath`

/ g_file_monitor_directory or g_file_monitor_file with G_FILE_MONITOR_WATCH_MOVES: callback gets the basenames of
/ the child and of the other file, empty when there is none, and the event, on the thread that runs
/ ContextDispatch. A path that does not exist yet is watched for from the moment it appears.

```foundation
fn MonitorPath(path String, directory bool, $callback fn(String, String, FileEvent) void) Option<FileMonitor>
```

#### `NewAppLaunchContext`

/ g_app_launch_context_new.

```foundation
fn NewAppLaunchContext() AppLaunchContext
```

#### `NewCancellable`

```foundation
fn NewCancellable() Cancellable
```

#### `NewChecksum`

/ g_checksum_new.

```foundation
fn NewChecksum(kind ChecksumType) Checksum
```

#### `NewDBusNodeInfoForXml`

/ g_dbus_node_info_new_for_xml: parses D-Bus introspection XML into its single top-level node.

```foundation
fn NewDBusNodeInfoForXml(xmlData String) Result<DBusNodeInfo, GioError>
```

#### `NewDateTime`

/ g_date_time_new: a local time in tz; a time a daylight change skipped moves forward. None outside
/ 0001-01-01 to 9999-12-31 or for an invalid field.

```foundation
fn NewDateTime(tz TimeZone, year i32, month i32, day i32, hour i32, minute i32, seconds f64) Option<DateTime>
```

#### `NewDateTimeFromIso8601`

/ g_date_time_new_from_iso8601: a date, a T, t or space, a time and an optional zone; defaultTz when the
/ text has no zone, and None when it has none and defaultTz is None.

```foundation
fn NewDateTimeFromIso8601(value String, defaultTz Option<TimeZone>) Option<DateTime>
```

#### `NewDateTimeFromUnixLocal`

/ g_date_time_new_from_unix_local.

```foundation
fn NewDateTimeFromUnixLocal(seconds i64) Option<DateTime>
```

#### `NewDateTimeFromUnixLocalUsec`

/ g_date_time_new_from_unix_local_usec.

```foundation
fn NewDateTimeFromUnixLocalUsec(usecs i64) Option<DateTime>
```

#### `NewDateTimeFromUnixUtc`

/ g_date_time_new_from_unix_utc.

```foundation
fn NewDateTimeFromUnixUtc(seconds i64) Option<DateTime>
```

#### `NewDateTimeFromUnixUtcUsec`

/ g_date_time_new_from_unix_utc_usec.

```foundation
fn NewDateTimeFromUnixUtcUsec(usecs i64) Option<DateTime>
```

#### `NewDateTimeLocal`

/ g_date_time_new_local.

```foundation
fn NewDateTimeLocal(year i32, month i32, day i32, hour i32, minute i32, seconds f64) Option<DateTime>
```

#### `NewDateTimeNow`

/ g_date_time_new_now.

```foundation
fn NewDateTimeNow(tz TimeZone) Option<DateTime>
```

#### `NewDateTimeNowLocal`

/ g_date_time_new_now_local.

```foundation
fn NewDateTimeNowLocal() Option<DateTime>
```

#### `NewDateTimeNowUtc`

/ g_date_time_new_now_utc.

```foundation
fn NewDateTimeNowUtc() Option<DateTime>
```

#### `NewDateTimeUtc`

/ g_date_time_new_utc.

```foundation
fn NewDateTimeUtc(year i32, month i32, day i32, hour i32, minute i32, seconds f64) Option<DateTime>
```

#### `NewDesktopAppInfo`

/ g_desktop_app_info_new.

```foundation
fn NewDesktopAppInfo(id String) Option<AppInfo>
```

#### `NewDesktopAppInfoFromFilename`

/ g_desktop_app_info_new_from_filename.

```foundation
fn NewDesktopAppInfoFromFilename(path String) Option<AppInfo>
```

#### `NewListStore`

```foundation
fn NewListStore(itemType usize) ListStore
```

#### `NewMappedFile`

/ g_mapped_file_new (read-only): an empty file maps to no memory.

```foundation
fn NewMappedFile(filename String) Result<own MappedFile, GioError>
```

#### `NewMarkupParseContext`

/ g_markup_parse_context_new.

```foundation
fn NewMarkupParseContext<T>($parser MarkupParser<T>, flags u32, $data T) MarkupParseContext<T>
```

#### `NewMimeGlobHash`

/ An empty glob hash.

```foundation
fn NewMimeGlobHash() MimeGlobHash
```

#### `NewMimeMagic`

/ An empty magic database.

```foundation
fn NewMimeMagic() MimeMagic
```

#### `NewRand`

/ g_rand_new: seeded from the system random source, as GLib reads /dev/urandom.

```foundation
fn NewRand() Rand
```

#### `NewRandWithSeed`

/ g_rand_new_with_seed.

```foundation
fn NewRandWithSeed(seed u32) Rand
```

#### `NewRandWithSeedArray`

/ g_rand_new_with_seed_array.

```foundation
fn NewRandWithSeedArray(seeds Vec<u32>) Rand
```

#### `NewRegex`

/ g_regex_new with the compile options GLib maps onto inline options; other options are
/ rejected as GLib rejects unknown bits.

```foundation
fn NewRegex(pattern String, compileOptions u32, matchOptions u32) Result<Regex, GioError>
```

#### `NewRegexSubject`

```foundation
fn NewRegexSubject(value String) RegexSubject
```

#### `NewSettings`

/ g_settings_new.

```foundation
fn NewSettings(schemaId String) Settings
```

#### `NewSettingsFromDirectory`

/ g_settings_schema_source_new_from_directory with the default schema source as parent and
/ trusted TRUE, g_settings_schema_source_lookup recursive and g_settings_new_full with the
/ default backend and the path of the schema: nothing when the directory has no valid compiled
/ schemas, the schema is in neither source or it has no path of its own.

```foundation
fn NewSettingsFromDirectory(schemaId String, directory String) Option<Settings>
```

#### `NewSettingsWithPath`

/ g_settings_new_with_path, for relocatable schemas.

```foundation
fn NewSettingsWithPath(schemaId String, path String) Settings
```

#### `NewStrHashTable`

/ g_hash_table_new (g_str_hash, g_str_equal).

```foundation
fn NewStrHashTable<V>() StrHashTable<V>
```

#### `NewThemedIcon`

/ g_themed_icon_new.

```foundation
fn NewThemedIcon(name String) ThemedIcon
```

#### `NewThemedIconFromNames`

/ g_themed_icon_new_from_names.

```foundation
fn NewThemedIconFromNames(names Vec<String>) ThemedIcon
```

#### `NewThemedIconWithDefaultFallbacks`

/ g_themed_icon_new_with_default_fallbacks.

```foundation
fn NewThemedIconWithDefaultFallbacks(name String) ThemedIcon
```

#### `NewTimeZone`

/ g_time_zone_new: NewTimeZoneIdentifier with UTC when the identifier cannot be loaded.

```foundation
fn NewTimeZone(identifier Option<String>) TimeZone
```

#### `NewTimeZoneIdentifier`

/ g_time_zone_new_identifier: a constant offset, a POSIX TZ rule, or a TZif file under TZDIR; the
/ system zone for None. Zones are cached by identifier, and the system zone while /etc/localtime
/ still resolves to the same name.

```foundation
fn NewTimeZoneIdentifier(identifier Option<String>) Option<TimeZone>
```

#### `NewTimeZoneLocal`

/ g_time_zone_new_local: the zone named by TZ, or the system zone, or UTC.

```foundation
fn NewTimeZoneLocal() TimeZone
```

#### `NewTimeZoneOffset`

/ g_time_zone_new_offset: a constant zone named +hh:mm:ss.

```foundation
fn NewTimeZoneOffset(seconds i32) TimeZone
```

#### `NewTimeZoneUtc`

/ g_time_zone_new_utc.

```foundation
fn NewTimeZoneUtc() TimeZone
```

#### `Ngettext`

/ ngettext of glib/gi18n.h: the singular or plural message for count, translated.

```foundation
fn Ngettext(singular String, plural String, count u64) String
```

#### `NoLaunchContext`

/ A null launch context: launching treats it as no context at all.

```foundation
fn NoLaunchContext() AppLaunchContext
```

#### `Open`

/ g_open: open(2), retried while it fails with EINTR.

```foundation
fn Open(filename String, flags i32, mode i32) i32
```

#### `OpenSchemaSource`

/ g_settings_schema_source_get_default: built once per thread from the schema directories.
/ Returns the default schema source.

```foundation
fn OpenSchemaSource() SettingsSchemaSource
```

#### `OsInfoKeyBugReportUrl`

/ G_OS_INFO_KEY_BUG_REPORT_URL.

```foundation
fn OsInfoKeyBugReportUrl() String
```

#### `OsInfoKeyDocumentationUrl`

/ G_OS_INFO_KEY_DOCUMENTATION_URL.

```foundation
fn OsInfoKeyDocumentationUrl() String
```

#### `OsInfoKeyHomeUrl`

/ G_OS_INFO_KEY_HOME_URL.

```foundation
fn OsInfoKeyHomeUrl() String
```

#### `OsInfoKeyId`

/ G_OS_INFO_KEY_ID.

```foundation
fn OsInfoKeyId() String
```

#### `OsInfoKeyName`

/ G_OS_INFO_KEY_NAME.

```foundation
fn OsInfoKeyName() String
```

#### `OsInfoKeyPrettyName`

/ G_OS_INFO_KEY_PRETTY_NAME.

```foundation
fn OsInfoKeyPrettyName() String
```

#### `OsInfoKeyPrivacyPolicyUrl`

/ G_OS_INFO_KEY_PRIVACY_POLICY_URL.

```foundation
fn OsInfoKeyPrivacyPolicyUrl() String
```

#### `OsInfoKeySupportUrl`

/ G_OS_INFO_KEY_SUPPORT_URL.

```foundation
fn OsInfoKeySupportUrl() String
```

#### `OsInfoKeyVersion`

/ G_OS_INFO_KEY_VERSION.

```foundation
fn OsInfoKeyVersion() String
```

#### `OsInfoKeyVersionCodename`

/ G_OS_INFO_KEY_VERSION_CODENAME.

```foundation
fn OsInfoKeyVersionCodename() String
```

#### `OsInfoKeyVersionId`

/ G_OS_INFO_KEY_VERSION_ID.

```foundation
fn OsInfoKeyVersionId() String
```

#### `ParseUri`

/ g_uri_parse with G_URI_FLAGS_NONE.

```foundation
fn ParseUri(uri String) Result<UriParts, GioError>
```

#### `ParseUriEncoded`

/ g_uri_parse with G_URI_FLAGS_ENCODED: the components keep their %-escapes, except those of
/ unreserved characters; the host is decoded as with G_URI_FLAGS_NONE.

```foundation
fn ParseUriEncoded(uri String) Result<UriParts, GioError>
```

#### `PathBasename`

/ g_path_get_basename.

```foundation
fn PathBasename(path String) String
```

#### `PathDirname`

/ g_path_get_dirname.

```foundation
fn PathDirname(fileName String) String
```

#### `PathErrno`

/ Calls access(path, F_OK) and returns errno when it fails, or 0 when the path is visible.

```foundation
fn PathErrno(path String) i32
```

#### `PathIsAbsolute`

/ g_path_is_absolute.

```foundation
fn PathIsAbsolute(path String) bool
```

#### `PatternMatchSimple`

/ g_pattern_match_simple: '*' matches any run of characters and '?' exactly one, over UTF-8.

```foundation
fn PatternMatchSimple(pattern String, value String) bool
```

#### `Pgettext`

/ C_() of glib/gi18n.h: g_dpgettext2 in the current domain.

```foundation
fn Pgettext(context String, message String) String
```

#### `PollFds`

/ poll(2) over count struct pollfd entries for callers outside the task executor.

```foundation
fn PollFds(entries *u8, count u64, milliseconds i32) i32
```

#### `PollFdsAsync`

/ poll(2) over count struct pollfd entries on the blocking worker pool; a negative wait blocks
/ until an entry is ready, as poll does.

```foundation
task PollFdsAsync(entries *u8, count u64, milliseconds i32) i32
```

#### `PrintfD`

/ A %d, %i or %c argument.

```foundation
fn PrintfD(value i64) PrintfArg
```

#### `PrintfF`

/ A %f, %e or %g argument.

```foundation
fn PrintfF(value f64) PrintfArg
```

#### `PrintfP`

/ A %p argument.

```foundation
fn PrintfP(address u64) PrintfArg
```

#### `PrintfS`

/ A %s argument.

```foundation
fn PrintfS(value String) PrintfArg
```

#### `PrintfU`

/ A %u, %x, %X or %o argument.

```foundation
fn PrintfU(value u64) PrintfArg
```

#### `ProcessEnvironment`

/ g_get_environ: a copy of the process environment as NAME=value entries.

```foundation
fn ProcessEnvironment() Vec<String>
```

#### `QueryDefaultHandler`

/ g_file_query_default_handler: the default application for a URI.

```foundation
fn QueryDefaultHandler(uri String) Result<AppInfo, GioError>
```

#### `QueryFilesystemInfo`

/ g_file_query_filesystem_info on a local path, from statfs as GIO reads it on Linux: no size for NCP
/ and FUSE file systems that report no free blocks. None when statfs fails.

```foundation
fn QueryFilesystemInfo(path String) Option<FilesystemInfo>
```

#### `RandomDouble`

/ g_random_double.

```foundation
fn RandomDouble() f64
```

#### `RandomDoubleRange`

/ g_random_double_range.

```foundation
fn RandomDoubleRange(begin f64, end f64) f64
```

#### `RandomInt`

/ g_random_int.

```foundation
fn RandomInt() u32
```

#### `RandomIntRange`

/ g_random_int_range.

```foundation
fn RandomIntRange(begin i32, end i32) i32
```

#### `RandomSetSeed`

/ g_random_set_seed.

```foundation
fn RandomSetSeed(seed u32) void
```

#### `ReadBytesFile`

/ g_file_get_contents for bytes: at most limit bytes of the file at path, following symbolic links.

```foundation
fn ReadBytesFile(path String, limit u64) Result<own Bytes, HostError>
```

#### `ReadTextFile`

/ g_file_get_contents for text: at most limit bytes of the file at path, following symbolic links.

```foundation
fn ReadTextFile(path String, limit u64) Result<String, HostError>
```

#### `RealPath`

/ realpath: the absolute path without links of an existing file.

```foundation
fn RealPath(path String) Option<String>
```

#### `RegexCompileFlagsCaseless`

/ G_REGEX_CASELESS.

```foundation
fn RegexCompileFlagsCaseless() u32
```

#### `RegexCompileFlagsDotall`

/ G_REGEX_DOTALL.

```foundation
fn RegexCompileFlagsDotall() u32
```

#### `RegexCompileFlagsExtended`

/ G_REGEX_EXTENDED.

```foundation
fn RegexCompileFlagsExtended() u32
```

#### `RegexCompileFlagsMultiline`

/ G_REGEX_MULTILINE.

```foundation
fn RegexCompileFlagsMultiline() u32
```

#### `RegexCompileFlagsOptimize`

/ G_REGEX_OPTIMIZE: accepted and without effect, as in GLib since 2.74.

```foundation
fn RegexCompileFlagsOptimize() u32
```

#### `RegexEscapeString`

/ g_regex_escape_string.

```foundation
fn RegexEscapeString(value String) String
```

#### `RegexMatchFlagsDefault`

/ G_REGEX_MATCH_DEFAULT.

```foundation
fn RegexMatchFlagsDefault() u32
```

#### `RegexReplace`

/ g_regex_replace with compile and match flags 0: replaces every match of pattern in value with replacement.

```foundation
fn RegexReplace(pattern String, value String, replacement String) Result<String, GioError>
```

#### `Remove`

/ g_remove: deletes a file or an empty directory; 0 on success, -1 with errno set otherwise.

```foundation
fn Remove(filename String) i32
```

#### `Rename`

/ g_rename.

```foundation
fn Rename(oldfilename String, newfilename String) i32
```

#### `ResetTypeAssociations`

/ g_app_info_reset_type_associations.

```foundation
fn ResetTypeAssociations(contentType String) Result<void, GioError>
```

#### `Rmdir`

/ g_rmdir: 0, or -1 with errno set.

```foundation
fn Rmdir(filename String) i32
```

#### `SchemaHasKey`

/ Whether a schema called id is installed and has a key called key.

```foundation
fn SchemaHasKey(id String, key String) bool
```

#### `SchemaInstalled`

/ Whether a schema called id is installed, remembered per id like the lookups of a
/ GSettingsSchemaSource that stays open.

```foundation
fn SchemaInstalled(id String) bool
```

#### `SchemaKeyType`

/ The GVariant type string of a key of an installed schema, or an empty string when the schema or the key is missing.

```foundation
fn SchemaKeyType(id String, key String) String
```

#### `SetLogWriter`

/ g_log_set_writer_func: hands every message of the calling thread to a listener as well (domain, level, message).

```foundation
fn SetLogWriter($writer fn(String, String, String) void) void
```

#### `Setenv`

```foundation
fn Setenv(variable String, valueValue String, overwrite bool) bool
```

#### `SettingsDispatch`

/ Reads what the watch descriptor holds or retries a watch that could not start, then announces
/ every key whose value another process changed.

```foundation
fn SettingsDispatch() void
```

#### `SettingsFinish`

/ Waits for the writes that are still on their way to another program, before the end of this one.

```foundation
fn SettingsFinish() void
```

#### `SettingsHasKey`

```foundation
fn SettingsHasKey(settings Settings, key String) bool
```

#### `SettingsSchemaLookup`

/ g_settings_schema_source_lookup on the default source: the schema called id, if it is installed.

```foundation
fn SettingsSchemaLookup(id String) Option<SettingsSchema>
```

#### `SettingsSetStrvList`

```foundation
fn SettingsSetStrvList(settings Settings, key String, $values own List<String>) bool
```

#### `SettingsSync`

/ g_settings_sync: flushes every pending write of the backend.

```foundation
fn SettingsSync() void
```

#### `SettingsWatchDeadline`

/ How many milliseconds a main loop may wait before calling SettingsDispatch, -1 for no limit.

```foundation
fn SettingsWatchDeadline() i64
```

#### `SettingsWatchDescriptor`

/ The descriptor a main loop waits on for changes other processes make to the settings, -1 while
/ there is none; read it again after every SettingsDispatch.

```foundation
fn SettingsWatchDescriptor() i32
```

#### `ShellErrorBadQuoting`

/ GShellError_BAD_QUOTING.

```foundation
fn ShellErrorBadQuoting() i32
```

#### `ShellErrorEmptyString`

/ GShellError_EMPTY_STRING.

```foundation
fn ShellErrorEmptyString() i32
```

#### `ShellErrorFailed`

/ GShellError_FAILED.

```foundation
fn ShellErrorFailed() i32
```

#### `ShellParseArgv`

/ g_shell_parse_argv: parses a command line into an argument vector.

```foundation
fn ShellParseArgv(commandLine String) Result<Vec<String>, GioError>
```

#### `ShellQuote`

/ g_shell_quote: wraps the string in single quotes, closing and reopening around each literal quote.

```foundation
fn ShellQuote(value String) String
```

#### `ShellUnquote`

/ g_shell_unquote: removes shell quoting and backslash escapes from a string.

```foundation
fn ShellUnquote(value String) Result<String, GioError>
```

#### `SpawnCommandLineAsync`

/ g_spawn_command_line_async: runs the parsed command line, found through PATH, with the inherited environment;
/ the child is not reaped by the caller.

```foundation
fn SpawnCommandLineAsync(commandLine String) Result<void, GioError>
```

#### `SpawnCommandLineIn`

/ SpawnCommandLineAsync with the child started in directory, or in the current one when it is "".

```foundation
fn SpawnCommandLineIn(directory String, commandLine String) Result<void, GioError>
```

#### `SpawnDoNotReapChild`

/ G_SPAWN_DO_NOT_REAP_CHILD.

```foundation
fn SpawnDoNotReapChild() u32
```

#### `SpawnErrorAcces`

/ G_SPAWN_ERROR_ACCES.

```foundation
fn SpawnErrorAcces() i32
```

#### `SpawnErrorChdir`

/ G_SPAWN_ERROR_CHDIR.

```foundation
fn SpawnErrorChdir() i32
```

#### `SpawnErrorFailed`

/ G_SPAWN_ERROR_FAILED.

```foundation
fn SpawnErrorFailed() i32
```

#### `SpawnErrorFork`

/ G_SPAWN_ERROR_FORK.

```foundation
fn SpawnErrorFork() i32
```

#### `SpawnErrorInval`

/ G_SPAWN_ERROR_INVAL.

```foundation
fn SpawnErrorInval() i32
```

#### `SpawnErrorIo`

/ G_SPAWN_ERROR_IO.

```foundation
fn SpawnErrorIo() i32
```

#### `SpawnErrorIsdir`

/ G_SPAWN_ERROR_ISDIR.

```foundation
fn SpawnErrorIsdir() i32
```

#### `SpawnErrorLibbad`

/ G_SPAWN_ERROR_LIBBAD.

```foundation
fn SpawnErrorLibbad() i32
```

#### `SpawnErrorLoop`

/ G_SPAWN_ERROR_LOOP.

```foundation
fn SpawnErrorLoop() i32
```

#### `SpawnErrorMfile`

/ G_SPAWN_ERROR_MFILE.

```foundation
fn SpawnErrorMfile() i32
```

#### `SpawnErrorNameTooLong`

/ G_SPAWN_ERROR_NAMETOOLONG.

```foundation
fn SpawnErrorNameTooLong() i32
```

#### `SpawnErrorNfile`

/ G_SPAWN_ERROR_NFILE.

```foundation
fn SpawnErrorNfile() i32
```

#### `SpawnErrorNoent`

/ G_SPAWN_ERROR_NOENT.

```foundation
fn SpawnErrorNoent() i32
```

#### `SpawnErrorNoexec`

/ G_SPAWN_ERROR_NOEXEC.

```foundation
fn SpawnErrorNoexec() i32
```

#### `SpawnErrorNomem`

/ G_SPAWN_ERROR_NOMEM.

```foundation
fn SpawnErrorNomem() i32
```

#### `SpawnErrorNotdir`

/ G_SPAWN_ERROR_NOTDIR.

```foundation
fn SpawnErrorNotdir() i32
```

#### `SpawnErrorPerm`

/ G_SPAWN_ERROR_PERM.

```foundation
fn SpawnErrorPerm() i32
```

#### `SpawnErrorRead`

/ G_SPAWN_ERROR_READ.

```foundation
fn SpawnErrorRead() i32
```

#### `SpawnErrorTooBig`

/ G_SPAWN_ERROR_TOO_BIG.

```foundation
fn SpawnErrorTooBig() i32
```

#### `SpawnErrorTxtbusy`

/ G_SPAWN_ERROR_TXTBUSY.

```foundation
fn SpawnErrorTxtbusy() i32
```

#### `SpawnSearchPath`

/ G_SPAWN_SEARCH_PATH.

```foundation
fn SpawnSearchPath() u32
```

#### `SplitRegexReplacement`

```foundation
fn SplitRegexReplacement(replacement String) Result<Vec<regexReplToken>, GioError>
```

#### `SplitSearchPath`

/ Splits a search path list at colons, keeping empty entries as g_strsplit does.

```foundation
fn SplitSearchPath(value String) Vec<String>
```

#### `Stat`

/ g_stat: the status of the file a path leads to, following symbolic links, or the errno stat sets.

```foundation
fn Stat(filename String) Result<StatBuf, i32>
```

#### `StrChomp`

/ g_strchomp: the string without its trailing ASCII whitespace.

```foundation
fn StrChomp(value String) String
```

#### `StrChug`

/ g_strchug: the string without its leading ASCII whitespace.

```foundation
fn StrChug(value String) String
```

#### `StrHash`

/ g_str_hash: djb2 over the bytes of value, each added as a signed char.

```foundation
fn StrHash(value String) u32
```

#### `StrJoinv`

/ g_strjoinv: the pieces with separator between each pair.

```foundation
fn StrJoinv(separator String, pieces Vec<String>) String
```

#### `StrReplace`

/ g_string_replace with no limit: every non-overlapping find, left to right, becomes the replacement.

```foundation
fn StrReplace(value String, find String, replacement String) String
```

#### `StrSplit`

/ g_strsplit with max_tokens below one: every piece between delimiters, none for an empty string.

```foundation
fn StrSplit(value String, delimiter String) Vec<String>
```

#### `StrSplitSet`

/ g_strsplit_set with max_tokens below one: every piece between any of the delimiter bytes, empty pieces
/ included, none for an empty string.

```foundation
fn StrSplitSet(value String, delimiters String) Vec<String>
```

#### `StrStrip`

/ g_strstrip: g_strchomp (g_strchug (string)).

```foundation
fn StrStrip(value String) String
```

#### `StrToAscii`

/ g_str_to_ascii: value transliterated to ASCII with the rules of fromLocale, or of the LC_CTYPE locale when none is
/ given; characters without a transliteration become "?".

```foundation
fn StrToAscii(value String, fromLocale Option<String>) String
```

#### `StrTokenizeAndFold`

/ g_str_tokenize_and_fold: the words of a text, folded for a search.

```foundation
fn StrTokenizeAndFold(value String) Vec<String>
```

#### `StrdupPrintf`

/ g_strdup_printf: the format with each conversion filled from args in order, as glibc's printf writes them
/ in the current locale (radix and grouping of LC_NUMERIC).

```foundation
fn StrdupPrintf(format String, args [PrintfArg]) String
```

#### `Uname`

/ uname(2), as Posix.utsname () reads it.

```foundation
fn Uname() Option<Utsname>
```

#### `UnicharCategory`

/ The general category of codepoint as the HarfBuzz enumeration.

```foundation
fn UnicharCategory(codepoint u32) u32
```

#### `UnicharCombiningClass`

/ g_unichar_combining_class.

```foundation
fn UnicharCombiningClass(codepoint u32) u32
```

#### `UnicharFullyDecompose`

/ g_unichar_fully_decompose: the full canonical decomposition of codepoint, or the full compatibility
/ decomposition when compat is set; a code point without one decomposes to itself.

```foundation
fn UnicharFullyDecompose(codepoint u32, compat bool) Vec<u32>
```

#### `UnicharIsAlnum`

/ g_unichar_isalnum: a letter or a decimal, letter or other number.

```foundation
fn UnicharIsAlnum(codepoint u32) bool
```

#### `UnicharIsAlpha`

/ g_unichar_isalpha: an uppercase, lowercase, titlecase, modifier or other letter.

```foundation
fn UnicharIsAlpha(codepoint u32) bool
```

#### `UnicharIsGraph`

/ g_unichar_isgraph over the HarfBuzz general category: not control, format, unassigned, surrogate or space separator.

```foundation
fn UnicharIsGraph(codepoint u32) bool
```

#### `UnicharIsMark`

/ g_unichar_ismark: a spacing, enclosing or non-spacing mark.

```foundation
fn UnicharIsMark(codepoint u32) bool
```

#### `UnicharIsdefined`

/ g_unichar_isdefined: a code point that is neither unassigned nor a surrogate.

```foundation
fn UnicharIsdefined(codepoint u32) bool
```

#### `UnicharIslower`

/ g_unichar_islower: a lowercase letter.

```foundation
fn UnicharIslower(codepoint u32) bool
```

#### `UnicharIsspace`

/ g_unichar_isspace: tab, newline, carriage return and form feed, and the space, line and paragraph separators.

```foundation
fn UnicharIsspace(codepoint u32) bool
```

#### `UnicharIstitle`

/ g_unichar_istitle: a titlecase letter.

```foundation
fn UnicharIstitle(codepoint u32) bool
```

#### `UnicharIsupper`

/ g_unichar_isupper: an uppercase letter.

```foundation
fn UnicharIsupper(codepoint u32) bool
```

#### `UnicharScript`

/ g_unichar_get_script as the ISO 15924 tag.

```foundation
fn UnicharScript(codepoint u32) u32
```

#### `UnicharToUtf8`

/ g_unichar_to_utf8: the UTF-8 text of one code point, empty when it is not a scalar value.

```foundation
fn UnicharToUtf8(codepoint u32) String
```

#### `UnicharTolower`

/ g_unichar_tolower.

```foundation
fn UnicharTolower(codepoint u32) u32
```

#### `UnicharTotitle`

/ g_unichar_totitle: the title case of a character, its upper case for a lowercase letter, else the character.

```foundation
fn UnicharTotitle(codepoint u32) u32
```

#### `UnicharToupper`

/ g_unichar_toupper.

```foundation
fn UnicharToupper(codepoint u32) u32
```

#### `UnicodeScriptGreek`

/ HB_SCRIPT_GREEK, the tag Grek.

```foundation
fn UnicodeScriptGreek() u32
```

#### `UnixGuessSystemInternal`

/ guess_system_internal: a mount GIO hides from the user; root is the mount's root path inside its file
/ system, None when unknown.

```foundation
fn UnixGuessSystemInternal(mountPoint String, fsType String, device String, root Option<String>) bool
```

#### `UnixIsMountPathSystemInternal`

/ g_unix_is_mount_path_system_internal: FHS top-level directories, the kernel trees and gvfs mounts.

```foundation
fn UnixIsMountPathSystemInternal(mountPath String) bool
```

#### `UnixIsSystemDevicePath`

/ g_unix_is_system_device_path: pseudo devices; false for an empty path.

```foundation
fn UnixIsSystemDevicePath(devicePath String) bool
```

#### `UnixIsSystemFsType`

/ g_unix_is_system_fs_type: virtual and kernel file system types; false for an empty type.

```foundation
fn UnixIsSystemFsType(fsType String) bool
```

#### `UnixMountEntryAt`

/ g_unix_mount_entry_at: the mount whose mount path is mountPath; the last match wins as later mounts shadow earlier ones.

```foundation
fn UnixMountEntryAt(mountPath String) Option<UnixMountEntry>
```

#### `UnixMountPointOptionsAt`

/ g_unix_mount_point_at: the fstab options for mountPath, if fstab lists it.

```foundation
fn UnixMountPointOptionsAt(mountPath String) Option<String>
```

#### `UnixMounts`

/ g_unix_mounts_get: every line of the mount table of this process.

```foundation
fn UnixMounts() Vec<UnixMountEntry>
```

#### `UnixSocketConnect`

/ connect(2) of fd to a Unix socket address built as GUnixSocketAddress does: G_UNIX_SOCKET_ADDRESS_ABSTRACT when
/ abstract, sized to its name, otherwise G_UNIX_SOCKET_ADDRESS_PATH, a full sockaddr_un. 0 on success, -1 with
/ errno set otherwise; a name that does not fit sun_path fails with ENAMETOOLONG.

```foundation
fn UnixSocketConnect(fd i32, name String, abstract bool) i32
```

#### `Unlink`

/ g_unlink.

```foundation
fn Unlink(filename String) i32
```

#### `Unsetenv`

/ g_setenv: false when the variable exists and overwrite is false is still success, as in GLib.
/ g_unsetenv: removes variable from the environment of this process.

```foundation
fn Unsetenv(variable String) void
```

#### `UriErrorBadAuthParams`

/ G_URI_ERROR_BAD_AUTH_PARAMS.

```foundation
fn UriErrorBadAuthParams() i32
```

#### `UriErrorBadFragment`

/ G_URI_ERROR_BAD_FRAGMENT.

```foundation
fn UriErrorBadFragment() i32
```

#### `UriErrorBadHost`

/ G_URI_ERROR_BAD_HOST.

```foundation
fn UriErrorBadHost() i32
```

#### `UriErrorBadPassword`

/ G_URI_ERROR_BAD_PASSWORD.

```foundation
fn UriErrorBadPassword() i32
```

#### `UriErrorBadPath`

/ G_URI_ERROR_BAD_PATH.

```foundation
fn UriErrorBadPath() i32
```

#### `UriErrorBadPort`

/ G_URI_ERROR_BAD_PORT.

```foundation
fn UriErrorBadPort() i32
```

#### `UriErrorBadQuery`

/ G_URI_ERROR_BAD_QUERY.

```foundation
fn UriErrorBadQuery() i32
```

#### `UriErrorBadScheme`

/ G_URI_ERROR_BAD_SCHEME.

```foundation
fn UriErrorBadScheme() i32
```

#### `UriErrorBadUser`

/ G_URI_ERROR_BAD_USER.

```foundation
fn UriErrorBadUser() i32
```

#### `UriErrorFailed`

/ G_URI_ERROR_FAILED.

```foundation
fn UriErrorFailed() i32
```

#### `UriEscapeString`

/ g_uri_escape_string: percent-encodes every byte outside the unreserved set and
/ reservedCharsAllowed, leaving UTF-8 sequences alone when allowUtf8 is set.

```foundation
fn UriEscapeString(unescaped String, reservedCharsAllowed String, allowUtf8 bool) String
```

#### `UriFileScheme`

/ The scheme g_file_get_uri_scheme reports for a URI: file for local files, else the parsed scheme.

```foundation
fn UriFileScheme(uri String) String
```

#### `UriIsValid`

/ g_uri_is_valid with G_URI_FLAGS_NONE.

```foundation
fn UriIsValid(uri String) Option<GioError>
```

#### `UriPeekScheme`

/ g_uri_peek_scheme: the lowercase scheme of a URI, or none when it has none.

```foundation
fn UriPeekScheme(uri String) Option<String>
```

#### `UriResolveRelativeEncoded`

/ g_uri_resolve_relative with G_URI_FLAGS_ENCODED: uriRef resolved against baseUri as RFC 3986
/ section 5.2.2 describes, its escapes kept.

```foundation
fn UriResolveRelativeEncoded(baseUri String, uriRef String) Result<String, GioError>
```

#### `UriUnescape`

/ g_unescape_uri_string: decodes %-escapes, refusing bad sequences and illegal decoded bytes.

```foundation
fn UriUnescape(value String, illegal String, asciiMustNotBeEscaped bool) Option<String>
```

#### `UserIdOf`

/ The user id of an account name, as getpwnam gives it.

```foundation
fn UserIdOf(name String) Option<u32>
```

#### `UserNameOf`

/ The account name of a user id, as getpwuid gives it.

```foundation
fn UserNameOf(uid u32) Option<String>
```

#### `Usleep`

/ g_usleep: sleeps again for the time left after a signal.

```foundation
fn Usleep(microseconds u64) void
```

#### `Utf8Casefold`

/ g_utf8_casefold.

```foundation
fn Utf8Casefold(value String) String
```

#### `Utf8Collate`

/ g_utf8_collate: both strings normalized with G_NORMALIZE_ALL_COMPOSE, then compared by wcscoll in the collation
/ locale of the environment; by code point when that locale cannot be opened.

```foundation
fn Utf8Collate(left String, right String) i32
```

#### `Utf8CollateFilename`

/ Orders file names as people expect: a dot goes before everything and numbers compare by value.

```foundation
fn Utf8CollateFilename(left String, right String) i32
```

#### `Utf8GetChar`

/ g_utf8_get_char: the code point that starts at byte offset of a valid UTF-8 text, zero past its end.

```foundation
fn Utf8GetChar(value String, offset u64) u32
```

#### `Utf8MakeValidBytes`

/ g_utf8_make_valid over the bytes in [from, to): every invalid byte becomes U+FFFD.

```foundation
fn Utf8MakeValidBytes(data Bytes, from u64, to u64) String
```

#### `Utf8NormalizeNfc`

/ g_utf8_normalize with G_NORMALIZE_NFC: canonical decomposition, canonical ordering of the
/ combining marks, then canonical composition.

```foundation
fn Utf8NormalizeNfc(value String) String
```

#### `Utf8NormalizeNfd`

/ g_utf8_normalize with G_NORMALIZE_NFD.

```foundation
fn Utf8NormalizeNfd(value String) String
```

#### `Utf8NormalizeNfkc`

/ g_utf8_normalize with G_NORMALIZE_ALL_COMPOSE.

```foundation
fn Utf8NormalizeNfkc(value String) String
```

#### `Utf8NormalizeNfkd`

/ g_utf8_normalize with G_NORMALIZE_ALL.

```foundation
fn Utf8NormalizeNfkd(value String) String
```

#### `Utf8OffsetToPointer`

/ g_utf8_offset_to_pointer: the byte position offset characters away from the start of value, as
/ string.index_of_nth_char gives it; negative offsets step back from the start with GLib's stutter stepping.

```foundation
fn Utf8OffsetToPointer(value String, offset i64) i64
```

#### `Utf8PointerToOffset`

/ g_utf8_pointer_to_offset: the characters between two byte positions of value.

```foundation
fn Utf8PointerToOffset(value String, from u64, to u64) i64
```

#### `Utf8Strchr`

/ g_utf8_strchr as a byte offset: the first occurrence of the character, -1 when absent.

```foundation
fn Utf8Strchr(value String, character u64) i64
```

#### `Utf8Strdown`

/ g_utf8_strdown: uppercase and titlecase letters to their full lowercase, with the final sigma and the Turkic and
/ Lithuanian rules of the current locale.

```foundation
fn Utf8Strdown(value String) String
```

#### `Utf8Strrchr`

/ g_utf8_strrchr as a byte offset: the last occurrence of the character, -1 when absent.

```foundation
fn Utf8Strrchr(value String, character u64) i64
```

#### `Utf8Strup`

/ g_utf8_strup: lowercase and titlecase letters to their full uppercase, with the Greek iota subscript, Turkic and
/ Lithuanian rules of the current locale.

```foundation
fn Utf8Strup(value String) String
```

#### `Utf8Validate`

/ g_utf8_validate on a whole string.

```foundation
fn Utf8Validate(value String) bool
```

#### `Utf8ValidateBytes`

/ g_utf8_validate over the bytes in [from, to): complete sequences only, no NUL.

```foundation
fn Utf8ValidateBytes(data Bytes, from u64, to u64) bool
```

#### `Utf8ValidateRange`

/ g_utf8_validate_len over a byte range: complete sequences only, no NUL.

```foundation
fn Utf8ValidateRange(value String, from u64, to u64) bool
```

#### `UuidStringIsValid`

/ g_uuid_string_is_valid: the 36-character form, such as f81d4fae-7dec-11d0-a765-00a0c91e6bf6.

```foundation
fn UuidStringIsValid(value String) bool
```

#### `UuidStringRandom`

/ g_uuid_string_random: a version 4 UUID from the system random source.

```foundation
fn UuidStringRandom() String
```

#### `Warning`

/ g_warning in a caller's log domain.

```foundation
fn Warning(domain String, message String) void
```

#### `XdgSystemConfigDirs`

/ g_get_system_config_dirs: XDG_CONFIG_DIRS split at colons, else /etc/xdg.

```foundation
fn XdgSystemConfigDirs() Vec<String>
```

#### `XdgSystemDataDirs`

/ g_get_system_data_dirs: XDG_DATA_DIRS split at colons, else /usr/local/share/:/usr/share/.

```foundation
fn XdgSystemDataDirs() Vec<String>
```

#### `XdgUserCacheDir`

/ g_get_user_cache_dir: XDG_CACHE_HOME when set and non-empty, else $HOME/.cache.

```foundation
fn XdgUserCacheDir() String
```

#### `XdgUserConfigDir`

/ g_get_user_config_dir: XDG_CONFIG_HOME when set and non-empty, else $HOME/.config.

```foundation
fn XdgUserConfigDir() String
```

#### `XdgUserDataDir`

/ g_get_user_data_dir: XDG_DATA_HOME when set and non-empty, else $HOME/.local/share.

```foundation
fn XdgUserDataDir() String
```

#### `XdgUserRuntimeDir`

/ g_get_user_runtime_dir: XDG_RUNTIME_DIR when set and non-empty, else the user cache directory.

```foundation
fn XdgUserRuntimeDir() String
```

#### `XdgUserStateDir`

/ g_get_user_state_dir: XDG_STATE_HOME when set and non-empty, else $HOME/.local/state.

```foundation
fn XdgUserStateDir() String
```
