// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

type
   i = integer;

begin
   if i = 0 then
//CHECK: [[@LINE-1]]:9: Error: Expected variable
      writeln('Zero');
end.
