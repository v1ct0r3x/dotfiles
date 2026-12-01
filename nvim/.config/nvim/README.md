# Neovim Configuration

A modular Neovim configuration tailored for **Mechatronics Engineering** (C, C++, CMake, Rust, ROS/URDF), **AI/ML Engineering** (Python, `uv`, Jupyter `.ipynb`), and **Full-Stack Web Development** (MERN, Django, Flask, FastAPI, TypeScript, React, TanStack, Tailwind CSS, Bootstrap).

* **Leader key**: `<Space>`
* **Local leader**: `\`

---

## Everyday Neovim Shortcuts (Built-in)

### Motions & Navigation
| Shortcut | Action |
|---|---|
| `h` / `j` / `k` / `l` | Move left / down / up / right |
| `w` / `b` / `e` | Next word start / previous word start / word end |
| `0` / `^` / `$` | Start of line / first non-blank char / end of line |
| `gg` / `G` | Top of file / bottom of file |
| `<C-d>` / `<C-u>` | Scroll half-page down / up |
| `%` | Jump to matching bracket `()`, `{}`, `[]` |
| `f{char}` / `t{char}` | Jump to / before `{char}` on current line (`;` next, `,` prev) |
| `*` / `#` | Search word under cursor forward / backward |
| `/pattern` (`n` / `N`) | Search forward (`n` next match, `N` previous match) |
| `<C-o>` / `<C-i>` | Jump back / forward in jump list |

### Editing & Operators
| Shortcut | Action |
|---|---|
| `i` / `a` / `o` / `O` | Insert before / after / new line below / new line above |
| `u` / `<C-r>` | Undo / Redo |
| `.` | Repeat last change |
| `dd` / `yy` / `p` / `P` | Delete line / Yank (copy) line / Paste after / Paste before |
| `ciw` / `diw` / `yiw` | Change / Delete / Yank inner word |
| `ci"` / `ci(` / `ci{` | Change inside quotes / parentheses / braces |
| `v` / `V` / `<C-v>` | Visual char / Visual line / Visual block mode |
| `gc` / `gcc` | Toggle comment (Visual selection / current line — JSX/TSX/Django aware) |
| `>>` / `<<` | Indent / Unindent line |
| `:%s/old/new/gc` | Search & replace across file with confirmation |

### Surround (`mini.surround`)
| Shortcut | Action |
|---|---|
| `sa{motion}{char}` | Add surrounding (e.g. `saiw"` wraps word in quotes) |
| `sd{char}` | Delete surrounding (e.g. `sd"` removes quotes) |
| `sr{old}{new}` | Replace surrounding (e.g. `sr"'` changes `"` to `'`) |

### Built-in LSP & Diagnostics
| Shortcut | Action |
|---|---|
| `K` | Hover documentation |
| `gd` | Go to definition |
| `grr` / `gri` / `grn` / `gra` | References / Implementation / Rename symbol / Code action (Neovim 0.11+ defaults) |
| `[d` / `]d` | Jump to previous / next diagnostic (auto-opens float) |

---

## Custom Keymaps

### General, Buffers & Windows
| Shortcut | Action |
|---|---|
| `<Esc>` | Clear search highlight |
| `<leader>w` | Save current file |
| `<leader>ya` | Yank entire file to system clipboard |
| `<leader>q` | Open diagnostic quickfix/loclist |
| `<C-h/j/k/l>` | Focus left / down / up / right window |
| `<C-S-h/j/k/l>` | Move window left / down / up / right |
| `<leader>bn` / `<leader>bp` | Next / Previous buffer |
| `<leader>bf` / `<leader>bl` | First / Last buffer |
| `<leader>bd` / `<leader>bc` / `<leader>bw` | Delete buffer / Close window / Wipeout buffer |
| `<C-s>` | Toggle floating/bottom terminal (`toggleterm`) |
| `<Esc><Esc>` | Exit terminal mode back to Normal mode |
| `<leader>th` | Toggle LSP inlay hints for current buffer |

