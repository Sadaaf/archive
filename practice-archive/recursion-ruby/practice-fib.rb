def fib (number)
  output = [0,1]
  return if number == 0
  return [0] if number == 1
  return [0,1] if number == 2
  for _ in 3..number
    output << output[output.length-1] + output[output.length-2]
  end
  return output
end

p fib(8)

def fib_rec(number, output = [0, 1])
  return output.slice(0, number) if number <= output.length
  
  output << output[-1] + output[-2]
  fib_rec(number, output)
end


p fib_rec(8)