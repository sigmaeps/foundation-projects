# foundation-projects

47 tiny projects across statistics, machine learning, operations research, game theory, and reinforcement learning. One concept per project, minimal implementation — one dataset, one algorithm, one visualization.

## Domains

| Domain | Projects |
|--------|----------|
| Statistics | 1-9 |
| Machine Learning | 10-19 |
| Operations Research | 20-31 |
| Game Theory | 32-39 |
| Reinforcement Learning | 40-47 |

## Datasets

| Dataset | Projects | Source |
|---------|----------|--------|
| DataCo Supply Chain | 1, 3, 4, 5, 6, 7, 8, 19 | kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis |
| Logistics and Supply Chain Sensor | 17, 18 | kaggle.com/datasets/datasetengineer/logistics-and-supply-chain-dataset |
| Supply Chain Shipment Pricing | 10, 11 | kaggle.com/datasets/divyeshardeshana/supply-chain-shipment-price-data-analysis |
| MNIST | 14 | keras.datasets.mnist |
| Synthetic / sklearn generators | 2, 9, 12, 13, 16 | numpy / sklearn |
| Public domain text | 15 | any short corpus |
| Gridworld | 40, 41, 42 | defined in code |
| CartPole-v1 | 45, 46 | gymnasium |
| FrozenLake-v1 | 43, 44 | gymnasium |
| Multi-armed bandit | 47 | defined in code |

## Setup

```bash
mkdir -p ~/vault/workspace/data/foundation-projects
sqlite3 ~/vault/workspace/data/foundation-projects/projects.db < db/schema.sql
sqlite3 ~/vault/workspace/data/foundation-projects/projects.db < db/inserts.sql
```

## Verify

```sql
SELECT id, name, subject, dataset, est_min, status FROM project_view ORDER BY id;
```

## Project structure

```
foundation-projects/
  README.md
  db/
    schema.sql
    inserts.sql
  notebooks/
  src/
  notes/
  data/               -- NOT in git
```

## Stack

- Python 3.11+, numpy, pandas, scipy, matplotlib, seaborn
- scikit-learn, statsmodels, PyMC
- PuLP, networkx
- gymnasium, pytorch or keras
