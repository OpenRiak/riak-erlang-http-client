.PHONY: rel doc lint dialyzer clean distclean test

REBAR ?= ../riak/rebar3

all: compile

lint: xref dialyzer

compile: deps
	$(REBAR) compile

clean:
	@$(REBAR) clean

test: all
	@$(REBAR) eunit

distclean: clean
	@$(REBAR) clean --all

doc:
	@$(REBAR) edoc

dialyzer:
	@$(REBAR) dialyzer
