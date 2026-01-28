% [f1,f2] = plotFakeHalf(positionRow,positionRowExtended,solutionFlag,manipMatrix)
%    saveas(f1,'NS_3D','fig');
%    saveas(f1,'NS_3D','svg');
%    saveas(f2,'Mani_3D','fig');
%    saveas(f2,'Mani_3D','svg');
function [f1,f2] = plotFakeHalf(positionRow,positionRowExtended,solutionFlag,manipMatrix)
    
    sizeMark = 50;
    displayoptions = {'MarkerEdgeColor','black'};
    colormapValue = getColorMap();

    nullspaceADD = squeeze(sum(solutionFlag(:,:,:,:,1) == 1,[1,2,4]));
    nullspaceIndex = normalize(nullspaceADD, 'range');

    manipMatrix(manipMatrix==0) = NaN;
    manipIndex = squeeze(median(manipMatrix,[1,2,4],'omitnan'));
    manipIndex(isnan(manipIndex)) = 0;
    manipIndex = normalize(manipIndex, 'range');

    %togethorIndex = nullspaceIndex.*manipIndex;

    positionRowSmallerY = positionRowExtended(positionRowExtended(:,2)<0,:);
    largerMask = sqrt(sum((positionRowSmallerY-[0,0,0.4]).^2,2))>0.8;
    positionRowSmallerY = positionRowSmallerY(largerMask,:);
    positionRowValueX = [positionRow(:,1);positionRowSmallerY(:,1)];
    positionRowValueY = [positionRow(:,2);positionRowSmallerY(:,2)];
    positionRowValueZ = [positionRow(:,3);positionRowSmallerY(:,3)];
    nullspaceIndex = [nullspaceIndex;zeros(size(positionRowSmallerY,1),1)];
    manipIndex = [manipIndex;zeros(size(positionRowSmallerY,1),1)];

    f1 = figure();
    f1.Renderer =  'painters';
    ax1 = axes(f1);
    scatter3(ax1,positionRowValueX,positionRowValueY,positionRowValueZ,sizeMark,nullspaceIndex,"filled",displayoptions{:});
    colormap(ax1,colormapValue);
    colorbar(ax1);
    xlabel(ax1,'x');
    ylabel(ax1,'y');
    zlabel(ax1,'z');
    title(ax1,'Number of NS solution');
    view(ax1,-161.2304347826087,14.882804209730409);
    grid(ax1,"off");

    f2 = figure();
    f2.Renderer =  'painters';
    ax2 = axes(f2);
    scatter3(ax2,positionRowValueX,positionRowValueY,positionRowValueZ,sizeMark,manipIndex,"filled",displayoptions{:});
    colormap(ax2,colormapValue);
    colorbar(ax2);
    xlabel(ax2,'x');
    ylabel(ax2,'y');
    zlabel(ax2,'z');
    title(ax2,'Manipulability');
    view(ax2,-161.2304347826087,14.882804209730409);
    grid(ax2,"off");

    % f3 = figure();
    % ax3 = axes(f3);
    % scatter3(ax3,positionRowValueX,positionRowValueY,positionRowValueZ,size,togethorIndex,"filled",displayoptions{:});
end

function colorbarMark = getColorMap()
%GETJETCOLORBAR 
    colorbarMark=jet;
    colorbarMark=flipud(colorbarMark);
    colorbarMark=colorbarMark(floor(size(colorbarMark,1)*0.1):floor(size(colorbarMark,1)*0.9),:);
end
