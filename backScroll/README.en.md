# backScroll

[中文](./README.md)

> Original repository: [https://github.com/zcorw/backScroll](https://github.com/zcorw/backScroll)

## Overview

`backScroll` is a legacy jQuery infinite-scroll plugin. It watches the document scroll position, requests the next page through AJAX near the bottom, appends returned content, and tracks loading and completion state.

The repository also contains an unfinished `wechatBack` experiment for restoring list markup, the active tab, and scroll position through `sessionStorage` after browser navigation.

## Quick Start

Create a wrapper and a child container for loaded items:

```html
<div id="page">
  <ul></ul>
  <div class="infinite-scroll">Loading…</div>
</div>
```

Load jQuery and the built plugin:

```html
<script src="jquery.min.js"></script>
<script src="dist/back-scroll.min.js"></script>
```

Initialize it with a required request URL:

```js
$('#page').backScroll({
  action: '/get_data/',
  data: { cid: 1 }
});
```

## Options

| Option | Default | Description |
| --- | --- | --- |
| `container` | `ul` | Child selector that receives loaded content. |
| `type` | `post` | AJAX request method. |
| `action` | `null` | Request URL; required. |
| `data` | `{}` | Request parameters. |
| `pageKey` | `page` | Parameter used for the internal page number. |
| `heightOffset` | `10` | Distance from the page bottom that triggers loading. |
| `contentLoad` | `null` | Converts JSON into HTML; `null` treats the response as HTML. |
| `beforeLoad` | empty function | Runs before each request. |
| `afterLoad` | empty function | Receives the jQuery objects appended by the request. |
| `overLoad` | returns `false` | Return `true` when no more pages remain. |

## Methods

```js
$('#page').backScroll('stop');
$('#page').backScroll('firstload');
$('#page').backScroll('option', options);
```

These methods stop scroll loading, trigger the first load manually, and update options respectively.

## Demo and Build

Open `demo/index.html` directly or through a static file server.

Rebuild the minified file with:

```bash
npm install
npx grunt
```

The output is written to `dist/back-scroll.min.js`.

## Current Limitations

- The plugin targets an older jQuery/Zepto ecosystem;
- request errors, cancellation, retries, and concurrent requests are not covered;
- `src/wechatBack.js` is not fully integrated with the main plugin;
- automated tests and modern module tooling are missing;
- the option-update method, state restoration, and edge cases should be reviewed before production use.

## License

[MIT](./LICENSE)
