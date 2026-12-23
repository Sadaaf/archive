

######## Hash Map With Linked List#####
class HashMap
  attr_accessor :load_factor, :capacity, :bucket

  def initialize
    @capacity = 16
    @load_factor = 0.8
    @bucket = []
  end

  def hash(key)
    hash_code = 0
    prime_number = 31
       
    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }
       
    hash_code
  end

  def length
    length = 0
    @bucket.each do |bucket|
      if bucket != nil
        length +=1 if bucket.key != nil
        while bucket.next_node != nil
          bucket = bucket.next_node
          length+=1 
        end
      end
    end
    return length
  end

  def has?(key)
    bucket = @bucket[hash(key) % capacity]
    return false if bucket == nil
    return true if  bucket.key == key
    if bucket.next_node != nil
      while bucket.next_node != nil
        bucket = bucket.next_node
        return true if bucket.key
      end
    end
    return false
  end

  def get(key)
    bucket = @bucket[hash(key) % capacity]
    return nil if bucket == nil
    return bucket.value if bucket.key == key
    while bucket.next_node != nil
      bucket = bucket.next_node
      return bucket.value if bucket.key == key if bucket.key == key
    end
  end

  def keys
    keys = []
    @bucket.each do |bucket|
      if bucket != nil
        keys << bucket.key if bucket.key != nil
        while bucket.next_node != nil
          bucket = bucket.next_node
          keys << bucket.key
        end
      end
    end
    return keys
  end

  def values
    value = []
    @bucket.each do |bucket|
      if bucket != nil
        value << bucket.value if bucket.key != nil
        while bucket.next_node != nil
          bucket = bucket.next_node
          value << bucket.value
        end
      end
    end
    return value
  end

  def entries
    entries = []
    @bucket.each do |bucket|
      if bucket != nil
        entries << [bucket.key, bucket.value] if bucket.key != nil
        while bucket.next_node != nil
          bucket = bucket.next_node
          entries << [bucket.key, bucket.value]
        end
      end
    end
    return entries
  end

  def clear
    @bucket = []
  end

  def set(key, value)
    node = Node.new(key, value)
    target = @bucket[hash(key) % capacity]
    if target == nil 
      @bucket[hash(key) % capacity] = node
    else
      while  target.next_node != nil
        target = target.next_node
      end
      target.next_node = node
    end
    expand_if_needed
  end

  def expand_if_needed
    if length.to_f / capacity > load_factor
      new_bucket = []
      @capacity *=2
      @bucket.each do |bucket|
        if bucket != nil && bucket.key != nil
          new_bucket[hash(bucket.key) % capacity] = bucket
        end
      end
    end
  end

  def remove(key)
    target = @bucket[hash(key) % capacity]
    if target != nil
      if target.key == key
        @bucket[hash(key) % capacity] = target.next_node
        return target.value
      end
      while target.next_node != nil
        target = target.next_node
        if target.key == key
          @bucket[hash(key) % capacity] = target.next_node
          return target.value
        end
      end
    end
    return nil
  end

end

class Node
  attr_accessor :key, :value, :next_node
  def initialize(key, value, next_node=nil)
    @key = key
    @value = value
    @next_node = next_node
  end
end

test = HashMap.new

test.set('apple', 'red')
test.set('banana', 'yellow')
test.set('carrot', 'orange')
test.set('dog', 'brown')
test.set('elephant', 'gray')
test.set('frog', 'green')
test.set('grape', 'purple')
test.set('hat', 'black')
test.set('ice cream', 'white')
test.set('jacket', 'blue')
test.set('kite', 'pink')
test.set('lion', 'golden')
test.set('moon', 'silver')
# p test.remove('grape')

p test.capacity