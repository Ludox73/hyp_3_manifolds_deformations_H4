function q= rotm2quat_mia(M)
%ROTM2QUAT_MIA Summary of this function goes here
%   Detailed explanation goes here
q1=quaternion(rotm2quat(M));

[a,b,c,d]=parts(q1);

q=quaternion(a,d,-c,b);

end