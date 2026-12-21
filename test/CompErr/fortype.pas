// RUN: not %lacsap %s 2>&1 | FileCheck %s
program prog;

type
   t =  (red, green, blue);

begin
   for t := red to blue do
// CHECK: [[@LINE-1]]:10: Error: Loop induction must be a variable
      writeln("blah");
end.
