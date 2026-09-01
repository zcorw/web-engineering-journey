# spider-demo (Scheduled Scraping and Download Experiment)

[中文](./README.md)

> Original repository: [https://github.com/zcorw/spider-demo](https://github.com/zcorw/spider-demo)

## Overview

This is a Node.js crawler experiment for one specific forum layout. It filters configured shows on an entry page, visits detail pages, finds new Torrent attachments, downloads them, updates attachment IDs in YAML, and reports status through a DingTalk bot. A separate scheduled task submits local Torrent files to aria2 through JSON-RPC.

The implementation is tightly coupled to the target site's DOM, title format, and attachment URL pattern. It is not a general-purpose crawler.

## Requirements

- Node.js 14 or later
- Yarn or npm
- An accessible aria2 JSON-RPC service when submitting downloads
- A DingTalk bot webhook when notifications are enabled

## Install Dependencies

```bash
yarn install
```

## Configuration

Create the Git-ignored `target.yml` in the project root:

```yaml
host: https://example.com/
url: https://example.com/list-page
list:
  - name: Example Show
    group: Example Release Group
    id: "0"
```

- `host`: base URL used to expand relative detail and attachment links;
- `url`: crawler entry page;
- `list[].name`: show name expected in page titles;
- `list[].group`: release group expected on the detail page;
- `list[].id`: last processed attachment ID, updated when a new item is found.

Create a `.env` file:

```dotenv
ARIA_URL=http://127.0.0.1:6800
ARIA_TOKEN=token:your-secret
DING_URL=https://example.invalid/your-webhook
```

Never commit real tokens or webhook URLs.

## Usage

Run one crawl:

```bash
node -e "require('./index')()"
```

Start the scheduler:

```bash
node crontab.js
```

The current schedule crawls at minute 15 of every hour and submits files from `torrent/` to aria2 daily at 01:00.

Submit existing Torrent files only:

```bash
node exec.js
```

## Files

```text
spider-demo/
├── index.js         # Crawling, filtering, and Torrent download
├── crontab.js       # Scheduled jobs
├── downloadFile.js  # Torrent traversal and aria2 submission
├── aria.js          # aria2 JSON-RPC calls
├── sendMessage.js   # DingTalk notifications
├── exec.js          # Manual download submission
└── target.yml       # Local target configuration; not tracked
```

## Current Limitations and Risks

- Selectors and regular expressions are tied to one site and can break after a redesign;
- synchronous file APIs are used, and error handling and retries are incomplete;
- `downloadFile.js` clears local Torrent files immediately after submitting tasks;
- the aria2 destination is fixed at `/downloads/animes`;
- robots rules, rate limits, authorization, and copyright compliance are not enforced;
- tests, structured logs, task locks, and duplicate-run protection are missing.

Only access and save content you are authorized to use, and follow site rules and applicable law.

## Possible Improvements

- Move selectors, attachment patterns, and destination paths into configuration;
- archive Torrent files only after aria2 accepts each task;
- add throttling, timeouts, retries, deduplication, and a failure queue;
- validate YAML and environment variables with schemas;
- test parsers and scheduling logic.

## License

[MIT](./package.json)
