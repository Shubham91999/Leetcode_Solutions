# The isBadVersion API is already defined for you.
# def isBadVersion(version: int) -> bool:
"""
- 1 to n version 
- 1, 2, 3, 4, 5
-          l  r

"""
class Solution:
    def firstBadVersion(self, n: int) -> int:
        l, r = 1, n
        while l < r:
            mid = (l+r)//2
            if isBadVersion(mid):
                r = mid
            else:
                l = mid + 1
        return l

