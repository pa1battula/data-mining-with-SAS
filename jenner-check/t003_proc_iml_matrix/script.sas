/* Adapted from 033.sas (data-mining-with-SAS) - PROC IML matrix algebra
   examples. Fully self-contained literal matrices in the original; unchanged
   except for isolating this block from the surrounding lecture material
   (each PROC IML step below matches the original's own local variable
   values, since the source reuses names like B with different shapes
   across separate steps). */

*** Addition, Subtraction, Multiplication;
proc iml;
	A = {1 3 5, 2 4 6};
	B = {1, 7, 3};
	D = A + 2;
	E = B - 3;
	F = A * B;
print A B;
print 'A+2=' D;
print 'B-3=' E;
print 'A*B=' F;

*** Transpose, Join Matrices (Horizontal, Vertical);
	A2 = {1 3 5, 2 4 6};
	B2 = {1, 7};
	C2 = {0 2 5, -1 -7 2, 9 -4 2};
	G = A2`;
	H = A2||B2;
	I = A2//C2;
print A2 B2;
print 'A2`=' G;
print 'A2||B2=' H;
print 'A2//C2=' I;

*** Function: Determinant, Inverse, Trace, Diag;
**  Only for Square Matrices;
	SQ = {1 3 5, 2 4 6, 7 8 0};
	J = det(SQ);
	K = inv(SQ);
	L = trace(SQ);
	M = diag(SQ);
print SQ;
print 'det(SQ) = ' J;
print 'inv(SQ) = ' K;
print 'trace(SQ) = ' L;
print 'diag(SQ) = ' M;

*** Function: Eigenvector, Eigenvalue, Solve;
	RHS = {5, 4, 8};
	N = eigval(SQ);
	O = eigvec(SQ);
	P = solve(SQ, RHS); *** SQ*X=RHS;
print SQ RHS;
print 'eigval(SQ) = ' N;
print 'eigvec(SQ) = ' O;
print 'solve(SQ, RHS) = ' P;
quit;
