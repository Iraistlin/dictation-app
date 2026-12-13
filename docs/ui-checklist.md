# House UI checklist

Every change to how the phone or Mac app looks or moves follows these rules. Check a new screen, button or animation against this list before it ships, and say in the commit which items it touches.

Where the code lives:
- Phone design system: `app/src/main/java/app/dictation/Ui.kt` (`Palette`, `Type`, `pill`, `iconButton`, `FlowRow`, `RecordButton`, `LevelMeter`, `hangQuote`).
- Mac design system: `mac/Sources/Dictation/Design.swift` (`DS` spacing, radii and type, `FlowLayout`, `HangingQuote`, `monoFont`, focus ring) and `Pill.swift` for the floating pill.

## The rules

1. **Fewer alignment lines.** Text, cards and headers on a screen share one left edge. Section headers line up with the cards under them, not a few points in. Phone: 16 dp page margin. Mac: `DS.page` (28 pt).
2. **Meta tags and preview image.** Web only. The apps have no web pages, so this doesn't apply. If we ever ship a site or a download page, it gets a title, description and share image.
3. **24 fps or more.** Anything that moves redraws at the display's rate, never on a slow timer. When the data comes in slower (mic levels arrive about 10 to 16 times a second), the drawing in between is interpolated so the motion stays smooth. Phone: `postInvalidateOnAnimation`. Mac: `TimelineView(.animation)`.
4. **All shades the same hue.** Greys come from the theme's tinted neutrals (Material You `system_neutral2_*` on the phone, system colors on the Mac), never a pure grey picked by hand. A lighter or darker version of a color is the same hue at another tone.
5. **Buttons on one line.** A button label never wraps. Use short labels, `maxLines = 1` on the phone, `.lineLimit(1)` and `.fixedSize()` on the Mac. When a row runs out of room it wraps whole buttons to the next line or falls back to icon buttons, never a broken label.
6. **Eased gradients.** Fades and gradients use an eased curve (smoothstep), not a straight linear ramp, so they don't show a hard edge. This covers the level meter's fade, the pill waveform and any scrim.
7. **Slashed zeros in code.** Monospaced text (word lists, snippets, debug details) shows 0 with a slash so it never reads as O. Phone: `fontFeatureSettings = "zero"`. Mac: `monoFont()`.
8. **Fade overlaps as a group.** When something made of several layers fades in or out, fade the group as one (Mac: `.compositingGroup()` before `.opacity`; Android `ViewGroup` alpha already does this), so the overlaps don't flash through.
9. **Highlights stick out.** The one thing that matters on a screen gets the accent color and weight: the record button, a search match, the primary action. Everything else stays quiet so the highlight reads at a glance.
10. **Use the design system.** No one-off colors, sizes or paddings in screen code. Add a token to `Ui.kt` or `Design.swift` and use it, so both apps stay consistent.
11. **Keep the focus ring.** Never hide the keyboard focus indicator. A custom control or a plain text field draws its own ring in the accent color when focused.
12. **Nothing scrolls sideways.** No horizontal scrolling rows. Chips, tokens and buttons wrap onto the next line (`FlowRow` on the phone, `FlowLayout` on the Mac).
13. **No thin small text.** Small text (captions, counts, hints) is regular weight or heavier and has enough contrast: at least the theme's muted text color, never a faint grey at low opacity. On the Mac, nothing smaller than `.caption`.
14. **Urgency in words.** Say what's wrong and what to do in plain words ("Mic is muted. Check your headset."), not only with a red color or an icon. Color backs up the words, it doesn't replace them.
15. **Full screens in svh.** Web only (CSS small viewport height). The apps size full screens with the window and system insets instead, so this doesn't apply.
16. **Tint shadows on color.** A shadow under a colored element is a darker version of that color, not black or grey. The record button and the Mac's Dictate button cast shadows in their own color.
17. **Hang the quote marks.** Text that starts with a quote mark uses curly quotes and hangs the opening mark in the margin, so the words line up with the text above. Phone: `hangQuote()`. Mac: `HangingQuote`.

## More rules (from the design videos Zach watched)

