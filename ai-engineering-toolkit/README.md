# AI Engineering Toolkit

Private, version-controlled personal Copilot customizations for VS Code.

## Layout
- `agents/`: reusable custom agents (`*.agent.md`)
- `skills/`: reusable agent skills (`SKILL.md`)
- `scripts/install.ps1`: non-overwriting global installation
- `scripts/validate.ps1`: inspect installed entries and Git changes

## Setup (Windows, VS Code stable)
1. Clone this repository or download the branch archive.
2. Preview: `powershell -File .\scripts\install.ps1 -WhatIf`
3. Install: `powershell -File .\scripts\install.ps1`
4. If symbolic links are blocked, use `-CopyInsteadOfLink` (copies do **not** auto-sync edits).
5. Reload VS Code, check Chat agent selector and available skills.
6. Diagnose: `powershell -File .\scripts\validate.ps1`

Defaults target `%APPDATA%\Code\User\prompts` for user agents and `%APPDATA%\Code\User\skills` for skills. VS Code Insiders, portable installations, profiles, or newer versions may use different locations; override `-UserProfilePath` and confirm discovery in your installation.

The installer **never overwrites** existing files. Back up existing customizations before consolidating. Symlinks may require Windows Developer Mode or elevation. Avoid committing secrets and organization-sensitive content.

## Engineering orchestration
Select Repository Orchestrator in Copilot Chat. It delegates to Architect (optional), Tester, Developer, Specification Reviewer and Quality Reviewer. Specialists are hidden from the user selector but available for model invocation. The testing, implementation and review skills are reusable across languages and projects. GitLab delivery uses the gitlab-workflow skill, an authenticated glab CLI or configured integration, and actual pipeline evidence. No GitHub project APIs are required. GitHub is only a distribution location for this toolkit.

Example: Implement the requested change in the selected repository, using the specialist workflow. Read the GitLab issue if supplied, and prepare a merge request only if authorized.

Validate native subagent invocation and skill discovery in your VS Code version before production use. Markdown instructions are not deterministic enforcement. Checkpoints support manual resumption, not automatic session restart. Existing installed copies may require manual replacement; symbolic links reflect source updates.
