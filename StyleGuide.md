# StyleGuide
## Formatting
- Use line feed (LF) as line breaks
- Use one line feed character at the end of each file
- Use Tabs for indentation

### Indentation
- Use one indentation level for statement sub blocks
- Use two indentation level for line continuations
  - Except for arrays, dictionaries and enums

### Trailing comma
- Use a trailing comma on the last line of multi line arrays, dictionaries or enums

### Blank lines
- Surround function and class definitions with two blank lines
- Use one blank line inside functions to separate logical sections

### Line length
- Keep lines of code under 100 characters

### One statement per line

### Whitespace
- Use one space around operators and after commas

### Quotes
- Use double quotes


## Naming Conventions
- Files: snake_case
- Class and Nodes: PascalCase
- Functions and Variables: snake_case
- Private Functions/Variables and virtual methods: prepend a single underscore
- Signals: Use past tense
- Constants: SCREAMING_SNAKE_CASE
- Enums: PascalCase
- Enum Member: SCREAMING_SNAKE_CASE

## Code Order

```
1.  @tool
2.  class_name
3.  extends
4.  # docstring

5.  signals
6.  enums
7.  constants
8.  @export variables
9.  public variables
10. private variables
11. @onready variables

12. optional built-in virtual _init method
13. optional built-in virtual _enter_tree() method
14. built-in virtual _ready method
15. remaining built-in virtual methods
16. public methods
17. private methods
18. subclasses
```
## Static Typing

- Declare a variable's type using `<variable>: <type>`
- Declare the return type of a function using `-> <type>`
- If possible let the compiler infer the type using `:=`



---

src: https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html
