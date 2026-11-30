/*
2 ?- L = [1,2,3,4].
L = [1, 2, 3, 4].

2 ?- L = [1,2,3,4,abc,[1,a,g], hello].
L = [1, 2, 3, 4, abc, [1, a, g], hello].

3 ?- L=[].
L = [].

4 ?- [H|B] = [1,2,3,4] 
.
H = 1,
B = [2, 3, 4].

5 ?- [H|B] = [1,2,3,4].
H = 1,
B = [2, 3, 4].

5 ?- [X,Y,Z|B] = [1,2,3,4].
X = 1,
Y = 2,
Z = 3,
B = [4].

6 ?- L1 = [1,2,3,4,5], L2 = [a,b|L1]. 
L1 = [1, 2, 3, 4, 5],
L2 = [a, b, 1, 2, 3, 4, 5].

7 ?- [X,Y,Z|B] = [1,2].               
false.
*/

get_first(First, [First|_]).

get_first_(First, List) :-
    [Head|_] = List, 
    First = Head.

get_first__(First, List) :-
    [First|_] = List.

get_first___(First, [First|_]).

/*
3 ?- get_first(First, [1,2,3,4]).
First = 1.

4 ?- get_first_(First, [1,2,3,4]).
First = 1.

5 ?- get_first__(First, [1,2,3,4]).
First = 1.

6 ?- get_first___(First, [1,2,3,4]).
First = 1.
*/

get_second(Second, [_, Second|_]).

get_second_(Second,[_|B]) :-
    get_first(Second, B).

/*
6 ?- get_second(Second, [1,2,3,4]).
Second = 2.

7 ?- get_second(Second, [1,2,3]).  
Second = 2.

8 ?- get_second(Second, [1,2]).  
Second = 2.

9 ?- get_second(Second, [1]).  
false.

10 ?- get_second(Second, []). 
false.

11 ?- get_second(Second, [a,5,avd,587]).
Second = 5.

15 ?- get_second_(Second, [1,2,3]).
Second = 2.
*/

%isnt nescessery because normaly it returns false that means there is no last item > get_last([], []).
get_last(Last,[Last]).
get_last(Last, [_|B]):-
    get_last(Last, B).
get_last.

/*
26 ?- get_last(Last, [1,2]).
Last = 2 ;
false.

27 ?- get_last(Last, [ahoj]).
Last = ahoj ;
false.

28 ?- get_last(Last, []).    
false.
*/

get_prelast(Prelast, [Prelast, _]).
get_prelast(Prelast, [_|B]):-
    get_prelast(Prelast, B).
get_prelast.
/*
32 ?- get_prelast(Prelast, [1,2,3]).
Prelast = 2 ;
false.

33 ?- get_prelast(Prelast, [1,2]).  
Prelast = 1 ;
false.

34 ?- get_prelast(Prelast, [1]).  
false.

35 ?- get_prelast(Prelast, []). 
false.
*/

item(Item, [Item|_]).
item(Item, [_|B]):-
    item(Item, B).
item.

/*
40 ?- item(1, [1]).         
true .

41 ?- item(1, [1,2]).
true .

42 ?- item(6, [1,2,6,8,78]).
true ;
false.

43 ?- item(Item, [1,2,6,8,78]).
Item = 1 ;
Item = 2 ;
Item = 6 ;
Item = 8 ;
Item = 78 ;
false.

46 ?- item(1, List).               
List = [1|_] ;
List = [_, 1|_] ;
List = [_, _, 1|_] ;
List = [_, _, _, 1|_] ;
List = [_, _, _, _, 1|_] ;
List = [_, _, _, _, _, 1|_] ;
List = [_, _, _, _, _, _, 1|_] .

%member is in-built function that works the same way 

47 ?- member(1, List).
List = [1|_] ;
List = [_, 1|_] .

48 ?- member(1, [5,9,7,1,5]).
true .
*/
print_all([]).
print_all([H|B]):-
    write(H),
    nl,
    print_all(B).

/*
59 ?- print_all([1,2,3,4,5,6,7,8,9]).
1
2
3
4
5
6
7
8
9
true.

60 ?- print_all([]).
true.
*/

print_all_backward([]).
print_all_backward([H|B]):-
    print_all_backward(B),
    write(H),
    nl.
    
/*
65 ?- print_all_backward([1,2,3,4,5,6,7,8,9]).
9
8
7
6
5
4
3
2
1
true.
*/

get_item_on_index(H, [H|_], 0).
get_item_on_index(Item, [_|B], Index):-
    Index > 0,
    FIndex is Index-1,
    get_item_on_index(Item, B, FIndex).

/*
72 ?- get_item_on_index(Item, [1,2,3,4,5,6,7,8,9], 0).
Item = 1

73 ?- get_item_on_index(Item, [1,2,3,4,5,6,7,8,9], 2).
Item = 3.
*/