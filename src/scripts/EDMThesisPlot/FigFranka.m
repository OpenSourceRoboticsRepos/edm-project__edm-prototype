function f = FigFranka(robotMapsClass,iLocalPosition,iLocalRotation,iGlobalPosition,iSection)
    % FigFranka(robotMapsClass,3,1,iGlobalPosition,4)
    % constants
    markSize = 15;
    
    % extract data
    robotColumn = robotMapsClass.commonDataSlot.robotParameters.robotColumn;
    configSolColumn = robotMapsClass.generateMapSlot.dataList.testDexterity.dataList.configSolColumn;

    positionRow = robotMapsClass.commonDataSlot.positionRow;
    positionRowX = positionRow(:,1);
    positionRowY = positionRow(:,2);
    positionRowZ = positionRow(:,3);
    nSection = robotMapsClass.generateMapSlot.dataList.testDexterity.dataList.nSection;

    % plotting
    f = figure();
    f.Position = [210,250,1075,250];
    axm(1) = subplot(2,2,1,'parent',fm);
    axm(2) = subplot(2,2,2,'parent',fm);
    axm(3) = subplot(2,2,3,'parent',fm);
    axm(4) = subplot(2,2,4,'parent',fm);
 
    for iFlip=1:maxFlip
        fo(iFlip) = figure(iFlip);
        setRenderer(fo);
        configSol1= squeeze(configSolColumn(:,iLocalPosition,iLocalRotation,iGlobalPosition,iSection,iFlip));
        ax1 = show(robotColumn,configSol1);
        setDisplay(ax1,'Flipped solution 1');
        moveToGraph(ax1,axm1,fo1,fm);
    end
end

function axcp = moveToGraph(axo,axm,fo,fm)
    axcp = copyobj(axo, fm);
    set(axcp,'Position',get(axm,'position'));
    delete(axm);
    delete(fo);
end
