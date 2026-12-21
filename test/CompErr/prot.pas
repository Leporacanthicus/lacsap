// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

procedure proc(protected a : integer);

begin
   a := 7;
//CHECK: [[@LINE-1]]:10: Error: Assigning to protected value
end;

begin
   proc(6);
end.
