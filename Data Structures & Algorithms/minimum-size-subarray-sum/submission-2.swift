class Solution {
    func minSubArrayLen(_ target: Int, _ nums: [Int]) -> Int {
        var left = 0
        var right = 0
        var total = nums[left]
        var res = nums.count+1

        while right<nums.count {
            while total>=target {
                res = min(res,right-left+1)
                total -= nums[left]
                left += 1
            }

            right += 1
            if right<nums.count {
                total += nums[right]
            }
        }

        return res>nums.count ? 0 : res
    }
}
