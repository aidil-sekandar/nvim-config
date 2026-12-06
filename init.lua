-- ==========================================
-- Basic Nvim Settings
-- ==========================================

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Allow cursor to wrap between lines
vim.opt.whichwrap:append("h,l")
-- Wrap cursor between lines using Vim motions and arrow keys
vim.opt.whichwrap:append("h,l,<,>,[,]")

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Editor appearance
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- System clipboard
vim.opt.clipboard = "unnamedplus"

-- Better split behavior
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Leader key
vim.g.mapleader = " "

-- Save file with Space + w
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", {
	desc = "Save file",
})

-- Bracket matching
vim.opt.showmatch = true
vim.opt.matchtime = 2

-- Enable matching-parenthesis highlighting
vim.cmd("runtime plugin/matchparen.vim")

-- Lean setup
vim.g.maplocalleader = ","

-- ==========================================
-- Lazy Nvim Setting (Plugin Manager)
-- ==========================================

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup({
	{
		"nvim-lualine/lualine.nvim",
		lazy = false,
	},

	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
	},

	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
	},

	{
		"stevearc/conform.nvim",
		lazy = false,
	},

	{
		"benknoble/vim-racket",
		ft = { "racket", "scheme" },
	},

	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		lazy = false,
	},
	{
		"akinsho/toggleterm.nvim",
		version = "*",
	},

	-- LSP configuration
	{
		"neovim/nvim-lspconfig",
		lazy = false,
	},

	-- Language server installer
	{
		"mason-org/mason.nvim",
		opts = {},
	},

	-- Connect Mason with Neovim's LSP
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		opts = {
			ensure_installed = {
				"lua_ls",
				"pyright",
			},
		},
	},

	{
		"Julian/lean.nvim",
		ft = "lean",
		dependencies = {
			"neovim/nvim-lspconfig",
		},
	},

	{
		"s1n7ax/nvim-window-picker",
		version = "2.*",
		config = function()
			require("window-picker").setup({
				hint = "floating-big-letter",
				filter_rules = {
					include_current_win = false,
					autoselect_one = true,
					bo = {
						filetype = {
							"neo-tree",
							"neo-tree-popup",
							"notify",
						},
						buftype = {
							"terminal",
							"quickfix",
						},
					},
				},
			})
		end,
	},

	{
		"saghen/blink.cmp",
		version = "1.*",
		dependencies = {
			"rafamadriz/friendly-snippets",
		},
		opts = {
			keymap = {
				preset = "super-tab",
			},

			appearance = {
				nerd_font_variant = "mono",
			},

			completion = {
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 300,
					window = { border = "rounded" },
				},

				menu = {
					border = "rounded",
				},
			},

			sources = {
				default = {
					"lsp",
					"path",
					"snippets",
					"buffer",
				},
			},

			fuzzy = {
				implementation = "prefer_rust_with_warning",
			},
		},
	},

	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
	},

	{
		"HiPhish/rainbow-delimiters.nvim",
		submodules = false,
		main = "rainbow-delimiters.setup",
		opts = {},
	},

	{
		"sainnhe/sonokai",
		lazy = false,
		priority = 1000,
	},

	{
		"SmiteshP/nvim-navic",
		dependencies = {
			"neovim/nvim-lspconfig",
		},
		opts = {
			highlight = true,
			separator = " > ",
			depth_limit = 5,
		},
	},

	{
		"lervag/vimtex",
		lazy = false,
		init = function()
			vim.g.vimtex_view_method = "skim"
			vim.g.vimtex_compiler_method = "latexmk"

			vim.g.vimtex_compiler_latexmk = {
				out_dir = "build",
			}
		end,
	},
	{
		"aidil-sekandar/racket-lang.nvim",
		lazy = false,
		opts = {
			prompt_on_new_file = true,
		},
	},
})

