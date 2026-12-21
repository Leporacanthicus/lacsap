// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

var
   i : integer;

begin
   case i of
     1 : ;
     2, else ;
// CHECK: [[@LINE-1]]:14: Error: Can't have multiple case labels with 'otherwise' or 'else' case label
   end;
end.
