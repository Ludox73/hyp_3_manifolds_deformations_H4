function Aff = quat_mat2aff(M)
% QUAT_MAT2AFF Takes an element of SL(2,H) with c=0 (that acts like an 
% affinity on the boundary of the half space model) and gives the matrix
% that corresponds to the same affinity in the hyperplane of x4=1 in R^4.
a=M(1,1);
[a3,b3,c3,d3]=parts(a);
a1=quaternion(a3,d3,-c3,b3);

ROT=quat2rotm(a1);

b=M(1,2)*quat_inv(M(2,2));

[a4,b4,c4,~]=parts(b);

Aff=zeros(4,4);

Aff(1:3,1:3)=ROT;
Aff(4,4)=1;
Aff(1:3,4)=[a4;b4;c4];
end