-- ==========================================
-- Colorscheme: Sonokai (Default, opaque)
-- ==========================================
vim.opt.termguicolors = true
vim.o.background = "dark"
vim.g.sonokai_style = "default"
vim.g.sonokai_enable_italic = 0
vim.g.sonokai_disable_italic_comment = 1
vim.g.sonokai_transparent_background = 0
vim.g.sonokai_better_performance = 1
vim.cmd.colorscheme("sonokai")

-- ==========================================
-- Nvim Treesitter
-- ==========================================

require("nvim-treesitter").setup({
	install_dir = vim.fn.stdpath("data") .. "/site",
})

require("nvim-treesitter").install({
	"lua",
	"python",
	"racket",
	"ocaml",
	"ocaml_interface",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "lua", "python", "racket", "lean", "ocaml" },
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})

-- Sonokai-inspired rainbow delimiters
local rainbow_colors = {
	"#FC5D7C", -- red
	"#F5A97F", -- orange
	"#E7C664", -- yellow
	"#9ED072", -- green
	"#76CCE0", -- cyan
	"#B39DF3", -- violet
	"#85DACC", -- teal
}
for i, color in ipairs(rainbow_colors) do
	vim.api.nvim_set_hl(0, "RainbowDelimiter" .. ({
		"Red",
		"Yellow",
		"Blue",
		"Orange",
		"Green",
		"Violet",
		"Cyan",
	})[i], { fg = color })
end

-- One palette for all non-syntax UI elements.
local sonokai_ui = {
	bg = "#1E2026",
	panel = "#1E2026",
	popup = "#33353F",
	selected = "#414550",
	fg = "#E2E2E3",
	muted = "#9A9CA5",
	border = "#343740",
	green = "#9ED072",
	blue = "#76CCE0",
	yellow = "#E7C664",
	red = "#FC5D7C",
	purple = "#B39DF3",
}

local function sonokai_ui_highlights()
	local function hl(name, opts)
		vim.api.nvim_set_hl(0, name, opts)
	end

	-- ==========================================
	-- Editor
	-- ==========================================

	hl("Normal", {
		fg = sonokai_ui.fg,
		bg = sonokai_ui.bg,
	})

	hl("NormalNC", {
		fg = sonokai_ui.fg,
		bg = sonokai_ui.bg,
	})

	hl("SignColumn", { bg = sonokai_ui.bg })

	hl("EndOfBuffer", {
		fg = sonokai_ui.bg,
		bg = sonokai_ui.bg,
	})

	hl("CursorLine", { bg = sonokai_ui.popup })

	hl("MatchParen", {
		fg = sonokai_ui.yellow,
		bg = sonokai_ui.selected,
		bold = true,
	})

	-- ==========================================
	-- Integrated Terminal
	-- ==========================================

	hl("TermNormal", {
		fg = sonokai_ui.fg,
		bg = sonokai_ui.bg,
	})

	hl("TermNormalNC", {
		fg = sonokai_ui.fg,
		bg = sonokai_ui.bg,
	})

	-- ==========================================
	-- WinBar (Breadcrumb)
	-- ==========================================

	hl("WinBar", {
		fg = sonokai_ui.fg,
		bg = sonokai_ui.bg,
	})

	hl("WinBarNC", {
		fg = sonokai_ui.muted,
		bg = sonokai_ui.bg,
	})

	-- ==========================================
	-- Floating Windows
	-- ==========================================

	hl("NormalFloat", {
		fg = sonokai_ui.fg,
		bg = sonokai_ui.popup,
	})

	hl("FloatBorder", {
		fg = sonokai_ui.border,
		bg = sonokai_ui.popup,
	})

	-- Neo-tree confirmation popups
	hl("NeoTreeFloatNormal", {
		fg = "#E2E2E3",
		bg = sonokai_ui.popup,
	})

	hl("NeoTreeFloatBorder", {
		fg = sonokai_ui.border,
		bg = sonokai_ui.popup,
	})

	hl("NeoTreeTitleBar", {
		fg = "#E2E2E3",
		bg = sonokai_ui.selected,
		bold = true,
	})

	-- Blink.cmp suggestion and documentation windows
	for _, name in ipairs({
		"BlinkCmpMenu",
		"BlinkCmpDoc",
		"BlinkCmpSignatureHelp",
	}) do
		hl(name, {
			fg = sonokai_ui.fg,
			bg = sonokai_ui.popup,
		})
	end

	for _, name in ipairs({
		"BlinkCmpMenuBorder",
		"BlinkCmpDocBorder",
		"BlinkCmpSignatureHelpBorder",
	}) do
		hl(name, {
			fg = sonokai_ui.border,
			bg = sonokai_ui.popup,
		})
	end

	hl("BlinkCmpDocSeparator", {
		fg = sonokai_ui.border,
		bg = sonokai_ui.popup,
	})

	hl("BlinkCmpMenuSelection", {
		fg = sonokai_ui.fg,
		bg = sonokai_ui.selected,
		bold = true,
	})

	-- ==========================================
	-- Neo-tree: Same Background as Editor
	-- ==========================================

	for _, name in ipairs({
		"NeoTreeNormal",
		"NeoTreeNormalNC",
		"NeoTreeSignColumn",
	}) do
		hl(name, {
			fg = sonokai_ui.fg,
			bg = sonokai_ui.bg,
		})
	end

	hl("NeoTreeEndOfBuffer", {
		fg = sonokai_ui.bg,
		bg = sonokai_ui.bg,
	})

	-- ==========================================
	-- Window Separators
	-- ==========================================

	hl("WinSeparator", {
		fg = sonokai_ui.border,
		bg = sonokai_ui.bg,
	})

	hl("NeoTreeWinSeparator", {
		fg = sonokai_ui.border,
		bg = sonokai_ui.bg,
	})

	-- ==========================================
	-- Bufferline
	-- ==========================================

	hl("BufferLineOffsetSeparator", {
		fg = sonokai_ui.border,
		bg = sonokai_ui.bg,
	})
