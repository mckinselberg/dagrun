You are scaffolding a small Godot 4 project for a parent-and-child coding lesson.

GOAL:
Create a beginner-friendly 2D auto-runner game inspired by Geometry Dash, but intentionally much simpler.

IMPORTANT CONTEXT:
This project is not just a game. It is a teaching tool for a fourteen-year-old beginner who is interested in coding but gets frustrated easily. The code must therefore be:
- small in scope
- easy to read
- heavily commented
- emotionally beginner-friendly
- structured so an AI assistant can later help explain or modify it safely

The project should be designed for:
- Godot 4.x
- GDScript
- a 2D game
- minimal placeholder art
- no plugins
- no advanced patterns
- no unnecessary abstraction
- no inheritance hierarchies beyond simple scene reuse
- no cleverness at the cost of clarity

==================================================
PROJECT TO BUILD
==================================================

Build a tiny one-button auto-runner with these features:

1. A player character that:
   - automatically moves to the right
   - jumps when the jump input is pressed
   - is affected by gravity
   - can die when touching spikes

2. A simple level that includes:
   - ground
   - several spike hazards
   - a finish goal

3. Basic game flow:
   - touching spikes restarts the current level
   - touching the goal displays a win message and pauses the game

4. Simple UI:
   - score label
   - message label
   - title screen with a play button

5. Placeholder visuals only:
   - use simple ColorRect, Polygon2D, Sprite2D placeholders, or generated primitive-style nodes where practical
   - do not require external art assets to run

==================================================
OUTPUT REQUIREMENTS
==================================================

Create the full scaffolded project with a clean beginner-friendly structure like this:

project_root/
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

You may add small helper files if necessary, but keep the project very small.

==================================================
CRITICAL TEACHING REQUIREMENTS
==================================================

Every script file must be written for both:
1. a human beginner reading it
2. a future AI assistant helping interpret or modify it

Therefore:

A. USE HEAVY INLINE COMMENTS
Every code block must include explicit inline explanation comments.
Not just file headers. Use comments throughout the code.
Explain:
- what the function does
- why the value exists
- what each important conditional means
- what assumptions the script makes
- which parts are safe for a beginner to tweak

B. COMMENT STYLE
Use comments that are:
- plain English
- calm and friendly
- specific
- non-condescending
- short enough to stay readable
- accurate

Example tone:
- “This number controls how fast the player runs to the right.”
- “We only allow jumping when the player is standing on the floor.”
- “Reloading the current scene is a simple beginner-friendly way to restart the level.”

C. AI-ASSISTANT-FRIENDLY CODE
The code should be easy for another AI to edit later.
That means:
- use obvious node names
- use consistent naming
- avoid hidden behavior
- avoid magic scene lookups when a direct path is clearer
- include short file-level summaries
- include “SAFE TO EDIT” comments where appropriate
- include “IF YOU CHANGE THIS, ALSO CHECK …” comments where helpful

D. PREDICTABLE DESIGN
Use straightforward scene composition and node paths.
Avoid dynamic scene generation unless necessary.
Prefer explicitness over flexibility.

==================================================
SCENE AND NODE STRUCTURE
==================================================

Create scenes with predictable node trees.

1. title_screen.tscn
Root: Control
Children:
- TitleLabel
- PlayButton

2. player.tscn
Root: CharacterBody2D named Player
Children:
- Visual
- CollisionShape2D

3. spike.tscn
Root: Area2D named Spike
Children:
- Visual
- CollisionShape2D

4. goal.tscn
Root: Area2D named Goal
Children:
- Visual
- CollisionShape2D

5. main.tscn
Root: Node2D
Children:
- Player
- Ground
- Spikes
- Goal
- Camera2D
- CanvasLayer
  - ScoreLabel
  - MessageLabel

Notes:
- Ground can be a StaticBody2D with a CollisionShape2D and simple visual child
- Spikes can be organized under a parent Node2D called Spikes
- Use placeholder positions so the level is immediately playable

==================================================
SCRIPT BEHAVIOR REQUIREMENTS
==================================================

player.gd must:
- extend CharacterBody2D
- implement gravity
- auto-run to the right
- allow jump only on floor
- include a die() function that reloads the current scene
- contain clear beginner-friendly explanations
- label tweakable constants clearly

spike.gd must:
- extend Area2D
- respond when the player enters the hazard
- call the player’s die() function
- explain signals in comments

goal.gd must:
- extend Area2D
- detect the player entering the goal
- call a win() function on the current scene
- explain why this is acceptable for a small beginner project

main.gd must:
- manage score
- update the score label each frame
- show a win message
- pause the tree on win
- contain clear comments explaining game state

title_screen.gd must:
- switch to main.tscn when the play button is pressed
- be clearly commented

==================================================
README REQUIREMENTS
==================================================

Write a README.md that includes:

1. Project summary
2. What the student will learn
3. Folder structure
4. How to open in Godot 4
5. Which files are the most important to read first
6. Suggested beginner edits, such as:
   - change jump height
   - change run speed
   - add more spikes
   - change score behavior
   - change win message
7. Advice for AI assistants editing this project:
   - preserve beginner readability
   - preserve comments
   - prefer simple changes over abstraction
   - explain edits in plain English

==================================================
COMMENTING CONSTRAINTS
==================================================

In each script:
- Start with a short file header comment describing the script’s role
- Add comments above constants
- Add comments above functions
- Add inline comments inside important conditionals
- Mark tweakable sections with comments like:
  - SAFE TO EDIT:
  - BEGINNER TWEAK:
  - AI NOTE:

Example style:
# SAFE TO EDIT:
# Lower numbers here make the jump weaker.
const JUMP_VELOCITY := -450.0

Do not flood every single line with noise.
Do comment every meaningful section.

==================================================
CODING STYLE CONSTRAINTS
==================================================

- Target Godot 4 GDScript syntax
- Use tabs/spaces consistently
- Keep functions short
- Prefer readability over compactness
- Avoid advanced patterns like event buses, dependency injection, custom resources, and complex state machines
- Do not add music systems, particle systems, save systems, procedural level generation, or extra polish
- Keep this as a compact teaching scaffold

==================================================
PLACEHOLDER LEVEL DESIGN
==================================================

Set up the main scene so the game is immediately playable:
- player starts on the left
- ground spans enough width to play
- place 3 to 5 spikes at increasing difficulty
- place goal at the far right
- camera follows the play area in a simple way, but do not overcomplicate
- score label should be visible at the top-left
- message label should be centered or top-center and initially empty

==================================================
EXTRA REQUEST: BEGINNER EXPLAINER COMMENTS
==================================================

Inside the code comments, occasionally explain concepts in plain language:
- what “delta” means
- what a signal does
- what “current_scene” means
- why “paused” stops updates
- why we use is_on_floor() for jump checks

These explanations should be brief, correct, and supportive.

==================================================
FINAL OUTPUT FORMAT
==================================================

Please do all of the following:

1. Scaffold the full project structure.
2. Write all scene files and script files.
3. Write the README.
4. Ensure the scripts are heavily commented and beginner-friendly.
5. Make the scaffold AI-assistant-friendly for later editing.
6. After generating the files, provide a short summary of:
   - which files were created
   - where the main teaching logic lives
   - what the first safe edits should be for a beginner

If possible, leave the project in a runnable state with no missing references.
If scene file details are cumbersome, still generate valid Godot 4 scene files as completely as you can.
Prefer completeness and practicality over perfection.