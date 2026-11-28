class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var dict = [Character: Int]() // ["a":0, "b":2]
        var left = 0 // 2
        var res = 0 // 2
        // Input: s="abba"
        for (currIndex, char) in s.enumerated() {
            if let lastIndex = dict[char], lastIndex>=left {
                left = lastIndex+1
            }
            dict[char] = currIndex
            res = max(res, currIndex-left+1)
        }

        return res
    }
}
