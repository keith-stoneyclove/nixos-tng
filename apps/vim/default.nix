{
  config,
  lib,
  pkgs,
  ...
}:
{
  environment.variables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };
  programs.nvf = {
    enable = true;
    settings.vim = {
      viAlias = true;
      vimAlias = true;
      lsp = {
        enable = true;
        inlayHints.enable = true;
        formatOnSave = true;
      };
      languages = {
        #        enableLSP = true;
        enableFormat = true;
        enableTreesitter = true;
        enableExtraDiagnostics = true;

        nix = {
          enable = true;
          lsp.servers = [ "nixd" ];
          format.type = [ "nixfmt" ]; # "alejandra"];
        };
      };
      options = {
        tabstop = 2;
        shiftwidth = 2;
        softtabstop = 2;
        expandtab = true;
      };
      autocomplete.blink-cmp.enable = true;

      #      vim.languages.nix.lsp.enable = true;
      #      vim.languages.nix.lsp.servers = [ "nixd" ];
      #      vim.lsp.presets.nixd.enable = true;
      #      vim.startPlugins = [ pkgs.vimPlugins.dracula-nvim ];
    };
  };
}
