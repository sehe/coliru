{
  description = "A basic flake with a shell";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-20.09";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = {
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
    in {
      devShells.default = pkgs.stdenvNoCC.mkDerivation {
        name = "coliru-dev";

        nativeBuildInputs = with pkgs; [
          python3
          openssl.dev
          #libuv
          #jsoncpp

          #tbb.dev expat.dev
          mpfr
          mpfr.dev gmp gmp.dev 
          #ncurses.dev
          #gtest
          #boost-sml
          #msgpack

          #eigen
          #nlohmann_json
          #libbacktrace
          #howard-hinnant-date
          #pkg-config
          #cmake
          boost
          clang libcxx
          ccache
          gcc# 14
          #stdenv
          ruby_2_5
          ruby_2_5.gems.sinatra
          buildah
        ];

        #env = {
          #CMAKE_C_COMPILER = "${pkgs.gcc14}/bin/gcc";
          #CMAKE_CXX_COMPILER = "${pkgs.gcc14}/bin/g++";
        #};
      };
    });
}
