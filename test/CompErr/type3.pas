// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ty;

type
   t = 1..9;
   v = blur;
// CHECK: [[@LINE-1]]:8: Error: Identifier 'blur' does not name a type
// CHECK-NOT: Error:
   u = 1..10;
begin
end.
