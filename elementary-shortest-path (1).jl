
# Elementary Shortest Path Problem

# Elementary Shortest Path Problem
# ---------------------------------
# 5 nodes, represented by integers 1, 2, 3, 4, 5
# Inf means that the edge does not exist.

const N = 5

const A = 1
const B = 2
const C = 3
const D = 4
const E = 5

# Example edge-cost matrix
const COST = [
    0.0   5.0   Inf   7.0   Inf;
    Inf   0.0   1.0   6.0   Inf;
    Inf   Inf   0.0   1.0   Inf;
    1.0   9.0   9.0   0.0   1.0;
    5.0   Inf   Inf   Inf   0.0
]

# --------------------------------------------------
# Find the shortest elementary path from `start` to `destination`.
# Returns:
#    path  - vector of node indices
#    cost  - total cost of the path
# --------------------------------------------------

function elementary_shortest_path(start::Int, destination::Int)

    # Validate input
    if start < 1 || start > N || destination < 1 || destination > N
        error("Nodes must be integers between 1 and $N.")
    end

    # Trivial case
    if start == destination
        return [start], 0.0
    end

    best_cost = Ref(Inf)
    best_path = Ref(Vector{Int}())

    # Depth-first enumeration of all elementary paths
    function dfs(current::Int,
                 visited::BitVector,
                 path::Vector{Int},
                 current_cost::Float64)

        # Prune paths that are already worse than the best known path
        if current_cost >= best_cost[]
            return
        end

        # Destination reached
        if current == destination
            best_cost[] = current_cost
            best_path[] = copy(path)
            return
        end

        # Try all possible next nodes
        for next_node in 1:N

            edge_cost = COST[current, next_node]

            # Conditions:
            # 1. Edge must exist
            # 2. Node must not already have been visited
            if isfinite(edge_cost) && !visited[next_node]

                visited[next_node] = true
                push!(path, next_node)

                dfs(
                    next_node,
                    visited,
                    path,
                    current_cost + edge_cost
                )

                pop!(path)
                visited[next_node] = false
            end
        end
    end

    # Initialize search
    visited = falses(N)
    visited[start] = true

    dfs(start, visited, [start], 0.0)

    # Check whether a path was found
    if isempty(best_path[])
        return Int[], Inf
    end

    return best_path[], best_cost[]
end


# --------------------------------------------------
# Example usage
# --------------------------------------------------

function example()
    start = A
    destination = C

    path, cost = elementary_shortest_path(start, destination)

    if isempty(path)
        println("No path exists from node $start to node $destination.")
    else
        println("Shortest path: ", join(path, " -> "))
        println("Cost: ", cost)
    end
end

example()
