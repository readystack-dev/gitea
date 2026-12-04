# Gitea v28.4.0 — ReadyStack release `v28.4.0-CE-ubuntu24.04-r3`

Generated 2026-12-04 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/gitea:v28.4.0-CE-ubuntu24.04-r3` (linux/amd64). Index digest `sha256:dcdca26cb72a2a49c7210e432830f923e915306179ced4a97c5cdde895493979` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:e0cbc5365ae90c2f916d0c0fe6effbf5f990f6812dbc721267b39aa39c31daf1` [`TARGET_DIGEST.txt`].
- **Upstream:** Gitea v28.4.0 built from source at `v28.4.0` of https://github.com/go-gitea/gitea — upstream notes: https://github.com/go-gitea/gitea/releases/tag/v28.4.0 [`docs/provenance/BUILD_RECIPE.json`].
- **Build:** `source-rebuild-go`, compiled offline with `--network=none`.
- **Supersedes:** ReadyStack release `v28.4.0-CE-ubuntu24.04-r2`.

## What changed in this release

- Upstream version unchanged (v28.4.0); ReadyStack rebuild.
- Gitea v28.4.0 is unchanged from the release this supersedes (v28.4.0-CE-ubuntu24.04-r2); this release rebuilds it. Settings, ports and data volumes are those of v28.4.0-CE-ubuntu24.04-r2: replace the container with this image on the same volumes.

## Security status at release (measured 2026-12-04)

- **Docker Scout:** 0 fixable critical/high vulnerabilities after 1 OpenVEX statement of ours (`docs/security/VEX.openvex.json`; Docker Scout's default policy does not read them and counts it as fixable); runs as `gitea` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r3` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:e0cbc5365ae90c2f916d0c0fe6effbf5f990f6812dbc721267b39aa39c31daf1`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 31 of 32 use cases passed (32 authored) against the running image [`docs/validation/test-results.json`].
- Failed cases are listed in `docs/validation/FAILED_TESTS.md`.

## Known issues

- Build-time check `gitea-signing-key-pub` (GET /api/v1/signing-key.pub) returned 404, expected 200.

## Defects fixed

- 2 problems found before release and fixed before it shipped (2 by review); each is listed in `docs/defects/defects.json`.

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r3
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

