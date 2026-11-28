-module(gate_tests).
-include_lib("eunit/include/eunit.hrl").

one_admission_per_unlock_test() ->
    {ok, _} = application:ensure_all_started(gate),
    ?assertEqual(denied, gate_server:enter()),
    ?assertEqual(ok, gate_server:unlock()),
    ?assertEqual(ok, gate_server:unlock()),
    ?assertEqual({admitted, 1}, gate_server:enter()),
    ?assertEqual(denied, gate_server:enter()),
    ?assertEqual(ok, gate_server:unlock()),
    ?assertEqual({admitted, 2}, gate_server:enter()).
