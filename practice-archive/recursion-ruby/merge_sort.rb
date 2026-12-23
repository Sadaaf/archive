def merge_rec(merge_this)
  return merge_this if merge_this.length == 1
  half = merge_this.length/2
  left = merge_rec(merge_this[0...half])
  right = merge_rec(merge_this[half..-1])
  return merge(left,right)
end

def merge(left,right)
  final_output = []
  i, j= 0, 0
  while i<left.length && j<right.length
    if left[i] < right[j]
      final_output << left[i]
      i+=1
    else
      final_output << right[j]
      j+=1
    end
  end
  final_output += left[i..-1] if i<=left.length
  final_output += right[j..-1] if j<=right.length
end

p merge_rec([2,3,1,2,4,7,9])
