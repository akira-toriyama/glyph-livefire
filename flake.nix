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
          # vendor/modules.txt sha256: 85331ec4f92e15bc6e661002fbfda7eca5966479543e4fd8b180ecc00fb1e420
          vendorHash = "sha256-TxIZdUBHXriQM57RDrq4mNR85CeiMr1fiYw2mOB8gqY=";
        };
      });
}
