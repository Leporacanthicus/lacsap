// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

function f(x, y	:  integer): integer;

begin
   f := x + y;
end; { f }

procedure p(function ff(x, y : integer) : integer);
begin
   ff(1, 2, 3);
//CHECK: [[@LINE-1]]:14: Error: Too many arguments
end;

begin
   p(f);
end.
// CHECK-NOT: Error:
