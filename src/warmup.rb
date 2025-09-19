def fibo(n)
  if n == 1
    return 0
  end
  if n == 2
    return 1
  end


  return fibo(n-1) + fibo(n-2)
end

def fib(n)
  new_array = []
  for i in 1..n
    new_array.push(fibo(i))    
  end
  return new_array    
end

def isPalindrome(n)
  s = n.to_s
  for i in 0..s.length - 1
    e = s.length - 1 - i
    x = s[i]
    y = s[e]
    if x != y
      return false
    end
      
  end
  return true
      
end

def nthmax(n, a)
  s = a.sort.reverse
  return s[n]

end

def freq(s)
  mc = ""
  count = 0
  hash = s.each_char.tally
  hash.each do |x,y|
    if y > count
      mc = x
      count = y
    end
  end
  return mc  
end

def zipHash(arr1, arr2)
  if arr1.length != arr2.length
    return nil
  end
  hashy = {}
  for i in 0..arr1.length - 1
    key = arr1[i]
    value = arr2[i]
    hashy[key] = value
  end
  return hashy
end

def hashToArray(hash)
    new_array = []
    hash.each do |a,b|
      new_array.push([a,b])  
    end
    return new_array
end
