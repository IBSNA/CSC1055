-- Assignment 2: Graph Representation and Operations in Haskell
-- Author: Ishrat Allybuxsh & Huzaifa Ali
-- Description: This program implements a directed weighted graph and performs various operations 
-- like adding/deleting edges, finding weights of edges, detecting negative cycles, 
-- and listing all edges in the graph.

-- Representing a Graph
-- A Vertex is a string representing a node in the graph.
type Vertex = String

-- A Weight is an integer representing the weight of an edge.
type Weight = Int

-- An Edge is a tuple of two vertices and the weight between them.
type Edge = (Vertex, Vertex, Weight)

-- A Graph is a list of edges.
type Graph = [Edge]

-- Sample Graph: We start with a simple predefined graph.
graph :: Graph
graph = [("a", "b", 3), ("a", "c", 1), ("b", "c", 7), ("c", "d", 2)]

-- Function to Add an Edge
-- This function takes a graph and a new edge and returns a new graph with the edge added.
addEdge :: Graph -> Edge -> Graph
addEdge g e = e : g  -- Simply add the new edge to the start of the graph list.

-- Function to Delete an Edge
-- Deletes an edge between two specified vertices by filtering it out from the graph.
deleteEdge :: Graph -> Vertex -> Vertex -> Graph
deleteEdge g source dest = filter (\(s, d, _) -> s /= source || d /= dest) g
-- Explanation: Keep only the edges that do not match the source and destination provided.

-- Function to Find an Edge
-- Finds the weight of an edge between two given vertices, if it exists.
findEdge :: Graph -> Vertex -> Vertex -> Maybe Weight
findEdge g source dest = case filter (\(s, d, _) -> s == source && d == dest) g of
    [] -> Nothing                      -- If no such edge exists, return Nothing.
    ((_, _, w):_) -> Just w            -- Otherwise, return the weight of the edge.

-- Function to Check for Negative Cycles
-- Detects if the graph contains any edge with a negative weight.
hasNegativeCycle :: Graph -> Bool
hasNegativeCycle g = any (\(_, _, w) -> w < 0) g
-- Explanation: If any edge has a weight less than zero, return True.

-- Function to List All Edges
-- Converts the graph's edges into a readable string format for display.
listEdges :: Graph -> String
listEdges g = unlines [source ++ " -> " ++ dest ++ " (Weight: " ++ show weight ++ ")" | (source, dest, weight) <- g]
-- Explanation: Use list comprehension to create strings for each edge, then join them with newlines.

-- Main Function
-- Demonstrates usage of the above functions with example operations on the graph.
main :: IO ()
main = do
    -- Display the original graph.
    let g = graph
    putStrLn "Original Graph:"
    putStrLn $ listEdges g

    -- Add a new edge and display the updated graph.
    let g1 = addEdge g ("d", "a", -5)
    putStrLn "\nGraph after adding edge (d -> a, -5):"
    putStrLn $ listEdges g1

    -- Delete an edge and display the updated graph.
    let g2 = deleteEdge g1 "a" "b"
    putStrLn "\nGraph after deleting edge (a -> b):"
    putStrLn $ listEdges g2

    -- Check for negative cycles in the graph.
    putStrLn "\nChecking for negative cycles:"
    putStrLn $ if hasNegativeCycle g2 
        then "Negative cycle detected!" 
        else "No negative cycle detected."

    -- Find the weight of an edge and display the result.
    putStrLn "\nFinding edge from a to c:"
    case findEdge g2 "a" "c" of
        Just weight -> putStrLn $ "Weight: " ++ show weight
        Nothing -> putStrLn "No edge found."
