// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ty;

type
   enum = (Red, Red, Green);
// CHECK: [[@LINE-1]]:29: Error: Enumerated value by name 'Red' already exists
// CHECK-NOT: Error:
begin
end.
