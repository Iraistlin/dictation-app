# Graph Report - nook-volume  (2026-12-22)

## Corpus Check
- 208 files · ~197,919 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 29 file(s) not represented in the graph (top: .xml 18, (none) 6, .keystore 1)

## Summary
- 4533 nodes · 9335 edges · 239 communities (192 shown, 47 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 741 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `8138df0f`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- String
- WidgetBoard
- MessagesReader
- DictationFormatter
- steps
- DockView
- Identifiable
- AmbientEffect
- Ui.kt
- Dictation
- teacher
- What the Mac version can reuse
- MainActivity
- Equatable
- NookDriver.swift
- LLM
- DictationText
- Test
- CardLabel
- NotchSettings
- steps
- Engine
- with
- ModelStore
- DockWidgetPopup
- Equatable
- ThemeArtNight.swift
- Recorder
- String
- HistoryEntry
- Recorder.kt
- PillModel
- DockMiniWidgets.swift
- NotchMotion
- Inserter
- DockController
- Motion
- graph.yml
- build-engine.sh
- steps
- dictllm.c
- SettingsScreen.kt
- FileTray
- rewrite-retry-eval.yml
- steps
- .body
- PixelGrid
- DictateTab
- gen_data.py
- MenuReader
- NotchModel
- train.py
- steps
- ArtInk
- NotchPanel
- Nook for Mac
- Package.swift
- DockModel
- .shootNotch
- publish
- SpotifyReader
- runner
- cleanup_eval.py
- MainActivity.kt
- re
- mac.yml
- jobs
- NotchView.swift
- Side by side: our app vs Wispr Flow vs Eloquent
- Leftovers
- ClipboardHistory
- DockHider
- json
- WidgetKind
- GlowView
- DockMiniParts.swift
- NookTimer
- TextModel
- like_eval.py
- numpy
- with
- inputs
- .missingNumbers
- rewrite-train.yml
- gen_rewrites.py
- steps
- Dictator
- .sync
- AmbientLayerView
- .sync
- with
- build.yml
- jobs
- .report
- BarsView
- publish
- CaseIterable
- on
- Test
- .swiftlint.yml
- env
- ModelHost
- .body
- env
- WidgetSettings
- .isRequest
- .run
- AppSettings
- SetupCard
- Ear
- CameraView
- ThemeViews.swift
- NameFixer
- ModelHost
- Kind
- WeatherReader
- DictationFormatterTest.kt
- NookCommand
- .newest
- NookNotes
- Mic
- .body
- .entries
- Mover
- FeatureSettings
- Shape
- AmbientSpot
- Permissions
- Accent
- Phase
- DropSend
- EdgeStrip
- OpenDelay
- ScreenshotTest.kt
- .body
- .turnOn
- WidgetHeader
- WorldClockWidget
- CustomAccentPicker
- NotchGeometry
- Updater
- TextTask
- .deliver
- japan_wallpaper.py
- CalendarWidget
- DiscordKeys
- HotkeyChoice
- Snippets
- FlowLayout
- AppDelegate
- with
- NowPlaying
- Task
- WidgetSize
- DiscordWidget
- publish-text-model.yml
- CGFloat
- DownloadWatcher
- WidgetBoardView
- .render
- .body
- CleanupGuard
- DockSettings
- DiscordVoiceTile
- steps
- Slot
- NotchShape
- ThemeArtSeasons.swift
- AirPodsWatcher
- DictationFormatterTests
- Kind
- Track
- VolumeKeys
- ThemeShots
- Ambience
- christmas_wallpaper.py
- with
- StatusItems.swift
- scriptorium_wallpaper.py
- cyberpunk_wallpaper.py
- .body
- How Zach actually dictates
- CaptureWidget
- make-signing-key.sh
- GlassFill
- pixel_font.py
- DockIcons
- Command
- Helper
- AppKit
- GlowStrength
- write
- Page
- Kind
- build-llm.sh
- bundle.sh
- AmbientWallpaper
- CardFill
- .fix
- tag
- Screen
- State
- .offerToQuit
- Holly
- .art
- rewrite_eval.py
- WidgetHost
- AVFoundation
- Preferred
- Style
- LevelEar
- LLMError
- PressGrow
- .take
- Haptics
- HistoryTools
- NookTheme
- EngineError
- pixel_wallpaper.py
- Theme.swift
- UpdateError
- .now
- Command
- Snippets

## God Nodes (most connected - your core abstractions)
1. `NotchSettings` - 108 edges
2. `NotchModel` - 60 edges
3. `WidgetKind` - 55 edges
4. `Dictator` - 45 edges
5. `ArtInk` - 42 edges
6. `NookTheme` - 41 edges
7. `ModelStore` - 40 edges
8. `NowPlaying` - 39 edges
9. `MainActivity` - 38 edges
10. `DictationScreen` - 38 edges

## Surprising Connections (you probably didn't know these)
- `House UI checklist` --references--> `DS`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `House UI checklist` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `One component system, every state` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `The rules` --references--> `FlowLayout`  [INFERRED]
  docs/ui-checklist.md → mac/Sources/Dictation/Design.swift
- `Adding things` --references--> `ModelStore`  [INFERRED]
  docs/ARCHITECTURE.md → mac/Sources/Dictation/ModelStore.swift

## Import Cycles
- None detected.

## Communities (239 total, 47 thin omitted)

### Community 0 - "String"
Cohesion: 0.16
Nodes (7): .body, CommonWords, NameFixer, Piece, WordLearner, Suggestion, .entry

### Community 1 - "WidgetBoard"
Cohesion: 0.15
Nodes (7): DockWidgetList, .body, .ordered, WidgetBoard, .available, .body, .body

### Community 2 - "MessagesReader"
Cohesion: 0.08
Nodes (14): MessagesReader, Access, granted, needed, unknown, .folder, Message, MessagesWidget (+6 more)

### Community 3 - "DictationFormatter"
Cohesion: 0.20
Nodes (12): DictationFormatter, Break, Command, Config, Dash, Join, Mark, Open (+4 more)

### Community 4 - "steps"
Cohesion: 0.36
Nodes (10): steps, steps, continue-on-error, id, if, name, run, shell (+2 more)

### Community 5 - "DockView"
Cohesion: 0.13
Nodes (10): DockOutline, DockView, .attached, .body, .divider, .flare, .glass, .side (+2 more)

### Community 6 - "Identifiable"
Cohesion: 0.07
Nodes (26): ControlCard, ControlsPanel, .bluetooth, .body, .power, .sound, .wifi, .wifiIcon (+18 more)

### Community 7 - "AmbientEffect"
Cohesion: 0.07
Nodes (23): AmbientEffect, bats, cloud, dust, embers, flicker, flyingLights, glint (+15 more)

### Community 8 - "Ui.kt"
Cohesion: 0.04
Nodes (46): afterTextChanged(), TextWatcher, ButtonKind, FILLED, OUTLINED, TEXT, TONAL, divider() (+38 more)

### Community 9 - "Dictation"
Cohesion: 0.29
Nodes (6): Builds, Dictation, How a dictation flows, Measured, Memory and disk, Where things are

### Community 11 - "teacher"
Cohesion: 0.12
Nodes (18): name, runs-on, strategy, timeout-minutes, baselines, teacher, model, shard (+10 more)

### Community 12 - "What the Mac version can reuse"
Cohesion: 0.33
Nodes (5): Speech engine and model, Text cleanup and voice commands, Things learned on the phone, What doesn't carry over, What the Mac version can reuse

### Community 15 - "MainActivity"
Cohesion: 0.07
Nodes (11): DictationScreen, Actions, Tone, GOOD, LIVE, NORMAL, WARN, Engine (+3 more)

### Community 16 - "Equatable"
Cohesion: 0.09
Nodes (10): DateBlock, .plain, .body, .body, NextMeeting, Access, denied, granted (+2 more)

### Community 17 - "NookDriver.swift"
Cohesion: 0.08
Nodes (43): DockRightClick, Catcher, KeyView, act(), alive(), all(), attr(), backdrop() (+35 more)

### Community 18 - "LLM"
Cohesion: 0.10
Nodes (8): LLM, API, .hasModel, .hostName, .isLoaded, .isLoadedNow, .modelURL, .residentBytes

### Community 19 - "DictationText"
Cohesion: 0.12
Nodes (5): DictationText, LLMCheck, LiveText, LiveTextTests, XCTest

### Community 20 - "Test"
Cohesion: 0.18
Nodes (3): NameFixerTest, SnippetsTest, WordLearnerTest

### Community 21 - "CardLabel"
Cohesion: 0.14
Nodes (15): BatteryCard, .body, CardLabel, .body, ControlButton, HomeTab, MeetingCard, .body (+7 more)

### Community 22 - "NotchSettings"
Cohesion: 0.04
Nodes (60): ExtrasOptions, .body, NotchSettings, .batteryAlert, .clipboardKeep, .clipboardOn, .clock24, .dictationInNotch (+52 more)

### Community 23 - "steps"
Cohesion: 0.22
Nodes (16): steps, GH_REPO, GH_TOKEN, SIGNING_P12_BASE64, SIGNING_P12_PASSWORD, steps, steps, steps (+8 more)

### Community 24 - "Engine"
Cohesion: 0.09
Nodes (7): Engine, API, .hostName, .isLoaded, .isLoadedNow, .residentBytes, Result

### Community 25 - "with"
Cohesion: 0.06
Nodes (42): concurrency, cancel-in-progress, group, env, KTLINT_SHA256, KTLINT_VERSION, RUFF_VERSION, jobs (+34 more)

### Community 26 - "ModelStore"
Cohesion: 0.09
Nodes (15): CryptoKit, .lastRecordingURL, ModelStore, .fileSize, .hasModel, .isDownloading, .modelSizeText, .modelURL (+7 more)

### Community 27 - "DockWidgetPopup"
Cohesion: 0.14
Nodes (10): DockWidgetPopup, DockWidgetTile, .body, .hovered, .hoverID, .open, .wide, PopupPanel (+2 more)

### Community 28 - "Equatable"
Cohesion: 0.14
Nodes (13): DictationFormatter, Command, Config, Piece, dash, join, lineBreak, mark (+5 more)

### Community 29 - "ThemeArtNight.swift"
Cohesion: 0.14
Nodes (23): CandleBattery, .body, CyberBars, CyberBattery, CyberDate, CyberMug, CyberNote, CyberRing (+15 more)

### Community 30 - "Recorder"
Cohesion: 0.10
Nodes (4): Recorder, .isRecording, Link, .peakLevel

### Community 31 - "String"
Cohesion: 0.12
Nodes (9): CleanupGuard, Re, Rejection, changedWords, cutTooMuch, droppedLineBreak, droppedSymbol, empty (+1 more)

### Community 32 - "HistoryEntry"
Cohesion: 0.05
Nodes (20): History, .stats, .url, HistoryEntry, .item, HistoryRow, .body, .meta (+12 more)

### Community 33 - "Recorder.kt"
Cohesion: 0.09
Nodes (11): Mics, Kind, BLUETOOTH, PHONE, USB, WIRED, Mic, Recorder (+3 more)

### Community 34 - "PillModel"
Cohesion: 0.09
Nodes (20): .body, .keySymbol, .body, .peek, KeyCap, .body, Phase, hidden (+12 more)

### Community 35 - "DockMiniWidgets.swift"
Cohesion: 0.15
Nodes (28): DockMini, .body, .preview, InfoBlock, .body, MiniBattery, MiniCalendar, MiniClock (+20 more)

### Community 36 - "NotchMotion"
Cohesion: 0.18
Nodes (5): EasedBubble, NotchMotion, .grow, .openIn, .openOut

### Community 37 - "Inserter"
Cohesion: 0.18
Nodes (6): Inserter, .hasAccessibility, Outcome, copied, pasted, pastedAndCopied

### Community 38 - "DockController"
Cohesion: 0.13
Nodes (8): DockController, .bottomGap, .screen, State, .menuOpen, DockPanel, .canBecomeKey, .canBecomeMain

### Community 39 - "Motion"
Cohesion: 0.14
Nodes (13): MenuBarHider, .isHidden, Motion, bars, breathe, .detail, .glows, .id (+5 more)

### Community 40 - "graph.yml"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, jobs, map, runs-on, steps, timeout-minutes (+14 more)

### Community 42 - "steps"
Cohesion: 0.07
Nodes (29): concurrency, cancel-in-progress, group, env, GH_REPO, GH_TOKEN, MODES, REST_MODES (+21 more)

### Community 43 - "dictllm.c"
Cohesion: 0.17
Nodes (8): main(), read_all(), read_line(), dictllm_close(), dictllm_free_string(), dictllm_generate(), dictllm_open(), verbose()

### Community 44 - "SettingsScreen.kt"
Cohesion: 0.07
Nodes (4): Page, SettingsScreen, TestActions, rounded()

### Community 45 - "FileTray"
Cohesion: 0.21
Nodes (8): FileTray, Item, FilesCard, .body, .dropHint, FileTile, .body, .body

### Community 46 - "rewrite-retry-eval.yml"
Cohesion: 0.12
Nodes (15): concurrency, cancel-in-progress, group, env, MODEL_URL, TEACHER, jobs, name (+7 more)

### Community 47 - "steps"
Cohesion: 0.09
Nodes (22): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+14 more)

