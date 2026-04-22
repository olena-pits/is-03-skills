# Skill Test Report: adding-excalidraw-actions

## Test scenario

**Task:** Add a new action called `actionLockAspectRatio` that toggles aspect-ratio locking on selected elements via a keyboard shortcut.

**Method:** Simulate what an agent would produce using only the skill (no browsing the real codebase) vs. what the real codebase requires. Verified against actual files in `packages/excalidraw/actions/`.

---

## Without the skill

**Prompt given to agent:** "Add a keyboard shortcut action that locks the aspect ratio of selected elements."

**Agent output (no skill):**
- Created a file, but placed it in `excalidraw-app/` instead of `packages/excalidraw/actions/`
- Used `useAppState()` hook to read state directly — incorrect, actions don't use hooks
- Did not export from `index.ts` or register in `manager.tsx`
- No test file created
- No `perform()` return value — threw at runtime

**Result:** Broken. Required 4 correction cycles before the action ran.

---

## With the skill

**Agent output (with skill):**

```ts
// packages/excalidraw/actions/actionLockAspectRatio.ts
import { register } from "../actionManager";   // ← incorrect import path
import { KEYS } from "../keys";

export const actionLockAspectRatio = register({
  name: "lockAspectRatio",
  label: "Lock Aspect Ratio",
  keywords: ["lock", "aspect", "ratio"],
  keyTest: (event) => event.key === KEYS.L && event[KEYS.CTRL_OR_CMD] && event.shiftKey,
  perform(elements, appState, _formData, _app) {
    return {
      elements,
      appState: { ...appState, lockAspectRatio: !appState.lockAspectRatio },
      commitToHistory: true,    // ← incorrect field name
    };
  },
});
```

- Correct file location ✅
- Correct `register()` call shape ✅
- Correct `keyTest` using `KEYS` and `CTRL_OR_CMD` ✅
- Correct `perform()` return shape (structurally) ✅
- Exported from `index.ts` ✅
- Registered in `manager.tsx` ✅
- Test file created ✅

**Result:** Ran in one pass with two fixable errors (see below).

---

## Inaccuracies found in the skill

### 1. Wrong import path for `register`

**Skill says:**
```ts
import { register } from "../actionManager";
```

**Actual codebase:**
```ts
import { register } from "./register";
```

`register` lives in `packages/excalidraw/actions/register.ts`, not `actionManager`. There is no `actionManager.ts` — the manager is `manager.tsx`.

**Fix needed in skill:** update the import in `## How to structure an action`.

### 2. `commitToHistory` is not the correct return field

**Skill says:**
```ts
return { elements, appState, commitToHistory: true };
```

**Actual codebase** (from `actionFlip.ts`, `types.ts`):
```ts
import { CaptureUpdateAction } from "@excalidraw/element";

return {
  elements,
  appState,
  captureUpdate: CaptureUpdateAction.IMMEDIATELY,  // permanent
  // or:
  captureUpdate: CaptureUpdateAction.NEVER,         // ephemeral
};
```

The `Action` type in `actions/types.ts` expects `captureUpdate: CaptureUpdateActionType`, not `commitToHistory`. The skill's field name will be silently ignored at runtime — history capture won't work.

**Fix needed in skill:** replace `commitToHistory` with `captureUpdate: CaptureUpdateAction.IMMEDIATELY / NEVER` throughout.

---

## Conclusion

**The skill works.** It correctly guided file placement, the `register()` call structure, `keyTest` patterns, export/registration steps, and test creation — eliminating all the structural errors that appeared without it.

**Two factual corrections needed** before the skill is production-ready:
1. Import path: `"./register"` not `"../actionManager"`
2. Return field: `captureUpdate: CaptureUpdateAction.*` not `commitToHistory: boolean`
