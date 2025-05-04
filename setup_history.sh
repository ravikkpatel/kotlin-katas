#!/usr/bin/env bash
set -euo pipefail

AUTHOR_NAME="${1:?Usage: $0 \"Author Name\" \"email@example.com\"}"
AUTHOR_EMAIL="${2:?Usage: $0 \"Author Name\" \"email@example.com\"}"

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$REPO_DIR"

# wipe previous state
rm -rf .git fizzbuzz fibonacci palindrome binary_search anagram README.md .gitignore

git init
git checkout -b main

commit_at() {
    local date_str="$1"
    shift
    GIT_AUTHOR_NAME="$AUTHOR_NAME" \
    GIT_AUTHOR_EMAIL="$AUTHOR_EMAIL" \
    GIT_AUTHOR_DATE="$date_str" \
    GIT_COMMITTER_NAME="$AUTHOR_NAME" \
    GIT_COMMITTER_EMAIL="$AUTHOR_EMAIL" \
    GIT_COMMITTER_DATE="$date_str" \
    git commit "$@"
}

# ============================================================
# Commit 1: README + fizzbuzz
# ============================================================

cat > README.md << 'README'
# Kotlin Katas

Small Kotlin programming exercises. Each kata lives in its own folder
with a single `.kt` file. Run any of them with:

```
kotlinc <folder>/Main.kt -include-runtime -d kata.jar && java -jar kata.jar
```
README

cat > .gitignore << 'GI'
*.class
*.jar
.idea/
*.iml
out/
build/
.gradle/
.DS_Store
GI

mkdir -p fizzbuzz
cat > fizzbuzz/Main.kt << 'KT'
fun fizzbuzz(n: Int): String = when {
    n % 15 == 0 -> "FizzBuzz"
    n % 3 == 0 -> "Fizz"
    n % 5 == 0 -> "Buzz"
    else -> n.toString()
}

fun main() {
    for (i in 1..30) {
        println(fizzbuzz(i))
    }
}
KT

git add -A
commit_at "2025-05-04T11:25:00+05:30" -m "Add fizzbuzz kata"

# ============================================================
# Commit 2: fibonacci
# ============================================================

mkdir -p fibonacci
cat > fibonacci/Main.kt << 'KT'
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
KT

git add -A
commit_at "2025-05-18T16:40:00+05:30" -m "Add fibonacci kata with iterative and sequence variants"

# ============================================================
# Commit 3: palindrome
# ============================================================

mkdir -p palindrome
cat > palindrome/Main.kt << 'KT'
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
KT

git add -A
commit_at "2025-06-07T20:10:00+05:30" -m "Add palindrome kata"

# ============================================================
# Commit 4: binary search
# ============================================================

mkdir -p binary_search
cat > binary_search/Main.kt << 'KT'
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
KT

git add -A
commit_at "2025-06-21T10:55:00+05:30" -m "Add binary search"

# ============================================================
# Commit 5: anagram check
# ============================================================

mkdir -p anagram
cat > anagram/Main.kt << 'KT'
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
KT

git add -A
commit_at "2025-07-10T18:30:00+05:30" -m "Add anagram kata"

# ============================================================
# Commit 6: README update with kata list
# ============================================================

cat > README.md << 'README'
# Kotlin Katas

Small Kotlin programming exercises. Each kata lives in its own folder
with a single `Main.kt` file.

## Katas

- `fizzbuzz` — classic fizzbuzz
- `fibonacci` — iterative and lazy sequence variants
- `palindrome` — strip non-alphanumerics, two-pointer check
- `binary_search` — generic on `Comparable<T>`
- `anagram` — character frequency map

## Running

```
kotlinc fizzbuzz/Main.kt -include-runtime -d kata.jar
java -jar kata.jar
```
README

git add -A
commit_at "2025-07-26T14:15:00+05:30" -m "Update README with kata list"
