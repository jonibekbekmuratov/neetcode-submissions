class Solution {
    func findClosestElements(_ arr: [Int], _ k: Int, _ x: Int) -> [Int] {
        var left = 0 // 0
        var diff = abs(arr[left]-x) // 4
        // Input: arr = [2,4,5,8], k = 2, x = 6
        // Output: [4,5]
        for right in 1..<arr.count {
            guard right-left>=k else { continue }
            let newDiff = abs(arr[right]-x) // 2
            if diff>newDiff {
                left = right-k+1
                diff = abs(arr[left]-x)
            }
        }

        return Array(arr[left..<left+k])
    }
}
