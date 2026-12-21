// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

var
   a : array [1..10] of integer;
   b : integer;

procedure pp(var x : array [1..10] of integer);

begin
end;

begin
   pp(a[2]);
// CHECK: [[@LINE-1]]:13: Error: Incompatible type for argument 1
end.
