function M = EDMValueVideo(robotMapsClass,direction,rotation,position,flip)
    % kuka 1 1 181 (3366) (3211-4389)
    % franka 1 1 809 1
    arguments
        robotMapsClass
        direction
        rotation
        position
        flip
    end

    %robotColumn = robotMapsClass.commonDataSlot.robotParameters.robotColumn;
    robotColumn = loadrobot('frankaEmikaPanda','DataFormat','column');
    configSolColumn = robotMapsClass.generateMapSlot.dataList.testDexterity.dataList.configSolColumn;
    solutionFlag = robotMapsClass.generateMapSlot.dataList.testDexterity.dataList.solutionFlag;
    robotName = robotMapsClass.commonDataSlot.robotParameters.robotName;
    nullspaceNum = 24;

    f = figure();
    M(nullspaceNum) = struct('cdata',[],'colormap',[]);


    for i = 1:24
        ax.NextPlot = 'replaceall';
        ax = plotRobotBase(f,robotName);
        xlim(ax,[-0.9,0.9])
        ylim(ax,[-0.9,0.9])
        zlim(ax,[-0.1,1.15])
        view(ax,-37.5,30)
        ax.CameraViewAngle = 4.466004766932223;
        ax.NextPlot = 'add';
        configSol = [squeeze(configSolColumn(:,direction,rotation,position,i,flip));0;0];
        color = ''; %#ok<NASGU>
        switch solutionFlag(direction,rotation,position,i,flip)
            case 1
                color = 'green';
            otherwise
                color = [0.5,0.5,0.5];
        end
        plotRobotWithColor(ax,robotColumn,robotName,configSol,color);
        
        txt = ''; 
        switch solutionFlag(direction,rotation,position,i,flip)
            case 1
                txt = {'feasible'};
            case 3
                txt = {'infeasible:','joint limit'};
            case 4
                txt = {'infeasible:','self-collision'};
        end

        text(0.2,1.5,txt','FontSize',14)
        M(i) = getframe(f);
    end
end

