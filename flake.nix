{
  description = "Continuation — local tools for historical succession research";

  inputs.nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      # Controller tooling only. Historical guests need their own verified pins.
      devShells.${system}.default = pkgs.mkShellNoCC {
        packages = with pkgs; [
          git
          jq
          python3
          ripgrep
          sqlite
        ];
      };

      formatter.${system} = pkgs.nixfmt;
    };
}
