// RUN: not %lacsap %s 2>&1 | FileCheck %s
program vv;


var
   a : integer;
   b : integer
// CHECK: [[@LINE-1]]:8: Error: Expected ';', got 'identifier'
// CHECK-NOT: Error:
   c : integer;

begin
end.