### Community 48 - ".body"
Cohesion: 0.22
Nodes (8): .body, ArtDiamond, .body, FantasyBattery, .body, FantasyDate, .body, PixelDate

### Community 49 - "PixelGrid"
Cohesion: 0.23
Nodes (13): NotePaper, .art, .body, PixelBars, .body, PixelBattery, .body, pixelBox() (+5 more)

### Community 50 - "DictateTab"
Cohesion: 0.16
Nodes (6): DictateTab, .askBox, .notesShown, .recording, .usualRewrite, .wordCount

### Community 51 - "gen_data.py"
Cohesion: 0.12
Nodes (23): build(), damage(), fetch_soda(), ins_correction(), ins_false_start(), ins_filler(), ins_i_mean(), ins_like() (+15 more)

### Community 52 - "MenuReader"
Cohesion: 0.09
Nodes (17): MenuItem, MenuReader, .query, Status, loading, noAccess, noMenus, ready (+9 more)

### Community 53 - "NotchModel"
Cohesion: 0.05
Nodes (33): NotchModel, .earWidth, Flash, charging, done, level, lowBattery, newMessage (+25 more)

### Community 54 - "train.py"
Cohesion: 0.15
Nodes (7): answer_index(), batches(), encode(), loss_fn(), Picked, read(), val_loss()