end

-- Apply UI highlights after theme/plugin highlight definitions settle.
local sonokai_ui_group = vim.api.nvim_create_augroup("CustomSonokaiUI", { clear = true })
local function apply_sonokai_ui_later()
	vim.schedule(function()
		if vim.g.colors_name == "sonokai" then
			sonokai_ui_highlights()
		end
	end)
end

vim.api.nvim_create_autocmd({ "ColorScheme", "VimEnter" }, {
	group = sonokai_ui_group,
	callback = apply_sonokai_ui_later,
})

-- Neo-tree or other plugins may redefine highlights on first opening.
vim.api.nvim_create_autocmd("FileType", {
	group = sonokai_ui_group,
	pattern = "neo-tree",
	callback = apply_sonokai_ui_later,
})

sonokai_ui_highlights()

-- ==========================================
-- LSP Configuration
-- ==========================================

-- OCaml Language Server
vim.lsp.enable("ocamllsp")

-- Lua Language Server
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},

			workspace = {
				library = {
					vim.env.VIMRUNTIME,
				},
			},
		},
	},
})

-- Python Language Server
vim.lsp.config("pyright", {
	settings = {
		python = {
			analysis = {
				typeCheckingMode = "basic",
				autoSearchPaths = true,
				useLibraryCodeForTypes = true,
			},
		},
	},
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)

		if client and client:supports_method("textDocument/documentSymbol") then
			require("nvim-navic").attach(client, args.buf)
		end
	end,
})

vim.api.nvim_create_autocmd({
	"BufEnter",
	"WinEnter",
	"LspAttach",
}, {
	callback = function()
		if vim.bo.buftype == "" then
			vim.wo.winbar = "%{%v:lua.require'nvim-navic'.get_location()%}"
		end
	end,
})

-- ==========================================
-- LSP Keybindings
-- ==========================================

-- Go to definition
vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
	desc = "Go to definition",
})

-- Show documentation
vim.keymap.set("n", "K", vim.lsp.buf.hover, {
	desc = "Show documentation",
})

-- Find references
vim.keymap.set("n", "grr", vim.lsp.buf.references, {
	desc = "Find references",
})

-- Rename symbol
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {
	desc = "Rename symbol",
})

