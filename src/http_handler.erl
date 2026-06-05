-module(http_handler).
-behaviour(cowboy_handler).

-export([init/2]).

init(Req, State) ->
    UserId = cowboy_req:binding(userid, Req),
    ReqFinal = case user_db:get_user(UserId) of
        {ok, SipUri} -> 
            sip_server:call_user(SipUri),
            ResponseText = <<"Calling to user: ", UserId/binary>>,
            cowboy_req:reply(200, #{}, ResponseText, Req);
        error ->
            cowboy_req:reply(404, #{}, <<"User not found">>, Req)
    end,
    {ok, ReqFinal, State}.