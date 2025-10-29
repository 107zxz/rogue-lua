{
  inputs = {
    utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, utils }: utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShell = pkgs.mkShell {
        buildInputs = with pkgs; [
          (lua5_1.withPackages(
            ps: with ps; [
              busted
            ]
          ))
          love
          lua-language-server
        ];
      };
    }
  );
}
