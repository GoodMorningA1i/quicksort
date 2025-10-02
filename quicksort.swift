func quicksort(_ arr: [Int]) -> [Int] {
    guard let pivot = arr.randomElement() else { 
        return []
    }
    
    let n = arr.count
    if n == 1 {
        return arr
    }
    
    var smaller: [Int] = []
    var equal: [Int] = []
    var greater: [Int] = []
    
    for i in 0..<n {
        if arr[i] < pivot {
            smaller.append(arr[i])
        } else if arr[i] > pivot {
            greater.append(arr[i])
        } else {
            equal.append(arr[i])
        }
    }
    
    return quicksort(smaller) + equal + quicksort(greater)
}

print(quicksort([10, 2, 6, 22, -4, 7]))
