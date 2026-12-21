// RUN: not %lacsap %s 2>&1 | FileCheck %s
program bad;

var
   i : integer;

begin
   writeln(i:11:12);
//CHECK: [[@LINE-1]]:14: Error: Unexpected precision argument when argument-type is not real
end.
