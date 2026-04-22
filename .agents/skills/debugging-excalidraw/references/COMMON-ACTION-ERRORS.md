<!-- references/COMMON-ACTION-ERRORS.md -->

# Common Action Errors in Excalidraw

## perform() return value
- MUST return `{ elements, appState, commitToHistory }` or exactly `false`
- Returning `null`, `undefined`, or an object missing `commitToHistory` silently breaks the action
- Use `commitToHistory: true` for permanent changes, `false` for preview/hover effects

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
- Added to the array in `packages/excalidraw/actions/manager.ts`
- Action `name` is unique — duplicate names silently shadow each other

## keyTest pitfalls
- Use `event[KEYS.CTRL_OR_CMD]` not `event.ctrlKey` for cross-platform shortcuts
- Some keys are intercepted by the browser (Cmd+W, Ctrl+T) and never reach the handler
- `KEYS` constants are defined in `packages/excalidraw/keys.ts`
