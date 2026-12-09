# Provenance — Gitea (`v28.4.0-CE-ubuntu24.04-r4`)

Every item below is copied from a record in this archive; the record is named in brackets.

## Source

- Upstream repository: https://github.com/go-gitea/gitea.git
- Revision built: `v28.4.0` (commit `0b5dfdeeeaadf6350314246c5936b53cce38170c`)
- Source tree: `e9ec241aa9f0dce9afcb6de6d8c3532c4aa71540c90500111c7832b99cf007b8` over 6376 files [`docs/provenance/SOURCE_TREE_HASH.json`]
- Community Edition only: enterprise code is removed or refused before the build (CE audit at acquire).

## Build

- Method: `source-rebuild-go`; base image `ubuntu:24.04@sha256:261d8cb462e9e7dba34577fd5e443220b1d9cc650157958bbab4523a5c5124e2`
- Compiled with `--network=none` from vendored source, dependencies and base images; BuildKit pinned to `moby/buildkit:v0.31.2` (shipped in `toolchain/`).
- SOURCE_DATE_EPOCH: `1796800967` [`SOURCE_DATE_EPOCH.txt`]
- Frozen inputs: [`docs/provenance/FREEZE_MANIFEST.json`], build recipe: [`docs/provenance/BUILD_RECIPE.json`].

## Output

- Published image: `readystack/gitea:v28.4.0-CE-ubuntu24.04-r4` — index digest `sha256:2cc4b950d5b2e0c7a26c8e1fc094108f49d4312f17f3c35115c6ec13fd928b0d` [`docs/provenance/LOCKED_DIGEST.txt`]
- linux/amd64 image digest `sha256:bdecbd85cdbb5ed71b1f2576b839a73f86d0e4841a6bd8b96f1f4474cae57da9` — reproduced from this archive before publishing [`docs/provenance/REPRO_VERIFICATION.json`].

## Attestations and signature

- SBOM + SLSA provenance attached to the image: attached: an SPDX SBOM and SLSA v1 provenance [`docs/provenance/SCOUT_VERDICT.json`]
- cosign signature by the ReadyStack release key: verified before publishing. Check it: `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r4`

## Pinned inputs, and why

- 34 pinned inputs, each with where it came from, why this one, how it was checked and when it was decided: `docs/PINS.md` [`docs/provenance/PINS.json`] (upstream source 2, base and build images 3, image digests 2, language runtimes and toolchains 1, dependency versions readystack sets 3, pins in the kit's dockerfiles 20, readystack's build engine 1, dependencies upstream chose 2).

## Build trail

- How this release passed through the ReadyStack harness, record by record (every chain, drive, stage, review round, defect and check, each naming the record it is copied from): `ReadyStack-gitea-v28.4.0-CE-ubuntu24.04-r4.trail.json`, published beside this archive and signed with the release key (`ReadyStack-gitea-v28.4.0-CE-ubuntu24.04-r4.trail.json.sigstore`), and readable at https://readystack.dev/products/gitea/trail/v28.4.0-CE-ubuntu24.04-r4.

