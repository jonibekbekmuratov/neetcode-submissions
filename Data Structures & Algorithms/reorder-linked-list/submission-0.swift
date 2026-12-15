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
    func reorderList(_ head: ListNode?) {
        var end = head
        var arr = [ListNode]()
        while end != nil {
            arr.append(end!)
            end = end?.next
        }

        var start = arr.count%2 == 0 ? arr.count/2 : arr.count/2+1
        var odd = Array(arr[start..<arr.count])

        var left = head
        while !odd.isEmpty {
            let startNext = left?.next
            let end = odd.removeLast()
            left?.next = end
            end.next = startNext
            left = startNext
        }

        left?.next = nil
    }
}
