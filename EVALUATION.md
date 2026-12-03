# Self-Evaluation

## Iteration 1
Expected grade: C

The game has a core loop: serve customers by sliding items down your lane, lose a heart when a customer reaches the counter, and win at 150 points or lose at 0 hearts. Play Again restarts without closing the game. I followed the course style guide. It also has sprites, background music, sound effects for serving and losing a heart, in-game instructions with a goal, and a Windows export preset.

I did not complete a technical mastery for this iteration. I plan to do the state pattern for customers in Iteration 2.

### Instructor Feedback
> These customers are very fast!
>
> Why are there no source code comments? Some people misread (or are mistaught) CC on comments. It's worth rereading to see what RCM actually says, especially if you can get your hands on the new second edition.
>
> I wonder whose responsibility it should be to snap a worker to a lane. I don't think it's the worker: I think the worker should be able to just be spawned anywhere. It seems to be to be the level's responsibility.
>
> Your build configuration does not meet the style guide requirements. You're exporting your build to some folder outside of the repository. See the style guide (and class notes) for details. Having this in spec is a B-level requirement, so without that, it means the project earns a C.
>
> Note that there is one runtime warning, which is also a style guide violation.

## Iteration 2
Expected grade: A

### Stories
- **Fair Pace:** Lowered customer movement speed so a full counter crossing takes about 8 seconds (stopwatch tested), giving the player enough time to react across all four lanes.
- **Patience Runs Out (state pattern mastery):** Built a state pattern for customers using a `CustomerState` base class and four state nodes (`CustomerHappy`, `CustomerAnnoyed`, `CustomerAngry`, and `CustomerServed`). `Customer` holds one `_current_state` reference, passes wait `progress` into `update()` each frame, and listens for `transition_requested` signals so adding a new mood only requires a new state script. Customers shift through happy, annoyed, and angry emotes as they walk, emit `reached_end` at the counter to cost one heart if ignored, or switch to `CustomerServed` when hit by a soda to turn around, walk off-screen (`exited`), and score once.
- **Ship It:**
  - **Title screen & polish:** Added a title screen with title music, an end-message background, and a 250-point win threshold.
  - **Lane ownership:** Moved `_LANE_POSITIONS` and `_snap_to_lane()` into the level script (`world.gd`) so the worker only emits `up_pressed` and `down_pressed` input signals.
  - **Build & warnings:** Updated the Windows export path to save inside the repository per the style guide, verified the Errors panel is clean on a fresh run, and added `@warning_ignore("unused_signal")` on `transition_requested` in `CustomerState` because it is emitted by state subclasses rather than the base class.
  - **Code & assets:** Added purposeful comments to clarify non-obvious logic, verified all third-party assets and licenses in `README.md`, and confirmed the background music uses `.ogg`.
  - **Resources used:** Used Godot 4 documentation and YouTube tutorials.
