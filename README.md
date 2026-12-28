<div align="center">
  <img src="assets/brand/foundation-icon.svg" width="112" alt="Foundation logo">
  <h1>Foundation Registry</h1>
  <p><strong>Publish once. Resolve the same verified package everywhere.</strong></p>
</div>

Foundation Registry is the distribution service for Foundation packages. A release becomes visible
only after its files match the declared digests, `foundationc` accepts the manifest, and the package
passes Foundation checks for Linux, macOS, and Windows. Published versions are immutable.

The service stores ordinary Foundation package trees. The compiler remains responsible for
manifest syntax, dependency resolution, source digests, and package documentation. A registry
does not carry a second package model.

## Public catalog

The public index lives under `index/` on `main`. Each pull request adds one version record at
`index/<package>/<version>.json`. The record pins a public GitHub repository, a full commit,
the package directory, and the compiler snapshot's SHA-256 digest. Foundation Build creates
this pull request with `foundation registry publish .`.

The PR author must own the source repository namespace or be listed in
`owners/<package>.json` on the base branch. Maintainers can add a JSON array of authorized GitHub
logins there for organization packages. Later releases must come from the same source repository.
The workflow verifies the snapshot and checks the package for Linux, macOS, and Windows.
It does not execute package tests, scripts, or workflow files.

Enable the `foundation-catalog` required status on `main`, require a maintainer review,
and require branches to be up to date before merging. The publication workflow writes version
records, package lists, and compiler-generated Markdown to the `catalog` branch. Keep that branch
writable only by the publication workflow and registry maintainers. Run the Catalog workflow on
`main` once to publish the initial empty index.

A published version never changes. To withdraw a version, the registry owner submits a PR adding
`yanks/<package>/<version>.txt` with the reason. New resolutions exclude it, while existing locks
can still download it from its original commit. Installations depend on that commit remaining
public and available.

A package can be deprecated in favor of another one or of a standard library module. The package
owner or the registry owner submits a PR that adds `deprecations/<package>.json`:

```json
{"schema":"foundation.github.deprecation/v1","name":"example","reason":"Part of the standard library since Foundation 1.7.4","replacement":"std.example"}
```

`replacement` is optional. The versions stay available, and Foundation Build prints the reason when a
project requires the package. A later PR can edit or remove the file. The catalog carries the notice
in `packages/<package>/deprecation.json` and in the `deprecated` field of `index.json`.

## Self-hosted HTTP service

The remaining sections describe the optional HTTP server and its publication protocol.

## Run

Build the server with a current Foundation SDK:

```sh
foundationc build . -o build/foundation-registry
```

Set a publication token containing at least 32 bytes, then start the server:

```sh
FOUNDATION_REGISTRY_TOKEN='replace-with-a-long-random-secret' \
  ./build/foundation-registry
```

The server listens on `127.0.0.1:8080`. These environment values change its runtime settings:

| Name | Default | Purpose |
| --- | --- | --- |
| `FOUNDATION_REGISTRY_ADDRESS` | `127.0.0.1` | Listener address |
| `FOUNDATION_REGISTRY_PORT` | `8080` | Listener port |
| `FOUNDATION_REGISTRY_ROOT` | `registry-data` | Package, session, and checksum-log root |
| `FOUNDATION_COMPILER` | `foundationc` | Compiler used to inspect and verify releases |
| `FOUNDATION_REGISTRY_TOKEN` | none | Required bearer token for publication |

`GET /healthz` reports listener health. `GET /readyz` also checks the storage roots and checksum
checkpoint before reporting readiness.

## Publish

Publication is a bounded, resumable sequence. Start a session with package metadata, declare each
file in sorted path order, upload its base64url chunks, and commit the session. A chunk decodes to at
most 720 KiB, so uploads stay below the Foundation HTTP request limit.

```text
POST /v1/publish
PUT  /v1/publish/{session}/manifest/{index}
PUT  /v1/publish/{session}/chunks/{index}/{chunk}
POST /v1/publish/{session}/commit
```

Every request in this sequence requires `Authorization: Bearer <token>`. File metadata includes the
portable relative path, byte length, SHA-256 digest, chunk count, and executable bit. A package may
contain at most 8,192 files and 256 MiB in total. Symbolic links, lock files, registry metadata,
repository metadata, and paths that are not portable across supported hosts are rejected.

Commit reconstructs the package beneath a filesystem root that does not follow symbolic links.
The compiler then inspects the package, derives its canonical source digest, checks each supported
target, and generates the documentation served with the release. Nothing appears in the catalog
before that sequence succeeds.

## Read

Public endpoints do not require the publication token:

| Endpoint | Result |
| --- | --- |
| `GET /v1/search?q=value` | Matching releases, limited to 100 |
| `GET /v1/packages/{name}` | Published versions for one package |
| `GET /v1/packages/{name}/{version}` | Release metadata and compiler digest |
| `GET /v1/packages/{name}/{version}/files` | File index with individual digests |
| `GET /v1/packages/{name}/{version}/files/{path}` | Original package bytes |
| `GET /v1/packages/{name}/{version}/documentation` | Compiler-generated Markdown |
| `GET /v1/checkpoint` | Current append-only checksum checkpoint |
| `GET /v1/log/{sequence}` | One checksum-log entry |

Each successful publication extends a SHA-256 chain. Release metadata records the corresponding
sequence and hash, which lets mirrors detect missing or reordered entries. Transport authentication
and TLS termination belong at the deployment boundary; the checksum chain is not described as a
signature.

## Storage

The registry root keeps publication sessions separate from visible releases. Package files are
stored under `registry/<name>/<version>`, which is also the layout accepted by
`foundationc --registry`. Service metadata lives in a reserved directory inside each release and
cannot be fetched through the package-file endpoint.

Back up the complete registry root as one unit. Package versions never change after publication,
while the checksum head advances once for each accepted release.

Stop the service before a file copy, or use an atomic volume snapshot while it is running. Restore
the complete root into an empty directory, including `sessions`, `registry`, and `log`, then start
the service against that directory. Startup recovery completes a publication that reached the
checksum log but not the visible release record. A client may retry the same commit when a process
stopped earlier in the verification stage. Check `/readyz`, then compare `/v1/checkpoint` with the
checkpoint recorded by the backup job before accepting traffic.

## License

Foundation Registry is distributed under either the [MIT License](LICENSE-MIT) or the
[Apache License 2.0](LICENSE-APACHE), at your option.
