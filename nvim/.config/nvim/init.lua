-- Load custom keymaps
-- Load vimrc
require("config.vimrc")

-- Load options
require("config.options")

-- Load autocmd
require("config.autocmd")

-- Load Lua plugins
-- Plugin configs are loaded by their specs in lua/plugins/
-- Load lazy
require("config.lazy")

-- Load lsp
require("config.lsp-config")
require("config.mason")
require("config.mason-lsp")

-- Load Lua plugin keymaps
require("config.plugin-keymap")
