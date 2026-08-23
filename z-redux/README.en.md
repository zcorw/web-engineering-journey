# z-redux (Redux Core Mechanisms Experiment)

[中文](./README.md)

> Original repository: [https://github.com/zcorw/z-redux](https://github.com/zcorw/z-redux)

## Overview

`z-redux` is an educational implementation of Redux's core mechanisms. It implements `createStore` and `combineReducers`, then uses React, React DOM, and React Redux to build a two-counter and text-input demo.

The code is useful for studying the basic flow of a state container, but it is not a production replacement for Redux.

## Implemented API

### `createStore(reducer)`

Returns a store with:

- `getState()` to read the current state;
- `dispatch(action)` to run the reducer and notify subscribers;
- `subscribe(listener)` to register a listener and return an unsubscribe function;
- `replaceReducer(nextReducer)` as an experimental reducer replacement.

### `combineReducers(reducers)`

Accepts an object of reducers and returns a reducer that combines their keyed state values.

## Installation and Build

```bash
yarn install
yarn build
```

Open `demo/index.html` after the build, or serve the repository through a static server:

```bash
python -m http.server 8080
```

Then visit `http://127.0.0.1:8080/demo/`.

## Project Structure

```text
z-redux/
├── src/
│   ├── creatStore.js       # Store implementation; original spelling retained
│   ├── combineReducers.js  # Reducer composition
│   └── index.js            # Public exports
├── demo/                   # React and React Redux demo
├── webpack.config.js
└── package.json
```

## Current Limitations

- `replaceReducer` calls `dispatch` with incorrect arguments and does not reliably replace reducers;
- calling an unsubscribe function twice may remove the last remaining listener;
- `dispatch` does not validate or return actions;
- changing subscriptions while listeners are being notified may be unstable;
- middleware, enhancers, observable support, and Redux-style checks are absent;
- there are no tests, lint command, or development-server script;
- dependencies are old and suitable only for an educational example.

## Possible Improvements

- Match Redux behavior for `replaceReducer` and listener snapshots;
- validate actions, reducers, and listeners;
- add unit tests for store lifecycle and edge cases;
- upgrade build dependencies and add lint, test, and development commands;
- separate the core implementation from the React demo.
