# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eventual periodicity conjecture for all greedy strict sum-free sequences

## Original statement

    For every positive integer $t$ and every strictly increasing tuple of positive seeds $s_1<\cdots<s_t$, let $S=\{s_n:n\ge 1\}$ be the range of the greedy strict sum-free sequence defined below. Is the characteristic sequence of $S$ always eventually periodic? In other words, must there exist positive integers $K$ and $m$ such that
    
    $$
    \forall x\in\mathbb{N}_{>0},\quad x\ge K\ \Longrightarrow\ \bigl(x\in S\ \Longleftrightarrow\ x+m\in S\bigr)?
    $$

## Source or original work

    Daan van Berkel and Wieb Bosma, in their 2026 arXiv preprint on sum-free sequences, version two, Introduction, pages one and two. The conjecture is stated on page one and appears as the first question of the paragraph on page two beginning “The type of question we would like to address”.

## Definitions and assumptions

    Start with the given $t$ seeds. For every $n>t$, choose $s_n$ to be the least integer greater than $s_{n-1}$ that cannot be written as a sum of exactly $t$ distinct terms from $s_1,\ldots,s_{n-1}$. For each seed tuple, the cutoff $K$ and the modulus $m$ may depend on that tuple and on $t$.
