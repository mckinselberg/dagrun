# Assistant Guide

This repository is a tiny Godot 4.6 teaching scaffold for a parent-and-child coding lesson.

## Main Goal

Keep this project small, readable, and safe for beginners to change.

## Scope Rules

- Do not turn this into a full game framework.
- Do not add extra systems unless they are required for the exact requested feature.
- Prefer direct scene references and simple local logic over abstraction.
- Preserve the existing node names unless a change is absolutely necessary.

## Teaching Rules

- Write comments as if a parent and child may read them out loud together.
- Keep comments concrete, encouraging, and short enough to stay readable.
- Explain what a changed value is likely to do in the game.
- Preserve existing teaching comments unless they are incorrect or unclear.

## Godot Rules

- Target Godot 4.6 and GDScript.
- Keep scene paths explicit, such as `res://scenes/main.tscn`.
- Keep node paths obvious, such as `$Player` and `$CanvasLayer/ScoreLabel`.
- Avoid patterns that require deep engine knowledge to edit safely.

## Safe Change Style

- Prefer small edits inside the existing scenes and scripts.
- Keep functions short.
- Use obvious names.
- If you change a node name or scene path, update every direct reference immediately.
- If Godot warns about inferred local types, prefer explicit local type annotations.

## Before Finishing

- Check that node names still match script expectations.
- Check that scene paths are still correct.
- Check that connected signal handlers still exist and match their names.
- Keep the project runnable without external art assets or plugins.
