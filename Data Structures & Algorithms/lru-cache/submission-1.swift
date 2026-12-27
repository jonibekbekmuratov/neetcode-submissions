class ListNode {
    var val: Int
    let key: Int
    var next: ListNode?
    weak var prev: ListNode?

    init(_ val: Int, key: Int, next: ListNode? = nil, prev: ListNode? = nil) {
        self.val = val
        self.key = key
        self.next = next
        self.prev = prev
    }
}

class LRUCache {
    let max: Int
    var dict: [Int: ListNode] = [:]
    var head = ListNode(-1, key: -1)
    var tail = ListNode(-2, key: -2)

    init(_ capacity: Int) {
        self.max = capacity
        head.next = tail
        tail.prev = head
    }

    func get(_ key: Int) -> Int {
        if let node = dict[key] {
            moveToLast(node)
            return node.val
        }
        return -1
    }

    func put(_ key: Int, _ value: Int) {
        if let node = dict[key] {
            moveToLast(node)
            node.val = value
        } else {
            if max == dict.count {
                let removal = head.next
                let headNext = removal?.next
                head.next = headNext
                headNext?.prev = head
                dict[removal!.key] = nil
            }

            let node = ListNode(value, key: key)
            insertAtLast(node)
            dict[key] = node
        }
    }

    private func moveToLast(_ node: ListNode) {
        let nodePrev = node.prev
        let nodeNext = node.next
        nodePrev?.next = nodeNext
        nodeNext?.prev = nodePrev    
        insertAtLast(node)
    }

    private func insertAtLast(_ node: ListNode) {
        let tailPrev = tail.prev
        tailPrev?.next = node
        tail.prev = node
        node.prev = tailPrev
        node.next = tail
    }
}
