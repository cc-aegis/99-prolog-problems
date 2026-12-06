drop(List, Nth, Result) :-
  append(Prefix, Rest, List),
  length(Prefix, Nth),
  drop_last(Prefix, PrefixDropped),
  drop(Rest, Nth, RestDropped),
  append(PrefixDropped, RestDropped, Result),
  !.
drop(Rem, _, Rem).

drop_last([], []).
drop_last([_], []).
drop_last([H | T], [H | T2]) :-
  drop_last(T, T2).
