begin

xend=269
yend=339

minlat=32
maxlat=49
maxlon=255

gcm=(/"ACCESS-CM2","CanESM5","CESM2","CNRM-ESM2-1","EC-Earth3","EC-Earth3-Veg","FGOALS-g3","GISS-E2-1-G","MIROC6","MPI-ESM1-2-HR","MPI-ESM1-2-LR","NorESM2-MM","TaiESM1","UKESM1-0-LL"/)

precip1a=new((/14,5,yend+1,xend+1/),float)
rain1a=new((/14,5,yend+1,xend+1/),float)
snow1a=new((/14,5,yend+1,xend+1/),float)

precip2a=new((/14,5,yend+1,xend+1/),float)
rain2a=new((/14,5,yend+1,xend+1/),float)
snow2a=new((/14,5,yend+1,xend+1/),float)

do m=0,13
infile1=addfile(gcm(m)+"_d02_halflevels_rx1day.nc","r")
infile2=addfile(gcm(m)+"_rx1hour_halflevels.nc","r")

precip1a(m,:,:,:)=infile1->precip
rain1a(m,:,:,:)=infile1->rain
snow1a(m,:,:,:)=infile1->snow

precip2a(m,:,:,:)=infile2->precip
rain2a(m,:,:,:)=infile2->rain
snow2a(m,:,:,:)=infile2->snow
end do

deltaprecip1a=new((/14,5,yend+1,xend+1/),float)
deltarain1a=new((/14,5,yend+1,xend+1/),float)
deltasnow1a=new((/14,5,yend+1,xend+1/),float)

deltaprecip2a=new((/14,5,yend+1,xend+1/),float)
deltarain2a=new((/14,5,yend+1,xend+1/),float)
deltasnow2a=new((/14,5,yend+1,xend+1/),float)

precip1a=where(precip1a.gt.0,precip1a,-9999.)
rain1a=where(rain1a.gt.0,rain1a,-9999.)
snow1a=where(snow1a.gt.0,snow1a,-9999.)

precip2a=where(precip2a.gt.0,precip2a,-9999.)
rain2a=where(rain2a.gt.0,rain2a,-9999.)
snow2a=where(snow2a.gt.0,snow2a,-9999.)

precip1a@_FillValue=-9999.
rain1a@_FillValue=-9999.
snow1a@_FillValue=-9999.

precip2a@_FillValue=-9999.
rain2a@_FillValue=-9999.
snow2a@_FillValue=-9999.

deltaprecip1a(:,0,:,:)=0.
deltarain1a(:,0,:,:)=0.
deltasnow1a(:,0,:,:)=0.

deltaprecip2a(:,0,:,:)=0.
deltarain2a(:,0,:,:)=0.
deltasnow2a(:,0,:,:)=0.

do p=1,4
deltaprecip1a(:,p,:,:)=(precip1a(:,p,:,:)-precip1a(:,0,:,:))/precip1a(:,0,:,:)*100
deltarain1a(:,p,:,:)=(rain1a(:,p,:,:)-rain1a(:,0,:,:))/rain1a(:,0,:,:)*100
deltasnow1a(:,p,:,:)=(snow1a(:,p,:,:)-snow1a(:,0,:,:))/snow1a(:,0,:,:)*100

deltaprecip2a(:,p,:,:)=(precip2a(:,p,:,:)-precip2a(:,0,:,:))/precip2a(:,0,:,:)*100
deltarain2a(:,p,:,:)=(rain2a(:,p,:,:)-rain2a(:,0,:,:))/rain2a(:,0,:,:)*100
deltasnow2a(:,p,:,:)=(snow2a(:,p,:,:)-snow2a(:,0,:,:))/snow2a(:,0,:,:)*100
end do

staticfile=addfile("static_d02.nc","r")
xland=staticfile->xland
hgt=staticfile->hgt
lon=staticfile->lon+360
lat=staticfile->lat

do m=0,13 do p=0,4
deltaprecip1a(m,p,:,:)=where(xland.eq.1,deltaprecip1a(m,p,:,:),-9999.)
deltarain1a(m,p,:,:)=where(xland.eq.1,deltarain1a(m,p,:,:),-9999.)
deltasnow1a(m,p,:,:)=where(xland.eq.1,deltasnow1a(m,p,:,:),-9999.)

