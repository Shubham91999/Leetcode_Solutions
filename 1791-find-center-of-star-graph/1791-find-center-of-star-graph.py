"""
- star graph -> 1 to n nodes
- edges -> n-1 that connect center node with every other node

- center node would be having n-1 edges

- 
"""


class Solution:
    def findCenter(self, edges: list[list[int]]) -> int:
        """
        counter = defaultdict(int)
        n = len(edges)
        for u, v in edges:
            counter[u] += 1
            counter[v] += 1
        
        for node, count in counter.items():
            if count == n:
                return node
        """

        # smarter version
        first_edge, second_edge = edges[0], edges[1]
        if first_edge[0] in second_edge:
            return first_edge[0]
        else:
            return first_edge[1]