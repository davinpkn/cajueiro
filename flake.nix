{
  description = "cajueiro — self-hosted AI-report platform (catalog security layer, Kysely REPL engine, MCP server)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
        in
        {
          default = pkgs.callPackage ./nix/nub.nix { };
        });

      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
          nub = pkgs.callPackage ./nix/nub.nix { };
        in
        {
          default = pkgs.mkShell {
            packages = [ nub pkgs.nodejs_24 ];
          };
        });
    };
}
