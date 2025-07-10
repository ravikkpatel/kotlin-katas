fun areAnagrams(a: String, b: String): Boolean {
    val ac = a.lowercase().filter { it.isLetter() }
    val bc = b.lowercase().filter { it.isLetter() }
    if (ac.length != bc.length) return false
    val counts = HashMap<Char, Int>()
    for (c in ac) counts[c] = (counts[c] ?: 0) + 1
    for (c in bc) {
        val n = counts[c] ?: return false
        if (n == 1) counts.remove(c) else counts[c] = n - 1
    }
    return counts.isEmpty()
}

fun main() {
    val pairs = listOf(
        "listen" to "silent",
        "evil" to "vile",
        "hello" to "world"
    )
    for ((a, b) in pairs) {
        println("$a / $b -> ${areAnagrams(a, b)}")
    }
}
