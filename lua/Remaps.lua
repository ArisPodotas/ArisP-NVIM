-- Important I just found out that %s works because % is the current file, '<,'>s is the equivalent for only the highlight Note no %s just s.
-- For those curious, s just does substitute on the line, %s is the whole file since % is current file and '< is the start of the highlight, >' end of hl so....
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

vim.keymap.set('n', '<Esc>', ':nohlsearch<CR>')
-- vim.keymap.set("n", "<leader><CR>", "i<CR><C-c>", { desc = 'Adds a newline at behind the cursor' })
vim.keymap.set("n", "<BS>", "hx", { desc = 'Works like backspace' })

-- Keymaps that will most likely remain uncahnged forever
-- One was ironically edited and the other removed
vim.keymap.set("n", "-", vim.cmd.Ex, { desc = 'Return to explorer' })
-- vim.keymap.set("n", "<leader>H", ':cd ~<CR>', { desc = 'Returns to home directory' })

-- Sec Terminal
-- Terminal exit
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = 'Makes escape return to normal mode in the terminal' })
-- vim.keymap.set({"n", "v"}, ":", ":<C-f>i", { desc = 'Always opens the terminal in vim mode' })
vim.keymap.set("c", "<C-j>", "<Down>", {desc = "Prev command"})
vim.keymap.set("c", "<C-k>", "<Up>", {desc = "Next command"})
vim.keymap.set("c", "<C-h>", "<Left>", {desc = "Move left in command"})
vim.keymap.set("c", "<C-l>", "<Right>", {desc = "Move right in command"})
vim.keymap.set("n", "<leader>tt", function()
    vim.cmd('$tabnew')
    vim.cmd.terminal()
end, { desc = 'Opens the terminal in a new tab' })

-- Sec Tabs
vim.keymap.set("n", "<A-t>", '<Cmd>tab split<CR>', { desc = 'Opens current view in another tab' })
vim.keymap.set("n", "<C-Tab>", 'gt', { desc = 'Cycle tabs' })
vim.keymap.set("n", "<C-S-Tab>", 'gT', { desc = 'Cycle tabs backwards' })

-- Sec Thanks prime
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = 'Move highlighted lines down' })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = 'Move highlighted lines up' })
-- vim.keymap.set("n", "<leader>rr", ":<C-f>i%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<left><left><left>", { desc = 'find and [R]eplace {x} under cursor' })
-- vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = 'Center screen after half page jump' })
-- vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = 'Center screen after half page jump' })
-- vim.keymap.set("n", "{", "{zz", { desc = 'Center screen after code block jump' })
-- vim.keymap.set("n", "}", "}zz", { desc = 'Center screen after code block jump' })
-- vim.keymap.set("n", "n", "nzz", { desc = 'Center screen after next jump' })
-- vim.keymap.set("n", "N", "Nzz", { desc = 'Center screen after Next jump' })

-- Sec Change directory
vim.keymap.set("n", "<leader>o", function()
    local filepath = vim.fn.expand("%:p:h")
    local ok, err = pcall(function()
        vim.cmd.cd(filepath)
    end)
    if not ok then
        print("Could not change directory: " .. tostring(err))
    else
        vim.cmd.pwd()
    end
end, { desc = "Changes directory to current view" })

vim.keymap.set('n', 'zz', 'z=1', {desc = 'Fix spelling', buffer = true})

-- highlight search stuff
require('hlslens').setup()

local kopts = { noremap = true, silent = true }

