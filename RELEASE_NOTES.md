# Gitea v28.4.0 — ReadyStack release `v28.4.0-CE-ubuntu24.04-r4`

Generated 2026-12-09 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/gitea:v28.4.0-CE-ubuntu24.04-r4` (linux/amd64). Index digest `sha256:2cc4b950d5b2e0c7a26c8e1fc094108f49d4312f17f3c35115c6ec13fd928b0d` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:bdecbd85cdbb5ed71b1f2576b839a73f86d0e4841a6bd8b96f1f4474cae57da9` [`TARGET_DIGEST.txt`].
- **Upstream:** Gitea v28.4.0 built from source at `v28.4.0` of https://github.com/go-gitea/gitea — upstream notes: https://github.com/go-gitea/gitea/releases/tag/v28.4.0 [`docs/provenance/BUILD_RECIPE.json`].
- **Build:** `source-rebuild-go`, compiled offline with `--network=none`.
- **Supersedes:** ReadyStack release `v28.4.0-CE-ubuntu24.04-r3`.

## What changed in this release

- Upstream version unchanged (v28.4.0); ReadyStack rebuild.
- Gitea v28.4.0 is unchanged from the release this supersedes (v28.4.0-CE-ubuntu24.04-r3); this release rebuilds it. Changes: the Go toolchain moves from 1.27.4 to 1.27.5 (the binary now prints go1.27.5), libc6 moves from 2.39-0ubuntu8.12 to 2.39-0ubuntu8.13 (CVE-2026-136270), libc-bin moves from 2.39-0ubuntu8.12 to 2.39-0ubuntu8.13 (UBUNTU-CVE-2026-100290, UBUNTU-CVE-2026-115819, UBUNTU-CVE-2026-121758, UBUNTU-CVE-2026-124024, ...), and libexpat1 moves from 2.6.1-2ubuntu0.8 to 2.6.1-2ubuntu0.9 (CVE-2026-139881, CVE-2026-141595, CVE-2026-141596, UBUNTU-CVE-2026-139881, ...). Settings, ports and data volumes are those of v28.4.0-CE-ubuntu24.04-r3: replace the container with this image on the same volumes.

## Security status at release (measured 2026-12-09)

- **Docker Scout:** 0 fixable critical/high vulnerabilities after 1 OpenVEX statement of ours (`docs/security/VEX.openvex.json`; Docker Scout's default policy does not read them and counts it as fixable); runs as `gitea` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r4` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:bdecbd85cdbb5ed71b1f2576b839a73f86d0e4841a6bd8b96f1f4474cae57da9`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 39 of 39 use cases passed (40 authored, 39 kept in the suite; 1 not exercised, see below) against the running image [`docs/validation/test-results.json`].
- 1 further authored check was not exercised and is not counted above: it used a method this release's API does not offer on that path (listed under Not exercised in `docs/validation/FAILED_TESTS.md`).

## Known issues

- None found (reviewed by held semantic review (Claude) on 2026-12-09).

## Defects fixed

- 7 problems found before release and fixed before it shipped (7 by review); each is listed in `docs/defects/defects.json`.

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r4
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

