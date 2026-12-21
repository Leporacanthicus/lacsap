// RUN: not %lacsap %s 2>&1 | FileCheck %s
program notchar;

var
c: char;

begin
  c := 'a';
  writeln(not c);
//CHECK: [[@LINE-1]]:12: Error: Expect integral argument to NOT
end.
