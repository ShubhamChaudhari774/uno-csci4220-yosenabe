% Possible horizontal movements
possible(X,Y,X,YY) :- number(X,Y,N), area(X,YY,A), Y != YY.

% Possible vertical movements
possible(X,Y,XX,Y) :- number(X,Y,N), area(XX,Y,A), X != XX.

% Each number must have exactly one target
{ target(X,Y,XX,YY) : possible(X,Y,XX,YY) } = 1 :- number(X,Y,N).

% Identify each gray area
region(A) :- area(X,Y,A).

% Identify areas receiving at least one number
occupied(A) :- target(X,Y,XX,YY), area(XX,YY,A).

% Every gray area must receive at least one number
:- region(A), not occupied(A).

% Path in the positive Y direction
path(X,Y,X,C) :- target(X,Y,X,YY), cell(X,C), Y <= C, C <= YY.

% Path in the negative Y direction
path(X,Y,X,C) :- target(X,Y,X,YY), cell(X,C), YY <= C, C <= Y.

% Path in the positive X direction
path(X,Y,C,Y) :- target(X,Y,XX,Y), cell(C,Y), X <= C, C <= XX.

% Path in the negative X direction
path(X,Y,C,Y) :- target(X,Y,XX,Y), cell(C,Y), XX <= C, C <= X.

% Paths of different numbers cannot share a cell
:- path(X1,Y1,U,V), path(X2,Y2,U,V), (X1,Y1) != (X2,Y2).

% The sum of numbers in each area must match its goal
:- goal(A,G), #sum { N,X,Y : number(X,Y,N), target(X,Y,XX,YY), area(XX,YY,A) } != G.

#show target/4.