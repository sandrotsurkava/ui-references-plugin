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
yet? Ask Sandro, then accept the invitation at
<https://github.com/sandrotsurkava/ui-references/invitations>.

Full guide, with a tab for each tool: **<https://ui-mcp.purispuli.org/install>**

## Install

### Claude app (claude.ai, desktop, mobile, Cowork)

1. Open the **Plugins** page (Customize > Plugins) and choose **Add**, then **Add marketplace**.
2. Enter `sandrotsurkava/ui-references-plugin`.
3. Find **ui-references** and choose **Add**.
4. Open the plugin's **Connectors** tab: add the **ui-references** connector, choose **Connect**,
   then **Allow** and **Authorize** on GitHub.
5. Start a new chat.

A plugin added here is saved to your Claude account, so Claude Code (signed in to the same
account) gets it too. On a Team or Enterprise plan, an Owner may need to allow the marketplace
or the connector first.

### Claude Code

```sh
curl -fsSL https://ui-mcp.purispuli.org/install.sh | sh
```

Or in a Claude Code session:

```text
/plugin marketplace add sandrotsurkava/ui-references-plugin
/plugin install ui-references@ui-references
```

Then `/mcp`, pick **ui-references**, choose **Authenticate**, and **Allow** + **Authorize** on
GitHub.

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

## Use it

- In a prompt: `use ui-references: pricing page with three tiers, web`
- In a project's `CLAUDE.md` or `AGENTS.md`: `For UI design or prototyping in this project, use ui-references for real-world references first.`
- By name: `/ui-references:ui-references` (Claude Code), or pick it from the `/` menu in the Claude app.

## Updates

- **Claude app:** updates arrive from this repo by themselves; **Check for updates** on the
  plugin pulls them now.
- **Claude Code:** `claude plugin marketplace update ui-references`, then
  `claude plugin update ui-references@ui-references`, or turn on auto-update for the marketplace
  in `/plugin` > Marketplaces.
- **Codex:** `codex plugin marketplace upgrade ui-references`.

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
