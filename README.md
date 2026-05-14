# Coding Has Changed — Live Demo Environment

You just launched the environment from Kari Briski's Women Who Code talk.

## What's pre-installed
- **Claude Code** — agentic coding CLI
- **Two skills** at `~/.claude/skills/`:
  - `calling-nemotron-nim` — teaches the agent how to call Nemotron via NIM
  - `fetching-news-subscriptions` — RSS feeds for major outlets, with notes on what's accessible and what isn't (Bloomberg)
- **Python deps** — `openai`, `requests`, `beautifulsoup4`, `feedparser`, Jupyter

## Try the demo

You're in Jupyter Lab. Open a terminal: **File → New → Terminal** (or the "+" launcher → Terminal). Then:

1. Get an API key at https://build.nvidia.com and export it:
   ```bash
   export NVIDIA_API_KEY=nvapi-...
   ```
2. Start Claude Code:
   ```bash
   claude
   ```
3. Try this prompt:
   > Build me a morning briefing tool. Pull top stories from major news outlets, summarize each in 2 sentences using the Nemotron Nano model on NVIDIA NIM, and print them grouped by source.

The agent will read **both skills**, pick the right RSS feeds, the right NIM endpoint, the right model, write the script, and run it.

## Write your own skill

1. `mkdir -p ~/.claude/skills/<your-skill-name>`
2. Create `SKILL.md` with YAML frontmatter (`name`, `description`) and a markdown body explaining when to use it and how.
3. Start a fresh Claude Code session — the agent loads the skill when its description matches what you're asking for.

That's the whole format. No SDK, no install step, no retraining. Markdown is the API.
