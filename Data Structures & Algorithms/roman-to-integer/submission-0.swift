class Solution {
    func romanToInt(_ s: String) -> Int {
        let dict: [Character: Int] = ["I": 1, "V": 5, "X": 10, "L": 50, "C": 100, "D": 500, "M": 1000]
        var res = 0
        var temp = 0

        for char in s {
            let val = dict[char]
            guard temp>0 else {
                temp = val!
                continue
            }

            if val! <= temp {
                res += temp
                temp = val!
            } else {
                temp = switch val! {
                    case 5: 4
                    case 10: 9
                    case 50: 40
                    case 100: 90
                    case 500: 400
                    case 1000: 900
                    default: temp
                }
                res += temp
                temp = 0
            }
        }

        res += temp
        return res
    }
}
