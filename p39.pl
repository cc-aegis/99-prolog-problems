:- module(p39, [primes_in_range/3]).

:- use_module(p31).

primes_in_range(LowerBound, UpperBound, []) :-
  LowerBound > UpperBound,
  !.
primes_in_range(LowerBound, UpperBound, [LowerBound | Primes]) :-
  is_prime(LowerBound),
  NextLowerBound is LowerBound + 1,
  primes_in_range(NextLowerBound, UpperBound, Primes),
  !.
primes_in_range(LowerBound, UpperBound, Primes) :-
  NextLowerBound is LowerBound + 1,
  primes_in_range(NextLowerBound, UpperBound, Primes).
