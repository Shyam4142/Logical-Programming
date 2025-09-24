% Shyam Venkatesan
% Homework 3

% 1) Exercise 11.3 (i), (ii)
X \== Y :- X == Y, !, fail.
_ \== _.

nonvar(X) :- var(X), !, fail.
nonvar(_).

% 3) N-Queens Problem
permutation([], []).
permutation(Xs, [Z | Zs]) :- select(Z, Xs, Ys), permutation(Ys, Zs).

range(N, N, [N]).
range(M, N, [M | Ns]) :- M < N, M1 is M + 1, range(M1, N, Ns).

attack(X, Xs) :- attack(X, 1, Xs).
attack(X, N, [Y|_]) :- X is Y + N; X is Y - N.
attack(X, N, [_|Ys]) :- N1 is N + 1, attack(X, N1, Ys).

safe([Q | Qs]) :- safe(Qs), \+ attack(Q, Qs).
safe([]).

n_queens(N, Qs) :- range(1, N, Ns), permutation(Ns, Qs), safe(Qs). % Command to Query

% 4) Cryptarithmetic Addition
append([], L, L).
append([H | T], L1, [H | L2]) :- append(T, L1, L2).

reverse([], []).
reverse([H | T], R) :- reverse(T, Tr), append(Tr, [H], R).

leading_zero([]).
leading_zero([H | _]) :- nonvar(H), H \= 0.

check_unique([]).
check_unique([H | T]) :- \+ member(H, T), check_unique(T).

solve_crypt(L1, L2, L3) :- reverse(L1, L1r), reverse(L2, L2r), reverse(L3, L3r), % Command to Query
    solve_crypt(L1r, L2r, L3r, 0, [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]),
    leading_zero(L1), leading_zero(L2), leading_zero(L3),
    check_unique(L1r), check_unique(L2r), check_unique(L3r).

solve_crypt([], [], [C], C, _).

solve_crypt([], [_ | Ys], [_ | Zs], C, N) :-
    solve_crypt([], Ys, Zs, C, N).

solve_crypt([_ | Xs], [], [_ | Zs], C, N) :-
    solve_crypt(Xs, [], Zs, C, N).

solve_crypt([X | Xs], [Y | Ys], [Z | Zs], C, N) :-
    (var(X) -> select(X, N, N1); N1 = N), 
    (var(Y) -> select(Y, N1, N2); N2 = N1), 
    (var(Z) -> Z is (X + Y + C) mod 10, C1 is (X + Y + C) // 10, select(Z, N2, N3); 
    Z is (X + Y + C) mod 10, C1 is (X + Y + C) // 10, N3 = N2),
    solve_crypt(Xs, Ys, Zs, C1, N3).

% 5) Exercise 14.1 (ii) - Stable Marriage Problem
man_pref(avraham, [chana, tamar, zvia, ruth, sarah]).
man_pref(binyamin, [zvia, chana, ruth, sarah, tamar]).
man_pref(chaim, [chana, ruth, tamar, sarah, zvia]).
man_pref(david, [zvia, ruth, chana, sarah, tamar]).
man_pref(elazar, [tamar, ruth, chana, zvia, sarah]).

woman_pref(zvia, [elazar, avraham, david, binyamin, chaim]).
woman_pref(chana, [david, elazar, binyamin, avraham, chaim]).
woman_pref(ruth, [avraham, david, binyamin, chaim, elazar]).
woman_pref(sarah, [chaim, binyamin, david, avraham, elazar]).
woman_pref(tamar, [david, binyamin, chaim, elazar, avraham]).

prefers(L, X, Y) :-
    nth0(IdX, L, X),
    nth0(IdY, L, Y),
    IdX < IdY.

pairs([], [], []).
pairs([M|Ms], [W|Ws], [(M, W) | P]) :- pairs(Ms, Ws, P).

stable(Marriages) :- \+ ( member((M1, W1), Marriages), member((M2, W2), Marriages),
         M1 \= M2,
         man_pref(M1, M1Prefs),
         woman_pref(W1, _),
         prefers(M1Prefs, W2, W1),
         woman_pref(W2, W2Prefs),
         prefers(W2Prefs, M1, M2)).

stable_marriage(Marriages) :- % Command to Query 
    findall(M, man_pref(M, _), Men),
    findall(W, woman_pref(W, _), Women),
    permutation(Women, WomenPerm),
    pairs(Men, WomenPerm, Marriages),
    stable(Marriages).

% 6) Blocks World
transform(State1, State2, Plan) :-
    transform([[State1, []]], State2, [], Plan).

transform([[State, Plan] | _], State2, _, Plan) :-
    State = State2, !.

