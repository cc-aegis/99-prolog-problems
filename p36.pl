:- module(p36, [prime_factors_mult/2]).

:- use_module(p35).

rle([], []) :- !.
rle([X, X | Xs], [[X, CountPlusOne] | Results]) :-
  rle([X | Xs], [[X, Count] | Results]),
  CountPlusOne is Count + 1,
  !.
rle([X | Xs], [[X, 1] | Results]) :-
  rle(Xs, Results).

prime_factors_mult(N, Result) :-
  prime_factors(N, Factors),
  rle(Factors, Result).
