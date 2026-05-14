# Talk Outline — "From Writing Code to Directing It"
**Women Who Code · 30 min · Kari Briski, NVIDIA**

---

## Pre-flight (do 10 min before stage)

- [ ] Terminal: 24pt+ font, dark theme, full screen
- [ ] Claude Code: logged in, fresh empty session
- [ ] `NVIDIA_API_KEY` exported in your shell (test it once with a curl)
- [ ] Skill file present: `~/.claude/skills/calling-nemotron-nim/SKILL.md`
- [ ] Empty demo dir ready: `cd ~/wwc-live`
- [ ] Browser tabs: build.nvidia.com Launchables page, 1 test article URL, 1 backup paywalled URL
- [ ] Backup screenshots saved locally (in case wifi dies)
- [ ] Phone hotspot tested
- [ ] Second API key in your pocket if the first one rate-limits

---

## Slide 1 — Title (0:00 – 0:30)

**"From Writing Code to Directing It"**
Kari Briski · NVIDIA · Nemotron + NIM

**Opener**: *"Show of hands — who writes code? Now keep your hand up if you've shipped code this month without ever Googling an error."* [pause for laugh]

---

## Slide 2 — Three Eras (0:30 – 4:00)

Three columns on one slide:

| Stack Overflow era (2010s) | Copilot era (2022–24) | Agentic era (2025+) |
|---|---|---|
| You write every line | Autocomplete finishes thoughts | You describe intent; agent reads, writes, runs, fixes |
| Google → copy → paste | One line at a time | Whole-task, whole-file, whole-repo |

**Landing line**: *"We didn't get faster typers. We changed what coding **is**. The skill that matters now is direction, not dictation."*

---

## Slide 3 — Roadmap (4:00 – 5:00)

*"In the next 25 minutes I'll:*
1. *Build a working app live — without typing a line of Python*
2. *Teach the agent something new with a 20-line markdown file*
3. *Hand you a URL where you can replay everything in your browser"*

→ Switch to terminal, full screen.

---

## Slide 4 / DEMO 1 — Live build (5:00 – 14:00)

Open Claude Code in an **empty** directory.

**Verbatim prompt** (copy/paste, don't type live):

> Build a Python script that takes a URL, scrapes the article text, and summarizes it using the Nemotron Nano model on NVIDIA NIM. Use the OpenAI-compatible client and read the API key from NVIDIA_API_KEY.

**Stage discipline:**
- **Don't narrate every action.** The audience needs the screen, not your voice.
- Speak only at three moments:
  - When the agent makes a real engineering choice → call it out *("notice it chose BeautifulSoup over readability — that's a real decision")*
  - When it errors → **stay quiet, let it self-correct.** That's the gasp moment.
  - When it finishes → run it against your pre-tested URL.

**If it works first try**: feed it the paywalled URL. Watch it diagnose and adjust.

**Landing line after**: *"I didn't type a single line of code. I typed a sentence."*

---

## Slide 5 — What just happened (14:00 – 15:00)

Back to slides briefly.

*"That worked. But the agent had to guess:*
- *the NIM base URL*
- *the exact model ID*
- *the auth header format*

*What if I could teach it once, and every teammate's agent knew forever?"*

---

## Slide 6 / DEMO 2 — Skills compose (15:00 – 23:00)

**Show the first SKILL.md on screen** (30 sec):

```bash
cat ~/.claude/skills/calling-nemotron-nim/SKILL.md
```

Walk the structure:
- **YAML frontmatter** — `name` + `description` tell the agent *when* to load it
- **Body** — markdown, free-form, read like a teammate's onboarding doc

**Then show the second SKILL.md** (30 sec):

```bash
cat ~/.claude/skills/fetching-news-subscriptions/SKILL.md
```

*"This one knows my subscriptions — NYT, WSJ, Forbes, Wired, Business Insider, Economist. It also knows Bloomberg doesn't have a clean public API, so it tells the agent to skip rather than fail. Tribal knowledge — written down."*

**Verbatim prompt** in a fresh session:

> Build me a morning briefing tool. Pull top stories from my news subscriptions, summarize each in 2 sentences using Nemotron Nano, and print them grouped by source.

The agent should load **both** skills, pick the right RSS feeds, the right NIM endpoint, the right model, on the first try — no guessing.

**Landing line**: *"Two skills, two markdown files. The agent composed them. This is how your team's tribal knowledge becomes the agent's onboarding — no retraining, no fine-tuning, just markdown."*

**Personal-use kicker**: *"And I'm going to use this tomorrow morning. The thing I just built on stage is the thing I'm going to actually use."*

---

## Slide 7 / DEMO 3 — GitHub Codespaces (23:00 – 27:00)

Switch to browser → **github.com/kariannbriski/wwc-demo**.

Point at the **"Open in GitHub Codespaces"** badge at the top of the README.

*"Everything I just did — Claude Code, the two skills, the deps — is in this one repo. I added a devcontainer config so GitHub Codespaces builds the whole environment for you. One click, ~60 seconds, you're in a browser-based dev box with my skills already installed. Free tier covers it."*

Click the badge live. Codespace spins up in front of the audience. Open a terminal in VS Code, run `export NVIDIA_API_KEY=...`, run `claude`, paste the same morning-briefing prompt. **It works identically.**

Drop the repo URL on slide + as QR code.

**Landing line**: *"The 'set up your environment' friction is gone. You can replicate this **right now** — on your phone if you want to. And nothing here requires a GPU — Nemotron runs on NVIDIA's servers, you just call it."*

---

## Slide 8 — Call to action (27:00 – 30:00)

Three big bullets on one slide:

1. **Pick one repetitive thing you'll do this week.**
2. **Write a skill for it.** *(It's markdown. That's it.)*
3. **Ship it. Tell me what you built.**

Your handle · Launchable URL · QR.

**Close**: *"The barrier to building isn't typing anymore. It's deciding what to build. That's the part I'm excited to see from this room."*

---

## Failure recovery cheatsheet

| What breaks | What you do |
|---|---|
| Wifi drops mid-demo | Hotspot. If hotspot dies, narrate over backup screenshots — don't apologize, keep moving. |
| Agent goes off the rails | Ctrl+C. *"This happens — let me redirect."* Re-prompt with more specifics. |
| API key rate-limits | Swap to backup key from your pocket. |
| Demo runs short | Add the bonus skill at slide 6. |
| Demo runs long | Cut bonus skill; collapse slide 5 into one sentence. |

---

## Packaging the Launchable — checklist

The `Dockerfile`, `requirements.txt`, and `skills/` directory in this repo are the source. To publish on build.nvidia.com:

1. Push this repo to GitHub (public or private with NVIDIA access).
2. Build & push the container to NGC or a registry the Launchable can pull from:
   ```bash
   docker build -t nvcr.io/<your-org>/wwc-demo:latest .
   docker push nvcr.io/<your-org>/wwc-demo:latest
   ```
3. In build.nvidia.com → Launchables → "Create new", point at the image + this repo. Pick the smallest GPU SKU that's available (L40S or A10 is plenty — no training here).
4. Set the launch command (e.g., `bash` or `jupyter lab`). Brev's manifest format evolves — verify against the current Launchables docs before finalizing rather than copying an old YAML.
5. Test the public URL on a fresh browser session (cold path).
6. Capture the URL + a QR code for slide 7.

---

## Post-talk follow-up

- Post the Launchable URL on LinkedIn/X within an hour
- Publish `SKILL.md` as a public gist
- DM follow-up to anyone who asks "where do I start"
