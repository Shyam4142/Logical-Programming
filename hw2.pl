% Shyam Venkatesan
% Homework 2

% 3.2.1 (ii)
adjacent(X, Y, [X, Y | _]).
adjacent(X, Y, [_ | Xs]) :- adjacent(X, Y, Xs).

last(X, [X]).
last(X, [_ | Xs]) :- last(X, Xs).

% 3.2.1 (iii)
double([], []).
double([X | Xs], [X, X | Ys]) :- double(Xs, Ys).

% 3.3.1 (i)
substitute(_, _, [], []).
substitute(X, Y, [X | L1], [Y | L2]) :- substitute(X, Y, L1, L2).
substitute(X, Y, [Z | L1], [Z | L2]) :- X \= Z, substitute(X, Y, L1, L2).

% 3.3.1 (iii)
member(X, [X | _]).
member(X, [Y | Ys]) :- X \= Y, member(X, Ys).

no_doubles([], []).
no_doubles([X | L1], L2) :- member(X, L1), no_doubles(L1, L2).
no_doubles([X | L1], [X | L2]) :- no_doubles(L1, L2).

% 3.3.1 (v)
merge([], L, L).
merge(L, [], L).
merge([X | Xs], [Y | Ys], [X | Zs]) :- X =< Y, merge(Xs, [Y | Ys], Zs).
merge([X | Xs], [Y | Ys], [Y | Zs]) :- X > Y, merge([X | Xs], Ys, Zs).

split([], [], []).
split([X], [X], []).
split([X, Y | Ls], [X | Xs], [Y | Ys]) :- split(Ls, Xs, Ys).

merge_sort([], []).
merge_sort([X], [X]).
merge_sort(L, LSorted) :- split(L, LL, LR),
    merge_sort(LL, LLSorted),
    merge_sort(LR, LRSorted),
    merge(LLSorted, LRSorted, LSorted).

% Question 3: Sumtree & Delete
nat(0).
nat(s(N)) :- nat(N).

plus(0, M, M) :- nat(M).
plus(s(N), M, s(R)) :- plus(N, M, R).

% Sumtree
sumtree(nil, 0).
sumtree(tree(E, L, R), Sum) :-
    sumtree(L, LSum),
    sumtree(R, RSum),
    plus(E, LSum, TSum),
    plus(TSum, RSum, Sum).

successor(tree(E, nil, _), E).
successor(tree(_, L, _), M) :- successor(L, M).

% Delete
delete(_, nil, nil).
delete(E1, tree(E2, L1, R), tree(E2, L2, R)) :-
    E1 < E2,
    delete(E1, L1, L2).
delete(E1, tree(E2, L, R1), tree(E2, L, R2)) :-
    E1 > E2,
    delete(E1, R1, R2).
delete(E, tree(E, nil, nil), nil).
delete(E, tree(E, L, nil), L).
delete(E, tree(E, nil, R), R).
delete(E, tree(E, L, R1), tree(S, L, R2)) :-
    successor(R1, S),  
    delete(S, R1, R2).

% 8.3.1 (i)
triangle(N, T) :- triangle_iterator(N, 0, T).
triangle_iterator(0, M, M).
triangle_iterator(N, M, T) :- N > 0,
    N1 is N - 1,
    M1 is M + N,
    triangle_iterator(N1, M1, T).

% 8.3.1 (iii)
between_descending(I, J, J) :- J >= I.
between_descending(I, J, K) :- J > I, 
    J1 is J - 1, 
    between_descending(I, J1, K).

% 8.3.1 (vi)
minlist([X | Xs], M) :- minlist(Xs, X, M).
minlist([], M, M).
minlist([X | Xs], Y, M) :- minimum(X, Y, Y1), minlist(Xs, Y1, M).

minimum(X, Y, Y) :- X >= Y.
minimum(X, Y, X) :- X < Y.

% 8.3.1 (vii)
len(Xs, N) :- len_iterative(Xs, 0, N).
len_iterative([_ | Xs], M, N) :- M1 is M + 1, 
    len_iterative(Xs, M1, N).
len_iterative([], M, M).