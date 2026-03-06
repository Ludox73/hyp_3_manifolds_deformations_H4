function Mat = Matrice_cambio_base_rigida(V,W)
%MATRICE_CAMBIO_BASE Summary of this function goes here
%   Detailed explanation goes here
Col1=V(:,1)/norm(V(:,1));
Col2=(V(:,2)-Col1'*V(:,2)*Col1)/norm((V(:,2)-Col1'*V(:,2)*Col1));

if rank([V(:,1),V(:,2),[0;0;1]])==3
    aus=[0;0;1];
    Col3=(aus-Col1'*aus*Col1)/norm(aus-Col1'*aus*Col1);
    Col3=-(Col3-Col2'*Col3*Col2)/norm(Col3-Col2'*Col3*Col2);

else
    if rank([V(:,1),V(:,2),[0;1;0]])==3
    aus=[0;1;0];
    Col3=(aus-Col1'*aus*Col1)/norm(aus-Col1'*aus*Col1);
    Col3=(Col3-Col2'*Col3*Col2)/norm(Col3-Col2'*Col3*Col2);
    else
        aus=[1;0;0];
    Col3=(aus-Col1'*aus*Col1)/norm(aus-Col1'*aus*Col1);
    Col3=(Col3-Col2'*Col3*Col2)/norm(Col3-Col2'*Col3*Col2);
    end
end


ACol1=W(:,1)/norm(W(:,1));
ACol2=(W(:,2)-ACol1'*W(:,2)*ACol1)/norm((W(:,2)-ACol1'*W(:,2)*ACol1));

if rank([W(:,1),W(:,2),[0;0;1]])==3
    aus=[0;0;1];
    ACol3=(aus-ACol1'*aus*ACol1)/norm(aus-ACol1'*aus*ACol1);
    ACol3=(ACol3-ACol2'*ACol3*ACol2)/norm(ACol3-ACol2'*ACol3*ACol2);

else
    if rank([W(:,1),W(:,2),[0;1;0]])==3
    aus=[0;1;0];
    ACol3=(aus-ACol1'*aus*ACol1)/norm(aus-ACol1'*aus*ACol1);
    ACol3=(ACol3-ACol2'*ACol3*ACol2)/norm(ACol3-ACol2'*ACol3*ACol2);
    else
        aus=[1;0;0];
    ACol3=(aus-ACol1'*aus*ACol1)/norm(aus-ACol1'*aus*ACol1);
    ACol3=(ACol3-ACol2'*ACol3*ACol2)/norm(ACol3-ACol2'*ACol3*ACol2);
    end
end


Mat1=[Col1,Col2,Col3];
Mat2=[ACol1,ACol2,ACol3];

Mat2'*Mat2
Mat1'*Mat1

Mat=Mat2*Mat1^(-1);
Mat=Mat*norm(W(:,1))/norm(V(:,1));


V(:,1)
W(:,1)
AAAAAAAAAAA=norm(Mat*V(:,1)-W(:,1))
% 
% if norm(Mat*V(:,3)-W(:,3)) > 10^-1
%     Mat(:,3)=-Mat(:,3);
%     if norm(Mat*V(:,3)-W(:,3)) > 10^-1
%         
%         x='Attenzione'
%     end
% end


end

