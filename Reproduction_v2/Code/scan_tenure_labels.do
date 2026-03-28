clear all
set more off
capture log close _all
log using "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Code/scan_tenure_labels.log", text replace

capture program drop scanlabels
program define scanlabels
    args filepath
    di _newline "============================"
    di "FILE: `filepath'"
    use "`filepath'", clear
    foreach v of varlist _all {
        local vlbl : variable label `v'
        local ll = lower("`vlbl'")
        if strpos("`ll'","rent") | strpos("`ll'","lease") | strpos("`ll'","tenant") | strpos("`ll'","owner") | strpos("`ll'","acquir") | strpos("`ll'","occup") | strpos("`ll'","locat") {
            di "`v' : `vlbl'"
        }
    }
end

scanlabels "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 10/ag_mod_d_10.dta"
scanlabels "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 13/ag_mod_d_13.dta"
scanlabels "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 16/ag_mod_b2_16.dta"
scanlabels "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 19/ag_mod_b2_19.dta"

scanlabels "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 18/AGSEC2A.dta"
scanlabels "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 18/AGSEC2B.dta"
scanlabels "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 19/AGSEC2A.dta"
scanlabels "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 19/AGSEC2B.dta"

log close _all
exit, clear
