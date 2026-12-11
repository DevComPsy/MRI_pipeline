function mri = mri_initialize(mri)
global param
mri.nblocks = 5;
mri.ndummies = 6;
mri.fun_dir = [param.mri_path 'sub-' num2str(mri.ID) '\ses-2\func\'];
mri.mpm_dir = [param.mri_path 'sub-' num2str(mri.ID) '\ses-1\anat\'];
mri.ana_dir = [param.mri_path 'sub-' num2str(mri.ID) '\ses-2\anat\'];
mri.beh_dir = [param.mri_path 'sub-' num2str(mri.ID) '\beh\'];
mri.physio_dir = [param.mri_path 'sub-' num2str(mri.ID) '\physio\'];
mri.fmap_dir = [param.mri_path 'sub-' num2str(mri.ID) '\ses-2\fmap\'];
mri.res_dir = 'D:\Treasure_Hunt_RTFMRI\derivatives\RTTRHu\';
mri.data_dir = [mri.res_dir 'sub-' num2str(mri.ID) '\'];  % where mri object is stored
mri.epi_params.TR = 2.32;    % seconds
mri.epi_params.TRperSlice = 2320/36; % ms (72 slices acquired in 36 multiband excitations)
mri.epi_params.nSlicesPerTR = (mri.epi_params.TR*1000)/mri.epi_params.TRperSlice;
mri.epi_params.FWHM = 4.8;    % smoothing in mm
mri.epi_params.orth = 0;    % orthogonalisation for GLM
mri.settings.dir_spm = 'C:\Users\Kenza Kedri\OneDrive - UT Cloud\Documents\MATLAB\spm12\';
mri.settings.dir_hmri = 'C:\Users\Kenza Kedri\OneDrive - UT Cloud\Documents\MATLAB\hMRI-toolbox-master';
mri.settings.dir_physio = 'C:\Users\Kenza Kedri\OneDrive - UT Cloud\Documents\MATLAB\tapas\tapas-master';
mri.history = {'initialized'};
mri.warnings = {};
mri.verbose = 1;
end