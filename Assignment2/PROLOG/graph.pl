% Representation of a directed weighted graph using edges
% Each edge is represented as edge(Source, Destination, Weight).

:- dynamic edge/3.

% Sample edges: This is the initial graph with a few edges defined.
edge(a, b, 3).
edge(a, c, 1).
edge(b, c, 7).
edge(c, d, 2).

% Add an edge to the graph
% This predicate adds a new edge to the graph by asserting it into the database.
add_edge(Source, Destination, Weight) :-
    assertz(edge(Source, Destination, Weight)). % assertz adds the fact at the end of the database

% Delet an edge from the graph
% This removes an edge by retracting it from the database.
delete_edge(Source, Destination) :-
    retract(edge(Source, Destination, _)). % Retract removes the first matching fact

% Check if a path exists between two vertices and find its weight
% Base case: Direct edge between Source and Destination
path(Source, Destination, [Source, Destination], Weight) :-
    edge(Source, Destination, Weight).

% Recursive case: Find an intermediate path and calculate the total weight
path(Source, Destination, [Source | Rest], TotalWeight) :-
    edge(Source, Intermediate, W1), % Find an edge from Source to an Intermediate node
    path(Intermediate, Destination, Rest, W2), % Recursively find a path from Intermediate to Destination
    TotalWeight is W1 + W2. % Sum the weights of the edges

% Detect negative cycles in the graph (basic implementation)
% This checks if there is any edge with a negative weight that forms a cycle.
negative_cycle_exists :-
    edge(Source, Destination, Weight), % Find an edge with a negative weight
    Weight < 0, % Ensure the weight is negative
    path(Destination, Source, _, _). % Check if there is a path back to the source

% List all edges in the graph
% This predicate prints all edges in a readable format.
list_edges :-
    edge(Source, Destination, Weight), % For each edge in the database
    format('Edge: ~w -> ~w, Weight: ~w~n', [Source, Destination, Weight]), % Print the edge details
    fail. % Force backtracking to list all edges
list_edges. % Base case to stop backtracking

% Example operations on the graph
% This demonstrates adding, deleting, and listing edges, as well as checking for negative cycles.
test_prolog :-
    write('Original Graph:'), nl,
    list_edges, % List the initial edges

    write('\nAdding edge (d -> a, -5):'), nl,
    add_edge(d, a, -5), % Add a new edge with negative weight
    list_edges, % List edges after the addition

    write('\nDeleting edge (a -> b):'), nl,
    delete_edge(a, b), % Delete an edge
    list_edges, % List edges after deletion

    write('\nChecking for negative cycles:'), nl,
    (negative_cycle_exists -> write('Negative cycle detected!'); write('No negative cycle detected.')). % Check for negative cycles
