-module(gate_app).
-behaviour(application).
-export([start/2, stop/1]).

start(_Type, _Args) -> gate_sup:start_link().
stop(_State) -> ok.
