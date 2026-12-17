# Norton Commander for Google Drive

## Project Overview
Build a desktop application that recreates the classic Norton Commander dual-pane file manager interface for browsing and managing Google Drive files. The app should capture the authentic 1990s DOS aesthetic while providing modern Google Drive functionality.

## Coding Principles
Unless otherwise specified: DRY, YAGNI, KISS, Pragmatic. Ask questions for clarification. When doing a plan or research-like request, present your findings and halt for confirmation.

## Core Functionality

### File Operations
- **Browse**: Navigate through Google Drive folder structure in dual-pane view
- **Copy (F5)**: Copy files/folders between locations
- **Move (F6)**: Move files/folders between locations  
- **Delete (F8)**: Delete files/folders (with confirmation dialog)
- **Open**: When user wants to view/edit a file, open it in Chrome via Google Drive web interface
- **Refresh**: Reload current directory contents

### Navigation
- **Dual-pane layout**: Two independent file browser panes side-by-side
- **Tab key**: Switch focus between left and right pane
- **Arrow keys**: Navigate up/down through file lists
- **Enter**: Navigate into folders or open files
- **Backspace/..**: Navigate up to parent folder
- **F10**: Quit application

## Technical Architecture

### Technology Stack
- **Framework**: Electron (desktop app for Windows/Mac/Linux)
- **Frontend**: HTML/CSS/JavaScript (or React if preferred)
- **Google Drive API**: For all file operations and authentication
- **OAuth2**: Google authentication flow

### Key Components

1. **Authentication Module**
   - Handle Google OAuth2 flow
   - Store and refresh access tokens securely
   - Provide logged-in user info

2. **Drive API Wrapper**
   - List files and folders
   - Get file metadata
   - Copy, move, delete operations
   - Navigate folder hierarchy
   - Handle API errors gracefully

3. **UI Layer**
   - Dual-pane file browser component
   - Keyboard event handler
   - Function key menu bar (F1-F10)
   - Modal dialogs for confirmations
   - Status bar showing current path and file info

