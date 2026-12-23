return {
	package = {
		name = "ModuleLoader",
		version = "1.0.2",
		-- `src/.config.luau` is hidden, so it has to be named to ship.
		files = { "/src/**", "/src/.config.luau", "!/src/**/*.spec.luau", "!/src/jest.config.luau", "/README.md", "/LICENSE" },
		dependencies = {
			["flipbook-batteries"] = {
				rev = "v0.14.0",
				sourceKind = "github",
				source = "https://github.com/flipbook-labs/flipbook-batteries",
			},
		},
		dev_dependencies = {
			["code-quality"] = {
				rev = "v0.11.0",
				sourceKind = "github",
				source = "https://github.com/flipbook-labs/code-quality",
				target = "workspace/code-quality",
			},
			["agent-skills"] = {
				rev = "v0.10.1",
				sourceKind = "github",
				source = "https://github.com/flipbook-labs/agent-skills",
			},
		},
	},
}
