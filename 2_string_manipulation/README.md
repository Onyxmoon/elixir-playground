## Assignment 2: String Manipulation

In this assignment, you will create a string manipulation module that implements common string manipulation functions, such as reversing a string, counting the number of words, and converting a string to uppercase.

### Requirements

1. Define a module called `StringManipulation`.
2. Implement a public function named `reverse/1` that takes a string and returns the string reversed.
3. Implement a public function named `word_count/1` that takes a string and returns the number of words in the string.
4. Implement a public function named `to_uppercase/1` that takes a string and returns the string in uppercase.

### Example Usage

The `StringManipulation` functions should work as follows:

```elixir
iex> StringManipulation.reverse("hello")
"olleh"

iex> StringManipulation.word_count("Elixir is awesome!")
3

iex> StringManipulation.to_uppercase("hello world")
"HELLO WORLD"
```

### Tips

* Use Elixir's built-in `String` and `Enum` modules to accomplish these tasks.
* You can use the `String.split/1`, `String.length/1`, and `String.upcase/1` functions for implementing the required functions.

Good luck, and have fun practicing Elixir!

### Unit Tests

You can run the unit tests with `mix test`.

You can have a look at the tests in `test/simple_calculator_test.exs`.