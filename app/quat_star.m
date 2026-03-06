function q1 = quat_star(q)
%QUAT_STAR Summary of this function goes here
%   Detailed explanation goes here
k_coeff=-parts(q*quaternion(0,0,0,1));
q1=q-quaternion(0,0,0,2*k_coeff);
end