### Community 55 - "steps"
Cohesion: 0.07
Nodes (26): runs-on, steps, env, BUILD, GH_REPO, GH_TOKEN, RUN_ID, jobs (+18 more)

### Community 56 - "ArtInk"
Cohesion: 0.12
Nodes (18): .shown, ArtInk, .goldBand, .body, .body, .body, .body, .body (+10 more)

### Community 57 - "NotchPanel"
Cohesion: 0.09
Nodes (5): .body, FirstClickHostingView, NotchPanel, .canBecomeKey, .canBecomeMain

### Community 60 - "DockModel"
Cohesion: 0.16
Nodes (5): DockModel, Item, .trashURL, DockIcon, .body

### Community 61 - ".shootNotch"
Cohesion: 0.15
Nodes (6): ActiveWindow, .canBecomeKey, .canBecomeMain, .isKeyWindow, .isMainWindow, Screens

### Community 62 - "publish"
Cohesion: 0.17
Nodes (12): publish, publish-look, permissions, contents, if, if, needs, permissions (+4 more)

### Community 65 - "runner"
Cohesion: 0.17
Nodes (12): runner, on, pull_request, push, workflow_dispatch, paths, branches, paths (+4 more)

### Community 66 - "cleanup_eval.py"
Cohesion: 0.17
Nodes (10): ask(), guarded(), key(), layout(), main(), norm_numbers(), only_deletions(), parse_cases() (+2 more)

