% Question 1 (Do #show dangerous/1 - only apollo is dangerous)
lion(apollo).
lion(helios).
baby(helios).

dangerous(X) :- lion(X), not ab_dangerous(X).
ab_dangerous(X) :- baby(X).
ab_dangerous(X) :- not_dangerous(X).

% Part A (Only apollo is dangerous)
lion(mercury).
baby(mercury).

% Part B (None are dangerous)
not_dangerous(apollo).

% Question 3
citizen(john).
citizen(miriam).
citizen(caleb).
diplomat(miriam).
lives(john, italy).

% Part A (No Complete List - do #show lives_us/1 - no conclusions)
lives_elsewhere(X) :- lives(X, Y), Y != usa.
unknown_diplomat(X) :- citizen(X), not diplomat(X).
lives_us(X) :- citizen(X), not diplomat(X), not lives_elsewhere(X), not unknown_diplomat(X).

% Part B (Complete List - do #show lives_us2/1 - concludes for Caleb)
lives_us2(X) :- citizen(X), not diplomat(X); not lives_elsewhere(X).

% Part C (Cancellation Axiom - do #show lives_us2/1 - concludes for Calab)
ab_lives_us(X) :- diplomat(X).
ab_lives_us(X) :- lives_elsewhere(X).
lives_us3(X) :- citizen(X), not ab_lives_us(X).

% Question 5 (Do #show daniela_studies/1)
field(mathematics).
field(science).

studies(mathematics, pure_ideas).
studies(science, natural_world).
studies(mathematics, our_place).
studies(science, our_place).

studies(daniela, mathematics).
studies(daniela, science).

:- studies(X, pure_ideas), studies(X, natural_world), field(X).

studies(X, Y) :- studies(X, Z), studies(Z, Y).
daniela_studies(X) :- studies(daniela, X).

% Question 7 (Do #show -can_graduate/1 and #show can_graduate/1)
student(john).
student(mary).
course(math).
course(graphs).
took(john, math).
took(john, graphs).
took(mary, graphs).

missing_course(X, Y) :- student(X), course(Y), not took(X, Y).
can_graduate(X) :- student(X), not missing_course(X, _).
-can_graduate(X) :- student(X), not can_graduate(X).

% Question 9  (Do #show works/1 and #show broken/1 - mo broken but jake works)
isa(selmer_mark_vi, saxophone).
isa(jake, selmer_mark_vi).
isa(mo, selmer_mark_vi).
isa(Sax, saxophone) :- isa(Sax, M), isa(M, saxophone).

part_of(high_d_key, saxophone).
part_of(spring, high_d_key).
work(spring).

has_part(Sax, Part) :- isa(Sax, T), part_of(Part, T).
has_part(Sax, Part) :- has_part(Sax, M), part_of(Part, M).

broken_part(Sax, Part) :- ab_broken_part(Sax, Part).
-broken_part(Sax, Part) :- has_part(Sax, Part), not broken_part(Sax, Part).

broken(Sax) :- has_part(Sax, Part), work(Part), broken_part(Sax, Part).
works(Sax) :- isa(Sax, M), isa(M, saxophone), not broken(Sax).

ab_broken_part(mo, spring).