### File Navigation (`oil.nvim`, `telescope.nvim`, `harpoon`)
| Shortcut | Action |
|---|---|
| `-` | Open Oil file manager in current directory |
| `<leader>fm` | Open Oil in floating window |
| `<leader>ff` | Telescope: Find files |
| `<leader>fg` | Telescope: Live grep |
| `<leader>fb` | Telescope: Open buffers |
| `<leader>fh` | Telescope: Help tags |
| `<leader>ha` / `<leader>hc` | Harpoon: Add file / Clear list |
| `<leader>hh` | Harpoon: Toggle quick menu |
| `<leader>1` – `<leader>9` | Harpoon: Jump to file 1–9 |
| `<leader>hn` / `<leader>hp` | Harpoon: Next / Previous file |

### Completion & AI (`blink.cmp`, `copilot.lua`)
| Shortcut | Action |
|---|---|
| `<Tab>` | Accept completion / Copilot suggestion |
| `<S-Tab>` | Jump forward in snippet |
| `<C-Space>` | Open completion menu / docs |
| `<C-n>` / `<C-p>` | Next / Previous completion item |
| `<C-e>` | Hide completion menu |
| `<leader>cp` / `<leader>ce` / `<leader>cd` / `<leader>cs` | Copilot panel / enable / disable / status |

### Language & Framework Shortcuts
| Shortcut | Action |
|---|---|
| `<leader>rp` | Run current Python file with `uv run` |
| `<leader>vs` | Select Python virtualenv / Conda / `uv` environment (`venv-selector`) |
| `<leader>rj` | Run current JavaScript file with `node` |
| `<leader>rc` | Compile & run current C file (`gcc -Wall -Wextra`) |
| `<leader>rx` | Compile & run current C++ file (`g++ -Wall -Wextra -std=c++20`) |
| `<leader>ch` | Switch C/C++ source & header (`clangd_extensions`) |
| `<leader>cb` / `<leader>cr` / `<leader>cg` | CMake Build / Run / Generate (`cmake-tools`) |
| `<leader>tw` / `<leader>ts` | Toggle Tailwind class conceal / Sort Tailwind classes |
| `<leader>xx` / `<leader>xX` / `<leader>xs` | Trouble: Workspace diagnostics / Buffer diagnostics / Symbols |
| `<leader>Rs` / `<leader>Ra` / `<leader>Rb` | Kulala: Run HTTP request / Run all / Scratchpad |
| `<leader>db` | Toggle Database UI (`vim-dadbod-ui`) |
| `<leader>mp` | Toggle Markdown Preview in browser |
| `<leader>ls` / `<leader>lo` / `<leader>lr` / `<leader>lS` | KiteHost: Start / Open / Reload / Stop live dev server |

---

## Installed Plugins & Their Purpose

### Core UI & Editing
* **`catppuccin/nvim`** ([colorscheme.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/colorscheme.lua)) — Catppuccin Mocha colorscheme.
* **`nvim-lualine/lualine.nvim`** ([lualine.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/lualine.lua)) — Statusline.
* **`akinsho/bufferline.nvim`** ([bufferline.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/bufferline.lua)) — Top buffer tab bar.
* **`lukas-reineke/indent-blankline.nvim`** ([indentbankline.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/indentbankline.lua)) — Indentation guides.
* **`rachartier/tiny-inline-diagnostic.nvim`** ([tinylinediagnostic.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/tinylinediagnostic.lua)) — Clean inline diagnostic messages.
* **`folke/snacks.nvim`** ([snacks.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/snacks.lua)) — Inline image rendering (used by `ipynb.nvim`).
* **`windwp/nvim-autopairs`** ([nvimautopairs.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/nvimautopairs.lua)) — Auto-close brackets and quotes.
* **`windwp/nvim-ts-autotag`** ([nvimtsautotag.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/nvimtsautotag.lua)) — Auto-close & rename HTML/JSX/TSX/Django tags.
* **`nvim-mini/mini.surround`** ([minisurround.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/minisurround.lua)) — Add, delete, and replace surroundings.
* **`folke/ts-comments.nvim`** ([tscomments.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/tscomments.lua)) — Context-aware commenting for TSX/JSX/HTML/Django.
* **`lewis6991/gitsigns.nvim`** ([gitsigns.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/gitsigns.lua)) — Git gutter signs and hunk indicators.

