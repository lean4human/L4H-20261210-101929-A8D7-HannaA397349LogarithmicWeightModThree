# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo 3 alternation conjecture for OEIS A397349

## Original statement

    Let $a(n)$ be the integer sequence OEIS A397349 defined below. Show that its remainders modulo $3$ alternate $1,2,1,2,\ldots$ starting at $n=1$. That is, for every positive integer $n$,
    $$
    a(n)\equiv\begin{cases}1&n\text{ odd},\\2&n\text{ even}\end{cases}\pmod{3}.
    $$

## Source or original work

    Paul D. Hanna, OEIS A397349 (AUTHOR dated 27 June 2026), second conjecture in COMMENTS. The sequence is defined in NAME and FORMULA (1).

## Definitions and assumptions

    The OEIS entry defines the sequence by the formal identity over $\mathbb{Q}$,
    $$
    L(x)=\sum_{n\ge 1}\frac{a(n)}{n}x^n=\log B(x),
    \qquad B(x)=1+x+\sum_{n\ge 2}\frac{3n}{3n^2-1}a(n)x^n.
    $$
    The equivalent integer recurrence used in Lean starts with $s(0)=s(1)=a(0)=0$ and $a(1)=b(0)=b(1)=1$. For $n\ge 2$ it sets
    $$
    s(n)=\sum_{k=1}^{n-1}a(k)b(n-k),\qquad
    a(n)=(3n^2-1)s(n),\qquad b(n)=3ns(n).
    $$
    Here $b(n)=[x^n]B(x)$. In $B'=BL'$ the coefficient of $x^0$ gives $a(1)=1$. For $n\ge 2$ the coefficient of $x^{n-1}$ gives $nb(n)-a(n)=\sum_{k=1}^{n-1}a(k)b(n-k)$. Substituting the defining weight of $b(n)$ gives the recurrence. Conversely, the recurrence yields $B'=BL'$, so $L=\log B$ because both series vanish at $x=0$. The recurrence determines every term from smaller indices. Index $0$ is only used to define the auxiliary sequences and is outside the conjecture.
