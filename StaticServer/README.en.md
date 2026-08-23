# Static Server with Range Requests

[中文](./readme.md)

> Original repository: [https://github.com/zcorw/StaticServer](https://github.com/zcorw/StaticServer)

## Overview

This repository is an educational static-file server built with Node.js core modules. It demonstrates file and directory handling, stream-based responses, byte ranges for resumable downloads, directory listings, and experimental gzip/deflate compression.

It is intended for studying Node.js HTTP and Range behavior, not for direct public production use.

## Quick Start

```bash
npm install
node index.js
```

The server listens on `127.0.0.1:8080` and serves the repository root by default. Visit `http://127.0.0.1:8080/` after it starts.

Edit the options passed to `Server` in `index.js` to change the port, hostname, or static root.

## Features

- Serve files with Node.js readable streams;
- list directories through a small custom template engine;
- parse a single `Range` request and return `206 Partial Content`;
- return `416` for some invalid ranges;
- select gzip or deflate from `Accept-Encoding`.

## Range Request Flow

For a resumable download, the client sends a header such as:

```http
Range: bytes=1000-1999
```

The server creates a stream for that interval and responds with metadata similar to:

```http
HTTP/1.1 206 Partial Content
Content-Range: bytes 1000-1999/5000
Content-Length: 1000
```

The implementation is intentionally small and does not cover the complete HTTP Range specification.

## Project Structure

```text
StaticServer/
├── index.js       # Creates and starts the server
├── server.js      # Routing, file streams, ranges, and compression
├── template.js    # Directory-list template replacement
├── list.html      # Directory-list template
└── package.json
```

## Current Limitations

- Paths are not fully normalized and checked against the configured root, so untrusted public access is unsafe;
- ordinary file requests also receive `206 Partial Content`, and Range parsing is incomplete;
- the response uses `Accept-Range` instead of the standard `Accept-Ranges` field;
- combining Range responses with gzip or deflate can make lengths and byte positions inconsistent;
- missing files return 500 instead of 404;
- synchronous file-system calls block the event loop;
- the template module modifies `String.prototype`;
- `npm test` is still the generated placeholder command.

## Possible Improvements

- Resolve and verify every request path remains under the static root;
- implement single-range semantics, `If-Range`, HEAD requests, and correct status codes;
- separate full compressed responses from partial responses;
- use asynchronous file APIs and handle stream errors;
- remove global prototype changes and HTML-escape directory entries;
- test path traversal, range boundaries, compression, and directory listings.
