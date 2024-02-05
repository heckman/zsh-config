# Nested Aliases

Aliasses within aliasses are expanded and can be defined after the enclosing alias.

```zsh
shell
 ~ % alias foo="bar"
 ~ % alias bar="baz"
 ~ % alias baz="qux"
 ~ % alias qux="echo foo"
 ~ % foo
foo
```