18. **Signifiers.** Something tappable looks tappable without a label: a container, an outline or a fill, plus a visible pressed, hover and active state.
19. **Hierarchy by size, position and contrast.** The most important thing on a screen is the biggest, boldest or highest-contrast thing and sits where the eye or thumb goes first. Secondary things are smaller and quieter.
20. **White space over lines.** Group with spacing first. Use a divider or a border only where spacing alone doesn't separate things.
21. **One sans-serif.** The system font (Roboto Flex on the phone, SF Pro on the Mac), at a few sizes and weights from the type scale. No second display font.
22. **Big headers are tight.** Headers at 20 pt and up use -2% to -3% letter spacing and 110% to 120% line height. Body text keeps normal spacing.
23. **4-point grid.** Paddings, gaps and sizes are multiples of 4 (2 is allowed for hairline details).
24. **One primary color, used by meaning.** The theme accent means "do this". Red means recording or danger, amber means a warning, green means done. Never use a meaning color for decoration.
25. **Depth in dark mode.** Cards are a step lighter than the background, with a soft border if needed, instead of a heavy shadow.
26. **Quiet shadows.** Low opacity, large blur. A shadow should never be the first thing you notice.
27. **Icons match the text.** An icon next to text is about the text's line height (18 on a 14 pt label).
28. **Ghost buttons for secondary actions.** Only the main action on a screen is filled. Others are outlined, tonal or text. A labeled button is about twice as wide as it is tall.
29. **Feedback for every action.** Something visible happens on every tap: a pressed state, then loading, success ("Copied") or an error in words.
30. **Subtle motion with easing.** Chips and panels slide a few points while they fade in, on an ease-out curve, in 150 to 300 ms. Nothing moves linearly except progress.
31. **Grow on press and hover.** Buttons grow slightly when pressed (phone) or pointed at (Mac). About 1.1x for small round buttons, less (1.03x to 1.05x) for wide ones so they don't bump their neighbors.
32. **Sizes scale with the screen.** Use dp and sp on the phone and points on the Mac, never raw pixels. Text follows the system text size.
33. **Gradient overlays over images.** If text ever sits on a picture, put an eased gradient under the text, not a flat dark box. (No screens have images today.)
34. **One easy question per element.** Each element answers one thing: "What is it hearing?", "How do I stop?", "Where did my text go?". If an element tries to answer two, split it.
35. **Words that feel like a beginning.** "Start", "Try it", "Download", not heavy commitment words like "Submit" or "Confirm".
36. **Be upfront about worries.** Say the download size before it starts, the time left while it runs, and that recordings stay on the device.
37. **Specific numbers.** "481 MB", "about 2 min left", "12x real time", not "large" or "a while".

## One component system, every state

Both apps use the same small set of parts, each drawn the platform's way. When you add a screen, build it from these, and check each part in every state below.

| Part | Phone | Mac |
|---|---|---|
| Record control | Big round button at the bottom (`RecordButton`), the largest thing on screen | Filled "Dictate here" button, the only filled button on the page; the pill when dictating into other apps |
| Primary button | `pill(filled = true)` | `.borderedProminent` |
| Secondary button | `pill` tonal, outlined or text | `.bordered` or `.borderless` |
| Chip | `pill` in a `FlowRow` | `Token` in a `FlowLayout` |
| Card | rounded surface a step lighter than the page | `Panel` |
| Level meter | `LevelMeter` | pill `Waveform` |

States to check in the screenshots for each change:

- **Idle**: empty, with the tips and "You can say" words.
- **Recording**: the record control turns red, the level meter moves.
- **Processing**: the control shows it's working and can't be pressed twice.
- **Error**: says what went wrong in words, with the fix as a button.
- **Long transcript**: the text scrolls inside its card and the record control stays where it was (phone `4b-long-transcript`, Mac `6-long-narrow` at the narrowest window, where the action row drops to icons).

38. **The record control dominates.** It's the biggest, highest-contrast control on the main screen. Nothing else is filled in the same color.
39. **One grid and one margin per platform.** Phone text sits 24 dp in from the card edge; the Mac uses `DS.page` (28 pt) for every page. Every gap and padding is a multiple of 4 (icons keep their own sizes).
40. **A soft palette.** Colors come from the system (Material You on the phone, the accent color on the Mac), with tints at low opacity for hover and selection. Red only for recording and danger.
41. **Drop labels the context already makes clear.** If the tips under a title explain the page, the title needs no subtitle. Icons that everyone knows (copy, share, history, settings) still keep a tooltip or content description.
42. **One-tap presets over settings.** When there's a real choice (like model size or language), offer it as two or three named chips with the usual one pre-selected, not a form. Today there's one speech model (Nano, English), so there's nothing to choose yet.
43. **Borrow proven patterns.** Hold-to-talk with a floating pill (like Wispr Flow and macOS Dictation), a round record button at the thumb (like Voice Memos and Recorder), history grouped by day with search. Don't invent a new gesture where a known one works.

## How UI work is done

See [dictation-flow.md](dictation-flow.md): start from how Zach actually dictates, sketch layout and navigation before visuals, then ship a test build for him to try and change it from his feedback before anything merges.

## Before you ship a UI change

- Look at the screenshots the CI builds attach to each release (phone `screens-N.zip`, Mac `screens-mac-N.zip`) in light and dark.
- Check the APK size and the Mac app size and peak memory in the release notes didn't jump.
