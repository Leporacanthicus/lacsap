// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

function f(x, y	:  integer): integer;

begin
   f := x + y;
end; { f }

procedure p(function ff(x, y : integer) : integer);
begin
   ff(1);
//CHECK: [[@LINE-1]]:10: Error: Incorrect number of arguments in call to ff
 
end;

begin
   p(f);
end.
// CHECK-NOT: Error:

