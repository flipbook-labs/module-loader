# Changelog

All notable changes to this project will be documented in this file.

## v1.0.2

Internal 1

### Internal

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.png" alt="Tooling" height="18" align="texttop" /></picture> Upgrade Lute, StyLua, luau-lsp, Rojo, CodeQuality, AgentSkills, and CI actions to current releases. ([#102](https://github.com/flipbook-labs/module-loader/pull/102))

## v1.0.1

Internal 2

### Internal

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Record each Wally publish as a deployment to the `wally` environment. ([#99](https://github.com/flipbook-labs/module-loader/pull/99))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.png" alt="Tooling" height="18" align="texttop" /></picture> Replace `try-in-flipbook` and `try-in-storyteller` with `lute run try-in`, which also reaches Flipbook's copy through Storyteller. ([#101](https://github.com/flipbook-labs/module-loader/pull/101))

## v1.0.0

> [!WARNING]
> Action required: this release has breaking changes. Each one under [Breaking changes](#breaking-changes) says what changed.

Breaking 3 · Internal 3

### Breaking changes

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-cache-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-cache-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-cache-light.png" alt="Cache" height="18" align="texttop" /></picture> <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/flag-breaking-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/flag-breaking-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/flag-breaking-light.png" alt="Breaking" height="18" align="texttop" /></picture> Remove `isLocked` and `clearModule` from the `ModuleLoader` type, which declared them without an implementation. ([#94](https://github.com/flipbook-labs/module-loader/pull/94))

Calling either one already errored at runtime, so only code that type-checks against them needs a change. Delete those calls, and use `clear` to empty the whole cache.

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.png" alt="Requiring" height="18" align="texttop" /></picture> <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/flag-breaking-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/flag-breaking-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/flag-breaking-light.png" alt="Breaking" height="18" align="texttop" /></picture> Replace the `ModuleLoader` class with functions: `createModuleLoader` makes a loader whose functions are called with `.`. ([#95](https://github.com/flipbook-labs/module-loader/pull/95))

Call `ModuleLoader.createModuleLoader()` where you called `ModuleLoader.new()`, then `loader.require(module)`, `loader.cache(module, value)`, and `loader.clear()` in place of the `:` methods. `isSandboxed` stays on the package. The `ModuleLoader.Class` type is gone, so use `ModuleLoader.ModuleLoader` for a loader. A loader's `require` returns `unknown` instead of `any`, so typed callers narrow or cast what a module returns.

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.png" alt="Requiring" height="18" align="texttop" /></picture> <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/flag-breaking-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/flag-breaking-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/flag-breaking-light.png" alt="Breaking" height="18" align="texttop" /></picture> Raise a module's error without a traceback, and add `getLastError` to read the stack separately. ([#98](https://github.com/flipbook-labs/module-loader/pull/98))

`require` raises a module's error exactly as the module raised it, instead of appending a traceback to the message. The loader records the stack where the module failed, and `loader.getLastError()` returns it:

```luau
local ok, err = pcall(loader.require, moduleScript)
if not ok then
	local lastError = loader.getLastError()
	print(err) -- the module's message on its own
	print(lastError and lastError.traceback)
end
```

A caller that read the stack from the error string now gets only the message, so read `getLastError().traceback` instead.

### Internal

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.png" alt="Tooling" height="18" align="texttop" /></picture> Move to Changewrite v0.16.0, AgentSkills v0.9.0, and CodeQuality v0.8.0, and turn long `--` comment runs into `--[[ ]]` blocks. ([#89](https://github.com/flipbook-labs/module-loader/pull/89))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-contributing-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-contributing-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-contributing-light.png" alt="Contributing" height="18" align="texttop" /></picture> Apply the Greptile changelog length rule to `summary` and let `body` run longer. ([#91](https://github.com/flipbook-labs/module-loader/pull/91))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.png" alt="Requiring" height="18" align="texttop" /></picture> Type compiled modules without `any`, so the type checker sees how the loader calls them. ([#96](https://github.com/flipbook-labs/module-loader/pull/96))

## v0.13.0

Features 1 · Changes 1 · Fixes 2 · Dependencies 1 · Internal 10

### Features

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.png" alt="Requiring" height="18" align="texttop" /></picture> Resolve string requires with `ScriptService:ResolveModulePath` when the engine enables it, so `.config` aliases work in loaded modules. ([#77](https://github.com/flipbook-labs/module-loader/pull/77))

### Changes

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-docs-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-docs-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-docs-light.png" alt="Docs" height="18" align="texttop" /></picture> Rewrite the README with install snippets for Wally and Lute and a runnable example. ([#84](https://github.com/flipbook-labs/module-loader/pull/84))

### Fixes

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.png" alt="Requiring" height="18" align="texttop" /></picture> Load modules with `debug.loadmodule` when running at RobloxScript security, where requiring a temporary ModuleScript is not allowed. ([#72](https://github.com/flipbook-labs/module-loader/pull/72))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-requiring-light.png" alt="Requiring" height="18" align="texttop" /></picture> An error raised inside a chain of requires now carries one stack traceback. ([#78](https://github.com/flipbook-labs/module-loader/pull/78))

<details>
<summary>Details</summary>

Each module in the chain used to append the full stack again, so the message grew with every level.

</details>

<details>
<summary>Dependencies (1)</summary>

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.png" alt="Tooling" height="18" align="texttop" /></picture> Upgrade Jest to v3.21.0 from Roblox's `roblox/*` Wally packages. ([#80](https://github.com/flipbook-labs/module-loader/pull/80))

<details>
<summary>Details</summary>

String requires in tests resolve through `ScriptService:ResolveModulePath` on engines that support it.

</details>

</details>

<details>
<summary>Internal (10)</summary>

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Release automation reads the public Flipbook Backend App Client ID from an organization variable. ([#62](https://github.com/flipbook-labs/module-loader/pull/62))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-contributing-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-contributing-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-contributing-light.png" alt="Contributing" height="18" align="texttop" /></picture> Route repository review requests to the `flipbook-engine` team. ([#64](https://github.com/flipbook-labs/module-loader/pull/64))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Upgrade Changewrite to `v0.12.0`, so release notes mark each entry with a chip naming the part of ModuleLoader it changed. ([#68](https://github.com/flipbook-labs/module-loader/pull/68))

<details>
<summary>Details</summary>

The Dependencies and Internal sections start collapsed.

</details>

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.png" alt="Tooling" height="18" align="texttop" /></picture> Run the org's shared CodeQuality lint rules in `lute run lint`, and fix the findings they report. ([#73](https://github.com/flipbook-labs/module-loader/pull/73))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.png" alt="Tooling" height="18" align="texttop" /></picture> Declare the Loom tooling dependencies in `pkg.luau` and build with Lute `1.0.1-nightly.20261115`. ([#69](https://github.com/flipbook-labs/module-loader/pull/69))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-contributing-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-contributing-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-contributing-light.png" alt="Contributing" height="18" align="texttop" /></picture> Give Greptile repository rules for impact on Storyteller and Flipbook, tests, comments, and changelog entries. ([#81](https://github.com/flipbook-labs/module-loader/pull/81))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.png" alt="Tooling" height="18" align="texttop" /></picture> Manage the Lute tooling with `pkg.luau`, and ship `src/.config.luau` so ModuleLoader keeps its own aliases. ([#76](https://github.com/flipbook-labs/module-loader/pull/76))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-build-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-build-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-build-light.png" alt="Build" height="18" align="texttop" /></picture> Build `dist/` without Darklua. ([#79](https://github.com/flipbook-labs/module-loader/pull/79))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-tooling-light.png" alt="Tooling" height="18" align="texttop" /></picture> Lint without Selene. ([#82](https://github.com/flipbook-labs/module-loader/pull/82))

<picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-dark.svg" /><source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-light.svg" /><img src="https://raw.githubusercontent.com/flipbook-labs/module-loader/main/.changes/assets/kind-release-light.png" alt="Release" height="18" align="texttop" /></picture> Upgrade Changewrite to `v0.14.1`, so the changelog's chips build in the docs site and entries are written in Luau. ([#88](https://github.com/flipbook-labs/module-loader/pull/88))

</details>


## v0.12.0

### Changes

- The release workflow now mirrors the version into `loom.config.luau` alongside `wally.toml`, keeping Loom's manifest in sync on every release.

### Dependencies

- Add AgentSkills `v0.4.0` as a dev dependency so agents can bootstrap the shared skills library.

- Upgrade FlipbookBatteries `v0.10.1` → `v0.12.0`, Lute `v1.0.1-nightly.20260604` → `v1.0.1-nightly.20260701`, darklua `0.18.0` → `0.19.0`, and luau-lsp `1.68.0` → `1.68.1`.

### Features

- Add `ModuleLoader.isSandboxed(): boolean` static method for checking if the current script context is being run from inside ModuleLoader

### Internal

- Upgrade the Changewrite release action to `v0.7.0` and adopt its `publish-lock` check.

- Strengthen the unit tests with concrete assertions and new coverage for caching, the module registry, and instance path resolution.


## v0.11.0

### Changes

- Adopt Changewrite release workflow (#51) ([622cac9](https://github.com/flipbook-labs/module-loader/commit/622cac9c45462fc3641ab5d72db6516c3c1e8181))

- Bump toolchain and migrate Lute to 1.0.1 nightly (#50) ([5246258](https://github.com/flipbook-labs/module-loader/commit/5246258703a713d329f7203aff05bd5a5f4d3d99))

- Support client-side require in lower security contexts (#49) ([51d29bc](https://github.com/flipbook-labs/module-loader/commit/51d29bc20531866702411211bde8c075cb5b5f91))

- Stop spamming folks for reviews (#47) ([30c73ec](https://github.com/flipbook-labs/module-loader/commit/30c73ec8f5fd9ac08d83037e0547ae121d4a09e7))



## v0.10.2

### Changes

- Add back factory function to fix ReactFiberWorkLoop allocation errors (#46) ([b8bfd0a](https://github.com/flipbook-labs/module-loader/commit/b8bfd0a22bfdf21cf33cfebe150f28557428cbb6))



## v0.10.1

### Changes

- Support weird edge cases (#44) ([bbce153](https://github.com/flipbook-labs/module-loader/commit/bbce1536ae450b0cf7f887d6d0c1b571c621ce2b))

- Run tests with rocale-cli (#45) ([031b39b](https://github.com/flipbook-labs/module-loader/commit/031b39ba3d5aca05e8b6836a49f65c734fa20732))



## v0.10.0

### Changes

- Bump to 0.10.0 (#43) ([52e0d0c](https://github.com/flipbook-labs/module-loader/commit/52e0d0ca67985193e2035b21b06c27341d0d2acd))

- Bump tool versions (#42) ([b46a6b1](https://github.com/flipbook-labs/module-loader/commit/b46a6b1d4d3b3cbd4384e6f29f5cd5b4296af6d8))

- Fix event storm when requiring modules (#40) ([857bfb3](https://github.com/flipbook-labs/module-loader/commit/857bfb325cb1792a49716ad63b911db5623f2c05))

- Remove `isLocked` API (#41) ([d530569](https://github.com/flipbook-labs/module-loader/commit/d5305699bd290711f651e5e8a87f1e5c9a0c9920))



## v0.9.0

### Changes

- Bump to v0.9.0 (#39) ([a139965](https://github.com/flipbook-labs/module-loader/commit/a13996520eeed88bce85994f7c30c93797a9f98d))

- Provide API for Storyteller to fix performance issues (#37) ([37700e2](https://github.com/flipbook-labs/module-loader/commit/37700e2f89e277336ba7a8bc7a26b420fa68a0a9))

- Try fixing documentation deployments (#38) ([1fe2f03](https://github.com/flipbook-labs/module-loader/commit/1fe2f03e2c3ebaf5ec44f590b593d60862f80079))



## v0.8.0

### Changes

- Bump to v0.8.0 (#35) ([8ad81f2](https://github.com/flipbook-labs/module-loader/commit/8ad81f28de6352c2342d03189f375c8d3bd9c851))

- Introduce clone-based module loading strategy (#34) ([18291d7](https://github.com/flipbook-labs/module-loader/commit/18291d7f34ff341d9b5db4d12b83f6bc36952a8b))

- Add support for a subset of require-by-string (#33) ([0a963e8](https://github.com/flipbook-labs/module-loader/commit/0a963e8634a3ea91ba63b2ad199c47156b42b494))

- Port to Lute (#32) ([c42c385](https://github.com/flipbook-labs/module-loader/commit/c42c3851e6ca29cc4907495b67bf0e740e4a83a7))

- Auto publish to Wally registry (#30) ([f5763f5](https://github.com/flipbook-labs/module-loader/commit/f5763f5129cb3f42db3c75c2c67a14502a115903))



## v0.7.0

### Changes

- Add support for internal Roblox module loading (#24) ([e3f196e](https://github.com/flipbook-labs/module-loader/commit/e3f196e69ef4835a9ab37f1fad903a5030b1b43b))

- Perform similar upgrades as Storyteller and Flipbook (#29) ([a5d5ef1](https://github.com/flipbook-labs/module-loader/commit/a5d5ef19147d9989ec329a1adbc02429e2a070f0))

- Rename `module` variable to `moduleScript` (#28) ([81dfc24](https://github.com/flipbook-labs/module-loader/commit/81dfc243daedb3de63deb9479fecfce407fc543d))

- Use `test` instead of `it` (#27) ([b7816f0](https://github.com/flipbook-labs/module-loader/commit/b7816f09fe9e12fac8f0bfde2854feafbbaa44ac))

- Prune all spec files when building (#26) ([d0e27ab](https://github.com/flipbook-labs/module-loader/commit/d0e27ab8f00eda60a5439645ad7a08d5353aa4b4))

- Run unit tests in CI (#25) ([6aacd52](https://github.com/flipbook-labs/module-loader/commit/6aacd52c9ff9b8e490fdae21332c6e490ac0f0e3))



## v0.6.2

### Changes

- Bump version to 0.6.2 (#23) ([f4184a7](https://github.com/flipbook-labs/module-loader/commit/f4184a788b2e63df354481cbcbe2745ef8094f66))

- Enable Luau strict mode (#22) ([d0744b5](https://github.com/flipbook-labs/module-loader/commit/d0744b567ec2d196935d00dbebfa40c6e10b5009))

- Upgrades (#21) ([47c0f7b](https://github.com/flipbook-labs/module-loader/commit/47c0f7bc1f37472a9ad766808577ec1b8421b8fd))

- Update intro docs to reflect new owner (#19) ([c23cefe](https://github.com/flipbook-labs/module-loader/commit/c23cefeda1299a9a4dcf50bde092ecea51ffc586))

- Publish to flipbook-labs (#18) ([c2dc9b3](https://github.com/flipbook-labs/module-loader/commit/c2dc9b31bdf3968b48e644db2d145582921923ff))



## v0.6.1

### Changes

- Remove debug print + bump version (#16) ([1c27a69](https://github.com/flipbook-labs/module-loader/commit/1c27a69b7d6d2faaf76d9daca66d67c7187103a4))



## v0.6.0

### Changes

- Bump to 0.6.0 (#15) ([98dc473](https://github.com/flipbook-labs/module-loader/commit/98dc473714113195c5dceb23486cff1d685691a8))

- Add support for roblox-ts (#14) ([42878b2](https://github.com/flipbook-labs/module-loader/commit/42878b271cc0beb22ace78b533ec5e85bee7746d))



## v0.5.0

### Changes

- Bump version ([a873c11](https://github.com/flipbook-labs/module-loader/commit/a873c111381be233e9d89b46b6c6985c77cd8402))

- Cleanup connections when tracking modules (#11) ([271254d](https://github.com/flipbook-labs/module-loader/commit/271254db7ebf69350959477a04987e03b8c5488c))

- Setup Luau analysis (#10) ([1c922e6](https://github.com/flipbook-labs/module-loader/commit/1c922e65f170fa91b2439614ff2f7e55d65f5ba2))



## v0.4.0

### Changes

- Bump version to 0.4.0 ([dee4315](https://github.com/flipbook-labs/module-loader/commit/dee4315e690349e510a23369cedccabd9d77ff2a))

- Clear all consumers when a module changes (#9) ([8a7a226](https://github.com/flipbook-labs/module-loader/commit/8a7a226bfa832a3c23cd4018b832ed470aa25b6c))



## v0.3.1

### Changes

- Bump version to 0.3.1 (#8) ([a472460](https://github.com/flipbook-labs/module-loader/commit/a4724600c267b6b72de25f8b65fab8fab586f7a6))

- Revise error handling (#7) ([4f5b389](https://github.com/flipbook-labs/module-loader/commit/4f5b38902d0f8a28372c9eb5a32345187d588d9f))



## v0.3.0

### Changes

- Bump version ([d47a907](https://github.com/flipbook-labs/module-loader/commit/d47a90769fb0760b4fc49d7ad21a76aa6211bdca))

- Add loadedModuleChanged event (#6) ([46e3f7a](https://github.com/flipbook-labs/module-loader/commit/46e3f7a0992ecf2a021704261fabf68d3797bde8))

- Update main class comment (#5) ([4e71b42](https://github.com/flipbook-labs/module-loader/commit/4e71b423734044e56524b9b484552668210050bc))

- Add usage examples (#4) ([13130a8](https://github.com/flipbook-labs/module-loader/commit/13130a85de0b51c0a3cdb66587a16c8b4c6ab55c))

- Add step to validate moonwave docs (#3) ([fa71732](https://github.com/flipbook-labs/module-loader/commit/fa71732080cf78ea0568c57bad8587921160152f))

- Setup unit testing (#2) ([34db85f](https://github.com/flipbook-labs/module-loader/commit/34db85f8be00e9a52dfaa3af2207bfc19b9ed951))

- Fix incorrect usage example ([39211cc](https://github.com/flipbook-labs/module-loader/commit/39211cc0774dac0a26f9d7e62e9165ef9296ab07))



## v0.2.0

### Changes

- Bump version ([d8f52bb](https://github.com/flipbook-labs/module-loader/commit/d8f52bbb6b72be7d0bce668994d300eb09504596))

- Add method for caching modules ([60e0ddb](https://github.com/flipbook-labs/module-loader/commit/60e0ddbe603e9bea5dfa886d8444b5ef64a986a3))



## v0.1.2

### Changes

- Bump version ([3c41919](https://github.com/flipbook-labs/module-loader/commit/3c419192beb924c151fceff63e985698a24c11a5))

- Add description ([b8ca40e](https://github.com/flipbook-labs/module-loader/commit/b8ca40eb9ef823593f8f8a0d74dfaf1756dfdd9a))



## v0.1.1

### Changes

- Bump version in documentation ([6d97e94](https://github.com/flipbook-labs/module-loader/commit/6d97e940cc34729ee54efc366826a54014b8a552))

- Bump version ([bbd88b6](https://github.com/flipbook-labs/module-loader/commit/bbd88b65ce3d1e519a227b8b259275069d72bfed))

- Spruce up requiring ([0ed0a11](https://github.com/flipbook-labs/module-loader/commit/0ed0a116a425fbbb359beb1f222f51ee7b08f504))

- Fix validation ([0b05831](https://github.com/flipbook-labs/module-loader/commit/0b058312bb3759858592598b179c2e8e1d6c41b6))



## v0.1.0

### Changes

- Include wally.toml in package ([89b5507](https://github.com/flipbook-labs/module-loader/commit/89b550771d5d941808489b8f85e278e6f5f6ae82))

- Update README ([786a231](https://github.com/flipbook-labs/module-loader/commit/786a231483396bfb46588317fd1d794a700d7daa))

- Fix documentation deployment (#1) ([746e600](https://github.com/flipbook-labs/module-loader/commit/746e600e92d65f4fdee59fbb075bcbc56e44a2ea))

- Add workflow for deploying docs ([4ada3f7](https://github.com/flipbook-labs/module-loader/commit/4ada3f7815a4d6ace1668080e2626dfcf4e12786))

- Remove CONTRIBUTING.md ([507d9e6](https://github.com/flipbook-labs/module-loader/commit/507d9e6e134d94324c3c2914af3dd2729734421e))

- Remove left over testing stuff ([61a7e64](https://github.com/flipbook-labs/module-loader/commit/61a7e640231e62b4fb5fe71c6de79644f7215856))

- Initial commit ([62f06de](https://github.com/flipbook-labs/module-loader/commit/62f06dedb182191e52024e934c0cbd79267eecee))

- Initial commit ([bdf20b5](https://github.com/flipbook-labs/module-loader/commit/bdf20b5ce5b909399b31da0197d52af9049012fb))
