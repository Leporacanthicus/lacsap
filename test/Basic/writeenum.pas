// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program we;

type
   day	  = (Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday);
   colour = (Red, Green, Blue, Black, Yellow, Cyan, Magenta);
   
var
   i : day;
   c : colour;
   
begin
   for i := Monday to Sunday do 
      writeln(i);
   writeln;
   writeln(Monday:8, Friday:8, Saturday:9);
   for c := Green to Magenta do
      writeln(c);
end.
// CHECK: Monday
// CHECK: Tuesday
// CHECK: Wednesday
// CHECK: Thursday
// CHECK: Friday
// CHECK: Saturday
// CHECK: Sunday
// CHECK: Monday Friday Saturday
// CHECK: Green
// CHECK: Blue
// CHECK: Black
// CHECK: Yellow
// CHECK: Cyan
// CHECK: Magenta
