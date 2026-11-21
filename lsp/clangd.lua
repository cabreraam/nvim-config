-- clangd discovers compile_commands.json in the source directory or an ancestor.
-- Link the active build's database into the project root (see README.md).
return {
	cmd = { "clangd" },
	filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
	root_markers = { "compile_commands.json", "CMakePresets.json", ".clangd", ".git" },
}
