:- use_module(p46).

:- op(2, yfx, and).
:- op(4, yfx, or).
:- op(2, yfx, nand).
:- op(4, yfx, nor).
:- op(3, yfx, xor).
:- op(6, xfy, impl).
:- op(5, yfx, equ).

not(X) :- \+ X.

:- op(1, fy, not).
