import time
from up_enhsp.enhsp_planner import ENHSPEngine
from unified_planning.io import PDDLReader

# Start timing
start = time.time()

# Load PDDL problem
reader = PDDLReader()
# For 3 different problem file dungeon-problem-<X>.pddl choose X=[1, 2, 3]
problem = reader.parse_problem("dungeon-escape.pddl", "dungeon-problem-3.pddl")

# Instantiate the ENHSP engine
planner = ENHSPEngine()

# ========================================================================================================
# CONFIGURATION SELECTOR: uncoment planner.params select which one choose for search Engine Configaration
# "-s astar -h hmur" or "-s gbfs -h rb" or "-s astar -h lp" one at a time to run on different Configaration
# 
# =========================================================================================================

# Option A: Interval-Based Relaxation (hmur)
planner.params = "-s astar -h hmur"

# Option B: Red-Black Numeric Relaxation (rb)
# planner.params = "-s gbfs -h rb"

# Option C: Linear Programming Relaxations (lp)
# planner.params = "-s astar -h lp"


# Extract option names for clean terminal logging
param_parts = planner.params.split()
search_algo = param_parts[param_parts.index("-s") + 1] if "-s" in param_parts else "default"
heuristic_used = param_parts[param_parts.index("-h") + 1] if "-h" in param_parts else "default"

print("=" * 50)
print(f"Running ENHSP Engine Configuration:")
print(f" -> Search Algorithm: {search_algo.upper()}")
print(f" -> Heuristic Option: {heuristic_used.upper()}")
print("=" * 50)

# Solve the problem
result = planner.solve(problem)

# End timing
end = time.time()

# Output plan and step count metrics
if result.plan:
    actions_list = list(result.plan.actions)
    step_count = len(actions_list)
    
    print("\nPlan found:")
    for action in actions_list:
        print(action)
        
    print("-" * 40)
    print(f"Total steps taken for the solution: {step_count}")
else:
    print("\nNo plan found.")

print(f"Planning time: {end - start:.4f} seconds")
print("=" * 50)