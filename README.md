# dotfiles — Global Agent Rules

集中管理全局 agent 规则（当前只有 `ric` 规则），通过 Git 跨设备同步。

## 仓库结构

- `agents/AGENTS.md` —— 唯一规则源文件（改这里）
- `install.sh` —— 分发脚本（macOS / Linux / WSL2 / Windows Git Bash）
- `install.ps1` —— 分发脚本（Windows PowerShell）

## 新设备接入

```bash
git clone <你的远程仓库地址> ~/dotfiles
cd ~/dotfiles
./install.sh            # macOS / Linux / WSL2
# Windows PowerShell：
#   powershell -ExecutionPolicy Bypass -File .\install.ps1
```

脚本会把 `agents/AGENTS.md` 复制到四个落点：

- `~/.dsh/AGENTS.md` —— DeepSeek Harness
- `~/.codex/AGENTS.md` —— Codex
- `~/.config/opencode/AGENTS.md` —— opencode
- `~/.claude/CLAUDE.md` —— Claude Code

## 修改规则

1. 改 `agents/AGENTS.md`（唯一源文件）
2. 本机验证：`./install.sh`
3. 提交推送：`git add -A && git commit -m "..." && git push`
4. 其他设备：`git pull && ./install.sh`

## 手机端 agent

手机上的 agent 一般无法读取本机路径，请打开本仓库的网页版，复制
`agents/AGENTS.md` 的内容，粘贴到手机 agent 的「全局指令 / 自定义提示词 /
system prompt」设置里。以后改规则记得同步更新手机端。

## 首次使用前

设置 git 身份（改成本人的）：

```bash
git config user.name "你的名字"
git config user.email "你的邮箱"
```