deltaprecip2a(m,p,:,:)=where(xland.eq.1,deltaprecip2a(m,p,:,:),-9999.)
deltarain2a(m,p,:,:)=where(xland.eq.1,deltarain2a(m,p,:,:),-9999.)
deltasnow2a(m,p,:,:)=where(xland.eq.1,deltasnow2a(m,p,:,:),-9999.)

deltaprecip1a(m,p,:,:)=where(rain1a(m,0,:,:)/precip1a(m,0,:,:).gt.0.1,deltaprecip1a(m,p,:,:),-9999.)
deltarain1a(m,p,:,:)=where(rain1a(m,0,:,:)/precip1a(m,0,:,:).gt.0.1,deltarain1a(m,p,:,:),-9999.)
deltasnow1a(m,p,:,:)=where(rain1a(m,0,:,:)/precip1a(m,0,:,:).gt.0.1,deltasnow1a(m,p,:,:),-9999.)

deltaprecip2a(m,p,:,:)=where(rain2a(m,0,:,:)/precip2a(m,0,:,:).gt.0.1,deltaprecip2a(m,p,:,:),-9999.)
deltarain2a(m,p,:,:)=where(rain2a(m,0,:,:)/precip2a(m,0,:,:).gt.0.1,deltarain2a(m,p,:,:),-9999.)
deltasnow2a(m,p,:,:)=where(rain2a(m,0,:,:)/precip2a(m,0,:,:).gt.0.1,deltasnow2a(m,p,:,:),-9999.)

deltaprecip1a(m,p,:,:)=where(snow1a(m,0,:,:)/precip1a(m,0,:,:).gt.0.1,deltaprecip1a(m,p,:,:),-9999.)
deltarain1a(m,p,:,:)=where(snow1a(m,0,:,:)/precip1a(m,0,:,:).gt.0.1,deltarain1a(m,p,:,:),-9999.)
deltasnow1a(m,p,:,:)=where(snow1a(m,0,:,:)/precip1a(m,0,:,:).gt.0.1,deltasnow1a(m,p,:,:),-9999.)

deltaprecip2a(m,p,:,:)=where(snow2a(m,0,:,:)/precip2a(m,0,:,:).gt.0.1,deltaprecip2a(m,p,:,:),-9999.)
deltarain2a(m,p,:,:)=where(snow2a(m,0,:,:)/precip2a(m,0,:,:).gt.0.1,deltarain2a(m,p,:,:),-9999.)
deltasnow2a(m,p,:,:)=where(snow2a(m,0,:,:)/precip2a(m,0,:,:).gt.0.1,deltasnow2a(m,p,:,:),-9999.)

deltaprecip1a(m,p,:,:)=where(lat.gt.minlat,deltaprecip1a(m,p,:,:),-9999.)
deltarain1a(m,p,:,:)=where(lat.gt.minlat,deltarain1a(m,p,:,:),-9999.)
deltasnow1a(m,p,:,:)=where(lat.gt.minlat,deltasnow1a(m,p,:,:),-9999.)

deltaprecip2a(m,p,:,:)=where(lat.gt.minlat,deltaprecip2a(m,p,:,:),-9999.)
deltarain2a(m,p,:,:)=where(lat.gt.minlat,deltarain2a(m,p,:,:),-9999.)
deltasnow2a(m,p,:,:)=where(lat.gt.minlat,deltasnow2a(m,p,:,:),-9999.)

deltaprecip1a(m,p,:,:)=where(lat.lt.maxlat,deltaprecip1a(m,p,:,:),-9999.)
deltarain1a(m,p,:,:)=where(lat.lt.maxlat,deltarain1a(m,p,:,:),-9999.)
deltasnow1a(m,p,:,:)=where(lat.lt.maxlat,deltasnow1a(m,p,:,:),-9999.)

