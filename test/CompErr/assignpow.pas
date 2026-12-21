// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

var
   a : integer;
   b : integer;

begin
   a := 100;
   b := a ** 2;
// CHECK: [[@LINE-1]]:9: Error: Incompatible type in assignment
end.
