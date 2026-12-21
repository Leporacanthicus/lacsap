// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

begin
   if 1 then
// CHECK: [[@LINE-1]]:8: Error: The condition for 'if' should be a boolean expression
      writeln('this shouldn''t happen');
end.
