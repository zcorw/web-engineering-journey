# CORS Test Cases

[中文](./README.md)

> Original repository: [https://github.com/zcorw/CORS-test](https://github.com/zcorw/CORS-test)

## Overview

This repository is a dependency-free Node.js demonstration of browser CORS behavior. It runs a client page on port 4000 and an API on port 3000, then provides successful and failing cases for simple requests, preflight requests, custom headers, and credentialed requests.

The examples intentionally return different CORS headers so the resulting browser errors can be inspected in DevTools.

## Quick Start

```bash
git clone https://github.com/zcorw/CORS-test.git
cd CORS-test
node server.js
```

Open `http://127.0.0.1:4000/`. The API is available at `http://127.0.0.1:3000/`.

No package installation is required because the demo uses Node.js core modules only.

## Cases

### Simple request without `Access-Control-Allow-Origin`

`GET /simple/fail` returns a normal response without an allow-origin header. The network request completes, but browser JavaScript cannot access the response.

### Successful simple request

`GET /simple/success` returns:

```http
Access-Control-Allow-Origin: *
```

The browser exposes the response to the client page.

### Successful preflight request

`POST /preflighted/success` uses JSON and therefore triggers an `OPTIONS` request. The server allows the method, header, and origin:

```http
Access-Control-Allow-Methods: GET, POST
Access-Control-Allow-Headers: content-type
Access-Control-Allow-Origin: *
```

The browser then sends the actual POST request.

### Failed preflight cases

- `/preflighted/fail` omits the required CORS response headers;
- `/preflighted/fail/field` does not allow the client-defined `x-field` header.

In both cases the browser blocks the actual request or prevents the response from being exposed.

## Credential and Cookie Cases

Credentialed CORS requests require `withCredentials = true` on the client and matching server response headers. A wildcard origin cannot be used with credentials.

Run the separate cookie demo:

```bash
node cookie.js
```

The original experiment maps `client.com` and `server.com` to `127.0.0.1` so cookies can use hostnames. Configure local DNS/hosts mapping or a development proxy, then access the client through `client.com` on port 4000.

The cases demonstrate:

- a matching explicit origin plus `Access-Control-Allow-Credentials: true`;
- failure when `Access-Control-Allow-Origin` is `*`;
- failure when `Access-Control-Allow-Credentials` is missing.

## Project Structure

```text
CORS-test/
├── server.js        # Simple and preflight cases
├── index.html       # Simple/preflight client
├── cookie.js        # Credentialed request server
├── cookie-index.html
└── response.js      # Small response-header helper
```

## Notes

- Run commands from the repository root because HTML files are read with relative paths;
- ports 3000 and 4000 must both be available;
- browser error wording can differ from the historical messages in the Chinese document;
- this is an educational server and does not implement production routing, security, or error handling.
