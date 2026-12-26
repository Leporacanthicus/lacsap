// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

type
   f = file of integer;
// CHECK: Error: Unexpected end of file
