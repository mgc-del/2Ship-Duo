# 2Ship on iPhone Duo

Load a save and turn the phone upright. By default, the game occupies the top and the dashboard sits below it. Landscape returns to full-screen gameplay. To adjust the dashboard, open Settings → Video → Dual Screen. Enable Swap Screens to put gameplay and its controls below the dashboard. The setting persists across launches.

- Map shows equipment and the live map. Drag the character to rotate it. In a dungeon, tap a floor to change floors.
- Items and Masks use two taps. Choose a slot, then a C or enabled D-pad destination. Tap the slot again to cancel. Normal game restrictions still apply.
- Quest lets you tap a learned song.
- Notebook becomes available after acquiring it in the game. Tap a row or use the Up and Dn controls.
- The optional L3 shortcut enters controller navigation. Use the shoulder buttons for tabs, the D-pad to move, A to select and B to cancel or return.

The two touch sticks are invisible in play. The touch layout editor still displays their positions.

## Swipe camera

In Settings → Touch Controls, set Touch Free Look to Swipe. Swipe Sensitivity adjusts both directions from 25% to 300% and defaults to 110%. The horizontal and vertical third-person stick sensitivities in Enhancements → Camera remain independent of swiping.

## Switching apps

When 2Ship loses focus on iOS, gameplay and the emulated clock pause automatically. Returning to 2Ship restores the previous game state, including any open pause menu. An automatic pause does not save the game.

The CoreAudio player stops and discards queued samples. After returning, it restarts RemoteIO and waits for 6,144 new frames at 32 kHz (192 ms of audio) before playing them. The normal target remains 3,072 frames (96 ms). If the output runs dry during the first three seconds, the player allows one more refill. The log records short reads and dropped batches during that interval and in ten-second windows of playback afterward. The first 24 ms of fresh sound fade in from silence. If a buffer runs short, the last available samples taper into silence over up to 4 ms. A brief pause on return is expected. If the audio session is unavailable, the app retries every quarter second for up to two seconds. Switching away again cancels pending retries.
