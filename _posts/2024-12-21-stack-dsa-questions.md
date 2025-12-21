---
layout: post
title: DSA - Stacks
date: 2024-12-21 15:09:00
description: Post with various stacks related questions and tricks i have learnt
tags: formatting code
categories: DSA
featured: true
---

# DSA - Stack Mental Models & Interview Mastery

## 1️⃣ Core Mental Model (this is what interviewers test)

A stack enforces a temporal ordering constraint.

**"Only the most recent unresolved thing is allowed to be handled next."**

That's it.

If you don't see unresolved work, you don't need a stack.

### Key interviewer phrase to listen for

- "Most recent..."
- "Undo / backtrack..."
- "Match pairs..."
- "Previous / next greater..."
- "Nested..."
- "Reverse order..."

**If the problem smells like LIFO resolution, a stack is hiding there.**

## 2️⃣ When stacks are the correct abstraction (not optional)

A stack is correct when ALL of these hold:

- ✅ Items arrive over time or order
- ✅ Each item waits until a future event resolves it
- ✅ Resolution must happen in reverse arrival order

- ❌ If resolution can happen in any order → not a stack
- ❌ If you need random access → not a stack
- ✅ If only the latest matters → stack

## 3️⃣ Universal Stack Template (memorize this)

Every stack problem fits this exact skeleton:

```python
stack = []

for each element x in sequence:
    while stack not empty AND stack top violates condition with x:
        resolve stack top
        pop stack

    push x (or its index)

# after loop:
# resolve remaining stack items
```

### Interview invariant (this must stay true)

**The stack is always in a "valid unresolved state".**

If you can't explain the invariant, your solution is wrong.

## 4️⃣ The 3 Stack Archetypes (99% of interview problems)

### A) Matching / Validity Stack

Used when you must match pairs or nesting.

**Examples:**
- Valid parentheses
- Remove adjacent duplicates
- Decode string

**Invariant:** Stack contains unmatched elements only

### B) Monotonic Stack (most important)

Used when comparing previous / next greater or smaller.

**Examples:**
- Next Greater Element
- Daily Temperatures
- Largest Rectangle in Histogram

**Invariant:** Stack is monotonically increasing or decreasing

*This is where most candidates fail.*

### C) Simulation / Call Stack

Used when recursion, undo, or nested scopes exist.

**Examples:**
- Expression evaluation
- Simplify path
- Iterative DFS

**Invariant:** Stack mirrors program state

## 5️⃣ First Interview Problem (EASY, but strict)

**Problem 1: Valid Parentheses**

Given a string of `()[]{}` , determine if it's valid.

### ❌ What weak candidates say

"Use a stack and pop when matching."

That's implementation, not reasoning.

### ✅ What I expect you to say (mental model)

Answer before coding:

- What does the stack represent?
- When do we push?
- When do we pop?
- What invariant must always hold?

### ✋ Your turn.

Explain the mental model in words only.

No code yet.
