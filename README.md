# Neovim Config (LazyVim Poliglota + Ponte Suave)

Configuração pessoal de **Neovim** baseada no **LazyVim**, otimizada para **performance e minimalismo** (sem animações, sem smooth scroll, lazy-loading por linguagem) e pensada para desenvolvimento poliglota:

- **Web**: TypeScript, React, Tailwind CSS, HTML/CSS, Emmet e **Biome** (LSP + formatter + organize imports)
- **Mobile**: Flutter / Dart (carregado sob demanda em arquivos `.dart`)
- **Systems / Desktop**: Rust / Tauri (`rustaceanvim`, `crates.nvim`, schema `tauri.conf.json`)
- **Geral**: JSON (SchemaStore), Markdown, EditorConfig nativo, diagnóstico inline (`tiny-inline-diagnostic`), Git Blame inline (`gitsigns`), highlight de cores (`nvim-highlight-colors`) e `package-info.nvim`
- **Tema padrão**: `retrobox` com **fundo transparente** (com `tokyonight` e `catppuccin` transparentes disponíveis via `<Space>uC`)

---

## Setup Automático (Instruções para o Antigravity)

> Se você é um agente **Antigravity** executando em uma nova máquina, siga estas etapas de forma autônoma e idempotente para deixar o ambiente 100% funcional sem precisar perguntar preferências já definidas neste repositório.

### 1. Instalar dependências do sistema

#### Windows (via Scoop + PowerShell 7)
1. Verifique se `pwsh` (PowerShell 7+) e `scoop` estão instalados. Se faltar o Scoop:
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
   ```
2. Instale os pacotes essenciais **usando `pwsh`** (evita erro de `Get-FileHash` no Windows PowerShell 5.1):
   ```powershell
   pwsh -NoProfile -Command "scoop bucket add main; scoop bucket add extras; scoop install neovim ripgrep fd fzf lazygit tree-sitter"
   ```
3. Garanta também os pré-requisitos de compilação e fontes (caso não existam no sistema):
   - `git`, `node` e um compilador C (`gcc` — ex: `pwsh -NoProfile -Command "scoop install gcc"` ou WinLibs).
   - Fonte Nerd Font (se não houver nenhuma instalada):
     ```powershell
     pwsh -NoProfile -Command "scoop bucket add nerd-fonts; scoop install CaskaydiaCove-NF"
     ```
4. Atualize o `$env:Path` da sessão antes de testar os binários.

#### macOS (Homebrew)
```bash
brew install neovim ripgrep fd fzf lazygit tree-sitter node git
brew install --cask font-caskaydia-cove-nerd-font
```

#### Linux (Debian/Ubuntu ou Arch)
```bash
# Exemplo Arch:
sudo pacman -S --needed neovim ripgrep fd fzf lazygit tree-sitter-cli gcc git nodejs npm
```
*(Em distros baseadas em Debian/Ubuntu, garanta Neovim `>= 0.11.2` via AppImage/tarball oficial ou PPA, além de `ripgrep`, `fd-find`, `fzf`, `lazygit`, `tree-sitter-cli`, `build-essential`, `git` e `nodejs`.)*

---

### 2. Posicionar os arquivos de configuração

- **Windows**: `%LOCALAPPDATA%\nvim` (`C:\Users\<User>\AppData\Local\nvim`)
- **Linux / macOS**: `~/.config/nvim`

Se este repositório já estiver clonado no destino correto, pule a cópia. Caso contrário:
1. Se já existir outra pasta de configuração no destino (e não for este repo), faça backup movendo para `nvim.bak` antes.
2. Copie ou clone este repositório para o caminho de configuração do sistema operacional.

---

### 3. Sincronizar e validar (Headless)

Execute os comandos abaixo e confirme que todos terminam com `exit code 0`:

```powershell
# 1. Baixar/sincronizar todos os plugins do LazyVim
nvim --headless "+Lazy! sync" +qa

# 2. Validar carregamento da configuração Lua sem erros
nvim --headless "+lua print('CONFIG_OK')" +qa

