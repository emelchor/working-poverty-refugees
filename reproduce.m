function reproduce()
% Run from the repository root. Download only the published workbook.
file='dataset.xlsx';
if ~isfile(file)
 websave(file,'https://zenodo.org/api/records/7436115/files/dataset.xlsx/content',weboptions('Timeout',60));
end
fid=fopen(file,'rb'); bytes=fread(fid,Inf,'*uint8'); fclose(fid);
md=java.security.MessageDigest.getInstance('SHA-256');
digest=lower(reshape(dec2hex(typecast(md.digest(typecast(bytes,'int8')),'uint8'),2)',1,[]));
assert(strcmp(digest,'31a3b9a2122c6b309441f48340e985b4a1d9e43f8e773e3f0251762b7a6a9898'),'Check dataset.xlsx against Zenodo 7436115.')
replicar_A4(file)
for name=["comparacion.csv","sensitivity.csv"]
 ref=readtable(fullfile('reference',name)); current=readtable(name);
 assert(isequal(size(ref),size(current)))
 for col=1:width(ref)
  x=ref{:,col}; y=current{:,col};
  if isnumeric(x)
   assert(all(abs(x-y)<1e-7*(1+abs(x))))
  else
   assert(isequal(x,y))
  end
 end
end
disp('Verified 91 comparisons and 72 sensitivity estimates.')
end
