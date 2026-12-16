# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Unboundedness of the average prime matching length divided by the prime cutoff

## Original statement

    Is the mean matching length divided by $n$ unbounded as $n$ varies? Equivalently, for every real number $B$, does some integer $n\ge 2$ satisfy
    $$
    \frac{g_{\mathcal P}(n)}{n}>B?
    $$

## Source or original work

    Paul Erdős and Carl Pomerance, Matching the natural numbers up to n with distinct multiples in another interval, Indagationes Mathematicae 42 (1980), 147–161. Section 6, printed page 159, PDF page 13, last sentence of the prime-only mean paragraph, beginning “We cannot show (nor are we sure we believe)”.

## Definitions and assumptions

    Let $n\ge 2$ and $m\ge 1$ be integers. Write $p_1<\cdots<p_{\pi(n)}$ for the primes at most $n$. Let $f_{\mathcal P}(n,m)$ be the least nonnegative integer $\ell$ for which the interval $(m,m+\ell]$ contains pairwise distinct integers $a_1,\ldots,a_{\pi(n)}$ with $p_i\mid a_i$ for each $i$.
    
    Let $M(n)=\prod_{p\le n,\ p\text{ prime}}p$. The matching length is periodic in $m$ with period $M(n)$. Its mean over one period is
    $$
    g_{\mathcal P}(n)=\frac{1}{M(n)}\sum_{m=1}^{M(n)} f_{\mathcal P}(n,m).
    $$
