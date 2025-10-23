# Claude Monitor

A lightweight monitoring and instrumentation wrapper for Claude Code sessions that tracks file system changes, Git activity, and session statistics in real-time.

## Overview

Claude Monitor wraps the `claude` command-line interface to provide detailed observability into what happens during a Claude Code session. It tracks which files are modified, monitors Git changes, measures session duration, and generates comprehensive JSON reports.

## Features

- **Real-time File System Monitoring** - Track all file changes during a Claude session
- **Git Integration** - Monitor Git diff statistics, branch info, and commit details
- **Session Analytics** - Record session duration, exit codes, and working directory context
- **Live Statistics** - View active session metrics in real-time from another terminal
- **Comprehensive Logging** - Generate detailed JSON reports for post-session analysis
- **Smart Filtering** - Automatically excludes noise from build artifacts, node_modules, and temporary files
- **Non-intrusive** - Works as a transparent wrapper without modifying Claude's behavior

## Requirements

- macOS or Unix-like system
- Bash shell
- Python 3 (for JSON processing)
- Git (optional, for Git integration)
- `fswatch` (optional but recommended for file monitoring)

## Installation

1. Clone this repository:
```bash
git clone https://github.com/kari-pikkarainen/claude-code-monitor.git
cd claude-code-monitor
```

2. Make scripts executable:
```bash
chmod +x claude-code-monitor watch-claude-session.sh
```

3. Install fswatch (macOS):
```bash
brew install fswatch
```

4. Add to your PATH or create an alias:
```bash
# Option 1: Add to PATH
export PATH="$PATH:/path/to/claude-monitor"

# Option 2: Create alias in ~/.bashrc or ~/.zshrc
alias claude-mon='/path/to/claude-monitor/claude-code-monitor'
```

## Usage

### Basic Usage

Run Claude with monitoring:
```bash
./claude-code-monitor [claude arguments]
```

Example:
```bash
./claude-code-monitor "Fix the authentication bug"
```

### Live Session Monitoring

In another terminal, watch the active session in real-time:
```bash
./watch-claude-session.sh
```

This will display live statistics updated every 2 seconds, including:
- Files changed count
- Recent file modifications
- Git statistics
- Session duration

### Viewing Session Reports

Session reports are saved to `~/.ai-tools-monitor/`:
```bash
# List all sessions
ls -lt ~/.ai-tools-monitor/session_*.json

# View latest session
cat ~/.ai-tools-monitor/session_*.json | tail -1 | python3 -m json.tool

# View specific session
cat ~/.ai-tools-monitor/session_20250123-143022.json | python3 -m json.tool
```

## Output Format

Each session generates a comprehensive JSON report:

```json
{
  "session_id": "20250123-143022",
  "status": "completed",
  "start_time": "2025-01-23T14:30:22+00:00",
  "end_time": "2025-01-23T14:35:45+00:00",
  "duration_seconds": 323,
  "command": "claude Fix the authentication bug",
  "working_directory": "/Users/username/project",
  "git": {
    "branch": "main",
    "initial_commit": "a1b2c3d",
    "files_changed": 3,
    "stats": "3 files changed, 52 insertions(+), 28 deletions(-)",
    "file_details": [
      {
        "file": "src/auth.ts",
        "status": "modified",
        "changes": "+15 -8"
      }
    ]
  },
  "exit_code": 0,
  "filesystem": {
    "files": [
      "src/auth.ts",
      "src/middleware/auth.ts",
      "tests/auth.test.ts"
    ],
    "by_extension": {
      ".ts": 3
    },
    "total": 3
  }
}
```

## Files Excluded from Monitoring

The monitor automatically excludes:
- `.git` directories
- `node_modules`
- `__pycache__`
- `.ai-tools-monitor` (its own logs)
- Temporary files (`.DS_Store`, `.swp`, `.tmp`)
- Test databases (`test-*.db`, `.db-journal`)
- Build artifacts (`.tsbuildinfo`)

## Use Cases

1. **Development Analytics** - Track which files are touched during coding sessions
2. **Audit Trail** - See exactly what Claude modified during a session
3. **Productivity Metrics** - Measure session duration and activity levels
4. **Debugging** - Understand unexpected file changes
5. **Git Workflow** - Monitor changes before committing
6. **Team Collaboration** - Share session reports to show changes made

## How It Works

1. **Session Initialization** - Creates unique session ID and prepares logging
2. **Background Monitoring** - Launches fswatch to track file system changes
3. **Live Stats Updates** - Updates statistics JSON file every 3 seconds
4. **Claude Execution** - Runs the actual `claude` command with all arguments
5. **Final Report** - Generates comprehensive JSON report with Git diff and file changes
6. **Cleanup** - Terminates background processes and removes temporary files

## Limitations

- Requires `fswatch` for file monitoring (gracefully degrades without it)
- macOS-focused (date command syntax may need adjustment for Linux)
- No Windows support (Unix-specific commands)
- Limited to monitoring single Claude invocation
- No aggregation across multiple sessions
- No web UI or graphical dashboard

## File Structure

```
claude-monitor/
├── claude-code-monitor         # Main monitoring wrapper script
├── watch-claude-session.sh     # Live session viewer utility
├── example.txt                 # Sample output documentation
└── README.md                   # This file
```

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

Kari Pikkarainen
