# Web Engineering Labs

[中文](./README.md)

## About This Repository

This repository brings together small experiments created while learning web front-end development, Node.js, browser APIs, networking protocols, and graphics technologies.

The projects were primarily used to test ideas, understand lower-level behavior, and record different stages of the learning process. Their code style, dependency age, and completeness vary. Some intentionally preserve historical implementations, spelling, and known issues. This repository should therefore be treated as a learning record and collection of technical experiments, not as a production-ready software suite.

## Projects

| Project | Experiment | Original repository |
| --- | --- | --- |
| [`avater-cutter`](./avater-cutter/) | Canvas image dragging, scaling, rotation, and crop-mask experiment. | [zcorw/avater-cutter](https://github.com/zcorw/avater-cutter) |
| [`backScroll`](./backScroll/) | jQuery infinite scrolling and page-state restoration experiments. | [zcorw/backScroll](https://github.com/zcorw/backScroll) |
| [`Browser-unload-resquest`](./Browser-unload-resquest/) | Beacon, Fetch keepalive, and synchronous requests during page exit. | [zcorw/Browser-unload-resquest](https://github.com/zcorw/Browser-unload-resquest) |
| [`CORS-test`](./CORS-test/) | Simple, preflighted, and credentialed CORS request cases. | [zcorw/CORS-test](https://github.com/zcorw/CORS-test) |
| [`screen-interaction`](./screen-interaction/) | Cross-window screen-position synchronization with BroadcastChannel. | [zcorw/screen-interaction](https://github.com/zcorw/screen-interaction) |
| [`spider-demo`](./spider-demo/) | Site-specific scraping, Torrent downloads, aria2 scheduling, and notifications. | [zcorw/spider-demo](https://github.com/zcorw/spider-demo) |
| [`StaticServer`](./StaticServer/) | Node.js file streams, directory listings, and HTTP Range requests. | [zcorw/StaticServer](https://github.com/zcorw/StaticServer) |
| [`svg-demo`](./svg-demo/) | SVG.js rule nodes, condition nodes, and connecting lines. | [zcorw/svg-demo](https://github.com/zcorw/svg-demo) |
| [`webgl`](./webgl/) | Points, primitives, transforms, and shaders from WebGL study exercises. | [zcorw/webgl](https://github.com/zcorw/webgl) |
| [`wesocket-demo`](./wesocket-demo/) | WebSocket client, server, and heartbeat behavior with `ws`. | [zcorw/wesocket-demo](https://github.com/zcorw/wesocket-demo) |
| [`z-redux`](./z-redux/) | Hand-written `createStore` and `combineReducers` for studying Redux internals. | [zcorw/z-redux](https://github.com/zcorw/z-redux) |

## Usage

Projects are independent and there is no root-level installation or build command. Enter a project directory, read its `README.md`, and follow its own requirements and commands.

For example:

```bash
cd svg-demo
yarn install
yarn start
```

For browser experiments without a build step, use any static file server:

```bash
python -m http.server 8080
```

## Known Characteristics

Because these projects span different learning stages, they may contain:

- old dependencies and toolchains;
- APIs or compatibility techniques whose surrounding ecosystem has changed;
- missing tests, error handling, or production security measures;
- assumptions tied to a specific website, browser, or runtime;
- historical spelling in repository and file names.

See each project README for detailed limitations and possible improvements.

## License

Each project retains the license or package metadata declared in its own directory. A project without an explicit license does not automatically receive new licensing terms merely by being included in this repository.
