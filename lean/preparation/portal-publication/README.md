# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lillo–Rosas Question 3 on principal filters of the priority lattice

## Original statement

    For every integer $n\ge 1$, let $\theta_n$ count the principal filters $[P,\hat{1}]$ of $\Pi(n)$ that are order-isomorphic to $\Pi(m)$ for some integer $0\le m\le n$. Is $\theta_n=\sum_{k=0}^{n}k!$ for all $n\ge 1$? This formula is the left-factorial interpretation of the data $2,4,10,34,154,874,\ldots$ beginning at $n=1$.

## Source or original work

    Adrián Lillo and Mercedes Rosas, The Priority Lattice, arXiv:2603.28905v1 (2026), DOI 10.48550/arXiv.2603.28905, §6, item 3, second question, pp. 24–25. The authors write:
    
    We could also modify this question and ask the number $\theta_n$ of principal filters of $\Pi(n)$ (this is, intervals of the form $[P,\hat{1}]$) that are isomorphic to $\Pi(m)$ with $m\leq n$. This sequence begins as $2,4,10,34,154,874,\dots$ and seems to be https://oeis.org/A003422, the sequence of left factorials, given by $\theta_n=\sum_{i=0}^{n-1}k!$. The displayed summation uses the index $i$ with the summand $k!$, and its upper bound is $n-1$. The formula with endpoints $0$ and $n$ gives the authors’ displayed sequence from $n=1$. This is the precise equality being verified.

## Definitions and assumptions

    The elements of $\Pi(n)$ are priority forests on $\{0,1,\ldots,n\}$ together with an adjoined greatest element $\hat{1}$. Each rooted component is an increasing tree, its labels form an integer interval, and the components are ordered by their root labels. Forests are ordered by edge-set inclusion. A principal filter is the upper interval of an element $P$ with its induced order. Each qualifying element is counted once, including the bottom element whose filter is $\Pi(n)$. The range includes $m=0$: $\Pi(0)$ has two elements, the single-vertex forest and the adjoined top. Each priority tree is a coatom and gives such a two-element filter. In particular, at $n=1$, both the whole lattice and the filter above the unique priority tree qualify, yielding the first displayed term $2$. The singleton filter above $\hat{1}$ cannot qualify.
