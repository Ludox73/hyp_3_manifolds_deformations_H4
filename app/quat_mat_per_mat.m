function M = quat_mat_per_mat(A,B)
%QUAT_MAT_MULT Summary of this function goes here
%   Detailed explanation goes here

for h=1:2
    for k=1:2
        M(h,k)=A(h,1)*B(1,k)+A(h,2)*B(2,k);
    end
end


end

