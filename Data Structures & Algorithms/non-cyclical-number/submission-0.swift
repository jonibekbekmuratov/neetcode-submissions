class Solution {
    func isHappy(_ n: Int) -> Bool {
        var set = Set<Int>()
        var val = n
        while val != 1 {
            var res = 0
            for char in String(val) {
                res += Int("\(char)")! * Int("\(char)")!
            }
            if set.contains(res) {
                return false
            }
            set.insert(res)
            val = res
        }
        return true
    }
}
