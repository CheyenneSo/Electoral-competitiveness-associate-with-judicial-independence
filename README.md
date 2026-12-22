1. Introduction
  This research aims to find the association between electoral competitiveness and judicial independence. 
  
2. Research Objectives
  1) To provide cross-national analysis on whether electoral competitiveness is correlated with judicial independence across different political and institutional settings.
  2) To identify the components of electoral competitiveness that associate with judicial independence. 
  3) To observe if these associations change depending their regime type, whether it is electoral autocracy or electoral democracy. 
  
3. Dataset ("democracy.csv")
  Source: Varieties of Democracy, 2025
  Observations: 28092 observations 
  Variables: country_name country_text_id country_id year historical_date project historical
     histname codingstart codingend codingstart_contemp codingend_contemp
     codingstart_hist codingend_hist gapstart1 gapstart2 gapstart3 gapend1 gapend2
     gapend3 gap_index COWcode v2x_polyarchy v2x_polyarchy_codelow
     v2x_polyarchy_codehigh v2x_polyarchy_sd v2x_libdem v2x_libdem_codelow
     v2x_libdem_codehigh v2x_libdem_sd v2x_partipdem v2x_partipdem_codelow
     v2x_partipdem_codehigh v2x_partipdem_sd v2x_delibdem v2x_delibdem_codelow
     v2x_delibdem_codehigh v2x_delibdem_sd v2x_egaldem v2x_egaldem_codelow
     v2x_egaldem_codehigh v2x_egaldem_sd v2x_api v2x_api_codelow v2x_api_codehigh
     v2x_api_sd v2x_mpi v2x_mpi_codelow v2x_mpi_codehigh v2x_mpi_sd v2x_freexp_altinf
     v2x_freexp_altinf_codelow v2x_freexp_altinf_codehigh v2x_freexp_altinf_sd
     v2x_frassoc_thick v2x_frassoc_thick_codelow v2x_frassoc_thick_codehigh
     v2x_frassoc_thick_sd v2x_suffr v2xel_frefair v2xel_frefair_codelow
     v2xel_frefair_codehigh v2xel_frefair_sd v2x_elecoff v2x_liberal
     v2x_liberal_codelow v2x_liberal_codehigh v2x_liberal_sd v2xcl_rol
     v2xcl_rol_codelow v2xcl_rol_codehigh v2xcl_rol_sd v2x_jucon v2x_jucon_codelow
     v2x_jucon_codehigh v2x_jucon_sd v2xlg_legcon v2xlg_legcon_codelow
     v2xlg_legcon_codehigh v2xlg_legcon_sd v2x_partip v2x_partip_codelow
     v2x_partip_codehigh v2x_partip_sd v2x_cspart v2x_cspart_codelow
     v2x_cspart_codehigh v2x_cspart_sd v2xdd_dd v2xel_locelec v2xel_locelec_codelow
     v2xel_locelec_codehigh v2xel_locelec_sd v2xel_regelec v2xel_regelec_codelow
     v2xel_regelec_codehigh v2xel_regelec_sd v2xdl_delib v2xdl_delib_codelow
     v2xdl_delib_codehigh v2xdl_delib_sd v2x_egal v2x_egal_codelow v2x_egal_codehigh
     v2x_egal_sd v2xeg_eqprotec v2xeg_eqprotec_codelow v2xeg_eqprotec_codehigh
     v2xeg_eqprotec_sd v2xeg_eqaccess v2xeg_eqaccess_codelow v2xeg_eqaccess_codehigh
     v2xeg_eqaccess_sd v2xeg_eqdr v2xeg_eqdr_codelow v2xeg_eqdr_codehigh
     v2xeg_eqdr_sd v2eltype_0 v2eltype_1 v2eltype_2 v2eltype_3 v2eltype_4 v2eltype_5
     v2eltype_6 v2eltype_7 v2eltype_8 v2eltype_9 v2elcomvot v2elfemrst v2elage
     v2elgvsuflvl v2elsuffrage v2elwestmon v2asuffrage v2fsuffrage v2msuffrage
     v2eldonate v2eldonate_codelow v2eldonate_codehigh v2eldonate_sd v2eldonate_osp
     v2eldonate_osp_codelow v2eldonate_osp_codehigh v2eldonate_osp_sd v2eldonate_ord
     v2eldonate_ord_codelow v2eldonate_ord_codehigh v2eldonate_mean v2eldonate_nr
     v2elpubfin v2elpubfin_codelow v2elpubfin_codehigh v2elpubfin_sd v2elpubfin_osp
     v2elpubfin_osp_codelow v2elpubfin_osp_codehigh v2elpubfin_osp_sd v2elpubfin_ord
     v2elpubfin_ord_codelow v2elpubfin_ord_codehigh v2elpubfin_mean v2elpubfin_nr
     v2elembaut v2elembaut_codelow v2elembaut_codehigh v2elembaut_sd v2elembaut_osp
     v2elembaut_osp_codelow v2elembaut_osp_codehigh v2elembaut_osp_sd v2elembaut_ord
     v2elembaut_ord_codelow v2elembaut_ord_codehigh v2elembaut_mean v2elembaut_nr
     v2elembcap v2elembcap_codelow v2elembcap_codehigh v2elembcap_sd v2elembcap_osp
     v2elembcap_osp_codelow v2elembcap_osp_codehigh v2elembcap_osp_sd v2elembcap_ord
     v2elembcap_ord_codelow v2elembcap_ord_codehigh v2elembcap_mean v2elembcap_nr
     v2elmulpar v2elmulpar_codelow v2elmulpar_codehigh v2elmulpar_sd v2elmulpar_osp
     v2elmulpar_osp_codelow v2elmulpar_osp_codehigh v2elmulpar_osp_sd v2elmulpar_ord
     v2elmulpar_ord_codelow v2elmulpar_ord_codehigh v2elmulpar_mean v2elmulpar_nr
     v2elrgstry v2elrgstry_codelow v2elrgstry_codehigh v2elrgstry_sd v2elrgstry_osp
     v2elrgstry_osp_codelow v2elrgstry_osp_codehigh v2elrgstry_osp_sd v2elrgstry_ord
     v2elrgstry_ord_codelow v2elrgstry_ord_codehigh v2elrgstry_mean v2elrgstry_nr
     v2elvotbuy v2elvotbuy_codelow v2elvotbuy_codehigh v2elvotbuy_sd v2elvotbuy_osp
     v2elvotbuy_osp_codelow v2elvotbuy_osp_codehigh v2elvotbuy_osp_sd v2elvotbuy_ord
     v2elvotbuy_ord_codelow v2elvotbuy_ord_codehigh v2elvotbuy_mean v2elvotbuy_nr
     v2elirreg v2elirreg_codelow v2elirreg_codehigh v2elirreg_sd v2elirreg_osp
     v2elirreg_osp_codelow v2elirreg_osp_codehigh v2elirreg_osp_sd v2elirreg_ord
     v2elirreg_ord_codelow v2elirreg_ord_codehigh v2elirreg_mean v2elirreg_nr
     v2elintim v2elintim_codelow v2elintim_codehigh v2elintim_sd v2elintim_osp
     v2elintim_osp_codelow v2elintim_osp_codehigh v2elintim_osp_sd v2elintim_ord
     v2elintim_ord_codelow v2elintim_ord_codehigh v2elintim_mean v2elintim_nr
     v2elpeace v2elpeace_codelow v2elpeace_codehigh v2elpeace_sd v2elpeace_osp
     v2elpeace_osp_codelow v2elpeace_osp_codehigh v2elpeace_osp_sd v2elpeace_ord
     v2elpeace_ord_codelow v2elpeace_ord_codehigh v2elpeace_mean v2elpeace_nr
     v2elboycot v2elboycot_codelow v2elboycot_codehigh v2elboycot_sd v2elboycot_osp
     v2elboycot_osp_codelow v2elboycot_osp_codehigh v2elboycot_osp_sd v2elboycot_ord
     v2elboycot_ord_codelow v2elboycot_ord_codehigh v2elboycot_mean v2elboycot_nr
     v2elfrcamp v2elfrcamp_codelow v2elfrcamp_codehigh v2elfrcamp_sd v2elfrcamp_osp
     v2elfrcamp_osp_codelow v2elfrcamp_osp_codehigh v2elfrcamp_osp_sd v2elfrcamp_ord
     v2elfrcamp_ord_codelow v2elfrcamp_ord_codehigh v2elfrcamp_mean v2elfrcamp_nr
     v2elpdcamp v2elpdcamp_codelow v2elpdcamp_codehigh v2elpdcamp_sd v2elpdcamp_osp
     v2elpdcamp_osp_codelow v2elpdcamp_osp_codehigh v2elpdcamp_osp_sd v2elpdcamp_ord
     v2elpdcamp_ord_codelow v2elpdcamp_ord_codehigh v2elpdcamp_mean v2elpdcamp_nr
     v2elpaidig v2elpaidig_codelow v2elpaidig_codehigh v2elpaidig_sd v2elpaidig_osp
     v2elpaidig_osp_codelow v2elpaidig_osp_codehigh v2elpaidig_osp_sd v2elpaidig_ord
     v2elpaidig_ord_codelow v2elpaidig_ord_codehigh v2elpaidig_mean v2elpaidig_nr
     v2elfrfair v2elfrfair_codelow v2elfrfair_codehigh v2elfrfair_sd v2elfrfair_osp
     v2elfrfair_osp_codelow v2elfrfair_osp_codehigh v2elfrfair_osp_sd v2elfrfair_ord
     v2elfrfair_ord_codelow v2elfrfair_ord_codehigh v2elfrfair_mean v2elfrfair_nr
     v2elrstrct v2eldommon v2elintmon v2elmonden v2elmonref v2elaccept
     v2elaccept_codelow v2elaccept_codehigh v2elaccept_sd v2elaccept_osp
     v2elaccept_osp_codelow v2elaccept_osp_codehigh v2elaccept_osp_sd v2elaccept_ord
     v2elaccept_ord_codelow v2elaccept_ord_codehigh v2elaccept_mean v2elaccept_nr
     v2elasmoff v2elasmoff_codelow v2elasmoff_codehigh v2elasmoff_sd v2elasmoff_osp
     v2elasmoff_osp_codelow v2elasmoff_osp_codehigh v2elasmoff_osp_sd v2elasmoff_ord
     v2elasmoff_ord_codelow v2elasmoff_ord_codehigh v2elasmoff_mean v2elasmoff_nr
     v2elvaptrn v2eltrnout v2lpname v2slpname v2tlpname v2eltvrexo v2elvotlrg
     v2elvotsml v2elturnhog v2elturnhos v2elrsthos v2elrsthog v2elprescons
     v2elprescumul v2elthresh v2eltvrig v2ellostsl v2ellostss v2ellovtlg v2ellovtsm
     v2ellostlg v2elloseat v2ellostsm v2elloelsy v2ellocons v2ellocumul v2elparlel
     v2elloeldm v2ellovttm v2ellosttm v2ellostts v2ellobaseat v2ellobadis v2elloupdis
     v2elloreseat v2ellodiseff v2elreggov v2elregnam v2elsrgel v2elrgpwr
     v2elrgpwr_codelow v2elrgpwr_codehigh v2elrgpwr_sd v2elrgpwr_osp
     v2elrgpwr_osp_codelow v2elrgpwr_osp_codehigh v2elrgpwr_osp_sd v2elrgpwr_ord
     v2elrgpwr_ord_codelow v2elrgpwr_ord_codehigh v2elrgpwr_mean v2elrgpwr_nr
     v2ellocgov v2ellocnam v2ellocelc v2ellocpwr v2ellocpwr_codelow
     v2ellocpwr_codehigh v2ellocpwr_sd v2ellocpwr_osp v2ellocpwr_osp_codelow
     v2ellocpwr_osp_codehigh v2ellocpwr_osp_sd v2ellocpwr_ord v2ellocpwr_ord_codelow
     v2ellocpwr_ord_codehigh v2ellocpwr_mean v2ellocpwr_nr v2elffelr
     v2elffelr_codelow v2elffelr_codehigh v2elffelr_sd v2elffelr_osp
     v2elffelr_osp_codelow v2elffelr_osp_codehigh v2elffelr_osp_sd v2elffelr_ord
     v2elffelr_ord_codelow v2elffelr_ord_codehigh v2elffelr_mean v2elffelr_nr
     v2elffelrbin v2elffelrbin_codelow v2elffelrbin_codehigh v2elffelrbin_sd
     v2elffelrbin_osp v2elffelrbin_osp_codelow v2elffelrbin_osp_codehigh
     v2elffelrbin_osp_sd v2elffelrbin_ord v2elffelrbin_ord_codelow
     v2elffelrbin_ord_codehigh v2elffelrbin_mean v2elffelrbin_nr v2elsnlsff
     v2elsnlsff_codelow v2elsnlsff_codehigh v2elsnlsff_sd v2elsnlsff_osp
     v2elsnlsff_osp_codelow v2elsnlsff_osp_codehigh v2elsnlsff_osp_sd v2elsnlsff_ord
     v2elsnlsff_ord_codelow v2elsnlsff_ord_codehigh v2elsnlsff_mean v2elsnlsff_nr
     v2elsnlfc_0 v2elsnlfc_1 v2elsnlfc_2 v2elsnlfc_3 v2elsnlfc_4 v2elsnlfc_5
     v2elsnlfc_6 v2elsnlfc_7 v2elsnlfc_8 v2elsnlfc_9 v2elsnlfc_10 v2elsnlfc_11
     v2elsnlfc_12 v2elsnlfc_13 v2elsnlfc_14 v2elsnlfc_15 v2elsnlfc_16 v2elsnlfc_17
     v2elsnlfc_18 v2elsnlfc_19 v2elsnlfc_20 v2elsnlfc_21 v2elsnlfc_nr v2elsnmrfc_0
     v2elsnmrfc_1 v2elsnmrfc_2 v2elsnmrfc_3 v2elsnmrfc_4 v2elsnmrfc_5 v2elsnmrfc_6
     v2elsnmrfc_7 v2elsnmrfc_8 v2elsnmrfc_9 v2elsnmrfc_10 v2elsnmrfc_11 v2elsnmrfc_12
     v2elsnmrfc_13 v2elsnmrfc_14 v2elsnmrfc_15 v2elsnmrfc_16 v2elsnmrfc_17
     v2elsnmrfc_18 v2elsnmrfc_19 v2elsnmrfc_20 v2elsnmrfc_21 v2elsnmrfc_nr v2psbars
     v2psbars_codelow v2psbars_codehigh v2psbars_sd v2psbars_osp v2psbars_osp_codelow
     v2psbars_osp_codehigh v2psbars_osp_sd v2psbars_ord v2psbars_ord_codelow
     v2psbars_ord_codehigh v2psbars_mean v2psbars_nr v2psparban v2psparban_codelow
     v2psparban_codehigh v2psparban_sd v2psparban_osp v2psparban_osp_codelow
     v2psparban_osp_codehigh v2psparban_osp_sd v2psparban_ord v2psparban_ord_codelow
     v2psparban_ord_codehigh v2psparban_mean v2psparban_nr v2psoppaut
     v2psoppaut_codelow v2psoppaut_codehigh v2psoppaut_sd v2psoppaut_osp
     v2psoppaut_osp_codelow v2psoppaut_osp_codehigh v2psoppaut_osp_sd v2psoppaut_ord
     v2psoppaut_ord_codelow v2psoppaut_ord_codehigh v2psoppaut_mean v2psoppaut_nr
     v2psorgs v2psorgs_codelow v2psorgs_codehigh v2psorgs_sd v2psorgs_osp
     v2psorgs_osp_codelow v2psorgs_osp_codehigh v2psorgs_osp_sd v2psorgs_ord
     v2psorgs_ord_codelow v2psorgs_ord_codehigh v2psorgs_mean v2psorgs_nr v2psprbrch
     v2psprbrch_codelow v2psprbrch_codehigh v2psprbrch_sd v2psprbrch_osp
     v2psprbrch_osp_codelow v2psprbrch_osp_codehigh v2psprbrch_osp_sd v2psprbrch_ord
     v2psprbrch_ord_codelow v2psprbrch_ord_codehigh v2psprbrch_mean v2psprbrch_nr
     v2psprlnks v2psprlnks_codelow v2psprlnks_codehigh v2psprlnks_sd v2psprlnks_osp
     v2psprlnks_osp_codelow v2psprlnks_osp_codehigh v2psprlnks_osp_sd v2psprlnks_ord
     v2psprlnks_ord_codelow v2psprlnks_ord_codehigh v2psprlnks_mean v2psprlnks_nr
     v2psplats v2psplats_codelow v2psplats_codehigh v2psplats_sd v2psplats_osp
     v2psplats_osp_codelow v2psplats_osp_codehigh v2psplats_osp_sd v2psplats_ord
     v2psplats_ord_codelow v2psplats_ord_codehigh v2psplats_mean v2psplats_nr
     v2pscnslnl v2pscnslnl_codelow v2pscnslnl_codehigh v2pscnslnl_sd v2pscnslnl_osp
     v2pscnslnl_osp_codelow v2pscnslnl_osp_codehigh v2pscnslnl_osp_sd v2pscnslnl_ord
     v2pscnslnl_ord_codelow v2pscnslnl_ord_codehigh v2pscnslnl_mean v2pscnslnl_nr
     v2pscohesv v2pscohesv_codelow v2pscohesv_codehigh v2pscohesv_sd v2pscohesv_osp
     v2pscohesv_osp_codelow v2pscohesv_osp_codehigh v2pscohesv_osp_sd v2pscohesv_ord
     v2pscohesv_ord_codelow v2pscohesv_ord_codehigh v2pscohesv_mean v2pscohesv_nr
     v2pscomprg v2pscomprg_codelow v2pscomprg_codehigh v2pscomprg_sd v2pscomprg_osp
     v2pscomprg_osp_codelow v2pscomprg_osp_codehigh v2pscomprg_osp_sd v2pscomprg_ord
     v2pscomprg_ord_codelow v2pscomprg_ord_codehigh v2pscomprg_mean v2pscomprg_nr
     v2psnatpar v2psnatpar_codelow v2psnatpar_codehigh v2psnatpar_sd v2psnatpar_osp
     v2psnatpar_osp_codelow v2psnatpar_osp_codehigh v2psnatpar_osp_sd v2psnatpar_ord
     v2psnatpar_ord_codelow v2psnatpar_ord_codehigh v2psnatpar_mean v2psnatpar_nr
     v2pssunpar v2pssunpar_codelow v2pssunpar_codehigh v2pssunpar_sd v2pssunpar_osp
     v2pssunpar_osp_codelow v2pssunpar_osp_codehigh v2pssunpar_osp_sd v2pssunpar_ord
     v2pssunpar_ord_codelow v2pssunpar_ord_codehigh v2pssunpar_mean v2pssunpar_nr
     v2psbantar_0 v2psbantar_1 v2psbantar_2 v2psbantar_3 v2psbantar_4 v2psbantar_5
     v2psbantar_nr v2ddlexci v2ddsignci v2ddsigpci v2ddsigdci v2ddsiglci v2ddpartci
     v2ddapprci v2ddadmci v2ddspmci v2ddthreci v2ddlexrf v2ddsignrf v2ddsigprf
     v2ddsigdrf v2ddsiglrf v2ddpartrf v2ddapprrf v2ddadmrf v2ddspmrf v2ddthrerf
     v2ddlexor v2ddpartor v2ddappor v2ddadmor v2ddspmor v2ddthreor v2ddlexpl
     v2ddpartpl v2ddapprpl v2ddadmpl v2ddspmpl v2ddthrepl v2ddyrci v2ddyrrf v2ddyror
     v2ddyrpl v2ddyrall v2ddcredal v2exnamhos v2extithos v2exremhsp
     v2exremhsp_codelow v2exremhsp_codehigh v2exremhsp_sd v2exremhsp_osp
     v2exremhsp_osp_codelow v2exremhsp_osp_codehigh v2exremhsp_osp_sd v2exremhsp_ord
     v2exremhsp_ord_codelow v2exremhsp_ord_codehigh v2exremhsp_mean v2exremhsp_nr
     v2exdfdshs v2exdfdshs_codelow v2exdfdshs_codehigh v2exdfdshs_sd v2exdfdshs_osp
     v2exdfdshs_osp_codelow v2exdfdshs_osp_codehigh v2exdfdshs_osp_sd v2exdfdshs_ord
     v2exdfdshs_ord_codelow v2exdfdshs_ord_codehigh v2exdfdshs_mean v2exdfdshs_nr
     v2exdfcbhs v2exdfcbhs_codelow v2exdfcbhs_codehigh v2exdfcbhs_sd v2exdfcbhs_osp
     v2exdfcbhs_osp_codelow v2exdfcbhs_osp_codehigh v2exdfcbhs_osp_sd v2exdfcbhs_ord
     v2exdfcbhs_ord_codelow v2exdfcbhs_ord_codehigh v2exdfcbhs_mean v2exdfcbhs_nr
     v2exdfvths v2exdfvths_codelow v2exdfvths_codehigh v2exdfvths_sd v2exdfvths_osp
     v2exdfvths_osp_codelow v2exdfvths_osp_codehigh v2exdfvths_osp_sd v2exdfvths_ord
     v2exdfvths_ord_codelow v2exdfvths_ord_codehigh v2exdfvths_mean v2exdfvths_nr
     v2exdfdmhs v2exdfdmhs_codelow v2exdfdmhs_codehigh v2exdfdmhs_sd v2exdfdmhs_osp
     v2exdfdmhs_osp_codelow v2exdfdmhs_osp_codehigh v2exdfdmhs_osp_sd v2exdfdmhs_ord
     v2exdfdmhs_ord_codelow v2exdfdmhs_ord_codehigh v2exdfdmhs_mean v2exdfdmhs_nr
     v2exdfpphs v2exdfpphs_codelow v2exdfpphs_codehigh v2exdfpphs_sd v2exdfpphs_osp
     v2exdfpphs_osp_codelow v2exdfpphs_osp_codehigh v2exdfpphs_osp_sd v2exdfpphs_ord
     v2exdfpphs_ord_codelow v2exdfpphs_ord_codehigh v2exdfpphs_mean v2exdfpphs_nr
     v2exhoshog v2exagehos v2exaphos v2ex_elechos v2exfemhos v2exfxtmhs v2expathhs
     v2exdeathos v2exparhos v2exctlhs_0 v2exctlhs_1 v2exctlhs_2 v2exctlhs_3
     v2exctlhs_4 v2exctlhs_5 v2exctlhs_6 v2exctlhs_7 v2exctlhs_nr v2exrmhsol_0
     v2exrmhsol_1 v2exrmhsol_2 v2exrmhsol_3 v2exrmhsol_4 v2exrmhsol_5 v2exrmhsol_6
     v2exrmhsol_7 v2exrmhsol_nr v2exdfcbhs_rec v2exdfcbhs_rec_codelow
     v2exdfcbhs_rec_codehigh v2exdfcbhs_rec_sd v2exdfcbhs_rec_osp
     v2exdfcbhs_rec_osp_codelow v2exdfcbhs_rec_osp_codehigh v2exdfcbhs_rec_osp_sd
     v2exdfcbhs_rec_ord v2exdfcbhs_rec_ord_codelow v2exdfcbhs_rec_ord_codehigh
     v2exdfcbhs_rec_mean v2exdfcbhs_rec_nr v2exnamhog v2extithog v2exremhog
     v2exremhog_codelow v2exremhog_codehigh v2exremhog_sd v2exremhog_osp
     v2exremhog_osp_codelow v2exremhog_osp_codehigh v2exremhog_osp_sd v2exremhog_ord
     v2exremhog_ord_codelow v2exremhog_ord_codehigh v2exremhog_mean v2exremhog_nr
     v2exdjdshg v2exdjdshg_codelow v2exdjdshg_codehigh v2exdjdshg_sd v2exdjdshg_osp
     v2exdjdshg_osp_codelow v2exdjdshg_osp_codehigh v2exdjdshg_osp_sd v2exdjdshg_ord
     v2exdjdshg_ord_codelow v2exdjdshg_ord_codehigh v2exdjdshg_mean v2exdjdshg_nr
     v2exdjcbhg v2exdjcbhg_codelow v2exdjcbhg_codehigh v2exdjcbhg_sd v2exdjcbhg_osp
     v2exdjcbhg_osp_codelow v2exdjcbhg_osp_codehigh v2exdjcbhg_osp_sd v2exdjcbhg_ord
     v2exdjcbhg_ord_codelow v2exdjcbhg_ord_codehigh v2exdjcbhg_mean v2exdjcbhg_nr
     v2exdfdshg v2exdfdshg_codelow v2exdfdshg_codehigh v2exdfdshg_sd v2exdfdshg_osp
     v2exdfdshg_osp_codelow v2exdfdshg_osp_codehigh v2exdfdshg_osp_sd v2exdfdshg_ord
     v2exdfdshg_ord_codelow v2exdfdshg_ord_codehigh v2exdfdshg_mean v2exdfdshg_nr
     v2exdfvthg v2exdfvthg_codelow v2exdfvthg_codehigh v2exdfvthg_sd v2exdfvthg_osp
     v2exdfvthg_osp_codelow v2exdfvthg_osp_codehigh v2exdfvthg_osp_sd v2exdfvthg_ord
     v2exdfvthg_ord_codelow v2exdfvthg_ord_codehigh v2exdfvthg_mean v2exdfvthg_nr
     v2exdfpphg v2exdfpphg_codelow v2exdfpphg_codehigh v2exdfpphg_sd v2exdfpphg_osp
     v2exdfpphg_osp_codelow v2exdfpphg_osp_codehigh v2exdfpphg_osp_sd v2exdfpphg_ord
     v2exdfpphg_ord_codelow v2exdfpphg_ord_codehigh v2exdfpphg_mean v2exdfpphg_nr
     v2exagehog v2exaphogp v2ex_elechog v2exfemhog v2exfxtmhg v2ex_hogw
     v2ex_hosconhog v2expathhg v2expothog v2exdeathog v2exctlhg_0 v2exctlhg_1
     v2exctlhg_2 v2exctlhg_3 v2exctlhg_4 v2exctlhg_5 v2exctlhg_6 v2exctlhg_7
     v2exctlhg_8 v2exctlhg_nr v2exrmhgnp_0 v2exrmhgnp_1 v2exrmhgnp_2 v2exrmhgnp_3
     v2exrmhgnp_4 v2exrmhgnp_5 v2exrmhgnp_6 v2exrmhgnp_7 v2exrmhgnp_8 v2exrmhgnp_nr
     v2exrescon v2exrescon_codelow v2exrescon_codehigh v2exrescon_sd v2exrescon_osp
     v2exrescon_osp_codelow v2exrescon_osp_codehigh v2exrescon_osp_sd v2exrescon_ord
     v2exrescon_ord_codelow v2exrescon_ord_codehigh v2exrescon_mean v2exrescon_nr
     v2exbribe v2exbribe_codelow v2exbribe_codehigh v2exbribe_sd v2exbribe_osp
     v2exbribe_osp_codelow v2exbribe_osp_codehigh v2exbribe_osp_sd v2exbribe_ord
     v2exbribe_ord_codelow v2exbribe_ord_codehigh v2exbribe_mean v2exbribe_nr
     v2exembez v2exembez_codelow v2exembez_codehigh v2exembez_sd v2exembez_osp
     v2exembez_osp_codelow v2exembez_osp_codehigh v2exembez_osp_sd v2exembez_ord
     v2exembez_ord_codelow v2exembez_ord_codehigh v2exembez_mean v2exembez_nr
     v2excrptps v2excrptps_codelow v2excrptps_codehigh v2excrptps_sd v2excrptps_osp
     v2excrptps_osp_codelow v2excrptps_osp_codehigh v2excrptps_osp_sd v2excrptps_ord
     v2excrptps_ord_codelow v2excrptps_ord_codehigh v2excrptps_mean v2excrptps_nr
     v2exthftps v2exthftps_codelow
    Relevant variables: 
      country_name, #country
      year, #year
      v2juhcind,#high court independence
      v2x_regime, #regime type
      v2x_polyarchy, #degree of electoral democracy
      v2elmulpar, #multiparty election
      v2psoppaut, #opposition autonomy
      v2psbars, #openness to party entry
      e_gdppc, #gdp per capita
      v2svstterr, #state authority over territory
      v2clrspct, #rigorous and impartial public administration
      v2x_corr, #political corruption
      v2casoe_4 #national state emergency
    Foramat:csv
    
