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
;ivals4=ispan(300,350,1)
;jvals4=ispan(140,190,1)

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

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainswe1=new((/30,xend1+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_rainswe_rx1day.nc","r")
rainswe1(m,:)=dim_avg_n(infile->rainswe100(0,jvals1,ivals1),0)
rainswe1(m+14,:)=dim_avg_n(infile->rainswe100(1,jvals1,ivals1),0)
end do

rainswe1(28,:)=dim_avg_n(rainswe1(0:13,:),0)
rainswe1(29,:)=dim_avg_n(rainswe1(14:27,:),0)

hgt1=dim_avg_n(staticfile1->hgt(jvals1,ivals1),0)/1000

lon1=staticfile1->lon(jvals1(0),ivals1)
lon1@units="degrees_east"
delete(lon1@units)
delete(lon1@description)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainswe2=new((/30,xend2+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_rainswe_rx1day_interp.nc","r")
rainswe2(m,:)=dim_avg_n(infile->rainswe100(0,jvals2,ivals2),0)
rainswe2(m+14,:)=dim_avg_n(infile->rainswe100(1,jvals2,ivals2),0)
end do

rainswe2(28,:)=dim_avg_n(rainswe2(0:13,:),0)
rainswe2(29,:)=dim_avg_n(rainswe2(14:27,:),0)


hgt2=dim_avg_n(staticfile2->hgt(jvals2,ivals2),0)/1000

lon2=staticfile2->lon(ivals2)-360

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainswe3=new((/30,xend3+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_rainswe_rx1day_interp.nc","r")
rainswe3(m,:)=dim_avg_n(infile->rainswe100(0,jvals3,ivals3),0)
rainswe3(m+14,:)=dim_avg_n(infile->rainswe100(1,jvals3,ivals3),0)
end do

rainswe3(28,:)=dim_avg_n(rainswe3(0:13,:),0)
rainswe3(29,:)=dim_avg_n(rainswe3(14:27,:),0)

hgt3=dim_avg_n(staticfile2->hgt(jvals3,ivals3),0)/1000

lon3=staticfile2->lon(ivals3)-360

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainswe4=new((/30,xend4+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_rainswe_rx1day_interp.nc","r")
rainswe4(m,:)=dim_avg_n(infile->rainswe100(0,jvals4,ivals4),0)
rainswe4(m+14,:)=dim_avg_n(infile->rainswe100(1,jvals4,ivals4),0)
end do

rainswe4(28,:)=dim_avg_n(rainswe4(0:13,:),0)
rainswe4(29,:)=dim_avg_n(rainswe4(14:27,:),0)

hgt4=dim_avg_n(staticfile2->hgt(jvals4,ivals4),0)/1000

lon4=staticfile2->lon(ivals4)-360

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainswe1=rainswe1*10
rainswe2=rainswe2*10
rainswe3=rainswe3*10
rainswe4=rainswe4*10

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

wks = gsn_open_wks("pdf","rainswe_cs")            
 plot = new(6,graphic)

  res1                     = True
  res1@gsnDraw             = False           
  res1@gsnFrame            = False
  res1@gsnLeftStringFontHeightF = 0.045
  res1@gsnCenterStringFontHeightF = 0.05
  ;res1@tiXAxisString = ""
  res1@tiXAxisFontHeightF = 0.045
  res1@tiYAxisFontHeightF = 0.045
  res1@tmYLLabelFontHeightF = 0.045
  res1@tmYRLabelFontHeightF = 0.045
  res1@tmXBLabelFontHeightF = 0.045
  ;res1@xyDashPattern  = 0     
  ;res1@trXMinF = -120.3346
  ;res1@trXMaxF = -117.7679
  res1@tmXBMode = "Manual" 
  ;res1@tmXBValues      = fspan(-116,-113,4)
  res1@tmXBValues      = fspan(-125,-110,16)
  res1@tmXBLabels      = (/"125W","124W","123W","122W","121W","120W","119W","118W","117W","116W","115W","114W","113W","112W","111W","110W"/)
  ;res1@tmXBMinorOn = True  
  res1@tmYRPrecision = 2

  ;res1@vpXF            = 0.         
  res1@vpWidthF        = 5.	


  hgtres                     = True
  hgtres@gsnDraw             = False           
  hgtres@gsnFrame            = False
  hgtres@gsnLeftStringFontHeightF = 0.065
  hgtres@gsnRightStringFontHeightF = 0.065
  ;hgtres@tiXAxisString = ""
  hgtres@tiXAxisFontHeightF = 0.04
  hgtres@tiYAxisFontHeightF = 0.045
  hgtres@tmYLLabelFontHeightF = 0.045
  hgtres@tmXBLabelFontHeightF = 0.035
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
  genres@ItemSpacePercent=15.
  genres@YPosPercent = 90.
  genres@XPosPercent = 5.
  genres@LineLabelWhiteSpacePercent = 3.

  lineres = True
  lineres@lgLineColors = (/"black","red"/)
  lineres@LineLengthPercent = 8 
  lineres@lgLineThicknesses = (/2,2/)
 
  textres = True
  textres@lgLabelFontHeights = (/0.05,0.05/) 
  textres@lgLabels=(/"Hist","+2K"/)
  textres@lgDashPatterns     = (/0,0/) 

  dashres = True
  dashres@gsLineColor = "red"
  dashres@gsLineDashPattern = 0
  
  txres               = True
  txres@xyMonoMarkerColor  = False
  txres@txFontHeightF = 0.019

  genres@YPosPercent = 90.
  genres@XPosPercent = 5.
  
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
  
 


  hgtres@tiYAxisString = "Elevation (km)"

  res1@xyLineThicknesses      = (/1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3,3/)
  res1@xyDashPatterns  = (/0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0/)  
  res1@xyLineColors      = (/"grey30","grey30","grey30","grey30","grey30","grey30","grey30","grey30","grey30","grey30","grey30","grey30","grey30","grey30","pink","pink","pink","pink","pink","pink","pink","pink","pink","pink","pink","pink","pink","pink","black","red"/)
  
  hgtres@trYMinF = 0.
  hgtres@trYMaxF = 2.5
  res1@trYMinF = 0.
  res1@trYMaxF = 10.
  
  res1@gsnLeftString       = "(g)" 
  res1@gsnCenterString       = "Sierra Nevada" 
  plot(1)=gsn_csm_xy2(wks,lon1,hgt1,rainswe1,hgtres,res1)
  
  hgtres@tiYAxisString = ""
  hgtres@trYMinF = 0.3
  hgtres@trYMaxF = 1.6
  res1@trYMinF = 0.
  res1@trYMaxF = 3.1
  
  res1@gsnLeftString       = "(h)" 
  res1@gsnCenterString       = "Cascades" 
  plot(2)=gsn_csm_xy2(wks,lon2,hgt2,rainswe2,hgtres,res1)
  
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.4
  res1@trYMinF = 0.
  res1@trYMaxF = 5.
  res1@tmYRPrecision = 1
  
  res1@gsnLeftString       = "(i)" 
  res1@gsnCenterString       = "Wasatch~F18~-~F21~Uinta" 
  plot(3)=gsn_csm_xy2(wks,lon3,hgt3,rainswe3,hgtres,res1)
  
  res1@tiYAxisString = "events/decade"
  hgtres@trYMinF = 1.4
  hgtres@trYMaxF = 2.5
  res1@trYMinF = 0.
  res1@trYMaxF = 5.
  
  res1@gsnLeftString       = "(j)" 
  res1@gsnCenterString       = "Middle Rockies" 
  plot(4)=gsn_csm_xy2(wks,lon4,hgt4,rainswe4,hgtres,res1)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


  plot(1) = simple_legend(wks,plot(1),genres,lineres,textres)
  

  resP                   = True
  resP@gsnFrame          = False
  resP@gsnPanelXWhiteSpacePercent = 0
  resP@gsnPanelYWhiteSpacePercent = 5
  resP@gsnPanelScalePlotIndex      = 2

  gsn_panel(wks,plot,(/1,6/),resP)


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

end
