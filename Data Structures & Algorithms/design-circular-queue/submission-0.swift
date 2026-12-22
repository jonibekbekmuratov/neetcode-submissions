class ListNode {
    let val: Int
    var next: ListNode?
    weak var prev: ListNode?

    init(_ val: Int, next: ListNode? = nil, _ prev: ListNode? = nil) {
        self.val = val
        self.next = next
        self.prev = prev
    }
}

class MyCircularQueue {
    let max: Int
    var count = 0
    var head: ListNode
    var tail: ListNode

    init(_ k: Int) {
        max = k
        head = ListNode(0)
        tail = ListNode(0)
        head.next = tail
        tail.prev = head
    }

    func enQueue(_ value: Int) -> Bool {
        guard max > count else { return false }
        let next = head.next

        let node = ListNode(value)
        node.prev = head
        head.next = node
        next?.prev = node
        node.next = next

        count += 1
        return true
    }

    func deQueue() -> Bool {
        guard count > 0 else { return false }

        let remove = tail.prev
        let prev = remove?.prev

        prev?.next = tail
        tail.prev = prev

        count -= 1
        return true
    }

    func Front() -> Int {
        count == 0 ? -1 : (tail.prev?.val ?? -1)
    }

    func Rear() -> Int {
        count == 0 ? -1 : (head.next?.val ?? -1)
    }

    func isEmpty() -> Bool {
        count == 0
    }

    func isFull() -> Bool {
        max == count
    }
}

/**
 * Your MyCircularQueue object will be instantiated and called as such:
 * let obj = MyCircularQueue(k)
 * let ret_1: Bool = obj.enQueue(value)
 * let ret_2: Bool = obj.deQueue()
 * let ret_3: Int = obj.Front()
 * let ret_4: Int = obj.Rear()
 * let ret_5: Bool = obj.isEmpty()
 * let ret_6: Bool = obj.isFull()
 */
