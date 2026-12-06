{
  pkgs,
  lib,
  inputs,
  ...
}:
{
  initLua = ''
    require("config")
  '';

  plugins = {
    dev.myconfig = {
      pure = lib.fileset.toSource {
        root = ./.;
        fileset = lib.fileset.unions [
          ./lua
          ./ftplugin
        ];
      };
      impure = "~/Desktop/nvim";
    };

    start = with pkgs.vimPlugins; [
      # Theme & UI
      tokyonight-nvim
      nvim-web-devicons
      bufferline-nvim
      gitsigns-nvim
      fidget-nvim
      which-key-nvim
      markview-nvim

      # Navigation, terminal & editing
      oil-nvim
      fzf-lua
      toggleterm-nvim
      conform-nvim

      # LSP & completion
      nvim-lspconfig
      blink-cmp

      # Session management (not in nixpkgs)
      {
        pname = "nivvie.nvim";
        src = inputs.nivvie-nvim;
      }

      # Treesitter with prebuilt grammars
      (nvim-treesitter.withPlugins (
        p: with p; [
          c
          cpp
          go
          gotmpl
          lua
          markdown
          markdown_inline
          nix
          objc
          rust
          zig
        ]
      ))
    ];
  };

  # Appended to vim.env.PATH so per-project devShells take precedence.
  extraBinPath = with pkgs; [
    # Core CLI tools
    ripgrep
    fzf
    fd
    bat
    lazygit
    git

    # Language servers
    clang-tools # clangd
    gopls
    nil # nil_ls
    rust-analyzer
    zls

    # Formatters
    stylua
    nixfmt
    shfmt
    taplo
    zig # zigfmt
    go # gofmt
    gotools # goimports
    rustfmt
    ruff # ruff_format
    codespell
  ];
}
