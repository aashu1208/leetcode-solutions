class Solution:
    def secondHighest(self, s: str) -> int:
        second = -1
        largest = -1

        for ch in s:
            if ch.isdigit():
                num = int(ch)
                if num > largest:
                    second = largest
                    largest = num
                elif num < largest and num > second:
                    second = num
        return second