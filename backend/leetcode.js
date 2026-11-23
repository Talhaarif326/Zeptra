/* eslint-disable max-classes-per-file */
// A singly linked-list node stores a value and a reference to the next node.
class Node {
  constructor(val) {
    this.val = val;
    this.next = null;
  }
}

class LinkedList {
  constructor(val) {
    // Start the list with one node; an empty list would have a null head.
    this.head = {
      val: val,
      next: null,
    };
  }

  append(val) {
    // Walk to the tail and attach the new node there.
    const newNode = new Node(val);
    if (this.head == null) {
      this.head.val = newNode;
      return;
    }
    let current = this.head;
    while (current.next != null) {
      current = current.next;
    }
    current.next = newNode;
  }

  prepend(val) {
    // Make the new node the head and link it to the old head.
    const newNode = new Node(val);
    newNode.next = this.head;
    this.head = newNode;
  }
}

// Small example exercising insertion at both ends of the list.
const list = new LinkedList(5);
list.append(10);
list.append(15);
list.prepend(0);
console.log(list);
