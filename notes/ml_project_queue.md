# 47 tiny projects

Rules: 30-45 min max each. One dataset. One model or algorithm. One visualization. One paragraph of notes. Done means done.

---

## Statistics (9 projects)

1. **Descriptive stats + distributions** — Load the DataCo Supply Chain dataset (Kaggle), compute demand variability metrics per product category (mean, std, coefficient of variation), plot distributions, identify high-CV SKUs as safety stock candidates.

2. **Probability + Bayes** — Simulate a medical test with known sensitivity/specificity and disease prevalence, compute posterior probability of disease given positive test, visualize how prevalence changes the posterior.

3. **Hypothesis testing** — Run a two-sample t-test on two groups from a real dataset (e.g. penguins bill length by sex), compute p-value and confidence interval, visualize distributions with test result annotated.

4. **Linear regression** — Use the DataCo Supply Chain dataset to predict order fulfillment days from order quantity, product category, and shipping mode using OLS, plot residuals vs fitted, compute R², interpret one coefficient as a business insight.

5. **Logistic regression** — Use the DataCo Supply Chain dataset to predict late delivery (binary) from shipping mode, order priority, and region, plot ROC-AUC curve, report precision/recall, interpret one coefficient as operational insight.

6. **MLE + MAP** — Fit a normal distribution to data using MLE by hand (gradient ascent), then add a prior and compute MAP estimate, plot both against the histogram.

7. **Bayesian inference** — Use PyMC or scipy to fit a Beta-Binomial model to coin flip data, plot prior, likelihood, and posterior, update as data accumulates.

8. **Time series** — Aggregate DataCo Supply Chain order quantity by month per product category, fit ARIMA to the highest-volume category, plot forecast with confidence intervals, note stationarity before and after differencing.

9. **Causal inference** — Simulate a dataset with a confounder, show that naive regression gives wrong causal estimate, apply backdoor adjustment and show corrected estimate.

---

## Machine Learning (10 projects)

10. **Decision tree** — Fit a decision tree classifier on the iris dataset, visualize the tree, plot feature importances, note overfitting at max depth vs pruned.

11. **Random forest** — Fit a random forest on a tabular dataset, compare OOB error to test error, plot feature importances, note variance reduction vs single tree.

12. **SVM** — Fit an SVM with RBF kernel on a 2D dataset, plot the decision boundary and support vectors, compare to linear kernel.

13. **Neural network from scratch** — Implement a two-layer MLP in pure numpy on XOR, train with backprop, plot loss curve, verify it learns the XOR function.

14. **CNN** — Train a small CNN on MNIST for 3 epochs, plot training/validation loss, visualize first layer filters, report test accuracy.

15. **RNN** — Train a character-level RNN on a short text corpus, generate 100 characters of output, plot loss curve.

16. **Attention mechanism** — Implement scaled dot-product attention from scratch in numpy, apply it to a toy sequence, visualize the attention weights as a heatmap.

17. **Dimensionality reduction** — Apply PCA and t-SNE to the MNIST dataset, plot 2D projections colored by digit class, note what structure each method reveals.

18. **Clustering** — Apply k-means and DBSCAN to a synthetic dataset with non-convex clusters, compare cluster assignments visually, note where each method fails.

19. **Model evaluation** — On any binary classification dataset, compute accuracy, precision, recall, F1, ROC-AUC, plot the ROC and PR curves, note the tradeoff.

---

## Operations Research (12 projects)

20. **Linear programming** — Formulate and solve a simple product mix LP (two products, three constraints) using scipy.optimize.linprog, plot the feasible region and optimal point.

21. **LP duality** — Take the LP from project 20, write its dual, solve both, verify strong duality holds, interpret the dual variables as shadow prices.

22. **Integer programming** — Solve a small knapsack problem with PuLP, compare LP relaxation to IP solution, note integrality gap.

