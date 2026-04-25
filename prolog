%Calculator program

calculator(N1, N2, '+', R) :- R is N1 + N2.
calculator(N1, N2, '-', R) :- R is N1 - N2.
calculator(N1, N2, '*', R) :- R is N1 * N2.
calculator(N1, N2, '/', R) :- N2 =\= 0, R is N1 / N2.
calculator(N1, N2, '%', R) :- N2 =\= 0, R is N1 mod N2.

run :-
    write('Enter N1: '),
    read(N1),
    write('Enter N2: '),
    read(N2),
    write('Enter operator (+, -, *, / , %): '),
    read(Op),
    % Ensure the operator is matched correctly
    (calculator(N1, N2, Op, Result) ->
        format('Result = ~w~n', [Result])
    ;
        write('Calculation failed :-  n2=0.'), nl
    ).

Output:

10 ?- run.
Enter N1: 5.
Enter N2: |: 6.
Enter operator (+, -, *, /): |: '*'.
Result = 30
true.

10 ?- run.
Enter N1: 4.
Enter N2: |: 8.
Enter operator (+, -, *, /): |: '-'.
Result = -4
true.

10 ?- run.
Enter N1: 9.
Enter N2: |: 3.
Enter operator (+, -, *, /): |: '/'.
Result = 3
true.

10 ?- run.
Enter N1: 6.
Enter N2: |: 0.
Enter operator (+, -, *, /): |: '/'.
Calculation failed.
true.

11 ?- run.
Enter N1: 9.
Enter N2: |: 4.
Enter operator (+, -, *, / , %): |: '%'.
Result = 1
true.


%Set operations


% --- Member ---
member(X, [X|_]).
member(X, [_|T]) :- member(X, T).


% --- Union ---
union([], L, L).
union([H|T], L, R) :- member(H, L), !, union(T, L, R).
union([H|T], L, [H|R]) :- union(T, L, R).


% --- Subset ---
subset([], _).
subset([H|T], L) :- member(H, L), subset(T, L).


% --- Intersection ---
intersection([], _, []).
intersection([H|T], L, [H|R]) :- member(H, L), !, intersection(T, L, R).
intersection([_|T], L, R)     :- intersection(T, L, R).


% --- Difference (A - B) ---
difference([], _, []).
difference([H|T], L, R)    :- member(H, L), !, difference(T, L, R).
difference([H|T], L, [H|R]):- difference(T, L, R).


% --- Cardinality (length of set) ---
cardinality([], 0).
cardinality([_|T], N) :-
    cardinality(T, N1),
    N is N1 + 1.


% --- Is Equivalent (two sets have same elements) ---
is_equivalent(A, B) :-
    subset(A, B),
    subset(B, A).
% ============================================================
% RUN MENU FOR SET OPERATIONS
% ============================================================

run_sets :-
    write('=== SET OPERATIONS MENU ==='), nl,
    write('1. Member'), nl,
    write('2. Union'), nl,
    write('3. Subset'), nl,
    write('4. Intersection'), nl,
    write('5. Difference'), nl,
    write('6. Cardinality'), nl,
    write('7. Is Equivalent'), nl,
    write('Enter choice (1-7): '),
    read(Choice),
    run_choice(Choice).

% --- Choice 1: Member ---
run_choice(1) :-
    write('Enter element (e.g. 3): '), read(X),
    write('Enter list (e.g. [1,2,3]): '), read(L),
    (member(X, L) ->
        write('Yes! Element IS a member.'), nl
    ;
        write('No! Element is NOT a member.'), nl
    ).

% --- Choice 2: Union ---
run_choice(2) :-
    write('Enter list 1 (e.g. [1,2,3]): '), read(L1),
    write('Enter list 2 (e.g. [2,3,4]): '), read(L2),
    union(L1, L2, Result),
    write('Union = '), write(Result), nl.

% --- Choice 3: Subset ---
run_choice(3) :-
    write('Enter smaller list (e.g. [1,2]): '), read(L1),
    write('Enter bigger list (e.g. [1,2,3]): '), read(L2),
    (subset(L1, L2) ->
        write('Yes! It IS a subset.'), nl
    ;
        write('No! It is NOT a subset.'), nl
    ).

% --- Choice 4: Intersection ---
run_choice(4) :-
    write('Enter list 1 (e.g. [1,2,3]): '), read(L1),
    write('Enter list 2 (e.g. [2,3,4]): '), read(L2),
    intersection(L1, L2, Result),
    write('Intersection = '), write(Result), nl.

