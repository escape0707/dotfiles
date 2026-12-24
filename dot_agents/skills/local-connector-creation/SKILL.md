---
name: local-connector-creation
description: Design or revise reusable human-assisted local data-access capabilities. Activate automatically when the task requires designing or revising such a capability, or when explicitly invoked. Do not activate merely to use existing local tools or generate one-off commands.
---

# Local Connector Creation

## Purpose

Extend the agent's data access when its native tools lack access or are
inefficient for the task. The user is the execution and delivery bridge, not
the investigator. The agent owns data retrieval design and analysis.

## Optimization Goals

- Minimize total human attention: command review, input, copy-pasting,
  execution time, error recovery, and repeated work.
- Optimize the entire task, not an individual tool call. A one-time transfer
  of a repository bundle or other dataset can save repeated remote queries.
- Minimize implementation and maintenance complexity. Encapsulation is valuable
  when stable behavior can be reviewed once and trusted thereafter, not merely
  because a command recurs. Simple conventions need not become tools;
  abbreviations serve actual interactive typing needs. Avoid fixed wrappers
  for values that need to stay current.
- Make the agent's data access effective without requiring the user to
  manually investigate, filter, or reformat the result.

## Existing Architecture and Constraints

- Native agent tools remain the default for straightforward retrieval. Local
  connectors complement them rather than compete with them.
- Reuse the established clipboard delivery for text and `agent-send` for
  files. A new connector need not implement its own transfer mechanism.
- Reusable tools are maintained and distributed through the user's chezmoi
  dotfiles. Keep their agent-facing interface discoverable in
  `.chezmoitemplates/ai-on-demand-instructions.md`: invocation, purpose, output,
  prerequisites, and significant side effects.
- The result must be a reliable, reviewable interface with understood side
  effects and clear validation limits.

Maximum automation, more scripts, and eliminating all human participation
are not goals. Choose the design and implementation method that best serves
the actual access need and these optimization goals.
