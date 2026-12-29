// RUN: not %lacsap %s 2>&1 | FileCheck %s
program expr;

var
   a : integer;
   b : integer;
   
begin
   a := 7 * 3;
   b := a + blur + 6;
// CHECK: [[@LINE-1]]:18: Error: Undefined name 'blur'
// CHECK-NOT: Error:
   writeln(b);
end.
