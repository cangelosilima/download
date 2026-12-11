---
name: repository-discovery
description: Inventory independent Git repositories and collect dependency evidence.
---
# Procedure
1. Enumerate `.git` directories or gitfiles beneath the workspace root; exclude generated/build directories.
2. Save inventory with stable relative paths.
3. Inspect project and dependency manifests without changing application files.
4. Update progress after each repository and reconcile counts before reporting.
