begin

;Sierras on WRF grid
ivals1=ispan(70,100,1)
jvals1=ispan(150,205,1)

;Cascades on interp grid
ivals2=ispan(160,185,1)
jvals2=ispan(200,250,1)

;Wasatch-Uinta on interp grid
ivals3=ispan(255,290,1)
jvals3=ispan(160,200,1)

;South Rockies on interp grid
;ivals3=ispan(300,350,1)
;jvals3=ispan(140,190,1)

;Mid Rockies on interp grid
ivals4=ispan(265,310,1)
jvals4=ispan(200,240,1)

xend1=dimsizes(ivals1)-1
xend2=dimsizes(ivals2)-1
xend3=dimsizes(ivals3)-1
xend4=dimsizes(ivals4)-1


gcm=(/"ACCESS-CM2","CanESM5","CESM2","CNRM-ESM2-1","EC-Earth3","EC-Earth3-Veg","FGOALS-g3","GISS-E2-1-G","MIROC6","MPI-ESM1-2-HR","MPI-ESM1-2-LR","NorESM2-MM","TaiESM1","UKESM1-0-LL"/)

staticfile1=addfile("static_d02.nc","r")
staticfile2=addfile("static_d02_interp.nc","r")

warminginds=(/0,4/)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

precip1a=new((/14,2,xend1+1/),float)
rain1a=new((/14,2,xend1+1/),float)
snow1a=new((/14,2,xend1+1/),float)
t1a=new((/14,2,xend1+1/),float)

