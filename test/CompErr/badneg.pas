// RUN: not %lacsap %s 2>&1 | FileCheck %s
program d;

type
   en = (red, green, blue, purple);

var
   a : en;

begin
   a := -red;
// CHECK: [[@LINE-1]]:9: Error: Expect numeric type (Real, Integer) argument to unary '-'
end.
