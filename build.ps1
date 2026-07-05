$prgs = @(
"pharm.prg", "menu.prg", "clt_jrs.prg", "majfac.prg", "majp.prg", "mcos.prg", "cosm.prg", "cjrs.prg",
"user.prg", "cech.prg", "cscos.prg", "cstk.prg", "ccre.prg", "c_stk.prg", "c_acht.prg", "mjrs.prg",
"dep_vnt.prg", "dep_cos.prg", "dep_mrg.prg", "valor.prg", "vfrs.prg", "majtab.prg", "tiers.prg",
"etat_stk.prg", "etcos.prg", "saisie.prg", "saisie2.prg", "cons_th.prg", "init_inv.prg", "rap_aut.prg",
"cs_acht.prg", "cs_vnt.prg", "ajdci.prg", "prp_inv.prg", "invent.prg", "val_inv.prg", "prep.prg",
"jrfr.prg", "cloture.prg", "param.prg", "cmd_cons.prg", "cns_aide.prg", "cl_dem.prg", "cvent.prg", "compat.prg"
)

$objs = @()

foreach ($prg in $prgs) {
    Write-Host "Compiling $prg..."
    $exitCode = (Start-Process -FilePath "C:\hb30\bin\hbmk2.exe" -ArgumentList "-hbcmp", "-w1", "-q", $prg -Wait -NoNewWindow -PassThru).ExitCode
    if ($exitCode -ne 0) {
        Write-Host "Error compiling $prg"
        exit 1
    }
    $obj = $prg -replace '\.prg$', '.o'
    $objs += $obj
}

Write-Host "Compiling iob_compat.c..."
$exitCode = (Start-Process -FilePath "C:\hb30\bin\hbmk2.exe" -ArgumentList "-hbcmp", "-q", "iob_compat.c" -Wait -NoNewWindow -PassThru).ExitCode
if ($exitCode -ne 0) {
    Write-Host "Error compiling iob_compat.c"
    exit 1
}
$objs += "iob_compat.o"

Write-Host "Linking PHARM.EXE..."
$linkArgs = @("-oPHARM.EXE", "-q") + $objs + @("-lhbct", "-lhbxbp", "-lhbwin", "-lxhb", "-lhbnf", "-lgtwvg")
$exitCode = (Start-Process -FilePath "C:\hb30\bin\hbmk2.exe" -ArgumentList $linkArgs -Wait -NoNewWindow -PassThru).ExitCode
if ($exitCode -ne 0) {
    Write-Host "Error linking PHARM.EXE"
    exit 1
}

Write-Host "Build complete! PHARM.EXE successfully generated."
