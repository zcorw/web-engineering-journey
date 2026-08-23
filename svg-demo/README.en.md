# svg-demo

[中文](./README.md)

> Original repository: [https://github.com/zcorw/svg-demo](https://github.com/zcorw/svg-demo)

## Overview

`svg-demo` is an SVG drawing example built with [SVG.js](https://svgjs.dev/). It renders text rules as rectangular nodes, a condition as a circular node, and connecting lines to visualize their relationships.

The project demonstrates how to:

- create and manipulate SVG elements with SVG.js;
- calculate bounding boxes for text and shapes dynamically;
- arrange nodes and draw connections based on their content;
- bundle browser-side JavaScript with Webpack and Babel.

## Tech Stack

- SVG.js 3
- JavaScript with ES Modules
- Webpack 5
- Babel 7
- ESLint 7 and Prettier 2

## Requirements

- Node.js 16 or later
- Yarn or npm

## Installation

With Yarn:

```bash
yarn install
```

Or with npm:

```bash
npm install
```

## Usage

Build the project:

```bash
yarn start
```

The current Webpack configuration runs in watch mode. After the build finishes, open `index.html` in a browser to view the example. Changes to the source code automatically regenerate the files in `dist`.

Run the code-quality checks:

```bash
yarn lint
```

## Project Structure

```text
svg-demo/
├── src/
│   └── main.js          # SVG node layout and drawing logic
├── dist/                # Webpack build output
├── index.html           # Demo entry page
├── webpack.config.js    # Webpack configuration
├── .eslintrc.js         # ESLint and Prettier configuration
└── package.json         # Dependencies and project scripts
```

## How the Example Works

The `Ploy` class in `src/main.js` accepts condition text and a list of rule strings. Its `build` method arranges the rule nodes, positions the condition node, and draws lines between them. Edit the Chinese strings at the end of the file to see how the SVG layout responds to different content.

## Known Limitations

- The canvas has a fixed size of `1000 × 800` and is not responsive;
- rules are arranged in one row and may overflow when the list grows;
- the project currently has no automated tests;
- the Webpack configuration uses the deprecated `eslint-loader` and can be migrated to `eslint-webpack-plugin`;
- the `Ploy` class requires at least one rule.

## Possible Improvements

- Size the canvas dynamically based on its container;
- add node wrapping, collision detection, and a more general layout algorithm;
- separate data from rendering and support loading rules from JSON;
- add unit tests and browser interaction tests;
- upgrade ESLint and replace `eslint-loader` with `eslint-webpack-plugin`.

## License

[MIT](./package.json)