4) Methodology
  Dataset is obtained from publicly available dataset, Varieties of Democracy. 
  Missing value and duplicates are removed and remaining observations are saved as a new dataframe. 
  Variables are not renamed. Their corresponding variable names are labelled on R-script. 
  Independent variables, namely the three components of electoral competition are standardised. 
  Regime type is recoded, where electoral autocracies are coded as 0 and electoral democracies are coded as 1. 
  Liberal democracies and closed democracies are excluded as their variation is small for the components of electoral competitiveness to explain. 
  
  Dependent variable: high court independence
  Independent variable: electoral democracy index, barriers to party entry, multiparty election, opposition autonomy
  Interaction term: Regime type
  Controll variable: GDP per capita, state authority over territory, rigorous and imparital administration, political corruption, national state emergency
  
  Statistical analysis: Two-way fixed effects, country and year fixed effects are accounted for
  
5) Recommended Tool: R-Studio

6) Running the analysis
  Use the "democracy.csv" from this folder.
  Opent the R-script. 
  Run the code to reproduce the analysis.
  
7) Successful replication should show that openness to party entry is the most consistent predictor. Multiparty election also has an effect on judicial independence in the additive model and the Wald Test focusing on associations in electoral democracies.
There are no statistical significant difference between autocratic regime and democratic regime. 



