{
  description = "Neovim configuration wrapped with mnw";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/master";
    mnw.url = "github:Gerg-L/mnw";

    # Plugins not in nixpkgs
    nivvie-nvim = {
      url = "github:comfysage/nivvie.nvim/5ca4fe448f1281ddcf4fb131b159772dcb1a18d3";
      flake = false;
    };
  };

  outputs =
    { nixpkgs, mnw, ... }@inputs:
    {
      packages =
        nixpkgs.lib.genAttrs
          [
            "aarch64-darwin"
            "x86_64-darwin"
            "aarch64-linux"
            "x86_64-linux"
          ]
          (
            system:
            let
              pkgs = nixpkgs.legacyPackages.${system};
              neovim = mnw.lib.wrap { inherit pkgs inputs; } ./config.nix;
            in
            {
              default = neovim;
              devMode = neovim.devMode;
            }
          );
    };
}
