#include <stdio.h>
#include <stdlib.h>

#define MAX_VERTICES 100
#define INF 1000000  // Large number representing infinity

typedef struct {
    int vertices;
    int adjMatrix[MAX_VERTICES][MAX_VERTICES];
    int next[MAX_VERTICES][MAX_VERTICES];  // For path reconstruction
} Graph;

// Initialise graph with a given number of vertices
void initGraph(Graph* graph, int vertices) {
    graph->vertices = vertices;
    // Set initial distances in the adjacency matrix
    for (int i = 0; i < vertices; i++) {
        for (int j = 0; j < vertices; j++) {
            if (i == j)
                graph->adjMatrix[i][j] = 0;  // Distance to itself is zero
            else
                graph->adjMatrix[i][j] = INF;  // No direct connection, set to infinity
            graph->next[i][j] = (i != j && graph->adjMatrix[i][j] != INF) ? j : -1;
        }
    }
}

// Add a new vertex to the graph
void addVertex(Graph* graph) {
    if (graph->vertices < MAX_VERTICES) {
        for (int i = 0; i < graph->vertices; i++) {
            graph->adjMatrix[i][graph->vertices] = INF;
            graph->adjMatrix[graph->vertices][i] = INF;
            graph->next[i][graph->vertices] = -1;
            graph->next[graph->vertices][i] = -1;
        }
        graph->vertices++;
    } else {
        printf("Maximum vertices limit reached!\n");
    }
}

// Add a directed arc with a specified cost
void addArc(Graph* graph, int from, int to, int cost) {
    graph->adjMatrix[from][to] = cost;  // Set the cost in the adjacency matrix
    graph->next[from][to] = to;  // Update the next matrix for path reconstruction
}

// Delete a specified arc
void deleteArc(Graph* graph, int from, int to) {
    graph->adjMatrix[from][to] = INF;  // Remove the arc by setting distance to infinity
    graph->next[from][to] = -1;  // Update next matrix accordingly
}

// Delete a specified vertex and all associated arcs
void deleteVertex(Graph* graph, int vertex) {
    // Iterate through all vertices and remove connections to/from the specified vertex
    for (int i = 0; i < graph->vertices; i++) {
        graph->adjMatrix[i][vertex] = INF;  // Remove incoming arcs
        graph->adjMatrix[vertex][i] = INF;  // Remove outgoing arcs
        graph->next[i][vertex] = -1;  // Update next matrix
        graph->next[vertex][i] = -1;  // Update next matrix
    }
}

// Floyd-Warshall algorithm to find all pairs shortest paths
void allShortestPaths(Graph* graph) {
    int dist[MAX_VERTICES][MAX_VERTICES];

    // Initialise distance and next matrices
    for (int i = 0; i < graph->vertices; i++) {
        for (int j = 0; j < graph->vertices; j++) {
            dist[i][j] = graph->adjMatrix[i][j];  // Copy initial distances
            if (i != j && graph->adjMatrix[i][j] == INF) {
                graph->next[i][j] = -1;  // No path between these vertices
            }
        }
    }

    // Update distances and next vertices
    for (int k = 0; k < graph->vertices; k++) {
        for (int i = 0; i < graph->vertices; i++) {
            for (int j = 0; j < graph->vertices; j++) {
                // Check if a shorter path exists through vertex k
                if (dist[i][k] != INF && dist[k][j] != INF && dist[i][k] + dist[k][j] < dist[i][j]) {
                    dist[i][j] = dist[i][k] + dist[k][j];  // Update shortest distance
                    graph->next[i][j] = graph->next[i][k];  //Update next vertex
                }
            }
        }
    }

    // Print all pairs shortest path distances
    printf("All-Pairs Shortest Paths:\n");
    for (int i = 0; i < graph->vertices; i++) {
        for (int j = 0; j < graph->vertices; j++) {
            if (dist[i][j] == INF) {
                printf("(%d,%d): No path\n", i + 1, j + 1);
            } else {
                printf("(%d,%d): %d\n", i + 1, j + 1, dist[i][j]);
            }
        }
    }
}

// Print path between two nodes
void printPath(Graph* graph, int u, int v) {
    if (graph->next[u][v] == -1) {
        printf("No path from %d to %d\n", u + 1, v + 1);  // No path found
        return;
    }
    printf("Path: %d", u + 1);  // Print the starting vertex
    while (u != v) {
        u = graph->next[u][v];  // Move to the next vertex
        printf(" -> %d", u + 1);  // Print the next vertex in the path
    }
    printf("\n");  // Newline for readability
}

// Check for negative cycles
void checkCycles(Graph* graph) {
    int hasCycle = 0;  // Flag for cycle detection
    for (int i = 0; i < graph->vertices; i++) {
        if (graph->adjMatrix[i][i] < 0) {  // Check if diagonal has a negative weight
            printf("Negative cycle detected at vertex %d\n", i + 1);
            hasCycle = 1;  // Set flag if a cycle is found
        }
    }
    if (!hasCycle) {
        printf("No negative cycles detected.\n");  // No cycles found
    }
}

int main() {
    Graph graph;  // Create a graph instance
    initGraph(&graph, 5);  // Initialise the graph with 5 vertices

    // Add arcs with specified costs
    addArc(&graph, 0, 1, 10);
    addArc(&graph, 0, 2, 30);
    addArc(&graph, 0, 4, 100);
    addArc(&graph, 1, 2, 50);
    addArc(&graph, 2, 3, 20);
    addArc(&graph, 3, 4, 60);
    addArc(&graph, 3, 2, 10);

    // Perform graph operations
    allShortestPaths(&graph);
    printPath(&graph, 0, 4);  // Print the path from vertex 1 to 5
    checkCycles(&graph);  // Check for cycles

    // Demonstrate deletion of an arc and vertex
    deleteArc(&graph, 0, 1);
    deleteVertex(&graph, 3);
    addVertex(&graph);  // Adding a new vertex

    return 0;  // End of program
}
