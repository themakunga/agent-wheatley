{
  description = "Aperture agent skills development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "aarch64-darwin"
        "x86_64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];

      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              # Development
              git
              go
              nodejs
              pnpm
              python3
              bash
              zsh

              # Git hooks
              pre-commit
              commitlint

              # Formatting
              prettier
              shfmt
              nixfmt-rfc-style

              # Linting
              yamllint
              markdownlint-cli2
              editorconfig-checker
              shellcheck
              actionlint
              statix
              deadnix
              cspell

              # Context optimization
              ripgrep
              fd
              ast-grep
              universal-ctags
              tree-sitter
              tokei

              # Data processing
              jq
              yq-go

              # Testing
              bats
            ];

            shellHook = ''
              if [[ $- == *i* ]]; then
                exec zsh
              fi
            '';
          };
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-rfc-style);
    };
}
