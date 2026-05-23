-- Lazy
return {
    { "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000 },
    {
        "vague2k/vague.nvim",
        config = function()
            -- NOTE: you do not need to call setup if you don't want to.
            require("vague").setup({
                -- optional configuration here
            })
        end
    },

    {
        "rose-pine/neovim",
        name = "rose-pine",
        config = function()
            require('rose-pine').setup({
                disable_background = false,
                styles = {
                    italic = false,
                },
            })

        end
    },
    {
        "Mofiqul/dracula.nvim",
        config = function()
            require("dracula").setup({
                term_colors = true,
            })
        end
    },
    {
        "rebelot/kanagawa.nvim",
        lazy = false,
        priority = 1000,
        opts = {},
    },
    {
        "neanias/everforest-nvim",
        version = false,
        lazy = false,
        priority = 1000, -- make sure to load this before all the other start plugins
        -- Optional; default configuration will be used if setup isn't called.
        config = function()
            require("everforest").setup({
                -- Your config here
            })
        end,
    },
    { "ellisonleao/gruvbox.nvim",
        priority = 1000,
        config = true,
        opts = ...},
    {
        "loctvl842/monokai-pro.nvim",

        config = function()
            require("monokai-pro").setup()
        end
    }
}