deltaprecip2a(m,p,:,:)=where(lat.lt.maxlat,deltaprecip2a(m,p,:,:),-9999.)
deltarain2a(m,p,:,:)=where(lat.lt.maxlat,deltarain2a(m,p,:,:),-9999.)
deltasnow2a(m,p,:,:)=where(lat.lt.maxlat,deltasnow2a(m,p,:,:),-9999.)

deltaprecip1a(m,p,:,:)=where(lon.lt.maxlon,deltaprecip1a(m,p,:,:),-9999.)
deltarain1a(m,p,:,:)=where(lon.lt.maxlon,deltarain1a(m,p,:,:),-9999.)
deltasnow1a(m,p,:,:)=where(lon.lt.maxlon,deltasnow1a(m,p,:,:),-9999.)

deltaprecip2a(m,p,:,:)=where(lon.lt.maxlon,deltaprecip2a(m,p,:,:),-9999.)
deltarain2a(m,p,:,:)=where(lon.lt.maxlon,deltarain2a(m,p,:,:),-9999.)
deltasnow2a(m,p,:,:)=where(lon.lt.maxlon,deltasnow2a(m,p,:,:),-9999.)

deltaprecip1a(m,p,:,:)=where(deltaprecip1a(m,p,:,:).lt.10000,deltaprecip1a(m,p,:,:),-9999.)
deltarain1a(m,p,:,:)=where(deltarain1a(m,p,:,:).lt.10000,deltarain1a(m,p,:,:),-9999.)
deltasnow1a(m,p,:,:)=where(deltasnow1a(m,p,:,:).lt.10000,deltasnow1a(m,p,:,:),-9999.)

deltaprecip2a(m,p,:,:)=where(deltaprecip2a(m,p,:,:).lt.10000,deltaprecip2a(m,p,:,:),-9999.)
deltarain2a(m,p,:,:)=where(deltarain2a(m,p,:,:).lt.10000,deltarain2a(m,p,:,:),-9999.)
deltasnow2a(m,p,:,:)=where(deltasnow2a(m,p,:,:).lt.10000,deltasnow2a(m,p,:,:),-9999.)
end do end do

deltaprecip1a@_FillValue=-9999.
deltarain1a@_FillValue=-9999.
deltasnow1a@_FillValue=-9999.

deltaprecip2a@_FillValue=-9999.
deltarain2a@_FillValue=-9999.
deltasnow2a@_FillValue=-9999.

deltaprecip1=dim_avg_n(deltaprecip1a,(/2,3/))
deltarain1=dim_avg_n(deltarain1a,(/2,3/))
deltasnow1=dim_avg_n(deltasnow1a,(/2,3/))

deltaprecip2=dim_avg_n(deltaprecip2a,(/2,3/))
deltarain2=dim_avg_n(deltarain2a,(/2,3/))
deltasnow2=dim_avg_n(deltasnow2a,(/2,3/))

deltarain_warming1=deltarain1-deltaprecip1
deltasnow_warming1=deltasnow1-deltaprecip1

deltarain_warming2=deltarain2-deltaprecip2
deltasnow_warming2=deltasnow2-deltaprecip2


preciplines1=new((/3,5/),float)
rainlines1=new((/3,5/),float)
snowlines1=new((/3,5/),float)
rain_warminglines1=new((/3,5/),float)
snow_warminglines1=new((/3,5/),float)

preciplines2=new((/3,5/),float)
rainlines2=new((/3,5/),float)
snowlines2=new((/3,5/),float)
rain_warminglines2=new((/3,5/),float)
snow_warminglines2=new((/3,5/),float)

preciplines1(0,:)=dim_avg_n(deltaprecip1,0)-dim_stddev_n(deltaprecip1,0)
preciplines1(1,:)=dim_avg_n(deltaprecip1,0)
preciplines1(2,:)=dim_avg_n(deltaprecip1,0)+dim_stddev_n(deltaprecip1,0)

rainlines1(0,:)=dim_avg_n(deltarain1,0)-dim_stddev_n(deltarain1,0)
rainlines1(1,:)=dim_avg_n(deltarain1,0)
rainlines1(2,:)=dim_avg_n(deltarain1,0)+dim_stddev_n(deltarain1,0)

