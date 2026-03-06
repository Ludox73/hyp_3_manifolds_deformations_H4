function q1 = quat_inv(q)
%QUAT_INV Summary of this function goes here
%   Detailed explanation goes here
q1=conj(q)*norm(q)^(-2);
end

