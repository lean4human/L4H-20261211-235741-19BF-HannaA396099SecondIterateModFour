# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s second-iterate congruence for the generating series of OEIS A396099

## Original statement

    Let $A(x)=\sum_{n\ge 1}a(n)x^n\in\mathbb{Z}[[x]]$ be the unique series with zero constant term satisfying
    
    $$A(x)=x+A(A(x))\,A(A(A(x))).$$
    
    Prove that for every natural number $n>2$,
    
    $$[x^n]A(A(x))\equiv 0\pmod{4}.$$

## Source or original work

    Paul D. Hanna, OEIS A396099, June 2, 2026. Third conjecture in the Comments section of OEIS A396099. The generating series is defined in the entry name and Formula Two A.

## Definitions and assumptions

    The coefficients of $A$ lie in $\mathbb{Z}$ and $A(0)=0$. Parentheses such as $A(A(x))$ denote formal power series composition. Juxtaposition of the two iterates on the right of the defining equation denotes ordinary multiplication of power series.
