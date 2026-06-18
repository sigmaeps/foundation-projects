# process notes

## purpose

Establish breadth and reps across OR-adjacent domains before depth. Each project demonstrates the core mechanic of a topic via a minimal implementation. Goal is understanding the algorithm by implementing it, not building something impressive. Deliberate practice layer before portfolio project work.

## rules

- 30-45 minutes maximum per project
- One dataset, one algorithm, one visualization, one paragraph of notes
- Done means done — no going back to polish
- Claude Code writes the scaffold, you read and understand it, move on

## suggested order

Work one project per domain per day — one stats, one ML, one OR, one game theory, one RL. Prevents domain fatigue, cross-pollination between domains aids understanding.

## time estimates

| Domain | Per project | Total |
|--------|-------------|-------|
| Statistics | 45 min | ~7 hrs |
| Machine Learning | 45 min | ~7.5 hrs |
| Operations Research | 25 min | ~5 hrs |
| Game Theory | 20 min | ~2.5 hrs |
| Reinforcement Learning | 30 min | ~4 hrs |
| **Total** | | **~26 hrs** |

OR and game theory are faster — no data loading or EDA, straight to algorithm formulation.

Daily target: 5 projects × ~35 min avg = ~3 hours. 47 projects ÷ 5 per day = ~10 days.

## query examples

```sql
-- all OR projects
SELECT id, name, est_min, status FROM project_view WHERE subject = 'operations_research';

-- remaining by domain
SELECT subject, COUNT(*) AS remaining
FROM project_view
WHERE status != 'done'
GROUP BY subject;

-- mark done
UPDATE projects SET status = 'done' WHERE id = 1;
```
