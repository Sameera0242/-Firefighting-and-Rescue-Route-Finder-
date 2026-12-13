
% FIREFIGHTING AND RESCUE ROUTE FINDER

:- dynamic(blocked/2).

% 1. ROAD MAP
%    edge(Location1, Location2, Distance).
% ------------------------------------------------------------
edge(gampola, pilimathalawa, 16.5).
edge(gampola, peradeniya, 12).
edge(pilimathalawa, peradeniya,6).
edge(pilimathalawa, nugawela, 12).

edge(galaha, gampola,19.7 ).
edge(galaha,fire_station ,21.1 ).
edge(galaha,kandy , 18.6).
edge(galaha, peradeniya,21 ).



edge(nugawela, kandy, 9.6).
edge(nugawela, katugastota, 9.7).
edge(kandy, katugastota, 6).

edge(kandy, kundasale, 9).
edge(kandy, teldeniya, 22.3).
edge(kundasale, teldeniya, 12).

edge(katugastota, polgolla, 5).
edge(polgolla, teldeniya, 17).

edge(fire_station,peradeniya,8).
edge(fire_station, kandy,2.5).
edge(fire_station, nugawela,15.5).

% 2. CHECK A ROAD
%    A road can be used only when it is not blocked.
% ------------------------------------------------------------

road(A, B, D) :-
    edge(A, B, D),
    \+ blocked(A, B),
    \+ blocked(B, A).

road(A, B, D) :-
    edge(B, A, D),
    \+ blocked(A, B),
    \+ blocked(B, A).

% 3. LOCATIONS
% ------------------------------------------------------------

location(gampola).
location(pilimathalawa).
location(peradeniya).
location(nugawela).
location(kandy).
location(katugastota).
location(galaha).
location(polgolla).
location(kundasale).
location(teldeniya).
location(fire_station).

% 4. MAIN MENU
% ------------------------------------------------------------

go :-
    nl,
    write('======================================='), nl,
    write('   FIREFIGHTING AND RESCUE ROUTE FINDER'), nl,
    write('======================================='), nl,
    write('1. Find Route'), nl,
    write('2. Block Road'), nl,
    write('3. Unblock Road'), nl,
    write('4. Show Blocked Roads'), nl,
    write('5. Show Locations'), nl,
    write('6. Exit'), nl,
    write('Choose an option (1-6): '),
    read(Choice),
    handle(Choice).

% 5. MENU OPTIONS
% ------------------------------------------------------------

handle(1) :-
    nl,
    write('Enter Start Location: '),
    read(Start),
    write('Enter Goal Location: '),
    read(Goal),
    find_route(Start, Goal),
    go.

handle(2) :-
    nl,
    write('Enter first location: '),
    read(A),
    write('Enter second location: '),
    read(B),
    ( edge(A, B, _) ; edge(B, A, _) ),
    \+ blocked(A, B),
    \+ blocked(B, A),
    assertz(blocked(A, B)),
    write('Road blocked: '),
    write(A-B), nl,
    go.

handle(2) :-
    nl,
    write('Road does not exist or is already blocked.'), nl,
    go.

handle(3) :-
    nl,
    write('Enter first location: '),
    read(A),
    write('Enter second location: '),
    read(B),
    ( retract(blocked(A, B))
    ; retract(blocked(B, A))
    ),
    write('Road unblocked: '),
    write(A-B), nl,
    go.

handle(3) :-
    nl,
    write('That road is not blocked.'), nl,
    go.

handle(4) :-
    nl,
    write('----------- BLOCKED ROADS -----------'), nl,
    ( blocked(A, B) ->
        list_blocked
    ;
        write('No roads are currently blocked.'), nl
    ),
    go.

handle(5) :-
    nl,
    write('----------- LOCATIONS -----------'), nl,
    forall(location(X), (write('- '), write(X), nl)),
    go.

handle(6) :-
    nl,
    write('Thank you for using the system.'), nl,
    write('Goodbye!'), nl.

handle(_) :-
    nl,
    write('Invalid choice. Please choose 1-6.'), nl,
    go.


% 6. SHOW BLOCKED ROADS
% ------------------------------------------------------------

list_blocked :-
    forall(blocked(A, B),
           (write(A), write(' <-> '), write(B), nl)).

% ------------------------------------------------------------
% 7. DFS
%    DFS finds a route by going as deep as possible first.
% ------------------------------------------------------------

dfs(Start, Goal, Path, Cost) :-
    dfs_visit(Start, Goal, [Start], ReversePath, 0, Cost),
    reverse(ReversePath, Path).

dfs_visit(Goal, Goal, Path, Path, Cost, Cost).

