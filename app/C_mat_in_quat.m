function M = C_mat_in_quat(N)
%C_MAT_IN_QUAT Summary of this function goes here
%   Detailed explanation goes here


M=quaternion(real(N(1:2,1:2)),imag(N(1:2,1:2)), real(N(3:4,1:2)), -imag(N(3:4,1:2)));

end

