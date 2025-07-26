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
