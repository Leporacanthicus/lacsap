// RUN: not %lacsap %s 2>&1 | FileCheck %s
program g;

var
   h : integer;

begin
   h := for h := 0 to 80 +
// CHECK: [[@LINE-1]]:9: Error: Invalid expression
// CHECK-NOT: Error:
      while h <> 6 do h := 9
   do
	 ;
end.
