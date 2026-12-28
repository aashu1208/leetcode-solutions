class Solution:
    def subarraysWithKDistinct(self, nums: List[int], k: int) -> int:

        def atMost(k):
            freq = {}
            left = 0
            ans = 0

            for right in range(len(nums)):
                num = nums[right]

                if num in freq:
                    freq[num] += 1
                else:
                    freq[num] = 1

                while len(freq) > k:
                    left_num = nums[left]
                    freq[left_num] -= 1

                    if freq[left_num] == 0:
                        del freq[left_num]

                    left += 1

                ans += right - left + 1

            return ans

        return atMost(k) - atMost(k - 1)