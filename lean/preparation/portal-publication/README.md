# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil and McKay’s conjecture on average one-row extensions of Latin rectangles with height at most one fifth of the width

## Original statement

    Let $L(k,n)$ be the number of labelled $k\times n$ Latin rectangles on $n$ symbols. Each row is a permutation of the symbols and each column has distinct entries. Write $\overline E(k,n)$ for the average number of rows that can be appended to such a rectangle chosen uniformly at random. Restricting a $(k+1)\times n$ rectangle to its first $k$ rows gives one fiber of extensions for each $k\times n$ rectangle, so $\overline E(k,n)=L(k+1,n)/L(k,n)$.
    
    Define the exponent correction and the base of the power by
    
    $$
    \begin{aligned}
    P(k,n)={}&
    \frac{k}{2n}+\frac{k(3k-1)}{6n^2}+\frac{k(2k^2-1)}{4n^3}\\
    &+\frac{k(30k^3+10k^2-15k-13)}{60n^4}
    +\frac{k(6k^4+4k^3-2k^2-9k+3)}{12n^5},\\[4pt]
    B(k,n)={}&1-\frac{k}{n}+\frac{k}{2n^2}-\frac{k}{6n^3}\\
    &+\frac{k(7k-6)}{24n^4}+\frac{k(35k^2-10k-26)}{120n^5}\\
    &+\frac{k(210k^3+75k^2-464k+180)}{720n^6}.
    \end{aligned}
    $$
    
    Do there exist a real constant $C>0$ and a natural number $N$ such that, for every positive integer $n\ge N$ and every nonnegative integer $k$ with $5k\le n$, there are real numbers $r$ and $e$ satisfying all of the following?
    
    $$
    \begin{aligned}
    |r|&\le C\frac{k^6}{n^6},
    & \overline E(k,n)&=n!\left(1-\frac{k}{n}\right)^n\exp\bigl(P(k,n)+r\bigr),\\
    |e|&\le C\frac{k^6}{n^7},
    & \overline E(k,n)&=n!\bigl(B(k,n)+e\bigr)^n,\\
    B(k,n)+e&\ge0.
    \end{aligned}
    $$

## Source or original work

    C. D. Godsil and B. D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48 (1990), 19–44. DOI 10.1016/0095-8956(90)90128-M. Conjecture A, printed p. 42 (PDF p. 24), Theorem 6.4 clause. Both forms of the expansion are in Theorem 6.4, printed p. 40 (PDF p. 22).

## Definitions and assumptions

    Rows, columns, and symbols are labelled, and each appended row goes last. In the stated range the cyclic rectangle with entries $(i+j)\bmod n$ gives $L(k,n)>0$. At $k=0$ there is one empty rectangle with $n!$ possible first rows, so $\overline E(0,n)=n!$. The constants $C$ and $N$ are common to both forms and uniform in $k$ and $n$.