4. **Styling System**
   - DOS blue background (#0000AA or similar)
   - Yellow/cyan text
   - Box-drawing characters for borders
   - Monospace font (preferably DOS-style like "Perfect DOS VGA 437")
   - Proper highlighting for selected items

## Visual Design Specifications

### Color Scheme
- Background: Classic DOS blue (#0000AA)
- Text: Light cyan/white (#00FFFF or #FFFFFF)  
- Highlighted selection: Cyan background (#00FFFF) with black text (#000000)
- Function key bar: Cyan text on black background
- Title bars: White/yellow text
- Status information: Yellow (#FFFF00)

### Layout
```
┌─ C:\Drive ───────────────────┬─ C:\Drive\Projects ──────────┐
│ ↑ Name                       │ ↑ Name                       │
│ [..] (parent)                │ [..] (parent)                │
│ 📁 Documents/                │ 📁 Code/                     │
│ 📁 Photos/                   │ 📁 Design/                   │
│ 📄 File1.pdf                 │ 📄 README.md                 │
│ 📄 File2.docx                │ 📄 notes.txt                 │
│                              │                              │
└──────────────────────────────┴──────────────────────────────┘
1Help 2Menu 3View 4Edit 5Copy 6Move 7Mkdir 8Delete 9PullDn 10Quit
```

### Typography
- Use a DOS-style monospace font
- Consider fonts like: "Perfect DOS VGA 437", "IBM VGA 8x16", or fallback to "Courier New"
- All text should feel like authentic DOS text-mode display

## User Experience Flow

1. **Startup**
   - App launches in fullscreen (optional)
   - If not authenticated, show Google OAuth login
   - After auth, show dual-pane view starting at Drive root

2. **Navigation**
   - Left pane active by default
   - Arrow keys move selection up/down
   - Enter on folder: navigate into it
   - Enter on file: show preview info or prompt to open in browser
   - Tab: switch active pane
   - Backspace or clicking ".." parent entry: go up one level

3. **File Operations**
   - F5 (Copy): Copy selected items from active pane to the other pane's current directory
   - F6 (Move): Move selected items from active pane to the other pane's current directory
   - F8 (Delete): Show confirmation dialog, then delete selected items
   - All operations show progress/confirmation dialogs styled like DOS dialogs

4. **Opening Files**
   - When user wants to open a file for viewing/editing
   - Launch system default browser with Google Drive URL for that file
   - Keep the Norton Commander app open in background

## Technical Requirements

### Google Drive API Scopes Needed
- `https://www.googleapis.com/auth/drive` (full access) OR
- `https://www.googleapis.com/auth/drive.file` (limited to app-created files - may be too restrictive)
- `https://www.googleapis.com/auth/contacts.readonly` and `https://www.googleapis.com/auth/contacts.other.readonly` for share suggestions (saved contacts and "Other contacts", the people Gmail/Drive remember you emailed or shared with)
- Stored tokens missing a scope in `SCOPES` are discarded at startup, so adding a scope triggers a fresh sign-in

### Error Handling
- Network errors: Show user-friendly message, allow retry
- API rate limits: Implement exponential backoff
- Authentication expiry: Auto-refresh tokens or prompt re-login
- Invalid operations: Show clear error dialogs

### Performance Considerations
- Cache directory listings briefly to avoid excessive API calls
- Lazy load large directories
- Show loading indicators for slow operations
- Implement pagination for folders with 1000+ items

## Development Phases

### Phase 1: Core Infrastructure
- Set up Electron project
- Implement Google OAuth flow
- Create basic Drive API wrapper
- Test listing files and folders

### Phase 2: Basic UI
- Build single-pane file browser
- Implement keyboard navigation
- Style with DOS aesthetic
- Add function key bar

### Phase 3: Dual-Pane & Operations
- Implement dual-pane layout
- Add copy/move/delete operations
- Create confirmation dialogs
- Handle file operation errors

### Phase 4: Polish
- Refine DOS styling (colors, fonts, borders)
- Add status bar with file info
- Implement breadcrumb path display
- Add keyboard shortcuts reference (F1 Help)
- Test cross-platform compatibility

## Future Enhancements (Optional)
- F7: Create new folder
- F3: View file details/preview
- F4: Edit file (opens in browser)
- Search functionality (Ctrl+F)
- Multi-file selection (Shift/Ctrl)
- File filtering/sorting options
- Bookmarks/favorites for quick access
- Configuration file for customizing colors/keybindings
- Support for other cloud storage providers

## Resources & References
- Google Drive API v3 Documentation: https://developers.google.com/drive/api/v3/about-sdk
- Electron Documentation: https://www.electronjs.org/docs/latest/
- Norton Commander UI reference: Use the uploaded screenshot as visual guide
- Box-drawing characters: Unicode box-drawing characters for borders

## Success Criteria
- User can authenticate with Google account
- User can navigate their entire Google Drive in dual-pane view
- User can copy, move, and delete files successfully
- UI authentically recreates Norton Commander DOS aesthetic
- Opening files launches them in Chrome/default browser
- App is stable and handles errors gracefully
- Keyboard navigation feels responsive and intuitive

## Notes
- Focus on capturing the nostalgic feel - this is as much about aesthetics as functionality
- The app doesn't need to be a full replacement for Google Drive web interface
- Prioritize the core file management operations that Norton Commander was famous for
- Keep the code clean and maintainable for future enhancements

---

## Current Implementation Status (Updated: 2025-11-11)

### ✅ Completed Features

**Core Functionality:**
- Full dual-pane file browser with keyboard navigation
- Google OAuth2 (Desktop client, PKCE loopback, bring-your-own client import) with token persistence
- F1 Refresh - Reload current directory
- F4 Edit Menu - File operations (Rename implemented, Share/File Organization coming soon)
- F5 Copy, F6 Move, F7 Mkdir, F8 Delete operations
- F9 Search - Google Drive search with live suggestions
- Tab to switch panes, Arrow keys for navigation
- Enter to open files/folders, Backspace to go up
- PageUp/PageDown for quick scrolling
- F10 to quit

**View Modes (F2):**
- **Main Drive** (blue theme) - Browse normal Google Drive folders
- **Recent Files** (yellow theme) - Shows recently viewed files
- **Shared With Me** (green theme) - Shows files shared by others
- **Trash** (red theme) - Shows trashed/deleted files
- Each pane can independently switch between view modes
- Color-coded panes indicate current view mode
- Path display updates (Drive:\, Recent:\, Shared:\, Trash:\)

**Search (F9):**
- Google Drive search with live suggestions dropdown
- Suggestions appear as you type (300ms debounce)
- Shows up to 8 suggested matches before hitting Enter
- Arrow keys to navigate suggestions (keyboard takes precedence over mouse)
- Click or press Enter to open selected file/folder
- Folders selected from search open in the active pane
- Shift+Enter for full search results (up to 100 results)
- Searches both file names and content
- Previous search preserved and auto-selected when reopening
- Esc to cancel search

**Folder Icons:**
- Visual folder icon (📁) appears next to all folders
- Consistent across all view modes (Drive, Recent, Shared, Search)
- Subtle styling with 0.8 opacity to match DOS aesthetic
- Only folders show icons, files do not

**Owner Column:**
- Automatically shown in Recent and Shared views
- Displays file/folder owner name
- Small font (11px) to save space
- Truncates with ellipsis for long names
- Full name shown on hover

**File Sorting:**
- Main Drive view: Folders alphabetically first, then files alphabetically
- Case-insensitive sorting using `localeCompare`

**Edit Menu (F4):**
- **Rename** - Rename files and folders with input dialog
  - Safety feature: Enter in input field does nothing (must Tab to OK button)
  - Tab cycles: Input → OK → Cancel → Input (complete loop)
  - Proper keyboard isolation prevents background pane interaction
  - Auto-refreshes both panes when viewing same directory
- **Share** - Full sharing functionality with permissions management
  - Add people with autocomplete (saved contacts + Other contacts, with names)
  - Change user roles (Viewer/Commenter/Editor)
  - Remove access for specific users
  - General access controls (Restricted/Organization/Anyone with link)
  - Copy link to clipboard
  - Real-time permission updates
- **File Organization** - Placeholder for Phase 4 implementation

**UI/UX:**
- Authentic DOS blue aesthetic with cyan/yellow accents
- Modal dialogs block interaction (DOS-style)
- Splash screen on right pane at startup
- Status bar shows file details on selection
- Function key bar at bottom
- Loading indicators during API calls
- Complete keyboard isolation for all dialogs and menus
- Synchronized pane updates when both panes view same directory

### 🔧 Technical Details

**Files:**
- `main.js` - Electron main process, Google Drive API handlers
- `renderer.js` - UI logic, keyboard handlers, file rendering
- `index.html` - Main layout structure
- `styles.css` - DOS styling and color themes
- OAuth client: imported at runtime into `userData/credentials.json` (never in the repo)

**Drag and Drop:**
- **Drag IN**: Drag files from Windows Explorer into either pane to upload to Google Drive
  - Visual feedback with cyan dashed border when dragging over pane
  - Only works in Drive mode (not Recent/Shared views)
  - Files uploaded to current folder in that pane
  - Pane auto-refreshes after upload
  - Supports multiple files at once
- **Drag OUT**: *In progress - not fully functional yet*
  - Files marked as draggable (not folders)
  - Pre-download on mousedown for drag preparation
  - Intended to allow dragging files from NC to Windows Explorer

**API Handlers:**
- `list-files` - List files in a folder (with client-side sorting)
- `list-recent-files` - Recent files with owner info
- `list-shared-files` - Shared files with owner info
- `list-trashed-files` - List files in trash with owner info
- `search-files` - Search Drive by filename and content
- `search-contacts` - Searches saved contacts and Other contacts in parallel (after a one-time warmup query); returns `{ email, name }` objects
- `copy-file`, `move-file`, `delete-file` - File operations (delete moves to trash)
- `restore-file` - Restore file from trash
- `delete-file-forever` - Permanently delete file from trash
- `rename-file` - Rename files and folders
- `create-folder` - Make new directory
- `get-file-url` - Get Google Drive web URL
- `get-permissions` - Get file permissions list
- `add-permission` - Share file with user
- `update-permission` - Change user role
- `remove-permission` - Remove user access
- `set-general-access` - Set general access level
- `upload-file-buffer` - Upload files from drag-and-drop (reads as buffer)
- `download-file` - Download file to Downloads folder
- `export-google-doc` - Export Google Docs to PDF/DOCX/etc
- `download-file-for-drag` - Download file to temp for drag-out (in progress)
- `start-drag` - Initiate drag operation to external apps (in progress)

**State Management:**
- Each pane tracks: currentFolder, files, selectedIndex, folderStack, pathNames, viewMode
- Active pane highlighted with brighter border
- View mode persists per-pane

### 🚧 Known Limitations

- F3 PullDn (Download menu implemented, additional features TBD)
- F4 Edit (Rename complete, Share and File Organization in progress)
- No multi-file selection
- Opens all files in browser (no inline preview)
- No offline/sync functionality
- Limited to 100 files in Recent/Shared views (API pageSize)
- Search limited to 100 results for full search
- **Drag OUT not working** - Files can be dragged but cannot be dropped to external locations (red circle/slash appears)
  - Issue with Electron's `webContents.startDrag()` implementation
  - Pre-download logic in place but drag-out needs different approach

### 📝 Setup Notes

**Requirements:**
- Node.js (tested with v24.11.0)
- Python 3.13 for other projects (not needed here)
- Google Cloud Project with Drive API enabled
- OAuth 2.0 credentials (Web application type)

**Where it lives:**
- Source is in WSL at `~/apps/nc-gdrive`; it runs as a **Windows** app.
- Git: `origin` = Forgejo on Argus (`ssh://git@argus:2222/deven/nc-gdrive.git`), which push-mirrors to GitHub (remote `github`).

**Installation:** run `npm install` with **Windows** npm, never Linux npm (it would replace the Windows Electron binary). `LaunchNC.bat` does this automatically if Electron is missing.

**Running:** double-click `LaunchNC.bat`. Electron crashes (GPU `error_code=18`) when `electron.exe` itself runs from a `\\wsl.localhost` path, so the launcher copies Electron to `%LOCALAPPDATA%\nc-gdrive\electron` (on first run or Electron version change) and runs it against the WSL app folder. `npm start` won't work from the WSL path.

**OAuth (bring your own client):** the app ships no OAuth client. Each user creates a **Desktop app** OAuth client in their own Google Cloud project and imports its JSON from the sign-in screen (press I). It's saved to `userData/credentials.json` (Windows: `%APPDATA%\norton-commander-drive\`), next to `tokens.json`, so nothing secret lives in the repo and each machine imports once. Sign-in is the loopback flow with PKCE on a random 127.0.0.1 port. "Web application" clients are rejected. Projects should be published to "In production" (unverified is fine for a single user), otherwise refresh tokens expire after 7 days. The full setup steps are in README.md → Google Cloud Setup.

**First Time Setup:** follow README.md → Google Cloud Setup, launch the app, press I and pick the downloaded JSON.

### 🎯 Next Priorities

1. **F4 File Organization (Phase 4)** - Implement file organization features
2. **Fix Drag OUT** - Resolve issue with dragging files from NC to Windows Explorer
3. **File Details** - Show metadata in a dialog
4. **Better Error Handling** - More informative error messages
5. **Multi-select** - Select multiple files for batch operations
6. **Sharing UX improvements** - Add group sharing, expiration dates, notification settings

### 🚀 Recent Updates

**2025-11-13:**
- **Context-Dependent Function Keys** - Function bar now updates based on active pane's view mode
  - F6 shows "Move" in normal Drive mode
  - F6 shows "Restore/Del" when in Trash view
  - Function bar dynamically updates when switching panes or view modes
- **Trash Operations (F6 in Trash)** - Complete trash management functionality
  - Selection menu with "Restore", "Delete forever", "Cancel" options
  - Restore returns files to their original location
  - Delete forever requires confirmation with warning message
  - Keyboard isolation - only menu responds to Tab cycling
  - Default selection is "Restore" (safe option)
- **Trash View Mode** - Added red-themed Trash view to F2 View Mode menu
  - View trashed/deleted files from Google Drive
  - Red color theme (dark red background, bright red borders)
  - Owner column displayed in trash view
  - Path shows "Trash:\"
- **Safe Delete** - F8 Delete now moves files to trash instead of permanent deletion
  - Dialog changed to "Move to Trash" with safer messaging
  - Files can be recovered from Google Drive trash
  - No permanent delete option outside of Trash view (safety first)
- **General Access Role Selection** - Enhanced Share menu with role selection
  - Role dropdown appears when selecting "Anyone with link" or domain access
  - Choose between Viewer, Commenter, or Editor for general access
  - Dynamic description updates (e.g., "can view", "can edit")
  - Included in Tab navigation cycle
- **F4 Share Menu (Phase 2 Complete)** - Full sharing functionality implemented
  - Directory contacts search with Google Workspace integration
  - Interactive role management dropdowns (Viewer/Commenter/Editor)
  - Remove access option directly in permissions list
  - General access controls (Restricted/Organization/Anyone with link)
  - Copy link to clipboard functionality
  - Real-time permission updates with status feedback
  - Smart detection of current general access state
  - Deferred changes pattern - all changes pending until "Apply Changes"
- **Enhanced People API integration**
  - Added `searchDirectoryPeople` for organization contacts
  - Added `searchContacts` for personal contacts
  - Dual-search with directory contacts prioritized
  - Increased suggestions to 10 results
- **Permission management API handlers**
  - `update-permission` - Change user roles
  - `remove-permission` - Revoke access
  - `set-general-access` - Manage file visibility
  - `get-file-metadata` - Retrieve file details

**2025-11-11:**
- **F1 Refresh** - Added manual refresh key to reload current directory
- **F4 Edit Menu (Phase 1 Complete)** - Implemented rename functionality
  - Rename files and folders with input dialog
  - Safety feature: Enter key disabled in input field (must Tab to OK)
  - Complete Tab cycle: Input → OK → Cancel → Input
  - Fixed keyboard isolation to prevent background pane interaction
  - Fixed Enter key from triggering folder navigation after rename
  - Auto-refreshes both panes when viewing same directory
- **Enhanced input dialog** - Proper event cleanup and stopPropagation
- Menu structure ready for Phase 2 (Share) and Phase 4 (File Organization)

**2025-11-09:**
- Added folder icons (📁) to all view modes
- Implemented drag-and-drop upload (drag files IN from Windows Explorer)
- Started drag-out implementation (not yet functional)
- Updated search to open folders in active pane
- Improved search UX (keyboard priority, preserved queries, auto-select)

**2025-11-08:**
- Implemented F9 Search with live suggestions
- Swapped F3 and F9 labels (F9=Search, F3=PullDn for future use)
