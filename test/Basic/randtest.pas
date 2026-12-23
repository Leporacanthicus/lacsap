// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program randtest;

var
   i : integer;

begin
   for i := 1 to 10 do
      writeln(i:1, random);
end.
// CHECK: 1 1.355166E-01
// CHECK: 2 2.335467E-01
// CHECK: 3 8.779752E-02
// CHECK: 4 5.737593E-01
// CHECK: 5 8.815462E-01
// CHECK: 6 3.599369E-01
// CHECK: 7 4.745697E-01
// CHECK: 8 6.596873E-01
// CHECK: 9 3.922187E-01
// CHECK: 10 3.976377E-01
