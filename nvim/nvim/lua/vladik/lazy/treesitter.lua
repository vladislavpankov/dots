return {
    {
        "nvim-treesitter/nvim-treesitter",

        build = ":TSUpdate",

        event = { "BufReadPre", "BufNewFile" },

        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = {
                    "bash",
                    "c",
                    "go",
                    "javascript",
                    "jsdoc",
                    "json",
                    "lua",
                    "markdown",
                    "markdown_inline",
                    "python",
                    "rust",
                    "toml",
                    "typescript",
                    "vim",
                    "vimdoc",
                    "yaml",
                },

                sync_install = false,

                -- На Arch лучше false для стабильности
                auto_install = false,

                highlight = {
                    enable = true,

                    disable = function(lang, buf)
                        if lang == "html" then
                            return true
                        end

                        local max_filesize = 100 * 1024 -- 100 KB

                        local ok, stats = pcall(
                            vim.uv.fs_stat,
                            vim.api.nvim_buf_get_name(buf)
                        )

                        if ok and stats and stats.size > max_filesize then
                            vim.notify(
                                "Treesitter disabled for large file",
                                vim.log.levels.WARN,
                                { title = "Treesitter" }
                            )

                            return true
                        end
                    end,

                    additional_vim_regex_highlighting = false,
                },

                indent = {
                    enable = true,
                },
            })

            -- templ support (safe)
            local ok, parser_config = pcall(
                require,
                "nvim-treesitter.parsers"
            )

            if ok then
                local configs = parser_config.get_parser_configs()

                configs.templ = {
                    install_info = {
                        url = "https://github.com/vrischmann/tree-sitter-templ.git",
                        files = { "src/parser.c", "src/scanner.c" },
                        branch = "master",
                    },
                }

                vim.treesitter.language.register("templ", "templ")
            end
        end,
    },
}
