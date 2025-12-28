local orig_notify = vim.notify
    vim.notify = function(msg, level, opts)
    if type(msg) == "string"
        and msg:match("require%('lspconfig'%)")
        and msg:match("deprecated") then
    return
    end
    orig_notify(msg, level, opts)
    end

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")
require("core.keymaps")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins", {
  change_detection = { enabled = false },
})