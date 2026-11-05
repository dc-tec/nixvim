# Personal theme choice: pure (https://github.com/loeclos/pure.nvim).
# Not packaged in nixpkgs, so it is pinned from GitHub below.
# LazyVim default would be tokyonight: https://www.lazyvim.org/plugins/colorscheme
{ pkgs, ... }:
let
  pure-nvim = pkgs.vimUtils.buildVimPlugin {
    pname = "pure.nvim";
    version = "2026-11-04";
    src = pkgs.fetchFromGitHub {
      owner = "loeclos";
      repo = "pure.nvim";
      rev = "19abd754188a5ba5ac383d99d4a9da44b12a4d6e";
      hash = "sha256-0c8Kzb4t4VIAjJLMO9mzFjVX4ZfWFStb1pgOgZ/FkTU=";
    };
  };
in
{
  colorschemes = {
    gruvbox.enable = false;
    tokyonight.enable = false;
  };

  colorscheme = "pure";

  extraPlugins = [
    pure-nvim
  ];
}
