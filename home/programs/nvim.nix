{ config, pkgs, ... }:
{
  # Use nixvim for a declarative Neovim configuration
  programs.nixvim = {
    enable = true;

    # Build plugins from the system nixpkgs, so nvim and every plugin share
    # one luajit (mixing two nixpkgs revisions breaks the build).
    nixpkgs.useGlobalPackages = true;

    # Basic options
    opts = {
      number = true;
      relativenumber = true;
      tabstop = 2;
      shiftwidth = 2;
      expandtab = true;
      smartindent = true;
      wrap = false;
      ignorecase = true;
      smartcase = true;
      hlsearch = false;
      incsearch = true;
      termguicolors = true;
      scrolloff = 8;
      signcolumn = "yes";
      updatetime = 50;
      colorcolumn = "80";
      clipboard = "unnamedplus";
    };
    
    # Stylix's transparentBackground.main only clears `Normal`. The base16
    # colorscheme also paints `NormalNC` (non-current windows) with base00,
    # so the window you leave turned solid blue. Clear it too, so every
    # window shows the WezTerm background.
    highlightOverride.NormalNC = { bg = "none"; ctermbg = "none"; };

    # LazyVim-style key mappings
    globals.mapleader = " ";  # Space as leader key
    globals.maplocalleader = "\\";  # Backslash as local leader

    # clipboard
    # WSLg exposes a Wayland socket, so wl-copy reaches the Windows clipboard.
    clipboard = {
      providers.wl-copy.enable = true;
    };
    
    keymaps = [
      # Better up/down
      { mode = ["n" "x"]; key = "j"; action = "v:count == 0 ? 'gj' : 'j'"; options = { expr = true; silent = true; desc = "Down"; }; }
      { mode = ["n" "x"]; key = "k"; action = "v:count == 0 ? 'gk' : 'k'"; options = { expr = true; silent = true; desc = "Up"; }; }
      
      # <C-h/j/k/l> window moves come from tmux-navigator (works across tmux panes too)
      
      # Resize window using <ctrl> arrow keys
      { mode = "n"; key = "<C-Up>"; action = "<cmd>resize +2<cr>"; options.desc = "Increase window height"; }
      { mode = "n"; key = "<C-Down>"; action = "<cmd>resize -2<cr>"; options.desc = "Decrease window height"; }
      { mode = "n"; key = "<C-Left>"; action = "<cmd>vertical resize -2<cr>"; options.desc = "Decrease window width"; }
      { mode = "n"; key = "<C-Right>"; action = "<cmd>vertical resize +2<cr>"; options.desc = "Increase window width"; }
      
      # Move Lines
      { mode = "n"; key = "<A-j>"; action = "<cmd>m .+1<cr>=="; options.desc = "Move line down"; }
      { mode = "n"; key = "<A-k>"; action = "<cmd>m .-2<cr>=="; options.desc = "Move line up"; }
      { mode = "i"; key = "<A-j>"; action = "<esc><cmd>m .+1<cr>==gi"; options.desc = "Move line down"; }
      { mode = "i"; key = "<A-k>"; action = "<esc><cmd>m .-2<cr>==gi"; options.desc = "Move line up"; }
      { mode = "v"; key = "<A-j>"; action = ":m '>+1<cr>gv=gv"; options.desc = "Move line down"; }
      { mode = "v"; key = "<A-k>"; action = ":m '<-2<cr>gv=gv"; options.desc = "Move line up"; }
      
      # Buffer management
      { mode = "n"; key = "<S-h>"; action = "<cmd>bprevious<cr>"; options.desc = "Prev buffer"; }
      { mode = "n"; key = "<S-l>"; action = "<cmd>bnext<cr>"; options.desc = "Next buffer"; }
      { mode = "n"; key = "[b"; action = "<cmd>bprevious<cr>"; options.desc = "Prev buffer"; }
      { mode = "n"; key = "]b"; action = "<cmd>bnext<cr>"; options.desc = "Next buffer"; }
      { mode = "n"; key = "<leader>bb"; action = "<cmd>e #<cr>"; options.desc = "Switch to Other Buffer"; }
      { mode = "n"; key = "<leader>`"; action = "<cmd>e #<cr>"; options.desc = "Switch to Other Buffer"; }
      { mode = "n"; key = "<leader>bd"; action = "<cmd>bdelete<cr>"; options.desc = "Delete Buffer"; }
      { mode = "n"; key = "<leader>b["; action = "<cmd>bprevious<cr>"; options.desc = "Previous Buffer"; }
      { mode = "n"; key = "<leader>b]"; action = "<cmd>bnext<cr>"; options.desc = "Next Buffer"; }
      
      # Clear search with <esc>
      { mode = ["i" "n"]; key = "<esc>"; action = "<cmd>noh<cr><esc>"; options.desc = "Escape and clear hlsearch"; }
      
      # Save file
      { mode = ["i" "x" "n" "s"]; key = "<C-s>"; action = "<cmd>w<cr><esc>"; options.desc = "Save file"; }
      
      # Better indenting
      { mode = "v"; key = "<"; action = "<gv"; }
      { mode = "v"; key = ">"; action = ">gv"; }
      
      
      # New file
      { mode = "n"; key = "<leader>fn"; action = "<cmd>enew<cr>"; options.desc = "New File"; }
      
      # Location/quickfix lists
      { mode = "n"; key = "<leader>xl"; action = "<cmd>lopen<cr>"; options.desc = "Location List"; }
      { mode = "n"; key = "<leader>xq"; action = "<cmd>copen<cr>"; options.desc = "Quickfix List"; }
      
      # Quit
      { mode = "n"; key = "<leader>qq"; action = "<cmd>qa<cr>"; options.desc = "Quit all"; }
      
      # Windows
      { mode = "n"; key = "<leader>ww"; action = "<C-W>p"; options.desc = "Other window"; }
      { mode = "n"; key = "<leader>wd"; action = "<C-W>c"; options.desc = "Delete window"; }
      { mode = "n"; key = "<leader>w-"; action = "<C-W>s"; options.desc = "Split window below"; }
      { mode = "n"; key = "<leader>w|"; action = "<C-W>v"; options.desc = "Split window right"; }
      { mode = "n"; key = "<leader>-"; action = "<C-W>s"; options.desc = "Split window below"; }
      { mode = "n"; key = "<leader>|"; action = "<C-W>v"; options.desc = "Split window right"; }
      
      # Tabs
      { mode = "n"; key = "<leader><tab>l"; action = "<cmd>tablast<cr>"; options.desc = "Last Tab"; }
      { mode = "n"; key = "<leader><tab>f"; action = "<cmd>tabfirst<cr>"; options.desc = "First Tab"; }
      { mode = "n"; key = "<leader><tab><tab>"; action = "<cmd>tabnew<cr>"; options.desc = "New Tab"; }
      { mode = "n"; key = "<leader><tab>]"; action = "<cmd>tabnext<cr>"; options.desc = "Next Tab"; }
      { mode = "n"; key = "<leader><tab>d"; action = "<cmd>tabclose<cr>"; options.desc = "Close Tab"; }
      { mode = "n"; key = "<leader><tab>["; action = "<cmd>tabprevious<cr>"; options.desc = "Previous Tab"; }
      
      # Plugin-specific keymaps
      # File explorer
      { mode = "n"; key = "<leader>e"; action = "<cmd>Neotree toggle<cr>"; options.desc = "Explorer NeoTree (root dir)"; }
      { mode = "n"; key = "<leader>E"; action = "<cmd>Neotree toggle float<cr>"; options.desc = "Explorer NeoTree (float)"; }
      
      # Search/Find
      { mode = "n"; key = "<leader>ff"; action = "<cmd>FzfLua files<cr>"; options.desc = "Find Files (root dir)"; }
      { mode = "n"; key = "<leader>fF"; action = "<cmd>FzfLua files cwd=%:p:h<cr>"; options.desc = "Find Files (cwd)"; }
      { mode = "n"; key = "<leader>fg"; action = "<cmd>FzfLua live_grep<cr>"; options.desc = "Grep (root dir)"; }
      { mode = "n"; key = "<leader>fG"; action = "<cmd>FzfLua live_grep cwd=%:p:h<cr>"; options.desc = "Grep (cwd)"; }
      { mode = "n"; key = "<leader>/"; action = "<cmd>FzfLua live_grep<cr>"; options.desc = "Grep (root dir)"; }
      { mode = "n"; key = "<leader>fb"; action = "<cmd>FzfLua buffers<cr>"; options.desc = "Buffers"; }
      { mode = "n"; key = "<leader>fr"; action = "<cmd>FzfLua oldfiles<cr>"; options.desc = "Recent"; }
      { mode = "n"; key = "<leader>fc"; action = "<cmd>FzfLua commands<cr>"; options.desc = "Commands"; }
      { mode = "n"; key = "<leader>fh"; action = "<cmd>FzfLua help_tags<cr>"; options.desc = "Help Pages"; }
      { mode = "n"; key = "<leader>fk"; action = "<cmd>FzfLua keymaps<cr>"; options.desc = "Key Maps"; }
      { mode = "n"; key = "<leader>fR"; action = "<cmd>FzfLua resume<cr>"; options.desc = "Resume"; }
      
      # Git
      { mode = "n"; key = "<leader>gg"; action = "<cmd>LazyGit<cr>"; options.desc = "Git Status"; }
      { mode = "n"; key = "<leader>gb"; action = "<cmd>FzfLua git_branches<cr>"; options.desc = "Git Branches"; }
      { mode = "n"; key = "<leader>gc"; action = "<cmd>FzfLua git_commits<cr>"; options.desc = "Git Commits"; }
      
      # LSP
      { mode = "n"; key = "gd"; action = "<cmd>FzfLua lsp_definitions<cr>"; options.desc = "Goto Definition"; }
      { mode = "n"; key = "gr"; action = "<cmd>FzfLua lsp_references<cr>"; options.desc = "References"; }
      { mode = "n"; key = "gI"; action = "<cmd>FzfLua lsp_implementations<cr>"; options.desc = "Goto Implementation"; }
      { mode = "n"; key = "gy"; action = "<cmd>FzfLua lsp_typedefs<cr>"; options.desc = "Goto T[y]pe Definition"; }
      { mode = "n"; key = "gD"; action = "<cmd>lua vim.lsp.buf.declaration()<cr>"; options.desc = "Goto Declaration"; }
      { mode = "n"; key = "K"; action = "<cmd>lua vim.lsp.buf.hover()<cr>"; options.desc = "Hover"; }
      { mode = "n"; key = "gK"; action = "<cmd>lua vim.lsp.buf.signature_help()<cr>"; options.desc = "Signature Help"; }
      { mode = "i"; key = "<c-k>"; action = "<cmd>lua vim.lsp.buf.signature_help()<cr>"; options.desc = "Signature Help"; }
      { mode = ["n" "v"]; key = "<leader>ca"; action = "<cmd>lua vim.lsp.buf.code_action()<cr>"; options.desc = "Code Action"; }
      { mode = "n"; key = "<leader>cA"; action = "<cmd>FzfLua lsp_code_actions<cr>"; options.desc = "Source Action"; }
      { mode = "n"; key = "<leader>cr"; action = "<cmd>lua vim.lsp.buf.rename()<cr>"; options.desc = "Rename"; }
      
      # Diagnostics
      { mode = "n"; key = "<leader>xx"; action = "<cmd>Trouble diagnostics<cr>"; options.desc = "Document Diagnostics (Trouble)"; }
      { mode = "n"; key = "<leader>xX"; action = "<cmd>Trouble workspace_diagnostics<cr>"; options.desc = "Workspace Diagnostics (Trouble)"; }
      { mode = "n"; key = "<leader>xL"; action = "<cmd>Trouble loclist<cr>"; options.desc = "Location List (Trouble)"; }
      { mode = "n"; key = "<leader>xQ"; action = "<cmd>Trouble quickfix<cr>"; options.desc = "Quickfix List (Trouble)"; }
      { mode = "n"; key = "[d"; action = "<cmd>lua vim.diagnostic.goto_prev()<cr>"; options.desc = "Prev Diagnostic"; }
      { mode = "n"; key = "]d"; action = "<cmd>lua vim.diagnostic.goto_next()<cr>"; options.desc = "Next Diagnostic"; }
      { mode = "n"; key = "[e"; action = "<cmd>lua vim.diagnostic.goto_prev({severity = vim.diagnostic.severity.ERROR})<cr>"; options.desc = "Prev Error"; }
      { mode = "n"; key = "]e"; action = "<cmd>lua vim.diagnostic.goto_next({severity = vim.diagnostic.severity.ERROR})<cr>"; options.desc = "Next Error"; }
      { mode = "n"; key = "[w"; action = "<cmd>lua vim.diagnostic.goto_prev({severity = vim.diagnostic.severity.WARN})<cr>"; options.desc = "Prev Warning"; }
      { mode = "n"; key = "]w"; action = "<cmd>lua vim.diagnostic.goto_next({severity = vim.diagnostic.severity.WARN})<cr>"; options.desc = "Next Warning"; }
      
      # Flash (jump to word)
      { mode = ["n" "x" "o"]; key = "s"; action = "<cmd>lua require('flash').jump()<cr>"; options.desc = "Flash"; }
      { mode = ["n" "x" "o"]; key = "S"; action = "<cmd>lua require('flash').treesitter()<cr>"; options.desc = "Flash Treesitter"; }
      { mode = "o"; key = "r"; action = "<cmd>lua require('flash').remote()<cr>"; options.desc = "Remote Flash"; }
      { mode = ["x" "o"]; key = "R"; action = "<cmd>lua require('flash').treesitter_search()<cr>"; options.desc = "Treesitter Search"; }
      { mode = "c"; key = "<c-s>"; action = "<cmd>lua require('flash').toggle()<cr>"; options.desc = "Toggle Flash Search"; }
      
      # Todo Comments
      { mode = "n"; key = "]t"; action = "<cmd>lua require('todo-comments').jump_next()<cr>"; options.desc = "Next todo comment"; }
      { mode = "n"; key = "[t"; action = "<cmd>lua require('todo-comments').jump_prev()<cr>"; options.desc = "Previous todo comment"; }
      { mode = "n"; key = "<leader>xt"; action = "<cmd>TodoTrouble<cr>"; options.desc = "Todo (Trouble)"; }
      { mode = "n"; key = "<leader>xT"; action = "<cmd>TodoTrouble keywords=TODO,FIX,FIXME<cr>"; options.desc = "Todo/Fix/Fixme (Trouble)"; }
      { mode = "n"; key = "<leader>st"; action = "<cmd>TodoFzfLua<cr>"; options.desc = "Todo"; }
      { mode = "n"; key = "<leader>sT"; action = "<cmd>TodoFzfLua keywords=TODO,FIX,FIXME<cr>"; options.desc = "Todo/Fix/Fixme"; }
    ];
    
    # Colorschemes managed by Stylix
    
    # Plugins
    plugins = {
      # Core functionality
      # lazy.nvim removed: with an empty spec its setup() resets the
      # runtimepath and hides every plugin Nix installed.
      lazygit.enable = true;
      
      # UI enhancements
      lualine = {
        enable = true;
        settings.options.theme = "auto";  # Use Stylix theme
      };

      web-devicons.enable = true;
      
      bufferline.enable = true;
      which-key.enable = true;
      
      # File management
      neo-tree = {
        enable = true;
      };
      
      # Git integration
      gitsigns.enable = true;
      
      # Search and navigation
      fzf-lua.enable = true;
      flash.enable = true;
      noice.enable = true;
      trouble.enable = true;
      
      # LSP and completion
      lsp = {
        enable = true;
        servers = {
          lua_ls.enable = true;
          marksman.enable = true;
          pyright.enable = true;
          ts_ls.enable = true;
          yamlls.enable = true;
          nixd.enable = true;
          jdtls.enable = true;
          clangd.enable = true;
        };
      };

      rustaceanvim.enable = true;
      tmux-navigator.enable = true;
      
      # Completion
      cmp = {
        enable = true;
        settings = {
          completion = {
            completeopt = "menu,menuone,noinsert";
          };
          mapping = {
            "<C-b>" = "cmp.mapping.scroll_docs(-4)";
            "<C-f>" = "cmp.mapping.scroll_docs(4)";
            "<C-Space>" = "cmp.mapping.complete()";
            "<C-e>" = "cmp.mapping.abort()";
            "<CR>" = "cmp.mapping.confirm({ select = true })";
            "<Tab>" = "cmp.mapping(function(fallback) if cmp.visible() then cmp.select_next_item() else fallback() end end, {'i', 's'})";
            "<S-Tab>" = "cmp.mapping(function(fallback) if cmp.visible() then cmp.select_prev_item() else fallback() end end, {'i', 's'})";
          };
          sources = [
            { name = "nvim_lsp"; priority = 1000; }
            { name = "nvim_lsp_signature_help"; priority = 1000; }
            { name = "luasnip"; priority = 750; }
            { name = "buffer"; priority = 500; }
            { name = "path"; priority = 250; }
          ];
          window = {
            completion = {
              winhighlight = "Normal:Pmenu,FloatBorder:Pmenu,Search:None";
              col_offset = -3;
              side_padding = 0;
            };
          };
          formatting = {
            fields = [ "kind" "abbr" "menu" ];
          };
        };
      };
      
      # Rust-specific plugins
      crates = {
        enable = true;
        settings = {
          completion.crates.enabled = true;
          lsp.enabled = true;
          lsp.actions = true;
          lsp.completion = true;
          lsp.hover = true;
        };
      };
      
      # Treesitter (nixvim handles compatibility automatically)
      treesitter = {
        enable = true;
        settings = {
          highlight.enable = true;
          indent.enable = true;
          ensure_installed = [
            "lua"
            "vim" 
            "vimdoc"
            "markdown"
            "markdown_inline"
            "python"
            "rust"
            "typescript"
            "javascript"
            "yaml"
            "toml"
            "nix"
            "java"
            "cpp"
          ];
        };
      };
      
      # Additional plugins
      todo-comments.enable = true;
      persistence.enable = true;
      lspkind.enable = true;
    };
    
    # Plugins nixvim has no module for. Plugins enabled under `plugins.*`
    # bring their own packages, so they are not repeated here.
    extraPlugins = with pkgs.vimPlugins; [
      rainbow_parentheses-vim
      markdown-preview-nvim
      lsp-colors-nvim
    ];
    
    # Extra configuration for custom plugins
    extraConfigLua = ''
      -- Rainbow parentheses configuration
      vim.g["rainbow#max_level"] = 16
      vim.g["rainbow#pairs"] = { { "(", ")" }, { "[", "]" } }
      
      -- Disable Mason since we use Nix for LSP servers
      vim.g.lazyvim_picker = "fzf"

      -- neet.nvim: NeetCode harness panel + keys (<leader>n). Loaded straight
      -- from the practice repo, so `git pull` there updates it, no rebuild.
      local neet_dir = vim.fn.expand("~/neetcode-250/nvim")
      if vim.fn.isdirectory(neet_dir) == 1 then
        vim.opt.rtp:append(neet_dir)
        vim.cmd("runtime plugin/neet.lua")
        require("neet").setup({ root = "~/neetcode-250" })
      end
    '';
  };
  
  # Install additional LSP servers and tools via Nix
  home.packages = with pkgs; [
    # Language servers
    lua-language-server
    marksman
    rust-analyzer
    pyright
    typescript-language-server
    yaml-language-server
    
    # Development tools
    ripgrep
    fd
    tree-sitter
    
    # Build tools for Treesitter and plugins
    gcc
    gnumake
    nodejs
    git
  ];
}
