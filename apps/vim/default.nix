{ config, lib, pkgs, ... }:

{
  programs.nvf = {
    enable = true;
    settings = {
      vim.viAlias = true;
      vim.vimAlias = true;
      vim.lsp = {
        enable = true;
        inlayHints.enable = true;
        formatOnSave = true;
      };
      vim.languages.nix.lsp.enable = true;
      vim.languages.nix.lsp.servers = [ "nixd" ];
      vim.lsp.presets.nixd.enable = true;
      vim.startPlugins = [ pkgs.vimPlugins.dracula-nvim ];
    };
  };
}
