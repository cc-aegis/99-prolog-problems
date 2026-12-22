:- module(p31, [is_prime/1]).

is_prime(N) :-
  1 < N,
  \+ divisor_in_range(N, 2, floor(sqrt(N))).

divisor_in_range(_, LowerLimit, UpperLimit) :-
  LowerLimit > UpperLimit,
  !,
  fail.
divisor_in_range(Dividend, LowerLimit, _) :-
  mod(Dividend, LowerLimit) =:= 0.
divisor_in_range(Dividend, LowerLimit, UpperLimit) :-
  divisor_in_range(Dividend, LowerLimit + 1, UpperLimit).
