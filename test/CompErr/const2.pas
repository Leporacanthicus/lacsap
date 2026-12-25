// RUN: not %lacsap %s 2>&1 | FileCheck %s
program k;

const
   b = 7;
   3;
// CHECK: [[@LINE-1]]:5: Error: Unexpected token in constant declaration
// CHECK-NOT: Error:
begin
   writeln(b);
end.
