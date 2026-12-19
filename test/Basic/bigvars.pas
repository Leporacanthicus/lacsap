program big;

const
   // For ~ 2MB per array.
   large =  500 * 1000 * 1000;

var
   a : array [1..large] of integer;
   b : array [1..large] of integer;
   c : array [1..large] of integer;
   i : integer;

begin
   for i := 1 to large do begin
      a[i] := i;
      b[i] := i * 2;
   end;
   for i := 1 to large do begin
      c[i] := a[i] + b[i];
   end;
   writeln(a[1], "+", b[1], "=", c[1]);
   writeln(a[6], "+", b[6], "=", c[6]);
   writeln(a[large], "+", b[large], "=", c[large]);
end.
