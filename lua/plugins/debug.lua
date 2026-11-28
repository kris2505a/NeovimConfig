
return {
    {
        "mfussenegger/nvim-dap",

        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
        },

        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            dap.adapters.codelldb = {
                type = "server",
                port = "${port}",
                executable = {
                    command = vim.fn.stdpath("data")
                        .. "/mason/packages/codelldb/extension/adapter/codelldb.exe",
                    args = { "--port", "${port}" },
                    detached = false,
                },
            }

            -- C++ debugging
            dap.configurations.cpp = {
                {
                    name = "Launch Vanmam",
                    type = "codelldb",
                    request = "launch",

                    program = function()
                        return vim.fn.input(
                            "Executable: ",
                            vim.fn.getcwd() .. "/",
                            "file"
                        )
                    end,

                    cwd = "${workspaceFolder}",
                    stopOnEntry = false,
                    args = {},
                },
            }

            dap.configurations.c = dap.configurations.cpp

            -- Debug UI
            dapui.setup()

            dap.listeners.after.event_initialized["dapui"] = function()
                dapui.open()
            end

            dap.listeners.before.event_terminated["dapui"] = function()
                dapui.close()
            end

            dap.listeners.before.event_exited["dapui"] = function()
                dapui.close()
            end

            -- Keymaps
            local map = vim.keymap.set

            map("n", "<F5>", dap.continue)
            map("n", "<F10>", dap.step_over)
            map("n", "<F11>", dap.step_into)
            map("n", "<F12>", dap.step_out)

            map("n", "<leader>db", dap.toggle_breakpoint)
            map("n", "<leader>du", dapui.toggle)
            map("n", "<leader>dr", dap.repl.open)
        end,
    },
}

