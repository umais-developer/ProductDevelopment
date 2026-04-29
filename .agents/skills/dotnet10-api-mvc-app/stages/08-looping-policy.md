# Looping policy

If any stage fails validation, enter a repair loop:

1. Try to fix the output automatically by re-running the same stage with explicit corrections.
2. If required details are missing, ask the user for the minimum information needed.
3. Re-run the stage and its validation checks.

Continue until checks pass or the user ends the process. There is no retry limit unless the user asks to stop.
