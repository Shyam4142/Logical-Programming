:- use_module(library(clpfd)).

% Problem 1: N-Queens ?- queens([A, B, C, D]).
queens(List) :-
    length(List, Len),
	List ins 1 .. Len,	
	all_different(List),
    safe(List),
    labeling([ffc], List).


notattack(X, Xs) :- notattack(X, Xs, 1).
notattack(_, [], _).
notattack(X, [Y | Ys], N) :- X #\= Y, 
			 X #\= Y - N, 
			 X #\= Y + N,
			 N1 is N + 1,
			 notattack(X, Ys, N1).

safe([]).
safe([F | T]) :- notattack(F, T), safe(T).

% Problem 2: Solve Cryptarithmetic Addition ?- solve_crypt([S,E,N,D], [M,O,R,E], [M,O,N,E,Y]).
solve_crypt(L1, L2, L3) :-
    append([L1, L2, L3], L),
    sort(L, Ls),
    Ls ins 0 .. 9,
    all_different(Ls),
    L1 = [H1 | _], L2 = [H2 | _], L3 = [H3 | _],
    H1 #\= 0,  H2 #\= 0,  H3 #\= 0,
    sum_powers(L1, N1), sum_powers(L2, N2), sum_powers(L3, N3),
    N1 + N2 #= N3,
    labeling([ffc], Ls).

sum_powers([], 0).
sum_powers([H | T], N1) :-
    sum_powers(T, N2),
    length(T, Len),
    N1 = H * 10^Len + N2.
    
% Problem 3: Zebra Puzzle ?- zebra(ZebraOwner, WaterDrinker).
zebra(ZebraOwner, WaterDrinker) :-
    Colors = [Red, Green, Ivory, Yellow, Blue],
    Nationalities = [Englishman, Spaniard, Ukrainian, Norwegian, Japanese],
    Pets = [Dog, Snails, Fox, Horse, Zebra],
    Drinks = [Coffee, Tea, Milk, OrangeJuice, Water],
    Cigarettes = [Winston, Kools, Chesterfields, LuckyStrike, Parliaments],
    Vals = [Red, Green, Ivory, Yellow, Blue, 
           Englishman, Spaniard, Ukrainian, Norwegian, Japanese,
           Dog, Snails, Fox, Horse, Zebra,
           Coffee, Tea, Milk, OrangeJuice, Water,
           Winston, Kools, Chesterfields, LuckyStrike, Parliaments],
    Vals ins 1 .. 5,
    all_different(Nationalities), all_different(Colors), all_different(Pets),
    all_different(Drinks), all_different(Cigarettes),
    Englishman #= Red, 
    Spaniard #= Dog,
    Coffee #= Green,
    Ukrainian #= Tea,
    Green #= Ivory + 1,
    Winston #= Snails,
    Kools #= Yellow,
    Milk #= 3,
    Norwegian #= 1,
    (Chesterfields #= Fox + 1) #\/ (Chesterfields #= Fox - 1),
    (Kools #= Horse + 1) #\/ (Kools #= Horse - 1),
    LuckyStrike #= OrangeJuice,
    Japanese #= Parliaments,
    (Norwegian #= Blue + 1) #\/ (Norwegian #= Blue - 1),
    labeling([ffc], Vals),
	Names = [englishman, spaniard, ukrainian, norwegian, japanese],
	nth1(Idx1, Nationalities, Zebra), nth1(Idx1, Names, ZebraOwner),
    nth1(Idx2, Nationalities, Water), nth1(Idx2, Names, WaterDrinker).

% Problem 4: Sudoku Puzzle ?- sudoku. (change input.txt)
sudoku :- 
    read_file(Terms),
    build_grid(Grid),
    apply_terms(Grid, Terms),
    solve_sudoku(Grid),
    print_grid(Grid).

read_file(Terms) :-
    open('input.txt', read, Stream),
    read_terms(Stream, Terms),
    close(Stream).

read_terms(Stream, []) :- 
    read(Stream, Term),
    Term == end_of_file.

read_terms(Stream, [Term | Rest]) :-
    read(Stream, Term),
    Term \= end_of_file,
    read_terms(Stream, Rest).

build_grid([R1, R2, R3, R4, R5, R6, R7, R8, R9]) :-
    length(R1, 9), R1 ins 1..9,
    length(R2, 9), R2 ins 1..9,
    length(R3, 9), R3 ins 1..9,
    length(R4, 9), R4 ins 1..9,
    length(R5, 9), R5 ins 1..9,
    length(R6, 9), R6 ins 1..9,
    length(R7, 9), R7 ins 1..9,
    length(R8, 9), R8 ins 1..9,
    length(R9, 9), R9 ins 1..9.

apply_terms(_, []).
apply_terms(Grid, [f(X, Y, Z) | Rest]) :-
    nth1(Y, Grid, Row),
    nth1(X, Row, Z),
    apply_terms(Grid, Rest).

solve_sudoku(Grid) :-
    valid_rows(Grid),
    valid_cols(Grid),
    valid_blocks(Grid),
    append(Grid, Squares),
    label(Squares).

valid_rows([]).
valid_rows([Row | Rest]) :-
    all_different(Row),
    valid_rows(Rest).

col([], _, []).
col([Row | Rest], N, [Square | Squares]) :-
    nth1(N, Row, Square),
    col(Rest, N, Squares).

valid_cols(Grid) :- 
    col(Grid, 1, C1), all_different(C1),
    col(Grid, 2, C2), all_different(C2),
    col(Grid, 3, C3), all_different(C3),
    col(Grid, 4, C4), all_different(C4),
    col(Grid, 5, C5), all_different(C5),
    col(Grid, 6, C6), all_different(C6),
    col(Grid, 7, C7), all_different(C7),
    col(Grid, 8, C8), all_different(C8),
    col(Grid, 9, C9), all_different(C9).

blocks([], [], []).
blocks([A1,A2,A3|As], [B1,B2,B3|Bs], [C1,C2,C3|Cs]) :-
    all_different([A1,A2,A3,B1,B2,B3,C1,C2,C3]),
    blocks(As, Bs, Cs).

valid_blocks([]).
valid_blocks([R1,R2,R3 | Rest]) :-
    blocks(R1, R2, R3),
    valid_blocks(Rest).

print_grid([]).
print_grid([Row | Rest]) :-
    write(Row), nl,
    print_grid(Rest).