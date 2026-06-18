-- inserts.sql — ml projects
-- run after schema.sql

-- subjects
INSERT INTO subjects (id, name) VALUES
(1, 'statistics'),
(2, 'machine_learning'),
(3, 'operations_research'),
(4, 'game_theory'),
(5, 'reinforcement_learning');

-- datasets
INSERT INTO datasets (id, name, source, url) VALUES
(1,  'DataCo Supply Chain',              'kaggle',    'https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis'),
(2,  'Logistics and Supply Chain Sensor','kaggle',    'https://www.kaggle.com/datasets/datasetengineer/logistics-and-supply-chain-dataset'),
(3,  'Supply Chain Shipment Pricing',    'kaggle',    'https://www.kaggle.com/datasets/divyeshardeshana/supply-chain-shipment-price-data-analysis'),
(4,  'MNIST',                            'builtin',   'keras.datasets.mnist'),
(5,  'Synthetic',                        'synthetic', NULL),
(6,  'sklearn generators',               'sklearn',   NULL),
(7,  'Public domain text corpus',        'builtin',   NULL),
(8,  'Gridworld',                        'synthetic', NULL),
(9,  'CartPole-v1',                      'gym',       'gymnasium.make("CartPole-v1")'),
(10, 'FrozenLake-v1',                    'gym',       'gymnasium.make("FrozenLake-v1")'),
(11, 'Multi-armed bandit',               'synthetic', NULL);

-- projects
INSERT INTO projects (id, name, subject_id, description, dataset_id, est_min) VALUES

-- statistics (1-9)
(1,  'Descriptive stats and distributions',
     1, 'Load DataCo, compute demand variability metrics per product category (mean, std, CV), plot distributions, identify high-CV SKUs as safety stock candidates.',
     1, 45),

(2,  'Probability and Bayes',
     1, 'Simulate a medical test with known sensitivity, specificity, and disease prevalence, compute posterior probability of disease given positive test, visualize how prevalence changes the posterior.',
     5, 45),

(3,  'Hypothesis testing',
     1, 'Run a two-sample t-test comparing fulfillment days between two shipping modes in DataCo, compute p-value and confidence interval, visualize distributions with test result annotated.',
     1, 45),

(4,  'Linear regression',
     1, 'Use DataCo to predict order fulfillment days from order quantity, product category, and shipping mode using OLS, plot residuals vs fitted, compute R-squared, interpret one coefficient as a business insight.',
     1, 45),

(5,  'Logistic regression',
     1, 'Use DataCo to predict late delivery (binary) from shipping mode, order priority, and region, plot ROC-AUC curve, report precision and recall, interpret one coefficient as operational insight.',
     1, 45),

(6,  'MLE and MAP estimation',
     1, 'Fit a normal distribution to DataCo order quantities using MLE by hand via gradient ascent, then add a prior and compute MAP estimate, plot both against the histogram.',
     1, 45),

(7,  'Bayesian inference',
     1, 'Use PyMC or scipy to fit a Beta-Binomial model to on-time delivery counts from DataCo, plot prior, likelihood, and posterior, update as data accumulates.',
     1, 45),

(8,  'Time series',
     1, 'Aggregate DataCo order quantity by month per product category, fit ARIMA to the highest-volume category, plot forecast with confidence intervals, note stationarity before and after differencing.',
     1, 45),

(9,  'Causal inference',
     1, 'Simulate a dataset with a confounder (e.g. region affects both shipping mode choice and delivery time), show naive regression gives wrong causal estimate, apply backdoor adjustment and show corrected estimate.',
     5, 45),

-- machine learning (10-19)
(10, 'Decision tree',
     2, 'Use Supply Chain Shipment Pricing dataset to classify shipment mode from cost, weight, and origin features, visualize the tree, plot feature importances, note overfitting at max depth vs pruned.',
     3, 45),

(11, 'Random forest',
     2, 'Same shipment dataset, compare random forest to decision tree on test accuracy and feature importances, plot OOB error curve, note variance reduction.',
     3, 45),

(12, 'SVM',
     2, 'Fit SVM with RBF kernel on a 2D synthetic supply chain classification dataset, plot decision boundary and support vectors, compare to linear kernel.',
     6, 45),

(13, 'Neural network from scratch',
     2, 'Implement a two-layer MLP in pure numpy on XOR, train with backprop, plot loss curve, verify it learns the XOR function.',
     5, 45),

(14, 'CNN',
     2, 'Train a small CNN on MNIST for 3 epochs, plot training and validation loss, visualize first layer filters, report test accuracy.',
     4, 45),

(15, 'RNN',
     2, 'Train a character-level RNN on a short public domain text corpus, generate 100 characters of output, plot loss curve.',
     7, 45),

(16, 'Attention mechanism',
     2, 'Implement scaled dot-product attention from scratch in numpy, apply to a toy sequence, visualize the attention weights as a heatmap.',
     5, 45),

(17, 'Dimensionality reduction',
     2, 'Load logistics sensor dataset, apply PCA and t-SNE, plot 2D projections colored by traffic congestion level, note what operational clusters emerge.',
     2, 45),

(18, 'Clustering',
     2, 'Apply k-means and DBSCAN to logistics sensor dataset using delivery delay and inventory level features, compare cluster assignments visually, interpret clusters as operational regimes.',
     2, 45),

