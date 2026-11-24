{
  inputs = {
    disko.url = "github:nix-community/disko/latest";
    home-manager.url = "github:nix-community/home-manager";
    llm-agents.url = "github:numtide/llm-agents.nix";
    neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";
    nix-index-database.url = "github:nix-community/nix-index-database";
    nixos.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-zotero.url = "github:NixOS/nixpkgs/8d5d270900d3fc75655ea2d9d248b234f6631439";
    nixos-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs.url = "github:NixOS/nixpkgs/master";
    noctalia.url = "github:noctalia-dev/noctalia";
    nur.url = "github:nix-community/NUR";
    nvf.url = "github:gs-101/nvf/no-pkgs";
    obsidian-extensions = {
      url = "github:karaolidis/nix-obsidian-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix.url = "github:mic92/sops-nix";
    umbriel.url = "github:noctalia-dev/umbriel";
  };
  outputs =
    {
      disko,
      home-manager,
      llm-agents,
      neovim-nightly-overlay,
      nix-index-database,
      nixos,
      nixos-unstable,
      nixpkgs-zotero,
      nixpkgs,
      noctalia,
      nvf,
      obsidian-extensions,
      self,
      sops-nix,
      umbriel,
      ...
    }@inputs:
    let
      forAllSystems = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed;
      makeHome =
        {
          modules ? [ ],
          pkgs,
          system ? null,
          user,
        }:
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [
            {
              _module.args = {
                inherit inputs user;
              };
            }
            (if system == null then ./home-manager/${user} else ./home-manager/${user}/${system}.nix)
          ]
          ++ modules;
        };
      makeSystem =
        {
          modules ? [ ],
          nixpkgs,
          system,
          user ? null,
        }:
        nixpkgs.lib.nixosSystem {
          modules = [
            {
              _module.args = {
                inherit inputs;
              };
            }
            ./nixpkgs/${system}
          ]
          ++ nixpkgs.lib.optional (user != null) ./nixpkgs/${user}/${system}.nix
          ++ modules;
        };
      osDevices = builtins.attrNames (builtins.removeAttrs self.nixosConfigurations [ "iso" ]);
      homeTargets = builtins.filter (nixpkgs.lib.hasInfix "@") (
        builtins.attrNames self.homeConfigurations
      );
    in
    {
      apps = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          mkSwitchApp =
            {
              name,
              text,
            }:
            {
              type = "app";
              program = nixpkgs.lib.getExe (
                pkgs.writeShellApplication {
                  inherit name text;
                  runtimeInputs = with pkgs; [
                    coreutils
                    nh
                    openssh
                  ];
                }
              );
            };
        in
        {
          home-switch = mkSwitchApp {
            name = "home-switch";
            text = ''
              current_host="$(uname -n)"
              tmpdir="$(mktemp -d)"
              trap 'rm -rf "$tmpdir"' EXIT
              failed=()

              switch_remote_home() {
                local target="$1"
                local host="$2"
                shift 2

                local outlink="$tmpdir/$host"
                nh home build . -c "$target" -o "$outlink" "$@" || return 1
                if [ -e "$outlink" ]; then
                  local outpath
                  outpath="$(readlink -f "$outlink")"
                  nix copy --to "ssh://$target" "$outpath" "${pkgs.nh}" || return 1
                  ssh -t "$target" "${pkgs.nh}/bin/nh" home switch "$outpath" "$@" || return 1
                fi
              }

              for target in ${nixpkgs.lib.escapeShellArgs homeTargets}; do
                host="''${target#*@}"
                echo "==> Switching home on $target"
                if [ "$current_host" = "$host" ]; then
                  if ! nh home switch . -c "$target" "$@"; then
                    failed+=("$target")
                  fi
                else
                  if ! switch_remote_home "$target" "$host" "$@"; then
                    failed+=("$target")
                  fi
                fi
              done

              if [ "''${#failed[@]}" -gt 0 ]; then
                echo "Failed home switches: ''${failed[*]}" >&2
                exit 1
              fi
            '';
          };
          os-switch = mkSwitchApp {
            name = "os-switch";
            text = ''
              current_host="$(uname -n)"
              failed=()

              for host in ${nixpkgs.lib.escapeShellArgs osDevices}; do
                echo "==> Switching OS on $host"
                if [ "$current_host" = "$host" ]; then
                  if ! nh os switch . -H "$host" "$@"; then
                    failed+=("$host")
                  fi
                else
                  if ! nh os switch . -H "$host" --target-host "$host" "$@"; then
                    failed+=("$host")
                  fi
                fi
              done

              if [ "''${#failed[@]}" -gt 0 ]; then
                echo "Failed OS switches: ''${failed[*]}" >&2
                exit 1
              fi
            '';
          };
        }
      );
      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = with pkgs; [
              nixd
              nixfmt
            ];
          };
        }
      );
      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-tree);
      homeConfigurations = {
        "gabriel" = makeHome {
          modules = [
            nix-index-database.homeModules.default
            noctalia.homeModules.default
            nvf.homeModules.default
            sops-nix.homeModules.default
          ];
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          user = "gabriel";
        };
        "gabriel@nix-notebook" = makeHome {
          system = "nix-notebook";
          modules = [
            nix-index-database.homeModules.default
            noctalia.homeModules.default
            nvf.homeModules.default
            sops-nix.homeModules.default
            umbriel.homeModules.default
          ];
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          user = "gabriel";
        };
        "gabriel@nix-pc" = makeHome {
          system = "nix-pc";
          modules = [
            nix-index-database.homeModules.default
            noctalia.homeModules.default
            nvf.homeModules.default
            sops-nix.homeModules.default
            umbriel.homeModules.default
          ];
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          user = "gabriel";
        };
      };
      nixosConfigurations = {
        iso = makeSystem {
          modules = [
            disko.nixosModules.disko
          ];
          inherit nixpkgs;
          system = "iso";
        };
        nix-notebook = makeSystem {
          modules = [
            disko.nixosModules.disko
            sops-nix.nixosModules.sops
          ];
          inherit nixpkgs;
          system = "nix-notebook";
          user = "gabriel";
        };
        nix-pc = makeSystem {
          modules = [
            disko.nixosModules.disko
            sops-nix.nixosModules.sops
          ];
          inherit nixpkgs;
          system = "nix-pc";
          user = "gabriel";
        };
        nix-server = makeSystem {
          system = "nix-server";
          modules = [
            "${nixos-unstable}/nixos/modules/services/web-apps/grimmory.nix"
            disko.nixosModules.disko
            sops-nix.nixosModules.sops
          ];
          nixpkgs = nixos;
          user = "gabriel";
        };
      };
      overlays.default = finalAttrs: previousAttrs: {
        gopass-pass = finalAttrs.callPackage ./packages/gopass-pass { };
        # Work around stale frontend pnpmDeps hash in nixos-unstable (fixed upstream in nixpkgs#592403).
        grimmory =
          inputs.nixos-unstable.legacyPackages.${finalAttrs.stdenv.hostPlatform.system}.grimmory.overrideAttrs
            (prev: {
              frontend = prev.frontend.overrideAttrs (frontendPrev: {
                pnpmDeps = frontendPrev.pnpmDeps.override {
                  hash = "sha256-a8uiK/tkzPUPHycjVZ6UVAozfBGDz5o2ipYpG3TmR1o=";
                };
              });
            });
        librewolf = inputs.nixos-unstable.legacyPackages.${finalAttrs.stdenv.hostPlatform.system}.librewolf;
        tor-browser =
          inputs.nixos-unstable.legacyPackages.${finalAttrs.stdenv.hostPlatform.system}.tor-browser;
        zotero = inputs.nixpkgs-zotero.legacyPackages.${finalAttrs.stdenv.hostPlatform.system}.zotero;
      };
    };
}
