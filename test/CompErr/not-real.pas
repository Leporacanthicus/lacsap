// RUN: not %lacsap %s 2>&1 | FileCheck %s
program notreal;

var
r: real;

begin
  r := 7.0;
  writeln(not r);
//CHECK: [[@LINE-1]]:12: Error: Expect integral argument to NOT
end.
