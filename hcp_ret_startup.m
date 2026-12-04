function [] = hcp_ret_startup(exp_env)
% 
% Script to add paths and toolbox dependencies prior to running the
% experiment. Requires user to tell what environment we are in: 
%  (1) 3T MRI @ York
%  (2) BSB psychophysics room
%  (3) EK office 
%  (4) Other  -- if other, user needs to be change the path in Matlab to the root of their local hcp_ret code folder

if ~exist('exp_env','var')
    exp_env = []; % can be 1:'3TMRI', 2:'pproom', 2:'office', 4:'other'
end

% Ask the user what environment we are in
if isempty(exp_env)
   exp_env = input('Where are we running the HCP retinotopy experiment?  1: 3T MRI scanner at York   2: BSB psychophysics room   3: EK office   4: other \n');
elseif ~isempty(exp_env) 
    % Check if inputs are either 1, 2, or 3
    assert(isequal(length(exp_env),1))
    assert(ismember(exp_env,[1,2,3,4]))
end
    

% Define paths
switch exp_env
    
    case 1 % 3T MRI @ York
        hcp_ret_dir  = '';                          % where does hcp ret code live?
        knkutils_dir = '';                          % where does knk utils code live?
        ptb_dir      = '';                          % where does ptb code live?
        edf2asc_func = '';                          % where does edf2asc converter function live?
    case 2 % BSB psychophysics room
        hcp_ret_dir  = '';
        knkutils_dir = '';
        ptb_dir      = '';
        edf2asc_func = '';
    case 3 % EK office
        hcp_ret_dir  = '~/code/git/hcp_ret';
        knkutils_dir = '~/code/git/toolboxes/knkutils';
        ptb_dir      = '~/code/git/Psychtoolbox-3-e5d33b81919ea293502585d9aa2d26f0d8071e8e';
        edf2asc_func = '';
    case 4 % other
        if exist('hcpret_rootPath','file')
            hcp_ret_dir = hcpret_rootPath;
        else
            error('Please navigate to hcp ret folder on your local machine!\n')
        end
        % assuming knkutils and ptb code lives in the same folder tree as 
        % hcp ret code
        knkutils_dir = fullfile(fileparts(hcpret_rootPath),'knkutils');
        ptb_dir      = fullfile(fileparts(hcpret_rootPath),'Psychtoolbox-3');
        edf2asc_func = []; % assume we don't do eyetracking
end


added_paths = {};

% Add knkutils toolbox
if ~exist('pton','file')
    addpath(genpath(knkutils_dir))
    added_paths = cat(1,added_paths,{knkutils_dir});
end

% Add vcd-stim toolbox
if ~exist('runretinotopy_YorkU','file')
    addpath(genpath(hcp_ret_dir))
    added_paths = cat(1,added_paths,{hcp_ret_dir});
end

% Add PTB toolbox
if ~exist('Screen','file')
    addpath(genpath(ptb_dir))
    added_paths = cat(1,added_paths,{ptb_dir});
end

% Add location of edf2asc converter 
if ~exist('edf2asc','file') && ~isempty(edf2asc_func)
    pth = strcat([edf2asc_func ':/usr/bin/:/bin:/usr/sbin:/sbin']);
    if ~isequal(getenv('PATH'),pth)
        setenv('PATH',pth);
        added_paths = cat(1,added_paths,{pth});
    end    
end


% Go to root of vcd-stim folder
cd(hcp_ret_dir)

% Tell user what we did. If we didn't add any paths, we don't say anything..
if ~isempty(added_paths)
    fprintf('The following folders have been added to the path: \n')
    fprintf('%s\n',added_paths{:})
end