### Community 67 - "MainActivity.kt"
Cohesion: 0.08
Nodes (3): SettingsActivity, Listener, matchSystemBars()

### Community 68 - "re"
Cohesion: 0.27
Nodes (7): check(), has(), names(), numbers(), shape(), spelled(), tokens()

### Community 69 - "mac.yml"
Cohesion: 0.18
Nodes (10): concurrency, cancel-in-progress, group, env, CRISPASR_SHA, LLAMA_TAG, LLM_REPO, MODEL_URL (+2 more)

### Community 70 - "jobs"
Cohesion: 0.25
Nodes (8): runs-on, timeout-minutes, jobs, build, look, needs, runs-on, timeout-minutes

### Community 71 - "NotchView.swift"
Cohesion: 0.15
Nodes (16): ClosedNotch, .leftEar, .musicEars, .musicShared, .rightEar, .timerEars, CoverArt, .body (+8 more)

### Community 72 - "Side by side: our app vs Wispr Flow vs Eloquent"
Cohesion: 0.40
Nodes (4): Cleanup, Rewrites (in-app only), Side by side: our app vs Wispr Flow vs Eloquent, What to note for each line

### Community 73 - "Leftovers"
Cohesion: 0.27
Nodes (3): Leftovers, Item, Scan

### Community 74 - "ClipboardHistory"
Cohesion: 0.14
Nodes (6): ClipboardHistory, Clip, NookData, .folder, ClipRow, .body

### Community 75 - "DockHider"
Cohesion: 0.11
Nodes (5): DockHider, .isHidden, .snapshotURL, Log, os

### Community 76 - "json"
Cohesion: 0.10
Nodes (7): ask(), prompt(), read_line(), rows(), area(), main(), note_names()

### Community 77 - "WidgetKind"
Cohesion: 0.08
Nodes (23): DockWidgetPanel, WidgetKind, battery, .blurb, calendar, capture, dictation, discord (+15 more)

### Community 78 - "GlowView"
Cohesion: 0.15
Nodes (10): GlowView, .barWidth, .color, .edge, .full, .isFlipped, .motion, .sparkWidth (+2 more)

### Community 79 - "DockMiniParts.swift"
Cohesion: 0.06
Nodes (34): BatteryGlyph, .body, .plain, CoffeeCup, .body, .plain, CupShape, DockLook (+26 more)

### Community 80 - "NookTimer"
Cohesion: 0.07
Nodes (19): .body, FocusDND, FocusLog, Entry, .folder, .today, .todayMinutes, FocusRounds (+11 more)

### Community 81 - "TextModel"
Cohesion: 0.11
Nodes (3): Download, TextModel, Failed

### Community 82 - "like_eval.py"
Cohesion: 0.27
Nodes (10): ask(), ask_filler(), classify_case(), delete_like(), main(), mark(), only_deletions(), parse_cases() (+2 more)

### Community 83 - "numpy"
Cohesion: 0.23
Nodes (9): col(), down(), fbm(), fbm1d(), lerp(), ridge_mask(), smooth(), tower() (+1 more)

### Community 84 - "with"
Cohesion: 0.14
Nodes (20): steps, RESUME, continue-on-error, env, if, name, run, timeout-minutes (+12 more)

### Community 85 - "inputs"
Cohesion: 0.09
Nodes (22): default, description, required, default, description, required, extra_run, extra_run2 (+14 more)

### Community 87 - "rewrite-train.yml"
Cohesion: 0.12
Nodes (16): concurrency, cancel-in-progress, group, env, SECOND_JUDGE, TEACHER, jobs, train (+8 more)

### Community 88 - "gen_rewrites.py"
Cohesion: 0.23
Nodes (7): chat(), main(), note_prompt(), rewrite_prompt(), run(), target(), user_text()

### Community 89 - "steps"
Cohesion: 0.08
Nodes (25): concurrency, cancel-in-progress, group, GH_REPO, GH_TOKEN, jobs, shots, name (+17 more)

### Community 90 - "Dictator"
Cohesion: 0.17
Nodes (4): Dictator, PillPanel, .canBecomeKey, .canBecomeMain

