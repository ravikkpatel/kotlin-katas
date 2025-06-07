fun isPalindrome(s: String): Boolean {
    val cleaned = s.lowercase().filter { it.isLetterOrDigit() }
    var i = 0
    var j = cleaned.length - 1
    while (i < j) {
        if (cleaned[i] != cleaned[j]) return false
        i++
        j--
    }
    return true
}

fun main() {
    val tests = listOf(
        "racecar",
        "A man, a plan, a canal: Panama",
        "hello",
        ""
    )
    for (t in tests) {
        println("$t -> ${isPalindrome(t)}")
    }
}
