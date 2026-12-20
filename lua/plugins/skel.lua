-- File Templates
return {
	"motosir/skel-nvim",
	opts = {
		mappings = {
			["*.php"] = "php.skel",
			["*.cs"] = "cs.skel",
		},
		substitutions = {
			["NAMESPACE"] = function(config)
				local file = config.filename
				if file:match("%.cs$") then
					return require("maru.snippets").namespace(file)
				end

				if file:match("/app/.*%.php$") then
					local relative = vim.split(file, "/app/", { plain = true })[2]
					local folder = vim.fs.dirname(relative)
					if folder == "." then
						return "App"
					end

					local ns = folder:gsub("/", "\\")
					return "App\\" .. ns
				end

				return "PLACEHOLDER_NAMESPACE"
			end,
		},
	},
}
