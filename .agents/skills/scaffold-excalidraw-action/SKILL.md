---
name: scaffold-excalidraw-action
description: >-
  Generate action boilerplate — action file and test file — by running a script.
  Use when the user wants a new Excalidraw action scaffolded automatically.
---

# Scaffold Excalidraw Action

## When to use this skill

Use this skill when the user wants to create a new Excalidraw action and wants the boilerplate files generated for them rather than written by hand.

## How to scaffold an action

Run the scaffold script with the PascalCase action name:

```bash
bash .agents/skills/scaffold-excalidraw-action/scripts/scaffold-action.sh <ActionName>
```

Example:

```bash
bash .agents/skills/scaffold-excalidraw-action/scripts/scaffold-action.sh DuplicateToLayer
```

The script creates:

- `packages/excalidraw/actions/action<Name>.ts` — action stub with `register()` and `perform()`
- `packages/excalidraw/actions/action<Name>.test.ts` — minimal Vitest test

## How to finish the action after scaffolding

Complete the manual steps printed by the script:

1. Export from `packages/excalidraw/actions/index.ts`:

   ```ts
   export { actionDuplicateToLayer } from "./actionDuplicateToLayer";
   ```

2. Register in `packages/excalidraw/actions/manager.tsx`
3. Implement the `perform()` body in the generated file
4. Add a keyboard shortcut in `packages/excalidraw/keys.ts` (optional)
5. Run tests to verify: `yarn test:app -- --watch=false action<Name>`

## Key rules

- Action names must be unique across `packages/excalidraw/actions/`
- `perform()` must return `{ elements, appState, captureUpdate }` or `false`
- Never mutate `elements` or `appState` directly — always spread
- See the `adding-excalidraw-actions` skill for full action authoring guidance
