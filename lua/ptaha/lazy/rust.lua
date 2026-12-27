return {
    "mrcjkb/rustaceanvim",
    version = "^9",
    lazy = false, -- плагин сам включается только в Rust-файлах

    init = function()
        vim.g.rustaceanvim = {
            server = {
                on_attach = function(_, buf)
                    local function rust(lhs, cmd, desc)
                        vim.keymap.set("n", lhs, function()
                            vim.cmd.RustLsp(cmd)
                        end, { buffer = buf, desc = "Rust: " .. desc })
                    end

                    rust("<leader>rr", "runnables", "запустить")
                    rust("<leader>rt", "testables", "тесты")
                    rust("<leader>rm", "expandMacro", "раскрыть макрос")
                    rust("<leader>re", "explainError", "объяснить ошибку")
                    rust("<leader>rd", "renderDiagnostic", "ошибка как в cargo")
                    rust("<leader>rc", "openCargo", "открыть Cargo.toml")
                end,
            },
        }
    end,
}
