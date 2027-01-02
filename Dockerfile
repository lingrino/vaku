FROM scratch
ARG TARGETPLATFORM

# https://github.com/opencontainers/image-spec/blob/master/annotations.md
LABEL org.opencontainers.image.ref.name="vaku" \
    org.opencontainers.image.ref.title="vaku" \
    org.opencontainers.image.description="A CLI to extend the official Vault client" \
    org.opencontainers.image.licenses="MIT" \
    org.opencontainers.image.authors="sean@lingren.com" \
    org.opencontainers.image.url="https://github.com/lingrino/vaku" \
    org.opencontainers.image.documentation="https://github.com/lingrino/vaku/blob/main/docs/cli/vaku.md" \
    org.opencontainers.image.source="https://github.com/lingrino/vaku"

COPY $TARGETPLATFORM/vaku /
ENTRYPOINT ["/vaku"]
