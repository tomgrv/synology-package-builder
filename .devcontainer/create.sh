#!/bin/sh

### Ensure correct access rights
sudo chown -Rf vscode:vscode ${containerWorkspaceFolder:-.}/* ${containerWorkspaceFolder:-.}/.*
sudo chmod -Rf 755 ${containerWorkspaceFolder:-.}/* ${containerWorkspaceFolder:-.}/.*

### Rebuild the builder image so the baked-in /stubs match the workspace
docker build -t synology-package-builder "${containerWorkspaceFolder:-.}" || echo "stubs image rebuild skipped (docker unavailable)"
