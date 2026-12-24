# glyph-livefire drill

The live-fire harness for [glyph](https://github.com/akira-toriyama/glyph), the
sigil-driven commit-lint / semver / release-notes engine. Real pull requests,
releases and tags here exercise glyph and the fleet's CI before a change reaches
the fleet, and any of them may be created for a test. History and tags become
frozen coordinates once an end-to-end workflow (`e2e-v2.yml`, `livefire.yml`)
references them, and are never rewritten.
[glyph-monorepo-livefire](https://github.com/akira-toriyama/glyph-monorepo-livefire)
is the harness for `[[packages]]`.

This repository is not an example of adopting glyph. For that, read the worked
examples: [glyph-usage-example](https://github.com/akira-toriyama/glyph-usage-example)
(one package) and
[glyph-monorepo-usage-example](https://github.com/akira-toriyama/glyph-monorepo-usage-example)
(`[[packages]]`).

## The old name

This repository was named `glyph-test` until 2026-12-10. GitHub redirects the
old name here, so a pull request, run or tag cited under `glyph-test` is this
repository's. The tags from v0.2.0 to v2.0.1 declare `glyph-test` in their Go
module path. The redirect lasts only while no repository takes the old name.

## What the workflows prove

| workflow | fires | proves |
|---|---|---|
| `release.yml` | every push to `main` | glyph's reusable `release.yml` in verdict-only mode (no `app`, no `binary`), with glyph installed through glyph's `actions/install` composite: one rolling draft at the next version, and no tag until a draft is published. The `read-back` job asserts the draft. |
| `build.yml` | every pull request | the fleet's go-bite gate (`bite / bite`, a required check): a pull request that touches shipping source fails when the tests it adds also pass against the source before it. `greet/` is the package the gate is fired at. The same file calls the hub's go-ci (`ci / test (ubuntu-latest)` and `ci / test (macos-latest)`, required checks). go-ci's vendorHash stamp step is the gate the next section names. |
| `e2e-v2.yml` | by hand, `glyph-ref` = the glyph ref to build | glyph's engine in tiers: `build`, `grammar`, `walk`, `refusals`, `drafts`, `release-notes` and `distribution`. Each tier's header says what turns it red. |
| `livefire.yml` | by hand, `glyph-ref` | the incomplete-walk gate against the real GitHub API: green with `glyph-ref` = `main`, red with `glyph-ref` = `v0.12.0`, which predates the gate |
| `handcopy-probe.yml` | by hand, `glyph_ref`; `dry_run` defaults to true | the release step that a repository copies by hand in place of glyph's reusable, with glyph built from source at `glyph_ref` |
| `oracle.yml` | daily, and by hand | glyph's `TestLiveFireDraftLifecycle` against this repository's releases. A red run means glyph's httptest fakes no longer match the real API. |
| `pin-probe.yml` | by hand; the job only installs glyph and prints its version | a second glyph pin site beside `release.yml`'s, so `glyph-pin-rewrite` has to move both in one pull request |
| `token-publish.yml` | by hand, `tag` | publishes a draft with the workflow's own `GITHUB_TOKEN`; the rollout runbook publishes this repository's drafts through `token-publish.yml` |
| `commit-lint.yml` / `version-preview.yml` | every pull request | the fleet's own gates. fleet-sync manages these two and the workflows this table leaves out. |

glyph's [rollout runbook](https://github.com/akira-toriyama/.github/blob/main/docs/glyph-rollout-runbook.md)
fires `e2e-v2.yml` here, applies fleet-sync here first as its canary, and merges
this repository's glyph pin pull request first.

Frozen coordinates the workflows read:

- tags `v0.2.2` and `v0.3.0` — `e2e-v2.yml`'s `walk` tier.
- the published releases `v1.0.0`, `v2.0.0` and `v2.0.1`, and the commits
  between `v1.0.0` and `v2.0.0` that carry no sigil — `e2e-v2.yml`'s
  `release-notes` tier.

Publishing a draft here moves the published floor that `e2e-v2.yml`'s `walk`
and `refusals` tiers read. Read their comments before publishing one.

## Ammunition for fleet-repin

Every dependabot gomod pull request here leaves a stale `vendorHash` for the
hub's
[fleet-repin](https://github.com/akira-toriyama/.github/blob/main/.github/workflows/fleet-repin.yml)
to re-pin: `go.mod` carries one real dependency (`golang.org/x/term`, which
`main.go` uses), and `flake.nix` pins a `buildGoModule` `vendorHash`.
`scripts/repin-vendorhash.sh`, which fleet-repin runs on the pull request's
branch, is fleet-sync's copy of the hub's canonical script.

Until fleet-repin's commit lands, go-ci's vendorHash stamp step fails
`ci / test (ubuntu-latest)` on the pull request: the `# go.sum sha256:` line
in `flake.nix` no longer matches `go.sum`. That required check is what keeps
the hub's fleet-automerge from merging the pull request with a stale
`vendorHash`.

## Contents

| path | what it is for |
|---|---|
| `haiku.md`, `curry.md` | the content that pull requests here change |
| `drills/`, `docs/furrow-v6-live-fire.md` | files that live-fire pull requests write |
| `docs/one-point-oh.md`, `docs/round3.md`, `docs/zerox-round1.md` | pages that version drills added: the `%` promotion to 1.0, the major to 2.0, a breaking change below 1.0 |
| `greet/` | the Go package `build.yml`'s go-bite gate is fired at |
| `main.go`, `go.mod`, `flake.nix`, `scripts/repin-vendorhash.sh` | fleet-repin's ammunition |
extra line 1
extra line 2
extra line 3
extra line 4
extra line 5
extra line 6
extra line 7
extra line 8
extra line 9
extra line 10
extra line 11