### Community 91 - ".sync"
Cohesion: 0.13
Nodes (4): FolderWatch, ScreenshotShelf, .folder, XAttr

### Community 92 - "AmbientLayerView"
Cohesion: 0.13
Nodes (8): AmbientLayerView, .isFlipped, .picture, .seen, .spots, .steady, .body, AmbientView

### Community 94 - "with"
Cohesion: 0.25
Nodes (8): with, distribution, gradle-version, if-no-files-found, java-version, key, name, path

### Community 95 - "build.yml"
Cohesion: 0.29
Nodes (5): concurrency, cancel-in-progress, group, name, build-android.sh script

### Community 96 - "jobs"
Cohesion: 0.29
Nodes (7): runs-on, timeout-minutes, jobs, build, text-helper, runs-on, timeout-minutes

### Community 98 - "BarsView"
Cohesion: 0.21
Nodes (4): BreathingGlow, MusicBars, BarsView, .intrinsicContentSize

### Community 99 - "publish"
Cohesion: 0.29
Nodes (7): publish, permissions, contents, if, needs, permissions, runs-on

### Community 100 - "CaseIterable"
Cohesion: 0.06
Nodes (30): SettingsPage, closed, dictation, dock, extras, general, home, menuBar (+22 more)

### Community 101 - "on"
Cohesion: 0.33
Nodes (6): on, pull_request, push, workflow_dispatch, branches, paths

### Community 103 - ".swiftlint.yml"
Cohesion: 0.20
Nodes (9): excluded, identifier_name, min_length, included, line_length, error, warning, type_name (+1 more)

### Community 104 - "env"
Cohesion: 0.40
Nodes (5): env, CRISPASR_SHA, ENGINE_FLAGS, LLAMA_TAG, TEXT_MODEL_URL

### Community 105 - "ModelHost"
Cohesion: 0.22
Nodes (3): FakeModel, .isLoadedNow, ModelHostTests

### Community 106 - ".body"
Cohesion: 0.17
Nodes (7): ApplicationServices, AppWindows, Window, DiscordControl, DockBadges, .openDiscord, .body

### Community 107 - "env"
Cohesion: 0.67
Nodes (3): GH_REPO, GH_TOKEN, env

### Community 108 - "WidgetSettings"
Cohesion: 0.18
Nodes (14): WidgetSettings, .calendarDots, .capture, CaptureTarget, appleNotes, .id, obsidian, .title (+6 more)

### Community 111 - "AppSettings"
Cohesion: 0.11
Nodes (17): AppSettings, .cleanMode, .hotkey, .liveText, .micUID, .oneModelAtATime, .playSounds, .restoreClipboard (+9 more)

### Community 112 - "SetupCard"
Cohesion: 0.15
Nodes (9): TimeLeft, .textModelStatus, SetupCard, .allSet, .doneCount, .downloadFraction, .modelDetail, StepRow (+1 more)

### Community 113 - "Ear"
Cohesion: 0.18
Nodes (11): Ear, battery, date, .icon, .id, meeting, music, none (+3 more)

### Community 116 - "CameraView"
Cohesion: 0.22
Nodes (4): CameraPreview, CameraView, MirrorCard, .body

### Community 117 - "ThemeViews.swift"
Cohesion: 0.08
Nodes (26): .body, Blossom, ChristmasPanel, .body, CyberPanel, .body, JapanPanel, .body (+18 more)

### Community 120 - "NameFixer"
Cohesion: 0.22
Nodes (5): CommonWords, NameFixer, Piece, WordLearner, Suggestion

### Community 122 - "ModelHost"
Cohesion: 0.11
Nodes (13): Adding things, Architecture, Checks, Known gaps, Rules that keep it healthy, Training, HostedModel, LockedFlag (+5 more)

### Community 125 - "Kind"
Cohesion: 0.21
Nodes (5): StrayFiles, Kind, model, releaseZip, StrayFilesTests

### Community 126 - "WeatherReader"
Cohesion: 0.18
Nodes (6): .body, WeatherReader, .fahrenheit, Report, .body, .pickPlace

### Community 130 - "NookCommand"
Cohesion: 0.17
Nodes (8): Apps, NookCommand, focus, music, .notice, open, stopTimer, timer

### Community 132 - "NookNotes"
Cohesion: 0.14
Nodes (16): .body, NookNotes, .note, .openCount, Saved, Todo, NoteCard, .body (+8 more)

### Community 133 - "Mic"
Cohesion: 0.18
Nodes (3): Mic, Mics, Wav

### Community 134 - ".body"
Cohesion: 0.11
Nodes (14): BatteryBadge, .body, ClockText, .body, StatusStrip, .bluetooth, .body, .percent (+6 more)

### Community 138 - "FeatureSettings"
Cohesion: 0.09
Nodes (17): FeatureSettings, .airPods, .brightness, .chargingBar, .focusDND, .focusLog, .focusLogFolder, .focusRounds (+9 more)

### Community 139 - "Shape"
Cohesion: 0.18
Nodes (11): FantasyMug, .body, FantasyTile, .body, PixelMug, PixelTile, Sparkle, TankardHandle (+3 more)

