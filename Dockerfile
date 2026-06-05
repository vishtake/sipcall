FROM erlang:21

WORKDIR /app

COPY rebar.config ./

RUN rebar3 deps

COPY . .

COPY priv ./priv

RUN rebar3 compile

CMD ["rebar3", "shell", "--apps", "sipcall"]

