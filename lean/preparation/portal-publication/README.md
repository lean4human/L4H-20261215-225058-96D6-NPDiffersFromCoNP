# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The NP versus coNP Conjecture

## Original statement

    Prove or refute the conjecture $\mathsf{NP}\ne\mathsf{coNP}$.

## Source or original work

    Sanjeev Arora and Boaz Barak, Computational Complexity: A Modern Approach, January 2007 web draft, §2.6.1, printed pp. 56–57. The conjecture appears immediately after Example 2.23 on printed p. 57 (PDF p. 73). Robert A. Reckhow records the equivalent closure question and expects closure to fail in On the Lengths of Proofs in the Propositional Calculus, title-page copyright 1975, §2.5, printed pp. 28–29.

## Definitions and assumptions

    A language $L$ is a set of finite binary strings. Its complement $L^{c}$ is taken within $\{0,1\}^{*}$.
    
    A language belongs to $\mathsf{NP}$ if and only if there are a fixed exponent $d\in\mathbb{N}$ and a verification relation $R$ such that for every binary string $x$,
    $$
    x\in L\iff \exists y\,\bigl(|y|\le |x|^{d}\land R(x,y)\bigr).
    $$
    Here $y$ is a binary certificate. A deterministic Turing machine decides the language of encodings $x\#y$ for which $R(x,y)$ holds. The symbol $\#$ is a separate delimiter. In the frozen model the machine halts on every input of length $n$ within $n^{k}+k$ steps for some fixed $k\in\mathbb{N}$.
    
    The class $\mathsf{coNP}$ consists of all binary languages $L$ such that $L^{c}\in\mathsf{NP}$.
