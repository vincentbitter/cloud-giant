---
title: Architecture
description: The planned browser-based architecture of Cloud Giant.
icon: lucide/blocks
---

# Architecture

Cloud Giant is a single-player game built with React and Vite. It runs entirely in the player's browser as a progressive web app (PWA). After the initial online setup, the game must be fully playable offline, without an account or game server.

This document describes the planned architecture; the application has not yet been implemented.

## Overview

```mermaid
flowchart TD
  subgraph Server["Static hosting server"]
    StaticFiles["Application files, manifest, and game assets"]
  end

  subgraph Browser["Player's browser"]
    Worker["Service worker"]
    Cache[("Application cache")]
    Content["Application files and game content"]
    UI["React interface"]
    Simulation["Game simulation"]
    State["Game state"]
    Saves[("IndexedDB autosave")]
    Backup["Save export and import"]

    Worker <--> Cache
    Worker -->|Offline files| Content
    Content --> UI
    UI <-->|Actions / display| Simulation
    Simulation <--> State
    State <-->|Autosave / restore| Saves
    Saves <-->|Validated saves| Backup
  end

  StaticFiles -.->|Updates| Worker
  StaticFiles -.->|Initial load| Content
  Player["Player"] <--> UI
  Backup <--> Files["Local backup file"]
```

The interface presents the game state and sends player actions to the simulation. The simulation applies game rules and updates the state; persistence stores that state locally. The server only distributes static files for initial setup and updates. Gameplay and saves remain in the browser, and the service worker serves cached files offline.

## Application and Simulation

- **React interface:** Displays the player's business, accepts actions, and communicates save, error, and update status.
- **Game state:** Represents the current business and its progress. The interface reads from this state rather than maintaining separate copies of game rules.
- **Simulation:** Applies actions and advances the game according to its rules. Keep calculations independent of React and pass in inputs such as elapsed time and randomness to make behavior testable.
- **Game content:** Definitions and assets needed for gameplay are packaged with the application and available offline.

## Saves and Backups

The game autosaves its state in IndexedDB and loads it when the player returns. Save data has a version so that changes can be migrated safely. Invalid data, failed migrations, and storage errors must be reported without silently replacing an existing save.

Players can export and import saves as local files. Use the File System Access API where available and download or file-upload fallbacks otherwise. Validate imported data before replacing a save.

Browser storage can be cleared or evicted. Request persistent storage where supported, but do not assume it is granted; exported saves provide a player-controlled backup.

## Offline Operation and Updates

Vite builds the application for static hosting. A web app manifest enables PWA installation where supported, and a service worker precaches the application shell, game content, and assets needed for offline play. The first visit requires a connection; tell the player when offline setup is complete.

Updates are downloaded when a connection is available. Notify the player when an update is ready and apply it without interrupting play or losing saves. Keep cached application versions and save migrations compatible. The application cache and IndexedDB saves have separate purposes: updating cached files must not delete player progress.

## Verification

Test simulation rules independently of the interface. In a production build, complete initial setup, disconnect the network, and verify that the game can launch, reload, play, autosave, and restore progress. Also test save imports and exports, migrations, storage failures, and updates.

See the [coding guidelines](coding-guidelines.md) for implementation and testing practices.
