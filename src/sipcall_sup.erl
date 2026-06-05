-module(sipcall_sup).
-behaviour(supervisor).

-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    application:set_env(nkpacket, udp_starts_tcp, false),
    
    ChildSpecs = [
        #{
            id => user_db,
            start => {user_db, start_link, []},
            restart => permanent,
            shutdown => 5000,
            type => worker,
            modules => [user_db]
        },
        nksip:get_sup_spec(sip_server, #{
            sip_local_host => "localhost",
            plugins => [nksip_registrar],
            sip_listen => "sip:0.0.0.0:5060?transport=udp"
        })
    ],
    
    SupFlags = #{
        strategy => one_for_one,
        intensity => 10,
        period => 60
    },
    {ok, {SupFlags, ChildSpecs}}.