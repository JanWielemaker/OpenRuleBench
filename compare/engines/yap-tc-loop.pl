% YAP 8.0.2 (d116999c) loops; SWI-Prolog prints ms(0,answers(157)).
% Run as: yap -L yap-tc-loop.pl
:- table tc/2.
tc(X,Y) :- par(X,Y).
tc(X,Y) :- par(X,Z), tc(Z,Y).
par(1,1).
par(1,12).
par(1,15).
par(2,8).
par(2,15).
par(3,10).
par(4,6).
par(4,7).
par(4,10).
par(4,11).
par(5,2).
par(6,1).
par(7,10).
par(7,11).
par(8,5).
par(8,8).
par(8,9).
par(8,13).
par(9,4).
par(11,7).
par(11,9).
par(12,1).
par(12,13).
par(13,2).
par(13,4).
par(13,8).
par(13,13).
par(14,7).
par(14,13).
:- initialization((statistics(runtime,_), (tc(_,_),fail;true), statistics(runtime,[_,T]), findall(x,tc(_,_),L), length(L,N), write(ms(T,answers(N))), nl, halt)).
