vertici_dis=zeros(3,totale_tetraedri);
vertici_dis_rossi=zeros(3,totale_tetraedri);
inf=[0;0;0;-1];
figure
for k=1:totale_tetraedri
    if norm(Tetraedri(:,1,k)-inf)==0 | norm(Tetraedri(:,2,k)-inf)==0 | norm(Tetraedri(:,3,k)-inf)==0 | norm(Tetraedri(:,4,k)-inf)==0
    vertici_dis_rossi(:,(k-1)*4+1:k*4)=Tetraedri(1:3,:,k);
    else
        vertici_dis(:,(k-1)*4+1:k*4)=Tetraedri(1:3,:,k);
    end
end

[asss,das]=view();
hold on
plot3(vertici_dis(1,:),vertici_dis(2,:),vertici_dis(3,:),'.','color','b')
plot3(vertici_dis_rossi(1,:),vertici_dis_rossi(2,:),vertici_dis_rossi(3,:),'.','color','r')
hold off
% xlim([-10,10]);
% ylim([-10,10]);
% zlim([-10,10]);

view([asss,das]);

drawnow
