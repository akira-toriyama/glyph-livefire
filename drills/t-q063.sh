#!/bin/sh
# Canonical standard file managed by fleet-sync (.github/workflows/fleet-sync.yml).
# Do NOT edit per-repo copies — edit THIS file; fleet-sync propagates it to every
# owned, non-fork, non-archived repo whose ROOT carries a flake.nix and a go.sum
# (the probe on its MANIFEST entry). Synced to: scripts/repin-vendorhash.sh
#
# Re-pin flake.nix's vendorHash to the go.sum in the tree, in one command.
#
# A `buildGoModule` flake pins the vendored modules with a fixed-output hash, and
# that hash is nothing dependabot can write: every gomod bump changes go.sum and
# leaves the pin stale, so `nix build` fails until a hand performs the ritual
# (set vendorHash = pkgs.lib.fakeHash, `nix build`, paste the `got:` hash). The
# hub's fleet-repin runs this on each dependabot gomod branch; a session that
# changes go.mod/go.sum by hand runs it before pushing.
#
# The stamp. `# go.sum sha256: <sha256 of go.sum>` in flake.nix names the go.sum
# that the pinned vendorHash was derived from and that a passing `nix build`
# proved. Only this ritual writes it, and only after that build has passed: a
# stamp written by hand proves nothing. Every re-pin refreshes it, or adds it
# directly above the vendorHash line when flake.nix has none. `--check` compares
# it to go.sum without nix, so CI can catch a go.sum that changed without a re-pin
# (furrow's check-version-lockstep.sh compares the same line).
#
# Contract:
#   - `--check`: exit 0 when the stamp matches go.sum and flake.nix's one
#     vendorHash line holds a pinned sha256, else 1 (no stamp, a stale stamp,
#     not exactly one vendorHash line, a fakeHash left behind); it never calls
#     nix and never writes;
#   - the default: exit 0 and no write when `--check` would pass (`--force`
#     re-derives the hash anyway);
#   - exit 1 with flake.nix byte-identical when nix is absent, flake.nix carries
#     no single vendorHash line, or `nix build` fails for any reason other than
#     the expected fixed-output mismatch; a failed build's output is relayed,
#     and the line that decided it comes last (deciding, below). An interrupt
#     (HUP, INT, TERM) before the stamp is written also puts flake.nix back,
#     and the script then dies of that signal, so a caller's loop stops too;
#   - on success flake.nix carries the derived hash and the fresh stamp, and the
#     stamp was written after the final `nix build` with that hash passed;
#   - exit 2 on usage.
# Writes only flake.nix. Needs `nix` with flakes (`--check` needs none), run from
# anywhere inside the repo (it cd's to the repo root: scripts/..).
set -eu
cd "$(dirname "$0")/.."
# Bytes, not characters: BSD sed aborts on a byte that is not UTF-8 under a
# UTF-8 locale where GNU sed skips the line, and both must judge alike.
export LC_ALL=C

mode=repin
case "$#:${1:-}" in
  0:) ;;
  1:--force) mode=force ;;
  1:--check) mode=check ;;
  *) echo "usage: scripts/repin-vendorhash.sh [--force | --check]" >&2; exit 2 ;;
esac

[ -f flake.nix ] || { echo "✖ no flake.nix at the repo root — nothing to re-pin" >&2; exit 1; }
[ -f go.sum ] || { echo "✖ no go.sum at the repo root — nothing to pin the vendorHash to" >&2; exit 1; }

if command -v shasum >/dev/null 2>&1; then
  gosum="$(shasum -a 256 go.sum | cut -d' ' -f1)"
else
  gosum="$(sha256sum go.sum | cut -d' ' -f1)"
fi
# A hasher that fails inside the pipeline above trips no `set -e`; what it
# leaves must not become a stamp.
printf '%s\n' "$gosum" | grep -qx '[0-9a-f]\{64\}' || { echo "✖ could not take go.sum's sha256 (shasum -a 256 / sha256sum)" >&2; exit 1; }
# Exactly one vendorHash line, whatever it currently holds (a pinned SRI hash,
# or a fakeHash left behind by an interrupted hand ritual): --check and the
# no-op judge that line, and the re-pin rewrites it.
n="$(grep -c '^[[:space:]]*vendorHash = ' flake.nix || true)"
if [ "$n" != 1 ]; then
  echo "✖ flake.nix must carry exactly one 'vendorHash = ' line (found $n)" >&2
  exit 1
fi
stamp="$(sed -n 's/^[[:space:]]*# go\.sum sha256: \([0-9a-f]\{64\}\).*/\1/p' flake.nix | head -1)"
# A pin is a whole sha256 SRI: 43 base64 characters and one `=`.
current="$(sed -n 's/^[[:space:]]*vendorHash = "\(sha256-[A-Za-z0-9+\/]\{43\}=\)";.*/\1/p' flake.nix | head -1)"
# lib.fakeHash's own value, pasted as a literal, pins nothing either.
[ "$current" != "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=" ] || current=""

fresh=false
[ -n "$stamp" ] && [ "$stamp" = "$gosum" ] && [ -n "$current" ] && fresh=true

if [ "$fresh" = true ] && [ "$mode" != force ]; then
  printf 'ok — flake.nix vendorHash stamp already matches go.sum (%s)\n' "$current"
  exit 0