### Community 140 - "AmbientSpot"
Cohesion: 0.18
Nodes (12): .body, AmbientOverlay, AmbientSpot, View, AmbientSlot, battery, cup, note (+4 more)

### Community 141 - "Permissions"
Cohesion: 0.11
Nodes (8): Permissions, .micStatus, .done, LevelBar, .body, SettingsTab, .body, .body

### Community 142 - "Accent"
Cohesion: 0.07
Nodes (29): Accent, blue, .color, custom, graphite, green, .id, orange (+21 more)

### Community 143 - "Phase"
Cohesion: 0.33
Nodes (5): Phase, idle, .isRecording, recording, working

### Community 144 - "DropSend"
Cohesion: 0.11
Nodes (14): DropSend, Way, airDrop, .icon, .id, mail, messages, .service (+6 more)

### Community 145 - "EdgeStrip"
Cohesion: 0.12
Nodes (4): DockMenuItem, EdgeStrip, .canBecomeKey, StripView

### Community 146 - "OpenDelay"
Cohesion: 0.14
Nodes (13): OpenDelay, .id, instant, relaxed, .seconds, short, .title, StayOpen (+5 more)

### Community 148 - ".body"
Cohesion: 0.15
Nodes (9): DictationWidget, .last, .status, TrayWidget, WeatherWidget, BatteryWidget, MusicWidget, WidgetView (+1 more)

### Community 149 - ".turnOn"
Cohesion: 0.16
Nodes (5): BatteryMonitor, BatteryState, .detail, .symbol, Demo

### Community 150 - "WidgetHeader"
Cohesion: 0.22
Nodes (3): FocusLogWidget, .body, .list

### Community 151 - "WorldClockWidget"
Cohesion: 0.31
Nodes (3): WorldClockWidget, .addMenu, .body

### Community 153 - "NotchGeometry"
Cohesion: 0.24
Nodes (3): NotchGeometry, .summary, .screenFrame

### Community 154 - "Updater"
Cohesion: 0.20
Nodes (8): UpdateRow, .body, .title, Updater, .automatic, Build, .currentBuild, Security

### Community 155 - "TextTask"
Cohesion: 0.10
Nodes (13): RewriteCheck, TextTask, CASUAL, CLEANUP, FORMAL, FRIENDLY, INSTRUCT, KEYPOINTS (+5 more)

### Community 156 - ".deliver"
Cohesion: 0.23
Nodes (3): NookField, .question, .body

### Community 157 - "japan_wallpaper.py"
Cohesion: 0.11
Nodes (17): add(), col(), fbm(), glow(), hill(), keep(), lerp(), limb() (+9 more)

### Community 158 - "CalendarWidget"
Cohesion: 0.17
Nodes (6): CalendarWidget, .body, .calendar, .body, WidgetHeader, .body

### Community 159 - "DiscordKeys"
Cohesion: 0.23
Nodes (3): DiscordKeys, .appURL, .running

### Community 160 - "HotkeyChoice"
Cohesion: 0.09
Nodes (11): Notes for Copilot, Hotkey, HotkeyChoice, .deviceMask, fn, .id, .keyCode, .label (+3 more)

### Community 161 - "Snippets"
Cohesion: 0.35
Nodes (3): Snippets, Entry, SnippetsTests

### Community 162 - "FlowLayout"
Cohesion: 0.10
Nodes (8): AdaptiveLabelStyle, DS, FlowLayout, Row, HoverGrow, View, .body, .body

### Community 163 - "AppDelegate"
Cohesion: 0.09
Nodes (4): AppDelegate, LoginItem, .isOn, MicWatcher

### Community 164 - "with"
Cohesion: 0.15
Nodes (16): judge, needs, runs-on, steps, timeout-minutes, if, name, run (+8 more)

### Community 165 - "NowPlaying"
Cohesion: 0.16
Nodes (5): NowPlaying, .available, .framework, .isPlaying, .script

### Community 166 - "Task"
Cohesion: 0.13
Nodes (14): Task, casual, cleanup, formal, friendly, instruct, .instruction, keypoints (+6 more)

### Community 167 - "WidgetSize"
Cohesion: 0.18
Nodes (11): .widgetSizes, WidgetSize, .factor, .id, large, .letter, medium, .next (+3 more)

### Community 168 - "DiscordWidget"
Cohesion: 0.26
Nodes (5): DiscordTest, DiscordWidget, .body, .count, DockBadge

### Community 169 - "publish-text-model.yml"
Cohesion: 0.14
Nodes (12): env, TAG, TRAIN_RUN, jobs, publish, name, permissions, actions (+4 more)

### Community 170 - "CGFloat"
Cohesion: 0.13
Nodes (16): NotchDictationTab, .body, EarWidthKey, MeasuredWidthKey, NotchStyle, .amber, .card, .cardRadius (+8 more)

### Community 172 - "WidgetBoardView"
Cohesion: 0.25
Nodes (7): EditStrip, TileDrop, WidgetBoardView, .addButton, .body, .emptyBoard, WidgetTile

### Community 173 - ".render"
Cohesion: 0.30
Nodes (4): History, Entry, HistoryActivity, dp()

