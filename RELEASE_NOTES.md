# Gitea v28.4.0 — ReadyStack release `v28.4.0-CE-ubuntu24.04-r1`

Generated 2026-11-28 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/gitea:v28.4.0-CE-ubuntu24.04-r1` (linux/amd64). Index digest `sha256:e4117087a03b765fc80738a6545d9350f1595fa29db48fccaddcc9984b847192` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:4c3fe7823356b4b7ddde82b00097db482eee12662a31e0b5b125817f588f1522` [`TARGET_DIGEST.txt`].
- **Upstream:** Gitea v28.4.0 built from source at `v28.4.0` of https://github.com/go-gitea/gitea — upstream notes: https://github.com/go-gitea/gitea/releases/tag/v28.4.0 [`docs/provenance/BUILD_RECIPE.json`].
- **Build:** `source-rebuild-go`, compiled offline with `--network=none`.
- **Supersedes:** ReadyStack release `v28.3.0-CE-ubuntu24.04-r3`.

## What changed in this release

- Upstream version v28.3.0 → v28.4.0.
- This release moves Gitea from 28.3.0 to 28.4.0, a release of upstream's newer 28.4.x line. Upstream's release notes list what changed: https://github.com/go-gitea/gitea/releases/tag/v28.4.0

## Security status at release (measured 2026-11-28)

- **Docker Scout:** 0 fixable critical/high vulnerabilities after 1 OpenVEX statement of ours (`docs/security/VEX.openvex.json`; Docker Scout's default policy does not read them and counts it as fixable); runs as `gitea` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r1` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:4c3fe7823356b4b7ddde82b00097db482eee12662a31e0b5b125817f588f1522`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 38 of 41 use cases passed (41 authored) against the running image [`docs/validation/test-results.json`].
- Failed cases are listed in `docs/validation/FAILED_TESTS.md`.

## Known issues

- **medium** (ReadyStack package): CVE-2026-123158 in openssh-client 1:9.6p1-3ubuntu13.20 is on CISA's Known Exploited Vulnerabilities list — CVE-2026-123158 (https://alpinelinux.org/posts/2026-11-05-openssh-password-authentication-bypass/) [`RSD-gitea-838f5aee55`] (carried from `v28.3.0-CE-ubuntu24.04-r1`, recorded there as `RSD-gitea-89db180e6b`)
- Build-time check `api-signing-key-pub` (GET /api/v1/signing-key.pub) returned 404, expected 200.
- Build-time check `api-token-probe` (GET /api/v1/token) returned 404, expected 200.
- Build-time check `api-signing-key-gpg` (GET /api/v1/signing-key.gpg) returned 404, expected 200.

## Defects fixed

- 6 problems found before release and fixed before it shipped (6 by review); each is listed in `docs/defects/defects.json`.

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r1
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

