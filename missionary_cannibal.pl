% <--- C: Missionary Caninibal Problem (?- missionary_cannibal(3, 3, End).) - Takes 40s --->
missionary_cannibal(M, C, End) :-
    M #>= 0,
    C #>= 0,
    Initial = state(M,C,1),
    state(Initial, 0),
    mc_algorithm(M, C, Initial, 0, End).

mc_algorithm(_, _, state(0,0,0), End, End).
mc_algorithm(M, C, State, T, End) :-
    State \= state(0,0,0),
    State = state(_,_,B),
    T1 #= T + 1,
    generate_action(Action),
    action(Action, T1),
    apply_action(B, State, Action, Next),
    legal_state(M, C, Next),
    unique_state(Next, T1),
    state(Next, T1),
    mc_algorithm(M, C, Next, T1, End).

generate_action(state(1,0,1)).
generate_action(state(2,0,1)).
generate_action(state(0,1,1)).
generate_action(state(0,2,1)).
generate_action(state(1,1,1)).

% OLON (generates different states and actions with the boat)
state(state(M,C,B), T) :- not negstate(state(M,C,B), T).
negstate(state(M,C,B), T) :- not state(state(M,C,B), T).

action(state(M,C,B), T) :- not negaction(state(M,C,B), T).
negaction(state(M,C,B), T) :- not action(state(M,C,B), T).

add_states(state(AMs, ACs, ABoat), state(BMs, BCs, BBoat), state(CMs, CCs, CBoat)) :-
    CMs #= AMs + BMs,
    CCs #= ACs + BCs,
    CBoat #= ABoat + BBoat.

sub_states(state(AMs, ACs, ABoat), state(BMs, BCs, BBoat), state(CMs, CCs, CBoat)) :-
    CMs #= AMs - BMs,
    CCs #= ACs - BCs,
    CBoat #= ABoat - BBoat.

apply_action(0, State, Action, NextState) :-
    add_states(State, Action, NextState).
apply_action(1, State, Action, NextState) :-
    sub_states(State, Action, NextState).

legal_state(M, C, state(MLeft, CLeft, _)) :-
    MLeft #>= 0,
    CLeft #>= 0,
    MLeft #=< M,
    CLeft #=< C,
    left_side(MLeft, CLeft),
    right_side(M, C, MLeft, CLeft).

left_side(0, CLeft).
left_side(MLeft, CLeft) :-
    MLeft #<> 0,
    MLeft #>= CLeft.

right_side(M, C, MLeft, CLeft) :-
    MRight #= M - MLeft,
    MRight #= 0.
right_side(M, C, MLeft, CLeft) :-
    MRight #= M - MLeft,
    MRight #<> 0,
    CRight #= C - CLeft,
    MRight #>= CRight.

unique_state(State, T) :- unique_state(State, 0, T).
unique_state(_, T, T).
unique_state(State, T1, T) :-
    T1 #< T,
    not state(State, T1),
    T2 #= T1 + 1,
    unique_state(State, T2, T).

% OLON (removes worlds where cannibals outnumber missionaries)
:- state(state(M,C,B), T), M1 #<> M, C1 #>= 0, B1 #>= 0, state(state(M1,C1,B1), T).
:- state(state(M,C,B), T), C1 #<> C, B1 #>= 0, state(state(M,C1,B1), T).
:- state(state(M,C,B), T), B1 #<> B, state(state(M,C,B1), T).

:- action(state(M,C,B), T), M1 #<> M, C1 #>= 0, B1 #>= 0, action(state(M1,C1,B1), T).
:- action(state(M,C,B), T), C1 #<> C, B1 #>= 0, action(state(M,C1,B1), T).
:- action(state(M,C,B), T), B1 #<> B, action(state(M,C,B1), T).

#show state/2.
#show action/2.
?- missionary_cannibal(3, 3, End).