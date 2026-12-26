class Solution:
    def toggleLightBulbs(self, bulbs: list[int]) -> list[int]:
        count = Counter(bulbs)
        res = []
        for bulb, freq in count.items():
            if freq % 2 != 0:
                res.append(bulb)

        return sorted(res)