vim.keymap.set("n", "n", [[<Cmd>execute('normal! ' . v:count1 . 'n')<CR><Cmd>lua require('hlslens').start()<CR>]], kopts)
vim.keymap.set("n", "N", [[<Cmd>execute('normal! ' . v:count1 . 'N')<CR><Cmd>lua require('hlslens').start()<CR>]], kopts)
vim.keymap.set("n", "*", [[* <Cmd>lua require('hlslens').start()<CR>]], kopts)
vim.keymap.set("n", "#", [[# <Cmd>lua require('hlslens').start()<CR>]], kopts)
vim.keymap.set("n", "g*", [[g* <Cmd>lua require('hlslens').start()<CR>]], kopts)
vim.keymap.set("n", "g#", [[g# <Cmd>lua require('hlslens').start()<CR>]], kopts)

-- Sec Makes me do less strokes
vim.keymap.set("n", "zj", vim.cmd.w, { desc = '[S]ave' })
vim.keymap.set("n", "zk", vim.cmd.q, { desc = '[Q]uits' })

-- Sec source file
-- vim.keymap.set('n', '<C-s>', ':source %<CR>', { desc = '[S]ource file' })

-- Sec Tree sitter parser
vim.keymap.set("n", "<leader>`", vim.cmd.InspectTree, { desc = "Tree sitter parser pane" })

local select = require('nvim-treesitter-textobjects.select').select_textobject

-- Functions
vim.keymap.set({ 'x', 'o' }, 'if', function()
    select('@function.inner')
end, { desc = 'Inside Function' })

vim.keymap.set({ 'x', 'o' }, 'af', function()
    select('@function.outer')
end, { desc = 'Around Function' })

-- Classes
vim.keymap.set({ 'x', 'o' }, 'ic', function()
    select('@class.inner')
end, { desc = 'Inside Class' })

vim.keymap.set({ 'x', 'o' }, 'ac', function()
    select('@class.outer')
end, { desc = 'Around Class' })

-- Arguments / parameters
vim.keymap.set({ 'x', 'o' }, 'iv', function()
    select('@parameter.inner')
end, { desc = 'Inside Argument' })

vim.keymap.set({ 'x', 'o' }, 'av', function()
    select('@parameter.outer')
end, { desc = 'Around Argument' })

-- Loops
vim.keymap.set({ 'x', 'o' }, 'il', function()
    select('@loop.inner')
end, { desc = 'Inside Loop' })

vim.keymap.set({ 'x', 'o' }, 'al', function()
    select('@loop.outer')
end, { desc = 'Around Loop' })

-- Blocks
vim.keymap.set({ 'x', 'o' }, 'ib', function()
    select('@block.inner')
end, { desc = 'Inside Block' })

vim.keymap.set({ 'x', 'o' }, 'ab', function()
    select('@block.outer')
end, { desc = 'Around Block' })

 -- If statements
vim.keymap.set({ 'x', 'o' }, 'ii', function()
    select('@conditional.inner')
end, { desc = 'Inside If Statement' })

vim.keymap.set({ 'x', 'o' }, 'ai', function()
    select('@conditional.outer')
end, { desc = 'Around If Statement' })

local move = require('nvim-treesitter-textobjects.move').goto_next_start
local move_end = require('nvim-treesitter-textobjects.move').goto_next_end
local move_prev = require('nvim-treesitter-textobjects.move').goto_previous_start
local move_prev_end = require('nvim-treesitter-textobjects.move').goto_previous_end

-- Functions
vim.keymap.set({ 'n', 'x', 'o' }, 'gjf', function()
    move('@function.outer')
end, { desc = 'Next Function Start' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gJf', function()
    move_end('@function.outer')
end, { desc = 'Next Function End' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gkf', function()
    move_prev('@function.outer')
end, { desc = 'Previous Function Start' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gKf', function()
    move_prev_end('@function.outer')
end, { desc = 'Previous Function End' })

-- Classes
vim.keymap.set({ 'n', 'x', 'o' }, 'gjc', function()
    move('@class.outer')
end, { desc = 'Next Class Start' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gJc', function()
    move_end('@class.outer')
end, { desc = 'Next Class End' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gkc', function()
    move_prev('@class.outer')
end, { desc = 'Previous Class Start' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gKc', function()
    move_prev_end('@class.outer')
end, { desc = 'Previous Class End' })

-- Conditionals / If statements
vim.keymap.set({ 'n', 'x', 'o' }, 'gji', function()
    move('@conditional.outer')
end, { desc = 'Next Conditional Start' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gJi', function()
    move_end('@conditional.outer')
end, { desc = 'Next Conditional End' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gki', function()
    move_prev('@conditional.outer')
end, { desc = 'Previous Conditional Start' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gKi', function()
    move_prev_end('@conditional.outer')
end, { desc = 'Previous Conditional End' })

-- Loops
vim.keymap.set({ 'n', 'x', 'o' }, 'gjl', function()
    move('@loop.outer')
end, { desc = 'Next Loop Start' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gJl', function()
    move_end('@loop.outer')
end, { desc = 'Next Loop End' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gkl', function()
    move_prev('@loop.outer')
end, { desc = 'Previous Loop Start' })

vim.keymap.set({ 'n', 'x', 'o' }, 'gKl', function()
    move_prev_end('@loop.outer')
end, { desc = 'Previous Loop End' })

-- Sec buffers

-- Simple MRU buffer history
local history = {}
local pos = 0

local function push_history(buf)
    if history[pos] == buf then return end
    -- remove if exists
    for i, b in ipairs(history) do
        if b == buf then table.remove(history, i) break end
    end
    table.insert(history, buf)
    pos = #history
end

-- track when user enters a buffer
vim.api.nvim_create_autocmd("BufEnter", {
    callback = function(ev)
        local buf = ev.buf
        if vim.bo[buf].buflisted then
            push_history(buf)
        end
    end,
})

-- go backward in history
local function history_back()
    if pos > 1 then
        pos = pos - 1
        vim.api.nvim_set_current_buf(history[pos])
    end
end

-- go forward in history
local function history_forward()
    if pos < #history then
        pos = pos + 1
        vim.api.nvim_set_current_buf(history[pos])
    else
        error('')
    end
end

vim.keymap.set("n", "<M-p>", function()
    local ok, err = pcall(history_back)
    if not ok then
        print("Already at the start of history.")
    end
end, {desc = 'Cycle history back'})

vim.keymap.set("n", "<M-n>", function()
    local ok, err = pcall(history_forward)
    if not ok then
        print("Already at the end in history.")
    end
end, {desc = 'Cycle history forward'})

vim.keymap.set("n", "<A-o>", function()
    local ok, err = pcall(
        function()
            local holder = "Buffer history: \n"
            for i, buf in ipairs(history) do
                local other, err2 = pcall(vim.api.nvim_buf_get_name, buf)
                if not other then
                    holder = holder ..'    ' .. i .. ' Problem in this buffer\n'
                else
                    local name = err2
                    holder  = holder .. '    ' .. i .. ": " .. name .. '\n'
                end
            end
            print(holder)
        end
    )
    if not ok then
        print("Too few files to list history")
    end
end, {desc = 'Print History'})

vim.keymap.set("n", "<C-w>c", ":wincmd H<CR>", { desc = 'Will make the [W]indow from horizontal to vertical' })
vim.keymap.set("n", "<C-w>e", ":wincmd K<CR>", { desc = 'Will make the [W]indow from vertical to horizontal' })

-- Vertical section
vim.keymap.set("n", "<leader>ii", function()
    vim.cmd.vs()
end, { desc = 'Opens vert[I]cal split' })

vim.keymap.set("n", "<leader>it", function()
    vim.cmd.vs()
    vim.cmd.terminal()
end, { desc = 'Opens [T]erminal in a [V]ertical split' })

-- Under section
vim.keymap.set("n", "<leader>uu", function()
    vim.cmd.sp()
end, { desc = 'Opens [S]plit' })

vim.keymap.set("n", "<leader>ut", function()
    vim.cmd.sp()
    vim.cmd.terminal()
end, { desc = 'Opens [T]erminal [S]plit' })

-- Making a way faster way of doing what the animated windows would
vim.keymap.set("n", "<A-h>", "<C-w>h", { desc = 'Go to Left split in view' })
vim.keymap.set("n", "<A-j>", "<C-w>j", { desc = 'Go to Top split in view' })
vim.keymap.set("n", "<A-k>", "<C-w>k", { desc = 'Go to Bottom split in view' })
vim.keymap.set("n", "<A-l>", "<C-w>l", { desc = 'Go to Right split in view' })
vim.keymap.set("n", "+", "<C-w>3>", { desc = 'Increase width of split by 3' })
vim.keymap.set("n", "_", "<C-w>3<", { desc = 'Decrease width of split by 3' })

-- Paste clipboard in insert mode
vim.keymap.set("i", "<C-v>", "<C-c>p", { desc = 'pastest clipboard in insert mode' })

vim.keymap.set('i', '<C-j>', '<C-o>j', { desc = 'Moves the cursor down one line'})
vim.keymap.set('i', '<C-k>', '<C-o>k', { desc = 'Moves the cursor up one line'})
vim.keymap.set('i', '<C-l>', '<C-o>l', { desc = 'Moves the cursor left one space'})
vim.keymap.set('i', '<C-h>', '<C-o>h', { desc = 'Moves the cursor right one space'})
vim.keymap.set('i', '<C-w>', '<C-o>w', { desc = 'Moves the cursor one word'})
vim.keymap.set('i', '<C-b>', '<C-o>b', { desc = 'Moves the cursor back one word'})

vim.keymap.set('i', '<C-u>', '<C-o>u', { desc = '[U]ndoes the last change'})
vim.keymap.set('i', '<C-r>', '<C-o><C-r>', { desc = '[R]edoes last change'})

vim.keymap.set('i', '<A-w>', '<C-o>dw', { desc = 'deletes one word'})
vim.keymap.set('i', '<A-b>', '<C-o>db', { desc = 'deletes one word backwards'})
vim.keymap.set('i', '<A-i>', '<C-o>diw', { desc = 'deletes word you are inside of'})

vim.keymap.set('i', '<A-y>', '<C-o>y', { desc = 'Engages [Y]anks mode'})
vim.keymap.set('i', '<A-y><A-y>', '<C-o>yy', { desc = '[Y]anks current line'})

vim.keymap.set('i', '<A-d>', '<C-o>d', { desc = 'Engages [D]elete mode'})
vim.keymap.set('i', '<A-d><A-d>', '<C-o>dd', { desc = '[D]elete current line'})

vim.keymap.set('i', '<A-v>', '<C-o>v', { desc = 'Engages [V]isual mode'})
vim.keymap.set('i', '<A-v><A-v>', '<C-o>V', { desc = 'Engages [V]isual line mode'})
