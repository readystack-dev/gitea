# Provenance — Gitea (`v28.4.0-CE-ubuntu24.04-r1`)

Every item below is copied from a record in this archive; the record is named in brackets.

## Source

- Upstream repository: https://github.com/go-gitea/gitea.git
- Revision built: `v28.4.0` (commit `0b5dfdeeeaadf6350314246c5936b53cce38170c`)
- Source tree: `e9ec241aa9f0dce9afcb6de6d8c3532c4aa71540c90500111c7832b99cf007b8` over 6376 files [`docs/provenance/SOURCE_TREE_HASH.json`]
- Community Edition only: enterprise code is removed or refused before the build (CE audit at acquire).

## Build

- Method: `source-rebuild-go`; base image `ubuntu:24.04@sha256:9c7f200c07e3d4a03e7249d2c16bf66a51120fb876aa2242cf31451412543289`
- Compiled with `--network=none` from vendored source, dependencies and base images; BuildKit pinned to `moby/buildkit:v0.31.2` (shipped in `toolchain/`).
- SOURCE_DATE_EPOCH: `1795576349` [`SOURCE_DATE_EPOCH.txt`]
- Frozen inputs: [`docs/provenance/FREEZE_MANIFEST.json`], build recipe: [`docs/provenance/BUILD_RECIPE.json`].

## Output

- Published image: `readystack/gitea:v28.4.0-CE-ubuntu24.04-r1` — index digest `sha256:e4117087a03b765fc80738a6545d9350f1595fa29db48fccaddcc9984b847192` [`docs/provenance/LOCKED_DIGEST.txt`]
- linux/amd64 image digest `sha256:4c3fe7823356b4b7ddde82b00097db482eee12662a31e0b5b125817f588f1522` — reproduced from this archive before publishing [`docs/provenance/REPRO_VERIFICATION.json`].

## Attestations and signature

- SBOM + SLSA provenance attached to the image: attached: an SPDX SBOM and SLSA v1 provenance [`docs/provenance/SCOUT_VERDICT.json`]
- cosign signature by the ReadyStack release key: verified before publishing. Check it: `cosign verify --key https://readystack.dev/keys/cosign.pub readystack/gitea:v28.4.0-CE-ubuntu24.04-r1`

## Pinned inputs, and why

- 34 pinned inputs, each with where it came from, why this one, how it was checked and when it was decided: `docs/PINS.md` [`docs/provenance/PINS.json`] (upstream source 2, base and build images 3, image digests 2, language runtimes and toolchains 1, dependency versions readystack sets 3, pins in the kit's dockerfiles 20, readystack's build engine 1, dependencies upstream chose 2).

## Build trail

- How this release passed through the ReadyStack harness, record by record (every chain, drive, stage, review round, defect and check, each naming the record it is copied from): `ReadyStack-gitea-v28.4.0-CE-ubuntu24.04-r1.trail.json`, published beside this archive and signed with the release key (`ReadyStack-gitea-v28.4.0-CE-ubuntu24.04-r1.trail.json.sigstore`), and readable at https://readystack.dev/products/gitea/trail/v28.4.0-CE-ubuntu24.04-r1.