-- Code actions
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {
	desc = "Code actions",
})

-- Show diagnostic details
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, {
	desc = "Show diagnostics",
})

-- Jump between diagnostics
vim.keymap.set("n", "]d", function()
	vim.diagnostic.jump({ count = 1 })
end, { desc = "Next diagnostic" })

vim.keymap.set("n", "[d", function()
	vim.diagnostic.jump({ count = -1 })
end, { desc = "Previous diagnostic" })

-- Automatically show warnings when hovering with cursor
vim.api.nvim_create_autocmd("CursorHold", {
	callback = function()
		vim.diagnostic.open_float(nil, {
			focusable = false,
			scope = "cursor",
		})
	end,
})

vim.opt.updatetime = 500

-- ==========================================
-- Diagnostic Window Appearance
-- ==========================================

vim.diagnostic.config({
	float = {
		border = "rounded",
		source = "if_many",
		header = "",
		prefix = "",
	},
})

-- ==========================================
-- Integrated Terminal
-- ==========================================

require("toggleterm").setup({
	on_open = function(term)
		vim.wo[term.window].winhighlight = "Normal:TermNormal,NormalNC:TermNormalNC"
	end,
	size = 15,
	open_mapping = [[<C-\>]],
	hide_numbers = true,
	shade_terminals = false,
	shading_factor = 2,
	direction = "horizontal",
	start_in_insert = true,
	insert_mappings = true,
	terminal_mappings = true,
	persist_size = true,
	close_on_exit = true,
	shell = vim.o.shell,
})

-- Run Racket or OCaml with Space + r
vim.keymap.set("n", "<leader>r", function()
	local ft = vim.bo.filetype
	local file = vim.fn.expand("%:p")
	local cmd

	-- Save current file
	vim.cmd("write")

	if ft == "racket" then
		cmd = "racket " .. vim.fn.shellescape(file)
	elseif ft == "ocaml" then
		local root = vim.fs.root(0, { "dune-project" })

		if root then
			local dune_file = vim.fn.glob(root .. "/bin/dune")

			if dune_file ~= "" then
				cmd = "cd " .. vim.fn.shellescape(root) .. " && dune exec ./bin/main.exe"
			else
				cmd = "ocaml " .. vim.fn.shellescape(file)
			end
		else
			cmd = "ocaml " .. vim.fn.shellescape(file)
		end
	else
		vim.notify("Unsupported filetype", vim.log.levels.WARN)
		return
	end

	require("toggleterm").exec(cmd, 1, 15, nil, "horizontal")
end, { desc = "Run current Racket or OCaml program" })

-- Toggle terminal with Space + t
vim.keymap.set("n", "<leader>t", "<cmd>ToggleTerm<CR>", {
	desc = "Toggle terminal",
})

-- Exit terminal input mode with Esc Esc
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], {
	desc = "Enter Terminal-Normal mode",
})

-- Return to editor from terminal
vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]], {
	desc = "Move to left window",
})

vim.keymap.set("t", "<C-k>", [[<C-\><C-n><C-w>k]], {
	desc = "Move to upper window",
})

-- ==========================================
-- Neo-tree File Explorer
-- ==========================================

require("neo-tree").setup({
	close_if_last_window = true,

	enable_git_status = true,
	enable_diagnostics = true,

	filesystem = {
		follow_current_file = {
			enabled = true,
		},

		filtered_items = {
			hide_dotfiles = false,
			hide_gitignored = false,
		},

		group_empty_dirs = true,
	},

	window = {
		position = "left",
		width = 25,

		mappings = {
			["<space>"] = "none",
		},
	},

	default_component_configs = {
		indent = {
			with_markers = true,
			with_expanders = true,
		},
		name = {
			use_git_status_colors = true,
		},
	},
})

-- Toggle Neo-tree
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", {
	desc = "Toggle Neo-tree",
})

-- Hide ~ in Neo-tree only
vim.api.nvim_create_autocmd("BufWinEnter", {
	callback = function(args)
		if vim.bo[args.buf].filetype == "neo-tree" then
			vim.wo.fillchars = "eob: "
		end
	end,
})

