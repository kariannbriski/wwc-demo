# Brev Launchable for "Coding Has Changed" — Women Who Code demo
# Boots into a shell with Claude Code installed, the calling-nemotron-nim
# skill pre-staged, and an empty /workspace for attendees to build into.

FROM nvcr.io/nvidia/pytorch:24.10-py3

# Node.js (required by Claude Code CLI)
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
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

# Jupyter port for notebook-curious attendees
EXPOSE 8888

# Default: drop into a shell with a clear welcome message
CMD ["bash", "-c", "\
echo '────────────────────────────────────────────────────────'; \
echo ' WWC Demo Launchable — Coding Has Changed'; \
echo '────────────────────────────────────────────────────────'; \
echo ''; \
echo ' 1. Set your API key:  export NVIDIA_API_KEY=nvapi-...'; \
echo ' 2. Start the agent:   claude'; \
echo ' 3. Try the prompt in /workspace/README.md'; \
echo ''; \
echo ' Notebook mode: jupyter lab --ip=0.0.0.0 --allow-root --no-browser'; \
echo '────────────────────────────────────────────────────────'; \
exec bash"]
