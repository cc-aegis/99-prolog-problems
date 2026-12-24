:- use_module(p56).

construct(L, R) :-
  reverse(L, LRev),
  construct_rev(LRev, R).

construct_rev([], nil) :- !.
construct_rev([Head | Tail], Result) :-
  construct_rev(Tail, Intermediate),
  add(Intermediate, Head, Result).

add(nil, Element, t(Element, nil, nil)) :- !.
add(t(Cmp, Lhs, Rhs), Element, t(Cmp, Lhs2, Rhs)) :-
  Element < Cmp,
  add(Lhs, Element, Lhs2),
  !.
add(t(Cmp, Lhs, Rhs), Element, t(Cmp, Lhs, Rhs2)) :-
  Element > Cmp,
  add(Rhs, Element, Rhs2).

test_symmetric(L) :-
  construct(L, T),
  symmetric(T).
