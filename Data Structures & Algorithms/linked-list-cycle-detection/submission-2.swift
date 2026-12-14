/**
 * Definition for singly-linked list.
 * class ListNode {
 *     var val: Int
 *     var next: ListNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */

class Solution {
    func hasCycle(_ head: ListNode?) -> Bool {
        var set = Set<ObjectIdentifier>()
        var next = head
        while next != nil {
            if let next {
                let id = ObjectIdentifier(next)
                if set.contains(id) {
                    return true
                } else {
                    set.insert(id)
                }
            }
            next = next?.next
        }
        return false
    }
}