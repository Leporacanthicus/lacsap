// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

begin
   repeat 
      writeln('this shouldn''t happen');
   until 0;
// CHECK: [[@LINE-1]]:11: Error: The condition for 'repeat' should be a boolean expression
end.
