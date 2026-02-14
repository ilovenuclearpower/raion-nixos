{config, lib, pkgs, inputs,  ... }:
let
  unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system};
  claudeConfig = {
    setting1 = "burrito";
  };
in
{
  home.file = {
    ".claude/settings.json" = {
    recursive = true;
    type = "file";
    text = builtins.toJSON claudeConfig;
  };
};
}
