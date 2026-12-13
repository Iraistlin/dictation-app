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

## Before you ship a UI change

- Look at the screenshots the CI builds attach to each release (phone `screens-N.zip`, Mac `screens-mac-N.zip`) in light and dark.
- Check the APK size and the Mac app size and peak memory in the release notes didn't jump.
