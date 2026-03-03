# Number Theory: Subtraction

In this lab you've learned the basics of number theory as it relates to subtraction.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names
Oleg Strekachev
Travis Goodrich

## Summary

We learned how to implement half - substractor modifying half adder. We also learned how to implement 1-s complement adder and 2-s complement converter using full adder modules. We have learned that we can re-use full-adders in order to implement another complex circuits. We also learned that when designing circuits we have to use conventions and try to not plug bits into inputs that have different use even if the math ends up being the same.

## Lab Questions

### 1 - Explain the differences between our Half Adder from last lab and the Half Subtractor from this lab.

Half adder and half substractor sum/difference expression is the same. The difference is with the carry vs borrow bit expression. Carry bit expression was AB and borrow is ~AB

### 2 - What about the end around carry of One’s Complement makes it hard to use and implement?

We didn't find it hard to implement by itelf. The hard part was figuring out how to re-use a full adder in order to do that. So the trick was that in that case full adders has to fulfill 1-increment circuit vs full adder with carry lookahead.

### 3 - What is the edge case and problem with Two’s Complement number representation?

The primary edge case and problem with Two’s Complement number representation is
the maximum negative number, which has no positive counterpart, causing negation (or taking the absolute value) to result in a numerical overflow.

