// RUN: %lacsap %s && ./%{s:stem} < ./%{s:stem}.in | FileCheck %s
program minmax;

uses math;

var
   a, b	: integer;
   c, d	: real;
   
begin
   while not eof do
   begin
      readln(a, b);
      writeln('Max=', max(a, b));
      writeln('Min=', min(a, b));
      readln(c, d);
      writeln('Max=', max(c, d):8:3);
      writeln('Min=', min(c, d):8:3);
   end;
end.
// CHECK: Max=9
// CHECK: Min=8
// CHECK: Max=   0.200
// CHECK: Min=   0.100
// CHECK: Max=-18
// CHECK: Min=-42
// CHECK: Max=1000000000.900
// CHECK: Min=100000000.800
// CHECK: Max=100
// CHECK: Min=-19
// CHECK: Max= 100.900
// CHECK: Min= -19.900
