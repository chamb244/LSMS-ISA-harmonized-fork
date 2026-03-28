clear all
set more off
capture log close _all
log using "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Code/check_mwi_rent_flags.log", text replace

capture program drop checkvars
program define checkvars
    args filepath
    di _newline "FILE: `filepath'"
    use "`filepath'", clear
    foreach v in ag_drentedin ag_drentedout ag_brentedin ag_brentedout ag_d35 ag_b214 {
        capture confirm variable `v'
        if _rc {
            di "MISSING: `v'"
        }
        else {
            di "FOUND: `v'"
            capture noisily tab `v', missing
            local lbl : value label `v'
            di "value label: `lbl'"
            if "`lbl'"!="" capture noisily label list `lbl'
        }
    }
end

checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 10/ag_mod_d_10.dta"
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 13/ag_mod_d_13.dta"
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 16/ag_mod_b2_16.dta"
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 19/ag_mod_b2_19.dta"

log close _all
exit, clear
