# Contributing to Foundation Registry

Foundation Registry owns package transport, immutable publication, indexing, documentation
delivery, authentication, and its checksum log. `foundationc` owns manifest syntax, dependency
resolution, source digests, compilation, and documentation generation. Do not reproduce compiler
logic in the service. A change that needs new package semantics belongs in Foundation Lang first.

Source, tests, documentation, commit messages, and review text use English and ASCII. Foundation
source follows the Foundation Code Standard. Keep a signature on one line under 100 columns. When
it does not fit, leave `(` at the end of the first line, put one parameter on each following line,
and place `)` on its own line. Comments explain contracts or a failure boundary; they do not narrate
direct code.

## Development workflow

Use a current Foundation SDK and keep generated output under `build/`:

```sh
foundationc package resolve .
foundationc imports --write .
foundationc format --write .
foundationc check .
foundationc lint .
FOUNDATION_TEST_COMPILER="$(command -v foundationc)" foundationc test .
foundationc build . -o build/foundation-registry
```

Before review, repeat import organization and formatting with `--check`. Run the full publication
test with the same compiler that will build the server. Start the resulting executable with a fresh
storage root, request `/healthz`, and confirm that a publication endpoint rejects a missing token.

## Package boundary

Publication data is untrusted. Validate every count before allocation, reject paths that can escape
their root, and use the secure tree APIs for package files. Never follow a symbolic link supplied by
a publisher. Compare bearer tokens in constant time and keep their storage outside diagnostic text.
Public errors identify a failure class without exposing a host path, process environment, compiler
command, or token.

Versions are immutable. A failed package cannot leave a visible release. Compiler checks must cover
Linux, macOS, and Windows before the release record is written. File and package digests are checked
before data enters the catalog. Any change to the checksum format requires a new schema identifier
and compatibility coverage for existing entries.

Tests assert observable behavior. Add a negative case for each validation or authorization rule.
Storage tests use fresh roots and remove them when complete. Network tests bind only to loopback and
must not depend on a public service.

Use a short Conventional Commit subject such as `feat: publish verified packages` or
`fix: reject reserved package paths`. Keep commits subject-only unless a compatibility tradeoff is
not visible in the diff. Do not add attribution trailers, generated source, local state, planning
notes, transcripts, or tool-specific residue.

The repository and service remain private until the maintainer approves a visibility change. Run
the complete publication scrub before any repository, release, artifact, log, or documentation is
shared outside its current boundary.
