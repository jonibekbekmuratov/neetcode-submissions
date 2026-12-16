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
    func removeNthFromEnd(_ head: ListNode?, _ n: Int) -> ListNode? {
        guard head?.next != nil else { return nil }
        var arr = [ListNode]()
        var cur = head
        while cur != nil {
            arr.append(cur!)
            cur = cur?.next
        }

        // var c = 0
        // var curr = head
        // while curr != nil {
        //     curr = curr?.next
        // }
        // let index = arr.count-n > 0 ? arr.count-n : 0
        if arr.count-n > 0 {
            let prev = arr[arr.count-n-1]
            let next = prev.next?.next
            prev.next = next
            return arr[0]
        } else {
            return arr[1]
        }
    }
}
