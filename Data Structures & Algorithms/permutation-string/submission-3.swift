class Solution {
    func checkInclusion(_ s1: String, _ s2: String) -> Bool {
        var dict = [Character: Int]()
        var windowSize = s1.count
        for char in s1 {
            dict[char, default: 0] += 1
        }

        var temp = dict
        var left = 0
        let c = s2.count
        var array = Array(s2)

        for (i, char) in s2.enumerated() {
            guard left+windowSize<=c else { return false }
            if !isValid(left) {
                left += 1
            }  else {
                return true
            }
        }

        return false


        func isValid(_ left: Int) -> Bool {
            for i in left..<left+windowSize {
                if let value = temp[array[i]], value > 0 {
                    temp[array[i]] = value-1
                } else {
                    temp = dict
                    return false
                }
            }
            return true
        }
    }
}