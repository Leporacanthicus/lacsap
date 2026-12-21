// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

function f(x, y	:  integer): integer;

begin
   f := x + y;
end; { f }

begin
   f(1);
//CHECK: [[@LINE-1]]:9: Error: Incorrect number of arguments in call to f
end.
