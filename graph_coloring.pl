% <--- A: Graph Coloring Problem (?- color(Node, Color).) --->

node(1). 
node(2). 
node(3). 

edge(1, 2).
edge(1, 3).
edge(2, 3).

color(red).
color(green).
color(blue).

% ELON (Generates new color for each vertex)
color(N, C) :- node(N), color(C), not -color(N, C).
-color(N, C) :- node(N), color(C2), C \= C2, color(N, C2).

% OLON (removes worlds where same color neighbors)
:- edge(X, Y), color(X, C), color(Y, C).

#show color/2.
?- color(Node, Color).