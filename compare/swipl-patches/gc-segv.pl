:- module(trl_autoload, [run/0]).
:- autoload(library(backcomp), [thread_at_exit/1]).
:- table t/1.
t(1).
run :- t(_), thread_at_exit(true).
