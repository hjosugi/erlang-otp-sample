-module(gate_server).
-behaviour(gen_statem).
-export([start_link/0, unlock/0, enter/0]).
-export([init/1, callback_mode/0, locked/3, unlocked/3]).

start_link() -> gen_statem:start_link({local, ?MODULE}, ?MODULE, [], []).
unlock() -> gen_statem:call(?MODULE, unlock).
enter() -> gen_statem:call(?MODULE, enter).

callback_mode() -> state_functions.
init([]) -> {ok, locked, 0}.

locked({call, From}, enter, _Count) ->
    {keep_state_and_data, [{reply, From, denied}]};
locked({call, From}, unlock, Count) ->
    {next_state, unlocked, Count, [{reply, From, ok}]}.

unlocked({call, From}, unlock, _Count) ->
    {keep_state_and_data, [{reply, From, ok}]};
unlocked({call, From}, enter, Count) ->
    {next_state, locked, Count + 1, [{reply, From, {admitted, Count + 1}}]}.
