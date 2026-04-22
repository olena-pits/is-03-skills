<!-- references/RENDER-PIPELINE.md -->

# Render Pipeline in Excalidraw

## Overview
- Excalidraw renders to `<canvas>` using a custom 2D engine, not React DOM
- Entry point: `packages/excalidraw/renderer/renderScene.ts`
- Re-renders are triggered by React state changes via `requestAnimationFrame`

## Key files
- `packages/excalidraw/renderer/renderScene.ts` — orchestrates a full frame render
- `packages/excalidraw/renderer/renderElement.ts` — dispatches per element type
- `packages/excalidraw/renderer/helpers.ts` — coordinate transforms, clipping
- `packages/excalidraw/scene/export.ts` — separate path for SVG/PNG export

## Coordinate systems
- Scene coords — absolute canvas position, independent of zoom/scroll
- Viewport coords — CSS pixels on screen; convert with `sceneCoordsToViewportCoords`
- Client coords — browser event coordinates; convert with `viewportCoordsToSceneCoords`
- Most element `x`/`y` values are in scene coords

## Common render bugs
- Shape not appearing — check `isDeleted`, `opacity: 0`, zero `width`/`height`
- Shape in wrong position — check coordinate system mismatch or drifted `scrollX`/`scrollY`
- Canvas blank after state change — `elements` or `appState` was mutated in place; React did not detect a change
- Export differs from canvas — export uses `scene/export.ts`, not `renderScene`; fonts must be embedded
