
# Unit 4: Collection Types
**1. Arrays (`[Element]`) — Ordered, Index-Based**

* **Bounds Safety:** Accessing or assigning out-of-bounds indices (including negative indices or `array[array.count]`) causes a runtime crash. Use `.append()`, `+=`, or `.insert(_:at:)` to grow an array.
* **Type Strictness:** You can only combine arrays of the exact same element type (`[Int] + [Int]`).
* **Optionals:** `[String?]` allows `nil` elements, which still count toward `.count`.
* **Iteration:** Use `.enumerated()` to get both index and value safely.

**2. Dictionaries (`[Key: Value]`) — Unordered Key-Value Pairs**

* **Subscripting Returns Optionals:** Looking up a key (`dict[key]`) always returns an Optional (`Value?`) because the key might not exist. Use optional chaining (`dict["Sakura"]? += 500`), optional binding (`if let`), or default values (`dict["Temari", default: 7000]`) to handle missing keys safely.
* **Updating & Removing:** Assigning `nil` (`dict[key] = nil`) or calling `.removeValue(forKey:)` deletes the entry. `.updateValue(_:forKey:)` updates the value and returns the *old* value (or `nil` if the key was new).
* **Optional Keys & Double Optionals:** Keys can be Optional (`[String?: Int]`), allowing `nil` as a valid key. If values are also Optional (`[String?: Int?]`), subscripting produces a double optional (`Int??`)—an outer optional for key existence and an inner optional for the stored value.

**3. Sets (`Set<Element>`) — Unordered, Unique Values**

* **Explicit Typing:** Must be explicitly typed as `Set`, otherwise Swift infers an `Array`.
* **Uniqueness & No Subscripting:** Duplicates are silently ignored (`insert` returns `inserted: false`). Because sets are unordered, you cannot access elements by integer index (`set[0]` fails).
* **Set Operations:** Built-in mathematical operations (`union`, `intersection`, `subtracting`, `symmetricDifference`) and membership checks (`isSubset`, `isSuperset`, `isDisjoint`) are fast and expressive.
* **Deduplication:** Converting an `Array` to a `Set` and back (`Array(Set(array))`) is the standard way to remove duplicates.

**4. `sort()` vs. `sorted()` & `contains()**`

* **`sort()` vs. `sorted()`:** `sort()` mutates the array **in-place**, returns `Void` (`()`), and requires a mutable (`var`) array. `sorted()` leaves the original untouched and **returns a new sorted `Array**` (even when called on a `Set` or `Dictionary.keys`).
* **Optionals:** Arrays containing Optionals (`[String?]`) cannot be sorted directly with `.sorted()` because `Optional` doesn't conform to `Comparable` by default, though `.contains(nil)` and `.contains("Value")` work out of the box.