% --- Choice 5: Difference ---
run_choice(5) :-
    write('Enter list 1 (e.g. [1,2,3]): '), read(L1),
    write('Enter list 2 (e.g. [2,3,4]): '), read(L2),
    difference(L1, L2, Result),
    write('Difference = '), write(Result), nl.

% --- Choice 6: Cardinality ---
run_choice(6) :-
    write('Enter list (e.g. [1,2,3]): '), read(L),
    cardinality(L, N),
    write('Cardinality = '), write(N), nl.

% --- Choice 7: Is Equivalent ---
run_choice(7) :-
    write('Enter list 1 (e.g. [1,2,3]): '), read(L1),
    write('Enter list 2 (e.g. [3,1,2]): '), read(L2),
    (is_equivalent(L1, L2) ->
        write('Yes! Sets ARE equivalent.'), nl
    ;
        write('No! Sets are NOT equivalent.'), nl
    ).

% --- Invalid choice ---
run_choice(_) :-
    write('Invalid choice! Please enter 1-7.'), nl.


Output:


15 ?- run_sets.
=== SET OPERATIONS MENU ===
1. Member
2. Union
3. Subset
4. Intersection
5. Difference
6. Cardinality
7. Is Equivalent
Enter choice (1-7): 1
.
Enter element (e.g. 3): |: 6
.
Enter list (e.g. [1,2,3]): |: [1,2,3,4,5,6,7].
Yes! Element IS a member.
true .

15 ?- run_sets.
=== SET OPERATIONS MENU ===
1. Member
2. Union
3. Subset
4. Intersection
5. Difference
6. Cardinality
7. Is Equivalent
Enter choice (1-7): 2
.
Enter list 1 (e.g. [1,2,3]): |: [1,2,5].
Enter list 2 (e.g. [2,3,4]): |: [3,4,7].
Union = [1,2,5,3,4,7]
true .

15 ?- run_sets.
=== SET OPERATIONS MENU ===
1. Member
2. Union
3. Subset
4. Intersection
5. Difference
6. Cardinality
7. Is Equivalent
Enter choice (1-7): 3
.
Enter smaller list (e.g. [1,2]): |: [1,4].
Enter bigger list (e.g. [1,2,3]): |: [1,2,3,4,5,6,7].
Yes! It IS a subset.
true .

15 ?- run_sets.
=== SET OPERATIONS MENU ===
1. Member
2. Union
3. Subset
4. Intersection
5. Difference
6. Cardinality
7. Is Equivalent
Enter choice (1-7): 3
.
Enter smaller list (e.g. [1,2]): |: [1,5].
Enter bigger list (e.g. [1,2,3]): |: [1,2,3,4].
No! It is NOT a subset.
true .

15 ?- run_sets.
=== SET OPERATIONS MENU ===
1. Member
2. Union
3. Subset
4. Intersection
5. Difference
6. Cardinality
7. Is Equivalent
Enter choice (1-7): 4.
Enter list 1 (e.g. [1,2,3]): |: [1,2,3,4].
Enter list 2 (e.g. [2,3,4]): |: [1,5].
Intersection = [1]
true .

15 ?- run_sets.
=== SET OPERATIONS MENU ===
1. Member
2. Union
3. Subset
4. Intersection
5. Difference
6. Cardinality
7. Is Equivalent
Enter choice (1-7): 5.
Enter list 1 (e.g. [1,2,3]): |: [1,2,3,4].
Enter list 2 (e.g. [2,3,4]): |: [2,3,7,8].
Difference = [1,4]
true .

15 ?- run_sets.
=== SET OPERATIONS MENU ===
1. Member
2. Union
3. Subset
4. Intersection
5. Difference
6. Cardinality
7. Is Equivalent
Enter choice (1-7): 6.
Enter list (e.g. [1,2,3]): |: [1,2,5,6].
Cardinality = 4
true .

15 ?- run_sets.
=== SET OPERATIONS MENU ===
1. Member
2. Union
3. Subset
4. Intersection
5. Difference
6. Cardinality
7. Is Equivalent
Enter choice (1-7): 7.
Enter list 1 (e.g. [1,2,3]): |: [1,4,7].
Enter list 2 (e.g. [3,1,2]): |: [4,1,7].
Yes! Sets ARE equivalent.
true .

15 ?- run_sets.
=== SET OPERATIONS MENU ===
1. Member
2. Union
3. Subset
4. Intersection
5. Difference
6. Cardinality
7. Is Equivalent
Enter choice (1-7): 7
.
Enter list 1 (e.g. [1,2,3]): |: [1,4].
Enter list 2 (e.g. [3,1,2]): |: [2,4,6].
No! Sets are NOT equivalent.
true .

