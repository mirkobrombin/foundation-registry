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
