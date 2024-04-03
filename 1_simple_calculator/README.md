## Assignment 1: Simple Calculator

In this assignment, you will create a simple calculator module that takes two numbers and an operator (addition, subtraction, multiplication, or division) and returns the result.

### Requirements

1. Define a module called `SimpleCalculator`.
2. Implement a public function named `calculate/3` that takes two numbers and an operator (represented as an atom) as arguments.
3. Use pattern matching in function heads to handle different operators.
4. For the division operation, handle the case where the second number is zero and return an error tuple.

### Example Usage

The `SimpleCalculator.calculate/3` function should work as follows:

```elixir
iex> SimpleCalculator.calculate(10, 5, :add)
15

iex> SimpleCalculator.calculate(10, 5, :subtract)
5

iex> SimpleCalculator.calculate(10, 5, :multiply)
50

iex> SimpleCalculator.calculate(10, 5, :divide)
2.0

iex> SimpleCalculator.calculate(10, 0, :divide)
{:error, "Cannot divide by zero"}
```
### Tips

* Use private functions to handle each operator with pattern matching.
* Use guard clauses to handle edge cases, such as division by zero.

Good luck, and have fun practicing Elixir!

### Unit Tests

You can run the unit tests with `mix test`.

You can have a look at the tests in `test/simple_calculator_test.exs`.