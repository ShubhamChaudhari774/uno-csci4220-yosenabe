% Possible horizontal movements
possible(X,Y,X,YY) :- number(X,Y,N), area(X,YY,A), Y != YY.

% Possible vertical movements
possible(X,Y,XX,Y) :- number(X,Y,N), area(XX,Y,A), X != XX.

% Each number must have exactly one target
{ target(X,Y,XX,YY) : possible(X,Y,XX,YY) } = 1 :- number(X,Y,N).

#show target/4.