16 ?- run_sets.
=== SET OPERATIONS MENU ===
1. Member
2. Union
3. Subset
4. Intersection
5. Difference
6. Cardinality
7. Is Equivalent
Enter choice (1-7): 1
.
Enter element (e.g. 3): |: 4.
Enter list (e.g. [1,2,3]): |: [1,2,3].
No! Element is NOT a member.
true .


% Criminal problem

% Facts
american(west).
enemy(nono, america).
owns(nono, m1).
missile(m1).
sold(west, m1, nono).

% Rules
criminal(X) :-
    american(X),
    weapon(Y),
    sold(X, Y, Z),
    hostile(Z).  % Added this to connect the "criminal" to the "enemy"

hostile(X) :-
    enemy(X, america).

weapon(X) :-
    missile(X).


15 ?- consult('criminal.pl').
true.

16 ?- [criminal].
true.

17 ?- criminal(west).
true.

18 ?- criminal(Who).
Who = west.

19 ?- enemy(X,america).
X = nono.


% RELATION TREE:

male(john). male(bob). male(jim). male(tom). male(fred). male(scott).
male(steve). male(jack). male(rich). male(mike). male(harry).

female(mary). female(carol). female(patty). female(alice). female(barbara).
female(valerie). female(cindy). female(linda). female(donna). female(rachel).
female(jane).

spouse(john, mary).
spouse(bob, mary).
spouse(patty, john).
spouse(tom, alice).
spouse(fred, valerie).
spouse(barbara, scott).
spouse(linda, steve).
spouse(jack, donna).
spouse(rich, rachel).

married(X,Y) :- spouse(X,Y).
married(X,Y) :- spouse(Y,X).

father(john, tom).
father(john, linda).
father(john, carol).
father(bob, jim).
father(tom, barbara).
father(tom, valerie).
father(fred, jane).
father(scott, cindy).
father(steve, jack).
father(steve, rich).
father(jack, mike).
father(rich, harry).


mother(mary, tom).
mother(mary, linda).
mother(mary, jim).
mother(patty, carol).
mother(alice, barbara).
mother(alice, valerie).
mother(valerie, jane).
mother(barbara, cindy).
mother(linda, jack).
mother(linda, rich).
mother(donna, mike).
mother(rachel, harry).

parent(X,Y) :- father(X,Y).
parent(X,Y) :- mother(X,Y).


sibling(X, Y) :-
    father(F, X), father(F, Y),
    X \= Y.


brother(X,Y) :- sibling(X,Y), male(X).
sister(X,Y) :- sibling(X,Y), female(X).

grandparent(X,Y) :- parent(X,Z), parent(Z,Y).

grandfather(X,Y) :- grandparent(X,Y), male(X).
grandmother(X,Y) :- grandparent(X,Y), female(X).

grandchild(X,Y) :- grandparent(Y,X).

grandson(X,Y) :- grandchild(X,Y), male(X).
granddaughter(X,Y) :- grandchild(X,Y), female(X).

uncle(X,Y) :- brother(X,Z), parent(Z,Y).
aunt(X,Y) :- sister(X,Z), parent(Z,Y).

cousin(X,Y) :-
    parent(A,X),
    parent(B,Y),
    sibling(A,B),
    X \= Y.

nephew(X,Y) :- male(X), (uncle(Y,X); aunt(Y,X)).
niece(X,Y) :- female(X), (uncle(Y,X); aunt(Y,X)).

relation(X, Y) :-
    (   sibling(X, Y)     -> write(X), write(' is the sibling of '), write(Y)
    ;   parent(X, Y)      -> write(X), write(' is the parent of '), write(Y)
    ;   parent(Y, X)      -> write(X), write(' is the child of '), write(Y)
    ;   grandparent(X, Y) -> write(X), write(' is the grandparent of '), write(Y)
    ;   grandchild(X, Y)  -> write(X), write(' is the grandchild of '), write(Y)
    ;   uncle(X, Y)       -> write(X), write(' is the uncle of '), write(Y)
    ;   aunt(X, Y)        -> write(X), write(' is the aunt of '), write(Y)
    ;   cousin(X, Y)      -> write(X), write(' is the cousin of '), write(Y)
    ;   nephew(X, Y)      -> write(X), write(' is the nephew of '), write(Y)
    ;   niece(X, Y)       -> write(X), write(' is the niece of '), write(Y)
    ;   % If none of the above match:
        write('No relation found between '), write(X), write(' and '), write(Y)
    ), nl.


