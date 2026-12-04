{ pkgs, inputs, ... }:
{
  nix = {
    package = pkgs.lix;
    settings = {
      nix-path = [ "nixpkgs=${inputs.nixpkgs}" ];
      trusted-users = [ "@wheel" ];
      substituters = [
        "https://cache.nixos.org"
        "https://nix-community.cachix.org"

      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      ];
      auto-optimise-store = true;
    };
    # Automatically optimize the Nix store to save space by hard-linking
    # identical files together. These savings add up.
    # keep-* for nix-direnv nix-shell generations
    extraOptions = ''
      keep-outputs = true
      keep-derivations = true
      experimental-features = nix-command flakes
      use-xdg-base-directories = true
    '';
    nix.gc = {
      automatic = true;
      interval = { Weekday = 0; Hour = 0; Minute = 0; };
      options = "--delete-older-than 30d";
    };
  };
}
