# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The 1/3–2/3 Conjecture for finite posets

## Original statement

    Prove that every finite partially ordered set $P$ that is not a chain has two distinct elements $x,y\in P$ with
    \[
    \delta_{xy}\ge \frac{1}{3}.
    \]
    Equivalently, $\frac{1}{3}\le p_P(x\prec y)\le\frac{2}{3}$.

## Source or original work

    Max Aires and Jeff Kahn, Balancing Extensions in Posets of Large Width, arXiv:2509.11549v1 (15 September 2025), DOI 10.48550/arXiv.2509.11549. §1, printed and PDF p. 1, Conjecture 1.1 and equation (1), with the preceding definitions of linear extensions and pair balance.

## Definitions and assumptions

    Let $P$ be any finite poset, with $n=|P|$. Let $E(P)$ be the set of all order-preserving bijections from $P$ to the chain $\{1,\ldots,n\}$, and choose $f$ uniformly from $E(P)$. For distinct $x,y\in P$, set
    \[
    p_P(x\prec y)=\Pr[f(x)<f(y)]
    =\frac{|\{f\in E(P): f(x)<f(y)\}|}{|E(P)|},
    \qquad
    \delta_{xy}=\min\{p_P(x\prec y),\,p_P(y\prec x)\}.
    \]
    The orders $f(x)<f(y)$ and $f(y)<f(x)$ are complementary for distinct $x,y$. Here $P$ is not a chain if there are $a,b\in P$ with $a\nleq b$ and $b\nleq a$.
