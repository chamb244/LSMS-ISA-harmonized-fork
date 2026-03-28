clear all
set more off
capture log close _all
log using "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Code/check_uga_rent_flags.log", text replace

capture program drop checkvars
program define checkvars
    args filepath
    di _newline "============================"
    di "FILE: `filepath'"
    use "`filepath'", clear
    macro shift
    while "`1'"!="" {
        local v `1'
        capture confirm variable `v'
        if _rc {
            di "MISSING: `v'"
        }
        else {
            di _newline "VAR: `v'"
            capture noisily tab `v', missing
            local lbl : value label `v'
            di "value label: `lbl'"
            if "`lbl'"!="" capture noisily label list `lbl'
            capture noisily summarize `v'
        }
        macro shift
    }
end

checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 09/2009_AGSEC2A.dta" A2aq8 A2aq16
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 09/2009_AGSEC2B.dta" A2bq8 A2bq9 A2bq16
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 10/AGSEC2A.dta" a2aq8 a2aq16
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 10/AGSEC2B.dta" a2bq8 a2bq9 a2bq16
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 11/AGSEC2A.dta" a2aq8 a2aq14
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 11/AGSEC2B.dta" a2bq8 a2bq9 a2bq13
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 13/AGSEC2A.dta" a2aq8 a2aq14
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 13/AGSEC2B.dta" a2bq8 a2bq9 a2bq13
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 15/AGSEC2A.dta" a2aq8 a2aq14
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 15/AGSEC2B.dta" a2bq8 a2bq9 a2bq13
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 18/AGSEC2A.dta" a2aq1owned s2aq8 s2aq14
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 18/AGSEC2B.dta" a2bq1owned s2aq08 a2bq09
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 19/AGSEC2A.dta" s2aq8 s2aq14
checkvars "C:/DATA/LSMS-ISA-harmonised-dataset-on-agricultural-productivity-and-welfare/Reproduction_v2/Folder_structures/Input data/Uganda/UNPS 19/AGSEC2B.dta" s2aq08 a2bq09

log close _all
exit, clear
