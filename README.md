[![ReadyStack](https://readystack.dev/logo.svg)](https://readystack.dev)

**Stable, Open-source Releases, Automated** · [readystack.dev](https://readystack.dev)

[![Docker Hub](https://img.shields.io/badge/Docker%20Hub-readystack%2Fgitea-2496ED?logo=docker&logoColor=white)](https://hub.docker.com/r/readystack/gitea) [![Docker pulls](https://img.shields.io/docker/pulls/readystack/gitea)](https://hub.docker.com/r/readystack/gitea)

# Gitea: ReadyStack build kit

The offline build kit for the Docker image `readystack/gitea:v28.4.0-CE-ubuntu24.04-r4`. It holds what the image is built from (upstream source, base images, toolchain, pinned dependencies) and the documents, so the image can be rebuilt with no network access (`docker build --network=none`).

- Release: [v28.4.0-CE-ubuntu24.04-r4](https://github.com/readystack-dev/gitea/releases/tag/v28.4.0-CE-ubuntu24.04-r4)
- Image: [`docker.io/readystack/gitea:v28.4.0-CE-ubuntu24.04-r4`](https://hub.docker.com/r/readystack/gitea/tags), manifest digest `sha256:2cc4b950d5b2e0c7a26c8e1fc094108f49d4312f17f3c35115c6ec13fd928b0d`
- Product page: https://readystack.dev/products/gitea
- Defects: this repository's Issues (defects recorded from 25 November 2026 on) and https://readystack.dev/defects.html?product=gitea

## The image

SINGLE self-contained container. The gitea Go binary runs with an EMBEDDED sqlite database — no external Postgres/MySQL. The image IS the complete running instance. Web UI + Git over HTTP on :3000; Git over SSH on :2222, served by Gitea's built-in SSH server (the image has no sshd).

## Who uses Gitea and why

Development teams who want a self-hosted Git service with code review, issues and CI/CD in one place.

Gitea is a self-hosted, all-in-one software development service: Git hosting, code review, issue tracking, project boards, a wiki, a package registry and CI/CD in one application.

A typical use: A company must keep its source code on its own servers. Gitea gives its developers repositories, pull requests with code review, issues and a wiki on one internal server, and its built-in CI/CD builds and tests each change there too.

From the upstream project's own description: https://github.com/go-gitea/gitea, https://docs.gitea.com/.

Gitea is distributed under its upstream licence (MIT); the kit contains upstream's source under that licence, and each vendored component under its own.

## Download

From the [v28.4.0-CE-ubuntu24.04-r4 release](https://github.com/readystack-dev/gitea/releases/tag/v28.4.0-CE-ubuntu24.04-r4): `ReadyStack-gitea-v28.4.0-CE-ubuntu24.04-r4.tar.gz` (525.2 MB), SHA-256 `6531608d3286580e10c923abc9b3b0ee6f203ea8712099590e0510b81cb4fe55`.

```sh
sha256sum --check --ignore-missing SHA256SUMS
```

## Verify and rebuild

The rebuild statement is signed with the ReadyStack release key. Check the signature before you rely on it:

```sh
cosign verify-blob --key https://readystack.dev/keys/cosign.pub \
  --bundle ReadyStack-gitea-v28.4.0-CE-ubuntu24.04-r4.rebuild.json.sigstore ReadyStack-gitea-v28.4.0-CE-ubuntu24.04-r4.rebuild.json
```

Unpack with `-p` so file modes are kept, then follow the kit's own README.md and docs/REBUILD.md:

```sh
tar -xpzf ReadyStack-gitea-v28.4.0-CE-ubuntu24.04-r4.tar.gz
cd v28.4.0-CE-ubuntu24.04-r4
less README.md docs/REBUILD.md
```

The build trail (`ReadyStack-gitea-v28.4.0-CE-ubuntu24.04-r4.trail.json`, signed the same way, and its Markdown copy) records how this release was built and checked.

## This repository

`recipe/` holds the kit's recipe files (Dockerfiles, build scripts, pins) as published at https://readystack.dev/products/gitea/recipe. The complete kit is the release download. Each release is a tag here. How to report a vulnerability: [SECURITY.md](SECURITY.md).

## About ReadyStack

**Stable, Open-source Releases, Automated.** ReadyStack releases popular open-source apps every week with every available critical and high security fix applied, plus full documentation, reference data, tests and a build recipe that recreates each release bit-for-bit. Each release is rebuilt from its pinned inputs with the network off, checked against its published digest, signed, and scanned and graded again every day. The images and build kits are free, and ReadyStack is soon to be a nonprofit.

[readystack.dev](https://readystack.dev) · [All products](https://readystack.dev/products.html) · [Build kits on GitHub](https://github.com/readystack-dev) · [Defect log](https://readystack.dev/defects.html) · contact@readystack.dev

— ReadyStack · https://readystack.dev
