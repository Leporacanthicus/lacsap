// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program pie;

begin
   writeln('pi:', pi:27:25);
end.
// CHECK: pi:3.1415926535897931159979635