# 3. Validar saúde do LazyVim e dependências externas
nvim --headless "+checkhealth lazyvim" "+write! $env:TEMP\nvim_health.txt" +qa
```

*(Em Linux/macOS, substitua `$env:TEMP\nvim_health.txt` por `/tmp/nvim_health.txt`.)*

Confirme no relatório gerado que todos os itens críticos estão com `OK`:
- `Neovim >= 0.11.2`
- `git`, `rg`, `fd`, `lazygit`, `fzf`, `curl`
- `C compiler`, `tar`, `tree-sitter (CLI)`

Remova o arquivo temporário de healthcheck após validar.

---

### 4. Notas de pós-instalação para informar ao usuário

1. Na **primeira abertura interativa (`nvim`)**, o **Mason** instalará em segundo plano os servidores LSP e formatadores (`biome`, `html-lsp`, `css-lsp`, `emmet-language-server`, etc.). O progresso pode ser acompanhado com `<Space>cm` (`:Mason`).
2. `flutter`/`dart` e `rustc`/`cargo` são **opcionais**: os plugins de Flutter e Rust usam lazy-loading e só são ativados quando arquivos `.dart` ou `.rs` são abertos.
3. No Windows Terminal (ou terminal equivalente), configure a fonte para `CaskaydiaCove Nerd Font` (`CaskaydiaCove NF`) para renderizar os ícones corretamente.

---

### 5. Fluxo de alterações e sincronização no GitHub (Regra para o Antigravity)

> **Regra obrigatória neste repositório**: sempre que o agente **Antigravity** fizer qualquer alteração nesta configuração do Neovim (`lua/`, `lazyvim.json`, `README.md`, etc.):
>
> 1. Valide o carregamento sem erros com `nvim --headless "+lua print('CONFIG_OK')" +qa`.
> 2. Revise `git status` e `git diff` para garantir que apenas os arquivos pretendidos entrem no commit.
> 3. Faça `git add`, `git commit` (usando *Conventional Commits*, ex.: `feat:`, `fix:`, `chore:`, `docs:`) e `git push` para o repositório remoto no GitHub (`origin`) automaticamente, sem esperar pedido extra, mantendo a config sincronizada entre máquinas.

---

## Estrutura da Configuração

- `lazyvim.json` — Extras oficiais habilitados (`formatting.biome`, `lang.typescript`, `lang.tailwind`, `lang.json`, `lang.markdown`, `lang.rust`).
- `lua/config/options.lua` — Mantém `cmd.exe` como shell interno rápido no Windows, `wrap`, `linebreak`, `relativenumber`, `spelllang = { "en", "pt_br" }`, `editorconfig`, `autoformat`, `clipboard = ""` (clipboard explícito via `<leader>y`/`<leader>p`) e otimizações de renderização (`cursorlineopt = "number"`, `statuscolumn = ""`, `smoothscroll = false`, `snacks_animate = false`, `trouble_lualine = false`).
- `lua/config/autocmds.lua` — Auto-save não-bloqueante em `FocusLost` e `BufLeave` (ignorando janelas flutuantes).
- `lua/config/keymaps.lua` — Ponte suave de atalhos (VS Code → Neovim) e cópia/cola explícita no clipboard do sistema (`<leader>y`, `<leader>Y`, `<leader>p`, `<leader>P`).
- `lua/plugins/performance.lua` — Desativa animações/scroll/`statuscolumn`/`words`/`scope` do `snacks.nvim`, configura `pwsh` no terminal integrado, reduz frequência de refresh do `lualine` e ajusta debounce/delay do `gitsigns.nvim`.
- `lua/plugins/theme.lua` — Define `retrobox` como tema padrão com fundo transparente (via `ColorScheme`/`VeryLazy`) e transparência nativa para `tokyonight` e `catppuccin`.
- `lua/plugins/web.lua` — Garante `biome`, `html-lsp`, `css-lsp`, `emmet-language-server` via `mason-org/mason.nvim`, além de `nvim-highlight-colors` e `package-info.nvim`.
- `lua/plugins/flutter.lua` — `flutter-tools.nvim` carregado apenas em `ft = "dart"`.
- `lua/plugins/dx.lua` — `tiny-inline-diagnostic.nvim` (estilo Error Lens) com `virtual_text = false` no `nvim-lspconfig` para evitar duplicação.

---

## Referência Rápida de Atalhos

| Ação | Atalho Ponte (VS Code) | Atalho LazyVim |
|---|---|---|
| Abrir arquivo rápido | `Ctrl+P` / `Ctrl+E` | `<Space><Space>` ou `<Space>ff` |
| Copiar / colar (clipboard sistema) | — | `<Space>y` / `<Space>p` |
| Buscar texto no projeto | — | `<Space>sg` |
| Explorer (`a`, `r`, `d`, `h/j/k/l`) | `a`, `r`, `d`, `h/j/k/l` | `<Space>e` |
| Alternar abas / buffers | `Alt+1`..`Alt+9`, `Alt+0` | `Shift+H` / `Shift+L` |
| Formatar documento | `Shift+Alt+F` | `<Space>cf` |
| Organizar imports (Biome/LSP) | `Shift+Alt+O` | `<Space>co` |
| Listar TODOs no projeto | — | `<Space>st` |
| Abrir LazyGit | — | `<Space>gg` |
| Terminal integrado | — | `Ctrl+/` ou `<Space>ft` |
| Trocar tema (`retrobox` ↔ `tokyonight`) | — | `<Space>uC` |
| Alternar corretor ortográfico | — | `<Space>us` |
| Gerenciar Mason (LSPs/Formatters) | — | `<Space>cm` |
| Flutter (em arquivos `.dart`) | — | `<Space>Fr` / `FR` / `Fq` / `Fd` / `Fo` |

---

## Como levar para outra máquina (Git)

Na **outra máquina**, basta clonar este repositório no local de configuração do Neovim e pedir para o Antigravity finalizar o setup:

```powershell
# Windows:
git clone https://github.com/henriwasd/nvim.git "$env:LOCALAPPDATA\nvim"
```

```bash
# Linux / macOS:
git clone https://github.com/henriwasd/nvim.git ~/.config/nvim
```

Depois, abra a pasta no Antigravity e peça:

> *"Leia o README.md da minha config do Neovim e configure tudo automaticamente nesta máquina seguindo as instruções de setup."*