snowlines1(0,:)=dim_avg_n(deltasnow1,0)-dim_stddev_n(deltasnow1,0)
snowlines1(1,:)=dim_avg_n(deltasnow1,0)
snowlines1(2,:)=dim_avg_n(deltasnow1,0)+dim_stddev_n(deltasnow1,0)

rain_warminglines1(0,:)=dim_avg_n(deltarain_warming1,0)-dim_stddev_n(deltarain_warming1,0)
rain_warminglines1(1,:)=dim_avg_n(deltarain_warming1,0)
rain_warminglines1(2,:)=dim_avg_n(deltarain_warming1,0)+dim_stddev_n(deltarain_warming1,0)

snow_warminglines1(0,:)=dim_avg_n(deltasnow_warming1,0)-dim_stddev_n(deltasnow_warming1,0)
snow_warminglines1(1,:)=dim_avg_n(deltasnow_warming1,0)
snow_warminglines1(2,:)=dim_avg_n(deltasnow_warming1,0)+dim_stddev_n(deltasnow_warming1,0)

preciplines2(0,:)=dim_avg_n(deltaprecip2,0)-dim_stddev_n(deltaprecip2,0)
preciplines2(1,:)=dim_avg_n(deltaprecip2,0)
preciplines2(2,:)=dim_avg_n(deltaprecip2,0)+dim_stddev_n(deltaprecip2,0)

rainlines2(0,:)=dim_avg_n(deltarain2,0)-dim_stddev_n(deltarain2,0)
rainlines2(1,:)=dim_avg_n(deltarain2,0)
rainlines2(2,:)=dim_avg_n(deltarain2,0)+dim_stddev_n(deltarain2,0)

snowlines2(0,:)=dim_avg_n(deltasnow2,0)-dim_stddev_n(deltasnow2,0)
snowlines2(1,:)=dim_avg_n(deltasnow2,0)
snowlines2(2,:)=dim_avg_n(deltasnow2,0)+dim_stddev_n(deltasnow2,0)

rain_warminglines2(0,:)=dim_avg_n(deltarain_warming2,0)-dim_stddev_n(deltarain_warming2,0)
rain_warminglines2(1,:)=dim_avg_n(deltarain_warming2,0)
rain_warminglines2(2,:)=dim_avg_n(deltarain_warming2,0)+dim_stddev_n(deltarain_warming2,0)

snow_warminglines2(0,:)=dim_avg_n(deltasnow_warming2,0)-dim_stddev_n(deltasnow_warming2,0)
snow_warminglines2(1,:)=dim_avg_n(deltasnow_warming2,0)
snow_warminglines2(2,:)=dim_avg_n(deltasnow_warming2,0)+dim_stddev_n(deltasnow_warming2,0)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

degrees=fspan(0,2,5)

print(avg(deltaprecip2(:,4))+" "+stddev(deltaprecip2(:,4)))
print(avg(deltarain2(:,4))+" "+stddev(deltarain2(:,4)))
print(avg(deltasnow2(:,4))+" "+stddev(deltasnow2(:,4)))
print(avg(deltarain_warming2(:,4))+" "+stddev(deltarain_warming2(:,4)))
print(avg(deltasnow_warming2(:,4))+" "+stddev(deltasnow_warming2(:,4)))

print(avg(deltaprecip1(:,2))+" "+stddev(deltaprecip1(:,2)))
print(avg(deltaprecip2(:,4)-deltaprecip1(:,2))+" "+stddev(deltaprecip2(:,4)-deltaprecip1(:,2)))



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