transform([[State, Plan] | Tail], State2, Visited, FPlan) :-
    choose_action(Action, State, State2),
    update(Action, State, NState),
    \+ member(NState, Visited), 
    transform([[NState, [Action | Plan]] | Tail], State2, [NState | Visited], FPlan).

on(X, Y, State) :- member(on(X, Y), State).

clear(X, State) :- \+ member(on(_, X), State).

choose_action(Action, State1, State2) :-
    suggest(Action, State2),
    legal_action(Action, State1).

choose_action(Action, State1, _) :-
    legal_action(Action, State1).

legal_action(to_place(Block, Y, Place), State) :-
    on(Block, Y, State),
    clear(Block, State),
    place(Place),
    clear(Place, State).

legal_action(to_block(Block1, Y, Block2), State) :-
    on(Block1, Y, State),
    clear(Block1, State),
    block(Block2),
    Block1 \= Block2,
    clear(Block2, State).

suggest(to_place(X, _, Z), State) :-
    member(on(X, Z), State), place(Z).

suggest(to_block(X, _, Z), State) :-
    member(on(X, Z), State), block(Z).

update(to_place(X, Y, Z), State, State1) :-
    substitute(on(X, Y), on(X, Z), State, State1).

update(to_block(X, Y, Z), State, State1) :-
    substitute(on(X, Y), on(X, Z), State, State1).

substitute(_, _, [], []).

substitute(X, Y, [X | Xs], [Y | Ys]) :-
    substitute(X, Y, Xs, Ys).

substitute(X, Y, [Z | Xs], [Z | Ys]) :-
    X \= Z,
    substitute(X, Y, Xs, Ys).

block(a).
block(b).
block(c).
block(d).
block(e).
place(p).
place(q).
place(r).

initial_state(test, [on(b, a), on(a, p), on(c, q), on(e, d), on(d, r)]).
final_state(test, [on(e, d), on(d, p), on(b, q), on(a, c), on(c, r)]).

block_worlds(Name, Plan) :- % Command to Query ?-block_worlds(test, X).
    initial_state(Name, I),
    final_state(Name, F),
    transform(I, F, Plan).

% 7) Missionary Cannibal Problem
initial_state(state([m1, m2, m3, c1, c2, c3], [], left)).
final_state(state([], [m1, m2, m3, c1, c2, c3], right)).

possible_move(state(Left, Right, left), state(Left1, Right1, right)) :- 
    move(Left, Right, Left1, Right1).
possible_move(state(Left, Right, right), state(Left1, Right1, left)) :- 
    move(Right, Left, Right1, Left1).

count([], 0, 0).
count([m1 | T], MCount, CCount) :- count(T, MCount1, CCount), MCount is MCount1 + 1.
count([m2 | T], MCount, CCount) :- count(T, MCount1, CCount), MCount is MCount1 + 1.
count([m3 | T], MCount, CCount) :- count(T, MCount1, CCount), MCount is MCount1 + 1.
count([c1 | T], MCount, CCount) :- count(T, MCount, CCount1), CCount is CCount1 + 1.
count([c2 | T], MCount, CCount) :- count(T, MCount, CCount1), CCount is CCount1 + 1.
count([c3 | T], MCount, CCount) :- count(T, MCount, CCount1), CCount is CCount1 + 1.

safe_state(Left, Right) :- 
    count(Left, MCountL, CCountL),
    count(Right, MCountR, CCountR),
    MCountL >= CCountL, 
    MCountR >= CCountR.

move(Left, Right, NLeft, NRight) :- 
    select(Person1, Left, Left1), 
    select(Person2, Left1, Left2), 
    safe_state(Left2, Right), 
    safe_state(Left, Right),
    NLeft = Left2, 
    NRight = [Person1, Person2 | Right].

move(Left, Right, NLeft, NRight) :- 
    select(Person, Left, Left1), 
    safe_state(Left1, Right),
    safe_state(Left, Right),
    NLeft = Left1, 
    NRight = [Person | Right].

solve(State, [State]) :- 
    final_state(State).

solve(State, [State | Solution]) :- 
    possible_move(State, NState),
    solve(NState, Solution).

print_sol([_]).

print_sol([X, Y | Z]) :- 
    print_move(X, Y),
    print_sol([Y | Z]).

print_move(state(Left, _, left), state(Left1, _, right)) :- 
    subtract(Left, Left1, People),
    write('Move: '), 
    write(People),
    nl.

print_move(state(Left, _, right), state(Left1, _, left)) :- 
    subtract(Left1, Left, People),
    write('Move: '), 
    write(People),
    nl.

missionary_cannibal :- % Command to Query ?-missionary_cannibal.
    initial_state(State), 
    solve(State, Solution), 
    print_sol(Solution).