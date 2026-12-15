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

## Source attribution

Authors: Robert A. Reckhow, Sanjeev Arora, Boaz Barak

Location: Reckhow, thesis, §2.5, printed pp. 28–29 (PDF pp. 48–49). Arora and Barak, January 2007 web draft, §2.6.1, paragraph after Example 2.23, printed p. 57 (PDF p. 73).

Reckhow documents the closure question and expresses skepticism about closure. Arora and Barak record the conjectured inequality as a prevailing view. The first proposer and proposal year remain unverified. Cook and Reckhow established the proof-system equivalence. The direction follows the fixed Formal Conjectures statement. The deterministic machine and verifier definitions come from Lean4Human’s admitted P versus NP target.

Previous manuscript commit: `af58bca891da874f364e3836f790732a3a4d2d85`

## 中文题名

NP 与 coNP 不相等猜想

## 中文题面

证明或否证猜想 $\mathsf{NP}\ne\mathsf{coNP}$。

## 中文假设

语言 $L$ 是有限二进制字符串的集合。补语言 $L^{c}$ 取自全集 $\{0,1\}^{*}$。

语言属于 $\mathsf{NP}$，当且仅当存在固定指数 $d\in\mathbb{N}$ 和验证关系 $R$，使得对每个二进制字符串 $x$，
$$
x\in L\iff \exists y\,\bigl(|y|\le |x|^{d}\land R(x,y)\bigr).
$$
其中 $y$ 是二进制证书。某台确定性图灵机能判定由所有满足 $R(x,y)$ 的编码 $x\#y$ 组成的语言。符号 $\#$ 是独立的分隔符。在冻结模型中，对于某个固定的 $k\in\mathbb{N}$，该机器在每个长度为 $n$ 的输入上都于 $n^{k}+k$ 步内停机。

$\mathsf{coNP}$ 由所有满足 $L^{c}\in\mathsf{NP}$ 的二进制语言 $L$ 组成。

## 中文来源说明

Sanjeev Arora、Boaz Barak，《Computational Complexity: A Modern Approach》，2007 年 1 月网络作者稿，§2.6.1，印刷第 56–57 页。猜想见印刷第 57 页（PDF 第 73 页），紧接例 2.23。Robert A. Reckhow 在《On the Lengths of Proofs in the Propositional Calculus》§2.5、印刷第 28–29 页记录了等价的补运算封闭性问题，并预期封闭性不成立。论文题名页版权年份为 1975。
