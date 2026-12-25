class Solution {
    func plusOne(_ digits: [Int]) -> [Int] {
        var res = [Int]()
        var temp = 1
        for i in stride(from: digits.count-1, to: -1, by: -1) {
            let cur = digits[i]+temp
            if cur > 9 {
                res.insert(cur-10, at: 0)
                temp = 1
            } else {
                res.insert(cur, at: 0)
                temp = 0
            }
        }
        if temp == 1 { res.insert(1, at:0) }
        return res
    }
}
