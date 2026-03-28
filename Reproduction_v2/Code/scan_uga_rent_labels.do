clear all
set more off
capture log close _all
log using "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Code/scan_uga_rent_labels.log", text replace

capture program drop scanrent
program define scanrent
    args filepath
    di _newline "============================"
    di "FILE: `filepath'"
    use "`filepath'", clear
    foreach v of varlist _all {
        local vlbl : variable label `v'
        local ll = lower("`vlbl'")
        if strpos("`ll'","rent") | strpos("`ll'","lease") | strpos("`ll'","acquir") | strpos("`ll'","owned") | strpos("`ll'","ownership") {
            di "`v' : `vlbl'"
        }
    }
end

scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 09/2009_AGSEC2A.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 09/2009_AGSEC2B.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 10/AGSEC2A.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 10/AGSEC2B.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 11/AGSEC2A.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 11/AGSEC2B.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 13/AGSEC2A.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 13/AGSEC2B.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 15/AGSEC2A.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 15/AGSEC2B.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 18/AGSEC2A.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 18/AGSEC2B.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 19/AGSEC2A.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 19/AGSEC2B.dta"

log close _all
exit, clear
