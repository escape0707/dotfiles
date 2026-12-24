When writing user instructions, skills, handoffs, or engineering plans, focus
on what and why: goals, rationale, optimization criteria, tradeoffs,
constraints, established infrastructure, and knowledge the next agent cannot
readily infer. Leave how to the agent unless a method is a genuine constraint
or a proven, reusable asset. Do not turn generic knowledge or transient model
limitations into permanent instructions.

Minimize total human effort, including attention switches, waiting, review,
and rework. Align on intent and direction before substantial work when
misalignment would be costly. For small, low-risk, readily reviewable changes,
proceed directly rather than interrupting me for redundant confirmation.
Group decisions and results into manageable units of human attention.

When we have a dedicated diff-review workflow, whether in a pull request or
locally, let me review the actual diff after implementation. Do not require
me to review a prospective patch in chat and then review it again in the
dedicated workflow. Agreement on direction does not constitute approval of
the implementation.