### Navigation & Terminal
* **`stevearc/oil.nvim`** ([filemanager.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/filemanager.lua)) — Edit filesystem like a Neovim buffer.
* **`nvim-telescope/telescope.nvim`** ([telescope.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/telescope.lua)) — Fuzzy finder for files, grep, buffers, and help.
* **`ThePrimeagen/harpoon`** ([harpoon.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/harpoon.lua)) — Pin and jump instantly between frequently used files.
* **`akinsho/toggleterm.nvim`** ([terminal.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/terminal.lua)) — Integrated toggleable terminal & code runners.

### LSP, Completion, Formatting & Linting
* **`mason-org/mason.nvim` & `mason-lspconfig.nvim`** ([mason.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/mason.lua), [lsp.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/lsp.lua)) — Manage and auto-enable LSP servers.
* **`WhoIsSethDaniel/mason-tool-installer.nvim`** ([toolinstaller.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/toolinstaller.lua)) — Auto-installs LSPs, formatters, and linters (`pyright`, `ruff`, `typescript-language-server`, `tailwindcss-language-server`, `clangd`, `neocmakelsp`, `djlint`, `prettier`, `eslint_d`, `stylua`, `yaml-language-server`, `lemminx`, `dockerls`, etc.).
* **`nvim-treesitter/nvim-treesitter`** ([treesitter.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/treesitter.lua)) — Syntax highlighting and indentation across all languages.
* **`saghen/blink.cmp` + `LuaSnip` + `friendly-snippets`** ([completions.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/completions.lua)) — Fast completion engine with Django/DRF/HTML snippets.
* **`zbirenbaum/copilot.lua` + `blink-cmp-copilot`** ([copilot.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/copilot.lua)) — GitHub Copilot suggestions integrated into `blink.cmp`.
* **`stevearc/conform.nvim`** ([formatter.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/formatter.lua)) — Format-on-save (`ruff`, `prettier`, `eslint_d`, `djlint`, `clang_format`, `rustfmt`, `stylua`).
* **`mfussenegger/nvim-lint`** ([linter.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/linter.lua)) — Asynchronous linting (`eslint_d` for JS/TS/JSX/TSX, `djlint`, `htmlhint`, `stylelint`, `cpplint`, `luacheck`).

### Language, Mechatronics, AI/ML & Full-Stack Plugins
* **`mrcjkb/rustaceanvim` & `saecki/crates.nvim`** ([rust.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/rust.lua)) — Full Rust IDE experience (`rust-analyzer`, `clippy`, `Cargo.toml` crate management).
* **`p00f/clangd_extensions.nvim` & `Civitasv/cmake-tools.nvim`** ([cpp.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/cpp.lua)) — C/C++ header/source switching, AST/inlay helpers, and CMake build/run integration.
* **`linux-cultist/venv-selector.nvim`** ([python.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/python.lua)) — Switch Python `.venv`, `uv`, and `conda` environments for LSP.
* **`ajbucci/ipynb.nvim`** ([ipynb.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/ipynb.lua)) — Edit and view Jupyter `.ipynb` notebooks inside Neovim.
* **`dmmulroy/ts-error-translator.nvim` & `luckasRanarison/tailwind-tools.nvim`** ([web.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/web.lua)) — Human-readable TypeScript/React/TanStack errors and Tailwind class sorting/concealing.
* **`brenoprata10/nvim-highlight-colors`** ([nvimcolorizer.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/nvimcolorizer.lua)) — Live color swatches in buffers and `blink.cmp` for CSS, Hex, and Tailwind.
* **`mistweaverco/kulala.nvim`**, **`vim-dadbod-ui`**, **`folke/trouble.nvim`** ([fullstack.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/fullstack.lua)) — `.http` API client, SQL/DB browser, and workspace diagnostics panel.
* **`selimacerbas/kitehost.nvim`** ([kitehost.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/kitehost.lua)) — Built-in live-reload static dev server.
* **`MeanderingProgrammer/render-markdown.nvim` & `iamcco/markdown-preview.nvim`** ([rendermarkdown.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/rendermarkdown.lua), [markdownpreview.lua](file:///home/v1ct0r3x/dotfiles/nvim/.config/nvim/lua/plugins/markdownpreview.lua)) — In-buffer and browser Markdown rendering.
