local BAR = "▍"

return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        signs = {
            add = { text = BAR },
            change = { text = BAR },
            delete = { text = "▁" },
            topdelete = { text = "▔" },
            changedelete = { text = BAR },
            untracked = { text = BAR },
        },
    },
}
