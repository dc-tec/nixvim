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
      rev = "1c83a3122b7334f0cd12ac7501128abdb2d3c3a4";
      hash = "sha256-YC6dncJnv6VCrplC1mMnoWPPiJ1BMFvgKA4ZcNB/VJc=";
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
