function q2 = quat_mat_per_vett_hyp(A, q, prec)
%QUAT_MAT_PER_VETT_HYP Summary of this function goes here
%   Detailed explanation goes here
prec=10^-3;
inf=quaternion(0,0,0,-1);

if q==inf
    if norm(A(2,1))<prec
        q2=inf;
    else
        q2=A(1,1)*quat_inv(A(2,1));
    end
else
    if norm( A(2,1)*q + A(2,2))<prec
        q2=inf;
    else
        q2=(A(1,1)*q+A(1,2))*quat_inv((A(2,1)*q+A(2,2)));
    end
end


end