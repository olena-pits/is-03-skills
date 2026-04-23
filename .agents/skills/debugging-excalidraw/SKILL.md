---
name: debugging-excalidraw
description: >-
  Diagnose and fix bugs in rendering, AppState, actions, and element mutation.
  Use when the user reports unexpected behavior, a broken visual, or a failing test.
---

# Debugging Excalidraw

## When to use this skill
Use this skill when the user needs to track down a bug in canvas rendering, AppState, actions, element mutation, or failing tests.

## How to diagnose a bug
1. Identify the layer — render bug, state bug, or data bug?
2. Reproduce minimally — isolate the element type, action, or state transition that triggers it
3. Check element invariants — `version` incremented, `versionNonce` randomized, `id` unchanged
4. Check the action return value — `perform()` must return `{ elements, appState, captureUpdate }` or `false`; `captureUpdate` must be a `CaptureUpdateAction` enum value (e.g. `CaptureUpdateAction.IMMEDIATELY` or `CaptureUpdateAction.NEVER`)

## How to run diagnostic commands

```bash
yarn test:typecheck                        # catch type errors first
yarn test:app -- --watch=false <file>      # run a specific test file
yarn fix                                   # auto-fix lint/format issues
```

## Where to look next

For AppState fields and what they control, see [AppState field reference](references/APPSTATE-FIELDS.md).

For how shapes reach the canvas — coordinate systems, z-order, blank canvas causes — see [the render pipeline guide](references/RENDER-PIPELINE.md).

For recurring action bugs — wrong return shape, mutation, version drift, registration — see [the common action errors guide](references/COMMON-ACTION-ERRORS.md).

## Key rules
- Never mutate element `id` or `type` — these are identity fields
- Always increment `version` and randomize `versionNonce` on mutation
- `isDeleted: true` is a soft-delete — never splice, always filter
- `captureUpdate: CaptureUpdateAction.NEVER` for ephemeral preview updates; `CaptureUpdateAction.IMMEDIATELY` for permanent changes
- State flows one way: action → AppState/elements → renderer — don't bypass this