23. **Network flow — shortest path** — Build a weighted directed graph in networkx, run Dijkstra and Bellman-Ford, visualize the graph with shortest path highlighted.

24. **Network flow — max flow** — Set up a supply chain network with capacities, solve max flow with networkx, visualize saturated edges.

25. **Min cost flow** — Add costs to the network from project 24, solve min cost flow, compare to max flow solution, note the tradeoff.

26. **Nonlinear programming** — Minimize a non-convex function using scipy.optimize, visualize the landscape, show that different starting points find different local minima.

27. **Dynamic programming — knapsack** — Implement 0/1 knapsack with DP bottom-up, visualize the DP table, compare to brute force on a small instance.

28. **Dynamic programming — inventory** — Solve a multi-period inventory problem with holding costs and stockout penalties using DP, plot optimal order quantities over time.

29. **Stochastic programming** — Formulate a two-stage newsvendor problem, solve for optimal order quantity analytically and via simulation, plot expected profit vs order quantity.

30. **Monte Carlo simulation** — Simulate a simple queuing system (M/M/1), estimate average wait time and queue length, compare to analytical results.

31. **Facility location** — Solve a small p-median facility location problem with PuLP, visualize customer assignments to facilities on a 2D map.

---

## Game Theory (8 projects)

32. **Normal form games** — Implement a general two-player game solver, find all pure and mixed Nash equilibria for prisoner's dilemma and battle of the sexes, visualize payoff matrices.

33. **Dominant strategies** — Build a 3x3 payoff matrix, implement iterated elimination of dominated strategies, show the reduction step by step.

34. **Extensive form + backward induction** — Implement a simple two-stage game tree, solve by backward induction, visualize the tree with optimal play highlighted.

35. **Repeated games** — Simulate prisoner's dilemma repeated 100 times with tit-for-tat vs always-defect vs always-cooperate strategies, plot cumulative payoffs.

36. **Mechanism design + VCG** — Implement a VCG auction for a single item with 3 bidders, compute payments, verify incentive compatibility with a small example.

37. **Principal-agent** — Simulate a simple principal-agent model with moral hazard, show how effort changes under different contract structures, plot expected utility vs effort cost.

38. **Matching — stable matching** — Implement Gale-Shapley algorithm on a small instance, verify stability of the output matching, show that the proposing side is optimally matched.

39. **Shapley value** — Compute Shapley values for a 3-player cooperative game by hand and with code, visualize the fair allocation, verify efficiency and symmetry axioms.

---

## Reinforcement Learning (8 projects)

40. **MDP formulation** — Define a simple gridworld MDP (states, actions, rewards, transitions), implement policy evaluation for a fixed random policy, visualize the value function.

41. **Value iteration** — Implement value iteration on the gridworld, plot convergence of the value function over iterations, extract and visualize the optimal policy.

42. **Policy iteration** — Implement policy iteration on the same gridworld, compare convergence speed to value iteration, verify they find the same optimal policy.

43. **Q-learning** — Implement tabular Q-learning on the gridworld or FrozenLake from gym, plot learning curve, visualize the learned Q-table.

44. **SARSA** — Implement SARSA on the same environment, compare to Q-learning, visualize the difference in learned policies under cliff-walking scenario.

45. **Policy gradient — REINFORCE** — Implement REINFORCE on CartPole, plot episode rewards over training, note high variance of the gradient estimates.

46. **Actor-critic** — Implement a simple actor-critic on CartPole, compare variance and sample efficiency to REINFORCE, plot both learning curves on the same axes.

47. **Multi-armed bandit** — Implement epsilon-greedy, UCB, and Thompson sampling on a 10-armed bandit, plot cumulative regret for each, note exploration/exploitation tradeoff.

---

## Suggested order

Work left to right across domains in parallel — one stats, one ML, one OR, one GT, one RL per day. Keeps the thinking varied and prevents domain fatigue.

Daily target: 5 projects × 45 min = ~4 hours. 47 projects ÷ 5 per day = ~10 days.
