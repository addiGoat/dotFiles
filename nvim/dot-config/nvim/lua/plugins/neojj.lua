return {
    "NicholasZolton/neojj",
    version = "^1.0.0", -- recommended: track 1.x releases (see Versioning below)
    lazy = true,
    dependencies = {
        "nvim-lua/plenary.nvim",
        "sindrets/diffview.nvim",
        "nvim-telescope/telescope.nvim",
    },
    cmd = "Neojj",
    keys = {
        { "<leader>jj", "<cmd>Neojj<cr>", desc = "Show Neojj UI" }
    }
}
