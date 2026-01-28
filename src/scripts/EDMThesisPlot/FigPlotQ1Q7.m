function f = FigPlotQ1Q7(robotMapsClass,position,direction,rotation,flip)
    configSolColumnSlice = squeeze(robotMapsClass.generateMapSlot.dataList.testDexterity.dataList.configSolColumn ...
        (:,direction,rotation,position,:,flip));
    configSolColumnSliceMod = configSolColumnSlice(:,[13:24,1:12]);

    f = figure("Position",[488,242,560,364.6]);
    set(f,'renderer','painters');
    a = axes(f);
    a.NextPlot = "add";
    C = colororder(a);
    style = {'LineWidth',2.8,'Marker','.','MarkerSize',12};

    for i = 1:7
        if configSolColumnSliceMod(i,12)>2.5 && configSolColumnSliceMod(i,13)<-2.5
            h(i) = plot(a,[-180+7.5:15:0,-0.01],[configSolColumnSliceMod(i,1:12),3.14],'Color',C(i,:),style{:});
            plot(a,[0.01,7.5:15:180-7.5],[-3.14,configSolColumnSliceMod(i,13:24)],'Color',C(i,:),style{:});
        elseif configSolColumnSliceMod(i,12)<-2.5 && configSolColumnSliceMod(i,13)>2.5
            h(i) = plot(a,[-180+7.5:15:0,-0.01],[configSolColumnSliceMod(i,1:12),-3.14],'Color',C(i,:),style{:});
            plot(a,[0.01,7.5:15:180-7.5],[3.14,configSolColumnSliceMod(i,13:24)],'Color',C(i,:),style{:});
        else
            h(i) = plot(a,[-180+7.5:15:0,7.5:15:180-7.5],configSolColumnSliceMod(i,:),'Color',C(i,:),style{:});
        end
    end
    
    legend(a,h,"q_"+string(1:7));
    xlim(a,[-180,180]);
    xlabel(a,"swivel angle(deg)");
    ylim(a,[-3.13,3.13]);
    ylabel(a,"joint(rad)");
end

