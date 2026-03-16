# filefirst

**File-first enterprise data foundation for the AI era.**

In the AI era, apps disappear, APIs disappear — AI operates files directly, humans review results. Enterprise data belongs to the organization, not to any platform.

filefirst gives AI "hands" to directly read and write enterprise data (calendars, documents, tasks) through open protocols.

## Architecture

```
filefirst/
├── protocol/       # CalDAV/WebDAV standard layer
│   ├── caldav/     # Calendar operations (RFC 4791)
│   └── webdav/     # Document operations (RFC 4918)
├── bridge/         # AI adapter layer
│   ├── core/       # Protocol abstraction & AI interface
│   └── adapters/   # Platform connectors (DingTalk, Feishu, etc.)
├── docs/           # Documentation
└── examples/       # Usage examples
```

## Philosophy

- **file-over-app**: Data lives in open formats, not locked in platforms
- **AI-native**: Built for AI agents to consume, not just humans
- **protocol-first**: Stand on CalDAV/WebDAV standards, don't reinvent

## Roadmap

### Phase 1: MVP
- CalDAV server (Radicale/Nextcloud integration)
- Google Calendar + Apple Calendar (native CalDAV)
- One domestic platform adapter (DingTalk or Feishu)

### Phase 2: Expansion
- WebDAV document layer
- More platform adapters
- AI bridge with natural language calendar/task operations

### Phase 3: Enterprise
- Multi-tenant hosting
- CRM/ERP connectors
- Compliance & audit layer

## License

MIT