-- ==========================================
-- (Conform) Code Formatting
-- ==========================================

-- Conform setup (Lua formatting)
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "ruff_format" },
		ocaml = { "ocamlformat" },
	},

	format_on_save = function(bufnr)
		local ft = vim.bo[bufnr].filetype

		if ft == "lua" or ft == "python" or ft == "ocaml" then
			return {
				timeout_ms = 1000,
				lsp_format = "never",
			}
		end

		return nil
	end,
})

-- Manual formatting: Space + f + m
vim.keymap.set("n", "<leader>fm", function()
	local ft = vim.bo.filetype

	if ft == "racket" or ft == "scheme" then
		-- Reindent only; preserve existing line breaks
		vim.cmd("normal! gg=G")
	else
		-- Use Conform for other configured languages
		require("conform").format({
			async = true,
			lsp_format = "never",
		})
	end
end, { desc = "Format or reindent current file" })

-- ==========================================
-- Telescope Setting
-- ==========================================

require("telescope").setup({})

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })

vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Search text" })

vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })

-- ==========================================
-- Bufferline Setting (Tab System)
-- ==========================================

-- Bufferline configuration
require("bufferline").setup({
	highlights = {
		fill = { bg = sonokai_ui.panel },
		background = { fg = sonokai_ui.muted, bg = sonokai_ui.panel },
		buffer_visible = { fg = sonokai_ui.muted, bg = sonokai_ui.panel },
		buffer_selected = { fg = sonokai_ui.fg, bg = sonokai_ui.bg, bold = true, italic = false },
		separator = { fg = sonokai_ui.border, bg = sonokai_ui.panel },
		separator_visible = { fg = sonokai_ui.border, bg = sonokai_ui.panel },
		separator_selected = { fg = sonokai_ui.border, bg = sonokai_ui.bg },
		modified = { fg = sonokai_ui.yellow, bg = sonokai_ui.panel },
		modified_selected = { fg = sonokai_ui.yellow, bg = sonokai_ui.bg },
		close_button = { fg = sonokai_ui.muted, bg = sonokai_ui.panel },
		close_button_selected = { fg = sonokai_ui.fg, bg = sonokai_ui.bg },
		numbers = { fg = sonokai_ui.muted, bg = sonokai_ui.panel },
		numbers_selected = { fg = sonokai_ui.fg, bg = sonokai_ui.bg },
		offset_separator = { fg = sonokai_ui.border, bg = sonokai_ui.panel },
	},
	options = {
		mode = "buffers",
		numbers = "ordinal",
		diagnostics = false,

		separator_style = "thin",
		show_buffer_close_icons = false,
		show_close_icon = false,
		always_show_bufferline = true,

		-- Reserve space above Neo-tree
		offsets = {
			{
				filetype = "neo-tree",
				text = "File Explorer",
				text_align = "left",
				separator = true,
			},
		},
	},
})

