-module(user_db).
-behaviour(gen_server).

-export([start_link/0, save_user/2, get_user/1]). 

-export([init/1, handle_call/3, handle_cast/2]).

start_link() ->
    gen_server:start_link({local, user_db}, user_db, [], []).

save_user(UserId, SipUri) ->
    gen_server:cast(user_db, {save, UserId, SipUri}).

get_user(UserId) ->
    gen_server:call(user_db, {get, UserId}).

init([]) ->
    {ok, #{}}.

handle_cast({save, UserId, SipUri}, State) ->
    NewState = maps:put(UserId, SipUri, State),
    {noreply, NewState}.

handle_call({get, UserId}, _From, State) ->
    Data = maps:find(UserId, State),
    {reply, Data, State}.