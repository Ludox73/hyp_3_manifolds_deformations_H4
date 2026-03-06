function M_1 = quat_mat_inv(M)
%QUAT_MAT_INV Summary of this function goes here
%   Detailed explanation goes here

% Questo non funziona
% M_1(2,2)=M(1,1);
% M_1(1,2)=-M(1,2);
% M_1(2,1)=-M(2,1);
% M_1(1,1)=M(2,2);
% 
% M_1= quat_inv(M(1,1)*M(2,2)-M(1,2)*M(2,1)) * M_1;

M_1=C_mat_in_quat( (quat_mat_in_C(M))^-1);


end

