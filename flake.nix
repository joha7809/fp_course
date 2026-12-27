{
  description = "Development shell for the functional programming course";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.11";

  outputs = { self, nixpkgs }:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-darwin"
        "x86_64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.haskell.compiler.ghc96
              pkgs.haskell-language-server
              pkgs.cabal-install
              pkgs.ghcid
              pkgs.fish
            ];

            shellHook = ''
              if [[ $- == *i* ]]; then
                exec ${pkgs.fish}/bin/fish
              fi
            '';
          };
        });
    };
}
