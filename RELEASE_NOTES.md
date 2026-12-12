# Gitea v28.4.0 — ReadyStack release `v28.4.0-CE-ubuntu24.04-r5`

Generated 2026-12-12 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/gitea:v28.4.0-CE-ubuntu24.04-r5` (linux/amd64). Index digest `sha256:6d8d60072fb22e3b8f4ec4609e162472d262e0299bdabc2ab835b26df3cf0e76` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:f782674d92f67d7424e0b1e5b6d7eea2dba93e36925d0d3079f3ce8dd1c3967e` [`TARGET_DIGEST.txt`].
- **Upstream:** Gitea v28.4.0 built from source at `v28.4.0` of https://github.com/go-gitea/gitea — upstream notes: https://github.com/go-gitea/gitea/releases/tag/v28.4.0 [`docs/provenance/BUILD_RECIPE.json`].
- **Build:** `source-rebuild-go`, compiled offline with `--network=none`.
- **Supersedes:** ReadyStack release `v28.4.0-CE-ubuntu24.04-r4`.

## What changed in this release

- Upstream version unchanged (v28.4.0); ReadyStack rebuild.
- Gitea v28.4.0 is unchanged from the release this supersedes (v28.4.0-CE-ubuntu24.04-r4); this release rebuilds it. Changes: gcc-14-base moves from 14.2.0-4ubuntu2~24.04.1 to 14.2.0-4ubuntu2~24.04.2 (CVE-2026-102010, UBUNTU-CVE-2026-102010). Settings, ports and data volumes are those of v28.4.0-CE-ubuntu24.04-r4: replace the container with this image on the same volumes.

## Security status at release (measured 2026-12-12)

- **Docker Scout:** 0 fixable critical/high vulnerabilities after 1 OpenVEX statement of ours (`docs/security/VEX.openvex.json`; Docker Scout's default policy does not read them and counts it as fixable); runs as `gitea` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r5` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:f782674d92f67d7424e0b1e5b6d7eea2dba93e36925d0d3079f3ce8dd1c3967e`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 41 of 43 use cases passed (44 authored, 43 kept in the suite; 1 not exercised, see below) against the running image [`docs/validation/test-results.json`].
- Failed cases are listed in `docs/validation/FAILED_TESTS.md`.
- 1 further authored check was not exercised and is not counted above: it named a path that is not part of this product's API (listed under Not exercised in `docs/validation/FAILED_TESTS.md`).

## Known issues

- Build-time check `gitea-api-signing-key-gpg` (GET /api/v1/signing-key.gpg) returned 404, expected 200.
- Build-time check `gitea-api-signing-key-pub` (GET /api/v1/signing-key.pub) returned 404, expected 200.

## Defects fixed

- 3 problems found before release and fixed before it shipped (3 by review); each is listed in `docs/defects/defects.json`.

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r5
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

