return {
    {
        "nvim-neotest/neotest",
        dependencies = {
            "nvim-neotest/nvim-nio",
            "nvim-lua/plenary.nvim",
            "rouge8/neotest-rust",
            "marilari88/neotest-vitest",
            "antoinemadec/FixCursorHold.nvim",
            {
                "nvim-treesitter/nvim-treesitter", -- Optional, but recommended
                branch = "main",                   -- NOTE; not the master branch!
                build = function()
                    vim.cmd(":TSUpdate go")
                end,
            },
            {
                "fredrikaverpil/neotest-golang",
                version = "*",                                                              -- Optional, but recommended; track releases
            },
        },
        config = function()
            local config = {
                runner = "gotestsum", -- Optional, but recommended
            }
            local rust = require("neotest-rust")
            local rust_results = rust.results
            rust.results = function(spec, result, tree)
                -- The adapter uses position_id when nextest produces no JUnit report.
                -- File and directory runs can leave it nil (for example, on a build failure).
                spec.context.position_id = spec.context.position_id or tree:data().id
                return rust_results(spec, result, tree)
            end
            require("neotest").setup({
                adapters = {
                    rust,
                    require("neotest-vitest"),
                    require("neotest-golang")(config)
                }
            })
        end,
    },
}
