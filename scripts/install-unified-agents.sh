#!/bin/bash
# Installation script for Claude Code Unified Agents

echo "Installing Claude Code Unified Agents..."

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "ERROR: Git is not installed. Please install git and try again."
    exit 1
fi

# Clone repository
cd ~
if [ -d "claude-code-unified-agents" ]; then
    echo "WARNING: claude-code-unified-agents directory already exists"
    echo "Do you want to reinstall? (y/n)"
    read -r answer
    if [ "$answer" = "y" ]; then
        rm -rf claude-code-unified-agents
    else
        echo "Installation cancelled"
        exit 0
    fi
fi

echo "Cloning repository..."
git clone https://github.com/stretchcloud/claude-code-unified-agents.git

cd claude-code-unified-agents

# Run installation script
if [ -f "scripts/install.sh" ]; then
    echo "Running installation script..."
    chmod +x scripts/install.sh
    ./scripts/install.sh
else
    echo "WARNING: Installation script not found, performing manual installation..."

    # Create agents directory
    mkdir -p ~/.claude/agents

    # Copy agents
    if [ -d "agents" ]; then
        cp -r agents/* ~/.claude/agents/
        echo "SUCCESS: Agents copied to ~/.claude/agents/"
    fi
fi

echo ""
echo "Installation completed successfully"
echo ""
echo "Available agents:"
ls -1 ~/.claude/agents/ 2>/dev/null | head -10
echo ""
echo "Usage in Claude Code:"
echo "   @agent-name your request here"
echo ""
