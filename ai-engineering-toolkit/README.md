# AI Engineering Toolkit

Agent Plugins 1.0 package for VS Code Copilot. Project- and language-independent; GitLab-specific delivery.

## Install
Clone or download the distribution repository and select the ai-engineering-toolkit directory (the directory containing plugin.json). In VS Code select the Copilot harness, enable chat.plugins.enabled if permitted, and run Chat: Install Plugin from Source. Select that local directory. Alternatively, for development register the absolute directory in user settings:

```json
{"chat.pluginLocations":{"C:/Development/download/ai-engineering-toolkit":true}}
```

Use one installation method only. Remove or disable any duplicate legacy customizations manually after backing them up. No PowerShell installer or symbolic links are required. For GitLab distribution, publish this package directory as the root of a dedicated private Git repository and install from its Git URL. Enterprise policy and authentication may restrict installation.

## Workflow
Select Repository Orchestrator. It delegates to Architect (optional), Tester, Developer, Specification Reviewer and Quality Reviewer. Skills are in skills/; Copilot-specific agents are in com.github.copilot/agents/. GitLab delivery uses gitlab-workflow with an authenticated glab CLI or configured integration. No bundled MCP server or credentials are required.

## Acceptance smoke test
1. Open Chat: Open Customizations, Plugins; verify ai-engineering-toolkit is enabled.
2. Verify six agents and six skills are discovered, including hidden specialists where the UI exposes them.
3. Start a fresh Copilot session in a disposable repository. Ask Repository Orchestrator to implement a small change with tests and no remote writes.
4. Inspect actual delegation calls, skill reads, test/build evidence and independent review results. Fail if any required stage is simulated or missing.
5. Separately test GitLab read access and an authorized merge request in a sandbox project.
6. Disable the plugin and verify its components are no longer available; avoid duplicate local definitions.

Markdown instructions are not deterministic enforcement. Checkpoints support manual resumption. Runtime verification remains required. Bump plugin.json version for releases. Never commit credentials or corporate data.

Reference: https://code.visualstudio.com/docs/agents/reference/agent-plugin-reference
