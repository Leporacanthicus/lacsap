// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program p;

var
   v : array [1..10] of integer;
   w : array [5..12] of integer;
   i : integer;

procedure proc(x: array[l..h: integer] of integer);

var i: integer;
begin
   writeln("In Proc: l=", l, " h=", h);
   for i := l to h do
      writeln(x[i]);
end;

begin
   for i := 1 to 10 do
      v[i] := i;
   for i := 5 to 12 do
      w[i] := 3*i;
   proc(v);
   proc(w);
end.
// CHECK: In Proc: l=1 h=10
// CHECK: 1
// CHECK: 2
// CHECK: 3
// CHECK: 4
// CHECK: 5
// CHECK: 6
// CHECK: 7
// CHECK: 8
// CHECK: 9
// CHECK: 10
// CHECK: In Proc: l=5 h=12
// CHECK: 15
// CHECK: 18
// CHECK: 21
// CHECK: 24
// CHECK: 27
// CHECK: 30
// CHECK: 33
// CHECK: 36
