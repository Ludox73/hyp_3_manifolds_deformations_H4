norme=zeros(num_int,11);

% angolo_alpha=zeros(1,quanti_z);

    for mom=1:1000
        
        Angoli=[0,2*a_1(mom),2*a_1(mom),2*b_1(mom),2*a_1(mom),2*a_1(mom)];
%         Angoli=zeros(1,6);
        
        Rapporti=[z_1(mom), w_2(mom), z_1(mom),w_1(mom),z_2(mom),w_1(mom)];
        
        v_2=zeros(3,7);
        v_2(:,1)=[1;0;0];
        v_2(:,2)=[real(Rapporti(1));imag(Rapporti(1));0];
        

        for k=3:7
            Ma=Mat_ort(v_2(:,k-2),v_2(:,k-1));
            Rot=[1,0,0; 0, cos(Angoli(k-1)),-sin(Angoli(k-1)) ; 0, sin(Angoli(k-1)),cos(Angoli(k-1))];
            v_2(:,k)=Ma'*Rot'*[real(Rapporti(k-1));imag(Rapporti(k-1));0]*norm(v_2(:,k-1));
        end
% v_2
        
%         angolo_alpha(mom)= acos(v(2:3,10)'*v(2:3,2)/(norm(v(2:3,10))*norm(v(2:3,2))));
%         subplot(1,3,1);

        [asss,das]=view();
        for itr=1:6
            
        fill3([v_2(1,itr)', v_2(1,itr+1)', 0],[v_2(2,itr)', v_2(2,itr+1)', 0],[v_2(3,itr)', v_2(3,itr+1)', 0],[1,itr*0.09,0])
        if itr==1
            hold on
            xlim([-2,2]);
            ylim([-2,2]);
            zlim([-2,2]);
        end
        end
        hold off
        
        view([asss,das]);
        drawnow
        


            

    end