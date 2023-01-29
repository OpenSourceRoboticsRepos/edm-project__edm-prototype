[solutionFlagOut,configSolOut] = solutionFlagCheckMEX(solutionFlagCheckHandle,configSol);

if solutionFlagOut == 1
    solutionFlagTEMPTEST = solutionFlagOut;
    configSolColumnTEMPTEST=configSolOut;
    rotationSkipFlagTEMPTEST = true;
else
    solutionFlagTEMPTEST = solutionFlagOut;
end