wks = gsn_open_wks("pdf","10panel_timeseries_halflevels")            
 plot = new(14,graphic)

  res1                     = True
  res1@gsnDraw             = False           
  res1@gsnFrame            = False
  res1@gsnLeftStringFontHeightF = 0.04
  res1@gsnCenterStringFontHeightF = 0.06
  res1@gsnLeftStringParallelPosF = 0.03
  res1@gsnLeftStringOrthogonalPosF = -0.3
  res1@tiXAxisString = "Degrees warming"
  res1@tiXAxisFontHeightF = 0.045
  res1@tiYAxisFontHeightF = 0.045
  res1@tmYLLabelFontHeightF = 0.045
  res1@tmYRLabelFontHeightF = 0.045
  res1@tmXBLabelFontHeightF = 0.045
  ;res1@xyDashPattern  = 0     
  ;res1@trXMinF = -120.3346
  ;res1@trXMaxF = -117.7679
  res1@trXMinF = 0.
  res1@trXMaxF = 2.
  res1@tmXBMode = "Explicit" 
  res1@tmXBValues      = degrees
  res1@tmXBLabels      = degrees
  ;res1@tmXBMinorOn = True 
  res1@xyLineColors      = (/"gray","black","gray"/)    
  res1@gsnXYFillColors = "gray"
  res1@xyLineThicknesses      = (/1,3,1/)
  res1@xyDashPatterns      = (/0,0,0/)
  ;res1@vpXF            = 0.         
  ;res1@vpWidthF        = 2.5	
  
  txres               = True
  txres@xyMonoMarkerColor  = False
  txres@txFontHeightF = 0.013
  ;txres@txJust        = "Left"
   txres@txAngleF = 90

  pmres = True
  pmres@gsMarkerColor = "Black"
  pmres@gsMarkerIndex = 1
  pmres@gsMarkerSizeF = 0.015
  
  dashres = True
  dashres@gsLineColor = "black"
  dashres@gsLineDashPattern = 1

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  res1@trYMinF = 0.
  res1@trYMaxF = 23.
 
  res1@tiYAxisString = "% increase"


  res1@gsnLeftString       = "(a)" 
  res1@gsnCenterString       = "~F33~D~F21~P/P"
  plot(1)=gsn_csm_xy(wks,degrees,preciplines1,res1)

  res1@tiYAxisString = ""

  res1@gsnLeftString       = "(b)" 
  res1@gsnCenterString       = "~F33~D~F21~R/R"
  plot(2)=gsn_csm_xy(wks,degrees,rainlines1,res1)
  
  res1@gsnLeftString       = "(c)" 
  res1@gsnCenterString       = "~F33~D~F21~R/R ~F18~- ~F33~D~F21~P/P"
  plot(3)=gsn_csm_xy(wks,degrees,rain_warminglines1,res1)
  
  res1@trYMinF = -36.
  res1@trYMaxF = 0.
  
  res1@gsnLeftString       = "(d)" 
  res1@gsnCenterString       = "~F33~D~F21~S/S"
  plot(4)=gsn_csm_xy(wks,degrees,snowlines1,res1)
  
  res1@gsnLeftString       = "(e)" 
  res1@gsnCenterString       = "~F33~D~F21~S/S ~F18~- ~F33~D~F21~P/P"
  plot(5)=gsn_csm_xy(wks,degrees,snow_warminglines1,res1)
  
  
  res1@tiYAxisString = "% increase"
  res1@trYMinF = 0.
  res1@trYMaxF = 23.
  
  res1@gsnLeftString       = "(f)" 
  res1@gsnCenterString       = ""
  plot(8)=gsn_csm_xy(wks,degrees,preciplines2,res1)

  res1@tiYAxisString = ""

  res1@gsnLeftString       = "(g)" 
  plot(9)=gsn_csm_xy(wks,degrees,rainlines2,res1)
  
  res1@gsnLeftString       = "(h)" 
  plot(10)=gsn_csm_xy(wks,degrees,rain_warminglines2,res1)

  res1@trYMinF = -36.
  res1@trYMaxF = 0.

  res1@gsnLeftString       = "(i)" 
  plot(11)=gsn_csm_xy(wks,degrees,snowlines2,res1)
  
  res1@gsnLeftString       = "(j)" 
  plot(12)=gsn_csm_xy(wks,degrees,snow_warminglines2,res1)

   gsn_text_ndc      (wks,"Daily",0.88,0.6,txres)
   gsn_text_ndc      (wks,"Hourly",0.88,0.42,txres)
 
 

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  resP                   = True
  resP@gsnFrame          = False
  resP@gsnPanelXWhiteSpacePercent = 0
  resP@gsnPanelYWhiteSpacePercent = 5
  resP@gsnPanelScalePlotIndex      = 2

  gsn_panel(wks,plot,(/2,7/),resP)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;



end
