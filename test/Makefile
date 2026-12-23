all: 

.phony: fulltests
fulltests:
	lit .

.phony: fasttests
fasttests: negative-tests time-tests
	lit Basic
	lit File

.phony: negative-tests
negative-tests:
	lit CompErr

.phony: time-tests
time-tests:
	lit Time

clean:
	rm -f ${OBJECTS}
