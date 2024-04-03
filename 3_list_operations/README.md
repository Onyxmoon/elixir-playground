## Assignment 3: List Operations

In this assignment, you will implement common list operations, such as finding the maximum, minimum, sum, and average of a list of numbers. You will use recursion and pattern matching to solve these problems.

### Requirements

1. Define a module called `ListOperations`.
2. Implement a public function named `maximum/1` that takes a list of numbers and returns the maximum number.
3. Implement a public function named `minimum/1` that takes a list of numbers and returns the minimum number.
4. Implement a public function named `sum/1` that takes a list of numbers and returns the sum of the numbers.
5. Implement a public function named `average/1` that takes a list of numbers and returns the average of the numbers.

### Example Usage

The `ListOperations` functions should work as follows:

```elixir
iex> ListOperations.maximum([1, 3, 5, 7, 9])
9

iex> ListOperations.minimum([2, 4, 6, 8, 1])
1

iex> ListOperations.sum([1, 2, 3, 4, 5])
15

iex> ListOperations.average([1, 2, 3, 4, 5])
3.0
```

### Tips

* Use recursion and pattern matching to implement the required functions.
* Don't forget to handle the edge cases, such as empty lists.

Good luck, and have fun practicing Elixir!

### Unit Tests

You can run the unit tests with `mix test`.

You can have a look at the tests in `test/simple_calculator_test.exs`.