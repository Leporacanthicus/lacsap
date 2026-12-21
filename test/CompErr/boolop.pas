// RUN: not %lacsap %s 2>&1 | FileCheck %s
program boolop;

var
   a : boolean;
   b : integer;

begin
   a := true;
   b := 7;
   a := a and_then b;
// CHECK: [[@LINE-1]]:11: Error: Types for And_Then and Or_Else should be boolean
end.
