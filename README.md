# Coding Has Changed — Live Demo

From Kari Briski's Women Who Code talk on agentic coding with NVIDIA Nemotron NIM.

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/kariannbriski/wwc-demo?quickstart=1)

Click the badge above — Codespaces gives you a browser-based dev env in ~60 seconds with everything preinstalled. Free tier covers it.

## What's pre-installed
- **Claude Code** — agentic coding CLI
- **Two skills** at `~/.claude/skills/`:
  - `calling-nemotron-nim` — teaches the agent how to call Nemotron via NIM
  - `fetching-news-subscriptions` — RSS feeds for major outlets, with notes on what's accessible and what isn't (Bloomberg)
- **Python deps** — `openai`, `requests`, `beautifulsoup4`, `feedparser`, Jupyter

## Try the demo

Once the Codespace is ready, open a terminal (**Terminal → New Terminal** in the menu bar), then:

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

## Run locally instead (optional)

If you'd rather skip Codespaces:
```bash
git clone https://github.com/kariannbriski/wwc-demo
cd wwc-demo
pip install -r requirements.txt
npm install -g @anthropic-ai/claude-code
mkdir -p ~/.claude/skills && cp -r skills/* ~/.claude/skills/
export NVIDIA_API_KEY=nvapi-...
claude
```

## Write your own skill

1. `mkdir -p ~/.claude/skills/<your-skill-name>`
2. Create `SKILL.md` with YAML frontmatter (`name`, `description`) and a markdown body explaining when to use it and how.
3. Start a fresh Claude Code session — the agent loads the skill when its description matches what you're asking for.

That's the whole format. No SDK, no install step, no retraining. Markdown is the API.
