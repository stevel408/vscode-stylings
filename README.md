# VS Code Custom Styling Configuration

This project demonstrates how to customize VS Code's appearance and markdown rendering using workspace-specific configuration files. It includes a dark theme with warm tones and custom markdown styling.

## Preview

### 🔴 Warm Theme
![VS Code with warm theme applied](screenshot-warm.png)

### 🔵 Cool Theme  
![VS Code with cool theme applied](screenshot-cool.png)

*The screenshots show VS Code with both custom themes applied, displaying the editor with syntax highlighting and the markdown preview with custom heading colors and code styling.*

## How to Use

1. **Clone or copy the files** to your project directory
2. **Open the project in VS Code**
3. **Activate a theme** by running `./switch-theme.sh warm` (or `cool`) - this creates the active settings file
4. **Reload VS Code window** (`Cmd+R` or `Ctrl+R`) to apply the theme
5. **View markdown files** to see the custom styling in the preview pane

## Switching Between Themes

### Option 1: Using the Switch Script (Recommended)

The project includes a convenient script to switch between themes:

```bash
# Check current theme
./switch-theme.sh

# Switch to warm theme
./switch-theme.sh warm

# Switch to cool theme  
./switch-theme.sh cool
```

After switching, reload your VS Code window (`Cmd+R` on Mac, `Ctrl+R` on Windows/Linux) to see the changes.

### Option 2: Manual Switching

You can also manually switch themes by copying the appropriate configuration:

**To switch to cool theme:**
```bash
cp .vscode/settings-cool.json .vscode/settings.json
```

**To switch to warm theme:**
```bash
cp .vscode/settings-warm.json .vscode/settings.json
```

### Option 3: VS Code Settings UI

For temporary theme switching during your session:
1. Open VS Code settings (`Cmd+,` or `Ctrl+,`)
2. Search for "workbench color customizations"
3. Edit the JSON directly in the settings UI

## Available Themes

This project includes two contrasting themes that you can easily switch between:

### 🔴 Warm Theme (Default)
A cozy, warm-toned theme with reddish-brown colors - perfect for extended coding sessions.

### 🔵 Cool Theme
A crisp, cool-toned theme with blue and cyan colors - great for focused work and readability.

## Files Overview

### `.vscode/settings.json`
The active VS Code configuration file. This gets overwritten when switching themes and is ignored by git to prevent unwanted commits.

### `.vscode/settings-warm.json`
Warm theme configuration with reddish-brown tones - cozy and comfortable for extended coding sessions.

### `.vscode/settings-cool.json`
Cool theme configuration with blue and cyan tones - crisp and focused for productivity.

### `.vscode/md-styles.css`
Custom CSS styles for markdown preview rendering in VS Code. Works with both themes.

## Color Scheme Customization

### Warm Theme - Editor Colors
The warm configuration applies a dark theme with reddish-brown tones:

- **Background**: `#361b1a` (dark reddish-brown)
- **Foreground**: `#a9b1d6` (light blue-gray text)
- **Line numbers**: `#565f89` (muted blue-gray)
- **Selection**: `#515c7e` (purple-gray highlight)
- **Current line**: `#292e42` (subtle dark blue highlight)

### Cool Theme - Editor Colors
The cool configuration applies a dark theme with blue and cyan tones:

- **Background**: `#1a1f36` (dark navy blue)
- **Foreground**: `#a9d6e5` (light cyan text)
- **Line numbers**: `#5c7a89` (muted blue-gray)
- **Selection**: `#4a6584` (steel blue highlight)
- **Current line**: `#252d42` (subtle dark blue highlight)

### Warm Theme - Interface Colors
- **Sidebar/Activity Bar**: `#45231f` (medium reddish-brown)
- **Title Bar**: `#85432f` (lighter brown when active)
- **Status Bar**: `#45231f` (matches sidebar)
- **Tabs**: Active tabs use `#45231f`, inactive tabs use `#361b1a`
- **Panel**: `#45231f` (matches sidebar)
- **Terminal text**: `#1ad355` (bright green)

### Cool Theme - Interface Colors
- **Sidebar/Activity Bar**: `#1f2d45` (medium navy blue)
- **Title Bar**: `#2f4f6f` (steel blue when active)
- **Status Bar**: `#1f2d45` (matches sidebar)
- **Tabs**: Active tabs use `#1f2d45`, inactive tabs use `#1a1f36`
- **Panel**: `#1f2d45` (matches sidebar)
- **Terminal text**: `#55d3ff` (bright cyan)

## Markdown Styling

### Heading Colors
The markdown styles use a salmon/red color palette for headings:
- **H1**: `lightsalmon` (#FFA07A)
- **H2**: `salmon` (#FA8072)
- **H3**: `indianred` (#CD5C5C)

### Code Highlighting
- **Inline code**: `lightgreen` (#90EE90)

### Auto-Numbering (Optional)
The CSS includes commented-out code for automatic heading numbering:
- Implements hierarchical numbering (1, 1.1, 1.1.1, etc.)
- Uses CSS counters to track heading levels
- Can be enabled by uncommenting the relevant CSS rules

## File Structure
```
your-project/
├── .vscode/
│   ├── settings.json         # Active settings (gets overwritten by theme switching)
│   ├── settings-warm.json    # Warm theme configuration (source)
│   ├── settings-cool.json    # Cool theme configuration (source)
│   └── md-styles.css         # Custom markdown styles
├── .gitignore               # Ignores settings.json to prevent theme switching commits
├── switch-theme.sh          # Theme switching script
├── screenshot-warm.png      # Warm theme preview
├── screenshot-cool.png      # Cool theme preview
└── README.md               # This documentation
```

## Git Integration

The project uses a clever approach to handle theme switching with git:
- **Theme source files** (settings-warm.json, settings-cool.json) are tracked in git
- **Active settings file** (settings.json) is ignored by git via .gitignore
- **Theme switching** copies from source files to the active file without creating git changes
- **New users** get the warm theme by default when they first run the switch script

## Customization

### Modifying Colors
Edit `.vscode/settings.json` and change the hex color values in the `workbench.colorCustomizations` section.

### Adding Markdown Styles
Edit `.vscode/md-styles.css` to customize:
- Heading styles and colors
- Code block appearance
- Text formatting
- Layout and spacing

### Enabling Auto-Numbering
To enable automatic heading numbering in markdown:
1. Open `.vscode/md-styles.css`
2. Uncomment the CSS rules starting from line 20
3. Adjust the counter rules as needed

## Color Reference
The project uses colors from the [W3Schools color groups](https://www.w3schools.com/colors/colors_groups.asp) for easy reference and modification.

## Notes
- Settings apply only to the current workspace
- Markdown styles only affect the preview pane, not the editor
- Terminal text color is set to bright green for better visibility
- The theme works well for extended coding sessions with reduced eye strain