# How Zach actually dictates

Screens are laid out around this path. Before restyling a screen, check it still serves the step it's for, and that the next step is one glance or one tap away.

## Phone (Galaxy S26 Ultra, often with Galaxy Buds)

1. **Open the app.** Lands on the Dictate screen, mic already chosen (top left shows which one).
2. **Talk.** One big button, bottom center, under the thumb. While listening: the button turns into a red stop square, the waveform moves, and the status line says which mic and how long.
3. **Stop.** Same button. The text appears in the card, already punctuated and cleaned up.
4. **Tidy or rewrite (sometimes).** Edit in place in the card. Rewrite chips (Key points, Formal, Short, Long) sit at the bottom of the card, right under the text they change.
5. **Copy or share into another app (almost always).** Copy is right of the record button, Share is left. Both light up only when there's text.
6. **Look something up later (now and then).** History, top right: newest first, search at the top, tap a card to copy.

What this means for layout:
- The three things used every time (talk, stop, copy) are in the bottom dock, reachable with one thumb.
- Settings and History are out of the way at the top; they're visited, not used every time.
- Problems (no sound, another app has the mic) show as a card right above the dock with the fix as buttons, because that's where his eyes are while talking.

## Mac (MacBook M3, 8 GB)

1. **Hold the key in any app** (Right Option by default) or double-tap it for hands-free. No window needed.
2. **Talk.** The pill at the bottom of the screen shows the waveform, the timer and, if on, the last few words.
3. **Let go.** The pill shows "Writing", then the text is pasted where the cursor is and the pill says where it went.
4. **Rewrite (sometimes).** Either select text in any app, hold the key and say the change (voice edits), or open the window, use Dictate here and the Rewrite menu.
5. **Copy from history (now and then).** The window's History page: stats, search, copy per entry.
6. **Teach it words and snippets (rarely).** Your words and Snippets pages.

What this means for layout:
- The pill is the main screen. It has to be readable at a glance and never in the way.
- The window opens on Dictate, the page used most when he's in the window. Sidebar order follows how often each page is used: Dictate, History, Your words, Snippets, Settings.
- Setup steps sit above every page until they're done, so nothing else is reachable before it can work.

## How a UI change gets made

1. Start from this path: which step does the change serve?
2. Sketch the layout and navigation first (what goes where, what's one tap away), then the look.
3. Keep colors, type and icons from the design system (`Ui.kt`, `Design.swift`).
4. Ship a test build with screenshots, let Zach try it, collect his feedback, change it, and only then merge into main.