dfs_visit(Current, Goal, Visited, Path, CostSoFar, Cost) :-
    road(Current, Next, Distance),
    \+ member(Next, Visited),
    NewCost is CostSoFar + Distance,
    dfs_visit(Next, Goal, [Next|Visited], Path, NewCost, Cost).

% 8. BFS
%    BFS finds the path with the fewest number of roads.
% ------------------------------------------------------------

bfs(Start, Goal, Path, Cost) :-
    bfs_queue([[Start]], Goal, ReversePath),
    reverse(ReversePath, Path),
    path_cost(Path, Cost).

bfs_queue([[Goal|Rest]|_], Goal, [Goal|Rest]).

bfs_queue([[Current|Rest]|OtherPaths], Goal, Path) :-
    findall(
        [Next,Current|Rest],
        (
            road(Current, Next, _),
            \+ member(Next, [Current|Rest])
        ),
        NewPaths
    ),
    append(OtherPaths, NewPaths, UpdatedQueue),
    bfs_queue(UpdatedQueue, Goal, Path).

% ------------------------------------------------------------
% 9. A* SEARCH
%
%    The heuristic values below are simple estimates to
%    TELDENIYA, based on the supplied map.
%
%    If another goal is selected, the program uses H = 0.
%    In that case A* still finds the lowest-cost route,
%    but behaves like cost-based search.
% ------------------------------------------------------------

h_teldeniya(gampola, 26.45).
h_teldeniya(pilimathalawa, 24.13).
h_teldeniya(peradeniya, 18.68).
h_teldeniya(nugawela, 19.03).
h_teldeniya(kandy, 14.9).
h_teldeniya(katugastota, 16.9).
h_teldeniya(galaha, 15.94).
h_teldeniya(polgolla, 14.3).
h_teldeniya(kundasale, 7.99).
h_teldeniya(teldeniya, 0).

heuristic(Node, teldeniya, H) :-
    h_teldeniya(Node, H), !.

heuristic(_, _, 0).

astar(Start, Goal, Path, Cost) :-
    heuristic(Start, Goal, H),
    F is H,
    astar_search([[F, 0, [Start]]], Goal, ReversePath, Cost),
    reverse(ReversePath, Path).

astar_search([[_, Cost, [Goal|Rest]]|_],
             Goal,
             [Goal|Rest],
             Cost).

astar_search([[_, G, [Current|Rest]]|Others],
             Goal,
             Path,
             Cost) :-

    findall(
        [F2, G2, [Next,Current|Rest]],
        (
            road(Current, Next, Distance),
            \+ member(Next, [Current|Rest]),
            G2 is G + Distance,
            heuristic(Next, Goal, H),
            F2 is G2 + H
        ),
        Children
    ),

    append(Others, Children, All),
    sort(All, Sorted),
    astar_search(Sorted, Goal, Path, Cost).

% 10. CALCULATE TOTAL COST OF A PATH
% ------------------------------------------------------------

path_cost([_], 0).

path_cost([A,B|Rest], Cost) :-
    road(A, B, Distance),
    path_cost([B|Rest], RestCost),
    Cost is Distance + RestCost.

% 11. DISPLAY ALL ALGORITHM RESULTS
% ------------------------------------------------------------

find_route(Start, Goal) :-

    location(Start),
    location(Goal),

    nl,
    write('=============================================='), nl,
    write('Route from '), write(Start),
    write(' to '), write(Goal), nl,
    write('=============================================='), nl,

    % DFS
    ( dfs(Start, Goal, DfsPath, DfsCost) ->
        write('DFS Path  : '), write(DfsPath), nl,
        write('DFS Cost  : '), write(DfsCost), nl
    ;
        write('DFS       : No path found.'), nl
    ),

    nl,

    % BFS
    ( bfs(Start, Goal, BfsPath, BfsCost) ->
        write('BFS Path  : '), write(BfsPath), nl,
        write('BFS Cost  : '), write(BfsCost), nl
    ;
        write('BFS       : No path found.'), nl
    ),

    nl,

    % A*
    ( astar(Start, Goal, APath, ACost) ->
        write('A* Path   : '), write(APath), nl,
        write('A* Cost   : '), write(ACost), nl
    ;
        write('A*        : No path found.'), nl
    ),

    nl,
   %  write('Note:'), nl,
   %  write('BFS minimizes number of roads.'), nl,
   %  write('DFS finds a route by depth-first exploration.'), nl,
   %  write('A* searches using distance cost plus a heuristic.'), nl,
   % write('=============================================='), nl,
    
    write('Safe Path      : '), write(APath), nl,
    write('Safe path cost : '), write(ACost), nl.
    

find_route(_, _) :-
    nl,
    write('Invalid location. Use option 5 to see locations.'), nl.
