istree(nil).
istree(t(_, Lhs, Rhs)) :-
    istree(Lhs),
    istree(Rhs).
