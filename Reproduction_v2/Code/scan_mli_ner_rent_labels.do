clear all
set more off
capture log close _all
log using "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Code/scan_mli_ner_rent_labels.log", text replace

capture program drop scanrent
program define scanrent
    args filepath
    di _newline "============================"
    di "FILE: `filepath'"
    use "`filepath'", clear
    foreach v of varlist _all {
        local vlbl : variable label `v'
        local ll = lower("`vlbl'")
        if strpos("`ll'","rent") | strpos("`ll'","location") | strpos("`ll'","metay") | strpos("`ll'","gage") | strpos("`ll'","occup") | strpos("`ll'","propriet") | strpos("`ll'","mode d'") {
            di "`v' : `vlbl'"
        }
    }
end

scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Mali/EACI 14/EACIEXPLOI_p1.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Mali/EACI 17/eaci17_s11bp1.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Niger/ECVMA 11/ecvmaas1_p1.dta"
scanrent "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Niger/ECVMA 14/ECVMA2_AS1P1.dta"

log close _all
exit, clear
