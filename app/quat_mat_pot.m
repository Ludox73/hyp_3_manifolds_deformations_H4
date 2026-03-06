function N= quat_mat_pot(M,n)
%QUAT_MAT_POT Summary of this function goes here
%   Detailed explanation goes here
N=quaternion( [1,0; 0,1], [0,0; 0,0], [0,0; 0,0], [0,0; 0,0]);

    if n > 0
        for h=1:n
            N=quat_mat_per_mat(N,M);
        end
    end
    if n<0
        for h=-1:-1:n
            N=quat_mat_per_mat(N,M);
        end
        N=quat_mat_inv(N);
    end
end

