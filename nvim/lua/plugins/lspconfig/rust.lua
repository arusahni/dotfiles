local M = {}

function M.setup()
    vim.g.rustaceanvim = {
        server = {
            on_attach = function(client, bufnr)
                if client:supports_method("textDocument/inlayHint") then
                    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
                end
                -- Disable LSP syntax highlighting
                client.server_capabilities.semanticTokensProvider = nil
            end,
            default_settings = {
                ["rust-analyzer"] = {
                    -- checkOnSave = {
                    --     command = "clippy",
                    -- },
                    cargo = {
                        features = "all",
                    },
                    inlayHints = {
                        bindingModeHints = { enable = false }, -- ref/ref mut binding modes
                        chainingHints = { enable = true }, -- types in method chains
                        closingBraceHints = { enable = true, minLines = 25 }, -- labels after closing braces
                        closureCaptureHints = { enable = false },
                        closureReturnTypeHints = { enable = "never" },
                        closureStyle = "impl_fn", -- notation for closure types
                        discriminantHints = { enable = "never" }, -- enum variant values
                        expressionAdjustmentHints = { -- implicit derefs and borrows
                            disableReborrows = true,
                            enable = "never",
                            hideOutsideUnsafe = false,
                            mode = "prefix",
                        },
                        genericParameterHints = {
                            const = { enable = true },
                            lifetime = { enable = false },
                            type = { enable = false },
                        },
                        implicitDrops = { enable = false },
                        implicitSizedBoundHints = { enable = false },
                        impliedDynTraitHints = { enable = true },
                        lifetimeElisionHints = { enable = "never", useParameterNames = false },
                        maxLength = 25,
                        parameterHints = {
                            enable = true, -- parameter names at call sites
                            missingArguments = { enable = false },
                        },
                        rangeExclusiveHints = { enable = false },
                        reborrowHints = { enable = "never" }, -- deprecated; use expressionAdjustmentHints
                        renderColons = true,
                        typeHints = {
                            enable = true, -- inferred variable types
                            hideClosureInitialization = false,
                            hideClosureParameter = false,
                            hideInferredTypes = false,
                            hideNamedConstructor = false,
                            location = "inline",
                        },
                    },
                    rust = {
                        analyzerTargetDir = "target-ra"
                    }
                },
            },
        },
        tools = {
            enable_clippy = false,
        },
    }
end

return M
