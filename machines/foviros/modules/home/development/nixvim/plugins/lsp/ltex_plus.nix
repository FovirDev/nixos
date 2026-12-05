{ ... }: {
  plugins.lsp.servers.ltex_plus = {
    enable = true;

    filetypes = [
      "bibtex"
      "latex"
      "markdown"
      "tex"
    ];
    settings.ltex = {
      checkFrequency = "save";
      enabled = [
        "bibtex"
        "latex"
        "markdown"
        "tex"
      ];
    };
  };
}
