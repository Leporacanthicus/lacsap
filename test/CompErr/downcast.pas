// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

type
   c1 = class
     i: integer;
   end;
   pc1 = ^c1;

   c2 = class(c1)
   end;
   pc2 = ^c2;


var
   a : pc1;
   b : pc2;

begin
   new(a);
   new(b);
   b := a;
// CHECK: [[@LINE-1]]:9: Error: Incompatible type in assignment
   a := b;
// CHECK-NOT: Error:
end.
