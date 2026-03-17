# filefirst

> Enterprise data infrastructure for the AGI era.
> Apps will disappear. APIs will disappear. AI reads and writes files directly.

**Result as Service** — AI operates on open-format data, humans see outcomes.

---

## The Shift

| | SaaS Era | AGI Era |
|---|---|---|
| Data lives in | Vendor cloud | Your storage |
| Primary user | Human via UI | AI agent |
| Integration | API (brittle) | File protocol (durable) |
| Portability | Export/import | Always yours |
| Privacy | Trust vendor | Self-hosted |

## Why filefirst

Enterprise tools lock your calendar, documents, and tasks inside proprietary formats. When the product changes or the vendor disappears, your data is hostage.

filefirst flips the model:

- **File over App** — data belongs to your org, not any platform
- **AI-native** — the primary consumer of data is an AI agent, not a human clicking a UI
- **Self-hosted** — nothing leaves your private environment
- **Open protocol** — CalDAV (calendar) + WebDAV (documents) + Markdown (content)

---

## Architecture

```
┌─────────────────────────────────────────┐
│              AI Agent                   │
│  (reads/writes via Function Calls)      │
└──────────────┬──────────────────────────┘
               │
┌──────────────▼──────────────────────────┐
│           bridge/                       │
│  caldav_reader.py  webdav_writer.py     │
│  task_sync.py      example_agent.py     │
└──────────────┬──────────────────────────┘
               │  CalDAV / WebDAV
┌──────────────▼──────────────────────────┐
│         Storage Layer                   │
│         (Nextcloud via Docker)          │
└─────────────────────────────────────────┘
```

---

## Quick Start (3 steps)

**1. Clone and configure**
```bash
git clone https://github.com/eric-wei-ai/filefirst.git
cd filefirst
cp .env.example .env
```

**2. Launch**
```bash
docker compose up -d
```

**3. Verify**
```bash
bash scripts/setup.sh
```

---

## AI Integration

```python
from bridge.caldav_reader import CalDAVReader

reader = CalDAVReader(url="http://localhost:8080/remote.php/dav/", username="admin", password="changeme")
events = reader.get_events(calendar="work", date_from="2024-01-01", date_to="2024-01-31")
```

```python
from bridge.webdav_writer import WebDAVWriter

writer = WebDAVWriter(url="http://localhost:8080/remote.php/webdav/", username="admin", password="changeme")
writer.put("reports/summary.md", "# Summary\n\n...")
```

---

## vs. Existing Tools

| Dimension | Enterprise Messaging Suites | SaaS Doc Platforms | **filefirst** |
|---|---|---|---|
| Data ownership | Vendor | Vendor | **You** |
| AI access | Proprietary API | Proprietary API | **Open protocol** |
| Self-hosted | Partial / paid | Rare | **Yes, default** |
| Format | Proprietary | Proprietary | **CalDAV / WebDAV / Markdown** |
| Primary user | Human | Human | **AI agent** |

---

## Roadmap

- [ ] MCP server adapter
- [ ] Task sync (CalDAV VTODO ↔ agent task queue)
- [ ] Multi-tenant namespace isolation

---

## Philosophy

> "The best interface for AI is no interface."

---

## License

MIT
