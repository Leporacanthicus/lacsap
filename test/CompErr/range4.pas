// RUN: not %lacsap %s 2>&1 | FileCheck %s
program rr;

procedure proc(a : integer;  b : char; c: integer);

var
   x : a..b;
// CHECK: [[@LINE-1]]:10: Error: Expected same type for both high and low variable

begin
end;

begin
end.
