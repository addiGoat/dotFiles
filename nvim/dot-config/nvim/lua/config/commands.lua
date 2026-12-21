local function compile()
    local default = {}

    local command_file = vim.fs.root(0, 'compile_command_nvim')

    if command_file ~= nil then
       default = vim.fn.readfile(command_file .. '/compile_command_nvim')
    end

    if vim.tbl_isempty(default) then
        default[1] = vim.b.compile_command or vim.bo.makeprg
    end

    local command = vim.fn.input({
        prompt = "Compile command: ",
        default = default[1],
        completion = "shellcmd",
    })

    if command == "" then
        return
    end

    vim.b.compile_command = command
    vim.bo.makeprg = command

    vim.cmd("make!")
end

vim.api.nvim_create_user_command("Compile", compile, {})

vim.keymap.set('n', '<leader>cc', '<cmd>Compile<CR>', { desc = 'Run my compile command workflow' } )
