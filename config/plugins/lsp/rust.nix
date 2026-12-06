{ pkgs, ... }:
{
  plugins = {
    rustaceanvim = {
      enable = true;
      settings = {
        server = {
          default_settings = {
            rust-analyzer = {
              check = {
                command = "clippy";
              };
              cargo = {
                allFeatures = true;
                buildScripts = {
                  enable = true;
                };
              };
              procMacro = {
                enable = true;
              };
              diagnostics = {
                enable = true;
              };
              inlayHints = {
                bindingModeHints = {
                  enable = true;
                };
                closureReturnTypeHints = {
                  enable = "always";
                };
                discriminantHints = {
                  enable = "always";
                };
                expressionAdjustmentHints = {
                  enable = "always";
                };
                implicitDrops = {
                  enable = true;
                };
                lifetimeElisionHints = {
                  enable = "always";
                };
                rangeExclusiveHints = {
                  enable = true;
                };
              };
            };
          };
        };
      };
    };
    crates = {
      enable = true;
    };
  };
}
