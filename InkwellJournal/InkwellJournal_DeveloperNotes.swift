//
//  InkwellJournal_DeveloperNotes.swift
//  InkwellJournal
//
//  Developer Notes — Persistent Memory for AI Assistants
//  Created: 2025 SEP 27 (Claude Code)
//  Updated: 2026 MAR 20 (Claude Code)
//

// ============================================================================
// MARK: - PROJECT IDENTITY
// ============================================================================
//
//  Name:           InkwellJournal
//  Bundle ID:      com.inkwell.InkwellJournal
//  Platform:       iOS (Universal)
//  Version:        1.0
//  Deployment:     iOS 26.0
//  Language:       Swift 5.0, SwiftUI
//  Storage:        SwiftData + CloudKit
//  CloudKit:       iCloud.com.inkwell.InkwellJournal
//  Status:         Early development — scaffolding only, not feature-complete
//  Location:       /Users/michaelfluharty/Developer/InkwellJournal/
//  GitHub:         fluhartyml/InkwellJournal

// ============================================================================
// MARK: - DESCRIPTION
// ============================================================================
//
//  iOS journal app with photo support (camera, library). SwiftData with
//  CloudKit sync. Mood tracking per entry.
//
//  IMPORTANT: ContentView currently shows a clock display (HH:mm with
//  sliders), NOT a journal entry list. The JournalEntry model and
//  EntryEditorView exist but are not wired into ContentView yet.

// ============================================================================
// MARK: - ARCHITECTURE
// ============================================================================
//
//  InkwellJournalApp.swift         — App entry with SwiftData CloudKit ModelContainer,
//                                    graceful error fallback to in-memory
//  ContentView.swift               — Currently: time display with blinking colon.
//                                    NEEDS: journal entry list view
//  EntryEditorView.swift           — Form: title, content (220pt min), mood picker
//                                    (Neutral/Happy/Sad/Excited/Calm), cancel/done
//  SettingsView.swift              — Sliders: font scale, color shade, background shade
//  JournalEntry.swift              — @Model: title, content, dateCreated, mood,
//                                    imageData (optional), computed: formattedDate, image
//  InkwellBinary_DeveloperNotes.swift — Workflow and policy documentation

// ============================================================================
// MARK: - KEY FEATURES
// ============================================================================
//
//  Data Model (JournalEntry):
//    - title, content, dateCreated (auto), mood (default: "Neutral")
//    - imageData (optional binary for photo)
//    - formattedDate and image computed properties
//
//  Entry Editor:
//    - Title field, content TextEditor, mood segmented picker
//    - "New Entry" vs "Edit Entry" conditional title
//    - Cancel/Done toolbar buttons
//
//  Settings:
//    - Font scale, color shade, background shade sliders
//    - Restore defaults button
//
//  Permissions: Camera + Photo Library (declared in Info.plist)

// ============================================================================
// MARK: - EASTER EGG
// ============================================================================
//
//  "Engineered with Claude by Anthropic" — needs to be added to app UI

// ============================================================================
// MARK: - ABOUT THIS APP
// ============================================================================
//
//  InkwellJournal v1.0
//
//  Engineered with Claude by Anthropic
//  Copyright (c) 2025 Michael Fluharty
//  Licensed under CC BY-SA 4.0
//  Website: https://fluharty.me
//  Contact: michael@fluharty.me

// ============================================================================
// MARK: - SHAKEDOWN CHECKLIST
// ============================================================================
//
//  Core:
//  [ ] App launches without crash
//  [ ] SwiftData ModelContainer initializes
//  [ ] ContentView displays (currently clock — NEEDS journal list)
//
//  Entry Editor:
//  [ ] EntryEditorView opens as sheet
//  [ ] Title field accepts input
//  [ ] Content TextEditor accepts input
//  [ ] Mood picker shows all 5 moods
//  [ ] Cancel dismisses without saving
//  [ ] Done saves entry to SwiftData
//
//  Settings:
//  [ ] Settings sheet opens
//  [ ] All 3 sliders work
//  [ ] Restore Defaults resets sliders
//
//  Data:
//  [ ] Entries persist between launches
//  [ ] CloudKit sync across devices
//
//  TODO (not yet built):
//  [ ] Journal entry list view (replace clock)
//  [ ] Navigation: list → detail → edit
//  [ ] Camera photo capture
//  [ ] Photo library picker
//  [ ] Image display in entries
//  [ ] Add "Angry" mood
//  [ ] Front camera default for selfies

// ============================================================================
// MARK: - KNOWN ISSUES
// ============================================================================
//
//  - ContentView shows clock UI instead of journal list (major)
//  - Camera integration stubbed only (permissions, no UI)
//  - Photo library integration stubbed only
//  - "Angry" mood not added
//  - Camera defaults to rear (should be front)
//  - Tests are empty stubs
//  - No app icon images

// ============================================================================
// MARK: - DEVELOPER NOTES LOG
// ============================================================================
//
//  2026 MAR 20 — Developer notes rewritten with shakedown checklist. Identified
//                ContentView clock/journal discrepancy. (Claude Code)
//  2025 OCT 02 — EntryDetailView navigation fix, back chevron working. (ChatGPT)
//  2025 SEP 27 — Project created with SwiftData + CloudKit. (Claude Code)
//
