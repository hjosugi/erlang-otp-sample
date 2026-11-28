-module(gate_demo).
-export([run/0]).

run() ->
    {ok, _} = application:ensure_all_started(gate),
    io:format("locked: ~p~n", [gate_server:enter()]),
    ok = gate_server:unlock(),
    io:format("unlocked: ~p~n", [gate_server:enter()]),
    io:format("next visitor: ~p~n", [gate_server:enter()]).
