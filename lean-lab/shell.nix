{ pkgs ? import <nixpkgs> {} }:
let
  lean4 = pkgs.lean4;
  mathlib = pkgs.leanPackages.mathlib;
in
pkgs.mkShell {
  buildInputs = [ lean4 mathlib ];
}
