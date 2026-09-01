# screen-interaction (Cross-window Position Synchronization)

[中文](./README.md)

> Original repository: [https://github.com/zcorw/screen-interaction](https://github.com/zcorw/screen-interaction)

## Overview

This project demonstrates positional synchronization between same-origin browser windows. The parent window continuously calculates the red block's screen coordinates and sends them through `BroadcastChannel`. The child window combines those coordinates with its own window position so that both blocks appear at approximately the same physical screen location.

## Running the Demo

Run the project through a local HTTP server so both windows have the same origin:

```bash
python -m http.server 8080
```

Visit `http://127.0.0.1:8080/` and click the button that opens the child window. Allow pop-ups if the browser blocks it. Move either window to observe how the red block is repositioned.

## How It Works

1. The parent opens the same page with a `#child` marker through `window.open()`;
2. both windows join a `BroadcastChannel` named `position_channel`;
3. every 30 milliseconds, the parent broadcasts the block's screen coordinates;
4. the child recalculates element coordinates from its `screenLeft`, `screenTop`, and browser frame size.

## Project Structure

```text
screen-interaction/
├── index.html  # Page, styles, and all communication logic
└── README.md
```

## Current Limitations

- Calculations depend on browser frame dimensions and vary by browser and OS;
- multi-monitor layouts, system scaling, and negative coordinates are not fully handled;
- the 30 ms polling loop continuously consumes CPU;
- channel cleanup after closing the child window is not implemented;
- the demo depends on `BroadcastChannel` and pop-up permission;
- nested CSS syntax may not work in older browsers.

## Possible Improvements

- Use `requestAnimationFrame` or event-driven updates to reduce polling;
- calibrate coordinates for multiple displays and scaling factors;
- provide a `postMessage` fallback;
- separate scripts and styles, and add capability checks and visible errors.