-- Buffer navigation
vim.keymap.set("n", "<S-h>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })

vim.keymap.set("n", "<S-l>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })

-- Jump to buffers by position
for i = 1, 9 do
	vim.keymap.set("n", "<leader>" .. i, function()
		require("bufferline").go_to(i, true)
	end, { desc = "Go to buffer " .. i })
end

-- ==========================================
-- Buffer Closing
-- ==========================================

-- Close current buffer without quitting Neovim
vim.keymap.set("n", "<leader>bd", function()
	local current = vim.api.nvim_get_current_buf()

	vim.ui.select({
		"Save and close",
		"Discard changes and close",
		"Cancel",
	}, {
		prompt = "Close current buffer?",
	}, function(choice)
		if not choice or choice == "Cancel" then
			return
		end

		if not vim.api.nvim_buf_is_valid(current) then
			return
		end

		-- Save if requested
		if choice == "Save and close" and vim.bo[current].modified then
			local ok = pcall(vim.api.nvim_buf_call, current, function()
				vim.cmd("write")
			end)

			if not ok then
				vim.notify("Could not save buffer", vim.log.levels.ERROR)
				return
			end
		end

		-- Find another listed buffer
		local next_buf = nil

		for _, buf in ipairs(vim.api.nvim_list_bufs()) do
			if buf ~= current and vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted then
				next_buf = buf
				break
			end
		end

		-- Switch away from current buffer before deleting
		if next_buf then
			vim.api.nvim_set_current_buf(next_buf)
		else
			-- Create a new empty buffer if no others exist
			vim.cmd("enew")
		end

		-- Delete the original buffer
		vim.api.nvim_buf_delete(current, {
			force = choice == "Discard changes and close",
		})
	end)
end, { desc = "Close current buffer without quitting" })

-- Close other buffers, saving them first
vim.keymap.set("n", "<leader>bo", function()
	local current = vim.api.nvim_get_current_buf()

	-- Save all modified file buffers
	local ok = pcall(vim.cmd, "wall")

	if not ok then
		vim.notify("Could not save all buffers", vim.log.levels.ERROR)
		return
	end

	-- Close all listed buffers except current
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if buf ~= current and vim.bo[buf].buflisted then
			vim.api.nvim_buf_delete(buf, { force = false })
		end
	end
end, { desc = "Save and close other buffers" })

-- Save all buffers and quit Neovim
vim.keymap.set("n", "<leader>ba", function()
	vim.cmd("wall")
	vim.cmd("qa")
end, { desc = "Save all buffers and quit Neovim" })

-- ==========================================
-- Sonokai: Lualine theme config
-- ==========================================

-- Lualine: coordinated Sonokai palette, original sections preserved.
local status_bg = "#30333B"

local sonokai_lualine = {
	normal = {
		a = { fg = sonokai_ui.bg, bg = sonokai_ui.green, gui = "bold" },
		b = { fg = sonokai_ui.fg, bg = status_bg },
		c = { fg = sonokai_ui.fg, bg = status_bg },
	},

	insert = {
		a = { fg = sonokai_ui.bg, bg = sonokai_ui.blue, gui = "bold" },
	},

	visual = {
		a = { fg = sonokai_ui.bg, bg = sonokai_ui.purple, gui = "bold" },
	},

	replace = {
		a = { fg = sonokai_ui.bg, bg = sonokai_ui.red, gui = "bold" },
	},

	command = {
		a = { fg = sonokai_ui.bg, bg = sonokai_ui.yellow, gui = "bold" },
	},

	inactive = {
		a = { fg = sonokai_ui.muted, bg = status_bg },
		b = { fg = sonokai_ui.muted, bg = status_bg },
		c = { fg = sonokai_ui.muted, bg = status_bg },
	},
}

require("lualine").setup({
	options = {
		theme = sonokai_lualine,
		icons_enabled = false,
		component_separators = "",
		section_separators = "",
		globalstatus = true,
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch" },
		lualine_c = { "filename" },
		lualine_x = { "filetype" },
		lualine_y = {},
		lualine_z = { "location" },
	},
})

-- Keep split borders to a single thin line.
vim.opt.fillchars:append({
	vert = "│",
	horiz = "─",
	horizup = "┴",
	horizdown = "┬",
	vertleft = "┤",
	vertright = "├",
	verthoriz = "┼",
})

-- ==========================================
-- Sonokai: Soft Gray Syntax
-- ==========================================

local soft_gray = "#C5C7CE"

for _, group in ipairs({
	-- Traditional Vim syntax
	"Keyword",
	"Statement",
	"Conditional",
	"Repeat",
	"Identifier",

	-- Tree-sitter syntax
	"@keyword",
	"@keyword.function",
	"@keyword.return",
	"@keyword.conditional",
	"@keyword.repeat",
	"@variable",
	"@variable.member",
	"@property",
	"@function.call",
}) do
	local current = vim.api.nvim_get_hl(0, {
		name = group,
		link = false,
	})

	current.fg = soft_gray
	current.italic = false

	vim.api.nvim_set_hl(0, group, current)
end
