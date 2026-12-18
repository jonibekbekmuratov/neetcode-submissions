/*
// Definition for a Node.
class Node {
    var val: Int
    var next: Node?
    var random: Node?
    init(_ val: Int) {
        self.val = val
        self.next = nil
        self.random = nil
    }
}
*/

class Solution {
    func copyRandomList(_ head: Node?) -> Node? {
        guard head != nil else { return nil }
        var dict: [Node?: Node?] = [nil:nil]
        var cur = head
        while cur != nil {
            let new = Node(cur!.val)
            dict[cur!] = new
            cur = cur?.next
        }

        cur = head
        while cur != nil {
            let new = dict[cur]!
            new?.next = dict[cur?.next]!
            new?.random = dict[cur?.random]!
            cur = cur?.next
        }
        return dict[head]!
    }
}