deltaprecip1a=new((/14,xend1+1/),float)
deltarain1a=new((/14,xend1+1/),float)
deltasnow1a=new((/14,xend1+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_d02_halflevels_rx1day.nc","r")
precip1a(m,:,:)=dim_avg_n(infile->precip(warminginds,jvals1,ivals1),1)
rain1a(m,:,:)=dim_avg_n(infile->rain(warminginds,jvals1,ivals1),1)
snow1a(m,:,:)=dim_avg_n(infile->snow(warminginds,jvals1,ivals1),1)
t1a(m,:,:)=dim_avg_n(infile->t2_precip(warminginds,jvals1,ivals1),1)-273.15
end do

deltaprecip1a=(precip1a(:,1,:)-precip1a(:,0,:))/precip1a(:,0,:)*100/2
deltarain1a=(rain1a(:,1,:)-rain1a(:,0,:))/rain1a(:,0,:)*100/2
deltasnow1a=(snow1a(:,1,:)-snow1a(:,0,:))/snow1a(:,0,:)*100/2

precip1=new((/3,xend1+1/),float)
rain1=new((/3,xend1+1/),float)
snow1=new((/3,xend1+1/),float)
thist1=new((/3,xend1+1/),float)
tfut1=new((/3,xend1+1/),float)

precip1(0,:)=dim_avg_n(precip1a(:,0,:),0)-dim_stddev_n(precip1a(:,0,:),0)
rain1(0,:)=dim_avg_n(rain1a(:,0,:),0)-dim_stddev_n(rain1a(:,0,:),0)
snow1(0,:)=dim_avg_n(snow1a(:,0,:),0)-dim_stddev_n(snow1a(:,0,:),0)
thist1(0,:)=dim_avg_n(t1a(:,0,:),0)-dim_stddev_n(t1a(:,0,:),0)
tfut1(0,:)=dim_avg_n(t1a(:,1,:),0)-dim_stddev_n(t1a(:,1,:),0)

precip1(1,:)=dim_avg_n(precip1a(:,0,:),0)
rain1(1,:)=dim_avg_n(rain1a(:,0,:),0)
snow1(1,:)=dim_avg_n(snow1a(:,0,:),0)
thist1(1,:)=dim_avg_n(t1a(:,0,:),0)
tfut1(1,:)=dim_avg_n(t1a(:,1,:),0)

precip1(2,:)=dim_avg_n(precip1a(:,0,:),0)+dim_stddev_n(precip1a(:,0,:),0)
rain1(2,:)=dim_avg_n(rain1a(:,0,:),0)+dim_stddev_n(rain1a(:,0,:),0)
snow1(2,:)=dim_avg_n(snow1a(:,0,:),0)+dim_stddev_n(snow1a(:,0,:),0)
thist1(2,:)=dim_avg_n(t1a(:,0,:),0)+dim_stddev_n(t1a(:,0,:),0)
tfut1(2,:)=dim_avg_n(t1a(:,1,:),0)+dim_stddev_n(t1a(:,1,:),0)

deltaprecip1=new((/3,xend1+1/),float)
deltarain1=new((/3,xend1+1/),float)
deltasnow1=new((/3,xend1+1/),float)

deltaprecip1(0,:)=dim_avg_n(deltaprecip1a,0)-dim_stddev_n(deltaprecip1a,0)
deltarain1(0,:)=dim_avg_n(deltarain1a,0)-dim_stddev_n(deltarain1a,0)
deltasnow1(0,:)=dim_avg_n(deltasnow1a,0)-dim_stddev_n(deltasnow1a,0)

deltaprecip1(1,:)=dim_avg_n(deltaprecip1a,0)
deltarain1(1,:)=dim_avg_n(deltarain1a,0)
deltasnow1(1,:)=dim_avg_n(deltasnow1a,0)

deltaprecip1(2,:)=dim_avg_n(deltaprecip1a,0)+dim_stddev_n(deltaprecip1a,0)
deltarain1(2,:)=dim_avg_n(deltarain1a,0)+dim_stddev_n(deltarain1a,0)
deltasnow1(2,:)=dim_avg_n(deltasnow1a,0)+dim_stddev_n(deltasnow1a,0)

;deltasnow1=where(snow1.gt.5,deltasnow1,-9999.)
;thist1=where(snow1.gt.5,thist1,-9999.)
;tfut1=where(snow1.gt.5,tfut1,-9999.)
;deltasnow1@_FillValue=-9999.
;thist1@_FillValue=-9999.
;tfut1@_FillValue=-9999.

hgt1=dim_avg_n(staticfile1->hgt(jvals1,ivals1),0)/1000

lon1=staticfile1->lon(jvals1(0),ivals1)
delete(lon1@units)
delete(lon1@description)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

precip2a=new((/14,2,xend2+1/),float)
rain2a=new((/14,2,xend2+1/),float)
snow2a=new((/14,2,xend2+1/),float)
t2a=new((/14,2,xend2+1/),float)

deltaprecip2a=new((/14,xend2+1/),float)
deltarain2a=new((/14,xend2+1/),float)
deltasnow2a=new((/14,xend2+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_d02_halflevels_rx1day_interp.nc","r")
precip2a(m,:,:)=dim_avg_n(infile->precip(warminginds,jvals2,ivals2),1)
rain2a(m,:,:)=dim_avg_n(infile->rain(warminginds,jvals2,ivals2),1)
snow2a(m,:,:)=dim_avg_n(infile->snow(warminginds,jvals2,ivals2),1)
t2a(m,:,:)=dim_avg_n(infile->t2_precip(warminginds,jvals2,ivals2),1)-273.15
end do

deltaprecip2a=(precip2a(:,1,:)-precip2a(:,0,:))/precip2a(:,0,:)*100/2
deltarain2a=(rain2a(:,1,:)-rain2a(:,0,:))/rain2a(:,0,:)*100/2
deltasnow2a=(snow2a(:,1,:)-snow2a(:,0,:))/snow2a(:,0,:)*100/2

precip2=new((/3,xend2+1/),float)
rain2=new((/3,xend2+1/),float)
snow2=new((/3,xend2+1/),float)
thist2=new((/3,xend2+1/),float)
tfut2=new((/3,xend2+1/),float)

precip2(0,:)=dim_avg_n(precip2a(:,0,:),0)-dim_stddev_n(precip2a(:,0,:),0)
rain2(0,:)=dim_avg_n(rain2a(:,0,:),0)-dim_stddev_n(rain2a(:,0,:),0)
snow2(0,:)=dim_avg_n(snow2a(:,0,:),0)-dim_stddev_n(snow2a(:,0,:),0)
thist2(0,:)=dim_avg_n(t2a(:,0,:),0)-dim_stddev_n(t2a(:,0,:),0)
tfut2(0,:)=dim_avg_n(t2a(:,1,:),0)-dim_stddev_n(t2a(:,1,:),0)

precip2(1,:)=dim_avg_n(precip2a(:,0,:),0)
rain2(1,:)=dim_avg_n(rain2a(:,0,:),0)
snow2(1,:)=dim_avg_n(snow2a(:,0,:),0)
thist2(1,:)=dim_avg_n(t2a(:,0,:),0)
tfut2(1,:)=dim_avg_n(t2a(:,1,:),0)

precip2(2,:)=dim_avg_n(precip2a(:,0,:),0)+dim_stddev_n(precip2a(:,0,:),0)
rain2(2,:)=dim_avg_n(rain2a(:,0,:),0)+dim_stddev_n(rain2a(:,0,:),0)
snow2(2,:)=dim_avg_n(snow2a(:,0,:),0)+dim_stddev_n(snow2a(:,0,:),0)
thist2(2,:)=dim_avg_n(t2a(:,0,:),0)+dim_stddev_n(t2a(:,0,:),0)
tfut2(2,:)=dim_avg_n(t2a(:,1,:),0)+dim_stddev_n(t2a(:,1,:),0)

deltaprecip2=new((/3,xend2+1/),float)
deltarain2=new((/3,xend2+1/),float)
deltasnow2=new((/3,xend2+1/),float)

deltaprecip2(0,:)=dim_avg_n(deltaprecip2a,0)-dim_stddev_n(deltaprecip2a,0)
deltarain2(0,:)=dim_avg_n(deltarain2a,0)-dim_stddev_n(deltarain2a,0)
deltasnow2(0,:)=dim_avg_n(deltasnow2a,0)-dim_stddev_n(deltasnow2a,0)

deltaprecip2(1,:)=dim_avg_n(deltaprecip2a,0)
deltarain2(1,:)=dim_avg_n(deltarain2a,0)
deltasnow2(1,:)=dim_avg_n(deltasnow2a,0)

deltaprecip2(2,:)=dim_avg_n(deltaprecip2a,0)+dim_stddev_n(deltaprecip2a,0)
deltarain2(2,:)=dim_avg_n(deltarain2a,0)+dim_stddev_n(deltarain2a,0)
deltasnow2(2,:)=dim_avg_n(deltasnow2a,0)+dim_stddev_n(deltasnow2a,0)

;deltasnow2=where(snow2.gt.5,deltasnow2,-9999.)
;deltasnow2@_FillValue=-9999.

hgt2=dim_avg_n(staticfile2->hgt(jvals2,ivals2),0)/1000

lon2=staticfile2->lon(ivals2)-360
;delete(lon2@units)
;delete(lon2@description)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

precip3a=new((/14,2,xend3+1/),float)
rain3a=new((/14,2,xend3+1/),float)
snow3a=new((/14,2,xend3+1/),float)
t3a=new((/14,2,xend3+1/),float)

deltaprecip3a=new((/14,xend3+1/),float)
deltarain3a=new((/14,xend3+1/),float)
deltasnow3a=new((/14,xend3+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_d02_halflevels_rx1day_interp.nc","r")
precip3a(m,:,:)=dim_avg_n(infile->precip(warminginds,jvals3,ivals3),1)
rain3a(m,:,:)=dim_avg_n(infile->rain(warminginds,jvals3,ivals3),1)
snow3a(m,:,:)=dim_avg_n(infile->snow(warminginds,jvals3,ivals3),1)
t3a(m,:,:)=dim_avg_n(infile->t2_precip(warminginds,jvals3,ivals3),1)-273.15
end do

deltaprecip3a=(precip3a(:,1,:)-precip3a(:,0,:))/precip3a(:,0,:)*100/2
deltarain3a=(rain3a(:,1,:)-rain3a(:,0,:))/rain3a(:,0,:)*100/2
deltasnow3a=(snow3a(:,1,:)-snow3a(:,0,:))/snow3a(:,0,:)*100/2

precip3=new((/3,xend3+1/),float)
rain3=new((/3,xend3+1/),float)
snow3=new((/3,xend3+1/),float)
thist3=new((/3,xend3+1/),float)
tfut3=new((/3,xend3+1/),float)

precip3(0,:)=dim_avg_n(precip3a(:,0,:),0)-dim_stddev_n(precip3a(:,0,:),0)
rain3(0,:)=dim_avg_n(rain3a(:,0,:),0)-dim_stddev_n(rain3a(:,0,:),0)
snow3(0,:)=dim_avg_n(snow3a(:,0,:),0)-dim_stddev_n(snow3a(:,0,:),0)
thist3(0,:)=dim_avg_n(t3a(:,0,:),0)-dim_stddev_n(t3a(:,0,:),0)
tfut3(0,:)=dim_avg_n(t3a(:,1,:),0)-dim_stddev_n(t3a(:,1,:),0)

precip3(1,:)=dim_avg_n(precip3a(:,0,:),0)
rain3(1,:)=dim_avg_n(rain3a(:,0,:),0)
snow3(1,:)=dim_avg_n(snow3a(:,0,:),0)
thist3(1,:)=dim_avg_n(t3a(:,0,:),0)
tfut3(1,:)=dim_avg_n(t3a(:,1,:),0)

precip3(2,:)=dim_avg_n(precip3a(:,0,:),0)+dim_stddev_n(precip3a(:,0,:),0)
rain3(2,:)=dim_avg_n(rain3a(:,0,:),0)+dim_stddev_n(rain3a(:,0,:),0)
snow3(2,:)=dim_avg_n(snow3a(:,0,:),0)+dim_stddev_n(snow3a(:,0,:),0)
thist3(2,:)=dim_avg_n(t3a(:,0,:),0)+dim_stddev_n(t3a(:,0,:),0)
tfut3(2,:)=dim_avg_n(t3a(:,1,:),0)+dim_stddev_n(t3a(:,1,:),0)

deltaprecip3=new((/3,xend3+1/),float)
deltarain3=new((/3,xend3+1/),float)
deltasnow3=new((/3,xend3+1/),float)

deltaprecip3(0,:)=dim_avg_n(deltaprecip3a,0)-dim_stddev_n(deltaprecip3a,0)
deltarain3(0,:)=dim_avg_n(deltarain3a,0)-dim_stddev_n(deltarain3a,0)
deltasnow3(0,:)=dim_avg_n(deltasnow3a,0)-dim_stddev_n(deltasnow3a,0)

deltaprecip3(1,:)=dim_avg_n(deltaprecip3a,0)
deltarain3(1,:)=dim_avg_n(deltarain3a,0)
deltasnow3(1,:)=dim_avg_n(deltasnow3a,0)

deltaprecip3(2,:)=dim_avg_n(deltaprecip3a,0)+dim_stddev_n(deltaprecip3a,0)
deltarain3(2,:)=dim_avg_n(deltarain3a,0)+dim_stddev_n(deltarain3a,0)
deltasnow3(2,:)=dim_avg_n(deltasnow3a,0)+dim_stddev_n(deltasnow3a,0)

;deltasnow3=where(snow3.gt.5,deltasnow3,-9999.)
;deltasnow3@_FillValue=-9999.

hgt3=dim_avg_n(staticfile2->hgt(jvals3,ivals3),0)/1000

lon3=staticfile2->lon(ivals3)-360
;delete(lon3@units)
;delete(lon3@description)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

precip4a=new((/14,2,xend4+1/),float)
rain4a=new((/14,2,xend4+1/),float)
snow4a=new((/14,2,xend4+1/),float)
t4a=new((/14,2,xend4+1/),float)

deltaprecip4a=new((/14,xend4+1/),float)
deltarain4a=new((/14,xend4+1/),float)
deltasnow4a=new((/14,xend4+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_d02_halflevels_rx1day_interp.nc","r")
precip4a(m,:,:)=dim_avg_n(infile->precip(warminginds,jvals4,ivals4),1)
rain4a(m,:,:)=dim_avg_n(infile->rain(warminginds,jvals4,ivals4),1)
snow4a(m,:,:)=dim_avg_n(infile->snow(warminginds,jvals4,ivals4),1)
t4a(m,:,:)=dim_avg_n(infile->t2_precip(warminginds,jvals4,ivals4),1)-273.15
end do

deltaprecip4a=(precip4a(:,1,:)-precip4a(:,0,:))/precip4a(:,0,:)*100/2
deltarain4a=(rain4a(:,1,:)-rain4a(:,0,:))/rain4a(:,0,:)*100/2
deltasnow4a=(snow4a(:,1,:)-snow4a(:,0,:))/snow4a(:,0,:)*100/2

precip4=new((/3,xend4+1/),float)
rain4=new((/3,xend4+1/),float)
snow4=new((/3,xend4+1/),float)
thist4=new((/3,xend4+1/),float)
tfut4=new((/3,xend4+1/),float)

precip4(0,:)=dim_avg_n(precip4a(:,0,:),0)-dim_stddev_n(precip4a(:,0,:),0)
rain4(0,:)=dim_avg_n(rain4a(:,0,:),0)-dim_stddev_n(rain4a(:,0,:),0)
snow4(0,:)=dim_avg_n(snow4a(:,0,:),0)-dim_stddev_n(snow4a(:,0,:),0)
thist4(0,:)=dim_avg_n(t4a(:,0,:),0)-dim_stddev_n(t4a(:,0,:),0)
tfut4(0,:)=dim_avg_n(t4a(:,1,:),0)-dim_stddev_n(t4a(:,1,:),0)

precip4(1,:)=dim_avg_n(precip4a(:,0,:),0)
rain4(1,:)=dim_avg_n(rain4a(:,0,:),0)
snow4(1,:)=dim_avg_n(snow4a(:,0,:),0)
thist4(1,:)=dim_avg_n(t4a(:,0,:),0)
tfut4(1,:)=dim_avg_n(t4a(:,1,:),0)

precip4(2,:)=dim_avg_n(precip4a(:,0,:),0)+dim_stddev_n(precip4a(:,0,:),0)
rain4(2,:)=dim_avg_n(rain4a(:,0,:),0)+dim_stddev_n(rain4a(:,0,:),0)
snow4(2,:)=dim_avg_n(snow4a(:,0,:),0)+dim_stddev_n(snow4a(:,0,:),0)
thist4(2,:)=dim_avg_n(t4a(:,0,:),0)+dim_stddev_n(t4a(:,0,:),0)
tfut4(2,:)=dim_avg_n(t4a(:,1,:),0)+dim_stddev_n(t4a(:,1,:),0)

deltaprecip4=new((/3,xend4+1/),float)
deltarain4=new((/3,xend4+1/),float)
deltasnow4=new((/3,xend4+1/),float)

deltaprecip4(0,:)=dim_avg_n(deltaprecip4a,0)-dim_stddev_n(deltaprecip4a,0)
deltarain4(0,:)=dim_avg_n(deltarain4a,0)-dim_stddev_n(deltarain4a,0)
deltasnow4(0,:)=dim_avg_n(deltasnow4a,0)-dim_stddev_n(deltasnow4a,0)

deltaprecip4(1,:)=dim_avg_n(deltaprecip4a,0)
deltarain4(1,:)=dim_avg_n(deltarain4a,0)
deltasnow4(1,:)=dim_avg_n(deltasnow4a,0)

deltaprecip4(2,:)=dim_avg_n(deltaprecip4a,0)+dim_stddev_n(deltaprecip4a,0)
deltarain4(2,:)=dim_avg_n(deltarain4a,0)+dim_stddev_n(deltarain4a,0)
deltasnow4(2,:)=dim_avg_n(deltasnow4a,0)+dim_stddev_n(deltasnow4a,0)

;deltasnow4=where(snow4.gt.5,deltasnow4,-9999.)
;deltasnow4@_FillValue=-9999.

hgt4=dim_avg_n(staticfile2->hgt(jvals4,ivals4),0)/1000

lon4=staticfile2->lon(ivals4)-360
;delete(lon4@units)
;delete(lon4@description)

print(deltasnow4(1,:))
print(deltasnow4(1,:)-deltasnow4(0,:))
print(hgt4*1000)

;print(deltarain3(1,:))
;print(deltarain3(1,:)-deltarain3(0,:))
;print(hgt3*1000)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

wks = gsn_open_wks("pdf","20panel_cs_rx1day")            
 plot = new(30,graphic)

  res1                     = True
  res1@gsnDraw             = False           
  res1@gsnFrame            = False
  res1@gsnLeftStringFontHeightF = 0.045
  ;res1@tiXAxisString = ""
  res1@tiXAxisFontHeightF = 0.045
  res1@tiYAxisFontHeightF = 0.045
  res1@tmYLLabelFontHeightF = 0.045
  res1@tmYRLabelFontHeightF = 0.045
  res1@tmXBLabelFontHeightF = 0.045
  ;res1@xyDashPattern  = 0     
  ;res1@trXMinF = -120.3346
  ;res1@trXMaxF = -117.7679
  ;res1@tmXBMinorOn = True  
  res1@xyDashPatterns      = (/0,0,0/)

  ;res1@vpXF            = 0.         
  ;res1@vpWidthF        = 2.5	


  hgtres                     = True
  hgtres@gsnDraw             = False           
  hgtres@gsnFrame            = False
  hgtres@gsnLeftStringFontHeightF = 0.065
  hgtres@gsnRightStringFontHeightF = 0.065
  ;hgtres@tiXAxisString = ""
  hgtres@tiXAxisFontHeightF = 0.045
  hgtres@tiYAxisFontHeightF = 0.045
  hgtres@tmYLLabelFontHeightF = 0.045
  hgtres@tmXBLabelFontHeightF = 0.038
  hgtres@gsnYRefLine           = 0.0
  hgtres@gsnAboveYRefLineColor = "tan"
  hgtres@tmYLPrecision = 2
  hgtres@tmXBMode = "Explicit" 
  hgtres@tmXBValues      = fspan(-125,-105,41)
  hgtres@tmXBLabels      = (/"125W","","124W","","123W","","122W","","121W","","120W","","119W","","118W","","117W","","116W","","115W","","114W","","113W","","112W","","111W","","110W","","109W","","108W","","107W","","106W","","105W"/)
  
 

  
  plres=True
  plres@gsLineColor = "blue"
  plres@gsLineThicknessF = 20.0

  genres=True
  genres@ItemSpacePercent=12.
  genres@YPosPercent = 90.
  genres@XPosPercent = 0.
  genres@LineLabelWhiteSpacePercent = 1.

  lineres = True
  lineres@lgLineColors = (/"black","blue","red"/)
  lineres@LineLengthPercent = 8 
  lineres@lgLineThicknesses = (/2,2,2/)
 
  textres = True
  textres@lgLabelFontHeights = (/0.045,0.045,0.045/) 
  textres@lgLabels=(/"P","R","S"/)
  textres@lgDashPatterns     = (/0,0,0/) 

  dashres = True
  dashres@gsLineColor = "red"
  dashres@gsLineDashPattern = 0
  
  txres               = True
  txres@xyMonoMarkerColor  = False
  txres@txFontHeightF = 0.019

  genres@YPosPercent = 90.
  genres@XPosPercent = 5.
  textres@lgLabelFontHeights = (/0.045,0.045,0.045/) 
  
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
  
 

  res1@trYMinF = 0.
  res1@trYMaxF = 145.
  hgtres@trYMinF = 0.
  hgtres@trYMaxF = 2.5
  hgtres@tiYAxisString = "Elevation (km)"
  res1@tiYAxisString = ""
  
  res1@xyLineThicknesses      = (/1,2,1/)


  res1@gsnLeftString       = "(a)" 
  res1@xyLineColors      = (/"gray","black","gray"/)
  res1@gsnXYFillColors = "gray"
  plot(1)=gsn_csm_xy2(wks,lon1,hgt1,precip1,hgtres,res1)
  res1@xyLineColors      = (/"SteelBlue1","blue","SteelBlue1"/)
  res1@gsnXYFillColors = "SteelBlue1"
  plot1a=gsn_csm_xy2(wks,lon1,hgt1,rain1,hgtres,res1)
  res1@xyLineColors      = (/"pink","red","pink"/)
  res1@gsnXYFillColors = "pink"
  plot1b=gsn_csm_xy2(wks,lon1,hgt1,snow1,hgtres,res1)  
  overlay(plot(1),plot1a)
  overlay(plot(1),plot1b)  

  
  res1@trYMinF = 0.
  res1@trYMaxF = 102.
  hgtres@trYMinF = 0.3
  hgtres@trYMaxF = 1.6
  hgtres@tiYAxisString = ""

  res1@gsnLeftString       = "(b)" 
  res1@xyLineColors      = (/"gray","black","gray"/)
  res1@gsnXYFillColors = "gray"
  plot(2)=gsn_csm_xy2(wks,lon2,hgt2,precip2,hgtres,res1)
  res1@xyLineColors      = (/"SteelBlue1","blue","SteelBlue1"/)
  res1@gsnXYFillColors = "SteelBlue1"
  plot2a=gsn_csm_xy2(wks,lon2,hgt2,rain2,hgtres,res1)
  res1@xyLineColors      = (/"pink","red","pink"/)
  res1@gsnXYFillColors = "pink"
  plot2b=gsn_csm_xy2(wks,lon2,hgt2,snow2,hgtres,res1)  
  overlay(plot(2),plot2a)
  overlay(plot(2),plot2b)  

  
  res1@trYMinF = 0.
  res1@trYMaxF = 47.
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.4

  res1@gsnLeftString       = "(c)" 
  res1@xyLineColors      = (/"gray","black","gray"/)
  res1@gsnXYFillColors = "gray"
  plot(3)=gsn_csm_xy2(wks,lon3,hgt3,precip3,hgtres,res1)
  res1@xyLineColors      = (/"SteelBlue1","blue","SteelBlue1"/)
  res1@gsnXYFillColors = "SteelBlue1"
  plot3a=gsn_csm_xy2(wks,lon3,hgt3,rain3,hgtres,res1)
  res1@xyLineColors      = (/"pink","red","pink"/)
  res1@gsnXYFillColors = "pink"
  plot3b=gsn_csm_xy2(wks,lon3,hgt3,snow3,hgtres,res1)  
  overlay(plot(3),plot3a)
  overlay(plot(3),plot3b)  

  res1@trYMinF = 0.
  res1@trYMaxF = 40.
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.5
  res1@tiYAxisString = "mm d~S~~F18~-~F21~1"

  res1@gsnLeftString       = "(d)" 
  res1@xyLineColors      = (/"gray","black","gray"/)
  res1@gsnXYFillColors = "gray"
  plot(4)=gsn_csm_xy2(wks,lon4,hgt4,precip4,hgtres,res1)
  res1@xyLineColors      = (/"SteelBlue1","blue","SteelBlue1"/)
  res1@gsnXYFillColors = "SteelBlue1"
  plot4a=gsn_csm_xy2(wks,lon4,hgt4,rain4,hgtres,res1)
  res1@xyLineColors      = (/"pink","red","pink"/)
  res1@gsnXYFillColors = "pink"
  plot4b=gsn_csm_xy2(wks,lon4,hgt4,snow4,hgtres,res1)  
  overlay(plot(4),plot4a)
  overlay(plot(4),plot4b)  


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
  
  res1@xyLineColors      = (/"gray","black","gray"/)
  res1@xyLineThicknesses      = (/1,5,1/)
  res1@gsnXYFillColors = "gray"
  
  res1@trYMinF = 0.
  res1@trYMaxF = 20.
  res1@tiYAxisString = ""

  hgtres@trYMinF = 0.
  hgtres@trYMaxF = 2.5
  hgtres@tiYAxisString = "Elevation (km)"

  res1@gsnLeftString       = "(e)"
  res1@gsnCenterString       = "" 
  plot(7)=gsn_csm_xy2(wks,lon1,hgt1,deltaprecip1,hgtres,res1) 
  
  hgtres@trYMinF = 0.3
  hgtres@trYMaxF = 1.6
  hgtres@tiYAxisString = ""

  res1@gsnLeftString       = "(f)" 
  plot(8)=gsn_csm_xy2(wks,lon2,hgt2,deltaprecip2,hgtres,res1) 
  
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.4

  res1@gsnLeftString       = "(g)" 
  plot(9)=gsn_csm_xy2(wks,lon3,hgt3,deltaprecip3,hgtres,res1) 
  
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.5
  res1@tiYAxisString = "% K~S~~F18~-~F21~1"

  res1@gsnLeftString       = "(h)" 
  plot(10)=gsn_csm_xy2(wks,lon4,hgt4,deltaprecip4,hgtres,res1) 

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  res1@trYMinF = 0.
  res1@trYMaxF = 20.
  res1@tiYAxisString = ""

  hgtres@trYMinF = 0.
  hgtres@trYMaxF = 2.5
  hgtres@tiYAxisString = "Elevation (km)"

  res1@gsnLeftString       = "(i)"
  res1@gsnCenterString       = "" 
  plot(13)=gsn_csm_xy2(wks,lon1,hgt1,deltarain1,hgtres,res1) 
  
  hgtres@trYMinF = 0.3
  hgtres@trYMaxF = 1.6
  hgtres@tiYAxisString = ""

  res1@gsnLeftString       = "(j)" 
  plot(14)=gsn_csm_xy2(wks,lon2,hgt2,deltarain2,hgtres,res1) 
  
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.4

  res1@gsnLeftString       = "(k)" 
  plot(15)=gsn_csm_xy2(wks,lon3,hgt3,deltarain3,hgtres,res1) 
  
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.5
  res1@tiYAxisString = "% K~S~~F18~-~F21~1"

  res1@gsnLeftString       = "(l)" 
  plot(16)=gsn_csm_xy2(wks,lon4,hgt4,deltarain4,hgtres,res1) 

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  res1@trYMinF = -37.
  res1@trYMaxF = 0.
  res1@tiYAxisString = ""

  hgtres@trYMinF = 0.
  hgtres@trYMaxF = 2.5
  hgtres@tiYAxisString = "Elevation (km)"

  res1@gsnLeftString       = "(m)"
  res1@gsnCenterString       = "" 
  plot(19)=gsn_csm_xy2(wks,lon1,hgt1,deltasnow1,hgtres,res1) 
  
  hgtres@trYMinF = 0.3
  hgtres@trYMaxF = 1.6
  hgtres@tiYAxisString = ""

  res1@gsnLeftString       = "(n)" 
  plot(20)=gsn_csm_xy2(wks,lon2,hgt2,deltasnow2,hgtres,res1) 
  
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.5

  res1@gsnLeftString       = "(o)" 
  plot(21)=gsn_csm_xy2(wks,lon3,hgt3,deltasnow3,hgtres,res1) 
  
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.5
  res1@tiYAxisString = "% K~S~~F18~-~F21~1"

  res1@gsnLeftString       = "(p)" 
  plot(22)=gsn_csm_xy2(wks,lon4,hgt4,deltasnow4,hgtres,res1) 

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  res1@tmYRPrecision = 2
  res1@xyLineThicknesses      = (/1,2,1/)

  res1@trYMinF = -1.
  res1@trYMaxF = 10.
  res1@tiYAxisString = ""

  hgtres@trYMinF = 0.
  hgtres@trYMaxF = 2.5
  hgtres@tiYAxisString = "Elevation (km)"

  res1@gsnLeftString       = "(q)"
  res1@gsnCenterString       = "" 
  res1@xyLineColors      = (/"gray","black","gray"/)
  res1@gsnXYFillColors = "gray"
  plot(25)=gsn_csm_xy2(wks,lon1,hgt1,thist1,hgtres,res1) 
  res1@xyLineColors      = (/"pink","red","pink"/)
  res1@gsnXYFillColors = "pink"
  plot25a=gsn_csm_xy2(wks,lon1,hgt1,tfut1,hgtres,res1) 
  overlay(plot(25),plot25a)

  hgtres@trYMinF = 0.3
  hgtres@trYMaxF = 1.6
  hgtres@tiYAxisString = ""

  res1@gsnLeftString       = "(r)" 
  res1@xyLineColors      = (/"gray","black","gray"/)
  res1@gsnXYFillColors = "gray"
  plot(26)=gsn_csm_xy2(wks,lon2,hgt2,thist2,hgtres,res1)
  res1@xyLineColors      = (/"pink","red","pink"/)
  res1@gsnXYFillColors = "pink"
  plot26a=gsn_csm_xy2(wks,lon2,hgt2,tfut2,hgtres,res1) 
  overlay(plot(26),plot26a)
  
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.4

  res1@gsnLeftString       = "(s)"
  res1@xyLineColors      = (/"gray","black","gray"/)
  res1@gsnXYFillColors = "gray"
  plot(27)=gsn_csm_xy2(wks,lon3,hgt3,thist3,hgtres,res1) 
  res1@xyLineColors      = (/"pink","red","pink"/)
  res1@gsnXYFillColors = "pink"
  plot27a=gsn_csm_xy2(wks,lon3,hgt3,tfut3,hgtres,res1) 
  overlay(plot(27),plot27a)
  
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.5
  res1@tiYAxisString = "~F34~0~F21~C"

  res1@gsnLeftString       = "(t)"
  res1@xyLineColors      = (/"gray","black","gray"/)
  res1@gsnXYFillColors = "gray"
  plot(28)=gsn_csm_xy2(wks,lon4,hgt4,thist4,hgtres,res1)
  res1@xyLineColors      = (/"pink","red","pink"/)
  res1@gsnXYFillColors = "pink"
  plot28a=gsn_csm_xy2(wks,lon4,hgt4,tfut4,hgtres,res1) 
  overlay(plot(28),plot28a)

   txres@txFontHeightF = 0.012
   gsn_text_ndc      (wks,"Sierra Nevada",0.25,0.89,txres)
   gsn_text_ndc      (wks,"Cascades",0.415,0.89,txres)
   gsn_text_ndc      (wks,"Wasatch~F18~-~F21~Uinta",0.58,0.89,txres)
   gsn_text_ndc      (wks,"Middle Rockies",0.75,0.89,txres)

   txres@txAngleF = 90

   gsn_text_ndc      (wks,"Hist",0.13,0.81,txres)
   gsn_text_ndc      (wks,"~F33~D~F21~P/P",0.13,0.657,txres)
   gsn_text_ndc      (wks,"~F33~D~F21~R/R",0.13,0.505,txres)
   gsn_text_ndc      (wks,"~F33~D~F21~S/S",0.13,0.355,txres)
   gsn_text_ndc      (wks,"T~B~2m~N~(P)",0.13,0.207,txres)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;



  textres@lgLabelFontHeights = (/0.06,0.06,0.06/) 
  
  plot(1) = simple_legend(wks,plot(1),genres,lineres,textres)
  
  delete(lineres@lgLineColors)
  delete(textres@lgLabels)
  textres@lgLabels=(/"Hist","+2K"/)
  lineres@lgLineColors = (/"black","red"/)
  textres@lgLabelFontHeights = (/0.05,0.05,0.05/) 
  ;genres@XPosPercent = 35.
  genres@YPosPercent = 70.
  
  plot(25) = simple_legend(wks,plot(25),genres,lineres,textres)
  

  resP                   = True
  resP@gsnFrame          = False
  resP@gsnPanelXWhiteSpacePercent = 0
  resP@gsnPanelYWhiteSpacePercent = 5
  resP@gsnPanelScalePlotIndex      = 2

  gsn_panel(wks,plot,(/5,6/),resP)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

end
