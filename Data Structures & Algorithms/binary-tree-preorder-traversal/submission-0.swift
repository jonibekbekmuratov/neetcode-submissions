/**
 * Definition for a binary tree node.
 * class TreeNode {
 *     var val: Int
 *     var left: TreeNode?
 *     var right: TreeNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */

class Solution {
    func preorderTraversal(_ root: TreeNode?) -> [Int] {
        var stack = [TreeNode]()
        var res = [Int]()
        var cur = root
        while !stack.isEmpty || cur != nil {
            while cur != nil {
                res.append(cur!.val)
                if let right = cur?.right {
                    stack.append(right)
                }
                cur = cur?.left
            }
            cur = stack.isEmpty ? nil : stack.removeLast()
        }
        return res
    }
}
