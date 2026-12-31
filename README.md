# nvim

Neovim (0.13+) configuration packaged with [mnw](https://github.com/Gerg-L/mnw) — Nix manages plugins, prebuilt Treesitter grammars, LSPs, formatters, and CLI dependencies, while the editor config stays in plain Lua.

## Usage

```sh
nix run            # run pure Nix-wrapped Neovim
nix run .#devMode  # run with live local Lua edits (no rebuild needed)
nix flake update   # update plugins, grammars, and tools
```

To use in a NixOS / `nix-darwin` / Home Manager flake:

```nix
inputs.nvim.url = "github:sinrohit/nvim";
# then add to packages:
inputs.nvim.packages.${pkgs.stdenv.hostPlatform.system}.default
```

> Runtime tools in `extraBinPath` are appended to `PATH`, so per-project `devShell`s (`nix develop` / `direnv`) take precedence over bundled LSPs and formatters.

## Layout

- `flake.nix` — flake inputs (`nixpkgs` on `master` for Neovim 0.13, `mnw`, `nivvie.nvim`, `99`) and package outputs (`default`, `devMode`)
- `config.nix` — plugins, prebuilt Treesitter grammars, and `extraBinPath` tools
- `lua/` — core config (`config.lua`, `options.lua`, `ui.lua`, `editor.lua`, `keybindings.lua`, `autocmds.lua`, `terminal.lua`, `ai.lua`)
- `ftplugin/` — per-language LSP and Treesitter setup (`c`, `cpp`, `objc`, `objcpp`, `go`, `lua`, `nix`, `rust`, `zig`, `gitcommit`)

## Keymaps (`<leader>` = `Space`)

| Key | Action |
| :--- | :--- |
| `<leader>e` / `-` | Snacks sidebar explorer / Oil file explorer |
| `<leader><leader>` | fzf-lua picker menu |
| `<leader>ff` / `<leader>fg` / `<leader>fb` / `<leader>ft` | Find files / live grep / buffers / todos |
| `<leader>sr` | Project search and replace (grug-far) |
| `s` / `S` | Flash jump / Flash Treesitter select |
| `<leader>xx` / `<leader>xX` / `<leader>xq` / `<leader>xl` | Diagnostics / buffer diagnostics / quickfix / loclist (Trouble) |
| `]]` / `[[` | Next / previous LSP word reference |
| `]t` / `[t` | Next / previous TODO comment |
| `<leader>un` | Dismiss notifications |
| `<leader>gd` / `<leader>gr` | LSP definitions / references |
| `<leader>fd` / `<leader>fD` | Document / workspace diagnostics |
| `<leader>gg` / `<C-t>` | Lazygit / ToggleTerm (`<Esc><Esc>` exits terminal mode) |
| `<leader>mv` | Toggle Markview markdown rendering |
| `<leader>9a` | Toggle interactive `agy` float |
| `<leader>9v` / `<leader>9s` / `<leader>9x` | 99 visual prompt / search / stop requests (uses `agy`) |
| `<leader>9o` / `<leader>9l` | 99 open last result / view logs |
| `<leader>9m` / `<leader>9p` | 99 select model / provider (fzf-lua) |
| `<leader>y` / `<leader>p` | Yank / paste system clipboard (OSC 52) |

## Notes

- `devMode` points at `~/.config/nvim` in `config.nix` — update `plugins.dev.myconfig.impure` if you clone this elsewhere.
- State and data live under `NVIM_APPNAME=mnw` (`~/.local/{share,state}/mnw`) by default.
