# avater-cutter (Canvas Image Cropping Experiment)

[中文](./ReadMe.md)

> Original repository: [https://github.com/zcorw/avater-cutter](https://github.com/zcorw/avater-cutter)

## Overview

This repository is a browser-native Canvas image editing prototype. A user can select a local image and then drag, scale, or rotate it inside a fixed canvas. A second canvas renders a mask that marks the intended crop area.

> The repository keeps the original name `avater-cutter`; the usual English spelling is `avatar`.

## Implemented Features

- Preview a local image with `FileReader`;
- fit landscape or portrait images proportionally into a `500 × 500` canvas;
- drag the image with a mouse;
- zoom with buttons or the mouse wheel;
- rotate left or right by 90 degrees;
- render a translucent crop mask on a second canvas.

## Usage

There is no build step or third-party runtime dependency. Open `index.html` in a modern desktop browser and select a local image.

You can also use any static file server, for example:

```bash
python -m http.server 8080
```

Then visit `http://127.0.0.1:8080/`.

## Project Structure

```text
avater-cutter/
├── index.html    # Page markup, styles, and file selection
├── index.js      # Canvas rendering and image transforms
└── package.json  # Project metadata
```

## Current Limitations

- The project previews edits but does not export the masked area;
- the crop box is fixed at `165 × 50` and cannot be resized;
- zooming has no minimum or maximum bounds;
- image boundaries are not constrained after rotation;
- interaction is mouse-only, with no touch or gesture support;
- the interface is still a functional prototype.

## Possible Improvements

- Export the actual crop with `canvas.toBlob()`;
- make crop size, aspect ratio, and output resolution configurable;
- add zoom limits and image boundary constraints;
- use Pointer Events for both mouse and touch input;
- separate state, rendering, and event handling, then add automated tests.

## License

[MIT](./package.json)
