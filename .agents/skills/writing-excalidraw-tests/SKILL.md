---
name: writing-excalidraw-tests
description: >-
  Write unit, integration, and snapshot tests using Vitest and React Testing Library.
  Use when adding or fixing tests for components, actions, utilities, or element logic.
---

# Writing Excalidraw Tests

## When to use this skill
Use this skill when the user needs to write, fix, or update tests anywhere in the Excalidraw monorepo — components, actions, element logic, or app-level flows.

## How to run tests

```bash
yarn test:update                              # run all tests, update snapshots
yarn test:app                                 # app + package tests, no snapshot update
yarn test:app -- --watch=false MyComponent    # single file, no watch
yarn test:typecheck                           # TypeScript only, no runtime
```

## How to write a component test

```tsx
import { render, screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { MyComponent } from "./MyComponent";

describe("MyComponent", () => {
  it("renders without crashing", () => {
    render(<MyComponent label="hello" />);
    expect(screen.getByText("hello")).toBeInTheDocument();
  });

  it("calls onChange when clicked", async () => {
    const onChange = vi.fn();
    render(<MyComponent label="click me" onChange={onChange} />);
    await userEvent.click(screen.getByRole("button"));
    expect(onChange).toHaveBeenCalledOnce();
  });
});
```

## How to write an action test

```ts
import { CaptureUpdateAction } from "@excalidraw/element";
import { actionMyFeature } from "./actionMyFeature";
import { makeAppState, makeElement } from "../tests/test-utils";

describe("actionMyFeature", () => {
  it("returns updated elements", () => {
    const elements = [makeElement("rectangle")];
    const appState = makeAppState();
    const result = actionMyFeature.perform(elements, appState, null, {} as any);
    expect(result).not.toBe(false);
    expect(result.captureUpdate).toBe(CaptureUpdateAction.IMMEDIATELY);
  });
});
```

## Where to place test files

| What you're testing | Test file location |
|---|---|
| Component in `packages/excalidraw/components/Foo.tsx` | `packages/excalidraw/components/Foo.test.tsx` |
| Action `packages/excalidraw/actions/actionFoo.ts` | `packages/excalidraw/actions/actionFoo.test.ts` |
| Element util `packages/element/src/foo.ts` | `packages/element/src/foo.test.ts` |
| App-level flow | `excalidraw-app/__tests__/` |

## Key rules
- Use `vi.fn()` for mocks, `vi.spyOn()` to watch real implementations
- Prefer `userEvent` over `fireEvent` for realistic interaction simulation
- Clean up after tests that mutate global state with `afterEach`/`vi.restoreAllMocks()`
- Snapshots live in `__snapshots__/` — update with `yarn test:update` and review the diff
- Test observable behavior, not implementation details
