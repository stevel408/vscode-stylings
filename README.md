# VS Code Custom Styling Configuration

This project demonstrates how to customize VS Code's appearance and markdown rendering using workspace-specific configuration files. It includes a dark theme with warm tones and custom markdown styling.

## Preview

![VS Code with custom styling applied](screenshot.png)

*The screenshot shows VS Code with the custom warm-toned theme applied, displaying both the editor with syntax highlighting and the markdown preview with custom heading colors and code styling.*

## Files Overview

### `.vscode/settings.json`
The main configuration file that customizes VS Code's color scheme and markdown rendering settings.

### `.vscode/md-styles.css`
Custom CSS styles for markdown preview rendering in VS Code.

## Color Scheme Customization

### Editor Colors
The configuration applies a dark theme with warm, reddish-brown tones:

- **Background**: `#361b1a` (dark reddish-brown)
- **Foreground**: `#a9b1d6` (light blue-gray text)
- **Line numbers**: `#565f89` (muted blue-gray)
- **Selection**: `#515c7e` (purple-gray highlight)
- **Current line**: `#292e42` (subtle dark blue highlight)

### Interface Colors
- **Sidebar/Activity Bar**: `#45231f` (medium reddish-brown)
- **Title Bar**: `#85432f` (lighter brown when active)
- **Status Bar**: `#45231f` (matches sidebar)
- **Tabs**: Active tabs use `#45231f`, inactive tabs use `#361b1a`
- **Panel**: `#45231f` (matches sidebar)
- **Terminal text**: `#1ad355` (bright green)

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

## How to Use

1. **Clone or copy the files** to your project directory
2. **Open the project in VS Code** - the settings will automatically apply to this workspace
3. **View markdown files** to see the custom styling in the preview pane

## File Structure
```
your-project/
├── .vscode/
│   ├── settings.json     # VS Code workspace settings
│   └── md-styles.css     # Custom markdown styles
└── README.md            # This documentation
```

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