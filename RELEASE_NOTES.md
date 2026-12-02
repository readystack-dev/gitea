# Gitea v28.4.0 — ReadyStack release `v28.4.0-CE-ubuntu24.04-r2`

Generated 2026-12-02 from this release's build records and strategy. Statements that come from a single record name it in brackets; the others come from this release's strategy and build log.

## Release

- **Image:** `readystack/gitea:v28.4.0-CE-ubuntu24.04-r2` (linux/amd64). Index digest `sha256:5c4284d56c67b0cad7e3a01d08bdda7f15901e3e0d5de28366b6e78c8c48e3c3` [`docs/provenance/LOCKED_DIGEST.txt`].
- **Image manifest digest:** `sha256:7a84ff817ea922ab72b92fda6fe0b425895c976246bc09b405d6290e9a45a90b` [`TARGET_DIGEST.txt`].
- **Upstream:** Gitea v28.4.0 built from source at `v28.4.0` of https://github.com/go-gitea/gitea — upstream notes: https://github.com/go-gitea/gitea/releases/tag/v28.4.0 [`docs/provenance/BUILD_RECIPE.json`].
- **Build:** `source-rebuild-go`, compiled offline with `--network=none`.
- **Supersedes:** ReadyStack release `v28.4.0-CE-ubuntu24.04-r1`.

## What changed in this release

- Upstream version unchanged (v28.4.0); ReadyStack rebuild.
- Gitea v28.4.0 is unchanged from the release this supersedes (v28.4.0-CE-ubuntu24.04-r1); this release rebuilds it. Changes: the image is rebuilt on the current ubuntu:24.04 image (sha256:261d8cb462e9…), which its maintainers updated after v28.4.0-CE-ubuntu24.04-r1 was built on sha256:9c7f200c07e3…. Settings, ports and data volumes are those of v28.4.0-CE-ubuntu24.04-r1: replace the container with this image on the same volumes.

## Security status at release (measured 2026-12-02)

- **Docker Scout:** 0 fixable critical/high vulnerabilities after 1 OpenVEX statement of ours (`docs/security/VEX.openvex.json`; Docker Scout's default policy does not read them and counts it as fixable); runs as `gitea` (non-root); SBOM + provenance attestations present (SPDX SBOM + SLSA v1) [`docs/provenance/SCOUT_VERDICT.json`].
- **OSV cross-check:** no fixable critical/high vulnerability beyond Docker Scout's findings.
- **Signature:** cosign signature verified by ReadyStack's release gate before publishing; check it yourself with `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r2` (signatures are recorded in the public Sigstore transparency log).
- **ReadyStack release check at release:** passed (ReadyStack's own test, not a Docker Scout grade). Vulnerabilities are disclosed every day and the image never changes, so it is re-checked daily, beside Docker Scout's own dated grade, at https://readystack.dev/queue.

## Reproducibility

Rebuilds offline from this archive to the identical image digest `sha256:7a84ff817ea922ab72b92fda6fe0b425895c976246bc09b405d6290e9a45a90b`: run `./BUILD_OFFLINE.sh`, then `./VERIFY_OFFLINE.sh` (add `--online` to confirm the Docker Hub tag holds the same digest). Before publishing, ReadyStack rebuilt the kit with `./BUILD_OFFLINE.sh` and compared the result with the published digest [`docs/provenance/REPRO_VERIFICATION.json`], then ran `./BUILD_OFFLINE.sh` and `./VERIFY_OFFLINE.sh` from this archive (without `--online`).

## Validation

- 12 of 12 use cases passed (12 authored) against the running image [`docs/validation/test-results.json`].

## Known issues

- None found (reviewed by held semantic review (Claude) on 2026-12-02).

## Defects fixed

- 3 problems found before release and fixed before it shipped (2 by review, 1 by scan); each is listed in `docs/defects/defects.json`.

## Verify this archive

```
sha256sum -c CHECKSUMS.sha256
./BUILD_OFFLINE.sh && ./VERIFY_OFFLINE.sh --online
cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r2
```

ReadyStack records every signature in the public Sigstore transparency log (Rekor), so the command needs no extra flags.