(19, 'Model evaluation',
     2, 'On DataCo late delivery prediction, compute accuracy, precision, recall, F1, ROC-AUC, plot the ROC and PR curves, note the tradeoff.',
     1, 45),

-- operations research (20-31)
(20, 'Linear programming',
     3, 'Formulate and solve a product mix LP with two products and three constraints using scipy.optimize.linprog, plot the feasible region and optimal point.',
     5, 25),

(21, 'LP duality',
     3, 'Take the LP from project 20, write its dual, solve both, verify strong duality holds, interpret dual variables as shadow prices.',
     5, 25),

(22, 'Integer programming',
     3, 'Solve a small knapsack problem with PuLP, compare LP relaxation to IP solution, note integrality gap.',
     5, 25),

(23, 'Network flow shortest path',
     3, 'Build a weighted directed supply chain network in networkx, run Dijkstra and Bellman-Ford, visualize the graph with shortest path highlighted.',
     5, 25),

(24, 'Network flow max flow',
     3, 'Set up a supply chain network with capacities, solve max flow with networkx, visualize saturated edges.',
     5, 25),

(25, 'Min cost flow',
     3, 'Add costs to the network from project 24, solve min cost flow, compare to max flow solution, note the tradeoff.',
     5, 25),

(26, 'Nonlinear programming',
     3, 'Minimize a non-convex cost function using scipy.optimize, visualize the landscape, show that different starting points find different local minima.',
     5, 25),

(27, 'Dynamic programming knapsack',
     3, 'Implement 0/1 knapsack with DP bottom-up, visualize the DP table, compare to brute force on a small instance.',
     5, 25),

(28, 'Dynamic programming inventory',
     3, 'Solve a multi-period inventory problem with holding costs and stockout penalties using DP, plot optimal order quantities over time.',
     5, 25),

(29, 'Stochastic programming',
     3, 'Formulate a two-stage newsvendor problem, solve for optimal order quantity analytically and via simulation, plot expected profit vs order quantity.',
     5, 25),

(30, 'Monte Carlo simulation',
     3, 'Simulate a simple M/M/1 queuing system, estimate average wait time and queue length, compare to analytical results.',
     5, 25),

(31, 'Facility location',
     3, 'Solve a small p-median facility location problem with PuLP, visualize customer assignments to facilities on a 2D map.',
     5, 25),

-- game theory (32-39)
(32, 'Normal form games',
     4, 'Implement a two-player game solver, find pure and mixed Nash equilibria for prisoner''s dilemma and battle of the sexes, visualize payoff matrices.',
     5, 20),

(33, 'Dominant strategies',
     4, 'Build a 3x3 payoff matrix, implement iterated elimination of dominated strategies, show the reduction step by step.',
     5, 20),

(34, 'Extensive form and backward induction',
     4, 'Implement a simple two-stage game tree, solve by backward induction, visualize the tree with optimal play highlighted.',
     5, 20),

(35, 'Repeated games',
     4, 'Simulate prisoner''s dilemma repeated 100 times with tit-for-tat vs always-defect vs always-cooperate, plot cumulative payoffs.',
     5, 20),

(36, 'Mechanism design and VCG',
     4, 'Implement a VCG auction for a single item with 3 bidders, compute payments, verify incentive compatibility with a small example.',
     5, 20),

(37, 'Principal agent',
     4, 'Simulate a simple principal-agent model with moral hazard, show how effort changes under different contract structures, plot expected utility vs effort cost.',
     5, 20),

(38, 'Stable matching',
     4, 'Implement Gale-Shapley algorithm on a small instance, verify stability of the output matching, show that the proposing side is optimally matched.',
     5, 20),

(39, 'Shapley value',
     4, 'Compute Shapley values for a 3-player cooperative game by hand and with code, visualize the fair allocation, verify efficiency and symmetry axioms.',
     5, 20),

-- reinforcement learning (40-47)
(40, 'MDP formulation',
     5, 'Define a supply chain gridworld MDP with states as inventory levels and locations, implement policy evaluation for a fixed random policy, visualize the value function.',
     8, 30),

(41, 'Value iteration',
     5, 'Implement value iteration on the supply chain gridworld, plot convergence of the value function over iterations, extract and visualize the optimal policy.',
     8, 30),

(42, 'Policy iteration',
     5, 'Implement policy iteration on the same gridworld, compare convergence speed to value iteration, verify they find the same optimal policy.',
     8, 30),

(43, 'Q-learning',
     5, 'Implement tabular Q-learning on FrozenLake, plot learning curve, visualize the learned Q-table.',
     10, 30),

(44, 'SARSA',
     5, 'Implement SARSA on FrozenLake, compare to Q-learning, visualize the difference in learned policies.',
     10, 30),

(45, 'Policy gradient REINFORCE',
     5, 'Implement REINFORCE on CartPole, plot episode rewards over training, note high variance of the gradient estimates.',
     9, 30),

(46, 'Actor-critic',
     5, 'Implement a simple actor-critic on CartPole, compare variance and sample efficiency to REINFORCE, plot both learning curves on the same axes.',
     9, 30),

(47, 'Multi-armed bandit',
     5, 'Implement epsilon-greedy, UCB, and Thompson sampling on a 10-armed bandit, plot cumulative regret for each, note exploration vs exploitation tradeoff.',
     11, 30);
