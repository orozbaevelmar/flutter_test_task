# Prompt Generator — Flutter test task

## Requirements
- Flutter 3.x or 4.x with null-safety
- `flutter pub get`

## Run
1. Clone repo
2. Add a placeholder image at `assets/image_placeholder.png`
3. `flutter pub get`
4. `flutter run` (choose iOS simulator to record screencast)

## What it does
- Two screens: Prompt → Result
- Uses `flutter_bloc` (`PromptCubit`, `GenerationBloc`)
- Mock API: 2–3s delay, ~50% chance to fail
- "Try another" repeats generation; "New prompt" returns to Prompt with text preserved.

## Screencast instructions (30–40s)
1. Launch iOS simulator and run app.
2. Type a prompt and tap **Generate** — wait for loader → image.
3. Tap **Try another** (will show loader again).
4. If error occurs, show the failure and press **Retry** until you see an error case (try several times to show it).
5. Tap **New prompt** and show that the previous text is still in the input.

Record using QuickTime (macOS): File → New Screen Recording while the simulator is active.
