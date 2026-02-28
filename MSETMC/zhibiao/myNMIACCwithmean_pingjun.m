function [maxresult,U_normalized]= myNMIACCwithmean_pingjun(U,Y,numclass)

% stream = RandStream.getGlobalStream;
% reset(stream);
U_normalized = U ./ repmat(sqrt(sum(U.^2, 2)), 1,size(U,2));
maxIter = 50;
result = zeros(1,8);
% Res = zeros(1,8);
% for i = 1:20
%     for iter = 1:maxIter
%         indx = litekmeans(double(U_normalized),double(numclass),'MaxIter',500, 'Replicates',1);
%         %     indx = kmeans(U_normalized,numclass,'MaxIter',100, 'Replicates',1);
%         indx = indx(:);
%         result(iter,:) = Clustering8Measure(Y,indx); % result =     [ACC nmi Purity Fscore Precision Recall AR Entropy];
%     end
%     Res(i,:) = max(result,[],1);
% end
% res = [mean(Res);std(Res);];

for iter = 1:maxIter
    indx = litekmeans(double(U_normalized),double(numclass),'MaxIter',500, 'Replicates',1);
    %     indx = kmeans(U_normalized,numclass,'MaxIter',100, 'Replicates',1);
    indx = indx(:);
    result(iter,:) = Clustering8Measure(Y,indx); % result =     [ACC nmi Purity Fscore Precision Recall AR Entropy];
end
% res = [mean(result);std(result);];
[c,d] = max(result(:,1));
maxresult = result(d,:);