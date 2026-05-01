# Church technology hub — plan

**Repository:** [github.com/jbctechsolutions/church-tech](https://github.com/jbctechsolutions/church-tech)

Working plan for JBC Tech Solutions’ church / missions technology vertical (paid consultancy + tools). Last updated: 2026-05-01.

## Goals

- Present **fractional CTO/CISO**, AVL, custom platforms, M365 / Planning Center Online, and nonprofit security/compliance work aimed at **churches and missions organizations**.
- Combine **paid services** with **tools** (free, freemium, and consulting-backed) in one coherent story.
- Give footer attributions on shipped platforms a **stable, credible destination**.
- Keep tone **professional and understated** on faith alignment (active church member / missionary — not preachy, minimal jargon).

## Domains & canonical URLs

| Role | Canonical |
|------|-----------|
| **Hub site (actual deployment)** | `https://churchtech.jbc.dev` |
| **Short path on apex** | `https://jbc.dev/churchtech` → **301/308 redirect** to `churchtech.jbc.dev` |
| **Practitioner-facing product brand** | **serveministry** (individuals, hands-on roles) |
| **Organization-facing product brand** | **ministryhub** (teams, leadership, procurement-style messaging) |
| **Personal ministry site** | `ministry.jbc.dev` — keep distinct; link out where useful |

SEO / sharing: set canonical metadata and links to **`churchtech.jbc.dev`**.

## Site content architecture (single narrative)

1. **Hero / intro** — Who it’s for; one line on JBC; primary CTA = **discovery call** (exact URL TBD).
2. **Organizations** — Ministry Hub framing; outbound CTAs to **ministryhub** when live.
3. **Practitioners** — Serve Ministry framing; outbound CTAs to **serveministry** when live.
4. **Paid consultancy** — Fractional CTO/CISO, AVL consulting & design, custom platforms (link hubs, portals, donor/CRM-adjacent workflows, sermon/transcription pipelines), M365 + PCO integration, SOC 2 / security for nonprofits, technology strategy.
5. **Tools & tiers** — Data-driven cards: name, audience (practitioner vs org), status (live / beta / coming), **pricing line** (free / OSS / freemium / paid add-ons / consulting). Avoid mixing paid consulting rows with tool cards without clear labels.

Optional: short band on **`jbc.dev`** pointing to **`churchtech.jbc.dev`** for discoverability (implementation later).

## Technical direction

- **Stack:** Align with existing JBC sites (e.g. Vite + React + Tailwind on `jbc.dev`) unless this repo introduces a deliberate split.
- **Accessibility / resilience:** Prefer HTML-first content; note SPA limits on deep routes — consider prerender or static fallbacks for critical pages when implementing.
- **Redirects:** Configure **`jbc.dev/churchtech`** (and `/*` if needed) on the **apex** Vercel project toward **`churchtech.jbc.dev`**.

## DNS & Vercel (checklist)

1. DNS: **`churchtech.jbc.dev`** → Vercel (`CNAME` to `cname.vercel-dns.com` or value Vercel provides).
2. Vercel: add **`churchtech.jbc.dev`** to the **church-tech** production project; verify HTTPS.
3. Apex project (`jbc.dev`): redirect **`/churchtech`** → `https://churchtech.jbc.dev/`.
4. Update any backends (auth redirects, CORS, webhooks, forms) to allow **`https://churchtech.jbc.dev`**.

## Cursor / Compound Engineering (developer workflow)

- **Global default:** Compound Engineering skills live under **`~/.cursor/skills/`**, installed via **`~/.cursor/scripts/vendor-compound-engineering-global.sh`** (pinned tag e.g. `compound-engineering-v3.3.2`).
- **Shell:** `ce-skills-update` in `~/.zshrc` refreshes those skills.
- **Optional:** Cursor `/add-plugin compound-engineering` in addition to global skills.
- This repo’s **`scripts/vendor-compound-engineering.sh`** delegates to the global installer (no duplicate vendored skills in-repo).

## Open decisions (need your input before copy freeze)

- **Client names** permitted on the public site (and logo use).
- **Case study / example URLs**; which require written permission before linking.
- **Discovery CTA URL** (shared Notion calendar vs church-specific booking).
- **Tool list** — what is live vs coming; freemium boundaries per product.

## Implementation phases (high level)

1. Approve **plan.md** + positioning above; finalize **copy** and **decisions**.
2. Scaffold app for **`churchtech.jbc.dev`** (or wire existing monorepo), shared content module for tools + services.
3. Vercel project + DNS + apex redirects.
4. Wire **serveministry** / **ministryhub** landing CTAs when those sites are ready.
5. Optional: **`jbc.dev`** teaser section + footer link to **`churchtech.jbc.dev`**.

## Related repositories / paths (local context)

- Consultancy marketing: `jbc.dev` repo.
- Personal ministry: `ministry` repo (`ministry.jbc.dev`).
- Business ops / proposals: `proposal-management` (private; do not surface client details without approval).
