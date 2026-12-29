-- [nfnl] init.fnl
vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.linebreak = true
vim.o.breakindent = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.ignorecase = true
vim.o.scrolloff = 23
vim.keymap.set("i", "\f", "\206\187")
vim.keymap.set("n", "<leader>r", "<CMD>restart<CR>", {desc = "Restart Neovim"})
local function _1_()
  return vim.pack.update()
end
vim.keymap.set("n", "<leader>pu", _1_, {desc = "Plugin update"})
local function _2_()
  local function _3_()
    local tbl_26_ = {}
    local i_27_ = 0
    for _, v in pairs(vim.pack.get()) do
      local val_28_
      if not v.active then
        val_28_ = v.spec.name
      else
        val_28_ = nil
      end
      if (nil ~= val_28_) then
        i_27_ = (i_27_ + 1)
        tbl_26_[i_27_] = val_28_
      else
      end
    end
    return tbl_26_
  end
  return vim.pack.del(_3_())
end
vim.keymap.set("n", "<leader>pv", _2_, {desc = "Plugin vacuum"})
local function make_fzf(picker)
  if (nil == picker) then
    _G.error("Missing argument picker on init.fnl:30", 2)
  else
  end
  local function _7_()
    return vim.cmd(("FzfLua " .. picker))
  end
  return _7_
end
vim.keymap.set("n", "<leader>fb", make_fzf("buffers"), {desc = "Find buffers"})
vim.keymap.set("n", "<leader>fd", make_fzf("diagnostics_document"), {desc = "Find diagnostics"})
vim.keymap.set("n", "<leader>ff", make_fzf("files"), {desc = "Find files"})
vim.keymap.set("n", "<leader>fg", make_fzf("grep_visual"), {desc = "Find grep"})
vim.keymap.set("n", "<leader>fh", make_fzf("helptags"), {desc = "Find help"})
vim.keymap.set("n", "<leader>fk", make_fzf("keymaps"), {desc = "Find keymaps"})
local function tsit_init(ev)
  if (nil == ev) then
    _G.error("Missing argument ev on init.fnl:59", 2)
  else
  end
  local name = ev.data.spec.name
  local kind = ev.data.kind
  local upd_3f = ((kind == "install") or (kind == "update"))
  if ((name == "treesitter") and upd_3f) then
    return vim.cmd("TSInstall lua zsh fennel clojure")
  else
    return nil
  end
end
vim.api.nvim_create_autocmd("PackChanged", {callback = tsit_init})
local function gh(repo)
  if (nil == repo) then
    _G.error("Missing argument repo on init.fnl:71", 2)
  else
  end
  return ("https://github.com/" .. repo)
end
vim.pack.add({gh("Olical/nfnl"), gh("Olical/conjure"), gh("lewis6991/gitsigns.nvim"), {src = gh("romus204/tree-sitter-manager.nvim"), name = "treesitter"}, {src = gh("neovim/nvim-lspconfig"), name = "lspconfig"}, {src = gh("julienvincent/nvim-paredit"), name = "paredit"}, {src = gh("nvim-mini/mini.surround"), name = "surround"}, {src = gh("nvim-mini/mini.jump2d"), name = "jump2d"}, {src = gh("nvim-mini/mini.icons"), name = "icons"}, {src = gh("ibhagwan/fzf-lua"), name = "fzf"}, {src = gh("folke/which-key.nvim"), name = "whichkey"}, {src = gh("folke/todo-comments.nvim"), name = "todo"}, {src = gh("catppuccin/nvim"), name = "catppuccin"}})
vim.cmd.colorscheme("catppuccin-mocha")
local function make_setup(plugin)
  if (nil == plugin) then
    _G.error("Missing argument plugin on init.fnl:100", 2)
  else
  end
  return require(plugin).setup
end
make_setup("tree-sitter-manager")()
make_setup("nvim-paredit")()
make_setup("mini.surround")()
make_setup("mini.jump2d")()
make_setup("mini.icons")()
make_setup("todo-comments")()
make_setup("fzf-lua")({"border-fused", "skim"})
vim.lsp.enable({"fennel_ls", "clojure_lsp"})
return {}
