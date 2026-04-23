<!-- references/APPSTATE-FIELDS.md -->

# AppState Fields in Excalidraw

## Definition
- Defined in `packages/excalidraw/types.ts` — `AppState` interface
- Single source of truth for all UI, tool, and viewport state

## Tool / mode fields
- `activeTool` — currently selected tool (`{ type: "rectangle" | "selection" | ... }`)
- `editingTextElement` — text element being edited in-place, or `null`
- `resizingElement` — element currently being resized, or `null`
- `isResizing` — `boolean`, true while a resize handle is being dragged
- `isRotating` — `boolean`, true while a rotation handle is being dragged

## Selection fields
- `selectedElementIds` — `Record<string, boolean>` map of selected element IDs
- `selectedGroupIds` — `Record<string, boolean>` map of selected group IDs
- `editingGroupId` — group currently entered for in-group editing, or `null`

## Viewport fields
- `scrollX` / `scrollY` — canvas scroll offset in scene coordinates
- `zoom` — `{ value: NormalizedZoomValue }`, range 0.1–30
- `width` / `height` — canvas container size in CSS px

## Common mistakes
- Changing `scrollX`/`scrollY` accidentally causes a viewport jump
- `selectedElementIds` keys must match element `id` exactly — typos silently break selection
- Spreading `appState` but overriding the wrong field leaves stale state behind
