require("mason").setup()

local tools = { "prettier", "eslint_d", "goimports", "stylua", "shfmt" }

local registry = require("mason-registry")
registry.update(function()
	for _, name in ipairs(tools) do
		local ok, pkg = pcall(registry.get_package, name)
		if ok and not pkg:is_installed() then
			pkg:install({}, function(success, err)
				if not success then
					vim.notify("mason: failed to install " .. name .. ": " .. tostring(err), vim.log.levels.WARN)
				end
			end)
		end
	end
end)
