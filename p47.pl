:- module(p47, [
  op(2, yfx, and),
  op(4, yfx, or),
  op(2, yfx, nand),
  op(4, yfx, nor),
  op(3, yfx, xor),
  op(6, xfy, impl),
  op(5, yfx, equ),
  op(1, fy, not),
  and/2, or/2, nand/2, nor/2, impl/2, equ/2, not/1,
  (table)/3
]).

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
