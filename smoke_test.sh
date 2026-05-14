#!/usr/bin/env bash
# smoke_test.sh — validate the WWC demo before going on stage
#
# Run from inside /Users/kbriski/wwc-demo:
#   ./smoke_test.sh
#
# Verifies files, network reachability for every news source, NIM auth,
# and local tooling. Does NOT build the Docker image (that's a separate step).

set +e
cd "$(dirname "$0")"

PASS=$'\033[32m✓\033[0m'
FAIL=$'\033[31m✗\033[0m'
WARN=$'\033[33m·\033[0m'

passes=0
fails=0

check() {
    local name="$1"
    local cmd="$2"
    if eval "$cmd" >/dev/null 2>&1; then
        echo "  $PASS $name"
        passes=$((passes+1))
    else
        echo "  $FAIL $name"
        fails=$((fails+1))
    fi
}

note() {
    echo "  $WARN $1"
}

section() { echo; echo "── $1 ──"; }

echo "════════════════════════════════════════════"
echo "  WWC demo smoke test"
echo "════════════════════════════════════════════"

section "Demo files"
check "Dockerfile present"                "test -f Dockerfile"
check "requirements.txt present"          "test -f requirements.txt"
check "README.md present"                 "test -f README.md"
check "TALK_OUTLINE.md present"           "test -f TALK_OUTLINE.md"
check "skill: calling-nemotron-nim"       "test -f skills/calling-nemotron-nim/SKILL.md"
check "skill: fetching-news-subscriptions" "test -f skills/fetching-news-subscriptions/SKILL.md"
check "Dockerfile has FROM line"          "grep -q '^FROM ' Dockerfile"
check "skill #1 has yaml frontmatter"     "head -1 skills/calling-nemotron-nim/SKILL.md | grep -q '^---$'"
check "skill #2 has yaml frontmatter"     "head -1 skills/fetching-news-subscriptions/SKILL.md | grep -q '^---$'"

section "Network: NIM endpoint"
check "integrate.api.nvidia.com reachable" \
    "curl -sf -o /dev/null --max-time 8 https://integrate.api.nvidia.com/v1/models"

section "Network: news RSS feeds"
check "NYT Technology RSS"          "curl -sf -o /dev/null --max-time 8 https://rss.nytimes.com/services/xml/rss/nyt/Technology.xml"
check "NYT Business RSS"            "curl -sf -o /dev/null --max-time 8 https://rss.nytimes.com/services/xml/rss/nyt/Business.xml"
check "WSJ Tech RSS"                "curl -sf -o /dev/null --max-time 8 https://feeds.a.dj.com/rss/RSSWSJD.xml"
check "WSJ Markets RSS"             "curl -sf -o /dev/null --max-time 8 https://feeds.a.dj.com/rss/RSSMarketsMain.xml"
check "Forbes Innovation RSS"       "curl -sLf -o /dev/null --max-time 8 https://www.forbes.com/innovation/feed2/"
check "Forbes Business RSS"         "curl -sLf -o /dev/null --max-time 8 https://www.forbes.com/business/feed2/"
check "Wired Business RSS"          "curl -sLf -o /dev/null --max-time 8 https://www.wired.com/feed/category/business/latest/rss"
check "Wired AI RSS"                "curl -sLf -o /dev/null --max-time 8 https://www.wired.com/feed/tag/ai/latest/rss"
check "Business Insider RSS"        "curl -sLf -o /dev/null --max-time 8 https://www.businessinsider.com/rss"
check "Economist Business RSS"      "curl -sLf -o /dev/null --max-time 8 https://www.economist.com/business/rss.xml"
check "Economist Sci/Tech RSS"      "curl -sLf -o /dev/null --max-time 8 https://www.economist.com/science-and-technology/rss.xml"

section "API keys"
if [[ -n "$NVIDIA_API_KEY" ]]; then
    echo "  $PASS NVIDIA_API_KEY exported"
    passes=$((passes+1))
    if curl -sf -o /dev/null --max-time 10 \
        -H "Authorization: Bearer $NVIDIA_API_KEY" \
        https://integrate.api.nvidia.com/v1/models; then
        echo "  $PASS NIM auth works (key valid)"
        passes=$((passes+1))
    else
        echo "  $FAIL NIM auth failed — verify key on build.nvidia.com"
        fails=$((fails+1))
    fi
else
    echo "  $FAIL NVIDIA_API_KEY not exported (required on stage)"
    fails=$((fails+1))
fi

if [[ -n "$NYT_API_KEY" ]]; then
    if curl -sf -o /dev/null --max-time 10 \
        "https://api.nytimes.com/svc/topstories/v2/technology.json?api-key=$NYT_API_KEY"; then
        echo "  $PASS NYT API key works"
        passes=$((passes+1))
    else
        echo "  $FAIL NYT API key set but call failed"
        fails=$((fails+1))
    fi
else
    note "NYT_API_KEY not set (optional — RSS still works)"
fi

section "Local tooling (for live demo on your laptop)"
check "node installed"            "command -v node"
check "claude CLI installed"      "command -v claude"
check "python3 installed"         "command -v python3"
check "curl installed"            "command -v curl"

section "Skills staged on your laptop (for live demo)"
check "skill #1 at ~/.claude/skills/" \
    "test -d \"$HOME/.claude/skills/calling-nemotron-nim\""
check "skill #2 at ~/.claude/skills/" \
    "test -d \"$HOME/.claude/skills/fetching-news-subscriptions\""

section "Summary"
echo "  Passed: $passes"
echo "  Failed: $fails"
echo
if [[ $fails -eq 0 ]]; then
    echo "  $PASS All checks green. You're stage-ready."
else
    echo "  $FAIL $fails check(s) failed. Fix before going on."
fi
echo "════════════════════════════════════════════"

exit $fails
