// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program stringcompare;

begin
   WriteLn(EQ('Hello', 'Hello'));
   WriteLn(LT('Hello', 'Holle'));
   WriteLn(GT('Hello', 'Hallo'));
   WriteLn(NE('Hello', 'Hello'));
   WriteLn(LE('Hello', 'Hello'));
   WriteLn(GE('Hello', 'Hello'));
end.
// CHECK: TRUE
// CHECK: TRUE
// CHECK: TRUE
// CHECK: FALSE
// CHECK: TRUE
// CHECK: TRUE
