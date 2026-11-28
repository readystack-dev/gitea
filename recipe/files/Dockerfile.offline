# =====================================================================
# L-009 HERMETIC OFFLINE BUILD (gitea) — the canonical, attestation-
# producing build, run by build_kit's L-009 buildx:
#   docker buildx build --builder readystack-builder-max --network=none
#     --attest type=provenance,mode=max --attest type=sbom --push <git-context>
#
# Pinned-public-base + vendored model (self-contained; no FROM gitea-base:offline):
#   - golang + ubuntu pinned BY DIGEST (same digests as caddy/traefik — warm in the
#     builder cache; RUN steps are --network=none hermetic)
#   - vendored/git-lfs-src + vendored/gitea-src : fully-vendored Go trees + the prebuilt
#     gitea frontend (materialized by `make build` in the vendor stage), GOPROXY=off
#   - vendored/debs : apt CVE-upgrade closure + gitea runtime pkgs, dpkg offline
# Two binaries: git-lfs (CGO off) + gitea (CGO on for sqlite, tags bindata+sqlite).
# =====================================================================
FROM golang:1.27.4-bookworm@sha256:4fa7c968ba93f1635670522dbb01a2c78150443e1385746924566079f36570ea AS lfs
WORKDIR /lfs
COPY vendored/git-lfs-src/ .
ENV CGO_ENABLED=0 GOTOOLCHAIN=local GOFLAGS="-buildvcs=false -mod=vendor" GOPROXY=off
RUN go build -trimpath -ldflags="-s -w -X github.com/git-lfs/git-lfs/v3/config.Version=3.8.0" -o /git-lfs . && /git-lfs version && \
    test "$(go version -m /git-lfs | awk '$1=="dep" && $2=="github.com/klauspost/compress" {print $3}')" = v1.20.2

FROM golang:1.27.4-bookworm@sha256:4fa7c968ba93f1635670522dbb01a2c78150443e1385746924566079f36570ea AS gitea
WORKDIR /src
COPY vendored/gitea-src/ .
ENV CGO_ENABLED=1 GOTOOLCHAIN=local GOFLAGS="-mod=vendor" GOPROXY=off
RUN go build -trimpath -tags "bindata timetzdata sqlite sqlite_unlock_notify" \
      -ldflags "-s -w -X main.Version=28.4.0 -X 'main.Tags=bindata timetzdata sqlite sqlite_unlock_notify'" \
      -o gitea . && ./gitea --version

FROM ubuntu:24.04@sha256:9c7f200c07e3d4a03e7249d2c16bf66a51120fb876aa2242cf31451412543289
ENV DEBIAN_FRONTEND=noninteractive
# Offline apt: dpkg-install the vendored closure (CVE upgrades + gitea runtime pkgs:
# git sqlite3 ca-certificates openssh-client gnupg2 tzdata curl). --skip-same-version passes + configure-a; fails unless every vendored deb is ii at its version (L-A106).
# vendored/debs: bind-mounted (read-only), so never a layer of the image (kit migration vendored-bind-mount)
RUN --mount=type=bind,source=vendored/debs,target=/tmp/debs \
    set --; for f in /tmp/debs/*.deb; do [ -e "$f" ] && set -- "$@" "$f"; done; \
    for pass in 1 2 3 4 5; do [ $# -eq 0 ] || dpkg -i --skip-same-version "$@" >/dev/null 2>&1 && break; done; \
    dpkg --configure -a && bad= && for d in "$@"; do p=$(dpkg-deb -f "$d" Package) v=$(dpkg-deb -f "$d" Version); \
      case "$(dpkg-query -W -f='${Version} ${db:Status-Abbrev}' "$p" 2>/dev/null)" in "$v ii"*) ;; *) bad="$bad $p=$v" ;; esac; done && \
    { [ -z "$bad" ] || { echo "vendored debs not installed at their vendored version:$bad" >&2; false; }; } && \
    rm -rf /var/lib/apt/lists/*
RUN groupadd -r gitea && useradd -r -g gitea -d /var/lib/gitea -m gitea && \
    mkdir -p /data /etc/gitea && chown -R gitea:gitea /data /etc/gitea
COPY --from=lfs /git-lfs /usr/local/bin/git-lfs
COPY --from=gitea /src/gitea /usr/local/bin/gitea
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod 755 /usr/local/bin/gitea /usr/local/bin/git-lfs /usr/local/bin/entrypoint.sh
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s \
  CMD curl -fsS http://127.0.0.1:3000/api/healthz || exit 1
USER gitea
EXPOSE 3000 2222
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
# >>> readystack OCI labels: strategies/gitea.json image_labels plus the standard OCI labels,
# the set a generated kit carries (gen_dockerfile.label_lines). Written by scripts/kit_migrations.py;
# scripts/retarget.py re-renders it with every retarget. Never edit it by hand.
LABEL org.opencontainers.image.licenses="MIT"
LABEL org.opencontainers.image.title="Gitea"
LABEL org.opencontainers.image.description="Gitea provides a complete, self-contained Git service that eliminates complex infrastructure requirements. Users gain immediate access to web and SSH repositories without managing external databases or orchestration tools."
LABEL org.opencontainers.image.source="https://github.com/readystack-dev/gitea"
LABEL org.opencontainers.image.version="v28.4.0-CE-ubuntu24.04-r1"
LABEL org.opencontainers.image.revision="0b5dfdeeeaadf6350314246c5936b53cce38170c"
LABEL readystack.upstream.source="https://github.com/go-gitea/gitea.git"
LABEL org.opencontainers.image.url="https://readystack.dev/products/gitea"
LABEL org.opencontainers.image.documentation="https://github.com/readystack-dev/gitea#readme"
LABEL org.opencontainers.image.authors="ReadyStack <contact@readystack.dev>"
LABEL org.opencontainers.image.vendor="ReadyStack.dev"
# <<< readystack OCI labels
