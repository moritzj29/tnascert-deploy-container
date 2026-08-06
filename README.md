# tnascert-deploy-container

Standalone build pipeline for the OCI image `ghcr.io/moritzj29/tnascert-deploy:<ver>`,
which wraps [`jrushford/tnascert-deploy`](https://github.com/jrushford/tnascert-deploy).

## Running
Configuration of `tnascert-deploy` is done via an INI file which needs to be mounted to the container. Depending on the INI file, options can be passed via environment variables (e.g. `TNAS_API_KEY`).
```sh
docker run --rm \
  -e TNAS_API_KEY=xxxxxxxx \
  -v "$PWD/tnas-cert.ini:/etc/tnas/tnas-cert.ini:ro" \
  ghcr.io/moritzj29/tnascert-deploy:2.3 -c /etc/tnas/tnas-cert.ini deploy_default
```

## Disclaimer
The development of the code in this repsoitory was supported by generative AI tools. The `tnascert-deploy` binary is taken directly from the official repository release page, without any modifications.