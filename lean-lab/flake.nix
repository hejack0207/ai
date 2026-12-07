{
  description = "Lean 4.13 with Mathlib";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    lean4.url = "github:leanprover/lean4/v4.13.0";
    mathlib.url = "github:leanprover-community/mathlib4";
    mathlib.inputs.lean4.follows = "lean4";
  };
  outputs = { self, nixpkgs, lean4, mathlib, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      lean4Pkg = lean4.packages.${system}.lean4;
      mathlibPkg = mathlib.packages.${system}.mathlib;
    in {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [ lean4Pkg mathlibPkg ];
      };
    };
}
