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
    func reverseList(_ head: ListNode?) -> ListNode? {
        var curr = head
        var next = curr?.next
        head?.next = nil
        while next != nil {
            let nextAgain = next?.next
            next?.next = curr
            curr = next
            next = nextAgain
        }
        return curr
    }
}
