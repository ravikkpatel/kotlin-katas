fun <T : Comparable<T>> binarySearch(arr: List<T>, target: T): Int {
    var lo = 0
    var hi = arr.size - 1
    while (lo <= hi) {
        val mid = lo + (hi - lo) / 2
        val cmp = arr[mid].compareTo(target)
        when {
            cmp == 0 -> return mid
            cmp < 0 -> lo = mid + 1
            else -> hi = mid - 1
        }
    }
    return -1
}

fun main() {
    val nums = listOf(1, 3, 5, 7, 9, 11, 13, 15)
    println("find 7  -> ${binarySearch(nums, 7)}")
    println("find 15 -> ${binarySearch(nums, 15)}")
    println("find 4  -> ${binarySearch(nums, 4)}")
}
