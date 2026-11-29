{config, inputs, ...}:
let
    user = "niko";
in
{

    # NixOS entrypoint
    # xdg.desktopFile."nvim.desktop".text = ''
    #     [Desktop Entry]
    #     Name=Neovim
    #     Comment=Edit text files in Neovim terminal editor
    #     Exec=alacritty -e nvim %f
    #     Terminal=false
    #     Type=Application
    #     MimeType=text/plain;
    #     Categories=Utility;TextEditor;
    #     StartupNotify=true
    # '';

    # Home-manager entrypoint
    home-manager.users.${user} = { config, pkgs, ... }:
        let
            c = config.colorScheme.palette;
        in {
            # imports = [
            #     inputs.nvf.homeManagerModules.nvf
            # ];

            programs.nvf = {
                enable = true;
                enableManpages = true;
                defaultEditor = true;

                settings.vim = {
                    ui.noice = {
                        enable = true;
                        setupOpts = {
                        };
                    };
                    notify.nvim-notify = {
                        enable = true;
                    };
                    lineNumberMode = "relNumber";
                    options = {
                        cursorline = true;
                        colorcolumn = "80";
                        tabstop = 4;
                        shiftwidth = 4;
                        softtabstop = 4;
                    };
                    globals = {
                        mapleader = " ";
                        maplocalleader = ",";
                    };

                    extraPlugins = {
                        vim-tmux-navigator = {
                            package = pkgs.vimPlugins.vim-tmux-navigator;

                            # plugin-local setup
                            setup = ''
                                vim.g.tmux_navigator_no_mappings = 1
                            '';
                        };
                        #vim-tpipeline = {
                        #    package = pkgs.vimPlugins.vim-tpipeline;

                        #        setup = ''
                        #        vim.g.tpipeline_autoembed = 0
                        #        '';
                        #        #vim.g.tpipeline_clearstl = 1
                        #};
                    };

                    luaConfigRC = {
                        tmuxNavigatorKeymaps = ''
                            local map = vim.keymap.set

                            map('n', '<C-h>', '<cmd>TmuxNavigateLeft<CR>')
                            map('n', '<C-j>', '<cmd>TmuxNavigateDown<CR>')
                            map('n', '<C-k>', '<cmd>TmuxNavigateUp<CR>')
                            map('n', '<C-l>', '<cmd>TmuxNavigateRight<CR>')
                        '';
                    };

                    statusline.lualine.enable = true;
                    treesitter.enable = true;
                    lsp.enable = true;
                    languages = {
                        enableTreesitter = true;
                        clang.enable = true;
                        cmake.enable = true;
                        nix.enable = true;
                        css.enable = true;
                        html.enable = true;
                    };
                    theme = {
                        enable = true;
                        name = "base16";
                        transparent = true;

                        base16-colors = {
                            base00 = c.base00;
                            #base00 = "#282828";
                            base01 = "#${c.base01}";
                            base02 = "#${c.base02}";
                            base03 = "#${c.base03}";
                            base04 = "#${c.base04}";
                            base05 = "#${c.base05}";
                            base06 = "#${c.base06}";
                            base07 = "#${c.base07}";
                            base08 = "#${c.base08}";
                            base09 = "#${c.base09}";
                            base0A = "#${c.base0A}";
                            base0B = "#${c.base0B}";
                            base0C = "#${c.base0C}";
                            base0D = "#${c.base0D}";
                            base0E = "#${c.base0E}";
                            base0F = "#${c.base0F}";
                        };
                    };
                    tabline.nvimBufferline = {
                        enable = false;
                    };
                    keymaps = [
                        {
                            mode = "n";
                            key = "<Tab>";
                            action = ">>";
                            desc = "Indent right";
                        }
                        {
                            mode = "n";
                            key = "<S-Tab>";
                            action = "<<";
                            desc = "Indent left";
                        }
                        {
                            mode = "v";
                            key = "<Tab>";
                            action = ">gv";
                            desc = "Indent right";
                        }
                        {
                            mode = "v";
                            key = "<S-Tab>";
                            action = "<gv";
                            desc = "Indent left";
                        }
                        {
                            mode = "n";
                            key = "<C-h>";
                            action = "<C-w>h";
                        }
                        {
                            mode = "n";
                            key = "<C-l>";
                            action = "<C-w>l";
                        }
                        {
                            mode = "n";
                            key = "<C-j>";
                            action = "<C-w>j";
                        }
                        {
                            mode = "n";
                            key = "<C-k>";
                            action = "<C-w>k";
                        }
                        {
                            mode = "v";
                            key = "<leader>/";
                            action = "gc";
                        }
                        {
                            mode = "n";
                            key = "gd";
                            lua = true;
                            action = ''
                            function()
                            vim.lsp.buf.definition()
                            end
                            '';
                            desc = "Go to definition";
                        }
                        {
                            mode = "n";
                            key = "<leader>]";
                            lua = true;
                            action = ''
                                function()
                                vim.cmd("normal! \\<C-i>")
                                end
                            '';
                            desc = "Jump forward";
                        }
                        {
                            mode = "n";
                            key = "<leader>[";
                            action = "<C-o>";
                            desc = "Jump back";
                        }
                        {
                            mode = "n";
                            key = "<leader>n";
                            action = "<cmd>tabnext<CR>";
                            desc = "Go to next tab";
                        }
                        {
                            mode = "n";
                            key = "<leader>p";
                            action = "<cmd>tabprevious<CR>";
                            desc = "Go to previous tab";
                        }
                        {
                            mode = "n";
                            key = "<leader>m";
                            action = "<cmd>tab split<CR>";
                            desc = "Open the current window in a new tab (maximize)";
                        }
                        {
                            mode = "n";
                            key = "<leader>M";
                            action = "<cmd>tab close<CR>";
                            desc = "Close current tab";
                        }
                    ];
                };
            };
        };
}
