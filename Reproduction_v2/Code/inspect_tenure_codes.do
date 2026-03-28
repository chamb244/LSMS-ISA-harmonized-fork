clear all
set more off
capture log close _all
log using "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Code/inspect_tenure_codes.log", text replace

capture program drop inspectvars
program define inspectvars
    args filepath
    macro shift
    di _newline "=================================================="
    di "FILE: `filepath'"
    capture noisily use "`filepath'", clear
    if _rc {
        di as error "Could not open file"
        exit
    }
    capture noisily ds *own* *rent* *tenur* *cert*
    while "`1'"!="" {
        local v `1'
        capture confirm variable `v'
        if _rc {
            di as error "Variable not found: `v'"
        }
        else {
            di _newline "---- Variable: `v' ----"
            capture noisily codebook `v'
            capture noisily tab `v', missing
            local lbl : value label `v'
            di "value label: `lbl'"
            if "`lbl'"!="" {
                capture noisily label list `lbl'
            }
        }
        macro shift
    }
end

* Malawi
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 10/ag_mod_d_10.dta" ag_d03
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 13/ag_mod_d_13.dta" ag_d03
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 16/ag_mod_b2_16.dta" ag_b203 ag_b204_1
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Malawi/IHPS 19/ag_mod_b2_19.dta" ag_b203_2 ag_b211a ag_b211b ag_b211c ag_b211d ag_b213__0 ag_b213__1

* Uganda
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 09/2009_AGSEC2A.dta" A2aq8 A2aq25
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 10/AGSEC2A.dta" a2aq8 a2aq25
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 11/AGSEC2A.dta" a2aq8 a2aq25
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 13/AGSEC2A.dta" a2aq8 a2aq25
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 15/AGSEC2A.dta" a2aq8 a2aq23
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 18/AGSEC2A.dta" a2aq1owned a2aq8 s2aq8 s2aq23
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 19/AGSEC2A.dta" s2aq8 s2aq23

* Niger
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Niger/ECVMA 11/ecvmaas1_p1.dta" as01q16 as01q18
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Niger/ECVMA 14/ECVMA2_AS1P1.dta" AS01Q14 AS01Q15

* Mali
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Mali/EACI 14/EACIEXPLOI_p1.dta" s1bq17
inspectvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Mali/EACI 17/eaci17_s11bp1.dta" s11bq17

log close _all
exit, clear
