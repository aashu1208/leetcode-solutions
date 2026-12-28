class Solution:
    def containsDuplicate(self, nums: list[int]) -> bool:
        freq = set()

        for i in nums:
            if i in freq:
                return True
            else:
                freq.add(i)

        return False
        