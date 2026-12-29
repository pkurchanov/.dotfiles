;; Options
(set vim.g.mapleader " ")
(set vim.g.maplocalleader ",")

(set vim.o.shiftwidth 2)
(set vim.o.expandtab true)
(set vim.o.linebreak true)
(set vim.o.breakindent true)
(set vim.o.number true)
(set vim.o.relativenumber true)
(set vim.o.ignorecase true)
(set vim.o.scrolloff 23)

;; Keybinds
(vim.keymap.set "i" "" "λ")
(vim.keymap.set "n"
                "<leader>r"
                "<CMD>restart<CR>"
                {:desc "Restart Neovim"})
(vim.keymap.set "n"
                "<leader>pu"
                #(vim.pack.update)
                {:desc "Plugin update"})
(vim.keymap.set "n"
                "<leader>pv"
                #(vim.pack.del (icollect [_ v (pairs (vim.pack.get))]
                                 (if (not v.active) v.spec.name)))
                {:desc "Plugin vacuum"})

(λ make-fzf [picker]
  #(vim.cmd (.. "FzfLua " picker)))

(vim.keymap.set "n"
                "<leader>fb"
                (make-fzf "buffers")
                {:desc "Find buffers"})
(vim.keymap.set "n"
                "<leader>fd"
                (make-fzf "diagnostics_document")
                {:desc "Find diagnostics"})
(vim.keymap.set "n"
                "<leader>ff"
                (make-fzf "files")
                {:desc "Find files"})
(vim.keymap.set "n"
                "<leader>fg"
                (make-fzf "grep_visual")
                {:desc "Find grep"})
(vim.keymap.set "n"
                "<leader>fh"
                (make-fzf "helptags")
                {:desc "Find help"})
(vim.keymap.set "n"
                "<leader>fk"
                (make-fzf "keymaps")
                {:desc "Find keymaps"})

;; Autocommands
(λ tsit-init [ev]
   (let [name ev.data.spec.name
         kind ev.data.kind
         upd? (or (= kind "install")
                  (= kind "update"))]
     (if (and (= name "treesitter")
              upd?)
         (vim.cmd "TSInstall lua zsh fennel clojure"))))

(vim.api.nvim_create_autocmd "PackChanged" {:callback tsit-init})

;; Plugins
(λ gh [repo]
   (.. "https://github.com/" repo))

(vim.pack.add [(gh "Olical/nfnl")
               (gh "Olical/conjure")
               (gh "lewis6991/gitsigns.nvim")
               {:src (gh "romus204/tree-sitter-manager.nvim")
                :name "treesitter"}
               {:src (gh "neovim/nvim-lspconfig")
                :name "lspconfig"}
               {:src (gh "julienvincent/nvim-paredit")
                :name "paredit"}
               {:src (gh "nvim-mini/mini.surround")
                :name "surround"}
               {:src (gh "nvim-mini/mini.jump2d")
                :name "jump2d"}
               {:src (gh "nvim-mini/mini.icons")
                :name "icons"}
               {:src (gh "ibhagwan/fzf-lua")
                :name "fzf"}
               {:src (gh "folke/which-key.nvim")
                :name "whichkey"}
               {:src (gh "folke/todo-comments.nvim")
                :name "todo"}
               {:src (gh "catppuccin/nvim")
                :name "catppuccin"}])

(vim.cmd.colorscheme "catppuccin-mocha")

(λ make-setup [plugin]
   (. (require plugin) :setup))

((make-setup "tree-sitter-manager"))
((make-setup "nvim-paredit"))
((make-setup "mini.surround"))
((make-setup "mini.jump2d"))
((make-setup "mini.icons"))
((make-setup "todo-comments"))
((make-setup "fzf-lua") ["border-fused" "skim"])

;; Languages
(vim.lsp.enable ["fennel_ls" "clojure_lsp"])

{}
