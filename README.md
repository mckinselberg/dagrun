# Tiny Auto Runner Lesson

This is a very small Godot 4.6 teaching project. It is a 2D one-button auto-runner inspired by Geometry Dash, but intentionally much simpler so a beginner can read the code, change it, and see results quickly.

## Project Summary

The game starts on a title screen with a Play button. In the level, the player runs to the right automatically, jumps with one input, dies on spikes, and wins by touching the goal. The score increases as the player moves forward.

The jump uses Godot's built-in `ui_accept` action, which is usually `Space` or `Enter` by default.

## What The Student Will Learn

- How a Godot project is organized
- How scenes and scripts connect to each other
- How `CharacterBody2D` movement works
- How gravity and jumping work in GDScript
- How `Area2D` can detect hazards and goals
- How labels update to show score and messages
- How a scene can be restarted or changed

## Folder Structure

```text
project_root/
  project.godot
  scenes/
    main.tscn
    player.tscn
    spike.tscn
    goal.tscn
    title_screen.tscn
  scripts/
    main.gd
    player.gd
    spike.gd
    goal.gd
    title_screen.gd
  README.md
```

## How To Open In Godot 4.6

1. Open Godot 4.6.
2. Choose **Import**.
3. Select the `project.godot` file in this folder.
4. Open the project.
5. Press Play.

The project is set to start on `title_screen.tscn`.

## Most Important Files To Read First

1. `scripts/player.gd`
2. `scripts/main.gd`
3. `scripts/spike.gd`
4. `scripts/goal.gd`
5. `scripts/title_screen.gd`

That order works well because the player movement is the core of the game, then `main.gd` shows the score and win flow, and the hazard/goal scripts are small examples of signal-based interactions.

## Suggested Beginner Edits

- Change jump height in `scripts/player.gd` by editing `JUMP_VELOCITY`
- Change run speed in `scripts/player.gd` by editing `RUN_SPEED`
- Add more spikes in `scenes/main.tscn` by duplicating a spike node and changing its position
- Change score behavior in `scripts/main.gd` inside `update_score()`
- Change the win message in `scripts/main.gd` inside `win()`
- Move the goal farther away in `scenes/main.tscn`
- Change placeholder colors in the scene files

## Advice For AI Assistants Editing This Project

- Preserve beginner readability
- Preserve the teaching comments
- Prefer simple edits over new abstractions
- Keep node names explicit and predictable
- Explain edits in plain English
- Avoid adding systems that make the project harder to learn from

## Notes About Design Choices

- The player restarts by reloading the current scene because it is easy to understand.
- The goal calls `current_scene.win()` because this project is intentionally small and direct.
- The visuals use built-in shapes only, so there are no external art assets to manage.
