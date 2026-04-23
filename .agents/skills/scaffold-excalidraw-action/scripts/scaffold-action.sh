#!/usr/bin/env bash
# scaffold-action.sh <ActionName>
# Creates a new Excalidraw action file, test file, and prints next steps.
# Example: ./scaffold-action.sh DuplicateToLayer

set -euo pipefail

NAME="${1:-}"
if [[ -z "$NAME" ]]; then
  echo "Usage: $0 <ActionName>  (e.g. DuplicateToLayer)" >&2
  exit 1
fi

if [[ ! "$NAME" =~ ^[A-Z][A-Za-z0-9]*$ ]]; then
  echo "Error: ActionName must be PascalCase (e.g. DuplicateToLayer), got: ${NAME}" >&2
  exit 1
fi

# Derive file-safe lowercase name: "DuplicateToLayer" → "duplicateToLayer"
LOWER="$(echo "${NAME:0:1}" | tr '[:upper:]' '[:lower:]')${NAME:1}"
ACTION_FILE="packages/excalidraw/actions/action${NAME}.ts"
TEST_FILE="packages/excalidraw/actions/action${NAME}.test.ts"
INDEX_FILE="packages/excalidraw/actions/index.ts"

if ! REPO_ROOT="$(git rev-parse --show-toplevel 2>&1)"; then
  echo "Error: not inside a git repository (git rev-parse failed: ${REPO_ROOT})" >&2
  exit 1
fi
cd "$REPO_ROOT"

# ── action file ──────────────────────────────────────────────────────────────
if [[ -f "$ACTION_FILE" ]]; then
  echo "⚠️  $ACTION_FILE already exists, skipping." >&2
else
  cat > "$ACTION_FILE" <<TSEOF
import { CaptureUpdateAction } from "@excalidraw/element";
import { register } from "./register";

export const action${NAME} = register({
  name: "${LOWER}",
  label: "${NAME}",
  keywords: ["${LOWER}"],
  perform(elements, appState, _formData, _app) {
    // TODO: implement ${NAME}
    return {
      elements,
      appState,
      captureUpdate: CaptureUpdateAction.NEVER,
    };
  },
});
TSEOF
  echo "✅ Created $ACTION_FILE"
fi

# ── test file ─────────────────────────────────────────────────────────────────
if [[ -f "$TEST_FILE" ]]; then
  echo "⚠️  $TEST_FILE already exists, skipping." >&2
else
  cat > "$TEST_FILE" <<TSEOF
import { describe, it, expect } from "vitest";
import { CaptureUpdateAction } from "@excalidraw/element";
import { action${NAME} } from "./action${NAME}";

describe("action${NAME}", () => {
  it("returns elements and appState unchanged by default", () => {
    const elements = [] as any[];
    const appState = {} as any;
    const result = (action${NAME} as any).perform(elements, appState, null, null);
    expect(result.elements).toBe(elements);
    expect(result.appState).toBe(appState);
    expect(result.captureUpdate).toBe(CaptureUpdateAction.NEVER);
  });
});
TSEOF
  echo "✅ Created $TEST_FILE"
fi

# ── remind about manual steps ─────────────────────────────────────────────────
echo ""
echo "Next steps (manual):"
echo "  1. Export from $INDEX_FILE:"
echo "       export { action${NAME} } from \"./action${NAME}\";"
echo "  2. Register in packages/excalidraw/actions/manager.tsx"
echo "  3. Add keyboard shortcut in packages/excalidraw/keys.ts (optional)"
echo "  4. Run tests: yarn test:app -- --watch=false action${NAME}"
