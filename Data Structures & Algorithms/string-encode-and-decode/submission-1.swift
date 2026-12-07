class Solution {
    func encode(_ strs: [String]) -> String {
        var res = ""
        for str in strs {
            res.append("\(str.count)#\(str)")
        }
        return res
    }

    func decode(_ str: String) -> [String] {
        var res = [String]()
        var temp = ""
        var number = 0
        var numberStr = ""

        // strs = ["", "b"]   →  encoded "0#1#b"
        // expected ["", "b"]

        for char in str {
            if number == 0 {
                if Int("\(char)") != nil {
                    numberStr.append(char)
                } else {
                    number = Int(numberStr)!
                    numberStr = ""
                    if number == 0 {
                        res.append("")
                    }
                }
            } else {
                temp.append(char)
                number = max(number-1,0)
                if number == 0 {
                    res.append(temp)
                    temp = ""
                }
            }
        }

        return res
    }
}
