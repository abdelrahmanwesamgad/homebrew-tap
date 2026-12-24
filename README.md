# Homebrew tap

Security and safety tools for people who code with AI agents. macOS and Linux (x86_64).

```sh
brew install abdelrahmanwesamgad/tap/agentaudit
```

| Tool | What it does |
|---|---|
| [agentaudit](https://github.com/abdelrahmanwesamgad/agentaudit) | Check a repo for hidden auto-run tasks, hooks and risky agent settings before you open it |
| [postscan](https://github.com/abdelrahmanwesamgad/postscan) | Find dangerous npm install scripts before you approve them |
| [scrubrun](https://github.com/abdelrahmanwesamgad/scrubrun) | Keep your API keys out of your AI agent's chat |
| [agent-undo](https://github.com/abdelrahmanwesamgad/agent-undo) | Snapshot and restore your project folder around AI coding agents |
| [is-claude-nerfed](https://github.com/abdelrahmanwesamgad/is-claude-nerfed) | Compare your last week of Claude Code sessions with the month before |

`brew upgrade` brings new versions. The formulas are written by [update.py](update.py) from each tool's latest release, with the checksums published there, once a day.

## License

These tools and this tap are free to use, change and share, but not to sell. The code is public. The exact terms are the MIT License plus the Commons Clause, in each tool's LICENSE file and in [LICENSE](LICENSE) here. Versions up to this tap's commit fcc59c6 were under the plain MIT License and stay that way. Homebrew shows the licence as `:cannot_represent` because the Commons Clause has no SPDX identifier.
