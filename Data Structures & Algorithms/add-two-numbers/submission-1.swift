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
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        var first = l1
        var second = l2
        var dummy = ListNode(0)
        var head = dummy
        var temp = 0

        while first != nil || second != nil {
            var number = 0
            if let first {
                number = first.val
            }

            if let second {
                number += second.val
            }

            number += temp

            let isTwoDigit = number-9>0
            number = isTwoDigit ? number-10 : number
            temp = isTwoDigit ? 1 : 0

            let node = ListNode(number)
            head.next = node
            head = node

            first = first?.next
            second = second?.next
        }

        if temp == 1 {
            head.next = ListNode(1)
        }

        return dummy.next
    }
}
