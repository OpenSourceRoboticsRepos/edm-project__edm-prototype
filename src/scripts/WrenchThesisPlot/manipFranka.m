function manip = manipFranka(config)
    %#codegen
    robotColumnIn=loadrobot('frankaEmikaPanda','DataFormat','column');
    removeBody(robotColumnIn,'panda_hand');

    J = geometricJacobian(robotColumnIn,config,'panda_link8');
    manip = sqrt(det(J*J'));
end

