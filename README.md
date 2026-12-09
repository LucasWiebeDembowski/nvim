# neovim config
My personal neovim config.  
Manual steps documented below.
## Ubuntu

#### Clone this repo to ${XDG_DATA_HOME:-$HOME/.config}

Mason uses unzip when installing some LSPs. Install that and other tools:
`sudo apt install unzip ripgrep fzf`

Then on opening nvim, if there are plugins defined it will prompt the user to install them. Do not press enter, that hides error messages, just press Y to install.  
`:lua vim.pack.update()` will update the plugins.

### Nerd font
Download LiterationMono Nerd Font from https://www.nerdfonts.com/font-downloads and note that it's called Literation not Liberation.  
If using WSL then see the Nerd Font section in the Windows section below to get it working in Windows Terminal.  
If using actual Ubuntu:  
`unzip ~/Downloads/LiterationMono.zip -d ~/.fonts`  
`fc-cache -fv`

### Treesitter
Needed for folding, and potentially other things. Most tutorials are for the outdated master branch which is not compatible with the (now default) main branch. To use main branch:  
Download https://github.com/tree-sitter/tree-sitter/releases/tag/v0.26.3, extract it:
```
wget https://github.com/tree-sitter/tree-sitter/releases/download/v0.26.3/tree-sitter-linux-x64.gz
gzip -d tree-sitter-linux-x64.gz
chmod +x tree-sitter-linux-x64
mkdir -p ~/.local/bin
mv tree-sitter-linux-x64 ~/.local/bin/tree-sitter
```
Or if you extracted it in the gui, `mv ~/Downloads/tree-sitter ~/.local/bin`.
**Make sure that destination is in your path.**  
**The name of the executable should be tree-sitter**  
Note: npm install tree-sitter-cli is not recommended since I don't know where it gets installed.  
In neovim `:checkhealth nvim-treesitter` to make sure it's good otherwise installing parsers can freeze neovim.  
In neovim, to install parsers do `:TSInstall javascript` for example.  
Note, to see if a treesitter parser is working, open a file and do `:lua= vim.treesitter.get_parser(0):lang()`  
### Folding
Requires nvim-treesitter (above) and a parser for the language. `zc` to collapse and `zo` to open a block, if you get "No fold found" you need to install the parser for that language and restart neovim.

### LSP
Mason is used to automatically install some language servers on startup if not installed yet, run `:Mason` to check progress.  
For other servers do `:MasonInstall <server name>` (Note: `:MasonInstall` has tab-completion to see what is available).  
For clangd (see [here](https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md#clangd)) create symlink to compile_commands.json for your project in the project root directory, example:  
`ln -s "$(pwd)/build/compile_commands.json" $(pwd)`  

In neovim `:checkhealth vim.lsp` to check if it's working.  
Ctrl-] to go to definition, Ctrl-t to return. `grr` for all references, press enter on one of them to go to it. `grn` to rename, `gra` if it says "fix available" to show code actions.

### blink.cmp (for completions):  
`sudo apt install rustc`

## Windows

Anything not stated below is the same as in Ubuntu.

#### Clone this repo to ~/AppData/Local

### Nerd Font
Download and unzip the same nerd font as for Ubuntu.  
Select all the ttf files with Mono in the name, right-click, install. Close all instances of Windows terminal, reopen it and right click the title bar, Settings, Defaults, Appearance, Font face, LiterationMono Nerd Font Mono.

### Config
`winget install junegunn.fzf`  
`winget install -e --id OpenJS.NodeJS.LTS`  
Open powershell as administrator.  
`Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope LocalMachine`  
`npm --version`  
Download https://github.com/tree-sitter/tree-sitter/releases/tag/v0.26.3 and then `mv Downloads/tree-sitter-windows-x64/tree-sitter.exe ~/bin`  
Then in neovim install language servers you want, e.g. `:MasonInstall typescript-language-server`

