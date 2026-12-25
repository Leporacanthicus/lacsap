// RUN: not %lacsap %s 2>&1 | FileCheck %s
program ty;

type
   t = 1..9;
   u = 1..10;
   t = 1..11;
// CHECK: [[@LINE-1]]:6: Error: Name 't' is already defined

begin
end.
