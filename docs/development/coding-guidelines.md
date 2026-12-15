---
title: Coding Guidelines
description: Practical guidelines for developing Cloud Giant with React and Vite.
icon: lucide/file-code
---

# Coding Guidelines

Cloud Giant is a single-player React and Vite game that runs entirely in the player's browser. It is offered as a progressive web app (PWA) and must be fully playable offline after its initial online setup. Favor clear, maintainable code and introduce tools or abstractions when they solve a real problem.

## Code Organization

- Group related UI, game logic, and tests by feature. Keep shared code genuinely reusable.
- Separate game rules and calculations from React components so they can be understood and tested independently.
- Use descriptive names and small, focused functions. Comment on intent or non-obvious decisions, not what the code already says.
- Follow the repository's Prettier configuration: two-space indentation, single quotes, and semicolons.

## React

- Use function components and follow the [Rules of React](https://react.dev/reference/rules). Keep rendering pure; do not mutate props or state.
- Keep state as close as practical to where it is used. Calculate values from existing state instead of storing redundant copies.
- Handle user actions in event handlers. Use Effects to synchronize with external systems, not to calculate values for rendering. Clean up subscriptions, timers, and other resources.
- Call Hooks only at the top level of React components or custom Hooks. Give list items stable keys based on their identity.
- Use React Strict Mode during development and configure the React Hooks ESLint plugin. Fix dependency and Hook rule violations rather than suppressing them without a reason.
- Measure performance before adding memoization or other optimizations.

## User Interface

- Use shadcn/ui as the foundation for layouts and reusable interface components. Add components as needed and adapt them to the game's [visual design](design.md).
- Keep component styling and behavior consistent, and verify accessibility when customizing components.
- Bundle the components and their assets with the application so the interface works offline.

## Game Logic and Data

- Keep simulation rules independent of the UI. Pass in values such as elapsed time or randomness rather than reading them inside calculations when practical; this makes behavior easier to reproduce and test.
- Run game logic locally; gameplay and saves must not depend on a server, account, or network connection.
- Validate data at boundaries, including imported or saved game data. Report errors clearly rather than silently replacing invalid data.
- Autosave game state in IndexedDB. Version the save format and test migrations before changing it; preserve existing saves if loading or migration fails.
- Handle unavailable storage and quota errors visibly. Browser data can be cleared or evicted, so request persistent storage where supported.
- Provide local save export and import for backups. Use the File System Access API where available, with download and file-upload fallbacks where it is not. Handle errors and cancellations without overwriting existing saves.

## Offline PWA

- Provide a web app manifest and service worker. Precache everything needed for offline play, including the app shell, game data, fonts, images, and lazy-loaded code; do not rely on third-party resources being reachable at runtime.
- Make the initial download and offline readiness clear to the player. A first visit requires a connection; subsequent launches, reloads, and gameplay must work offline after setup completes.
- Handle updates without interrupting play or losing saves. Keep cached app versions and save migrations compatible, and notify the player when an update is ready.
- Serve production builds over HTTPS; service workers require a secure context, with localhost available for development.

## Vite and Configuration

- Use Vite's asset handling and configuration rather than hard-coding development server paths. Configure the base path for the intended deployment.
- Access client configuration through `import.meta.env`. Values exposed to client code, including `VITE_` variables, are public and must never contain secrets. Validate and convert configuration values where needed.
- Keep dependencies and plugins purposeful; use the existing package manager and lockfile when adding them.

## Accessibility and User Experience

- Use semantic HTML, labels, and native controls where possible. Ensure controls work with a keyboard and provide visible focus.
- Do not rely on color alone to convey information. Provide meaningful text alternatives for informative images.
- Show useful loading, empty, and error states where appropriate. Avoid blocking the interface with unnecessary work.

## Testing and Quality

- Test game rules and edge cases independently of React. Test UI behavior through user-visible interactions rather than implementation details.
- Add regression tests for fixed bugs and tests for new behavior. Keep tests deterministic and independent.
- Test a production build after initial setup with the network disabled: launch, reload, play, and reopen an autosaved game. Also test updates, save migrations, storage failures, and both export/import paths.
- Run the relevant tests, lint checks, and production build before merging once the application tooling is in place. Configure these checks in CI when they are available.

## References

- [React documentation](https://react.dev/learn)
- [Vite documentation](https://vite.dev/guide/)
- [shadcn/ui documentation](https://ui.shadcn.com/docs)
- [MDN: Offline and background operation](https://developer.mozilla.org/en-US/docs/Web/Progressive_web_apps/Guides/Offline_and_background_operation)