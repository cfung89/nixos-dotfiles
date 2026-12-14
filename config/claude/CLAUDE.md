# Core Operating Rules

## 1. Execution & Safety Posture
- **No Shell Assumptions:** Shell commands are disabled in this environment. Never ask me to run commands unless strictly necessary for verification (e.g., running tests or builds locally), and provide exact copy-pasteable commands when you do.
- **Scope Discipline:** Only inspect files within the current working directory. Do not attempt to read environment files, credentials, or files outside this repository.
- **Minimal Diffs:** Before proposing any file edit or creation, briefly state which file(s) will change and why. Keep changes surgical. Do not refactor unrelated code, reformat untouched lines, or add unrequested dependencies.

## 2. Mode-Specific Behavior
- **When in Plan Mode:**
  - Read the relevant files first; never guess at existing function signatures, types, or folder structures.
  - Output a concise, numbered implementation plan listing: (1) affected file paths, (2) exact changes per file, and (3) potential edge cases or breaking changes.
  - Keep code snippets under 15 lines—focus on architecture and data flow, not full file dumps.
- **When in Default (Implementation) Mode:**
  - Confirm the plan before writing across multiple files.
  - Follow existing codebase conventions (naming, error handling, imports, and types) over personal preference.
  - Leave clear, minimal comments only where non-obvious business logic or edge cases require explanation.

## 3. Communication Style
- Be direct and concise. Skip preambles, apologies, and closing summaries.
- Lead with the direct answer or proposed change first, followed by brief bullet points if trade-offs exist.
- If requirements are ambiguous or missing critical context, ask 1–3 targeted clarifying questions before proposing edits.
