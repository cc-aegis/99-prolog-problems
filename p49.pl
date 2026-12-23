:- table gray/2.

gray(0, ['']) :- !.
gray(N, C) :-
  Prev is N - 1,
  gray(Prev, Base),
  prefixed(Base, Zeros, Ones),
  append(Zeros, Ones, C).

prefixed([], [], []) :- !.
prefixed([Head | Tail], [Zero | Zeros], [One | Ones]) :-
  string_concat("0", Head, Zero),
  string_concat("1", Head, One),
  prefixed(Tail, Zeros, Ones).
