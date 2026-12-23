// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

function f(x, y	:  integer): integer;

begin
   f := x + y;
end; { f }

begin
   f(1, 2, 3);
//CHECK: [[@LINE-1]]:13: Error: Too many arguments
end.
//CHECK-NOT: Error:
