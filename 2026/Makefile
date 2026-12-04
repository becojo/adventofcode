day ?= $(shell date '+%-d')
exe ?= ruby --yjit

test:
	$(exe) $(day).rb $(day)-test

run:
	$(exe) $(day).rb $(day)

today:
	cp -n _.rb $(day).rb || touch $(day).rb
	touch $(day)
	touch $(day)-test
