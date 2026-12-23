#Graphs – BFS and DFS
# Part A: Adjacency list and matrix
from collections import deque

graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "Machine Learning": [],
    "SQL Basics": ["Data Analytics"],
    "Data Analytics": []
}

print("Adjacency list:")
for course, neighbours in graph.items():
    print(course, ":", neighbours)

courses = list(graph)
n = len(courses)
matrix = [[0] * n for _ in range(n)]
course_index = {course: i for i, course in enumerate(courses)}

for course in graph:
    for neighbour in graph[course]:
        i = course_index[course]
        j = course_index[neighbour]
        matrix[i][j] = 1

print("Adjacency matrix:")
for row in matrix:
    print(row)


# Part B: Continue the Python code from Part A.

def bfs(graph, start):
    if start not in graph:
        return []
    visited = {start}
    queue = deque([start])
    result = []
    while queue:
        node = queue.popleft()
        result.append(node)
        for neighbour in graph[node]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append(neighbour)
    return result

def dfs(graph, start):
    visited = set()
    result = []
    def visit(node):
        visited.add(node)
        result.append(node)
        for neighbour in graph[node]:
            if neighbour not in visited:
                visit(neighbour)
    if start in graph:
        visit(start)
    return result

def find_path(graph, start, end):
    if start not in graph or end not in graph:
        return None
    queue = deque([start])
    parent = {start: None}
    while queue:
        node = queue.popleft()
        if node == end:
            path = []
            while node is not None:
                path.append(node)
                node = parent[node]
            return path[::-1]
        for neighbour in graph[node]:
            if neighbour not in parent:
                parent[neighbour] = node
                queue.append(neighbour)
    return None

print("BFS:", bfs(graph, "Python Basics"))
print("DFS:", dfs(graph, "Python Basics"))
path = find_path(graph, "Python Basics", "Machine Learning")
print("Path:", " -> ".join(path) if path else "No path")


