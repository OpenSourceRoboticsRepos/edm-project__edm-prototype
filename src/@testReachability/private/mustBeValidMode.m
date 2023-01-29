function mustBeValidMode(modeIn)
    % Check for Valid input as mode for calculation
    mustBeMember(modeIn,{'hardSkip','softSkip','nonSkip'});
end

