{ pkgs, lib, self, ... }:

{
  programs.nixvim = {
    enable = true;

    colorschemes.catppuccin = {
      enable = true;
      settings = {
        transparent_background = true;
      };
    };

    opts = {
      number = true;
      relativenumber = true;
      tabstop = 2;       # Number of spaces a <Tab> in the file counts for
      shiftwidth = 2;    # Size of an indentation
      expandtab = true;  # Use spaces instead of tabs
      softtabstop = 2;
    };

    plugins = {
      lualine.enable = true;
      conform-nvim.enable = true;
      web-devicons.enable = true;
      telescope.enable = true;
      treesitter.enable = true;
      luasnip.enable = true;
      colorizer.enable = true;
      bufferline.enable = true;
      nvim-tree.enable = true;
      noice.enable = true;
      rainbow-delimiters.enable = true;

      indent-blankline = {
        enable = true;
        indent = {
          char = "|";
      	};
      };

      snacks = {
        enable = true;
        settings = {
      	  indent = {
            enable = true;
      	    char = "|";
      	    only_scope = true;
      	    hl = "SnacksIndent";
      	  };
      	};
      };
    };

    plugins.lsp = {
      enable = true;
      tsserver.enable = true;
      lua-ls.enable = true;
      lsp.server.cssls = true;
    };

    plugins.lsp.servers.lua_ls = {
      enable = true;
      settings = {
        Lua = {
          diagnostics = {
            globals = [ "vim" ];
          };
        workspace = {
          library = [
            (builtins.getEnv "VIMRUNTIME")
          ];
          checkThirdParty = false;
        };
        telemetry.enable = false;
        };
      };
    };


    nvim-cmp = {
      enable = true;
      autoEnableSources = true;
      sources = [
        {name = "nvim_lsp";}
        {name = "path";}
        {name = "buffer";}
        {name = "luasnip";}
      ];
    };

    ### custom keymap
    keymaps = [
      {
        # "n" in normal to toggle NvimTree
        mode = "n";
        key = "`";
	      action = "<cmd>NvimTreeToggle<CR>"; # toggle nvim-tree plugin
      }
    ];
  };
}
