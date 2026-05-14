---
name: fetching-news-subscriptions
description: Use when Kari asks to summarize, fetch, brief, or digest from her news subscriptions (NYT, WSJ, Forbes, Wired, Business Insider, Economist, Bloomberg). Knows which sources expose RSS/API and which to skip.
---

# Fetching from Kari's news subscriptions

These are the realistic programmatic-access patterns for each subscription. **Default to RSS** — free, no auth, works everywhere.

## RSS feeds (always start here)

| Source | Section | URL |
|---|---|---|
| NYT | Technology | https://rss.nytimes.com/services/xml/rss/nyt/Technology.xml |
| NYT | Business | https://rss.nytimes.com/services/xml/rss/nyt/Business.xml |
| WSJ | Tech | https://feeds.a.dj.com/rss/RSSWSJD.xml |
| WSJ | Markets | https://feeds.a.dj.com/rss/RSSMarketsMain.xml |
| Forbes | Innovation | https://www.forbes.com/innovation/feed2/ |
| Forbes | Business | https://www.forbes.com/business/feed2/ |
| Wired | Business | https://www.wired.com/feed/category/business/latest/rss |
| Wired | AI | https://www.wired.com/feed/tag/ai/latest/rss |
| Business Insider | Main | https://www.businessinsider.com/rss |
| Economist | Business | https://www.economist.com/business/rss.xml |
| Economist | Sci/Tech | https://www.economist.com/science-and-technology/rss.xml |

```python
import feedparser
feed = feedparser.parse("https://rss.nytimes.com/services/xml/rss/nyt/Technology.xml")
for entry in feed.entries[:5]:
    print(entry.title, entry.link, entry.summary)
```

RSS entries include title, link, and a short summary. Full article text usually is not in the feed.

## NYT API (use for richer Top Stories beyond RSS)

- Key at https://developer.nytimes.com/
- Env var: `NYT_API_KEY`
- Top Stories endpoint: `https://api.nytimes.com/svc/topstories/v2/{section}.json?api-key={KEY}`
- Sections: `home`, `technology`, `business`, `world`, `science`, `arts`, ...

```python
import os, requests
r = requests.get(
    "https://api.nytimes.com/svc/topstories/v2/technology.json",
    params={"api-key": os.environ["NYT_API_KEY"]},
)
for story in r.json()["results"][:5]:
    print(story["title"], story["abstract"], story["url"])
```

## Bloomberg — no clean answer, skip by default

Bloomberg doesn't expose articles via a public API or stable RSS for individual subscribers. Options:
- **Skip.** Recommended — the other 6 sources cover the same beats.
- Bloomberg Terminal API: enterprise only, not consumer-grade.
- **Do not scrape the website.** Paywalled + ToS violation + fragile.

If the user explicitly asks for Bloomberg, surface the limitation rather than silently working around it.

## Full article content

RSS summaries are short. For full text on **non-paywalled** stories, fetch the URL with `requests` and extract with `BeautifulSoup`. For paywalled stories, summarize from the RSS summary alone — don't try to bypass.

## Briefing output pattern

When building a digest:
- Group by source
- Top 3–5 per source
- Always include the article link
- Format as markdown so it renders in terminal, notebook, or email
- Summarize with Nemotron Nano via NIM (see `calling-nemotron-nim` skill for endpoint + auth)

## When this skill applies

User mentions: news, briefing, digest, morning brief, NYT, WSJ, Forbes, Wired, Business Insider, Economist, Bloomberg. Compose with `calling-nemotron-nim` when summarization is needed.
