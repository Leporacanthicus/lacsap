// RUN: %lacsap %s 2>&1 && ./%{s:stem} | FileCheck %s
program t3;

var
   x  : integer;
   y  : integer;
   z  : integer;
   da : array [1..10, 1..10] of integer;

begin
   for x := 1 to 10 do
      for y := 1 to 10 do
      begin
	 da[y, x] := z;
	 z := z + 1
      end;
   for x := 1 to 10 do
   begin
      for y := 1 to 10 do
	 write(da[x][y]:2, ' ');
      writeln;
   end;
end.
// CHECK: 0 10 20 30 40 50 60 70 80 90
// CHECK: 1 11 21 31 41 51 61 71 81 91
// CHECK: 2 12 22 32 42 52 62 72 82 92
// CHECK: 3 13 23 33 43 53 63 73 83 93
// CHECK: 4 14 24 34 44 54 64 74 84 94
// CHECK: 5 15 25 35 45 55 65 75 85 95
// CHECK: 6 16 26 36 46 56 66 76 86 96
// CHECK: 7 17 27 37 47 57 67 77 87 97
// CHECK: 8 18 28 38 48 58 68 78 88 98
// CHECK: 9 19 29 39 49 59 69 79 89 99


