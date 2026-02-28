close all; clear all; clc
warning off;
addpath(genpath('./'));
folder_path = 'C:\算法\datasete\single';
mat_files = dir(fullfile(folder_path, '*.mat'));



for j = 1:numel(mat_files)
    %% load dataset_name
    % 获取当前 .mat 文件的完整路径
    dataset_name = mat_files(j).name;
    dataset_name = strrep(dataset_name, '.mat', '');
    disp(dataset_name);
    file_path_dataset = fullfile(folder_path, mat_files(j).name);
    data = load(file_path_dataset);
    
    
    % 设置保存文件的路径（单独和汇总）修改——————————————————————————————————————————————————
    file_path_guocheng = 'C:\算法\互自步想法\互自步想法_自步方式1+单边互自步+张量\test_guocheng.xlsx';
    file_path_result = 'C:\算法\互自步想法\互自步想法_自步方式1+单边互自步+张量\test_result.xlsx';
    file_path_huizong = 'C:\Users\宇哥\Desktop\服务器数据.xlsx';
    file_path_duibi = 'C:\Users\宇哥\Desktop\MSETMC_duibi.xlsx';
    start_row_wenben = 3;
    
    
    %% 创建单独数据集的工作表
    if exist(file_path_guocheng, 'file')
        % 如果文件存在，获取所有工作表的名字
        [~, sheets1] = xlsfinfo(file_path_guocheng);
        if any(strcmp(sheets1, dataset_name))
            disp('工作表已存在');
        else
            % 如果不存在，创建一个新的名为 'data' 的工作表
            data1 = table({dataset_name});
            writetable(data1, file_path_guocheng, 'Sheet', dataset_name);
            disp('已创建新的工作表');
        end
    end
    if exist(file_path_result, 'file')
        % 如果文件存在，获取所有工作表的名字
        [~, sheets1] = xlsfinfo(file_path_result);
        if any(strcmp(sheets1, dataset_name))
            disp('工作表已存在');
        else
            % 如果不存在，创建一个新的名为 'data' 的工作表
            data1 = table({dataset_name});
            writetable(data1, file_path_result, 'Sheet', dataset_name);
            disp('已创建新的工作表');
        end
    end
    
    
    %% 传如数据集的标签、类、视图个数、对矩阵的行列进行旋转，或对数据做标准化
    gt=data.Y;
    num_cluster = length(unique(gt));
    num_view = length(data.X);
    num_sample = size(data.X{1},1);
    disp(num_sample);
    fea=cell(num_view,1);
    for v=1:num_view
        fea{v}=data.X{v};
    end
    num_view = length(fea);
    for v=1:num_view
        fea{v} = zscore(fea{v})';
    end
    
    %% 设置参数 修改————————————————————————————————————————————————————————————————
    beita = 1;
    gama = 1;
    kesi = [0.00000000000001,0.000000001,0.000001,0.00001,0.0001,0.5,0.1,1,10,50,100,1000,1000000,10000000];
    kesi = 500;
    m = 1;
    
    
    %% 循环输入参数跑代码并写入单个数据集工作表
    fprintf('Please wait a few minutes\n');
    result = zeros(1,13);
    for ip = 1:length(m)
        for id = 1:length(beita)
            for ir = 1:length(gama)
                for is = 1:length(kesi)
                    tic;
                    Z = main(num_cluster,fea,beita(id),gama(ir),m(ip)*num_cluster,kesi(is),1,1);%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
                    time=toc;
                    Z1 = zeros(m(ip)*num_cluster,num_sample);
                    for i=1:num_view
                        Z1 = Z1 + Z{i};
                    end
                    [left,~,right] = svd(Z1,'econ');
                    Z_avg = left*right';
                    disp(size(Z_avg))
                    [res,G_normalized] = myNMIACCwithmean(Z_avg',data.Y,num_cluster);
                    fprintf('num_p:%d\t beita:%d\t gama:%d\t kesi:%d\t Res:%12.6f %12.6f %12.6f %12.6f \tTime:%12.6f \n',[m(ip) beita(id) gama(ir) kesi(is) res(1) res(2) res(2) res(4) time]);
                    %写入文件
                    %                     xlswrite(file_path_guocheng, [res(1) res(2) res(3) res(4) res(5) res(6) res(7) res(8) time m(ip) kesi(is)], string(dataset_name), ['B' num2str(start_row_wenben)]);
                    %                     disp('新数据已成功追加到 output.xlsx 文件中。');
                    %                     start_row_wenben = start_row_wenben + 1;
                    if(res(1)>result(1))
                        result = [res(1) res(2) res(3) res(4) res(5) res(6) res(7) res(8) time m(ip)  kesi(is)];
                    end
                end
            end
        end
    end
    %     xlswrite(file_path_result, result, string(dataset_name), ['B' num2str(start_row_wenben)]);
    
    %% 调用10次最好的参数并求平均值和方差,注意写入的行数
%     Res = zeros(10,8);
%     time = 0;
%     for idx = 1:10
%         disp(['计算次数:', num2str(idx)]);
%         tic;
%         Z = main(num_cluster,fea,1,1,result(10)*num_cluster,result(11),1,1);%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%         temp = toc;
%         time = time + temp;
%         Z1 = zeros(result(10)*num_cluster,num_sample);
%         for i=1:num_view
%             Z1 = Z1 + Z{i};
%         end
%         [left,~,right] = svd(Z1,'econ');
%         Z_avg = left*right';
%         disp(size(Z_avg))
%         Res(idx,:) = myNMIACCwithmean_pingjun(Z_avg',data.Y,num_cluster);
%     end
%     time = time/10;
%     res = [mean(Res);std(Res)];
%     vector = [time;time];
%     res_1 = [res,vector];
%     xlswrite(file_path_duibi, res_1, string(dataset_name), ['B' num2str(58)]);
%     disp('新数据已成功追加到 MSETMC_duibi.xlsx 文件中。');
%     [c,d] = max(Res(:,1));
%     maxresult = Res(d,:);
%     xlswrite(file_path_duibi, maxresult, string(dataset_name), ['B' num2str(60)]);
    %% 将ACC最大的结果写入总文件 注意写入的行数
    %     if exist(file_path_huizong, 'file')
    %         % 如果文件存在，获取所有工作表的名字
    %         [~, sheets] = xlsfinfo(file_path_huizong);
    %         if any(strcmp(sheets, dataset_name))
    %             disp('工作表已存在');
    %         else
    %             % 如果不存在，创建一个新的名为 'data' 的工作表
    %             data1 = table({dataset_name});
    %             writetable(data1, file_path_huizong, 'Sheet', dataset_name);
    %             disp('已创建新的工作表');
    %         end
    %     end
    % %     xlswrite(file_path_huizong, result,string(dataset_name), ['B' num2str(80)]);%修改行数
    %     disp('新数据已成功追加到总文件中。');
    clearvars -except folder_path mat_files file_path_huizong;
end