{
  description = "GNOME extension which enables dark-/light-mode detection to the panel through CSS";

  inputs = {
    nixpkgs.url = "nixpkgs";
    fp.url = "github:hercules-ci/flake-parts";
    devshell = {
      url = "github:numtide/devshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs:
    let
      projectName = "gnome-color-scheme-css";
    in
    inputs.fp.lib.mkFlake { inherit inputs; } {
      systems = inputs.nixpkgs.lib.systems.flakeExposed;
      perSystem = { system, pkgs, lib, ... }: {
        _module.args.pkgs = import inputs.nixpkgs {
          inherit system;
          config.allowUnfree = true;
          overlays = [
            inputs.devshell.overlays.default
          ];
        };
        devShells.default = pkgs.devshell.mkShell {
          name = "${projectName}";
          motd = "{32}${projectName} activated{reset}\n$(type -p menu &>/dev/null && menu)\n";

          env = [
            {
              name = "LD_LIBRARY_PATH" ;
              value = pkgs.lib.makeLibraryPath [
                pkgs.file
                pkgs.stdenv.cc.cc.lib
              ];
            }
          ];

          packages = with pkgs; [
            claude-code
            gh
            nodejs_latest
            pre-commit
            typescript
          ];

          commands = [
            {
              name = "install-hooks";
              command = ''
              if [[ -f ".pre-commit-config.yaml" ]]; then
                pushd $PRJ_ROOT
                pre-commit install --overwrite --install-hooks
                popd
              fi'';
              help = "install or update pre-commit hooks";
            }

            {
              name = "format";
              command = ''
              pushd $PRJ_ROOT;
              (ruff format -q ${projectName}/ && isort -q --dt ${projectName}/);
              popd'';
              help = "apply ruff, isort formatting";
            }
          ];
        };
      };
    };
}
