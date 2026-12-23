# Neovim config

Minimal Neovim (0.13+) config built on native features with a few plugins managed by `vim.pack`.

## Features

- **Native LSP** — `vim.lsp.enable()` with built-in completion and diagnostics
- **Fuzzy Find & Live Grep** — `mini.pick`
- **File Manager** — `oil.nvim`
- **Statusline** — `lualine.nvim`
- **Icons** — `nvim-web-devicons`

## Keymaps

- `<leader>w` / `<leader>q` — write / quit
- `<leader>ff` find files, `<leader>fg` live grep, `<leader>fb` buffers, `<leader>fh` help
- `<leader>lf` — format buffer (LSP)
- `gd`, `gD`, `gr`, `gi`, `K` — LSP navigation
- `<leader>rn`, `<leader>ca`, `<leader>d` — rename, code action, diagnostic float
- `[d` / `]d` — previous / next diagnostic
- `-` / `<leader>-` — open Oil / toggle Oil float