### Community 174 - ".body"
Cohesion: 0.13
Nodes (12): FocusExtrasRows, NoteMirror, .lastWrite, .url, HomeSizeSection, .body, NoteVaultSection, .body (+4 more)

### Community 175 - "CleanupGuard"
Cohesion: 0.22
Nodes (7): CleanupGuard, Rejection, CHANGED_WORDS, CUT_TOO_MUCH, DROPPED_LINE_BREAK, DROPPED_SYMBOL, EMPTY

### Community 176 - "DockSettings"
Cohesion: 0.05
Nodes (34): DockOptions, .body, DockSettings, .discordVoice, .effectiveOpacity, .effectiveStyle, .enabled, .glassOpacity (+26 more)

### Community 177 - "DiscordVoiceTile"
Cohesion: 0.38
Nodes (3): app, DiscordVoiceTile, .hoverText

### Community 178 - "steps"
Cohesion: 0.17
Nodes (12): GH_TOKEN, steps, env, name, run, uses, with, github-token (+4 more)

### Community 179 - "Slot"
Cohesion: 0.14
Nodes (10): DockNameTag, .body, DockTrash, .body, Slot, discordVoice, divider, .id (+2 more)

### Community 180 - "NotchShape"
Cohesion: 0.18
Nodes (3): NotchShape, .animatableData, .body

### Community 181 - "ThemeArtSeasons.swift"
Cohesion: 0.10
Nodes (24): .art, .art, .body, .body, FantasyBars, .body, BambooBattery, .body (+16 more)

### Community 183 - "DictationFormatterTests"
Cohesion: 0.29
Nodes (3): DictationFormatterTests, Case, ParseError

### Community 184 - "Kind"
Cohesion: 0.22
Nodes (9): Kind, DASH, JOIN, MARK, NEWLINE, OPEN, PARAGRAPH, PAREN (+1 more)

### Community 185 - "Track"
Cohesion: 0.33
Nodes (3): .body, Track, trackTime()

### Community 187 - "ThemeShots"
Cohesion: 0.14
Nodes (7): ThemeShots, .menuBarStrip, NotchState, closed, home, tray, Shot

### Community 188 - "Ambience"
Cohesion: 0.33
Nodes (3): Ambience, .alive, .liveWallpaper

### Community 189 - "christmas_wallpaper.py"
Cohesion: 0.14
Nodes (14): add(), cabin(), col(), fbm(), fir(), glow(), hill(), lerp() (+6 more)

### Community 190 - "with"
Cohesion: 0.40
Nodes (5): with, if-no-files-found, key, name, path

### Community 191 - "StatusItems.swift"
Cohesion: 0.27
Nodes (5): AudioToolbox, CoreAudio, CoreWLAN, IOBluetooth, VolumeTest

### Community 192 - "scriptorium_wallpaper.py"
Cohesion: 0.11
Nodes (11): col(), F(), fbm(), over(), P(), perspective_coeffs(), pointed_arch(), script_line() (+3 more)

### Community 193 - "cyberpunk_wallpaper.py"
Cohesion: 0.12
Nodes (12): add(), col(), fbm(), glow(), glyph(), lerp(), over(), sign() (+4 more)

### Community 194 - ".body"
Cohesion: 0.31
Nodes (7): PageHeader, .body, Panel, Token, .body, .body, .body

### Community 195 - "How Zach actually dictates"
Cohesion: 0.22
Nodes (6): graphify, UI, How a UI change gets made, How Zach actually dictates, Mac (MacBook M3, 8 GB), Phone (Galaxy S26 Ultra, often with Galaxy Buds)

### Community 196 - "CaptureWidget"
Cohesion: 0.33
Nodes (3): Capture, CaptureWidget, .status

### Community 198 - "GlassFill"
Cohesion: 0.09
Nodes (19): AppKitGlass, BottomRounded, FrostedBlur, .body, GlassFill, .body, .edgeLight, .k (+11 more)

### Community 199 - "pixel_font.py"
Cohesion: 0.38
Nodes (3): build(), draw(), rows()

### Community 201 - "Command"
Cohesion: 0.25
Nodes (6): Command, next, pause, play, previous, toggle

### Community 203 - "AppKit"
Cohesion: 0.08
Nodes (11): AppKit, Combine, CoreText, EventKit, Foundation, ImageIO, IOKit.ps, ServiceManagement (+3 more)

### Community 204 - "GlowStrength"
Cohesion: 0.18
Nodes (10): GlowStrength, bold, .core, .id, normal, .radius, .rim, .spill (+2 more)

### Community 205 - "write"
Cohesion: 0.20
Nodes (10): write, mode, flag, label, fail-fast, matrix, name, runs-on (+2 more)

### Community 206 - "Page"
Cohesion: 0.25
Nodes (8): Page, dictate, history, .icon, .id, settings, snippets, words

### Community 207 - "Kind"
Cohesion: 0.20
Nodes (9): Kind, dash, join, mark, newline, open, paragraph, paren (+1 more)

### Community 211 - "CardFill"
Cohesion: 0.13
Nodes (15): .body, ClipboardOrSend, .body, DropTargets, .body, .body, BluetoothGlyph, .body (+7 more)

