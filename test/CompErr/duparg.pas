// RUN: not %lacsap %s 2>&1 | FileCheck %s
program duparg;

procedure pp(var a : integer; a: integer);
// CHECK: [[@LINE-1]]:11: Error: Duplicate name 'a'
begin
end;

begin
   pp(1, 2);
end.
