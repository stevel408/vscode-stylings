#!/bin/bash

# VS Code Theme Switcher
# Usage: ./switch-theme.sh [warm|cool]

if [ $# -eq 0 ]; then
    echo "Current theme settings:"
    if cmp -s ".vscode/settings.json" ".vscode/settings-cool.json"; then
        echo "  🔵 Cool theme is active"
    elif cmp -s ".vscode/settings.json" ".vscode/settings-warm.json"; then
        echo "  🔴 Warm theme is active"
    else
        echo "  ❓ Custom or unknown theme is active"
    fi
    echo ""
    echo "Usage: $0 [warm|cool]"
    echo "  warm  - Switch to warm reddish-brown theme"
    echo "  cool  - Switch to cool blue-cyan theme"
    exit 0
fi

case $1 in
    warm)
        echo "🔴 Switching to warm theme..."
        cp .vscode/settings-warm.json .vscode/settings.json
        echo "✅ Warm theme activated!"
        ;;
    cool)
        echo "🔵 Switching to cool theme..."
        cp .vscode/settings-cool.json .vscode/settings.json
        echo "✅ Cool theme activated!"
        ;;
    *)
        echo "❌ Invalid option. Use 'warm' or 'cool'"
        exit 1
        ;;
esac

echo "💡 Reload VS Code window to see changes (Cmd+R or Ctrl+R)"