fi

if [ "$mode" = check ]; then
  if [ -z "$stamp" ]; then
    echo "✖ flake.nix carries no '# go.sum sha256:' stamp, so nothing shows its vendorHash was derived from this go.sum" >&2
  elif [ "$stamp" != "$gosum" ]; then
    echo "✖ go.sum changed but flake.nix's vendorHash was not re-pinned:" >&2
    printf '  stamped go.sum sha256: %s\n  actual  go.sum sha256: %s\n' "$stamp" "$gosum" >&2
  else
    echo "✖ flake.nix's vendorHash holds no pinned sha256 (a fakeHash left behind?)" >&2
  fi
  echo "  re-pin, which also writes the stamp: sh scripts/repin-vendorhash.sh (needs nix)" >&2
  exit 1
fi

drill t-q063 line 102, written for this pull request only
drill t-q063 line 103, written for this pull request only
drill t-q063 line 104, written for this pull request only
drill t-q063 line 105, written for this pull request only
drill t-q063 line 106, written for this pull request only
drill t-q063 line 107, written for this pull request only
drill t-q063 line 108, written for this pull request only
drill t-q063 line 109, written for this pull request only
drill t-q063 line 110, written for this pull request only
drill t-q063 line 111, written for this pull request only
drill t-q063 line 112, written for this pull request only
drill t-q063 line 113, written for this pull request only
drill t-q063 line 114, written for this pull request only
drill t-q063 line 115, written for this pull request only
drill t-q063 line 116, written for this pull request only
drill t-q063 line 117, written for this pull request only
drill t-q063 line 118, written for this pull request only
drill t-q063 line 119, written for this pull request only
drill t-q063 line 120, written for this pull request only
drill t-q063 line 121, written for this pull request only
drill t-q063 line 122, written for this pull request only
drill t-q063 line 123, written for this pull request only
drill t-q063 line 124, written for this pull request only
drill t-q063 line 125, written for this pull request only
drill t-q063 line 126, written for this pull request only
drill t-q063 line 127, written for this pull request only
drill t-q063 line 128, written for this pull request only
drill t-q063 line 129, written for this pull request only
drill t-q063 line 130, written for this pull request only
drill t-q063 line 131, written for this pull request only
drill t-q063 line 132, written for this pull request only
drill t-q063 line 133, written for this pull request only
drill t-q063 line 134, written for this pull request only
drill t-q063 line 135, written for this pull request only
drill t-q063 line 136, written for this pull request only
drill t-q063 line 137, written for this pull request only
drill t-q063 line 138, written for this pull request only
drill t-q063 line 139, written for this pull request only
drill t-q063 line 140, written for this pull request only
drill t-q063 line 141, written for this pull request only
drill t-q063 line 142, written for this pull request only
drill t-q063 line 143, written for this pull request only
drill t-q063 line 144, written for this pull request only
drill t-q063 line 145, written for this pull request only
drill t-q063 line 146, written for this pull request only
drill t-q063 line 147, written for this pull request only
drill t-q063 line 148, written for this pull request only
drill t-q063 line 149, written for this pull request only
drill t-q063 line 150, written for this pull request only
drill t-q063 line 151, written for this pull request only
drill t-q063 line 152, written for this pull request only
drill t-q063 line 153, written for this pull request only
drill t-q063 line 154, written for this pull request only
drill t-q063 line 155, written for this pull request only
drill t-q063 line 156, written for this pull request only
drill t-q063 line 157, written for this pull request only
drill t-q063 line 158, written for this pull request only
drill t-q063 line 159, written for this pull request only
drill t-q063 line 160, written for this pull request only
drill t-q063 line 161, written for this pull request only
drill t-q063 line 162, written for this pull request only
drill t-q063 line 163, written for this pull request only
drill t-q063 line 164, written for this pull request only
drill t-q063 line 165, written for this pull request only
drill t-q063 line 166, written for this pull request only
drill t-q063 line 167, written for this pull request only
drill t-q063 line 168, written for this pull request only
drill t-q063 line 169, written for this pull request only
drill t-q063 line 170, written for this pull request only
drill t-q063 line 171, written for this pull request only
drill t-q063 line 172, written for this pull request only
drill t-q063 line 173, written for this pull request only
drill t-q063 line 174, written for this pull request only
drill t-q063 line 175, written for this pull request only
drill t-q063 line 176, written for this pull request only
drill t-q063 line 177, written for this pull request only
drill t-q063 line 178, written for this pull request only
drill t-q063 line 179, written for this pull request only
drill t-q063 line 180, written for this pull request only
drill t-q063 line 181, written for this pull request only
drill t-q063 line 182, written for this pull request only
drill t-q063 line 183, written for this pull request only
drill t-q063 line 184, written for this pull request only
drill t-q063 line 185, written for this pull request only
drill t-q063 line 186, written for this pull request only
drill t-q063 line 187, written for this pull request only
drill t-q063 line 188, written for this pull request only
drill t-q063 line 189, written for this pull request only
drill t-q063 line 190, written for this pull request only
drill t-q063 line 191, written for this pull request only
drill t-q063 line 192, written for this pull request only
drill t-q063 line 193, written for this pull request only
drill t-q063 line 194, written for this pull request only
drill t-q063 line 195, written for this pull request only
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
