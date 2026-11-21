# Anthony's Neovim Config

## Dependencies

- Neovim 0.12 or newer for the pinned Tree-sitter `main` API.
- Git, `curl`, `tar`, and a C compiler for plugin and parser installation.
- `tree-sitter` CLI 0.26.1 or newer, installed through a system package manager
  or Cargo (`cargo install --locked tree-sitter-cli`), rather than npm.
- `ripgrep` for Telescope live grep.
- Node.js/npm for Markdown preview and language tools that require them.
- Python with `debugpy` available to `python` for Python debugging.
- GDB for C/C++ debugging, and a compatible JDK for Java/JDTLS.

Mason installs configured language servers and debug adapters. Install `clangd`
and any other servers managed outside Mason on your `PATH`.

## Plugin versions

Keep `lazy-lock.json` in version control. On an existing installation, use
`:Lazy restore` to return plugins to the recorded versions. Use `:Lazy update`
for deliberate updates, and review the resulting lockfile changes. Tree-sitter
parsers install asynchronously on first startup; check `:checkhealth nvim-treesitter`
if highlighting is missing.

## CMake and clangd

Enable `CMAKE_EXPORT_COMPILE_COMMANDS` when configuring a Ninja or Makefiles build.
Then, from the project root, link the active build's compilation database:

```sh
ln -s /absolute/path/to/build/compile_commands.json compile_commands.json
```

When switching builds, update that symlink to the selected build's database and
restart clangd with `:lsp restart clangd`. Exclude this machine-specific symlink
using the project's `.git/info/exclude`. The editor no longer interprets
`CMakePresets.json` or `.nvim-cmake-preset` to choose a build directory.

## Java

`ftplugin/java.lua` starts or attaches JDTLS for each Java buffer; Mason's automatic
JDTLS startup is disabled to avoid competing clients. The launcher configuration
currently uses Mason's Linux JDTLS distribution. Each project has a separate
workspace under Neovim's cache directory.

## Known Issues and their Workarounds 
For the `cmake-language-server` plugin, there's a versioning issue that can be resolved with:
```
/path/to/mason/packages/nvim/mason/packages/cmake-language-server/venv/bin/pip install "pygls<2.0"
```
