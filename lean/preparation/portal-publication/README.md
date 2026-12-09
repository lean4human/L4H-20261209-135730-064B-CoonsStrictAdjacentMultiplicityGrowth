# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do ℓ-ary partition limsup exponents strictly increase with the multiplicity bound? (Coons)

## Original statement

    For integers \(\ell\ge 2\), \(k\ge \ell-1\), and \(n\ge 0\), let \(b_{k,\ell}(n)\) be the number of partitions of \(n\) into powers of \(\ell\), using each power at most \(k\) times. Thus \(b_{k,\ell}(n)\) counts the finitely supported sequences \((a_i)_{i\ge 0}\) with \(a_i\in\{0,\ldots,k\}\) and \(\sum_{i\ge 0}a_i\ell^i=n\).
    
    Write \(A(k,\ell)=\limsup_{n\to\infty}\frac{\log b_{k,\ell}(n)}{\log n}\). For every integer \(\ell\ge 2\) and every integer \(k\ge \ell-1\), is
    \[
    A(k,\ell)<A(k+1,\ell)?
    \]

## Source or original work

    Michael Coons, The Calkin–Wilf problems on ℓ-ary partition functions, arXiv:2611.08109v1 (2026). §3, “Further remarks,” printed p. 7, the displayed limsup comparison after “As a generalisation, we ask whether it is always the case that” in the final paragraph before Acknowledgements. The partition count is defined in §1 (p. 1), with its generating product at the start of §2 (p. 2).

## Definitions and assumptions

    Ordinary base-\(\ell\) digits give at least one partition for each \(n\). Each nonzero digit at index \(i\) requires \(\ell^i\le n\), so the count is finite. Appending zero coefficients gives the same multiplicity sequence.
    
    Use the natural logarithm. The limsup is taken in the extended reals along the natural numbers, with
    \[
    A(k,\ell)=\inf_{\substack{N\in\mathbb N\\N\ge 2}}
    \sup_{\substack{n\in\mathbb N\\n\ge N}}
    \frac{\log b_{k,\ell}(n)}{\log n}.
    \]
