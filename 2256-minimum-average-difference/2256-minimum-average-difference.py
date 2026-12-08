"""
- array of nums n
- average diff of index i = absolute diff between avg of first i+1 element and avg of last n-i-1 elements
- rounded down to nearest integer
- return index of minimum avg diff
- if multiple indices -> return the smallest

- [2,5,3,9,5,3]

- [2,7,10,19,24,27]
- [2,3,3,4,4,4]

- [25,20,17,8,3,0]
- [5,5,5,4,1,0]

- [3,2,2,0,3,4]

"""

class Solution:
    def minimumAverageDifference(self, nums: list[int]) -> int:
        n = len(nums)
        # prefix sum
        left = [0] * n
        # suffix sum
        right = [0] * n

        left[0] = nums[0]
        for i in range(1, n):
            left[i] = nums[i] + left[i-1]

        for i in range(n-2, -1, -1):
            right[i] = nums[i+1] + right[i+1]

        print(left)
        print(right)

        # absolute diff calclation
        result = [0] * n
        for i in range(n):
            right_avg = right[i] // (n-i-1) if n-i-1 > 0 else 0
            result[i] = abs(left[i]//(i+1) - right_avg)
        
        return result.index(min(result))
