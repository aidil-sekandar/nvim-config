# Neovim Configuration

My personal Neovim configuration, built with Lua and managed using [lazy.nvim](https://github.com/folke/lazy.nvim).

A minimal, keyboard-driven development environment focused on functional programming, academic work, and general software development.

## Preview

<img width="1708" height="1037" alt="Neovim configuration preview" src="https://github.com/user-attachments/assets/fadb73ff-5704-4df6-9d79-ed25c770493a" />

## Features

- **Theme:** Customized [Sonokai](https://github.com/sainnhe/sonokai) with a darker, consistent background and subtle UI elements.
- **File Explorer:** [Neo-tree](https://github.com/nvim-neo-tree/neo-tree.nvim).
- **Statusline:** [Lualine](https://github.com/nvim-lualine/lualine.nvim).
- **Buffer Management:** [Bufferline](https://github.com/akinsho/bufferline.nvim), with keyboard navigation and save-aware closing commands.
- **Fuzzy Finding:** [Telescope](https://github.com/nvim-telescope/telescope.nvim).
- **Syntax Highlighting:** Tree-sitter with rainbow delimiters.
- **Autocompletion:** [blink.cmp](https://github.com/Saghen/blink.cmp), including LSP suggestions.
- **Code Formatting:** [Conform](https://github.com/stevearc/conform.nvim), including OCamlFormat.
- **Integrated Terminal:** [ToggleTerm](https://github.com/akinsho/toggleterm.nvim), with Racket and OCaml run shortcuts.
- **Code Navigation:** LSP support and breadcrumbs using nvim-navic.
- **LaTeX:** VimTeX, Latexmk, and Skim for continuous compilation and PDF preview.
- **Diagnostics:** Inline diagnostics and floating diagnostic windows.

## Language Support

| Language | Support |
|---|---|
| Lua | Tree-sitter, Lua language server, StyLua formatting |
| Python | Tree-sitter, Pyright LSP, Ruff formatting |
| Racket | Tree-sitter, vim-racket, indentation-only formatting, language selector |
| OCaml | Tree-sitter, OCaml LSP (Merlin), blink.cmp completion, OCamlFormat, Dune, UTop |
| Lean 4 | lean.nvim and Lean language tooling |
| LaTeX | VimTeX, Latexmk, Skim live PDF preview |

The configuration is particularly oriented toward exploring functional programming, mathematical reasoning, and theorem proving.

## Keybindings

The leader key is `Space`.

### General

| Keybinding | Action |
|---|---|
| `Space + w` | Save current file |
| `Space + e` | Toggle Neo-tree |
| `Space + t` | Toggle integrated terminal |
| `Space + r` | Save and run current Racket or OCaml program |
| `Space + f + m` | Format or reindent current file |

### Buffer Navigation and Closing

| Keybinding | Action |
|---|---|
| `Shift + h` | Previous buffer |
| `Shift + l` | Next buffer |
| `Space + 1–9` | Jump to buffer by position |
| `Space + b + d` | Ask to save, discard, or cancel; close only the current buffer and keep Neovim open |
| `Space + b + o` | Save and close other buffers; keep current buffer open |
| `Space + b + a` | Save all buffers and quit Neovim |

The close-current-buffer action switches to another buffer (or creates an empty one) before deleting the selected buffer, so Neovim remains open. Save failures prevent the corresponding save-first closing operation from proceeding.

### Telescope

| Keybinding | Action |
|---|---|
| `Space + f + f` | Find files |
| `Space + f + g` | Search text |
| `Space + f + b` | Find open buffers |

### LSP

| Keybinding | Action |
|---|---|
| `gd` | Go to definition |
| `K` | Show documentation and type information |
| `grr` | Find references |
| `Space + r + n` | Rename symbol |
| `Space + c + a` | Code actions |
| `Space + d` | Show diagnostics |
| `]d` | Next diagnostic |
| `[d` | Previous diagnostic |

### Terminal

| Keybinding | Action |
|---|---|
| `Ctrl + \` | Toggle terminal |
| `Esc Esc` | Exit terminal input mode |
| `Ctrl + h` | Move to the left window |
| `Ctrl + k` | Move to the upper window |

### LaTeX (VimTeX)

| Keybinding | Action |
|---|---|
| `,ll` | Start/stop continuous compilation |
| `,lv` | Open or focus the PDF viewer |
| `,lc` | Clean auxiliary compilation files |
| `,le` | View compilation errors |
| `,lt` | Open the LaTeX table of contents |

## Installation

### Requirements

- Neovim 0.11+ (tested with 0.12.7)
- Git
- A Nerd Font (recommended for icons)
- [ripgrep](https://github.com/BurntSushi/ripgrep) for Telescope text search
- Language-specific tools as needed

For macOS with Homebrew:

```bash
brew install neovim git ripgrep
```

### Clone the repository

Back up any existing Neovim configuration first.

```bash
git clone https://github.com/aidil-sekandar/nvim-config.git ~/.config/nvim
```

### Start Neovim

```bash
nvim
```

The configuration bootstraps lazy.nvim automatically. Allow the plugin manager to install the required plugins. Run `:Lazy sync` if necessary, then restart Neovim.

### Language-specific dependencies

- **Lua:** lua-language-server and StyLua
- **Python:** Pyright and Ruff
- **Racket:** Racket installation
- **OCaml:** opam, OCaml compiler, Dune, OCaml LSP server, OCamlFormat, and UTop
- **Lean:** Lean 4 and Lake, typically installed through elan
- **LaTeX:** BasicTeX or MacTeX, Latexmk, and Skim

Some language servers are managed through Mason, while other tools must be installed separately.

### OCaml setup (macOS)

Install and initialize opam, then create the OCaml 5.3.0 switch used for this setup:

```bash
brew install opam
opam init
opam switch create 5.3.0 ocaml-base-compiler.5.3.0
eval "$(opam env --switch=5.3.0)"
opam install dune ocaml-lsp-server ocamlformat utop
```

Ensure your shell loads the opam environment before launching Neovim. Check that the executables are available:

```bash
which ocamllsp ocamlformat dune
```

For a new Dune project:

```bash
dune init proj hello
cd hello
printf 'profile=conventional\n' > .ocamlformat
dune build
dune exec hello
```

Building a Dune project generates the metadata Merlin needs for project-aware OCaml LSP diagnostics and completion. `Space + r` runs the configured Dune executable for the current OCaml project, or uses the OCaml interpreter for standalone `.ml` files. The current run mapping assumes a conventional `bin/main.exe` target for Dune projects; projects with other executable names may need a custom command.

## Appearance

The configuration uses a customized Sonokai dark theme.

| UI Element | Color |
|---|---|
| Editor background | `#1E2026` |
| Neo-tree background | `#1E2026` |
| Statusline background | `#30333B` |
| Popup background | `#33353F` |
| Primary foreground | `#E2E2E3` |
| Soft gray syntax | `#C5C7CE` |

The goal is to maintain a consistent, low-distraction environment while preserving useful syntax highlighting.

## Configuration Structure

```text
~/.config/nvim/
├── init.lua
├── lazy-lock.json
├── .gitignore
└── README.md
```

The configuration is currently maintained primarily in a single `init.lua` file.

## Philosophy

This configuration prioritizes:

- **Keyboard-first interaction:** Minimize reliance on the mouse.
- **Simplicity:** Keep the environment understandable and maintainable.
- **Consistency:** Maintain a cohesive visual experience across the editor, terminal, and file explorer.
- **Learning:** Build a development environment that encourages understanding the tools rather than hiding their behavior.

The configuration is a personal, evolving project rather than a general-purpose Neovim distribution.

## License

Personal configuration shared for reference and experimentation. Third-party plugins remain subject to their respective licenses.

