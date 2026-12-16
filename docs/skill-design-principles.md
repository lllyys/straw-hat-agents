# Skill Design Principles

First-principles criteria for authoring, reviewing, and pruning skills.

## Core Definition

A dimension is essential when ignoring it can still cause a material failure even if the model becomes exceptionally capable.

## Three Inclusion Tests

Include a dimension or requirement only if it passes all three tests:

1. **Persistence** — Would the problem survive a near-perfect model?
2. **Independence** — Can this dimension fail while every other dimension succeeds?
3. **Consequence** — Would that failure change a decision or produce meaningful harm?

## Six Fundamental Dimensions

| # | Dimension | Enduring Question |
| :--- | :--- | :--- |
| 1 | **Intent and information** | Are we solving the right problem with sufficient context? |
| 2 | **Truth and verification** | What observable evidence could prove us wrong? |
| 3 | **Risk and reversibility** | What happens if we are wrong, and can we recover? |
| 4 | **Authority and accountability** | Who may decide, authorize, override, and accept consequences? |
| 5 | **Efficiency and coordination** | What time, resources, and human attention does delivery consume? |
| 6 | **Maintainability and evolution** | What future obligations, complexity, and constraints do we create? |

**Boundary notes:**
- **Collaboration cost** belongs under *Efficiency and coordination* unless distributed information or split authority introduces an independent failure mode (in which case it is already covered by *Intent and information* or *Authority and accountability*).
- **Maintainability and evolution** stands as its own dimension because a solution can be right, verified, safe, authorized, and fast to ship today while still creating lasting debt, brittle coupling, or operational burden tomorrow.

## Occam's Razor Rule for Mandatory Clauses

Every mandatory rule in a skill must answer one question:

> *What concrete failure would become possible if we deleted it?*

If there is no convincing answer, delete it.

## Guiding Maxim

> **Keep the principles stable. Make the mechanisms replaceable.**

Stronger models change the *cost* of satisfying these requirements, not the underlying reality of conflicting interests, missing information, external reality, irreversible consequences, or human ownership.
