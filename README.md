# Vite+ on Cloudflare Workers Builds

This repository checks whether a fresh Workers Builds environment can run the global `vp` CLI before it installs any project dependencies.

## Result

On December 15, 2026, Workers Builds ran [`beda081`](https://github.com/why-reproductions-are-required/vp-workers-builds/commit/beda0812621d76b2bab51a0040264e3e004d6ca2) with automatic dependency installation disabled. Before the install, the checkout had no `node_modules` directory. The build log showed the global CLI on `PATH`.

```text
/opt/buildhome/.local/bin/vp
vp v1.9.0

Local vite-plus:
  vite-plus  Not found
```

`vp install --frozen-lockfile` used pnpm 12.11.2 to install the project's `vite-plus` 1.10.0. The checks, test, production build, and Wrangler dry run all passed. The global version can change as Cloudflare updates its build image.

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
