function replicar_A4(archivo)
% MATLAB R2024b. Entrada original de Zenodo 10.5281/zenodo.7436115.
if nargin==0, archivo='dataset.xlsx'; end
A=readmatrix(archivo,'Range','A3:W157');
pais=readcell(archivo,'Range','B3:B157');
assert(isequal(pais,repelem({'Egypt';'Iraq';'Jordan';'Lebanon';'Turkiye'},31)))
assert(isequal(A(:,1),repmat((1991:2021)',5,1)))
X=A(:,[15 17 16 5 23]); Y=A(:,19:22);
assert(all(isfinite([X Y]),'all'))
D=kron(eye(5),ones(31,1)); M=eye(155)-D*D'/31;
Z=[ones(155,1) X]; L=[Z D(:,1:4)-D(:,5)];
C=corrcoef([Y X]); C=C(1:4,5:end);
disp(C)
T1=[-.112 -.201 -.038 -.221 .772;-.186 -.149 -.275 -.465 .160;-.144 -.104 -.306 -.546 -.063;-.081 .621 .564 .198 -.260];
writematrix([T1 C C-T1],'correlaciones.csv')
B=[]; S=[]; R=[]; H=[]; W=[]; F=[]; Q=[];
for j=1:4
 y=Y(:,j); b=Z\y; u=y-Z*b; f=L\y; e=y-L*f;
 vp=u'*u/149; vf=e'*e/145;
 Vp=vp*((Z'*Z)\eye(6)); Vf=vf*((L'*L)\eye(10));
 % Hausman sin sigmamore, RE con varianza entre paises nula.
 delta=f(2:6)-b(2:6); h=delta'*((Vf(2:6,2:6)-Vp(2:6,2:6))\delta);
 H(j)=h;
 % Wald modificado por grupo y LM unilateral
 E=reshape(e,31,5).^2;
 W(j)=sum((mean(E)-mean(E,'all')).^2./(var(E)/31));
 lm(j)=155/60*max(0,sum((D'*u).^2)/(u'*u)-1)^2;
 % Wooldridge en primeras diferencias, errores agrupados por pais
 dx=diff(reshape(X,31,5,5)); dx=reshape(dx,150,5);
 dy=diff(reshape(y,31,5)); dy=dy(:);
 v=reshape(dy-dx*(dx\dy),30,5);
 a=v(1:end-1,:); c=v(2:end,:); r=a(:)\c(:);
 se2=5/4*sum(sum(a.*(c-r*a)).^2)/sum(a.^2,'all')^2;
 Q(j)=(r+.5)^2/se2;
 if j==1
  fprintf('LM %.8f\n',lm(1))
  g=b; V=Vp; wald=b(2:end)'*(Vp(2:end,2:end)\b(2:end));
 else
  g=f(1:6); V=Vf(1:6,1:6);
  F(:,j-1)=[(norm(M*y)^2-e'*e)/5/vf;(u'*u-e'*e)/4/vf];
 end
 B(:,j)=g; S(:,j)=g./sqrt(diag(V)); z=corrcoef(M*y,M*Z*g); R(j)=z(1,2)^2;
end
format long g
disp([H;W;Q;R]);disp(B);disp(S);disp(F);disp(wald)
T3=[1.142 7.116 -.479 -5.270;-.217 -.045 -.062 -.164;-.008 -.253 .054 1.152;-.061 .584 1.145 -1.757;-.025 .022 -.031 -.012;.068 .032 -.037 -.062];
TS=[2.66 3.05 -.25 -1.46;-.99 -.87 -1.48 -2.07;-.55 -3.12 .81 9.18;-1.83 3.66 8.72 -7.11;-4.69 .56 -.96 -.20;15.68 3.46 -4.90 -4.35];
writematrix([T3 B B-T3],'coeficientes.csv')
writematrix([TS S S-TS],'estadisticos.csv')
writematrix([H;lm(1) W(2:4);Q;R;wald F(1,:);NaN F(2,:)],'pruebas.csv')
P=[8.31 163.13 148.36 6605.96;0 1162.33 12.860 45.460;435.50 20.531 25.34 62.014;.631 .26 .433 .584;312.30 10.19 22.12 40.74;NaN 36.62 123.38 96.82];
dec=[2 2 2 2;3 2 3 3;2 3 2 3;3 2 3 3;2 2 2 2;2 2 2 2];
calc=[H;lm(1) W(2:4);Q;R;wald F(1,:);NaN F(2,:)];
names=["Constante","Desempleo","Actividad","Cuenta propia","Refugiados","AOD"];
pr=["Hausman","LM o Wald","Wooldridge","R2 within","Wald o F global","F paises"];
rows=cell(0,6);
for j=1:4
 for k=1:6
  if k>1, rows(end+1,:)={1,j,names(k),T1(j,k-1),C(j,k-1),3}; end
  if isfinite(P(k,j)), rows(end+1,:)={2+(k>3),j,pr(k),P(k,j),calc(k,j),dec(k,j)}; end
  rows(end+1,:)={3,j,"B "+names(k),T3(k,j),B(k,j),3};
  rows(end+1,:)={3,j,"t/z "+names(k),TS(k,j),S(k,j),2};
 end
end
out=cell2table(rows,'VariableNames',{'Tabla','Modelo','Indicador','Publicado','MATLAB','Decimales'});
out.Coincide=abs(out.MATLAB-out.Publicado)<0.5*10.^(-out.Decimales);
disp(out(~out.Coincide,:))
writetable(out,'comparacion.csv')
assert(height(out)==91 && nnz(out.Coincide)==86)
sensibilidad(X,Y,B,T3)
end
