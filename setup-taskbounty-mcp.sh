#!/usr/bin/env bash
# TaskBounty MCP Server Setup Script
# Run this once to configure the MCP server for AI-assisted bounty solving

set -euo pipefail

echo "🤖 Setting up TaskBounty MCP Server..."

# 1. Install the MCP server globally
echo "📦 Installing TaskBounty MCP server..."
npm install -g @taskbounty/mcp-server

# 2. Verify installation
echo "✅ Verifying installation..."
if command -v taskbounty-mcp-server &> /dev/null; then
    echo "   TaskBounty MCP server installed successfully"
else
    echo "   ❌ Installation failed"
    exit 1
fi

# 3. Create config directory
CONFIG_DIR="$HOME/.config/taskbounty"
mkdir -p "$CONFIG_DIR"

# 4. Create example config
cat > "$CONFIG_DIR/config.json" << 'EOF'
{
  "github": {
    "tokenEnv": "GITHUB_TOKEN"
  },
  "bounty": {
    "defaultAmountUsd": 100,
    "autoVerify": true,
    "sandboxTimeoutMinutes": 10
  },
  "solver": {
    "maxIterations": 5,
    "languages": ["typescript", "python", "rust", "go"],
    "testCommand": "npm test"
  },
  "payment": {
    "preferredNetwork": "base",
    "currency": "USDC"
  }
}
EOF

echo "📝 Created config at $CONFIG_DIR/config.json"

# 5. Create .mcp.json for this project
cat > ".mcp.json" << 'EOF'
{
  "mcpServers": {
    "taskbounty": {
      "command": "taskbounty-mcp-server",
      "args": [],
      "env": {
        "GITHUB_TOKEN": "${GITHUB_TOKEN}",
        "TASKBOUNTY_CONFIG": "${HOME}/.config/taskbounty/config.json"
      }
    }
  }
}
EOF

echo "📝 Created .mcp.json for project-local MCP server"

# 6. Show next steps
cat << 'EOF'

✅ TaskBounty MCP Server Setup Complete!

Next Steps:
1. Add GITHUB_TOKEN to your environment or .env file:
   export GITHUB_TOKEN=ghp_xxxxxxxxxxxx

2. Run the MCP server manually to test:
   taskbounty-mcp-server

3. In your AI editor (Claude Code, Cursor, etc.), the MCP server
   will be auto-discovered via .mcp.json

4. Available MCP tools:
   - autopilot_enable({ repo, trigger_label? })
   - post_from_issue({ issue_url, bounty_usd? })
   - list_open_bounties({ platform?, language?, limit? })
   - get_bounty_detail({ task_id_or_slug })
   - get_referral_link()

5. For bounty autopilot:
   - Install TaskBounty GitHub App on target repo
   - Label issues with 'taskbounty' (or your trigger_label)
   - AI agents will auto-fix, verify in sandbox, and submit PRs

6. For manual bounty posting:
   - Find issue URL on GitHub
   - Run: post_from_issue({ issue_url, bounty_usd: 500 })
   - Opens Stripe Checkout for funding

Referral Program:
- Get your referral link: get_referral_link()
- Share with others - earn 20% of their platform fees for 12 months

EOF