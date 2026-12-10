# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s Conjecture 2 on totient shifts of ordinary Euler numbers

## Original statement

    Let $E(n)$ be the ordinary Euler up/down numbers (OEIS A000111), indexed from zero, and let $\varphi$ be Euler’s totient function (OEIS A000010).
    
    For all nonnegative integers $k,m,d$ with $d>2$, prove the implication
    $$
    d\mid E(k)\quad\Longrightarrow\quad d\mid E\bigl(k+m\varphi(d)\bigr).
    $$
    
    Also prove the stated particular case. For all nonnegative integers $k,m$ with $k\ne 3$,
    $$
    E(k)\mid E\bigl(k+m\varphi(E(k))\bigr).
    $$

## Source or original work

    Mikhail Kurkov, The On-Line Encyclopedia of Integer Sequences, entry A386381 (2025). OEIS A386381, revision 41 (3 December 2026), FORMULA, the full “Conjecture 2” paragraph including the “In particular” sentence.

## Definitions and assumptions

    The sequence $E$ has exponential generating function $\sec x+\tan x$. Its coefficients are specified by $E(0)=E(1)=1$ and, for $n\ge 0$,
    $$
    E(n+2)=\sum_{i=0}^{n}\binom{n}{i}E(i)E(n+1-i).
    $$
    The totient $\varphi(d)$ counts the integers from $1$ to $d$ coprime to $d$. Both assertions include $m=0$. The exceptional index $k=3$ applies to the particular assertion.
