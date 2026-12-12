# ui-references plugin

Real UI references for design and prototyping. The plugin connects your AI tool to
**ui-references**, a private library of 66,846 screens from 192 web and mobile apps and 5,627
curated designs, and adds a skill that turns what it finds into a **Pattern brief** (layout,
spacing, type, colour, components, flow, copy tone) before anything is built.

One plugin works in **Claude** (chat, projects, Cowork, Claude Code) and **Codex**.

| What's inside | |
|---|---|
| MCP server | `https://ui-mcp.purispuli.org/mcp` (hosted, Streamable HTTP, sign in with GitHub) |
| Skill | `ui-references`: search the library, write the Pattern brief, build in any medium, credit the sources |

**Access is by invitation.** This repo is public so every tool can install the plugin without
extra setup, but the library itself only answers people Sandro has added on GitHub. Not added
yet? Ask Sandro ([@sandrotsurkava](https://github.com/sandrotsurkava)), then accept the
invitation at <https://github.com/sandrotsurkava/ui-references/invitations>. Being a collaborator
also gives write access to the server's code repository, so accept with your work GitHub account.

Full guide, with a tab for each tool: **<https://ui-mcp.purispuli.org/install>**

## Install

### Claude app (claude.ai, desktop, mobile, Cowork)

1. Open **Plugins** in the sidebar (on some accounts it is still **Customize** > **Plugins**) and
   choose **Add**, then **Add marketplace**.
2. Enter `sandrotsurkava/ui-references-plugin`.
3. Find **ui-references** and choose **Add**.
4. Open the plugin's **Connectors** tab: if the **ui-references** connector shows **Not added**,
   add it; choose **Connect**, then **Allow** and **Authorize** on GitHub.
5. Start a new chat.

Check it worked: the connector shows **Connected**, and in a new chat
`use ui-references: settings screen with toggles, iOS` answers with screens and images.

A plugin added here is saved to your Claude account, so Claude Code (signed in to the same
account) gets it too. On a Team or Enterprise plan, an Owner may need to allow the marketplace
or add the connector for the organization first.

### Claude Code

```sh
curl -fsSL https://ui-mcp.purispuli.org/install.sh | sh
```

Or in a Claude Code session:

```text
/plugin marketplace add sandrotsurkava/ui-references-plugin
/plugin install ui-references@ui-references
```

Then start a new session, run `/mcp`, pick **ui-references**, choose **Authenticate**, and
**Allow** + **Authorize** on GitHub. Check it worked: `/mcp` shows ui-references as connected
(`claude mcp list` in a terminal doesn't list a plugin's servers).

### Codex

```sh
curl -fsSL https://ui-mcp.purispuli.org/install.sh | sh
```

Or by hand:

```sh
codex plugin marketplace add sandrotsurkava/ui-references-plugin
codex plugin add ui-references@ui-references
codex mcp login ui-references
```

Over SSH, or with the browser on another machine: `codex mcp login ui-references --no-browser`,
then paste the redirect URL back. Check it worked: `codex mcp list` shows ui-references without
"Not logged in".

Agents setting this up for someone: run the installer with `sh -s -- --no-login` so it doesn't
wait for a browser, then hand the sign-in steps above to the user.

## Use it

- In a prompt: `use ui-references: pricing page with three tiers, web`
- In a project's `CLAUDE.md` or `AGENTS.md`: `For UI design or prototyping in this project, use ui-references for real-world references first.`
- By name: `/ui-references:ui-references` (Claude Code), or pick it from the `/` menu in the Claude app.

## Updates

- **Claude app:** updates arrive from this repo by themselves; **Check for updates** on the
  plugin pulls them now.
- **Claude Code and Codex:** run the one-line installer again. By hand:
  `claude plugin marketplace update ui-references`, then
  `claude plugin update ui-references@ui-references` (or turn on auto-update for the marketplace
  in `/plugin` > Marketplaces); `codex plugin marketplace upgrade ui-references`, then
  `codex plugin add ui-references@ui-references`.

## Remove

```sh
codex mcp logout ui-references
claude plugin uninstall ui-references@ui-references
codex plugin remove ui-references@ui-references
claude plugin marketplace remove ui-references
codex plugin marketplace remove ui-references
```

Skip the first line if you never signed in to Codex. In the Claude app, disconnect the connector
on the plugin's **Connectors** tab first (removing the plugin leaves it connected), then the
plugin's menu > **Remove**.

## Privacy

The plugin itself holds no data and no secrets: a skill (instructions) and the server address.
Searches go to the ui-references server, which keeps the GitHub login and id of whoever signs in
and logs requests without query strings, for access control and troubleshooting. Screens and
designs belong to their creators and companies: agents borrow patterns, never logos, brand
assets or exact copy, and credit each reference by its source link. Details:
<https://ui-mcp.purispuli.org/install#privacy>.

## For maintainers

The skill lives here and nowhere else. To release:

1. Edit `plugins/ui-references/skills/ui-references/SKILL.md`.
2. Bump the version in the skill's `<!-- ui-references X.Y.Z ... -->` line and in both manifests
   (`.claude-plugin/plugin.json`, `.codex-plugin/plugin.json`). Users only receive a release
   when the version changes.
3. Run `scripts/check.sh` (versions agree, JSON parses, `claude plugin validate` passes).
4. Push to `main`.
