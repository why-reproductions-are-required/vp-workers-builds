# Vite+ on Cloudflare Workers Builds

This repository checks whether a fresh Workers Builds environment can run the global `vp` CLI before it installs any project dependencies.

## Reproduce on Workers Builds

Connect this repository to a Worker named `vp-workers-builds`. Under [Settings > Build](https://developers.cloudflare.com/workers/ci-cd/builds/configuration/#build-settings), use these settings.

| Setting                      | Value                               |
| ---------------------------- | ----------------------------------- |
| Build variable               | `SKIP_DEPENDENCY_INSTALL=1`         |
| Build command                | `sh verify.sh`                      |
| Deploy command for a dry run | `vp exec wrangler deploy --dry-run` |

[Skip the automatic install](https://developers.cloudflare.com/workers/ci-cd/builds/build-image/#skip-dependency-install) so the build starts without `node_modules`. The [verification script](./verify.sh) checks this condition and prints the path and version of `vp`. Look for the global version and `Local vite-plus: Not found` in the build log.

The script then runs the same command you can use in a project with a committed lockfile.

```sh
vp install --frozen-lockfile && vp run build
```

The project pins pnpm and Vite+ in [package.json](./package.json). The `build` script runs `vp check`, tests the installed Vite+ version with `vp test run`, and builds a static site with `vp build`.

## Run locally

Use a fresh clone with the [global CLI](https://viteplus.dev/guide/global-cli) on your path. Run `sh verify.sh` from the root directory. A local run only checks your machine. Use the Workers Builds log to verify the Cloudflare environment.
