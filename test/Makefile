all: testrunner

OBJECTS = testrunner.o

LD  = ${CXX}

CXXFLAGS  = -g -Wall -Werror -Wextra -Wno-unused-private-field -std=c++11
ifeq (${M32}, 0)
  CXXFLAGS += -DM32_DISABLE=1
endif

SOURCES = $(patsubst %.o,%.cpp,${OBJECTS})

testrunner: ${OBJECTS}
	${LD} ${LDFLAGS} -o $@ ${OBJECTS}

.phony: fulltests
fulltests: fasttests

.phony: fasttests
fasttests: testrunner negative-tests time-tests
	lit Basic

.phony: negative-tests
negative-tests:
	lit CompErr

.phony: time-tests
time-tests:
	lit Time

clean:
	rm -f ${OBJECTS}
