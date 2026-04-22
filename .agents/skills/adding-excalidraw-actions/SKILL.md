---
name: adding-excalidraw-actions
description: >-
  Add toolbar buttons, keyboard shortcuts, menu items, or any user-triggered
  operation that modifies app state or elements.
  Use when adding new actions to Excalidraw's action manager system.
---

# Adding Excalidraw Actions

## When to use this skill
Use this skill when the user needs to add a new user-triggered operation — toolbar button, context menu item, keyboard shortcut, or command palette entry — that reads or mutates `AppState` or `ExcalidrawElement[]`.

## How to create an action
1. Create the action file in `packages/excalidraw/actions/`
2. Define the action with `register()` from `../actionManager`
3. Export it from `packages/excalidraw/actions/index.ts`
4. Register it in `packages/excalidraw/actions/manager.ts`
5. Add a keyboard shortcut in `packages/excalidraw/keys.ts` (if needed)
6. Add a toolbar or menu entry in the relevant component (if needed)

## How to structure an action

```ts
import { CaptureUpdateAction } from "@excalidraw/element";
import { register } from "./register";
import { KEYS } from "../keys";

export const actionMyFeature = register({
  name: "myFeature",
  label: "My Feature",
  keywords: ["my", "feature"],
  icon: myIcon, // from packages/excalidraw/components/icons
  keyTest: (event) => event.key === KEYS.M && event[KEYS.CTRL_OR_CMD],
  perform(elements, appState, formData, app) {
    return {
      elements: [...elements],
      appState: { ...appState },
      captureUpdate: CaptureUpdateAction.IMMEDIATELY,
    };
  },
  contextItemLabel: "My Feature",
});
```

## Key rules
- `perform()` must return `{ elements, appState, captureUpdate }` or `false`
- Use `captureUpdate: CaptureUpdateAction.IMMEDIATELY` for permanent changes
- Use `captureUpdate: CaptureUpdateAction.NEVER` for preview/hover effects
- Never mutate elements or appState directly — always spread or use immer
- Icons live in `packages/excalidraw/components/icons.tsx`
- Use existing `KEYS` constants; add new ones to `keys.ts` if missing

## How to test
1. Create `packages/excalidraw/actions/actionMyFeature.test.ts`
2. Unit test the `perform()` function directly
3. Run: `yarn test:app -- --watch=false actionMyFeature`
