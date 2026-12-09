# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Andoyo’s Question 5.3 on Equality of Pisano Sets

## Original statement

    For integer seeds \(a,b\), define \(F_0=a\), \(F_1=b\), and \(F_{n+2}=F_{n+1}+F_n\) for \(n\ge0\). For each odd prime \(p\), let \(\pi_p(a,b)\) be the least positive integer \(t\) such that \(F_{n+t}\equiv F_n\pmod p\) for every \(n\ge0\).
    
    For \(j\in\{-1,0,1\}\), let
    \[
    \Lambda_j^p(a,b)=\left\{n\in\mathbb Z:0\le n<\pi_p(a,b),\ \left(\frac{F_n}{p}\right)=j\right\},
    \]
    where \(\left(\frac{F_n}{p}\right)\) is the Legendre symbol. Define the integer
    \[
    K_p(a,b)=|\Lambda_1^p(a,b)|-|\Lambda_{-1}^p(a,b)|-|\Lambda_0^p(a,b)|
    \]
    and the Pisano set \(\chi(a,b)=\{K_p(a,b):p\text{ is an odd prime}\}\).
    
    Do there exist two distinct ordered pairs \((a_1,b_1),(a_2,b_2)\in\mathbb Z^2\), each different from \((0,0)\), such that \(\chi(a_1,b_1)=\chi(a_2,b_2)\)?

## Source or original work

    Jason D. Andoyo, (a,b)-Fibonacci-Legendre Cordial Graphs and k-Pisano-Legendre Primes, arXiv:2601.10561v1 (15 January 2026). Section 5, p. 23, Question 5.3.

## Definitions and assumptions

    The seeds \(a_1,b_1,a_2,b_2\) are integers. The ordered pairs satisfy \((a_1,b_1)\ne(a_2,b_2)\), \((a_1,b_1)\ne(0,0)\), and \((a_2,b_2)\ne(0,0)\).
