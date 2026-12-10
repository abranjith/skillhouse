# Skillhouse

A collection of skills from the local workshop.

## Install a skill

Run the installer from this checkout with Bash and GNU coreutils on Linux or with Git Bash on Windows. Use Git Bash for Windows-native agents and WSL for agents running inside WSL.

```bash
bash install.sh visual-explainer codex
bash install.sh visual-explainer --dest "/path/to/my skills"
```

`--dest` takes the parent directory. The installer adds `visual-explainer/` inside it and stops if that folder already exists. For a project that discovers `.agents/skills`, pass `--dest ./my-project/.agents/skills`.

| Preset | Global skills directory | Documentation |
| --- | --- | --- |
| `codex` | `~/.agents/skills` | [Codex](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills) |
| `claude` | `~/.claude/skills` | [Claude Code](https://code.claude.com/docs/en/skills#choose-where-skills-load) |
| `gemini` | `~/.gemini/skills` | [Gemini CLI](https://geminicli.com/docs/cli/skills/#discovery-tiers) |
| `antigravity` | `~/.gemini/config/skills` | [Antigravity](https://antigravity.google/docs/skills/) |
| `pi` | `~/.pi/agent/skills` | [Pi Coding Agent](https://github.com/earendil-works/pi/blob/main/packages/coding-agent/docs/skills.md#understand-how-skills-load) |

## Skills

| Skill | Summary | Guide |
| --- | --- | --- |
| `visual-explainer` | Build interactive technical explainers as self-contained offline HTML. | [README](visual-explainer/README.md) |
