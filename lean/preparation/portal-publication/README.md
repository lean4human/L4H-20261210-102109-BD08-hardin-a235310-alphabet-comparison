# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s alphabet comparison for constant-stress arrays (OEIS A235310)

## Original statement

    For positive integers $n,k$, let $C(M,S;n,k)$ count the $(n+1)\times(k+1)$ arrays with entries in $\{0,1,\ldots,M\}$ in which every contiguous $2\times 2$ block has an absolute difference of $S$ between its two diagonal sums. The row and column positions are distinguished when counting arrays.
    
    Prove that for all $n,k\ge 1$,
    $$C(5,6;n,k)=C(6,8;n,k)=C(7,10;n,k).$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A235310 (entry dated 5 January 2014). OEIS A235310, revision 7, COMMENTS (%C), the paragraph beginning “Empirical: T(n,k)”, for the listed i = 1, 2, 3. NAME (%N) defines the baseline and OFFSET (%O) reads “1,1”.

## Definitions and assumptions

    The two table indices $n$ and $k$ range independently over the positive integers. For a contiguous block with top row $(a,b)$ and bottom row $(c,d)$, the condition is $\lvert(a+d)-(b+c)\rvert=S$.
