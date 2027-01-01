// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ty;

type
   enum = (Red, 3, Green);
// CHECK: [[@LINE-1]]:18: Error: Expected identifier
// CHECK-NOT: Error:
begin
end.
