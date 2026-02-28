function [maxresult,U_normalized]= myNMIACCwithmean(U,Y,numclass)

stream = RandStream.getGlobalStream;
reset(stream);
U_normalized = U ./ repmat(sqrt(sum(U.^2, 2)), 1,size(U,2));
% fea_normalized = NormalizeFea(U', 0); 
% U_normalized = fea_normalized';
maxIter = 50;
result = zeros(1,8);

for iter = 1:maxIter
    indx = litekmeans(double(U_normalized),double(numclass),'MaxIter',500, 'Replicates',1);
    %     indx = kmeans(U_normalized,numclass,'MaxIter',100, 'Replicates',1);
    indx = indx(:);
    result(iter,:) = Clustering8Measure(Y,indx); % result =     [ACC nmi Purity Fscore Precision Recall AR Entropy];
end
% res = [mean(result);std(result);];
[c,d] = max(result(:,1));
maxresult = result(d,:);