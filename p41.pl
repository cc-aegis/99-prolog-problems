:- use_module(p40).

goldbach_list(Lower, Upper) :-
  Lower > Upper,
  !.
goldbach_list(Lower, Upper) :-
  Lower < 4,
  goldbach_list(4, Upper),
  !.
goldbach_list(Lower, Upper) :-
  mod(Lower, 2) =:= 1,
  NextLower is Lower + 1,
  goldbach_list(NextLower, Upper),
  !.
goldbach_list(Lower, Upper) :-
  goldbach(Lower, [X, Y]),
  format('~d = ~d + ~d~n', [Lower, X, Y]),
  NextLower is Lower + 2,
  goldbach_list(NextLower, Upper).

goldbach_list(Lower, Upper, _) :-
  Lower > Upper,
  !.
goldbach_list(Lower, Upper, Min) :-
  Lower < 4,
  goldbach_list(4, Upper, Min),
  !.
goldbach_list(Lower, Upper, Min) :-
  mod(Lower, 2) =:= 1,
  NextLower is Lower + 1,
  goldbach_list(NextLower, Upper, Min),
  !.
goldbach_list(Lower, Upper, Min) :-
  goldbach(Lower, [X, Y]),
  (X > Min -> format('~d = ~d + ~d~n', [Lower, X, Y]); true),
  NextLower is Lower + 2,
  goldbach_list(NextLower, Upper, Min).
