{
  inputs = {
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
  outputs =
    { nixpkgs, ... }:
    let
      forAllSystems =
        f:
        nixpkgs.lib.genAttrs (nixpkgs.lib.systems.flakeExposed) (
          system:
          f {
            inherit system;
            pkgs = nixpkgs.legacyPackages.${system};
          }
        );
    in
    {
      devShells = forAllSystems (
        { pkgs, ... }:
        let
          python = pkgs.python314;
          pythonPkgs = python.pkgs;

          runtimeLibs = with pkgs; [
            stdenv.cc.cc.lib
            libGL
            xorg.libX11
            expat
            zlib
          ];
        in
        {
          default = pkgs.mkShell {
            venvDir = "./.venv";
            LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath runtimeLibs;
            postShellHook = ''
              # export PYTHONPATH="$PYTHONPATH:$(pwd)/r12:$(pwd)/web:$(pwd)/lib"
            '';
            buildInputs = [
              pythonPkgs.venvShellHook
              pythonPkgs.numpy
              python
              pkgs.pyrefly
              pkgs.ruff
              pkgs.f3d
              pkgs.mayo
            ];
          };
        }
      );
    };
}