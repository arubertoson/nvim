-- Neovim starts the server in root_dir so mise selects the workspace toolchain.
vim.lsp.config("ols", {
    cmd = { "mise", "exec", "--", "ols" },
    filetypes = { "odin" },
    root_markers = { "ols.json", { ".mise.toml", "mise.toml" }, ".git" },
    workspace_required = true,
    init_options = {
        enable_diagnostics = true,
        enable_checker_on_change = false,
        enable_checker_only_saved = true,
    },
})

vim.lsp.enable("ols")