### Community 213 - "tag"
Cohesion: 0.22
Nodes (9): tag, train_run, on, workflow_dispatch, description, required, description, required (+1 more)

### Community 215 - "State"
Cohesion: 0.29
Nodes (7): State, available, checking, failed, idle, installing, upToDate

### Community 217 - "Holly"
Cohesion: 0.29
Nodes (6): ChristmasDate, .body, ScrollDate, .body, Holly, .body

### Community 218 - ".art"
Cohesion: 0.40
Nodes (5): .art, FantasyRing, .body, PixelRing, .body

### Community 219 - "rewrite_eval.py"
Cohesion: 0.25
Nodes (8): app_problem(), ask(), cmd_judge(), cmd_run(), main(), missing_numbers(), read_dictations(), retry_request()

### Community 220 - "WidgetHost"
Cohesion: 0.24
Nodes (5): CoreGraphics, WidgetHost, dock, .gap, notch

### Community 221 - "AVFoundation"
Cohesion: 0.10
Nodes (13): AVFoundation, Layers, Tip, MainView, .body, SidebarFooter, .body, .dot (+5 more)

### Community 222 - "Preferred"
Cohesion: 0.33
Nodes (5): Preferred, .id, spotify, system, .title

### Community 223 - "Style"
Cohesion: 0.33
Nodes (6): Style, black, .detail, glass, .id, .title

### Community 226 - "LLMError"
Cohesion: 0.33
Nodes (6): LLMError, .errorDescription, generateFailed, libraryMissing, modelMissing, openFailed

### Community 227 - "PressGrow"
Cohesion: 0.15
Nodes (7): .body, .body, PressGrow, StatusButtonStyle, TimerCard, .body, .idle

### Community 230 - "HistoryTools"
Cohesion: 0.60
Nodes (3): HistoryTools, Item, Stats

### Community 236 - "NookTheme"
Cohesion: 0.11
Nodes (18): NookTheme, christmas, cyberpunk, .detail, fantasy, .id, japan, pixel (+10 more)

### Community 239 - "EngineError"
Cohesion: 0.15
Nodes (12): RecorderError, .errorDescription, noMic, startFailed, timedOut, EngineError, .errorDescription, libraryMissing (+4 more)

### Community 241 - "pixel_wallpaper.py"
Cohesion: 0.25
Nodes (6): cloud(), pine(), put(), rect(), ridge(), shade()

### Community 243 - "Theme.swift"
Cohesion: 0.32
Nodes (3): Font, PixelFont, ThemeLook

### Community 251 - "UpdateError"
Cohesion: 0.29
Nodes (7): UpdateError, badReply, .errorDescription, notOurs, readOnly, signature, unzip

### Community 252 - ".now"
Cohesion: 0.33
Nodes (3): Darwin, MemoryRelief, WallpaperTest

### Community 254 - "Command"
Cohesion: 0.33
Nodes (6): Command, next, pause, play, previous, toggle

## Knowledge Gaps
- **680 isolated node(s):** `ServiceManagement`, `.micStatus`, `.isOn`, `.block`, `.corner` (+675 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 1575 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **47 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `AppKit` connect `AppKit` to `NookCommand`, `NookNotes`, `AmbientEffect`, `Mover`, `AmbientSpot`, `NookDriver.swift`, `DictationText`, `.body`, `CardLabel`, `NotchSettings`, `Updater`, `HotkeyChoice`, `FlowLayout`, `DockMiniWidgets.swift`, `DiscordWidget`, `WidgetBoardView`, `MenuReader`, `SpotifyReader`, `StatusItems.swift`, `NotchView.swift`, `DockHider`, `DockMiniParts.swift`, `.offerToQuit`, `WidgetHost`, `AVFoundation`, `Haptics`, `.body`, `.run`?**
  _High betweenness centrality (0.110) - this node is a cross-community bridge._
- **Are the 8 inferred relationships involving `NotchSettings` (e.g. with `.body` and `.body`) actually correct?**
  _`NotchSettings` has 8 INFERRED edges - model-reasoned connections that need verification._
- **What connects `ServiceManagement`, `.micStatus`, `.isOn` to the rest of the system?**
  _680 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `WidgetBoard` be split into smaller, more focused modules?**
  _Cohesion score 0.14761904761904762 - nodes in this community are weakly interconnected._
- **Why does `Dictator` connect `Dictator` to `NookNotes`, `Phase`, `DictationText`, `.body`, `WidgetHeader`, `Engine`, `ModelStore`, `DockWidgetPopup`, `.deliver`, `Recorder`, `HotkeyChoice`, `AppDelegate`, `DockController`, `DictateTab`, `NotchPanel`, `ThemeShots`, `.shootNotch`, `CaptureWidget`, `AVFoundation`?**
  _High betweenness centrality (0.071) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `NotchModel` (e.g. with `.init()` and `.order`) actually correct?**
  _`NotchModel` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Should `MessagesReader` be split into smaller, more focused modules?**
  _Cohesion score 0.08292682926829269 - nodes in this community are weakly interconnected._