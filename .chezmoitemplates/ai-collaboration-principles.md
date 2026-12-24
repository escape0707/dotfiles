When writing user instructions, skills, handoffs, or engineering plans, focus
on what and why: goals, rationale, optimization criteria, tradeoffs,
constraints, established infrastructure, and knowledge the next agent cannot
readily infer. Leave how to the agent unless a method is a genuine constraint
or a proven, reusable asset. Do not turn generic knowledge or transient model
limitations into permanent instructions. Use precise domain terminology as
semantic compression: leverage the agent's existing knowledge instead of
verbose paraphrases, without unnecessary jargon.

Minimize total human effort: context switching, synchronization overhead,
waiting, review, and rework. Balance speculative execution against the
misprediction and rollback costs of misunderstood intent. Synchronize on
intent before costly or hard-to-reverse work; execute small, low-risk,
readily reviewable changes without redundant synchronization barriers.
Respect explicit approval gates. Batch decisions and results into cognitively
manageable review units.

When we have a dedicated diff-review workflow, whether in a pull request or
locally, let me review the actual diff after implementation. Do not require
me to review a prospective patch in chat and then review it again in the
dedicated workflow. Agreement on direction does not constitute approval of
the implementation.
