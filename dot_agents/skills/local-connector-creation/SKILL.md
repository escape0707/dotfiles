---
name: local-connector-creation
description: Design or extend reusable human-assisted local data-access tools when the user explicitly requests this skill.
---

# Local Connector Creation

Extend the agent's data-access capabilities through the user's devices, not by
replacing the agent's existing tools. The user supplies the execution and
delivery steps; the agent owns the investigation, command construction, and
analysis.

## 1. Establish the access gap

- Prefer native search, connectors, and other agent tools. Establish what data
  is missing and why those tools cannot retrieve it.
- Check the Local Tool Catalog and the current dotfiles implementation when
  designing or changing a tool. Reuse existing access, authentication, and
  transfer workflows.
- Identify the recurring use case, target environments, data volume, and
  desired result. Do not build a new tool merely because a single request
  needs local execution.

## 2. Choose the smallest useful abstraction

Optimize total human attention: reading and reviewing commands, copy-pasting,
waiting for execution, handling failures, and repeating the process. Also
consider maintenance and portability.

- Use a one-off command block for an isolated access gap.
- Put simple stable command conventions directly in user instructions when
  that is enough.
- Encapsulate stable behavior in a function or script when it saves repeated
  review, centralizes complex behavior, or provides a reusable interface.
  Prefer a fish function where appropriate; use another language only when it
  simplifies the implementation.
- Use fish abbreviations for commands the user actually types interactively.
  Do not rely on abbreviation expansion in agent-generated blocks.
- Keep changing values, such as a current browser User-Agent, out of fixed
  wrappers unless there is a sound update mechanism.

Explain the proposed interface and tradeoffs before making material design
decisions. The result can be a command convention rather than a new script.

## 3. Define the interface and delivery

Keep the call contract compact: canonical command, arguments, output, relevant
platform or authentication prerequisites, and important side effects. Make
failures actionable and avoid repeated manual input.

Use the existing delivery mechanisms:

- Text: display and copy the result (including relevant errors) using the
  appropriate platform clipboard. If an existing tool already copies its
  result, do not add another clipboard pipe.
- Files: use the existing `agent-send [--keep] <file>` workflow where
  configured. Use temporary files for disposable data; retain originals
  when needed. Do not introduce a new transfer mechanism without a concrete
  reason.

Keep output useful for the downstream task. Choose structured output or an
archive when that reduces human effort; let the receiving agent perform
inspection and extraction instead of requiring manual filtering or repasting.

## 4. Implement and validate

Follow the user's existing command-block and approval conventions. Minimize
new dependencies, keep writes scoped, and do not assume a shell, executable,
or authentication setup is available on every device.

Check syntax and exercise the interface with representative inputs and
failure cases. Verify delivery and cleanup behavior, and distinguish mocked
tests from actual platform or service tests. Report remaining verification
gaps without requiring the user to repeat checks already completed.

## 5. Make the capability discoverable

Manage reusable local tools through the existing chezmoi dotfiles repository.
In the same change, update `.chezmoitemplates/ai-local-tool-catalog.md` with a
short, accurate interface entry; change the shared user instructions instead
if only a command convention is needed. Do not catalog unrelated personal
shortcuts or expose internal implementation details in user instructions.

When working through a pull request, keep the implementation and its catalog
contract together and verify the generated user instructions. Leave approval,
merge, and deployment to the user's agreed workflow. Do not create redundant
handoff or tracking documents.
