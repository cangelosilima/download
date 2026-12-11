---
name: system-specialist-discovery
description: Resolve applicable system and product knowledge skills before engineering work.
---
# Resolution
Identify the target system using repository identity, remote, solution structure and explicit user scope. Inspect available skills named system-<id>-* and product-<id>-*. Read their applicability metadata and select only verified matches. Never infer a match from a similar name alone. For multiple systems, resolve each separately.
# Knowledge contract
Load matching system overview, architecture, integrations, data and invariants skills as applicable, plus product rules. Pass exact skill names and scope to every delegated specialist; each must load them independently. Combine team-wide engineering standards with system-specific constraints. Treat documented invariants as protected: if a change conflicts, stop the affected work and request explicit approval describing the impact. Do not silently override security or regulatory constraints.
# Evidence and freshness
Check provenance, last verification date and relevant source paths against current code. Revalidate stale or contradictory claims narrowly; do not repeat full discovery unnecessarily. If no specialist exists, report the gap and perform scoped discovery. Never invent system facts. Keep credentials, customer data and confidential details out of public distribution.
