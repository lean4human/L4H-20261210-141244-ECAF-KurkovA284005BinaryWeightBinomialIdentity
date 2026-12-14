# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov's binomial identity for binary-weight products (OEIS A284005)

## Original statement

    Prove that for every $m,n\in\mathbb{N}=\{0,1,2,\ldots\}$, the sequence $a$ satisfies
    
    $$
    a\bigl(2^m(2n+1)\bigr)=\sum_{k=0}^{m+1}\binom{m+1}{k}\,a(2^k n).
    $$

## Source or original work

    Antti Karttunen, The On-Line Encyclopedia of Integer Sequences, A284005 (March 18, 2017). The conjecture is Mikhail Kurkov’s April 24, 2023 contribution in FORMULA (%F).

## Definitions and assumptions

    Let $w(r)$ be the number of $1$ digits in the binary expansion of $r$. Set $a(0)=1$ and $a(r)=(1+w(r))\,a(\lfloor r/2\rfloor)$ for every integer $r\ge 1$. The entry gives this recurrence for $r>1$ and lists $a(1)=2$, which the same recurrence gives at $r=1$.
