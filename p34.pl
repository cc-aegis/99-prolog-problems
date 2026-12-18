:- use_module(library(arithmetic)).
:- arithmetic_function(totient_phi/1).

totient_phi(1, 1) :- !.
totient_phi(M, Result) :-
  count_coprimes(1, M, Result).

count_coprimes(M, M, 0) :- !.
count_coprimes(Ctr, M, Result) :-
  1 =:= gcd(Ctr, M),
  Next is Ctr + 1,
  count_coprimes(Next, M, Intermediate),
  Result is Intermediate + 1,
  !.
count_coprimes(Ctr, M, Result) :-
  Next is Ctr + 1,
  count_coprimes(Next, M, Result).
