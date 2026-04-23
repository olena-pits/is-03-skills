---
name: working-with-excalidraw-elements
description: >-
  Create, mutate, and query Excalidraw canvas elements (shapes, text, arrows).
  Use when adding new element types or modifying element properties.
---

# Working with Excalidraw Elements

## When to use this skill
Use this skill when the user needs to create a new element type, mutate element properties, read element data, or understand how elements flow through the system.

## How to create elements
Use factory functions — never construct element objects by hand:

```ts
import { newElement, newTextElement, newLinearElement } from "@excalidraw/element";

const rect = newElement({
  type: "rectangle",
  x: 100, y: 100, width: 200, height: 150,
  strokeColor: "#000000",
  backgroundColor: "transparent",
});
```

## How to mutate elements
Elements are immutable. Produce new objects rather than mutating in place:

```ts
import { mutateElement } from "@excalidraw/element";
import { randomInteger } from "@excalidraw/common";

// In-place mutation (valid only inside actions or during render):
mutateElement(element, elementsMap, { strokeColor: "#ff0000" });

// Preferred in reducers — produce a new element:
const updated = {
  ...element,
  strokeColor: "#ff0000",
  version: element.version + 1,
  versionNonce: randomInteger(),
};
```

## How to query elements

```ts
import { getSelectedElements } from "@excalidraw/element";

const selected = getSelectedElements(elements, appState);
const nonDeleted = elements.filter((el) => !el.isDeleted);
```

## How to add a new element type
1. Add the type string to `packages/element/src/types.ts`
2. Add a factory function in `packages/element/src/newElement.ts`
3. Add a renderer case in `packages/excalidraw/renderer/renderElement.ts`
4. Add hit-testing in `packages/element/src/collision.ts`
5. Add serialization handling if the element has custom data

## Key rules
- Never mutate an element's `id` or `type` after creation
- Always increment `version` and randomize `versionNonce` on mutation
- `isDeleted: true` is a soft-delete — filter it out, never splice the array
- Coordinate space is canvas-local; use `sceneCoordsToViewportCoords` to convert
