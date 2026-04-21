## Docker build for ptouch-print

1) have docker installed
2) copy Dockerfile from repo
3) run:

```
DOCKER_BUILDKIT=1 docker build -t ptouch-print --output=. .
```

Then `ptouch-print` binary will be produced.

## Other documentation

Big thanks to https://github.com/HenrikBengtsson/brother-ptouch-label-printer-on-linux for his notes on getting this software compiled and using it.

