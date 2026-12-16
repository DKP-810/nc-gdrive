# Norton Commander for Google Drive

A desktop application that recreates the classic Norton Commander dual-pane file manager interface for browsing and managing Google Drive files, complete with authentic 1990s DOS aesthetic.

## Features

- **Dual-pane file browser** - Navigate two directories simultaneously
- **Classic DOS aesthetic** - Blue background, cyan text, retro monospace font
- **Full Google Drive integration** - Browse, copy, move, delete files and folders
- **Keyboard-driven interface** - All operations accessible via function keys
- **Authentic Norton Commander experience** - Captures the feel of the original

## Prerequisites

- Node.js (v14 or higher)
- A Google account
- Your own Google OAuth client (free, about 10 minutes; see [Google Cloud Setup](#google-cloud-setup))

## Installation

1. Install dependencies:
```bash
npm install
```

2. Create your Google OAuth client (see below). You import it from inside the app on first launch.

## Google Cloud Setup

This app doesn't ship with an OAuth client. You use your own, so your Drive access goes through a Google Cloud project only you control. You only do this once.

1. Go to [Google Cloud Console](https://console.cloud.google.com/) and create a new project (any name, e.g. "NC Drive").
2. **Enable APIs:** APIs & Services → Library. Enable **Google Drive API** and **People API** (People API is used for contact suggestions when sharing).
3. **Set up the consent screen:** Google Auth Platform (or APIs & Services → OAuth consent screen) → Get started.
   - App name: anything; support email: your email.
   - Audience: **External**.
   - Contact information: your email. Accept the policy and create.
4. **Create the client:** Google Auth Platform → Clients → Create client.
   - Application type: **Desktop app** (not "Web application").
   - Name: anything. Click Create, then **Download JSON**. Keep this file private.
5. **Publish the app:** Google Auth Platform → Audience → **Publish app** → Confirm.
   - In "Testing" mode Google expires your sign-in every 7 days. In production it lasts until you revoke it.
   - You don't need verification: you are the only user of your own project.
6. Launch the app and press **I** on the sign-in screen to import the JSON file you downloaded. Then sign in.

When you sign in, Google shows **"Google hasn't verified this app."** That's expected, because the "app" is your own project. Click **Advanced → Go to (your app name) (unsafe)** and grant the permissions.

The imported client is stored in the app's settings folder (`%APPDATA%\norton-commander-drive\credentials.json` on Windows, `~/.config/norton-commander-drive/` on Linux), along with your sign-in tokens.

## Running the Application

Start the application:
```bash
npm start
```

Or run in development mode with logging:
```bash
npm run dev
```

## First Time Setup

1. When you first launch the app, you'll see an authentication screen
2. Press I to import your OAuth client JSON (first launch only); sign-in then starts automatically
3. Your default browser will open - sign in to your Google account
4. Grant the necessary permissions for Drive access
5. You'll see a success message - return to the app
6. The dual-pane file manager will load with your Google Drive contents

## Keyboard Controls

### Navigation
- **Arrow Up/Down** - Move selection up/down
- **Enter** - Open folder or file
- **Backspace** - Go to parent folder
- **Tab** - Switch between left and right pane

### File Operations
- **F5** - Copy selected file/folder to other pane
- **F6** - Move selected file/folder to other pane
- **F7** - Create new folder
- **F8** - Delete selected file/folder (with confirmation)
- **F10** - Quit application

### File Opening
- When you press Enter on a file, it opens in your default browser via Google Drive web interface

## Project Structure

```
Norton_Commander_Clone/
├── main.js                 # Electron main process (backend)
├── renderer.js             # Frontend logic and UI interactions
├── index.html              # Application layout
├── styles.css              # DOS-themed styling
├── package.json            # Project configuration
└── README.md               # This file
```

## Technical Details

### Technology Stack
- **Electron** - Desktop application framework
- **Google Drive API v3** - File operations and authentication
- **OAuth 2.0** - Secure Google authentication

### How It Works

1. **Authentication**: OAuth 2.0 loopback flow with PKCE for a "Desktop app" client. A local listener on a random port on 127.0.0.1 catches Google's redirect.
2. **Token Storage**: Tokens are saved as `tokens.json` in the app's settings folder
3. **Drive API**: All file operations go through Google Drive API v3
4. **Dual Panes**: Each pane maintains its own navigation state independently
5. **Keyboard Events**: Centralized keyboard handler routes function keys to appropriate actions

## Features Implemented

✅ Google OAuth2 authentication with token refresh
✅ Dual-pane file browser interface
✅ Navigate Google Drive folder hierarchy
✅ Copy files/folders between locations
✅ Move files/folders between locations
✅ Delete files/folders with confirmation
✅ Create new folders
✅ Open files in browser via Google Drive
✅ Classic DOS blue/cyan color scheme
✅ Function key shortcuts (F5-F10)
✅ Status bar with file information
✅ Modal dialogs with DOS styling

## Troubleshooting

### Authentication Issues
- **"This is a Web application client"**: create a client of type **Desktop app** and import that instead.
- **`access_blocked` / "app is being tested"**: publish the app (Audience → Publish app), or add your account as a test user.
- **Signed out every 7 days**: your project is still in Testing mode; publish it.
- **`invalid_client`**: the client was deleted or its secret changed. Download the JSON again and press I to import it.
- Delete `tokens.json` from the app's settings folder to force a fresh sign-in.

### Can't See Files
- Verify you granted Drive permissions during OAuth
- Check internet connection
- Look for error messages in the console (run with `npm run dev`)

### Keyboard Shortcuts Not Working
- Make sure the application window has focus
- Check if function keys are mapped to system shortcuts on your OS

## Future Enhancements

Potential features for future versions:
- Multi-file selection (Shift/Ctrl)
- File search functionality
- Sorting options (by name, date, size)
- File preview (F3)
- Configuration file for customizing colors
- Support for other cloud storage providers
- Breadcrumb navigation trail
- Bookmarks/favorites

## License

MIT

## Credits

Inspired by the classic Norton Commander file manager (1986-1998)
