begin

xend=269
yend=339

gcm=(/"ACCESS-CM2","CanESM5","CESM2","CNRM-ESM2-1","EC-Earth3","EC-Earth3-Veg","FGOALS-g3","GISS-E2-1-G","MIROC6","MPI-ESM1-2-HR","MPI-ESM1-2-LR","NorESM2-MM","TaiESM1","UKESM1-0-LL"/)

precip1=new((/14,5,yend+1,xend+1/),float)
rain1=new((/14,5,yend+1,xend+1/),float)
snow1=new((/14,5,yend+1,xend+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_d02_halflevels_rx1day.nc","r")
precip1(m,:,:,:)=infile->precip
rain1(m,:,:,:)=infile->rain
snow1(m,:,:,:)=infile->snow
end do

precip1=where(precip1.gt.0,precip1,-9999.)
rain1=where(rain1.gt.0,rain1,-9999.)
snow1=where(snow1.gt.0,snow1,-9999.)
precip1@_FillValue=-9999.
rain1@_FillValue=-9999.
snow1@_FillValue=-9999.

precip=new((/14,3,yend+1,xend+1/),float)
rain=new((/14,3,yend+1,xend+1/),float)
snow=new((/14,3,yend+1,xend+1/),float)

precip(:,0,:,:)=(precip1(:,4,:,:)-precip1(:,0,:,:))/precip1(:,0,:,:)*100/2
rain(:,0,:,:)=(rain1(:,4,:,:)-rain1(:,0,:,:))/rain1(:,0,:,:)*100/2
snow(:,0,:,:)=(snow1(:,4,:,:)-snow1(:,0,:,:))/snow1(:,0,:,:)*100/2

precip(:,1,:,:)=(precip1(:,2,:,:)-precip1(:,0,:,:))/precip1(:,0,:,:)*100
rain(:,1,:,:)=(rain1(:,2,:,:)-rain1(:,0,:,:))/rain1(:,0,:,:)*100
snow(:,1,:,:)=(snow1(:,2,:,:)-snow1(:,0,:,:))/snow1(:,0,:,:)*100

precip(:,2,:,:)=(precip1(:,4,:,:)-precip1(:,2,:,:))/precip1(:,0,:,:)*100
rain(:,2,:,:)=(rain1(:,4,:,:)-rain1(:,2,:,:))/rain1(:,0,:,:)*100
snow(:,2,:,:)=(snow1(:,4,:,:)-snow1(:,2,:,:))/snow1(:,0,:,:)*100

rainwarming=rain-precip
snowwarming=snow-precip

precip_mean=dim_avg_n(precip,0)
rain_mean=dim_avg_n(rain,0)
snow_mean=dim_avg_n(snow,0)
rainwarming_mean=dim_avg_n(rainwarming,0)
snowwarming_mean=dim_avg_n(snowwarming,0)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

precip_sig1=precip*0.
rain_sig1=precip*0.
snow_sig1=precip*0.
rainwarming_sig1=precip*0.
snowwarming_sig1=precip*0.

do m=0,13
precip_sig1(0,:,:,:)=precip_sig1(0,:,:,:)+where(precip(m,:,:,:).gt.0.,1.,0.)
precip_sig1(1,:,:,:)=precip_sig1(1,:,:,:)+where(precip(m,:,:,:).lt.0.,1.,0.)

rain_sig1(0,:,:,:)=rain_sig1(0,:,:,:)+where(rain(m,:,:,:).gt.0.,1.,0.)
rain_sig1(1,:,:,:)=rain_sig1(1,:,:,:)+where(rain(m,:,:,:).lt.0.,1.,0.)

snow_sig1(0,:,:,:)=snow_sig1(0,:,:,:)+where(snow(m,:,:,:).gt.0.,1.,0.)
snow_sig1(1,:,:,:)=snow_sig1(1,:,:,:)+where(snow(m,:,:,:).lt.0.,1.,0.)

rainwarming_sig1(0,:,:,:)=rainwarming_sig1(0,:,:,:)+where(rainwarming(m,:,:,:).gt.0.,1.,0.)
rainwarming_sig1(1,:,:,:)=rainwarming_sig1(1,:,:,:)+where(rainwarming(m,:,:,:).lt.0.,1.,0.)

snowwarming_sig1(0,:,:,:)=snowwarming_sig1(0,:,:,:)+where(snowwarming(m,:,:,:).gt.0.,1.,0.)
snowwarming_sig1(1,:,:,:)=snowwarming_sig1(1,:,:,:)+where(snowwarming(m,:,:,:).lt.0.,1.,0.)
end do

precip_sig=dim_max_n(precip_sig1,0)/14
rain_sig=dim_max_n(rain_sig1,0)/14
snow_sig=dim_max_n(snow_sig1,0)/14
rainwarming_sig=dim_max_n(rainwarming_sig1,0)/14
snowwarming_sig=dim_max_n(snowwarming_sig1,0)/14

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

staticfile=addfile("static_d02.nc","r")
xland=staticfile->xland
do l=0,2
precip_mean(l,:,:)=where(xland.lt.1.5,precip_mean(l,:,:),-9999.)
rain_mean(l,:,:)=where(xland.lt.1.5,rain_mean(l,:,:),-9999.)
snow_mean(l,:,:)=where(xland.lt.1.5,snow_mean(l,:,:),-9999.)
rainwarming_mean(l,:,:)=where(xland.lt.1.5,rainwarming_mean(l,:,:),-9999.)
snowwarming_mean(l,:,:)=where(xland.lt.1.5,snowwarming_mean(l,:,:),-9999.)
precip_sig(l,:,:)=where(xland.lt.1.5,precip_sig(l,:,:),-9999.)
rain_sig(l,:,:)=where(xland.lt.1.5,rain_sig(l,:,:),-9999.)
snow_sig(l,:,:)=where(xland.lt.1.5,snow_sig(l,:,:),-9999.)
rainwarming_sig(l,:,:)=where(xland.lt.1.5,rainwarming_sig(l,:,:),-9999.)
snowwarming_sig(l,:,:)=where(xland.lt.1.5,snowwarming_sig(l,:,:),-9999.)
end do

snowclim=dim_avg_n(snow1(:,0,:,:),0)
do l=0,2
snow_mean(l,:,:)=where(snowclim.gt.5,snow_mean(l,:,:),-9999.)
snowwarming_mean(l,:,:)=where(snowclim.gt.5,snowwarming_mean(l,:,:),-9999.)
snow_sig(l,:,:)=where(snowclim.gt.5,snow_sig(l,:,:),-9999.)
snowwarming_sig(l,:,:)=where(snowclim.gt.5,snowwarming_sig(l,:,:),-9999.)
end do

precip_mean@_FillValue=-9999.
rain_mean@_FillValue=-9999.
rainwarming_mean@_FillValue=-9999.
snow_mean@_FillValue=-9999.
snowwarming_mean@_FillValue=-9999.

snow_mean=rain_mean+snow_mean

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

lon2d=infile->lon
lat2d=infile->lat

precip_mean@coordinates="degrees lat2d lon2d"
precip_mean@lat2d=lat2d
precip_mean@lon2d=lon2d

rain_mean@coordinates="degrees lat2d lon2d"
rain_mean@lat2d=lat2d
rain_mean@lon2d=lon2d

snow_mean@coordinates="degrees lat2d lon2d"
snow_mean@lat2d=lat2d
snow_mean@lon2d=lon2d

rainwarming_mean@coordinates="degrees lat2d lon2d"
rainwarming_mean@lat2d=lat2d
rainwarming_mean@lon2d=lon2d

snowwarming_mean@coordinates="degrees lat2d lon2d"
snowwarming_mean@lat2d=lat2d
snowwarming_mean@lon2d=lon2d

precip_sig@coordinates="degrees lat2d lon2d"
precip_sig@lat2d=lat2d
precip_sig@lon2d=lon2d

rain_sig@coordinates="degrees lat2d lon2d"
rain_sig@lat2d=lat2d
rain_sig@lon2d=lon2d

snow_sig@coordinates="degrees lat2d lon2d"
snow_sig@lat2d=lat2d
snow_sig@lon2d=lon2d

rainwarming_sig@coordinates="degrees lat2d lon2d"
rainwarming_sig@lat2d=lat2d
rainwarming_sig@lon2d=lon2d

snowwarming_sig@coordinates="degrees lat2d lon2d"
snowwarming_sig@lat2d=lat2d
snowwarming_sig@lon2d=lon2d

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

wks = gsn_open_wks("pdf","15panel_warminglevels_rx1day")            
 plot = new(24,graphic)

  res1                     = True
  res1@mpProjection        = "LambertConformal"
  res1@gsnMaskLambertConformal = True
  res1@gsnAddCyclic        = False
  res1@mpMinLatF             = 31 
  res1@mpMaxLatF             = 49.5
  res1@mpMinLonF             = 235
  res1@mpMaxLonF             = 256.3
  res1@mpOutlineBoundarySets     = "GeophysicalAndUSStates"
  res1@gsnDraw             = False         
  res1@gsnFrame            = False        
  res1@cnInfoLabelOn       = False         
  res1@cnFillOn            = True          
  res1@cnLinesOn           = False	 
  res1@cnLineLabelsOn      = False      
  res1@lbLabelBarOn        = False
  res1@gsnLeftStringFontHeightF = 0.029
  res1@cnLevelSelectionMode = "ExplicitLevels"  
  res1@cnLevels    = ispan(-20,20,2)
  res1@cnFillPalette       = "MPL_BrBG"
  
  res2                     = True
  res2@gsnDraw             = False         
  res2@gsnFrame            = False        
  res2@cnLinesOn           = False	
  res2@cnLineLabelsOn      = False   
  res2@cnInfoLabelOn       = False    
  res2@cnLevelSelectionMode = "ManualLevels" 
  res2@cnMinLevelValF      = 0.7    
  res2@cnMaxLevelValF      = 0.75  
  res2@cnLevelSpacingF     = 0.05

  res3                     = True
  res3@gsnDraw             = False      
  res3@gsnFrame            = False   
  res3@cnLinesOn           = False
  res3@cnLineLabelsOn      = False 
  res3@lbLabelBarOn        = False
  res3@gsnShadeFillType = "pattern"
  res3@gsnShadeHigh = 17   
  
  txres               = True
  txres@xyMonoMarkerColor  = False
  txres@txFontHeightF = 0.019
  ;txres@txJust        = "Left"
 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  res1@gsnLeftString       = "(a)"
  plot(1) = gsn_csm_contour_map(wks,precip_mean(0,:,:),res1)  
  plotsig1 = gsn_csm_contour(wks,precip_sig(0,:,:),res2)
  plotsig1 = gsn_contour_shade(plotsig1,-9999,0.75,res3)
  overlay(plot(1),plotsig1)  


  res1@gsnLeftString       = "(b)"
  plot(2) = gsn_csm_contour_map(wks,rain_mean(0,:,:),res1)
  plotsig2 = gsn_csm_contour(wks,rain_sig(0,:,:),res2)
  plotsig2 = gsn_contour_shade(plotsig2,-9999,0.75,res3)
  overlay(plot(2),plotsig2)  
  

  res1@gsnLeftString       = "(c)"
  plot(3) = gsn_csm_contour_map(wks,rainwarming_mean(0,:,:),res1)
  plotsig3 = gsn_csm_contour(wks,rainwarming_sig(0,:,:),res2)
  plotsig3 = gsn_contour_shade(plotsig3,-9999,0.75,res3)
  overlay(plot(3),plotsig3)  
  

  res1@gsnLeftString       = "(d)"
  plot(4) = gsn_csm_contour_map(wks,snow_mean(0,:,:),res1)
  plotsig4 = gsn_csm_contour(wks,snow_sig(0,:,:),res2)
  plotsig4 = gsn_contour_shade(plotsig4,-9999,0.75,res3)
  overlay(plot(4),plotsig4)  
  

  res1@gsnLeftString       = "(e)"
  plot(5) = gsn_csm_contour_map(wks,snowwarming_mean(0,:,:),res1)
  plotsig5 = gsn_csm_contour(wks,snowwarming_sig(0,:,:),res2)
  plotsig5 = gsn_contour_shade(plotsig5,-9999,0.75,res3)
  overlay(plot(5),plotsig5)  

  
  res1@gsnLeftString       = "(f)"
  plot(7) = gsn_csm_contour_map(wks,precip_mean(1,:,:),res1)  
  plotsig7 = gsn_csm_contour(wks,precip_sig(1,:,:),res2)
  plotsig7 = gsn_contour_shade(plotsig7,-9999,0.75,res3)
  overlay(plot(7),plotsig7)  

  res1@gsnLeftString       = "(g)"
  plot(8) = gsn_csm_contour_map(wks,rain_mean(1,:,:),res1)
  plotsig8 = gsn_csm_contour(wks,rain_sig(1,:,:),res2)
  plotsig8 = gsn_contour_shade(plotsig8,-9999,0.75,res3)
  overlay(plot(8),plotsig8)  
  
  res1@gsnLeftString       = "(h)"
  plot(9) = gsn_csm_contour_map(wks,rainwarming_mean(1,:,:),res1)
  plotsig9 = gsn_csm_contour(wks,rainwarming_sig(1,:,:),res2)
  plotsig9 = gsn_contour_shade(plotsig9,-9999,0.75,res3)
  overlay(plot(9),plotsig9)  
  
  res1@gsnLeftString       = "(i)"
  plot(10) = gsn_csm_contour_map(wks,snow_mean(1,:,:),res1)
  plotsig10 = gsn_csm_contour(wks,snow_sig(1,:,:),res2)
  plotsig10 = gsn_contour_shade(plotsig10,-9999,0.75,res3)
  overlay(plot(10),plotsig10)  
  
  res1@gsnLeftString       = "(j)"
  plot(11) = gsn_csm_contour_map(wks,snowwarming_mean(1,:,:),res1)
  plotsig11 = gsn_csm_contour(wks,snowwarming_sig(1,:,:),res2)
  plotsig11 = gsn_contour_shade(plotsig11,-9999,0.75,res3)
  overlay(plot(11),plotsig11)  
  
  
  
  
  
  res1@gsnLeftString       = "(k)"
  plot(13) = gsn_csm_contour_map(wks,precip_mean(2,:,:),res1)  
  plotsig13 = gsn_csm_contour(wks,precip_sig(2,:,:),res2)
  plotsig13 = gsn_contour_shade(plotsig13,-9999,0.75,res3)
  overlay(plot(13),plotsig13)  

  res1@gsnLeftString       = "(l)"
  plot(14) = gsn_csm_contour_map(wks,rain_mean(2,:,:),res1)
  plotsig14 = gsn_csm_contour(wks,rain_sig(2,:,:),res2)
  plotsig14 = gsn_contour_shade(plotsig14,-9999,0.75,res3)
  overlay(plot(14),plotsig14)  
  
  res1@gsnLeftString       = "(m)"
  plot(15) = gsn_csm_contour_map(wks,rainwarming_mean(2,:,:),res1)
  plotsig15 = gsn_csm_contour(wks,rainwarming_sig(2,:,:),res2)
  plotsig15 = gsn_contour_shade(plotsig15,-9999,0.75,res3)
  overlay(plot(15),plotsig15)  
  
  res1@gsnLeftString       = "(n)"
  plot(16) = gsn_csm_contour_map(wks,snow_mean(2,:,:),res1)
  plotsig16 = gsn_csm_contour(wks,snow_sig(2,:,:),res2)
  plotsig16 = gsn_contour_shade(plotsig16,-9999,0.75,res3)
  overlay(plot(16),plotsig16)  
 
  res1@gsnLeftString       = "(o)"
  plot(17) = gsn_csm_contour_map(wks,snowwarming_mean(2,:,:),res1)
  plotsig17 = gsn_csm_contour(wks,snowwarming_sig(2,:,:),res2)
  plotsig17 = gsn_contour_shade(plotsig17,-9999,0.75,res3)
  overlay(plot(17),plotsig17)   
  

  
  ;plot(19) = gsn_csm_contour_map(wks,precip_mean(p,:,:),res1)  
  ;plotprecip_sig = gsn_csm_contour(wks,precip_sig,res2)
  ;plotprecip_sig = gsn_contour_shade(plotprecip_sig,-9999,0.75,res3)
  ;overlay(plot(19),plotprecip_sig)  
  
  ;plot(20) = gsn_csm_contour_map(wks,rain_mean(p,:,:),res1)  
  ;plotrain_sig = gsn_csm_contour(wks,rain_sig,res2)
  ;plotrain_sig = gsn_contour_shade(plotrain_sig,-9999,0.75,res3)
  ;overlay(plot(20),plotrain_sig)    
  
  ;plot(21) = gsn_csm_contour_map(wks,rainwarming_mean(p,:,:),res1)  
  ;plotrainwarming_sig = gsn_csm_contour(wks,rainwarming_sig,res2)
  ;plotrainwarming_sig = gsn_contour_shade(plotrainwarming_sig,-9999,0.75,res3)
  ;overlay(plot(21),plotrainwarming_sig)    
  
  ;plot(22) = gsn_csm_contour_map(wks,snow_mean(p,:,:),res1)  
  ;plotsnow_sig = gsn_csm_contour(wks,snow_sig,res2)
  ;plotsnow_sig = gsn_contour_shade(plotsnow_sig,-9999,0.75,res3)
  ;overlay(plot(22),plotsnow_sig)     
  
  ;plot(23) = gsn_csm_contour_map(wks,snowwarming_mean(p,:,:),res1)
  ;plotsnowwarming_sig = gsn_csm_contour(wks,snowwarming_sig,res2)
  ;plotsnowwarming_sig = gsn_contour_shade(plotsnowwarming_sig,-9999,0.75,res3)
  ;overlay(plot(23),plotsnowwarming_sig)     
  

   txres@txFontHeightF = 0.012
   gsn_text_ndc      (wks,"~F33~D~F21~P/P",0.25,0.92,txres)
   gsn_text_ndc      (wks,"~F33~D~F21~R/R",0.415,0.92,txres)
   gsn_text_ndc      (wks,"~F33~D~F21~R/R~F18~-~F33~D~F21~P/P",0.579,0.92,txres)
   gsn_text_ndc      (wks,"~F33~D~F21~S/S",0.749,0.92,txres)
   gsn_text_ndc      (wks,"~F33~D~F21~S/S~F18~-~F33~D~F21~P/P",0.914,0.92,txres)
   
   
   
   
   txres@txAngleF = 90
   gsn_text_ndc      (wks,"+2K ~F18~- ~F21~Hist",0.15,0.83,txres)
   gsn_text_ndc      (wks,"+1K ~F18~- ~F21~Hist",0.15,0.63,txres)
   gsn_text_ndc      (wks,"+2K ~F18~- ~F21~+1K",0.15,0.43,txres)

;************************************************

  
  resp                   = True
  resp@gsnFrame          = False
  resp@gsnPanelScaleplotIndex      = 1
  resp@gsnPanelXWhiteSpacePercent = 0
  resp@gsnPanelYWhiteSpacePercent = 7
  resp@gsnPanelLabelBar         = True
  resp@pmLabelBarHeightF        = 0.03
  resp@pmLabelBarWidthF        = 0.75
  resp@pmLabelBarParallelPosF = 0.08
  resp@pmLabelBarOrthogonalPosF = -0.02
  resp@lbTitleString            = "%/K"
  resp@lbTitleFontHeightF       = 0.01
  resp@lbTitlePosition          = "Bottom"     
  resp@lbLabelFontHeightF       = 0.01

  gsn_panel(wks,plot,(/4,6/),resp)
  
hgtfile=addfile("static_d02.nc","r")
hgt=hgtfile->hgt
do l=0,2
precip_mean(l,:,:)=where(hgt.gt.1000,precip_mean(l,:,:),-9999)
rain_mean(l,:,:)=where(hgt.gt.1000,rain_mean(l,:,:),-9999)
snow_mean(l,:,:)=where(hgt.gt.1000,snow_mean(l,:,:),-9999)
end do
precip_mean=where(precip_mean.lt.100000,precip_mean,-9999.)
rain_mean=where(rain_mean.lt.100000,rain_mean,-9999.)
precip_mean@_FillValue=-9999.
rain_mean@_FillValue=-9999.
snow_mean@_FillValue=-9999.
print(avg(precip_mean(0,:,:))+" "+avg(rain_mean(0,:,:))+" "+avg(snow_mean(0,:,:)))

do l=0,2
rain_mean(l,:,:)=where(lon2d.gt.-114,rain_mean(l,:,:),-9999.)
end do

rain_mean=where(rain_mean.gt.0,rain_mean,-9999.)

print(avg(snow_mean(1,:,:))+" "+avg(snow_mean(2,:,:)))


end
