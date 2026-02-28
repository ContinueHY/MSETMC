function [alpha] = update_alpha(cnt,num_view)
tmp = ones(num_view,1)./cnt;
total = 0;
for i=1:num_view
    total = total+tmp(i);
end
alpha = tmp/total;
end

