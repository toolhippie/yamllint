FROM ghcr.io/dockhippie/alpine:3.25@sha256:e466a0b41f71fa1c8007a84cf8192dff1f138ff9bf2fd44cf8b23eea1acce38c
ENTRYPOINT [""]
ENV PY_COLORS=1

# renovate: datasource=pypi depName=yamllint
ENV YAMLLINT_VERSION=1.38.0

RUN apk update && \
  apk upgrade && \
  apk add python3 python3-dev py3-pip && \
  pip3 install --break-system-packages -U yamllint==${YAMLLINT_VERSION} && \
  rm -rf /var/cache/apk/* /root/.cache
