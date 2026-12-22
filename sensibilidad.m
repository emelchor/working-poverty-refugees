function sensibilidad(X,Y,B,T3)
% Independent balanced-panel sensitivity checks. No external toolboxes.
D=kron(eye(5),ones(31,1)); Z=[ones(155,1) X];
L=[Z D(:,1:4)-D(:,5)];
terms=["Constant","Unemployment","LabourForce","OwnAccount","Refugees","ODA"];
rows=cell(0,10);
for j=1:4
 y=Y(:,j);
 for spec=["PW","PW_country","RE_AR1"]
  A=Z;
  if spec=="PW_country", A=L; end
  if spec=="RE_AR1"
   % One-step within residual autocorrelation.
   r=reshape(y-L*(L\y),31,5);
   rho=31/30*sum(r(2:end,:).*r(1:end-1,:),'all')/sum(r.^2,'all');
  else
   r=reshape(y-A*(A\y),31,5);
   rho=mean(sum(r(2:end,:).*r(1:end-1,:))./sum(r(1:end-1,:).^2));
  end
  assert(abs(rho)<1)
  J=eye(31)-rho*diag(ones(30,1),-1);
  J(1,1)=sqrt(1-rho^2);
  P=kron(eye(5),J);
  a=P*A; c=P*y;
  if spec=="RE_AR1"
   % Moment estimates from transformed within slopes, common intercept.
   G=P*D; U=eye(155)-G*((G'*G)\G');
   slope=(U*a(:,2:6))\(U*c);
   e=c-a(:,2:6)*slope; h=a(:,1); e=e-h*(h\e);
   s2=norm(U*e)^2/150;
   tau=max(0,(norm((eye(155)-U)*e)^2-5*s2)/sum(G.^2,'all'));
   R=chol(s2*eye(155)+tau*(G*G'),'lower');
   a=R\a; c=R\c; b=a\c; V=(a'*a)\eye(6);
  else
   b=a\c; e=c-a*b;
   Omega=kron(diag(mean(reshape(e,31,5).^2)),eye(31));
   K=(a'*a)\a'; V=K*Omega*K';
  end
  for k=1:6
   se=sqrt(V(k,k));
   rows(end+1,:)={j,spec,terms(k),rho,B(k,j),b(k),se,b(k)/se,erfc(abs(b(k)/se)/sqrt(2)),abs(b(k)-T3(k,j))<.0005};
  end
 end
end
t=cell2table(rows,'VariableNames',{'Model','Specification','Term','Rho','Baseline','Estimate','SE','Z','Pnormal','MatchesPrint'});
writetable(t,'sensitivity.csv')
end
