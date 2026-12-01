{ inputs, ... }:
{
  nixpkgs = {
    config = {
      allowUnfree = true;
      permittedInsecurePackages = [
        "firefox-esr-140-bin-unwrapped-140.17.0esr"
      ];
    };
    overlays = with inputs; [
      llm-agents.overlays.shared-nixpkgs
      neovim-nightly-overlay.overlays.default
      noctalia.overlays.default
      nur.overlays.default
      self.overlays.default
      umbriel.overlays.default
    ];
  };
}
