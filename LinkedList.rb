class LinkedList
  attr_accessor :head , :tail , :size

  def initialize()
    @size = 0
  end
  
  def append(value)
    new_node = Node.new(value, nil)
    if @head != nil
      node = @head
      while(node.next_node != nil)
        node = node.next_node
      end
      node.next_node = new_node
    else
      @head = new_node 
    end
    @tail = new_node
    @size+=1
  end

  def prepend(value)
    new_node = Node.new(value, @head)
    @head = new_node
    @size+=1
  end

  def find(value)
    index = 0
    node = @head
    while node.next_node != nil
      return index if node.value == value
      node = node.next_node
      index +=1
    end
    return nil
  end

  def at(index)
    node = @head
    while(index!=0)
      node = node.next_node
      index-=1
    end
    return node
  end

  def contains?(value)
    node = @head
    while(node.next_node != nil)
      return true if node.value == value
      node = node.next_node
    end
    return false
  end

  def pop
    node = @head
    if @head.next_node != nil
      while(node&.next_node&.next_node != nil)
        node = node.next_node
      end
      @tail = node
    else 
      @head = nil
      @tail = nil
    end
    node.next_node = nil
    @size -=1
  end

  def insert_at(index, value)
    node = @head
    if(index>0)
      while(index>0)
        node = node.next_node
        index -= 1
      end
      new_node = Node.new(value, node.next_node)
      node.next_node = new_node
    else
      prepend(value)
    end
    @size+=1
  end

  def remove_at(index)
    node = @head
    if(index>0)
      while(index>0)
        node = node.next_node
        index -= 1
      end
      if node.next_node.next_node != nil
        node.next_node = node.next_node.next_node
      else
        node.next_node = nil
      end
    else
      @head = @head.next_node
    end
    @size -=1
  end

  def to_s
    node = @head
    while node.next_node!= nil
      print "(#{node.value}) -> "
      node = node.next_node
    end
    print "(#{node.value}) -> "
  end

end

class Node
  attr_accessor :value , :next_node
  def initialize(value, next_node)
    @value = value
    @next_node = next_node
  end
end

linked_list = LinkedList.new
for i in 1..10
  linked_list.append(i)
end

linked_list.prepend(141)

# p linked_list.pop #1
# p linked_list.pop
# p linked_list.pop #3
# p linked_list.pop
# p linked_list.pop #5
# p linked_list.pop
# p linked_list.pop #7
# p linked_list.pop
# p linked_list.pop #9
# p linked_list.pop
# p linked_list.pop #11
linked_list.insert_at(9, 1000)
linked_list.remove_at(10)
p linked_list.to_s

list = LinkedList.new

list.append('dog')
list.append('cat')
list.append('parrot')
list.append('hamster')
list.append('snake')
list.append('turtle')

p list.to_s