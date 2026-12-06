# The upstream image is scratch, so a healthcheck has nothing to run.
# A static busybox installed only as `wget` gives it an HTTP probe without a shell.
FROM busybox:1.38.0-musl@sha256:80e38f9a1b39188b8bdb28879178edb322a4402b081a9aedda1924609decd6f6 AS busybox
# The recording spool's mount point. Docker fills a new named volume from the image's
# directory, owner included, so the non-root user can write to it.
RUN mkdir /recordings

FROM bluenviron/mediamtx:1.22.1@sha256:6f34ff2cb70de9822abf090b51e9a99cebf90f763b764e2364931df9cc27219a
COPY --from=busybox /bin/busybox /bin/wget
COPY --from=busybox --chown=65532:65532 /recordings /recordings
COPY deploy/mediamtx/mediamtx.yml /mediamtx.yml
USER 65532:65532
