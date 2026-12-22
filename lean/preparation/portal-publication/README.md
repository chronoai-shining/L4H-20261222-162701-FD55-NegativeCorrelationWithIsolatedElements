# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Negative correlation after adding isolated vertices

## Original statement

    Take the four-element order $P_0$ with precisely $x<w$, $z<y$, $z<w$ as strict relations. Adjoin an unrelated antichain $B$ of size thirteen. In every such realization $x,y$ are incomparable minimal and maximal elements respectively, $R(P_0)=5/4$ and $R(P_0\sqcup B)=255/256<1$. To witness existence the formalization also realizes the pattern inside the product of two chains of size seventeen.

## Source or original work

    Benoît Vignali gives the example and computes both ratios. The product representation is an auxiliary witness supplied here.

## Definitions and assumptions

    Let $e(S)$ count linear extensions of a finite poset $S$, with $e(\varnothing)=1$. Let $n=|P|\ge 2$ and let $x,y$ be distinct, respectively minimal and maximal in $P$. All deletions are induced orders. Put $R(P;x,y)=e(P)e(P-x-y)/(e(P-x)e(P-y))$ and $r(P;x,y)=(n-1)R(P;x,y)/n$. Suppress $x,y$ when fixed.
