fun fibIterative(n: Int): Long {
    if (n < 2) return n.toLong()
    var a = 0L
    var b = 1L
    repeat(n - 1) {
        val tmp = a + b
        a = b
        b = tmp
    }
    return b
}

fun fibSequence(): Sequence<Long> = sequence {
    var a = 0L
    var b = 1L
    while (true) {
        yield(a)
        val tmp = a + b
        a = b
        b = tmp
    }
}

fun main() {
    println("iterative fib(20) = ${fibIterative(20)}")
    println("first 10: ${fibSequence().take(10).toList()}")
}
