// RUN: %lacsap %s && ./%{s:stem} | FileCheck %s
program Complex_Maths(output);

var
   c: Complex;
   d: Complex;

procedure print_complex(s : string; x: complex);
begin
   WriteLn(s:5, ": ", Re(x):8:4, ' + ', Im(x):8:4, 'i');
end;

procedure print_real(s : string; x: real);
begin
   WriteLn(s:5, ": ", x:8:4);
end;

procedure print_bool(s : string; x: boolean);
begin
   WriteLn(s:5, ": ", x:7);
end;

procedure mults;

var
   res : complex;

begin
   res := c * 7;
   print_complex("c * 7", res);
   res := c * 7.5;
   print_complex("c * 7.5", res);
   res := 8.5 * c;
   print_complex("8.5 * c", res);
   res := 8 * c;
   print_complex("8 * c", res);
end;

procedure divs;

var
   res :  complex;

begin
   res := 1 / c;
   print_complex("1 / c", res);
   res := c / 2;
   print_complex("c / 2", res);
   res := c / 0.5;
   print_complex("c / 0.5", res);
end;

procedure exprs;

var
   res : complex;

begin
   res := (c + 7) / 2;
   print_complex("(c + 7) / 2", res);
   res := sqrt(c * c);
   print_complex("sqrt(c*c)", res);
   res := sqrt(sqr(c));
   print_complex("sqrt(sqr(c))", res);
   res := sqrt(sqrt(c * c) * sqrt(c * c));
   print_complex("sqrt(sqrt(c*c)*sqrt(c*c))", res);
   res := cos(c) + sin(c);
   print_complex("cos(c)+sin(c)", res);
end;   

begin
   c := Cmplx(2, 3);
   d := Cmplx(1.5, 2.5);
   print_complex("c", c);
   print_complex("c+d", c+d);
   print_complex("c-d", c-d);
   print_complex("c*d", c*d);
   print_complex("c/d", c/d);
   print_complex("c**3.5", c**3.5);
   print_complex("c POW 3", c POW 3);
   WriteLn;
   print_bool("c=d", c=d);
   print_bool("c=c", c=c);
   print_bool("c!=d", c<>d);
   print_bool("c!=c", c<>c);
   WriteLn;
   print_real("Abs", Abs(c));
   print_Real("Arg", Arg(c));
   WriteLn;
   print_complex("Atan", Arctan(c)); 
   print_complex("Cos", Cos(c));
   print_complex("Exp", Exp(c));
   print_complex("Ln", Ln(c));
   print_complex("Sin", Sin(c)); 
   print_complex("Sqr", Sqr(c));
   print_complex("Sqrt", Sqrt(c));
   print_complex("Tan", Tan(c)); 
   WriteLn;
   print_complex("Polar:", Polar(2, 3));
   WriteLn;
   mults;
   WriteLn;
   divs;
   WriteLn;
   exprs;
end.
// CHECK: c:   2.0000 +   3.0000i
// CHECK: c+d:   3.5000 +   5.5000i
// CHECK: c-d:   0.5000 +   0.5000i
// CHECK: c*d:  -4.5000 +   9.5000i
// CHECK: c/d:   1.2353 +  -0.0588i
// CHECK: c**3.5: -85.0747 + -26.1476i
// CHECK: c POW 3: -46.0000 +   9.0000i
// CHECK: c=d:   FALSE
// CHECK: c=c:    TRUE
// CHECK: c!=d:    TRUE
// CHECK: c!=c:   FALSE
// CHECK: Abs:   3.6056
// CHECK: Arg:   0.9828
// CHECK: Atan:   1.4099 +   0.2291i
// CHECK: Cos:  -4.1896 +  -9.1092i
// CHECK: Exp:  -7.3151 +   1.0427i
// CHECK: Ln:   1.2825 +   0.9828i
// CHECK: Sin:   9.1545 +  -4.1689i
// CHECK: Sqr:  -5.0000 +  12.0000i
// CHECK: Sqrt:   1.6741 +   0.8960i
// CHECK: Tan:  -0.0038 +   1.0032i
// CHECK: Polar::  -1.9800 +   0.2822i
// CHECK: c * 7:  14.0000 +  21.0000i
// CHECK: c * 7.5:  15.0000 +  22.5000i
// CHECK: 8.5 * c:  17.0000 +  25.5000i
// CHECK: 8 * c:  16.0000 +  24.0000i
// CHECK: 1 / c:   0.1538 +  -0.2308i
// CHECK: c / 2:   1.0000 +   1.5000i
// CHECK: c / 0.5:   4.0000 +   6.0000i
// CHECK: (c + 7) / 2:   4.5000 +   1.5000i
// CHECK: sqrt(c*c):   2.0000 +   3.0000i
// CHECK: sqrt(sqr(c)):   2.0000 +   3.0000i
// CHECK: sqrt(sqrt(c*c)*sqrt(c*c)):   2.0000 +   3.0000i
// CHECK: cos(c)+sin(c):   4.9649 + -13.2781i
