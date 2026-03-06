function A = Mat_ort_2(v1,v2)
%UNTITLED2 A è l'unica matrice ortogonale positiva che manda v2 in 1,0,0 e il
%piano spannato da v1 e v2 nel piano x,y e v1 lo manda in un punto con y
%POSITIVA

A=zeros(3,3);
A(:,1)=v2/norm(v2);
A(:,2)=(v1-(v1'*A(:,1))*A(:,1));
A(:,2)=A(:,2)/norm(A(:,2));
A(:,2)=A(:,2);

c=[0;0;1];
if rank([A(:,1:2),c], 0.1)==3
    A(:,3)=(c-(c'*A(:,1))*A(:,1));
    A(:,3)=(A(:,3)-(A(:,3)'*A(:,2))*A(:,2));
    A(:,3)=A(:,3)/norm(A(:,3));
else
    c=[0;1;0];
    if rank([A(:,1:2),c],0.1)==3
        A(:,3)=(c-(c'*A(:,1))*A(:,1));
        A(:,3)=(A(:,3)-(A(:,3)'*A(:,2))*A(:,2));
        A(:,3)=A(:,3)/norm(A(:,3));
    else
        c=[1;0;0];
            A(:,3)=(c-(c'*A(:,1))*A(:,1));
            A(:,3)=(A(:,3)-(A(:,3)'*A(:,2))*A(:,2));
            A(:,3)=A(:,3)/norm(A(:,3));
    end
end

if det(A)<0
    A(:,3)=-A(:,3);
end

if norm(A*A' - eye(3)) > 10^-2
    c='Errore' %#ok<NOPRT>
    A*A'
end

A=A';

end

