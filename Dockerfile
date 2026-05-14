# Brev Launchable for "Coding Has Changed" — Women Who Code demo
# Boots into a shell with Claude Code installed, the calling-nemotron-nim
# skill pre-staged, and an empty /workspace for attendees to build into.

FROM python:3.11-slim

# curl (needed for NodeSource setup) + Node.js (required by Claude Code CLI)
RUN apt-get update && \
    apt-get install -y --no-install-recommends curl ca-certificates && \
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y --no-install-recommends nodejs && \
    rm -rf /var/lib/apt/lists/*

# Claude Code CLI
RUN npm install -g @anthropic-ai/claude-code

# Python deps
COPY requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt

# Pre-stage the skill so the agent loads it automatically
RUN mkdir -p /root/.claude/skills
COPY skills/ /root/.claude/skills/

# Attendee-facing quick start
COPY README.md /workspace/README.md
WORKDIR /workspace

ENV PYTHONUNBUFFERED=1

# Jupyter Lab is the front door — attendees access the container via
# Brev's tunnel and open a terminal pane in Lab to run `claude`.
EXPOSE 8888

CMD ["jupyter", "lab", \
     "--ip=0.0.0.0", \
     "--port=8888", \
     "--allow-root", \
     "--no-browser", \
     "--ServerApp.token=", \
     "--ServerApp.password=", \
     "--ServerApp.root_dir=/workspace"]
