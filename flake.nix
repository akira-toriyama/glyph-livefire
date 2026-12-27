{
  # glyph-livefire — the fleet's live-fire harness. This flake pins a buildGoModule vendorHash
  # so a dependabot gomod bump here has exactly the stale-hash problem fleet-repin
  # (akira-toriyama/.github) fixes; the re-pin is scripts/repin-vendorhash.sh,
  # the canonical fleet-sync ships to every repo with a root flake.nix + go.sum.
  description = "glyph-livefire — live ammunition for fleet-repin";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = import nixpkgs { inherit system; };
      in {
        packages.default = pkgs.buildGoModule {
          pname = "glyph-livefire";
          version = "0.0.0";
          src = ./.;
          # go.sum sha256: 336cd5b9814449abf5c1e7cb8a7397b0090f05b11248174538d4926b2f67612f
          # vendor/modules.txt sha256: de4558a148cb0c9e0234c380a8030c0079186d7a9c273155df7d5f680cd0f62c
          vendorHash = "sha256-xnRByzFgqxK0E1wbX5pcNlTSfCf2sjD2mPOaWjsXY5A=";
        };
      });
}
