// RUN: not %lacsap %s 2>&1 | FileCheck %s
program vv;


var
   a : integer;
   b : integer;
   1 : integer;
// CHECK: [[@LINE-1]]:5: Error: Unexpected token in variable declaration

begin
end.
