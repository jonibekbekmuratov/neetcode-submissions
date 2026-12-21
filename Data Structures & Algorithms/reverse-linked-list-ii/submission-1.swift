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
    func reverseBetween(_ head: ListNode?, _ left: Int, _ right: Int) -> ListNode? {
        /*
        head=[1,2,3]
        left=2
        right=3
        */

        var l = left
        var cur = head // 2
        var c = 1 // 2

        while c<l-1 {
            cur = cur?.next
            c += 1
        }

        var tail = left == 1 ? cur : cur?.next
        var prev = tail  // 3
        var curr = prev?.next // nil
        while l<right {
            let next = curr?.next // nil
            curr?.next = prev // 3.next = 2
            prev = curr // 2 = 3
            curr = next // 3 = nil
            l += 1
        }
        
        if left == 1 {
            cur?.next = curr
        } else {
            cur?.next = prev
            tail?.next = curr
        }
        
        return left == 1 ? prev : head
    }
}
