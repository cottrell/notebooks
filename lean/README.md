# Lean 4 Math Setup

Quick setup and reference for working with Lean 4, Mathlib, and AI coding agents.

## 1. Core Toolchain (`elan`, `lean`, `lake`)

Install `elan` (Lean's toolchain manager, similar to `rustup`), which provides `lean` and `lake`:

```bash
make install
source "$HOME/.elan/env"
```

Check your installation at any time:

```bash
make check
```

## 2. Create a Mathlib Project

Scaffold a new Lean 4 project with `mathlib`, download precompiled `.olean` caches (~3–5 GB), and build:

```bash
make new-math PROJECT=my_math_project
```

*(Defaults to `PROJECT=math_sandbox` if omitted.)*

> **Important:** Always run `lake exe cache get` (or `make cache PROJECT=...`) after creating or updating a Mathlib project. Building Mathlib from source without the cache takes hours; fetching the cache takes a few minutes.

### Common CLI Commands (inside a project directory)

```bash
# Fast single-file verification
lake env lean MyProject/Basic.lean

# Full project build
lake build

# Re-fetch prebuilt Mathlib cache after bumping dependencies
lake exe cache get
```

## 3. Editor Setup (Interactive Proofs)

For a live **Infoview** showing proof goals and tactic states:

- **VS Code:** `make install-vscode-ext` (installs `leanprover.lean4`)
- **Neovim:** `lean.nvim`
- **Emacs:** `lean4-mode`

## 4. Agent Tooling

Agents can iterate directly using `lake env lean <file>` and `lake build`, but connecting the Lean Language Server via MCP gives them live goal states, hover types, diagnostics, and Mathlib search.

### Install `lean-lsp-mcp`

```bash
make install-mcp
```

Or run on demand with `uvx lean-lsp-mcp` (no global install needed).

> Build your Lean project manually (`lake build`) at least once before connecting an agent so `lake serve` starts quickly without timing out.

### Example MCP Client Configuration

Add this to your MCP config (e.g., Antigravity, Cursor, Claude Code, or VS Code), pointing `LEAN_PROJECT_PATH` to your project directory:

```json
{
  "mcpServers": {
    "lean-lsp": {
      "command": "uvx",
      "args": ["lean-lsp-mcp"],
      "env": {
        "LEAN_PROJECT_PATH": "/home/cottrell/projects/notebooks/lean/math_sandbox"
      }
    }
  }
}
```

### Optional: Programmatic / RL Harnesses

If you later build custom Python agent loops or tactic-level search/evaluation harnesses instead of editing `.lean` files:

- [`leanprover-community/repl`](https://github.com/leanprover-community/repl) — JSON stdin/stdout REPL for Lean 4
- **Pantograph** — Python/Lean interface for tree search over tactic states

## Makefile Targets

| Target | Description |
| --- | --- |
| `make install` | Install `elan` (`lean` + `lake`) |
| `make install-uv` | Install `uv` if not already present |
| `make install-mcp` | Install `lean-lsp-mcp` via `uv tool install` |
| `make install-vscode-ext` | Install the VS Code `leanprover.lean4` extension |
| `make install-all` | Run `install` and `install-mcp` |
| `make new-math [PROJECT=...]` | Create a Mathlib project, fetch cache, and build |
| `make cache [PROJECT=...]` | Fetch prebuilt Mathlib `.olean` cache |
| `make check` | Show installed versions of Lean & agent tooling |
