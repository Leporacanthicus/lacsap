// RUN: not %lacsap %s 2>&1 | FileCheck %s
program dupconfarray;

procedure pp(h: array[l..h: integer] of integer);
// CHECK: [[@LINE-1]]:11: Error: Duplicate name 'h'
begin
end;

begin
end.
