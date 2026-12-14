begin

xend=269
yend=339

gcm=(/"ACCESS-CM2","CanESM5","CESM2","CNRM-ESM2-1","EC-Earth3","EC-Earth3-Veg","FGOALS-g3","GISS-E2-1-G","MIROC6","MPI-ESM1-2-HR","MPI-ESM1-2-LR","NorESM2-MM","TaiESM1","UKESM1-0-LL"/)

rainswe1a=new((/14,yend+1,xend+1/),float)
rainswe2a=new((/14,yend+1,xend+1/),float)
rainswe10atemp=new((/14,yend+1,xend+1/),float)
rainswe10btemp=new((/14,yend+1,xend+1/),float)
rainswe100atemp=new((/14,yend+1,xend+1/),float)
rainswe100btemp=new((/14,yend+1,xend+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_rainswe_rx1day.nc","r")
rainswe1a(m,:,:)=infile->rainswe(0,:,:)
rainswe2a(m,:,:)=infile->rainswe(1,:,:)
rainswe10atemp(m,:,:)=infile->rainswe10(0,:,:)
rainswe10btemp(m,:,:)=infile->rainswe10(1,:,:)
rainswe100atemp(m,:,:)=infile->rainswe100(0,:,:)
rainswe100btemp(m,:,:)=infile->rainswe100(1,:,:)
end do

rainswe1=dim_avg_n(rainswe1a,0)
rainswe2=dim_avg_n(rainswe2a,0)

rainswe10a=dim_avg_n(rainswe10atemp,0)*10
rainswe10b=dim_avg_n(rainswe10btemp,0)*10

rainswe100a=dim_avg_n(rainswe100atemp,0)*10
rainswe100b=dim_avg_n(rainswe100btemp,0)*10

lon2d=infile->lon
lat2d=infile->lat

rainswe1@coordinates="lat2d lon2d"
rainswe1@lat2d=lat2d
rainswe1@lon2d=lon2d		

rainswe2@coordinates="lat2d lon2d"
rainswe2@lat2d=lat2d
rainswe2@lon2d=lon2d

rainswe10a@coordinates="lat2d lon2d"
rainswe10a@lat2d=lat2d
rainswe10a@lon2d=lon2d

rainswe10b@coordinates="lat2d lon2d"
rainswe10b@lat2d=lat2d
rainswe10b@lon2d=lon2d

rainswe100a@coordinates="lat2d lon2d"
rainswe100a@lat2d=lat2d
rainswe100a@lon2d=lon2d

rainswe100b@coordinates="lat2d lon2d"
rainswe100b@lat2d=lat2d
rainswe100b@lon2d=lon2d

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

wks = gsn_open_wks("pdf","6panel_rainswe_rx1day")            
plot = new(8,graphic)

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
res1@pmLabelBarHeightF        = 0.065
res1@pmLabelBarWidthF        = 0.57
  ;res1@pmLabelBarParallelPosF = 0.25
res1@pmLabelBarOrthogonalPosF = 0.01
res1@lbTitleFontHeightF       = 0.026
res1@lbTitlePosition          = "Bottom"     
res1@lbLabelFontHeightF       = 0.026
res1@gsnLeftStringFontHeightF = 0.03
res1@gsnCenterStringFontHeightF = 0.035
res1@cnLevelSelectionMode = "ExplicitLevels"  

  

  
  txres               = True
  txres@xyMonoMarkerColor  = False
  txres@txFontHeightF = 0.019
  ;txres@txJust        = "Left"

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

res1@cnFillPalette       = "MPL_YlGnBu"   
res1@cnLevels    = fspan(1,20,20)*10
res1@lbLabelBarOn        = False

res1@gsnCenterString       = "Average SWE"
res1@gsnLeftString       = "(a)"
plot(1) = gsn_csm_contour_map(wks,rainswe1,res1)

res1@lbLabelBarOn        = True
res1@lbTitleString       = "mm"

res1@gsnCenterString       = ""
res1@gsnLeftString       = "(d)"
;res1@gsnCenterString       = "+4K"
plot(5) = gsn_csm_contour_map(wks,rainswe2,res1)

;res1@cnFillPalette       = "WhViBlGrYeOrRe"
delete(res1@cnLevels)
res1@cnLevels    = fspan(1,12,12)
res1@lbLabelBarOn        = False

res1@gsnCenterString       = "Frequency >10 mm"
res1@gsnLeftString       = "(b)"
plot(2) = gsn_csm_contour_map(wks,rainswe10a,res1)

res1@lbTitleString       = "events/decade"

res1@gsnCenterString       = ""
res1@gsnLeftString       = "(e)"
plot(6) = gsn_csm_contour_map(wks,rainswe10b,res1)


res1@lbLabelBarOn        = False

res1@gsnCenterString       = "Frequency >100 mm"
res1@gsnLeftString       = "(c)"
plot(3) = gsn_csm_contour_map(wks,rainswe100a,res1)

res1@lbLabelBarOn        = True
res1@pmLabelBarWidthF        = 1.1
res1@pmLabelBarParallelPosF = 0.

res1@gsnCenterString       = ""
res1@gsnLeftString       = "(f)"
plot(7) = gsn_csm_contour_map(wks,rainswe100b,res1)



txres@txAngleF = 90
txres@txFontHeightF = 0.017
gsn_text_ndc      (wks,"Hist",0.23,0.65,txres)
gsn_text_ndc      (wks,"+2K",0.23,0.33,txres)



;************************************************

  
resp                   = True
resp@gsnFrame          = False
resp@gsnPanelXWhiteSpacePercent = 0
resp@gsnPanelYWhiteSpacePercent = 4
resp@gsnPanelLabelBar = False


  gsn_panel(wks,plot,(/2,4/),resp)


hgtfile=addfile("static_d02.nc","r")
hgt=hgtfile->hgt
rainswe1=where(hgt.gt.1000,rainswe1,-9999)
rainswe2=where(hgt.gt.1000,rainswe2,-9999)
rainswe1@_FillValue=-9999.
rainswe2@_FillValue=-9999.
print(avg(rainswe1)+" "+avg(rainswe2))

end
