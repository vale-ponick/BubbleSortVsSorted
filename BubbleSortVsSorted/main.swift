//
//  main.swift
//  BubbleSortVsSorted
//
//  Created by Валерия Пономарева on 21.05.2026.
//

import Foundation

print("🔥 BubbleSort vs .sorted() - Цель: Сравнить скорость сортировки пузырьком и встроенной .sorted().")

var nums: [Int] = []
for num in 1...10000 {
    nums.append(num)
}
nums = nums.shuffled()

func bubbleSort(_ array:[Int]) -> [Int] {
    var nums = array // copy array, which m.b.change
    for i in 0..<nums.count {
        for j in 0..<(nums.count - i - 1) {
            if nums[j] > nums[j + 1] {
                nums.swapAt(j, j + 1)
            }
        }
    }
    return nums
}

let bubbleTime = ContinuousClock().measure {
    _ = bubbleSort(nums)
}

let sortedTime = ContinuousClock().measure {
    _ = nums.sorted()
}

print("🐢 Пузырёк: \(bubbleTime)") // O(n²) — сравнивает каждую пару много раз
print("🚀 .sorted(): \(sortedTime)") // O(n log n) — оптимизированный алгоритм (Timsort)
print("🔥 .sorted() быстрее в \(String(format: "%.2f", bubbleTime / sortedTime)) раз")

/* 🔥 BubbleSort vs .sorted() - Цель: Сравнить скорость сортировки пузырьком и встроенной .sorted().
 🐢 Пузырёк: 17.381221474 seconds
 🚀 .sorted(): 0.021138866 seconds
 🏆 .sorted() быстрее в 822.24 раз */
