local jdtls = require("jdtls")
local mason_path = vim.fn.stdpath("data") .. "/mason/packages"
local jdtls_path = mason_path .. "/jdtls"
local launcher_jar = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar", false, true)[1]
if not launcher_jar then
	vim.notify("JDTLS launcher jar not found! Run :MasonInstall jdtls", vim.log.levels.ERROR)
	return
end

local root_dir = require("jdtls.setup").find_root({ ".git", "mvnw", "gradlew", "pom.xml", "build.gradle" })
if not root_dir then
	return
end

-- Hash the complete root so projects with the same name have separate workspaces.
local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls/workspace/" .. vim.fn.sha256(root_dir)
local debug_bundles =
	vim.fn.glob(mason_path .. "/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar", false, true)

jdtls.start_or_attach({
	cmd = {
		"java",
		"-Declipse.application=org.eclipse.jdt.ls.core.id1",
		"-Dosgi.bundles.defaultStartLevel=4",
		"-Declipse.product=org.eclipse.jdt.ls.core.product",
		"-Dlog.protocol=true",
		"-Dlog.level=ALL",
		"-Xms1g",
		"--add-modules=ALL-SYSTEM",
		"--add-opens",
		"java.base/java.util=ALL-UNNAMED",
		"--add-opens",
		"java.base/java.lang=ALL-UNNAMED",
		"-jar",
		launcher_jar,
		"-configuration",
		jdtls_path .. "/config_linux",
		"-data",
		workspace_dir,
	},
	root_dir = root_dir,
	init_options = { bundles = debug_bundles },
	capabilities = require("cmp_nvim_lsp").default_capabilities(),
})
