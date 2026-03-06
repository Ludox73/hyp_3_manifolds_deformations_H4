function [ris,come] = same_tet(tet1,tet2,prec)
%SAME_TET Summary of this function goes here
%   Detailed explanation goes here
ris=0;
come=0;

v_1=tet1(1,:);
v_2=tet1(2,:);
v_3=tet1(3,:);
v_4=tet1(4,:);

w_1=tet2(1,:);
w_2=tet2(2,:);
w_3=tet2(3,:);
w_4=tet2(4,:);

if ( norm(v_1-w_1) + norm(v_2-w_2) +norm(v_3-w_3) +norm(v_4-w_4) ) < prec 
    ris=1;
    come=[1,2,3,4];
    
elseif ( norm(v_1-w_2) + norm(v_2-w_1) +norm(v_3-w_4) +norm(v_4-w_3) ) < prec 
    ris=1;
    come=[2,1,4,3];

elseif ( norm(v_1-w_3) + norm(v_2-w_4) +norm(v_3-w_1) +norm(v_4-w_2) ) < prec 
    ris=1;
    come=[3,4,1,2];
    
elseif ( norm(v_1-w_4) + norm(v_2-w_3) +norm(v_3-w_2) +norm(v_4-w_1) ) < prec 
    ris=1;
    come=[4,3,2,1];
end
    
end

