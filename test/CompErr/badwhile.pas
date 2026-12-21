// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

begin
   while 1 do
// CHECK: [[@LINE-1]]:11: Error: The condition for 'while' should be a boolean expression
      writeln('this shouldn''t happen');
end.
