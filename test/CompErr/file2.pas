// RUN: not %lacsap %s 2>&1 | FileCheck %s
program p;

type
   f = file bleh;
// CHECK: [[@LINE-1]]:13: Error: Expected 'of', got 'identifier'

begin
end.
