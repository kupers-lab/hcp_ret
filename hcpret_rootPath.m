function rootPath = hcpret_rootPath()
%
% Return the path to root HCP retinotopy project folder
%
% This function must reside in the directory base of this code repository.
% It is used to determine the location of various subdirectories
%
% Example:
%   fullfile(hcpret_rootPath, 'workspace')
%
% By Eline Kupers 2026 @ YorkU


rootPath = which('hcpret_rootPath');
rootPath = fileparts(rootPath);

return
