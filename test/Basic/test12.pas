// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program unary_op;
begin
   writeln(+0:0);
   writeln(+1:0);
   writeln(-0:0);
   writeln(-1:0);

   writeln(not true);
   writeln(not false);
end.
// CHECK: 0
// CHECK: 1
// CHECK: 0
// CHECK: -1
// CHECK: FALSE
// CHECK: TRUE
