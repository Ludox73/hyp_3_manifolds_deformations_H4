function N = quat_mat_in_C(M)
%QUAT_MAT_IN_C Summary of this function goes here
%   Detailed explanation goes here
[A,B,C,D]=parts(M);

A_1=A+1i*B;
A_2=C-1i*D;

N=zeros(4,4);

N(1:2,1:2)=A_1;
N(3:4,1:2)=A_2;
N(1:2,3:4)=-conj(A_2);
N(3:4,3:4)=conj(A_1);

end

