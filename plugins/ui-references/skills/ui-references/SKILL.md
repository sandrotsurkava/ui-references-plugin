---
name: ui-references
description: Real-world UI references from the team's private ui-references library (66k screens from real web and mobile apps, 5.6k curated designs), turned into a Pattern brief before building. Use when the user asks for UI references, or asks to design, prototype or build a UI screen, page, flow or component, including terse requests such as "pricing page with three tiers, web" or "settings screen iOS"; and whenever the user or the project's CLAUDE.md or AGENTS.md says to use ui-references. Other skills may build from the brief. Not for bug fixes, refactors, tests, backend or other non-UI work.
---

<!-- ui-references 0.8.0 (ui-references; https://ui-mcp.purispuli.org/install) -->

# ui-references

Ground UI work in real products. Search the team's library of real screens and curated designs,
write the strongest patterns down as a **Pattern brief**, then build from it in whatever medium
fits. This skill supplies references and the brief; it doesn't decide how or with what the UI
is built, so another skill or method may do the building from the brief.

The library is the ui-references MCP server, with the tools `search_screens`, `search_flows`,
`search_designs` and `get_reference`. Use them under whatever name your client gives them, for
example `mcp__plugin_ui-references_ui-references__search_screens` (Claude Code plugin),
`mcp__ui-references__search_screens` or `mcp__ui_references__search_screens`.

If none is connected, don't present references from memory. Say so, give the fix for where you
are running, and offer to go on without references if the user prefers:

- **Claude app** (chats, projects and Cowork on claude.ai, desktop or mobile): on the Plugins
  page, the user adds the marketplace `sandrotsurkava/ui-references-plugin`, adds the
  **ui-references** plugin, then on its **Connectors** tab adds and connects the server and signs
  in with GitHub, and opens a new chat. A plugin added there also reaches Claude Code on the same
  account.
- **Claude Code or Codex**: `curl -fsSL https://ui-mcp.purispuli.org/install.sh | sh` installs the
  plugin and starts the sign-in; then a new session. Installed but not signed in: `/mcp`, pick
  ui-references, **Authenticate** (Claude Code), or `codex mcp login ui-references` (Codex).

Full steps: https://ui-mcp.purispuli.org/install

## 1. Assume, don't interrogate

Ask only if the **platform** (web or mobile) or the **scope** (one screen or a multi-step flow)
is truly unclear and would change the search. Otherwise state a short **Assumptions** list
(platform, scope, number of screens, mood, light or dark) and go on. In a React Native repo
"onboarding" means mobile; in a Next.js repo, web.

## 2. Search the library

Search as much as is useful (no call limit), mixing tools:

- `search_flows`: multi-step journeys (onboarding, signup, checkout, booking). Returns ordered,
  consecutive screens from one app. Pass `platform`; `topic` (e.g. "checkout") narrows to apps
  that have that flow.
- `search_screens`: a single screen or state (settings, empty state, paywall, login). At most 2
  screens per app, so you see several products' takes.
- `search_designs`: visual direction (mood, colour, type, polish). Tags are exact and
  case-sensitive, e.g. `tags=["Calm"]`.
- Filters on what the image shows, for `search_screens` and `search_designs` (exact values):
  `screen_type` (e.g. "settings", "onboarding", "empty_state", "paywall", "bottom_sheet",
  "dashboard", "landing_page"; a wrong value returns the full list), `color_mode` ("light",
  "dark", "mixed"), `density` ("airy", "balanced", "dense"). Use them when the brief fixes the
  look, e.g. `search_screens("settings with toggles", color_mode="dark")`. Each result line
  already shows its screen type, colour mode and density.
- `get_reference(id)`: a larger image and metadata; for screens, `prev_id` / `next_id`.

Query like a designer: what is on the screen, its state, a mood word ("calm", "dense"). Try
different angles (each step, the key component, the mood) instead of rewording one query. Stop
when you can back every part of the brief, or new searches keep returning the same apps.

## 3. Pattern brief, before building

### Find the design system first

The references shape the structure; the project's own design system, if it has one, shapes the
look. Before you write the brief, settle which design system applies:

1. **The user's prompt wins.** "Ignore our design system", "fresh look" or a named style
   overrides everything below.
2. **Look for one actively**, don't wait to be told:
   - a design system named in the project's CLAUDE.md or AGENTS.md;
   - tokens in the repo: a Tailwind config (`tailwind.config.*`, or `@theme` in the CSS), CSS
     custom properties (`:root { --color-…; --font-… }`), theme files (a `theme.ts`, a component
     library's theme, iOS or Android colour and type definitions), design-token JSON;
   - a design system made in a design tool (Claude Design, OpenDesign or similar) that is
     attached to the project or available through your tools.
3. **Found one:** it controls colour, type, spacing, radii and component styling; use its token
   names and values. The references inform layout, hierarchy, flow steps, component choice and
   copy tone.
4. **Account-level design systems** (available to you, not tied to this project): use one only
   if it plausibly fits the product. If that's unclear, use it and say so in the brief ("say if
   you want a fresh look"), or ask one short question. Never silently apply an unrelated brand.
5. **None found:** say so; the values come from the references.

### Write the brief

Pick the strongest 3-6 references, from more than one app. Before you create or change any UI
file, artifact, canvas or design, show the brief in your reply: a section headed
`## Pattern brief`. Its first line is `Design system: <name and where found | none found>`
(e.g. `Design system: Acme tokens, tailwind.config.ts + src/styles/tokens.css`, or
`Design system: Acme tokens, ignored on request`). Then these seven bold labels, each with
concrete values (px, hex or token names, step names) and its source: `(DS)` or the reference
behind it:

- **Layout grid**: columns, max width, margins, alignment, where the primary action sits.
- **Spacing**: base unit and rhythm (e.g. 8 px base; 24 / 32 / 48 section gaps).
- **Type scale**: sizes in px, weights, line length.
- **Color**: background, surface, text, one accent and how much of it; light or dark.
- **Components**: buttons, inputs, cards, progress, navigation, illustration or not.
- **Flow steps**: the ordered steps and what each asks of the user (one screen: its states).
- **Copy tone**: voice and length (e.g. "short, second person, one idea per screen").

A one-line summary doesn't count; print the brief even when asked to keep narration short.

## 4. Build from the brief, in any medium

Build the way the user asked or the project works: its code and components, an HTML file, an
artifact, a design canvas, Figma, or another installed skill, which can take the brief as its
design direction. With a design system, use its tokens and components rather than new values. Make the brief visible in the result, write your own copy in its tone, and
say where you deviate. For a flow, make the steps navigable in order where the medium allows.

## 5. End with References

End the reply with **References**: one line per reference used,
`App or creator: what you took, source_url (id)`.

## Guardrails

- Borrow patterns only (layout, spacing, hierarchy, components, flow order, tone). Never copy
  logos, brand names, brand colours, illustrations, photos, icons or exact copy.
- Combine references; never clone one app.
- Thumbnails are for study: never embed, download or trace them.
- Keep results private; credit by source_url. Every reference in the brief is in References.
