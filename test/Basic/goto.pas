// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program useGoto;

procedure fun(a : integer);

label 99, 1;

begin
 1:
   if a = 0 then
      goto 99;
   a := pred(a);
   writeln('A=', a:1);
   goto 1;
 99:
end; { fun }


begin
   fun(3);
   fun(5);
end.
// CHECK: 2
// CHECK-NEXT: 1
// CHECK-NEXT: 0
// CHECK-NEXT: 4
// CHECK-NEXT: 3
// CHECK-NEXT: 2
// CHECK-NEXT: 1
// CHECK-NEXT: 0
