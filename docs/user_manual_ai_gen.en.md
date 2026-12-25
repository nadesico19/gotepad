# Gotepad User Manual

[简体中文](user_manual_ai_gen.md) | [English](user_manual_ai_gen.en.md) | [日本語](user_manual_ai_gen.ja.md) | [한국어](user_manual_ai_gen.ko.md)

This manual applies to Gotepad 0.1.26. Gotepad is a cross-platform client for Go game recording, game review, branch organization, position notes and PPTX presentation export. The program is still in the development stage, and it is recommended to save a backup before making larger-scale game record modifications.

## Contents

- [Getting Started](#getting-started)
- [Interface Overview](#interface-overview)
- [Board Operations](#board-operations)
- [Playback and Navigation](#playback-and-navigation)
- [Branch Operations](#branch-operations)
- [Setup Stones](#setup-stones)
- [Variations](#variations)
- [Position Notes and Board Marks](#position-notes-and-board-marks)
- [Game Information](#game-information)
- [Saving and Loading SGF](#saving-and-loading-sgf)
- [Search Fox Go Records](#search-fox-go-records)
- [Checking for Updates](#checking-for-updates)
- [Exporting PPTX](#exporting-pptx)
- [KataGo Analysis](#katago-analysis)
- [Human-like Play](#human-like-play)
- [Endgame Scoring](#endgame-scoring)
- [Settings](#settings)
- [Keyboard Shortcuts](#keyboard-shortcuts)
- [Android and iOS Versions](#android-and-ios-versions)
- [Data Locations and Usage Recommendations](#data-locations-and-usage-recommendations)

## Getting Started

After starting Gotepad, an empty board can be created or SGF game record can be loaded from a file or system clipboard.

### Create an Empty Board

1. Click "New" in the upper right corner, or press `Ctrl+N`.
2. Select a 9×9, 11×11, 13×13, 15×15, or 19×19 board.
3. Click Create.

Tags created directly are named "New Note" by default. When there is a tag with the same name, the program will append a number after the name.

### Create a Board from an Image

On desktop, you can select the board size in the new interface and click "Select Local Pictures"; for the Android version, you can select "Photography" or "Album". On iOS, tap “Camera”, or use the “Image” button to its right to choose an image from Photos or Files. The program can identify the current board position from real-life photos, Internet screenshots or book pictures, and first display the recognition and proofreading interface: for vertical pictures, you can first use "rotate clockwise" to expand the display area; drag the four yellow control points , align it with the four outermost intersections of board, and then click "Re-identify according to the current four corners"; click on any intersection to cyclically correct between empty points, black stones, and white stones. A red dot at the center marks a position where the program confidence level is low and it is recommended to focus on inspection. The stone mark will leave part of the edge of the original image to facilitate verification of the real stone below. After confirmation, the identified stone will be created as a setup stone node, and board will be locked by default.

The camera angle, reflections, stone texture, and cropping can affect image recognition. Before creating the board, check the four corners, the board size, and the intersections marked with red dots. You can leave the red dots as they are. When you click “Create”, if any group has no liberties, Gotepad first removes low-confidence stones that block its liberties and checks the position again after each removal. Gotepad then clears any group that still has no liberties. To keep those stones, check and correct the recognition results around them before creating the board.

### Load SGF

After opening the new interface, you can click "Load" and select the local `.sgf` file; you can also copy the complete SGF text in other applications first, and then click "Paste" to directly create game record. game record created via the clipboard has no associated source file and needs to be selected when saving for the first time.

After loading successfully, board will roam to the last position of the first branch and be locked by default to avoid mistakenly move or undo when browsing game record. If the same SGF file is currently open, the program will not create tags again, but will activate the existing tags. On iOS, reopening the same original file from the system file browser also switches to the existing tab and preserves unsaved changes in that tab. After “Save as”, files are identified by the new save location.

Windows distributions support receiving a `.sgf` file path in the startup parameters. Select Gotepad as the application used to open SGF files in File Explorer, or pass the SGF path to `Gotepad.exe` on the command line. The program loads the game record directly after startup; when multiple SGFs are passed at once, each opens in its own tab. If Gotepad is already running, double-clicking another SGF or invoking `Gotepad.exe` with an SGF path forwards the file to the first window. If that file is already open, Gotepad switches to its existing tab. Starting `Gotepad.exe` without an SGF path keeps a separate new window, which can be used to compare game records side by side.

On macOS, right-click an `.sgf` file in Finder and choose Gotepad from “Open With” to load the game record directly. You can also drag an SGF onto the Gotepad application icon. When opening multiple SGFs at once, each opens in its own tab. If Gotepad is already running, files opened through the system are forwarded to the first window and opened in tabs. Files that are already open switch to their existing tabs, preserving unsaved changes. To open a separate window for comparing game records side by side, open Terminal on macOS and run `open -n "/Applications/Gotepad.app"` without adding an SGF path. If Gotepad is not in the Applications folder, replace the path in the command with its actual App path. Double-clicking the same Gotepad App again in Finder usually only activates the existing window; `open -n` launches a new independent window. To make Gotepad the default application for SGF files, select Gotepad in the file’s “Get Info” window and click “Change All”.

When there is an board tag, you can click `✕` in the upper right corner of the new interface or press `Esc` to close and return to the current game; if there is currently no board, the close button will not be displayed, and an board must be created or loaded.

### Search Fox Go Records

At the bottom of the “Create board” panel, click “Search Fox Go Records”. Enter either a Fox Go user ID or the player’s full nickname, then click “Search”. You can browse the player’s public games without signing in.

Gotepad requests 20 games per page and displays however many Fox Go returns. The “Result” column shows “Black wins”, “White wins”, or “Draw”. Use “Previous” and “Next” at the lower left to browse. You can revisit pages you’ve already loaded while the results window is open. Select a game and click “Load” at the lower right to download the record and open it in a new tab. Choose a save location the first time you save the record.

## Interface Overview

- At the top is the game record tab bar. Click the label to switch game record, click `✕` on the label to close. A new note is automatically created after closing the last tab.
- On the left are board and game playback bars.
- Message and confirmation dialog boxes will automatically wrap according to the current window width, and the width will not exceed two-thirds of the window to prevent operation buttons from extending beyond the screen.
- The interface uses a “Hazelwood and Cream” palette: dark coffee-colored panels with cream-colored text. Available buttons have brighter, warm golden-brown borders; disabled buttons use dark brown backgrounds and borders with gray-brown text or icons. Caramel gold indicates primary actions or selected states, and dark red buttons indicate actions such as deleting or clearing that require careful confirmation. Checkboxes such as the board lock have a solid dark brown fill and a light cream outline, with a check mark inside when selected, making them easier to distinguish against the wood-grain background. Buttons in message and confirmation dialogs provide feedback on hover, press, and keyboard focus; button labels also identify each action independently of color. The board and background retain their original appearance, while system file pickers use the device’s own style.
- On the right side of board are the operation buttons that automatically change columns according to the height of the window.
- The upper-right corner provides a gear-shaped Settings button followed by New, Save, Save As, Export, Tools, Manual, and Update. The Tools menu groups less frequently used game-record operations. Clicking “Manual” opens the GitHub user manual matching the interface language selected in Settings in your browser; an Internet connection is required.
- Notes, game record information and KataGo use the same side panel area, and opening one of them will collapse the other panels.

The interface scales automatically with the actual window height: the base scale is 1.0× up to 900 pixels, increases linearly between 900 and 2000 pixels, and reaches 2.0× at 2000 pixels. Enabling “UI scaling” in Settings multiplies this base scale by the selected factor. Fonts, buttons, icons, panels, and dialogs scale together; the board camera recalculates the available space to keep the entire board visible.

The desktop version will remember the position, size and maximized state of the normal window in `user://window_state.cfg` and restore it the next time it is started. After changing the monitor or changing the desktop layout, if the saved location is no longer within the available area of ​​any screen, the window will automatically return to the center of the home screen; the mobile version and the web version will not use this window state.

Commonly used icons are as follows:

| Icon | Function | Icon | Function |
|---|---|---|---|
| ![Undo](../gotepad-gd/assets/ui/undo.svg) | Undo | ![Redo](../gotepad-gd/assets/ui/redo.svg) | Redo |
| ![Forward find a stone](../gotepad-gd/assets/ui/find_previous.svg) | Towards game starting direction find a stone | ![Backwards find a stone](../gotepad-gd/assets/ui/find_next.svg) | Towards the end of game find a stone |
| ![Adjust branch](../gotepad-gd/assets/ui/reorder_branch.svg) | Adjust the order or delete a branch | ![variation](../gotepad-gd/assets/ui/variation.svg) | Enter variation |
| ![Branch browsing](../gotepad-gd/assets/ui/branch_visualization.svg) | Branch visualization | ![Notes](../gotepad-gd/assets/ui/notes.svg) | position notes |
| ![game recordinfo](../gotepad-gd/assets/ui/sgf_info.svg) | game recordinfo | ![KataGo](../gotepad-gd/assets/ui/katago.svg) | KataGo analysis |
| ![human-like play](../gotepad-gd/assets/ui/katago_human_play.svg) | KataGo Human-like Play | ![endgame scoring](../gotepad-gd/assets/ui/territory_scoring.svg) | endgame scoring |
| ![Preset branch](../gotepad-gd/assets/ui/setup_branch.svg) | Select branch setup stones | | |

## Board Operations

### Playing a Move

- boardWhen it is not locked, you can move click the left mouse button on the legal intersection.
- A semi-transparent preview will be displayed when the mouse is hovering over the available location.
- Use the black and white stone switch button or `Ctrl+Q` to specify the next color. After normal move, black and white alternation will be restored by default.

After enabling "Move confirmation", the first click on a legal intersection only displays a translucent pending stone and does not modify the game record immediately. The confirmation method to the right of the setting can be set to "Confirm with icons" or "Click twice". "Confirm with icons" temporarily displays a green `✓` and red `✕` at the top of the toolbar on the right side of the board for confirming or canceling the move. "Click twice" does not display these temporary buttons; the move is confirmed only when you click the intersection containing the current translucent stone again. In either mode, clicking another legal intersection before confirmation moves the pending stone. Click the empty background outside the board or right-click to cancel it. In human-like play, canceling the pending move makes the green `✓` for saving and exiting available again. When the board is unlocked, clicking an existing next move or another recorded move branch also requires confirmation before entering that branch. If the intersection has an AI candidate marker, mobile users can preview its variation while the move is pending. This feature is off by default on desktop and enabled by default on mobile platforms such as Android and iOS. User-saved settings take precedence over the platform default.
- The program abides by basic rules and does not accept illegal events such as suicide.

board will mark all the next move branches that can be entered with translucent graphics: the next hand on the current play path uses a square, and other branches use circles. When clicking on a marker:

- If the currently selected color is the same as the existing branch move, this branch will be entered.
- If the currently selected color is opposite to the existing branch move, a new branch of the selected color will be created at the same location.
- While the board is locked, clicking either a square or circular branch marker still enters that branch without creating a move. If a KataGo candidate marker overlaps a branch marker, clicking it takes priority as an entry into the candidate variation.

### Taking Back Moves, Undo, and Redo

- When the board is unlocked, right-click to request a takeback. After confirmation, the current move or setup node and all its descendant branches are deleted, and the board returns to the preceding position. Taking back in the middle also deletes subsequent records; use playback controls or lock the board first if you only want to review earlier positions.
- When board is locked, the right mouse button changes to roam to the previous position, without modifying game record.
- Taking back is a game-record editing command and is different from Undo.
- `Ctrl+Z` undoes the most recent undoable command; `Ctrl+R` redoes it. Undo can restore the node and descendant branches removed by a takeback. Board lock does not prevent Undo/Redo, including undoing and redoing game-record edits.
- When the icon has a slash, it means that the corresponding Undo or Redo cannot be executed currently.

### Board Lock

Enabling board lock or pressing `Ctrl+E` prevents moves and takebacks, but still allows:

- Use the play bar, mouse wheel, and arrow keys to browse game;
- Click on the next branch mark;
- Use functions such as find a stone and branch browsing that are not directly move;
- Use Undo/Redo, including undoing and redoing game-record edits.

Lock board is enabled by default after loading SGF.

## Playback and Navigation

The play bar below board indicates the current position in the linear game path.

When disabled, the “Setup” button to the left of the playback bar and the backward, forward, and play buttons to its right use reduced text or icon opacity without a disabled background.

- Drag or click the play bar to jump.
-Hovering the mouse on the play bar will display the corresponding number move number.
- Click `<`, `>` to browse forward or backward with one hand.
- When the mouse is on board, the scroll wheel moves backward upward and forward downward. On iPadOS, swiping up or down with two fingers on the trackpad also navigates the game. If Two-Finger Secondary Click is enabled in iPadOS settings, clicking with two fingers works like a right-click.
- Keyboard `←`, `→` are global single-step browsing keys; the keys will not be preempted when the text box or list is being edited.
- Click the play button to automatically advance according to the set interval; click the stop icon again or press `Esc` to stop.
- During playback, as long as the user changes the progress using the play bar, scroll wheel, direction keys, etc., the automatic playback will stop.
- All platforms also provide two large square buttons in the lower-right corner for forward `>` and backward `<` navigation, ordered from top to bottom. In normal game-record mode they move through the record one move at a time; in note Focus mode they switch between note pages. The original small buttons in the playback bar remain available.

For game record with multiple branches, the play bar only represents the currently selected linear path, which is not equivalent to the entire game record tree.

## Branch Operations

### Keep the Main Branch

Click “Tools” in the upper-right corner and select “Keep main branch” to delete all side branches, retaining the path from the game’s start that follows the first branch at every level to the final leaf node. The program asks for confirmation, then navigates to the last position of the retained main line. The entire operation is one history command, so a single Undo restores all deleted branches and the position shown before the operation.

### Find a Stone

![Start direction game towards find a stone](../gotepad-gd/assets/ui/find_previous.svg)

![Toward game end direction find a stone](../gotepad-gd/assets/ui/find_next.svg)

1. Click the forward or backward find a stone icon, or press `Ctrl+G` or `Ctrl+F` respectively.
2. Move the mouse to the target intersection or stone to confirm the position of the opaque magnifying glass.
3. Left-click to find a move played at that intersection in the selected direction and navigate to it.

Searching toward the beginning includes the current move; searching toward the end follows the current playback path and does not search other side branches. Find a Stone searches move locations, not empty-point changes caused by captures or setup-stone edits. If no match is found, the mode exits immediately and displays a message. Press `Esc` or right-click to cancel.

### Adjust or delete the next branch

![Reorder branch](../gotepad-gd/assets/ui/reorder_branch.svg)

The button is available when the current position has at least one sub-branch, which can also be opened by pressing `Ctrl+X`. Both the move branch and the setup stones branch will be listed:

- Use the `↑` and `↓` on both sides of each line to adjust the order, and click the green `✓` at the top of the panel to write the results;
- Double-click the board thumbnail of the branch or click the "Enter" button on the right side of the thumbnail to roam directly into the branch. The panel will then display the next branch of the new position; sequence adjustments that have not been confirmed before entering will be abandoned;
- Click the red `✕` at the end of the line to confirm and delete the branch and all subsequent nodes;
- Click the red `✕` at the top of the panel or press `Esc` to abandon uncommitted sequence adjustments.

Confirmed branch deletion is performed immediately and can be reversed with Undo; it is not affected by whether the reordering is subsequently abandoned. Please note that branches restored through Undo will return to the end of the branch sequence and will not automatically return to their original positions.

### Setup Stone Branches

![setup stones branch](../gotepad-gd/assets/ui/setup_branch.svg)

In the next step, when there are setup stone branches that cannot be expressed by a single move box, a button with a quantity prompt will appear at the top of the toolbar. After clicking, you can view the board changes caused by each branch and choose to enter the target branch.

### Branch Visualization

![Branch Visualization](../gotepad-gd/assets/ui/branch_visualization.svg)

Click the icon or press `Ctrl+W` to open the game record tree view. The view will include branch key nodes, nodes with notes, and leaf nodes of each branch. The progress will be displayed when a large game record is generated for the first time; the generated thumbnails will be cached by game record and UID.

-Scroll wheel to zoom the view.
- On desktop, hold the right mouse button to drag the canvas, or start a left-button drag from an empty area that does not hit a board thumbnail or button. The latter supports touchpads that cannot right-drag.
- On devices with touch input, drag with one finger from an empty area that does not hit a board thumbnail or button to move the canvas. Android and iOS touch devices also support two-finger pinch zoom and two-finger panning; zoom is centered on the midpoint between the two fingers. On iPad, you can also pinch with two fingers on the trackpad to zoom.
- Left click on the thumbnail to select position.
- Click the green `✓` in the upper left corner of the check box, or double-click the selected thumbnail to navigate to the position and exit the view.
- Click the red `✕` in the upper right corner of the check box and confirm to delete position and all subsequent branches.
- Click "Exit" in the upper right corner or press `Esc` to close the view.

The title of the first-level note will be displayed above the thumbnail; if a comment exists, a semicolon will be used to connect the first line of the comment after the title. If the title is empty, only the first line of the comment will be displayed. Comments will be preceded by notebook markers. The title can display up to two lines. When it is a single line, it will be close to board. If the content is too long, it will be truncated at the width of board.

## Setup Stones

Click "Preset" on the left side of the playback bar, or press `Ctrl+H` to enter preset mode. After entering, the regular buttons except black and white color switching will be temporarily hidden.

- Left click on the intersection to set the current color to setup stones.
- Right-click to clear an intersection, or select the eraser button on the right and click the intersection to clear.
- Setup mode provides black stones, white stones, and an eraser. Click a tool to activate it; the eraser is highlighted in gold when active. `Ctrl+Q` switches between black and white. Placing setup stones does not automatically change the color.
- Click the green `✓` to submit all changes together. A move node or the empty-board start gains a new setup node; an existing setup node is edited directly without adding a node. Undo can reverse the submitted changes.
- Click the red `✕` or press `Esc` to abandon this modification.

The final setup position must still satisfy basic rules, including liberties for every chain. When editing an existing setup node, the program checks whether all descendant branches can be replayed from the new position. If a conflict occurs, the changes are discarded and the first conflicting node’s UID is displayed. To proceed, back up the game record and resolve the conflicting descendant branches first. Setup mode cannot be entered while the board is locked.

## Variations

![variation](../gotepad-gd/assets/ui/variation.svg)

Click the variation icon or press `Ctrl+T` to copy the current board position into a temporary game record as the variation’s starting point, inheriting the original rules and komi. Earlier moves are not copied; only the starting position and subsequent variation can be browsed. Variations let you try moves without immediately changing the main record. You can play in the variation even if the original board was locked.

- The next-move color is inherited on entry, then black and white alternate by default.
- Browse recorded variation moves using the playback bar, `<`, `>`, the `←` and `→` keys, or the mouse wheel over the board or playback bar. Press `←` to go back and `→` to go forward; scroll up to go back and down to go forward, as in normal game mode. When a text input or list has focus, the arrow keys operate that control instead.
- Automatic playback and other regular board tools and shortcuts (including `Ctrl+Q` and Undo/Redo) are unavailable in variation mode.
- You can also play from a position in the middle of a variation. Playing at the next recorded move’s location enters that move, but also requires confirmation when move confirmation is enabled. Playing elsewhere immediately deletes all records after the current position and plays the new move, without an additional confirmation dialog. With move confirmation enabled, playing a different move in the middle also shows a translucent pending stone first. Subsequent records are replaced only after confirmation using the selected method; canceling the pending move preserves them.
- Right-click or click the eraser-shaped “Take back” button on the right to take back immediately, without an additional confirmation dialog. At the end, a takeback removes the last move. In the middle, it removes the current move and all subsequent variation moves, then returns to the preceding position. For example, with 10 moves recorded and move 5 displayed, taking back deletes moves 5–10 and returns to move 4. You cannot take back at the variation’s starting position or remove stones from the original record.
- With move confirmation enabled, right-click first cancels an unconfirmed translucent stone. Right-click again afterward to request a takeback.
- The green `✓` keeps the entire variation in the main record, starting from the original position where variation mode was entered, then exits. Recorded moves after the currently displayed position are included. Moves matching an existing branch enter that branch; different moves create new branches.
- The red `✕` or `Esc` discards all temporary moves and returns to the original position. Exiting restores the original board lock. Discarding also restores the original next-move color; keeping leaves the main record at the end of the retained sequence.

Entering a KataGo candidate variation fills the temporary record with the candidate sequence, stopping at a pass or resignation. You can continue playing, replace moves in the middle, or take back moves. Keeping the variation retains both the remaining candidate moves and your added moves. A KataGo analysis panel that was open before entry is temporarily hidden and reopens on exit.

## Position Notes and Board Marks

![Notes](../gotepad-gd/assets/ui/notes.svg)

Click the note icon or press `Ctrl+M` to open the notes panel. The same position can have multiple layers of notes:

- Click `+` to add a layer of notes, numbered starting from 0.
- Only the highest-numbered, last note layer can be closed, so intermediate numbers remain consecutive. Closing deletes its content; Undo can restore it.
- Note No. 0 is saved in the current move or preset node; subsequent notes are saved in independent nodes in SGF.

Notes at each level include node titles, comments, board marks and move numbering methods. When a title or comment changes, use the green `✓` next to it to accept or the red `✕` to discard it. Pressing `Esc` during editing will cancel editing and release the input focus; when clicking other controls with unconfirmed content, the program will ask whether to retain it.

Click “Focus” beside the move-numbering option to preview notes throughout the game record. Pages follow the game-tree order used for PPTX export, with layers at the same position shown in numerical order. If the current position has notes, preview starts at the selected layer; otherwise it starts at the next note, or the preceding note if none follows. Use the playback bar to jump between notes, `<` and `>` to change pages, or the play button to advance at the configured interval. The large navigation buttons in the lower-right corner remain available. Note content, numbering, and marks can still be edited, but `+` and `✕` cannot add or delete layers, and the top tabs cannot switch layers directly; use playback controls to change pages. “Focus” becomes “Exit”; click it to return to normal note mode. Preview is unavailable when the record has no notes.

All platforms provide “Select all”, “Copy”, “Cut”, and “Paste” touch buttons in the note title and comment editing areas. Place the cursor in the text box or select some text, then click the corresponding button to exchange text with the system clipboard. Desktop versions also support system keyboard shortcuts and right-click menus.

After completing a move tree, choose “Tools” → “Generate node notes” in the upper-right corner to prepare it for note-taking. The program first displays a summary of the feature; click “Generate” to proceed or “Cancel” to leave the notes unchanged. It traverses the entire game record and creates one note page for each node with two or more direct branches and each leaf node with no further branches. Each new page has the title `TODO`, an empty comment, no board marks, and the default move-numbering mode. The same rules apply to the initial empty board and setup nodes. Nodes that already have note pages are skipped, even if those pages are empty. Generation keeps the current position unchanged. A single Undo removes the entire batch, and Redo restores it.

To remove notes from the entire game record, choose “Tools” → “Clear all notes” in the upper-right corner. After confirmation, this clears titles, comments, move-numbering modes, and board marks from every position. The whole operation takes one history step and can be fully restored with a single Undo.

### Board Marks

`ABC` letter marks can coexist with shape marks at the same position. Shape marks—triangles, squares, circles, and crosses—are mutually exclusive: each position can contain only one shape mark, and adding a different shape replaces the existing one.

- `ABC`: Add letter marks in the order of A-Z, a-z.
- `TR`: triangle mark.
- `SQ`: box mark.
- `CR`: circle mark.
- `MA`: cross mark.
- Eraser: remove shape marks.

Other interface elements are temporarily hidden in mark mode, while the square and circular hints for existing next-move branches remain visible to help you mark those positions. These hints also appear when entering mark mode from note preview. Clicking a hint adds or edits a note mark instead of entering the branch. Left-click an empty intersection or a stone to add a mark. Letter marks follow click order; clicking an existing letter removes it and renumbers later letters. Each intersection can have one shape mark: select another shape and click to replace it, or use the eraser to remove it. Submit with the green `✓` on the right, or discard with the red `✕` or `Esc`. Marks are light on black stones and dark on white stones or empty intersections.

### Move Numbering

The numbering method is mainly used for PPTX typesetting:

- **Branch relative numbering**: Renumber from 1 after the previous layout object node.
- **Branch Absolute Numbering**: Only mark move from the previous layout object node to the current position, but the numbering uses the actual move number of that move in the current branch.
- **Global Absolute Numbering**: Starting from the starting point of game, use the actual move number for all move in the current path.
- **Unnumbered**: The exported board does not display move numbering.

When there are multiple moves at the same intersection, the export will display the smallest number first, and explain the correspondence between this number and subsequent numbers below board.

When the notes panel is open and there are notes in the current position, board will be given priority to be displayed according to the numbering method selected on the current note tab, temporarily overriding the regular move number display options in the settings panel. It will be updated synchronously after switching note tags or roaming to other position with notes; when the current position has no notes and only displays the `+` tag, the normal settings will be used. The normal settings will also be restored after closing the note panel.

## Game Information

![game recordinfo](../gotepad-gd/assets/ui/sgf_info.svg)

The game record information panel can edit the game name, event, round, date, location, black and white names and rank, results, rules, komi, handicap number, time, countdown, layout name, recorder, source, copyright and game general rating and other commonly used SGF header information. Use the buttons to the right of the Rules heading to fill in `Chinese`, `Japanese`, or `Korean`, and those to the right of the Komi heading to fill in `0`, `6.5`, or `7.5`. You can still enter either value manually. The `∧` and `∨` buttons on the right of the title bar scroll smoothly up or down by two-thirds of the visible height.

After modification, click the green `✓` at the top of the panel to submit all fields at once, and click the red `✕` to give up. When editing content loses focus, it will also ask whether to keep it. Fields such as date, komi, handicap number, time and result should follow the interface example format, otherwise they may be rejected by the SGF validator when saving.

## Saving and Loading SGF

- Click "Save" or press `Ctrl+S`, confirm the path and save the current game record.
- Click "Save" or press `Ctrl+A` to select the new file.
- Saving to an existing location also asks for confirmation. Successful SGF saves do not display a success dialog. After a first save or Save As, the tab title changes to the saved file name. A failed save displays an error dialog.
- Closing a tag currently only confirms whether it is closed, and has not yet implemented complete "unsaved modifications" status detection. Please develop the habit of proactively saving.

Only one file picker can be open while loading, saving, exporting, or selecting KataGo files; repeatedly clicking the same button will not create another picker. On Windows, Gotepad cannot guarantee that a native picker hidden behind the main window will be brought forward by another click, so use the taskbar or `Alt+Tab` to return to the open picker.

Gotepad will read and write path numbers, legal files, branches, AB/AW/AE preset operations, titles, comments, common tags, and main password information. The program also writes Gotepad custom properties such as `AP[Gotepad:Version]`, `GP`, `XU` and `XN`, which are used to save the format version, position UID and note numbering method.

New records, and loaded records that omit rules or komi, use `Chinese` rules and `7.5` komi. When loading, if the rules name is not recognized by KataGo or komi is not a multiple of 0.5 from 0 through 100, Gotepad warns the user and substitutes those defaults. A komi ending in 0.25 or 0.75 also triggers a specific warning to check whether Chinese stone-counting points and territory-scoring points were confused. For SGF root extension properties that Gotepad can preserve, invalid characters are removed from property identifiers; a malformed property that becomes empty or collides with an existing property is discarded, and a warning is shown after loading. Saving again writes the repaired data in Gotepad's compatible format.

When saving SGF, Gotepad will take protective measures to try to avoid writing failure and damaging the original file. Important game record It is still recommended to use "Save As" regularly to create independent backups.

Note:

- It is not recommended to use a text editor to modify Gotepad custom properties at will, otherwise the reload may fail due to UID conflicts or type errors.
- For SGFs not generated by Gotepad, the program will not blindly trust these custom properties, but will verify or ignore values ​​that do not meet the range.
- Illegal move will not be imported. The pass in SGF is not managed as an board state node, but will be generated as required by game record when saved.
- External SGF software may not fully retain Gotepad's custom data such as multi-layer note numbers; it is recommended to retain the original files before exchanging across software.

## Checking for Updates

Gotepad automatically checks once at startup for a newer version applicable to the current platform. If an update is found, the text of the **Update** button below **Tools** on the far right changes to the same gold color as the active tab title; the startup check does not open the result window. Click **Update** to check GitHub again. When the check finishes, the window shows the current version, the newest available version, and notes for up to the five newest applicable versions in that range, ordered from newest to oldest. If a historical version has no separate GitHub Release, Gotepad attempts to use the version commit associated with its Tag. Releases prefixed for other platforms are ignored. If the current version is already the latest and its corresponding GitHub Release still exists, the window also shows that version's release notes.

Stable versions appear as `i.j.k` and accept only stable updates. Test versions appear as `test/i.j.k` and accept both test and stable updates. The program selects the highest base version among general releases and releases for the current platform. At the same base version, a stable release takes priority, allowing a test version to update to its stable counterpart. Draft releases are excluded.

Choose **GitHub** or **Cloud drive** in the upper-right corner, then click **Update** to open the corresponding download page in the system's default browser. Gotepad only checks for updates and opens the page; it does not download or install updates inside the application. If GitHub cannot be reached, the result window still displays the error and the Cloud drive link remains available.

## Exporting PPTX

Click "Export" in the upper right corner and select `.pptx` to save the location. Export using the B5 landscape template, and the following content will become the layout page:

- All position with notes;
- Each layer of notes of the same position;
- Force export of all branch leaf nodes even if there are no notes.

board uses a black and white publication style and draws notes designated move numbering, sequential letters, and TR/SQ/CR/MA graphic marks. Titles, comments, figure titles, and descriptions of repeated move numbers will be written in the layout.

Export traverses the entire game tree, not just the current playback path. Long comments are split into continuation pages whose titles include “（续）”. Note Focus mode still shows one page per note layer rather than splitting it into exported continuation pages. Both SVG and PNG exports show a page count, progress bar, and Cancel button. During generation, click Cancel, press `Esc`, or close the progress dialog to request cancellation. The dialog shows “Canceling export…” until the current rendering operation or other step finishes and the background task exits; it then closes, and you can export again. Cancel is temporarily disabled during the final write to the output file; wait for that write to finish. Closing the main desktop window is also temporarily blocked during export. Dismiss the export success dialog with Space, Enter, or `Esc`.

"Export board coordinates (left and upper sides)" in the settings can control whether the exported board has coordinates. After enabling, only the column letters are drawn on the upper side of board and the row numbers are drawn on the left side; the coordinates will be close to board and avoid the edge stone to minimize the additional space occupied. This option is off by default and applies to both SVG and PNG exports.

### SVG or PNG

Select the format in "Settings → PPTX Board Image":

| Format | Advantages | Notes |
|---|---|---|
| SVG (default) | Vectors are clear, have the best enlargement and printing quality, and generally have smaller file sizes | Some older versions of PowerPoint, WPS, or compatible software may not display embedded SVG |
| PNG | Can be displayed stably in more presentation software | board is generated at 1600×1600 pixels, the file is usually larger, and extreme enlargement is not as clear as SVG |

If the exported file is mainly used in the new version of PowerPoint or for high-quality printing, give priority to SVG; if it needs to be sent to users with unknown environments, or if you have encountered the problem that the board image is not displayed, choose PNG.

### Font

The board number in PPTX has been rasterized in PNG mode, but the title and comments are still editable text. Currently exported files do not embed fonts, it is recommended to install the Noto Sans CJK SC and Noto Serif CJK SC fonts included with the project on your editing or printing computer.

If the fonts are not installed, PowerPoint will replace them, possibly causing line breaks or layout changes.

## KataGo Analysis

![KataGo Analysis](../gotepad-gd/assets/ui/katago.svg)

The desktop version of Gotepad does not distribute the KataGo executable and neural network models with the software. You need to specify in the settings before use:

1. KataGo Analysis Engine executable file;
2. A neural network model compatible with this version (usually `.bin.gz`);
3. `.cfg` configuration file used by Analysis Engine.

After the settings are completed, click "Test Path". You can also run "automatic performance detection" to let the program estimate the number of search threads and batch size; the first initialization of backends such as TensorRT may take a long time, and the detection does not set a fixed time limit. You can view the automatically wrapped real-time output in a modal window that occupies about 80% of the current window and stop the test manually. After the test succeeds, click "Apply" directly in the result window to write the configuration and make the settings take effect. If you click "Cancel" or close the result window, the program asks for confirmation first, preventing an accidental action from forcing you to run the test again. Other settings are temporarily disabled during the test.

### Analyze the Current Position

After opening the KataGo panel:

- The play button starts the current position analysis, and the results are updated according to the set refresh interval.
- The pause button only pauses the interface refresh, KataGo continues to calculate; when resuming, the latest results are displayed.
- The Stop button sends a request to the engine to terminate the current analysis.
- “Increase analysis effort” reanalyzes the current position using the `maxplayouts` specified in the adjacent input; the value must be positive. Each up/down arrow changes the value by the saved “Analysis effort”, and saving that setting updates the step size. You can also enter any integer manually. While analysis runs, you can still pause interface updates or stop analysis.
- After checking "Continuous Analysis", roaming to a new position automatically starts a new analysis; at this time, the play, pause, and stop buttons are controlled by continuous mode. Switching game-record tabs or closing the current game record automatically stops continuous analysis, so it will not continue running on the newly selected record.

On desktop, the analysis panel displays “Initializing KataGo…” while the external engine starts. Analysis begins automatically when the engine is ready. Loading a model for the first time can take a while. While you wait, you can stop the current position analysis or cancel the whole-game analysis.

On Android, Gotepad monitors result progress for current-position, continuous, and entire-playback-path analysis. Monitoring pauses while the app is in the background and restarts its timer when the app returns to the foreground. If KataGo produces no result for an extended period, Gotepad automatically restarts the OpenCL analysis service and restores unfinished requests. If the engine still does not respond after automatic recovery, the current analysis stops and asks you to start it again.

The candidate table shows the location, current player's win rate, score lead, and variation entry. The top three candidates are marked on the board in translucent dark green, light green, and yellow. "Additional board candidates" can display 0 to 99 more candidates in a lighter yellow. "Top-three candidate opacity" and "Other candidate opacity" independently control the opacity of these two groups of board markers. After enabling "Show score lead", you can also enable "Show score lead on board candidates" on the next line. Each candidate marker then shows the current player's win rate above and score lead below, separated by a horizontal line. Disabling "Show score lead" also clears and disables "Show score lead on board candidates". If a candidate coincides with the actual next move on the current game-record path, it receives a thin black outline; this also applies to additional candidates. When the entire playback path has been analyzed, if the actual next move is not among the top three and its resulting win rate is at least 10 percentage points below the first choice, a pale red circle shows the negative win-rate difference at that move. Click "Enter" in the table to load a candidate sequence into the variation view. When the board is locked, you can also click a board candidate marker directly to enter its variation, then choose whether to keep or discard it.

### Analyze the Entire Playback Path

Click “Analyze full playback path” to generate win-rate and score-lead curves using the “Fast full-game analysis effort” setting. Only the current path is analyzed, not other side branches. During analysis, the button becomes “Cancel full-game analysis”; click it again to stop while retaining results already received. The default effort is low for quickly spotting trends, rather than precise conclusions. The vertical line marks the current position; click elsewhere on the curve to navigate there. Closing the KataGo panel stops current-position and whole-game analysis and disables continuous analysis.

The win-rate chart shows Black’s name in the upper-left corner and White’s name in the lower-left corner. If a rank is entered, it appears after the name, separated by a space. When you save a name or rank change in Game Information, the chart updates automatically. If a player’s name is blank, the corresponding corner is left blank.

KataGo’s win rate and score lead depend on the rules, komi, model, visits, and hardware. Results with few visits can fluctuate considerably; use more visits to check important conclusions. Desktop versions use the external KataGo engine configured by the user. Android prefers the device’s OpenCL GPU backend and automatically falls back to the more compatible Eigen CPU backend if OpenCL is unavailable or fails to start. iOS uses the built-in KataGo Metal GPU backend and 10b model, with no executable path to configure; analysis stops when the app enters the background and can be restarted after returning to the foreground. On Android and iOS, endgame scoring always uses the built-in 10b model and a separate configuration, rather than the external model selected for normal analysis or a Human SL model. The “Scoring visits” setting still applies. Entering scoring releases other analysis engines; subsequent analysis after leaving scoring reloads the previously selected model. Entering the background while scoring exits scoring mode. iOS also supports importing external models and running automatic performance detection for normal analysis or Human SL. After detection finishes, click “Apply” to save the suggested thread count and batch size. Keep the app in the foreground during detection; entering the background cancels it.

## Human-like Play

![human-like play](../gotepad-gd/assets/ui/katago_human_play.svg)

Click the human-like play icon below the normal KataGo icon to start with the Human SL model game from the current board position. Before starting, you can choose whether the AI ​​plays black or white, modern or pre-AlphaGo playing style, simulates playing strength, and the AI ​​calculation amount per hand; the calculation amount input box will display the current visits value in the "Human-like Play Visits" setting, and the temporary adjustment in the dialog box will only take effect for this game. Lower values ​​are faster, but have fewer human candidates for the master model to evaluate, making significant mistakes more likely; raising the value more fully suppresses candidates with excessive losses while still retaining the selected humans. The 9d levels for both modern and pre-AlphaGo styles apply a stricter main-model evaluation weight to suppress obvious mistakes; other levels retain the previous move-selection method. The program will retain the current board position, so the middle position that already has game record can be handed over to AI to take over.

After entering the human-like play mode, the KataGo analysis panel will automatically open. Human-like play uses temporary game record, the progress bar and regular board tools will be temporarily hidden, and only KataGo analysis, endgame scoring, undo, keep and give up buttons will be retained. The current position operation, candidate table and quick whole-game analysis button in the lower right corner of the analysis panel are all inoperable, but the win rate and score lead curves will continue to update with the game results. During human-like play, navigating the game with the mouse wheel, arrow keys, playback bar, forward/backward buttons, or analysis curves is disabled. On your turn, only the dedicated takeback button can undo your previous move and any subsequent AI replies together; takeback is unavailable while the AI is thinking. After exiting the mode, the analysis panel returns to the open or closed state it was in before entering. If you switch game-record tabs or create a new record while a human-like game is in progress, the program asks whether to keep the current game and continue, discard it and continue, or cancel. If the AI is thinking, its query is paused while the prompt is open and resumed when you cancel the operation.

The status message of the analysis panel will be prefixed with the current Human SL gear, for example `[rank_1d] The AI ​​is thinking...`. `rank_` represents the modern playing style, `preaz_` represents the playing style before AlphaGo appeared, and the second half is the playing strength selected by this game.

When the AI chooses to pass, the program asks whether you also want to pass; there is no separate pass button. If you choose to continue, you can keep playing on the board. After both sides pass, you can use endgame scoring to verify the result. When "AI resignation suggestion" is enabled in Settings, the program evaluates both Black and White using consecutive win/loss evaluations together with the current score lead. Evaluations accumulate even before the minimum move count, but no prompt appears early. Reaching the internal resignation criteria only displays a notice; it never resigns for either side or ends the game. You can choose to continue, keep, or discard the game. After each notice, the accumulated evaluation windows for both sides are cleared and start over. Clicking the green `✓` prompts you to confirm that the current game will end and its moves will be recorded in the original game record; the red `✕` or `Esc` discards this game after confirmation.

## Endgame Scoring

![endgame scoring](../gotepad-gd/assets/ui/territory_scoring.svg)

Endgame scoring currently supports only Chinese rules and ignores the komi stored in the game record. Fill all dame points before clicking the endgame scoring icon at the end of the toolbar on the right side of the board. This feature measures scores in Chinese counting units, called *zi*: transferring 3.5 zi from Black to White corresponds to a 7-point komi in the usual score-difference convention. Do not confuse these units.

The startup dialog offers three vertically arranged radio buttons. The winner is always determined using a 3.5-zi transfer: subtract 3.5 from Black’s stones-plus-territory total, add 3.5 to White’s total, and compare. The displayed winning margin uses the transfer specified below:

| Option | When the totals are equal after the 3.5-zi transfer | Transfer used for the displayed winning margin |
|---|---|---|
| 1. White wins a tie (default) | White wins | 3.75 zi from Black to White |
| 2. The first player to pass wins a tie | Treat the next-to-play color when scoring starts as the player who passes, and award that side the win | 3.25 zi if Black is next (White played last); 3.75 zi if White is next (Black played last) |
| 3. Keep the tie | Display a draw | 3.5 zi from Black to White |

※ Before selecting option 2, check that the board’s next-to-play color is correct. The program uses that color directly; it does not reconstruct the actual order of passes.

The winning margin is half the absolute difference between the two totals after applying the transfer for the selected option, displayed to two decimal places in zi. On a 19×19 board with no neutral points, raw totals of 184 for Black and 177 for White are equal after the 3.5-zi transfer: option 1 displays White winning by 0.25 zi; option 2 displays Black or White winning by 0.25 zi according to the next-to-play color; option 3 displays a draw. Neutral points are excluded from both sides’ area totals and all result calculations. They are listed separately, without adding points to make the two totals sum to 361 or to the total number of intersections on another board size.

Move numbers on stones are temporarily hidden during scoring; leaving scoring restores the previous display settings. The program uses the “Final scoring effort” setting to ask KataGo which side owns each intersection. This setting defaults to 200 visits and is independent of ordinary analysis effort and human-like play visits. The result appears as translucent region markers on the board; the separate log panel beside the green `✓` and red `✕` buttons displays engine startup messages and real-time progress line by line.

KataGo can misjudge life, death, and ownership. Click an intersection to switch its entire four-directionally connected ownership region to the other side. After checking all marks, click the green `✓`: the program removes stones judged dead from a calculation-only board, assigns the remaining empty regions, and lists each side’s stones, empty territory points, transfer, neutral points, winner, and winning margin, explaining the tie-breaking decision when applicable. Scoring then exits and displays the result; it does not remove stones from the game record or automatically fill in the game result. The red `✕` or `Esc` exits without changing the record. Scoring is an aid; complex life and death, seki, and unfinished dame still require review.

## Settings

Click the gear button in the upper-right corner or press `Ctrl+O`. After modifying settings, use the controls in the upper-left of the panel: green `✓` to save, blue `↺` to revert the current changes, and red `✕` to cancel and close. Use the `∧` and `∨` buttons on the left to scroll smoothly up or down by two-thirds of the visible settings area.

### Interface language

"Interface language" can be set to Chinese, Japanese, Korean, or English. Switching the option immediately previews that language; click the green `✓` to save it for future launches, or use the blue `↺`, red `✕`, or close the panel to restore the language that was active when Settings opened. Program buttons, prompts, tooltips, and core command messages numbered `[GNE…]` follow the selected language; record titles, notes, file names, raw KataGo logs, and SGF content are not translated. In desktop native file pickers, the title, confirmation button, and file-type description use Gotepad's current interface language, while other system-provided text may remain in the operating system language.

### Appearance and playback

- board Texture: Toggle light or dark wood grain.
- stone Texture: Switch glossy or matte black and white stone.
- Screen left and right margins (for mobile): In pixels, keep board, tab bars, buttons and panels away from the left and right edges of the screen at the same time, and apply them symmetrically; the default is `0 px`. On landscape devices with rounded corners or cutouts, you can gradually increase this value until the control is fully visible. The background texture will still fill the entire screen.
- board horizontal width ratio: Limit board to use the maximum proportion of the original available horizontal space. The allowed range is `50%~100%`, and the default is `100%`. On screens with tight horizontal space such as `4:3`, you can adjust it appropriately to reserve more space for notes and the KataGo analysis panel; board will still be fully displayed without cutting off the edges.
- UI scaling: When enabled, the interface scale calculated linearly from the window height is multiplied by the factor specified on the right. The default is `1.5`, making touch operation easier on phones and tablets. The allowed range is `0.50–2.00`; the adjustment buttons change the value by `0.1`, and manual input supports two decimal places. Values outside the range do not take effect. This option is also available on desktop.
- Display move numbers: show the last move, last 10 moves, all moves, or a custom count. The default is the last 10 moves, with absolute move numbers disabled; the custom range is 1–9999, initially 20.
- Absolute move number: Use absolute movemove number from the current branch, otherwise show relative numbering.
- Playback interval: delay between automatic playback steps, from 0.1 to 60 seconds; default 1 second.
- move Sound effect: Use the 0–100 slider to adjust, the default is 50, and it is muted when set to 0. The program will randomly play five real Gomove recordings; it will be played when a new move is successfully created and roaming to the next move node. Loading game record, roaming to the preset node and setup stones will not be triggered.
- Move confirmation: first displays a translucent pending stone; confirm the move with the green `✓` icon or by clicking the same intersection again. It is off by default on desktop and enabled by default on mobile platforms.
- PPTX Board Image: Switch between SVG and PNG, default is SVG.
- Export board coordinates: Display column letters on the upper side of PPTX board and row numbers on the left. The default is off.

### KataGo

- Analysis effort: `maxVisits` for the current position, from 1 to 100000; default 5000.
- Final scoring effort: `maxVisits` for endgame ownership, from 1 to 100000; default 200, independent of ordinary analysis effort.
- Analysis refresh interval: interval between intermediate results, from 0.1 to 60 seconds; default 1 second.
- Candidate variation length: maximum PV moves displayed and imported into variation mode, from 1 to 1000; default 10.
- Preview variations on hover: enabled by default. Hover over a candidate marker to preview its continuation move by move on the current board, without entering variation mode or modifying the game record. Moving the pointer away restores the original position and candidate markers. A mouse connected to a mobile device also supports hover. Without a mouse, unlock the board and enable move confirmation: selecting a candidate as a pending move starts the preview, and canceling the pending move exits it. During the preview, you can still click the original pending intersection again or use the confirmation icon to confirm the move; only that pending move is written to the game record. Confirming a move, clicking another feature, using a shortcut, or changing positions also exits the preview. After playback finishes, the final position remains visible until you exit the preview.
- Hover playback interval (seconds): 0–3 seconds, in steps of 0.1 seconds; default 0.5 seconds. Set to 0 to display the complete variation immediately.
- Number of additional board candidates: The number of board candidates displayed in addition to the top three candidates, ranging from 0 to 99, with the default value being 0.
- Top-three candidate opacity: Opacity of the top-three board candidate markers, from 0% to 100%. The default is 70%, and each arrow press changes it by 10%.
- Other candidate opacity: Opacity of additional board candidate markers, from 0% to 100%. The default is 30%, and each arrow press changes it by 10%.
- Display score lead: Controls whether candidate tables and curves display score lead.
- Score lead on board candidates: available when “Display score lead” is enabled and off by default. Shows both win rate and score lead on candidate markers; disabling “Display score lead” also turns this option off.
- Whole-game quick analysis visits: visits per position, from 1 to 100000; default 1 to prioritize speed.
- Test path: Check if executables, models and configurations can be launched.
- Automatic performance detection: Continues until KataGo completes the test or the user stops it, estimating suitable parameters for the current device. Benchmark output is displayed in a modal window while it runs; when finished, you can apply the result directly in that window or cancel after an additional confirmation.

When analysis settings are saved, existing candidate results and the win-rate and score-lead curves are retained. Any analysis request already in progress is stopped; if continuous analysis was enabled, it restarts automatically with the new settings. Whole-game quick analysis does not restart automatically. When run again, new results progressively replace the existing curve. After changing the KataGo executable, model, or configuration, retained results still come from the previous engine configuration until they are replaced.

“Apply” in the automatic performance-test results window also saves other pending changes in the settings panel; review them before applying. Human-like play effort ranges from 1 to 100000 visits, with a default of 200.

When opening the settings, if the saved KataGo path becomes invalid, the interface will clear the path and require you to select it again. Automatically generated performance configurations are saved in Godot's user data directory and are not written to the installation directory to accommodate permission differences on Windows, Linux, and macOS.

“KataGo Human-like Play” has its own settings area. On desktop, select a Human SL `.bin.gz` model compatible with the current KataGo executable. Android and iOS import models through the system file picker, and the app manages the imported files. A regular analysis model cannot replace a Human SL model. Normal analysis and human-like play require different model types; on mobile, importing and starting an engine checks the type marker inside the model and displays a message if the wrong type is selected. The file name does not determine the model’s purpose. On Android and iOS, human-like play always uses the built-in 10b model as its main analysis model, even if an external model is selected for normal analysis. Desktop versions continue to use the selected main analysis model. “Human-like play visits” sets both the default visits for new games and the actual workload used by automatic performance detection; rerun detection in this area after changing it. “AI resignation suggestion” is off by default; enabling it only adds resignation notices during play and never acts on the game automatically. Detection generates a separate configuration for human-like play and does not directly reuse normal-analysis detection results.

When starting the human-like play performance test, the program first checks the model path in the settings panel. If the path has not been saved or differs from the currently active path, the program asks whether to save the path first and continue. After confirmation, it also checks whether the file exists, can be read, and uses a supported format. If the check fails, you need to select a valid model again. After the performance test succeeds, click "Apply" in the result window to write the newly generated performance configuration and make it take effect; the program asks for confirmation again before canceling the result.

On Android and iOS, imported analysis or Human SL models must be between 1 KB and 1 GB, with at least twice the model’s size in available storage. Save settings after import; canceling settings does not activate the imported model.

## Keyboard Shortcuts

| Shortcut keys | Functions |
|---|---|
| `Control+Command+F` (macOS only) | Toggle fullscreen; restore the previous normal or maximized window state when leaving fullscreen |
| `Ctrl+N` | Create new game label |
| `Ctrl+S` | Save SGF |
| `Ctrl+A` | SGF Save As |
| `Ctrl+O` | Turn settings on or off |
| `Ctrl+Z` | Undo |
| `Ctrl+R` | Redo |
| `Ctrl+G` | Start direction find a stone towards game |
| `Ctrl+F` | Towards the end of game find a stone |
| `Ctrl+X` | Open the next branch sequence and deletion panel |
| `Ctrl+E` | Switch board lock |
| `Ctrl+Q` | Switch to black and white color of next hand |
| `Ctrl+H` | Enter setup stones mode |
| `Ctrl+T` | Enter variation |
| `Ctrl+M` | Open or close the notes panel |
| `Ctrl+W` | Open branch visualization view |
| `←` / `→` | Go back or forward one hand along the playback path |
| `Page Up` / `Page Down` | In note focus mode only: previous or next page, even while a text input has focus; `←` / `→` move the text cursor instead |
| `Esc` | Cancel the current mode, stop playing or close the current temporary interface, the specific behavior changes with the context |

On macOS, `Control+Command+F` toggles fullscreen even while a title, comment, or other text input has focus. In text inputs, `Ctrl+A`, `Ctrl+X`, and `Ctrl+Z` remain text-editing commands instead of Save As, branch organization, or game-record Undo; other app shortcuts can still trigger global actions. `←` and `→` do not navigate the game when a text input or list has focus. Press `Esc` to finish or cancel editing before using global shortcuts. In variation mode, use `←` and `→` to browse backward and forward; other regular shortcuts are unavailable, and `Esc` discards the variation and exits. In setup mode, use `Ctrl+Q` to switch colors and `Esc` to cancel. In normal game mode, `Ctrl+A` and `Ctrl+W` mean “Save As” and “Branch visualization”, unlike their defaults in some other software.

## Android and iOS Versions

The current version of Android supports arm64-v8a devices with Android 9 and higher, and is designed for landscape use. Copy the APK file to the device to install it; if the system blocks installation, you need to follow the system prompts to allow the application to be installed from that source.

In the Android and iOS settings panels, the human-like play start dialog, and the KataGo analysis panel, tapping a numeric field does not open the keyboard. Press and hold the value area for 0.5 seconds to start keyboard input. Note titles, note comments, and text fields in the game information panel use the same long-press behavior, so tapping or dragging does not immediately open the keyboard. On Android and iPadOS, you can also click these fields with the left mouse button or a trackpad, then type on a physical keyboard. You can also start typing as soon as you move focus to one of these fields with Tab or Shift+Tab. On Android, editing with a physical keyboard connects to the system input method without automatically opening the onscreen keyboard. On iPadOS, you can also use the system input method in these fields with a physical keyboard. For example, press Control+Space to switch between keyboards you have added. The Android Back button and Back gesture work like Esc. They cancel the current operation or close a dialog. If there is nothing to cancel on the main screen, Gotepad stays open. The value adjustment buttons on the right are widened and their arrows are enlarged for easier touch operation, while the original row height remains unchanged.

The Android version has built-in KataGo OpenCL/Eigen analysis backend, model and internally managed configuration files, without the need to select executable files or configuration paths. The model currently built into the APK is `g170e-b10c128-s1141046784-d204142634`, which belongs to the 10 block / 128 channel network of KataGo g170 extended training. Thanks to Jane Street and KataGo author David J. Wu (lightvector) for contributing computing power and data to the g170 training batch, and for contributing relevant model data to the public domain under CC0; also thanks to the pachi project for providing the download image of the model. The "Neural Network Model" in the settings uses the built-in model by default; you can also click "Browse" to import standard KataGo `.bin.gz` or `.txt.gz` weights through the Android system file selector. The import process will copy the model to Gotepad's application data directory, so subsequent movement or deletion of the original file will not affect use; please confirm that the device has sufficient storage space and running memory before importing large models. The dual-file Android optimization model used by software such as BadukAI is not a standard KataGo weight and cannot be loaded directly here. Click "Built-in" and save with green `✓` to switch back to the model provided with the software. The program will give priority to using the OpenCL GPU backend exposed by the device; if the device does not have an available OpenCL implementation, the driver initialization fails, or the independent analysis process exits abnormally, it will automatically fall back to the Eigen CPU backend. Options such as analysis calculation amount, refresh interval, candidate variationmove number, score lead display and quick whole-game analysis calculation amount can still be adjusted, and automatic performance detection can also be run; after the test finishes, click "Apply" directly in the result window to write the result to the internal configuration. The OpenCL backend needs to be tuned for the current GPU when running it for the first time or when changing models, and therefore may be significantly slower than subsequent launches. During initialization, “Initializing KataGo…” is displayed. Wait for loading and tuning to finish; analysis then starts automatically and updates the candidate table and board. There is no need to toggle continuous analysis repeatedly. Analysis will increase power consumption and heat generation. It is recommended to pay attention to the device temperature when analyzing for a long time.

Android Settings includes “Model-specific acceleration”, which is off by default. It supports 19×19 analysis for structurally compatible models. The program traverses the full trunk, nested residual blocks, attention, FFN, and output heads, selecting optimized operations by actual structure and dimensions rather than file names, internal names, or training checkpoints. Enable the option and save with the green `✓` before running automatic performance detection or normal analysis; disable it and save to restore the original implementation. Models, board sizes, or computation settings that do not meet the requirements continue to use the original implementation; there is no restriction on chip or GPU model. This is an experimental feature, and any speed improvement must be measured on your device. Run automatic performance detection with the option off and then on, and watch for unexpected changes in the analysis of the same position. The performance detection window shows the saved switch setting used for the run; checking the box without saving is not enough. After loading the model and before measuring performance, it also shows the internal model name, structural compatibility, candidate kernel counts, and whether the backend has actually enabled acceleration. Initialization failures and fallback during the run are reported. The `?` button beside the option explains the supported models, validation progress, and comparison procedure. Initial development and testing were carried out on XRing O3; improvements on other GPUs are not guaranteed. Compare disabled and enabled runs on the same device, saving each setting before starting automatic performance detection. Numerical validation is also recommended on a new device.

Earlier versions demonstrated speed improvements and completed numerical comparisons for tf2-b10c384 and b18c384nbt on XRing O3. Structural matching now covers convolutional, NBT, Transformer, and mixed networks in format versions 14–17, without metadata inputs and with compatible operations; it does not fix the training checkpoint, block count, or channel width. Matrix input channels must be multiples of 16 and output channels multiples of 32, with batch sizes of 1–32. Compatible 1×1 convolutions and projections can be accelerated; QKV and SwiGLU fusion also require matching dimensions. Other operations retain the original implementation. Structural compatibility does not mean every operation is replaced or that numerical correctness and speed have been validated. The new path may replace more operations, so previously tested models also need fresh validation.

“Model-specific acceleration” now also fuses the final projection and residual addition in compatible NBT models, combining these two computations to reduce intermediate data transfers and separate operations. After you enable and save the option, eligible models use this optimization automatically without additional settings; operations that do not meet the requirements retain the original implementation. Actual gains depend on the device, model, thread count, and batch size, so structural compatibility alone does not establish a speed improvement. After upgrading, run numerical validation again and compare speed on the same position with performance diagnostics disabled.

Model-specific acceleration requires FP16 storage to be enabled in the backend. The experimental kernel checks the device's FP16 capabilities independently and attempts to compile, so the original backend no longer needs to use FP16 computation as well. If automatic tuning does not select FP16 computation, this does not mean that the device lacks FP16 support or that the experimental kernel is necessarily slower. Performance detection distinguishes among reasons such as FP16 storage being disabled, insufficient device capabilities, and kernel compilation failure. The experimental path and the original implementation may use different computation precision; on a new device, run numerical validation before comparing speed.

Android also provides a “Numerical validation” button. First select and save a structurally compatible analysis model, then press the button. The program pauses the current analysis and automatically compares the original and experimental implementations using 32 fixed, generated legal positions at batch sizes 1, 2, 4, 8, 16, and 32. It also checks repeatability and consistency between individual and batched evaluations. Validation automatically disables performance diagnostics and switches between the two implementations; you do not need to toggle acceleration manually, and saved thread, batch, and switch settings are not changed. The window displays the maximum differences in move probabilities, win probability, score lead, and ownership, along with the report paths. Win and move probabilities use a 0–1 scale; score differences are measured in points. Use “Stop” to interrupt validation. An incomplete report cannot establish that validation passed. “Completed, reports awaiting review” means only that data collection has finished, not that numerical correctness has been accepted. Generated positions also do not replace targeted checks of ko fights, life and death, and other situations in real game records.

“Performance diagnostics (affects speed)” is a separate option and is off by default. When collecting information to investigate performance problems, enable it, save with the green `✓`, and enter analysis mode. Keep the same position under analysis for at least one minute, increasing the analysis calculation amount if necessary. Diagnostics adds overhead, so speeds displayed while it is enabled are not normal performance results. Disable it and save after collection. Automatic performance detection always disables these diagnostics but uses the saved acceleration setting. On Android, each performance detection report and diagnostic log is saved separately for later retrieval and analysis. When comparing two models or acceleration off versus on, use the same game position and keep device temperature, power supply, and display state as consistent as possible.

Historical logs from Android performance detection, performance diagnostics, and numerical validation are stored in the `o3-profile` folder under the existing app-specific external files directory. The program checks the history after startup and while running. Once the backend has exited and a log is no longer being written, it removes records from oldest to newest, aiming to retain at most 20 groups totaling no more than 200 MiB. The batch reports and summary from one numerical-validation run are treated as one group; validation reports from older versions without group markers are combined for retention or cleanup. An operation still in progress is never removed, and the newest group is also retained, so the total may temporarily exceed the limit. When a single performance-diagnostics file reaches approximately 20 MiB, the program records a truncation marker and stops further sampling while game analysis continues. Stop and restart analysis when you need to collect a new log. Copy reports that need to be retained long-term or submitted for troubleshooting to another location promptly; these historical logs are not cleaned up through the system's “Clear cache” function.

The Android version can load SGF through the system file selector, or paste the complete SGF text from the system clipboard; Chinese, Japanese, Korean and other file names and game record content can be displayed normally.

When starting KataGo analysis for the first time on iOS, or after changing models, wait for the model to load and the Metal backend to initialize. “Initializing KataGo…” is displayed during this process. Once ready, analysis continues automatically and updates the candidate results; there is no need to toggle continuous analysis repeatedly.

On iOS, tapping “Load” in the new-game screen opens the system file picker. You can select a `.sgf` file from local storage, iCloud Drive, or other enabled file providers in Files. You can also open an SGF with Gotepad from Files or another app that supports “Open with” or sharing. If Gotepad is not running, it starts and loads the file; if it is already running, the file opens in a new tab. iOS imports a copy and retains the original file name, so editing does not directly overwrite the source. The first save and “Save as” use the system file interface to choose a save location. After a successful save, “Save” updates the selected file. If the file has moved, permission has expired, or the file provider cannot write to it, use “Save as” to select a location again. PPTX export first generates the presentation, then opens the system file interface to choose where to save it; canceling the selection does not save the presentation. Tapping “Image” in the iOS new-game screen lets you choose “Photos” or “Files”. Photos lets you select photos and screenshots; Files lets you choose images from local storage, iCloud Drive, or other file providers. The Photos picker reads only the selected image and does not require access to your entire photo library. Canceling returns to the new-game screen. iOS also supports automatic board-image recognition and correction of the four corners and stones. “Camera” requests camera permission on first use. If you previously denied it, allow Gotepad to use the camera in system settings. Captured images are used only to import the board and are not automatically saved to the system photo library.

Android file managers or other applications that support system "open with" can open SGF directly using Gotepad. When the application is not running, it will start and load game record. When the application is already running, it will be opened in a new tab; the same game record that is already open will be switched to the existing tab. Files provided by external applications may only have read permissions. In this case, "Save" on the toolbar will automatically change to select a new location to save, and no attempt will be made to overwrite the read-only source.

When saving or saving SGF as a new file on Android, complete file selection and save confirmation before closing the app; successful saves do not display a separate success dialog. For PPTX export, wait for the success or failure dialog. If the original file cannot be overwritten, use “Save As” to select another location.

Android supports PPTX export in PNG compatibility mode. If your presentation software cannot display SVG board images, select PNG in Settings. PPTX files with SVG images can be viewed and edited in Microsoft’s official PowerPoint app; WPS may not display the SVG images.

## Data Locations and Usage Recommendations

- Settings and KataGo automatic performance configurations are saved in the current system user's application data directory.
- SGF and PPTX are saved in the user's own choice and will not be automatically saved in `user://`.
- The current version does not have a complete unsaved status prompt and automatic recovery mechanism. You should actively save before closing the tab or program.
- Before cutting branches in batches, editing game record information, or adjusting a large number of notes, it is recommended to "save" as a backup file first.
- When cross-software exchange is required, give priority to retaining a copy of Gotepad's original SGF to prevent other software from discarding custom attributes.
- When used for printing or presentation delivery, the fonts, board pictures and paging effects should be checked on the target computer; the desktop version can be exported using PNG when compatibility is uncertain.
- KataGo analysis will continue to use CPU/GPU. Analysis can be stopped during light operations such as note editing to reduce power consumption and device temperature.
