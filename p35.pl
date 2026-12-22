:- module(p35, [prime_factors/2]).

prime_factors(1, []) :- !.
prime_factors(N, [Head | Tail]) :-
  lowest_factor(N, Head, 2),
  N2 is N / Head,
  prime_factors(N2, Tail).

lowest_factor(N, K, K) :-
  mod(N, K) =:= 0,
  !.
lowest_factor(N, K, LowerBound) :-
  NextLowerBound is LowerBound + 1,
  lowest_factor(N, K, NextLowerBound).
