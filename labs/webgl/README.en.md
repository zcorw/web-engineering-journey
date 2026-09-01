# webgl (WebGL Programming Guide Exercises)

[中文](./README.md)

> Original repository: [https://github.com/zcorw/webgl](https://github.com/zcorw/webgl)

## Overview

This repository contains exercises based on the Chinese edition of *WebGL Programming Guide*. The helper libraries in `lib/` come from the book's examples. Chapter folders cover points, primitives, 2D transforms, vertex colors, and fragment-shader effects.

There is no build step. The examples use plain JavaScript, GLSL, and HTML Canvas.

## Running the Examples

Use a local static file server:

```bash
python -m http.server 8080
```

Then open an individual example, such as:

```text
http://127.0.0.1:8080/ch02/click.html
```

Use a modern desktop browser with WebGL support. The original project was primarily tested in Chrome.

## Examples

### ch02: WebGL Basics

- `click.html`: click the canvas to draw points with random sizes and colors.

### ch03: Primitives and 2D Transforms

- `drawType.html`: demonstrates several `gl.drawArrays` modes;
- `translated.html`: translates a triangle;
- `rotate.js`: rotation experiment;
- `zoom.js`: scaling experiment;
- `init.js`: shared exercise code for buffers and vertex attributes.

### ch05: Color and Fragment Effects

- `wavyLine.html`: renders a gradient-colored wavy line;
- `bubble.html`: draws a circular bubble with `gl_PointCoord` in a fragment shader.

## Project Structure

```text
webgl/
├── ch02/  # Points and basic drawing
├── ch03/  # Primitives and transforms
├── ch05/  # Colors and fragment effects
├── lib/   # Utility libraries supplied with the book
└── package.json
```

## Current Limitations

- Examples are separate pages with no central navigation;
- some scripts use older global-variable patterns;
- shader source is embedded in JavaScript;
- there is no error panel, performance instrumentation, or automated test suite;
- `package.json` contains metadata only and no runnable scripts.

## Possible Improvements

- Add an example index and expected-result screenshots;
- extract shader loading, context setup, and error handling;
- standardize modules and code style and add linting;
- add WebGL capability checks, context-loss handling, and basic rendering tests.

## License

[MIT](./package.json)
