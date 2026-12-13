:- use_module(library(arithmetic)).
:- arithmetic_function(gcd/2).

gcd(A, 0, A) :- !.
gcd(A, B, Result) :-
  C is mod(A, B),
  gcd(B, C, Result).
