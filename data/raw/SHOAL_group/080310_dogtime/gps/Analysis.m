%% Analysis
clear all; clc
files = dir('*.dat');


for ii = 1:length(files);
    clear data
    data = load(files(ii).name);
    
    frames{ii} = data(:,1);% - min(data(:,1)-1);
    x{ii} = data(:,2);
    y{ii} = data(:,3);
    
end

for ii = 1:47
    newframes{ii} = frames{ii} - min(frames{2}-1);
end


%%
for ii = 2:47
    minsx(ii) = min(x{ii});
    minsy(ii) = min(y{ii});
    maxsx(ii) = max(x{ii});
    maxsy(ii) = max(y{ii});
    
end

minx = min(minsx(2:end));
maxx = max(maxsx);
miny = min(minsy(2:end));
maxy = max(maxsy);

%%

newx = NaN(4000,47);
newy = NaN(4000,47);

for ii = 2:47
    
    for t = 1:4000
        
        ind = find(newframes{ii}==t);
        if isempty(ind)==0;
            newx(t,ii) = x{ii}(ind);
            newy(t,ii) = y{ii}(ind);
        else
        end
        
    end
end

%%
for t = 1:4344
    clf
    dogt = find(newframes{1}==t);
    if isempty(dogt)==0
        plot(y{1}(dogt),x{1}(dogt),'ro','MarkerSize',5)
        hold on
        axis([minx maxx miny maxy]);
    else
    end
    
    
    for ii = 2:47;
        
        dogt = find(newframes{1}==t);
        if isempty(dogt)==0
            plot(y{1}(dogt),x{1}(dogt),'ro','MarkerSize',5)
            hold on
            axis([minx maxx miny maxy]);
        else
        end
        
        
        ind = find(newframes{ii}==t);
        
        if isempty(ind)==0
            
            plot(x{ii}(ind),y{ii}(ind),'o','MarkerSize',5);
            hold on
            axis([minx maxx miny maxy]);
        else
        end
        
    end
    
    pause(0.00000005);
    
end


%% Distance to centroid

frames = [1305:1344];
clear d2c
for ii = 2:47
    
    for t = 2%:length(frames);
        
        meanx = nanmean(newx(frames(t),:));
        meany = nanmean(newy(frames(t),:));
               
        d2c(t,ii) = sqrt((newx(frames(t),ii) - meanx).^2 + (newy(frames(t),ii) - meany).^2);
        
    end
end

for ii = 1:47
    plot(d2c(:,ii))
    hold on
    
    
end




