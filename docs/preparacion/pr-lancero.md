# Add a veteran lancer difficulty to solo Arcade

Closes EsaulTellez/Freedom-Knight#<fork-issue-number>

## What changed?

Solo Arcade offers Normal and Hard. Both start with a lancer. Hard introduces a straight charge with a marked path, a single hit and a recovery window. The choice is saved per run.

## Why?

Players can practice a more demanding encounter immediately and use the same guard and base combat rules in either mode.

## QA evidence

On macOS with Godot 4.6.3 headless, 16 checks passed on commit c09272b. They covered both menu paths, the opening encounter, a successful dodge, a single hit, recovery and loading current and older save data. Godot reported an ObjectDB warning at shutdown. Physical Android controls and the visibility of the warning stripe still need a playthrough.

[Execution log](https://github.com/EsaulTellez/Freedom-Knight/blob/docs/preparacion-entrega-2/docs/evidencia/entrega-2/lancero-godot-4.6.3.txt)

## Risk / rollback

The opening encounter and save metadata change for solo Arcade. Check that normal waves resume after defeating the first lancer. Revert the feature commit to restore the previous menu and encounter. The added save keys are optional.
