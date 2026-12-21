// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

type
   f = file of bleh;
   // CHECK: [[@LINE-1]]:16: Error: Identifier 'bleh' does not name a type
begin
end.
