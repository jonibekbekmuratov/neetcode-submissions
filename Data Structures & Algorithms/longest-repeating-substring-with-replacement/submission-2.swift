class Solution {
    func characterReplacement(_ s: String, _ k: Int) -> Int {
        var windowSize = 0
        var maxFreq = 0
        var dict = [Character: Int]()
        var left = 0
        var arr = Array(s)
        // s="AAABABB"
        // k=1
        // ["A":1]
        for (right, char) in s.enumerated() {
            dict[char, default:0] += 1
            maxFreq = max(maxFreq, dict[char]!)

            if right-left+1-maxFreq > k {
                dict[arr[left], default:0] -= 1
                left += 1
            }

            windowSize = max(windowSize, right-left+1)
        }
        return windowSize
    }
}