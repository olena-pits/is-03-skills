<!-- references/COMMON-ACTION-ERRORS.md -->

# Common Action Errors in Excalidraw

## perform() return value
- MUST return `{ elements, appState, captureUpdate }` or exactly `false`
- Returning `null`, `undefined`, or an object missing `captureUpdate` silently breaks the action
- Use `captureUpdate: CaptureUpdateAction.IMMEDIATELY` for permanent changes
- Use `captureUpdate: CaptureUpdateAction.EVENTUALLY` for changes that can be batched
- Use `captureUpdate: CaptureUpdateAction.NEVER` for preview/hover effects
- `CaptureUpdateAction` is imported from `@excalidraw/element`

## Element mutation
- Elements are immutable — NEVER mutate an element object directly
- Produce new elements via spread: `{ ...el, strokeColor: "#f00", version: el.version + 1 }`
- Or use `mutateElement(el, { strokeColor: "#f00" })` — handles `version`/`versionNonce` automatically
- Located in `packages/element/src/mutateElement.ts`

## Version and versionNonce
- Always increment `version` and randomize `versionNonce` when producing a new element version
- Without this, collaboration sync treats the change as not newer and drops it

## Action registration checklist
- Exported from `packages/excalidraw/actions/index.ts`
- Added to the array in `packages/excalidraw/actions/manager.tsx`
- Action `name` is unique — duplicate names silently shadow each other

## keyTest pitfalls
- Use `event[KEYS.CTRL_OR_CMD]` not `event.ctrlKey` for cross-platform shortcuts
- Some keys are intercepted by the browser (Cmd+W, Ctrl+T) and never reach the handler
- `KEYS` constants are defined in `packages/excalidraw/keys.ts`
