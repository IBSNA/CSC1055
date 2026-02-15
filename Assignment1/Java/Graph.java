import java.util.Arrays;

class Graph {
    private final int INF = Integer.MAX_VALUE;  // Constant to represent infinity
    private int[][] adjMatrix;  // Adjacency matrix for storing weights
    private int[][] next;  // Next vertex for path reconstruction
    private int vertices;  // Number of vertices in the graph

    // Initialise the graph with the given number of vertices
    public Graph(int vertices) {
        this.vertices = vertices;
        adjMatrix = new int[vertices][vertices];
        next = new int[vertices][vertices];
        for (int i = 0; i < vertices; i++) {
            Arrays.fill(adjMatrix[i], INF);  // Set all distances to infinity
            Arrays.fill(next[i], -1);  // Initialise next matrix with -1
            adjMatrix[i][i] = 0;  // Distance to self is zero
            next[i][i] = i;  // Next vertex for self is itself
        }
    }

    // Add a new vertex to the graph
    public void addVertex() {
        if (vertices < adjMatrix.length) {
            for (int i = 0; i < vertices; i++) {
                adjMatrix[i][vertices] = INF;
                adjMatrix[vertices][i] = INF;
                next[i][vertices] = -1;
                next[vertices][i] = -1;
            }
            vertices++;
        } else {
            System.out.println("Maximum vertices limit reached!");
        }
    }

    // Add a directed arc with a specified cost
    public void addArc(int from, int to, int cost) {
        adjMatrix[from][to] = cost;  // Set the cost in the adjacency matrix
        next[from][to] = to;  // Update the next matrix for path reconstruction
    }

    // Delete a specified arc
    public void deleteArc(int from, int to) {
        adjMatrix[from][to] = INF;  // Remove the arc by setting distance to infinity
        next[from][to] = -1;  // Update next matrix
    }

    // Delete a specified vertex and all associated arcs
    public void deleteVertex(int vertex) {
        for (int i = 0; i < vertices; i++) {
            adjMatrix[i][vertex] = INF;  // Remove incoming arcs
            adjMatrix[vertex][i] = INF;  // Remove outgoing arcs
            next[i][vertex] = -1;  // Update next matrix
            next[vertex][i] = -1;
        }
    }

    // Floyd-Warshall algorithm to find all pairs shortest paths
    public void allShortestPaths() {
        int[][] dist = new int[vertices][vertices];
        for (int i = 0; i < vertices; i++) {
            System.arraycopy(adjMatrix[i], 0, dist[i], 0, vertices);
        }

        for (int k = 0; k < vertices; k++) {
            for (int i = 0; i < vertices; i++) {
                for (int j = 0; j < vertices; j++) {
                    if (dist[i][k] != INF && dist[k][j] != INF && dist[i][k] + dist[k][j] < dist[i][j]) {
                        dist[i][j] = dist[i][k] + dist[k][j];
                        next[i][j] = next[i][k];
                    }
                }
            }
        }

        System.out.println("All-Pairs Shortest Paths:");
        for (int i = 0; i < vertices; i++) {
            for (int j = 0; j < vertices; j++) {
                if (dist[i][j] == INF) {
                    System.out.printf("(%d,%d): No path\n", i + 1, j + 1);
                } else {
                    System.out.printf("(%d,%d): %d\n", i + 1, j + 1, dist[i][j]);
                }
            }
        }
    }

    // Print path between two nodes
    public void printPath(int u, int v) {
        if (next[u][v] == -1) {
            System.out.printf("No path from %d to %d\n", u + 1, v + 1);
            return;
        }
        System.out.printf("Path: %d", u + 1);
        while (u != v) {
            u = next[u][v];
            System.out.printf(" -> %d", u + 1);
        }
        System.out.println();
    }

    // Check for negative cycles
    public void checkCycles() {
        boolean hasCycle = false;
        for (int i = 0; i < vertices; i++) {
            if (adjMatrix[i][i] < 0) {
                System.out.printf("Negative cycle detected at vertex %d\n", i + 1);
                hasCycle = true;
            }
        }
        if (!hasCycle) {
            System.out.println("No negative cycles detected.");  // No cycles found
        }
    }

    public static void main(String[] args) {
        Graph graph = new Graph(5);  // Create a graph instance with 5 vertices

        // Add arcs with specified costs
        graph.addArc(0, 1, 10);
        graph.addArc(0, 2, 30);
        graph.addArc(0, 4, 100);
        graph.addArc(1, 2, 50);
        graph.addArc(2, 3, 20);
        graph.addArc(3, 4, 60);
        graph.addArc(3, 2, 10);

        // Perform graph operations
        graph.allShortestPaths();  // Calculate shortest paths
        graph.printPath(0, 4);  // Print the path from vertex 1 to 5
        graph.checkCycles();  // Check for cycles

        // Demonstrate deletion of an arc and vertex
        graph.deleteArc(0, 1);  // Delete an arc from vertex 1 to 2
        graph.deleteVertex(3);  // Delete vertex 4 and its connections
        graph.addVertex();  // Adding a new vertex
    }
}
