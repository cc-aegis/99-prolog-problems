:- use_module(p36).

:- use_module(library(arithmetic)).
:- arithmetic_function(phi/1).

phi(M, Result) :-
  prime_factors_mult(M, Factors),
  phi_from_factors(Factors, Result).

phi_from_factors([], 1) :- !.
phi_from_factors([[P, M] | Tail], Result) :-
  phi_from_factors(Tail, PartResult),
  Result is (P - 1) * P ** (M - 1) * PartResult.
