:- module(p40, [goldbach/2]).

:- use_module(p39).

goldbach(N, [X, Y]) :-
  primes_in_range(2, N, Primes),
  member(X, Primes),
  Y is N - X,
  member(Y, Primes).
