local excluded_filetypes = {
    "tagbar",
    "gundo",
    "minibufexpl",
    "nerdtree",
    "TelescopePrompt",
}

return {
    {
        "nkakouros-original/numbers.nvim",
        opts = {
            excluded_filetypes = excluded_filetypes,
        },
    },
    {
        "luukvbaal/statuscol.nvim",
        config = function()
            local builtin = require("statuscol.builtin")
            require("statuscol").setup({
                relculright = true,
                ft_ignore = excluded_filetypes,
                segments = {
                    -- Fixed-width git bar at the far left
                    {
                        sign = { namespace = { "gitsigns" }, maxwidth = 1, colwidth = 1, auto = false, wrap = true },
                        click = "v:lua.ScSa",
                    },
                    {
                        text = { builtin.lnumfunc, " " },
                        click = "v:lua.ScSa",
                    },
                },
                clickhandlers = {
                    ["diagnostics/signs"] = builtin.diagnostic_click,
                    GitSignsAdd = builtin.gitsigns_click,
                    GitSignsChange = builtin.gitsigns_click,
                    GitSignsDelete = builtin.gitsigns_click,
                    GitSignsTopdelete = builtin.gitsigns_click,
                    GitSignsChangedelete = builtin.gitsigns_click,
                    GitSignsUntracked = builtin.gitsigns_click,
                }
            })
        end
    }
}
