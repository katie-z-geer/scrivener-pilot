-- Scrivener 3 macOS Keyboard Shortcuts
-- Comprehensive reference compiled from official Literature & Latte documentation
-- Uses macOS modifier symbols: ⌘ (Command) ⌥ (Option) ⌃ (Control) ⇧ (Shift)

local shortcuts = {}

shortcuts.categories = {

  -------------------------------------------------------------------
  -- 1. NAVIGATION
  -------------------------------------------------------------------
  {
    name = "Navigation",
    items = {
      { keys = "⌃⇥",     desc = "Cycle focus through Binder / Editor / Inspector" },
      { keys = "⌃⌥⌘B",   desc = "Move focus to Binder" },
      { keys = "⌃⌥⌘E",   desc = "Move focus to Editor" },
      { keys = "⌃⌥⌘R",   desc = "Move focus to Other Editor" },
      { keys = "⌃⌥⌘T",   desc = "Move focus to Header Bar Title" },
      { keys = "⌃⌥⌘D",   desc = "Move focus to Copyholder" },
      { keys = "⌥⌘↑",    desc = "Go to Previous Document" },
      { keys = "⌥⌘↓",    desc = "Go to Next Document" },
      { keys = "⌃⌘R",    desc = "Go to Enclosing Group" },
      { keys = "⌥⌘R",    desc = "Reveal in Binder" },
      { keys = "⌘4",      desc = "Go to Editor Selection" },
      { keys = "⌘]",      desc = "Forward in Document History" },
      { keys = "⌘[",      desc = "Backward in Document History" },
      { keys = "⌥⌘]",    desc = "Other Editor: Forward in History" },
      { keys = "⌥⌘[",    desc = "Other Editor: Backward in History" },
      { keys = "⌃⌥⌘↑",  desc = "Other Editor: Scroll Up / Previous Page" },
      { keys = "⌃⌥⌘↓",  desc = "Other Editor: Scroll Down / Next Page" },
      { keys = "⌃⌥↑",    desc = "Previous Outline Group" },
      { keys = "⌃⌥↓",    desc = "Next Outline Group" },
      { keys = "⌘⏎",     desc = "Play Media File" },
      { keys = "⌥⇧⌘]",  desc = "Fast Forward Media" },
      { keys = "⌥⇧⌘[",  desc = "Rewind Media" },
    },
  },

  -------------------------------------------------------------------
  -- 2. WRITING & EDITING
  -------------------------------------------------------------------
  {
    name = "Writing & Editing",
    items = {
      -- Composition & Modes
      { keys = "⌥⌘F",    desc = "Enter / Exit Composition Mode" },
      { keys = "⌃⌘T",    desc = "Toggle Typewriter Scrolling" },
      { keys = "⌘8",      desc = "Toggle Script Mode" },
      { keys = "⇧⌘Y",    desc = "Show Script Elements Menu" },

      -- Text Formatting
      { keys = "⌘B",      desc = "Bold" },
      { keys = "⌘I",      desc = "Italic" },
      { keys = "⌘U",      desc = "Underline" },
      { keys = "⇧⌘_",    desc = "Strikethrough" },
      { keys = "⌘+",      desc = "Increase Font Size" },
      { keys = "⌘-",      desc = "Decrease Font Size" },
      { keys = "⌘T",      desc = "Show Fonts Panel" },
      { keys = "⇧⌘C",    desc = "Show Colors Panel" },
      { keys = "⇧⌘H",    desc = "Highlight Text" },

      -- Alignment
      { keys = "⌘{",      desc = "Align Left" },
      { keys = "⇧⌘\\",   desc = "Center" },
      { keys = "⌘}",      desc = "Align Right" },
      { keys = "⇧⌥⌘\\", desc = "Justify" },

      -- Indentation
      { keys = "⌃⌘→",    desc = "Increase Indent" },
      { keys = "⌃⌘←",    desc = "Decrease Indent" },
      { keys = "⌃⌥⌘→",  desc = "Increase First Line Indent" },
      { keys = "⌃⌥⌘←",  desc = "Decrease First Line Indent" },

      -- Copy/Paste Formatting
      { keys = "⌥⌘C",    desc = "Copy Font" },
      { keys = "⌥⌘V",    desc = "Paste Font" },
      { keys = "⌃⌘C",    desc = "Copy Paragraph Attributes (Ruler)" },
      { keys = "⌃⌘V",    desc = "Paste Paragraph Attributes (Ruler)" },
      { keys = "⌃⌥⌘C",  desc = "Copy Formatting" },
      { keys = "⌃⌥⌘V",  desc = "Paste Formatting" },
      { keys = "⇧⌥⌘V",  desc = "Paste and Match Style" },

      -- Styles
      { keys = "⌃S",      desc = "Show / Hide Styles Panel" },
      { keys = "⇧⌘Y",    desc = "Show Styles Menu" },
      { keys = "⌥⌘0",    desc = "Remove Style (No Style)" },

      -- Selection & Completion
      { keys = "⌘A",      desc = "Select All" },
      { keys = "⌥⌘A",    desc = "Select with Subdocuments" },
      { keys = "⌥⎋",     desc = "Auto-Complete Word" },
      { keys = "⌃⎋",     desc = "Complete Document Title" },

      -- Find & Replace
      { keys = "⌘F",      desc = "Find" },
      { keys = "⌘G",      desc = "Find Next" },
      { keys = "⇧⌘G",    desc = "Find Previous" },
      { keys = "⌘E",      desc = "Use Selection for Find" },
      { keys = "⌘J",      desc = "Jump to Selection" },
      { keys = "⇧⌘F",    desc = "Project Search" },
      { keys = "⌃⌥G",    desc = "Quick Search" },
      { keys = "⌃⌥⌘F",  desc = "Find by Formatting" },
      { keys = "⌥⇧⌘G",  desc = "Find Next Formatting" },
      { keys = "⌃⇧⌘G",  desc = "Find Previous Formatting" },

      -- Spelling
      { keys = "⌘:",      desc = "Show Spelling and Grammar" },
      { keys = "⌘;",      desc = "Check Document Now" },
      { keys = "⌘\\",     desc = "Toggle Check Spelling While Typing" },
      { keys = "⌃⌘L",    desc = "Linguistic Focus" },

      -- Split Editors
      { keys = "⌥⌘=",    desc = "Split Horizontally" },
      { keys = "⌘\"",     desc = "Split Vertically" },
      { keys = "⌘'",      desc = "No Split (Remove Split)" },
      { keys = "⌥⌘L",    desc = "Lock Editor in Place" },
      { keys = "⌥⌘O",    desc = "Open in Current Editor" },
      { keys = "⇧⌘O",    desc = "Open in Other Editor" },
      { keys = "⌃⌘O",    desc = "Open in External Editor" },
      { keys = "⌥⇧⌘O",  desc = "Open with All Subdocuments (Flat)" },
    },
  },

  -------------------------------------------------------------------
  -- 3. INSERT & ANNOTATIONS
  -------------------------------------------------------------------
  {
    name = "Insert & Annotations",
    items = {
      { keys = "⇧⌘*",    desc = "Insert Comment" },
      { keys = "⇧⌘A",    desc = "Insert Inline Annotation" },
      { keys = "⌃⌘8",    desc = "Insert Footnote" },
      { keys = "⌃⌥F",    desc = "Insert Inline Footnote" },
      { keys = "⌘K",      desc = "Add / Edit Link" },
      { keys = "⌘L",      desc = "New Scrivener Link to Document" },
      { keys = "⌘Y",      desc = "Bibliography / Citations" },
      { keys = "⌥⌘⏎",   desc = "Insert Line Break" },
      { keys = "⌥Space",  desc = "Non-Breaking Space" },
      { keys = "⇧⌥⌘D",  desc = "Insert Current Date & Time" },
    },
  },

  -------------------------------------------------------------------
  -- 4. ORGANIZATION (Binder & Documents)
  -------------------------------------------------------------------
  {
    name = "Organization",
    items = {
      -- Creating Items
      { keys = "⌘N",      desc = "New Text Document" },
      { keys = "⌥⌘N",    desc = "New Folder" },
      { keys = "⇧⌥⌘N",  desc = "New Document from Template" },

      -- Moving Items in Binder
      { keys = "⌃⌘↑",    desc = "Move Item Up" },
      { keys = "⌃⌘↓",    desc = "Move Item Down" },
      { keys = "⌃⌘←",    desc = "Move Item Left (Outdent)" },
      { keys = "⌃⌘→",    desc = "Move Item Right (Indent)" },

      -- Splitting & Merging
      { keys = "⌥⌘K",    desc = "Split at Selection" },
      { keys = "⇧⌥⌘K",  desc = "Split with Selection as Title" },
      { keys = "⇧⌘M",    desc = "Merge Documents" },

      -- Grouping
      { keys = "⌥⌘G",    desc = "Group Selection into New Folder" },
      { keys = "⌥⌘U",    desc = "Ungroup" },

      -- Duplicating & Deleting
      { keys = "⌘D",      desc = "Duplicate with Subdocuments" },
      { keys = "⇧⌘D",    desc = "Duplicate without Subdocuments" },
      { keys = "⌘⌫",     desc = "Move to Trash" },

      -- Metadata & Titles
      { keys = "⇧⌥⌘T",  desc = "Set Selected Text as Title" },
      { keys = "⇧⌥⌘I",  desc = "Set Synopsis from Text / Selection" },
      { keys = "⌥⌘T",    desc = "Move To... (Repeat Last)" },

      -- Snapshots
      { keys = "⌘5",      desc = "Take Snapshot" },
      { keys = "⌃⌘5",    desc = "Take Titled Snapshot" },
      { keys = "⌃⌘]",    desc = "Show Next Change (Snapshot Diff)" },
      { keys = "⌃⌘[",    desc = "Show Previous Change (Snapshot Diff)" },

      -- Project Tools
      { keys = "⌥⌘,",    desc = "Project Settings" },
      { keys = "⇧⌘T",    desc = "Show Project Targets" },
      { keys = "⇧⌥⌘S",  desc = "Project Statistics" },
      { keys = "⇧⌘K",    desc = "Show Project Keywords" },
      { keys = "⇧⌘B",    desc = "Show Project Bookmarks" },
    },
  },

  -------------------------------------------------------------------
  -- 5. VIEW CONTROLS
  -------------------------------------------------------------------
  {
    name = "View Controls",
    items = {
      -- Main View Modes
      { keys = "⌘1",      desc = "Document / Scrivenings View" },
      { keys = "⌘2",      desc = "Corkboard View" },
      { keys = "⌘3",      desc = "Outline View" },

      -- Panels
      { keys = "⌥⌘B",    desc = "Show / Hide Binder" },
      { keys = "⌥⌘I",    desc = "Show / Hide Inspector" },
      { keys = "⇧⌘R",    desc = "Show / Hide Format Bar" },
      { keys = "⌘R",      desc = "Show / Hide Ruler" },

      -- Inspector Tabs
      { keys = "⌃⌥⌘H",  desc = "Inspect: Notes" },
      { keys = "⌃⌥⌘N",  desc = "Inspect: Bookmarks" },
      { keys = "⌃⌥⌘J",  desc = "Inspect: Metadata" },
      { keys = "⌃⌥⌘M",  desc = "Inspect: Snapshots" },
      { keys = "⌃⌥⌘K",  desc = "Inspect: Comments & Footnotes" },
      { keys = "⌃⌥⌘I",  desc = "Inspect: Synopsis" },
      { keys = "⌃⌥⌘L",  desc = "Inspect: Keywords" },

      -- Visual Overlays
      { keys = "⌃⌘P",    desc = "Show / Hide Label Colors Along Edges" },
      { keys = "⌃⌘S",    desc = "Show / Hide Status Stamps" },
      { keys = "⌃⌘K",    desc = "Show / Hide Keyword Colors" },
      { keys = "⇧⌥⌘P",  desc = "Show / Hide Page View" },

      -- Outline Expand/Collapse
      { keys = "⌘9",      desc = "Expand All" },
      { keys = "⌘0",      desc = "Collapse All" },
      { keys = "⌃⌘0",    desc = "Collapse to Current Level" },

      -- Zoom
      { keys = "⌘>",      desc = "Zoom In" },
      { keys = "⌘<",      desc = "Zoom Out" },

      -- Layouts & Full Screen
      { keys = "⌥⌘F",    desc = "Enter / Exit Composition Mode" },
      { keys = "⌃⌘F",    desc = "Enter / Exit macOS Full Screen" },
      { keys = "⇧⌘)",    desc = "Manage Layouts" },
    },
  },

  -------------------------------------------------------------------
  -- 6. COMPILE & EXPORT
  -------------------------------------------------------------------
  {
    name = "Compile & Export",
    items = {
      { keys = "⌥⌘E",    desc = "Compile Draft" },
      { keys = "⇧⌘E",    desc = "Export Files" },
      { keys = "⇧⌘I",    desc = "Import Files" },
      { keys = "⇧⌘P",    desc = "Page Setup" },
      { keys = "⌘P",      desc = "Print Current Document" },
      { keys = "⌘S",      desc = "Save" },
      { keys = "⌥⌘S",    desc = "Save and Rebuild Search Indexes" },
      { keys = "⇧⌘S",    desc = "Save As" },
    },
  },

  -------------------------------------------------------------------
  -- 7. WINDOW & APP
  -------------------------------------------------------------------
  {
    name = "Window & App",
    items = {
      { keys = "⌘,",      desc = "Open Preferences" },
      { keys = "⇧⌘N",    desc = "New Project" },
      { keys = "⌘O",      desc = "Open Project" },
      { keys = "⇧⌘W",    desc = "Close Project" },
      { keys = "⌘W",      desc = "Close Window" },
      { keys = "⇧⌘⏎",   desc = "Show / Hide Scratch Pad" },
      { keys = "⌃⌥⌘Q",  desc = "Float Quick Reference Panels" },
      { keys = "⌥⇧⌘L",  desc = "Keep Main Editors Light" },
    },
  },
}

return shortcuts
