class Solution {
    func encode(_ strs: [String]) -> String {
        var res = ""
        for str in strs {
            for char in str {
                res.append(char)
            }
            res.append("€")
        }
        return res
    }

    func decode(_ str: String) -> [String] {
        var res = [String]()
        var temp = ""
        for char in str {
            if char == "€" {
                res.append(temp)
                temp = ""
            } else {
                temp.append(char)
            }
        }
        return res
    }
}
