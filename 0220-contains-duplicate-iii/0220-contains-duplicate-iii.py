class Solution:
    def containsNearbyAlmostDuplicate(self, nums: list[int], indexDiff: int, valueDiff: int) -> bool:
        last = {}

        w = valueDiff + 1
        box = {}
        for i, num in enumerate(nums):
            b = num // w
            if b in box:
                return True
            if b - 1 in box and num - box[b - 1] <= valueDiff:
                return True
            if b + 1 in box and box[b + 1] - num <= valueDiff:
                return True
            box[b] = num
            if i >= indexDiff:                    # purana number bahar nikalo
                del box[nums[i - indexDiff] // w]
        return False