function [subfig_1_position_size,subfig_2_position_size,subfig_3_position_size] = my_tight_subplot(f2_1,f2_2,f2_3)
% MY_TIGHT_SUBPLOT 
%  
narginchk(2,3);
figs = nargin; %number of figs

%% getting property of fig position and size
subfig_1_position_size = get(f2_1,'Position');
subfig_2_position_size = get(f2_2,'Position');
if figs >2
    subfig_3_position_size = get(f2_3,'Position');
end
%% setting parameters
left_gap  = 0.08;
right_gap = 0.02;
top_gap   = 0.00;
bottom_gap = 0.0;
figs_gap  = 0.00;
text_height = 0.06;

%% reshaping 
subfig_1_position_size(1) = left_gap;
subfig_2_position_size(1) = left_gap;

subfig_1_position_size(3) = 1-left_gap-right_gap;
subfig_2_position_size(3) = 1-left_gap-right_gap;

fig_height = (1-text_height*figs*3-top_gap-bottom_gap-(figs-1)*figs_gap)/figs;
subfig_1_position_size(2) = 1-text_height-fig_height-top_gap;
subfig_2_position_size(2) = subfig_1_position_size(2)-figs_gap-fig_height-3*text_height;

subfig_1_position_size(4) = fig_height;
subfig_2_position_size(4) = fig_height;

set(f2_1,'Position',subfig_1_position_size);
set(f2_2,'Position',subfig_2_position_size);


if figs >2
    subfig_3_position_size(1) = left_gap;
    subfig_3_position_size(3) = 1-left_gap-right_gap;
    subfig_3_position_size(2) = subfig_2_position_size(2)-figs_gap-fig_height-3*text_height;
    subfig_3_position_size(4) = fig_height;
    set(f2_3,'Position',subfig_3_position_size);
end

end



