# Flexoki Light (https://github.com/kepano/flexoki-neovim).
# Provides `flexoki-light` / `flexoki-dark`. We use light + background=light.
# Not packaged in nixpkgs, so it is pinned from GitHub.
# LazyVim default would be tokyonight: https://www.lazyvim.org/plugins/colorscheme
{ pkgs, ... }:
let
  flexoki-neovim = pkgs.vimUtils.buildVimPlugin {
    pname = "flexoki-neovim";
    version = "2025-08-26";
    src = pkgs.fetchFromGitHub {
      owner = "kepano";
      repo = "flexoki-neovim";
      rev = "c3e2251e813d29d885a7cbbe9808a7af234d845d";
      hash = "sha256-TlBP99MBAT/H0Uut1MF8SnIDoeetcdHLKrWal2oO2Ug=";
    };
  };
in
{
  colorschemes = {
    gruvbox.enable = false;
    tokyonight.enable = false;
  };

  colorscheme = "flexoki-light";

  opts.background = "light";

  extraPlugins = [
    flexoki-neovim
  ];
}
