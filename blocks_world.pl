% <--- B: Block's World Problem (?- blocks_world(Timesteps).) - Takes 30s --->
block(a).
block(b).
block(c).

place(p).
place(q).
place(r).

location(B) :- block(B).
location(P) :- place(P).

% HW4 setup doesn't work (takes up too much RAM)
start(a, b).
start(b, p).
start(c, r).

goal(a, b).
goal(b, c).
goal(c, r).

% ELON (Generates new location for each block)
on(B, L, T) :-
    block(B),
    location(L),
    T #>= 0,
    not negon(B, L, T).
negon(B, L, T) :-
    block(B),
    location(L),
    T #>= 0,
    not on(B, L, T).

% OLON (removes worlds where same block at different locations)
move(B, L, T) :-
    block(B),
    location(L),
    T #> 0,
    not negmove(B, L, T).
negmove(B, L, T) :-
    block(B),
    location(L),
    T #> 0,
    not move(B, L, T).

save_world(T, B) :-
    T1 #= T - 1,
    not -assert(T, T1, B),
    not block_check(T).

-assert(0, _, _) :-
    start(B, L),
    negon(B, L, 0).

-assert(T, T1, B) :-
    T #> 0,
    block(B1),
    B1 \= B,
    on(B1, L, T1),
    negon(B1, L, T).

make_move(B, L, T) :-
    move(B, L, T),
    on(B, L, T),
    not move_check(B, L, T).

move_check(B, L, T) :-
    block(B1),
    location(L1),
    B \= B1,
    move(B1, L1, T).
move_check(B, L, T) :-
    block(B1),
    location(L1),
    L \= L1,
    move(B1, L1, T).

block_check(T) :-
    block(B),
    location(L),
    on(B, L, T),
    location(L1),
    L \= L1,
    on(B, L1, T).

invalid_block(T) :-
    goal(B, L),
    not on(B, L, T).

generate_move(B, L, T) :-
    goal(B, L),
    clear(B, T),
    clear(L, T).
generate_move(B, L, T) :-
    block(B),
    location(L),
    B \= L,
    clear(B, T),
    clear(L, T).

clear(L, T) :-
    not block_on_top(L, T).

block_on_top(L, T) :-
    block(B),
    on(B, L, T).

unique_state(T) :-
    unique_state(0, T).

unique_state(T, T).
unique_state(T1, T) :-
    T1 #< T,
    different_location(T1, T),
    T2 #= T1 + 1,
    unique_state(T2, T).

different_location(T1, T2) :-
    block(B),
    on(B, L1, T1),
    on(B, L2, T2),
    L1 \= L2.

blocks_world(T) :-
    save_world(0, none),
    blocks_world(0, T).

blocks_world(T, T) :-
    not invalid_block(T).
blocks_world(T, End) :-
    T1 #= T + 1,
    invalid_block(T),
    generate_move(B, L, T),
    make_move(B, L, T1),
    save_world(T1, B),
    unique_state(T1),
    blocks_world(T1, End).

#show move/3.
?- blocks_world(Timesteps).