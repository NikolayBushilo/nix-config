{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
    pname = "blank-template";
    version = "0.1.0";

    src = ./.;

    nativeBuildInputs = with pkgs; [
    ];

    buildPhase = ''
    '';

    installPhase = ''
    '';
}
