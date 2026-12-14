begin

xend1=108
yend1=103

xend2=269
yend2=339

gcm=(/"ACCESS-CM2","CanESM5","CESM2","CNRM-ESM2-1","EC-Earth3","EC-Earth3-Veg","FGOALS-g3","GISS-E2-1-G","MIROC6","MPI-ESM1-2-HR","MPI-ESM1-2-LR","NorESM2-MM","TaiESM1","UKESM1-0-LL"/)


u1a=new((/14,yend1+1,xend1+1/),float)
u2a=new((/14,yend1+1,xend1+1/),float)
v1a=new((/14,yend1+1,xend1+1/),float)
v2a=new((/14,yend1+1,xend1+1/),float)
ivt1a=new((/14,yend1+1,xend1+1/),float)
ivt2a=new((/14,yend1+1,xend1+1/),float)
jet1a=new((/14,yend1+1,xend1+1/),float)
jet2a=new((/14,yend1+1,xend1+1/),float)
z1a=new((/14,yend1+1,xend1+1/),float)
z2a=new((/14,yend1+1,xend1+1/),float)
precip1a=new((/14,yend2+1,xend2+1/),float)
precip2a=new((/14,yend2+1,xend2+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_sierras_rx1day.nc","r")
;zfile=addfile(gcm(m)+"_sierras_rx1day_z500.nc","r")
ivt1a(m,:,:)=infile->ivt_rain(0,:,:)
ivt2a(m,:,:)=infile->ivt_rain(1,:,:)
u1a(m,:,:)=infile->ivtx_rain(0,:,:)
u2a(m,:,:)=infile->ivtx_rain(1,:,:)
v1a(m,:,:)=infile->ivty_rain(0,:,:)
v2a(m,:,:)=infile->ivty_rain(1,:,:)
jet1a(m,:,:)=infile->jet_rain(0,:,:)
jet2a(m,:,:)=infile->jet_rain(1,:,:)
z1a(m,:,:)=infile->z500_rain(0,:,:)/9.8
z2a(m,:,:)=infile->z500_rain(1,:,:)/9.8
;z1a(m,:,:)=zfile->z500_rain(0,:,:)/9.8
;z2a(m,:,:)=zfile->z500_rain(1,:,:)/9.8
precip1a(m,:,:)=infile->precip_rain(0,:,:)
precip2a(m,:,:)=infile->precip_rain(1,:,:)
end do

ivt3a=ivt2a-ivt1a
u3a=u2a-u1a
v3a=v2a-v1a
jet3a=jet2a-jet1a
z3a=z2a-z1a
precip3a=precip2a-precip1a

ivt1=dim_avg_n(ivt1a,0)
ivt2=dim_avg_n(ivt2a,0)
ivt3=dim_avg_n(ivt3a,0)
u1=dim_avg_n(u1a,0)
u2=dim_avg_n(u2a,0)
u3=dim_avg_n(u3a,0)
v1=dim_avg_n(v1a,0)
v2=dim_avg_n(v2a,0)
v3=dim_avg_n(v3a,0)
jet1=dim_avg_n(jet1a,0)
jet2=dim_avg_n(jet2a,0)
jet3=dim_avg_n(jet3a,0)
z1=dim_avg_n(z1a,0)
z2=dim_avg_n(z2a,0)
z3=dim_avg_n(z3a,0)
precip1=dim_avg_n(precip1a,0)
precip2=dim_avg_n(precip2a,0)
precip3=dim_avg_n(precip3a,0)

ivtsig1=new((/2,yend1+1,xend1+1/),float,"No_FillValue")*0.
usig1=new((/2,yend1+1,xend1+1/),float,"No_FillValue")*0.
vsig1=new((/2,yend1+1,xend1+1/),float,"No_FillValue")*0.
jetsig1=new((/2,yend1+1,xend1+1/),float,"No_FillValue")*0.
zsig1=new((/2,yend1+1,xend1+1/),float,"No_FillValue")*0.
precipsig1=new((/2,yend2+1,xend2+1/),float,"No_FillValue")*0.

do m=0,13
ivtsig1(0,:,:)=ivtsig1(0,:,:)+where(ivt3a(m,:,:).gt.0,1.,0.)
usig1(0,:,:)=usig1(0,:,:)+where(u3a(m,:,:).gt.0,1.,0.)
vsig1(0,:,:)=vsig1(0,:,:)+where(v3a(m,:,:).gt.0,1.,0.)
jetsig1(0,:,:)=jetsig1(0,:,:)+where(jet3a(m,:,:).gt.0,1.,0.)
zsig1(0,:,:)=zsig1(0,:,:)+where(z3a(m,:,:).gt.0,1.,0.)
precipsig1(0,:,:)=precipsig1(0,:,:)+where(precip3a(m,:,:).gt.0,1.,0.)

ivtsig1(1,:,:)=ivtsig1(1,:,:)+where(ivt3a(m,:,:).lt.0,1.,0.)
usig1(1,:,:)=usig1(1,:,:)+where(u3a(m,:,:).lt.0,1.,0.)
vsig1(1,:,:)=vsig1(1,:,:)+where(v3a(m,:,:).lt.0,1.,0.)
jetsig1(1,:,:)=jetsig1(1,:,:)+where(jet3a(m,:,:).lt.0,1.,0.)
zsig1(1,:,:)=zsig1(1,:,:)+where(z3a(m,:,:).lt.0,1.,0.)
precipsig1(1,:,:)=precipsig1(1,:,:)+where(precip3a(m,:,:).lt.0,1.,0.)
end do

ivtsig=dim_max_n(ivtsig1,0)/14
usig=dim_max_n(usig1,0)/14
vsig=dim_max_n(vsig1,0)/14
jetsig=dim_max_n(jetsig1,0)/14
zsig=dim_max_n(zsig1,0)/14
precipsig=dim_max_n(precipsig1,0)/14

u3=where(usig.gt.0.75,u3,-9999.)
v3=where(vsig.gt.0.75,v3,-9999.)
u3@_FillValue=-9999.
v3@_FillValue=-9999.

lon1=infile->lon1+360
lat1=infile->lat1


lon2=infile->lon2+360
lat2=infile->lat2

ivt1@coordinates="lat2d lon2d"
ivt1@lat2d=lat1
ivt1@lon2d=lon1

ivt2@coordinates="lat2d lon2d"
ivt2@lat2d=lat1
ivt2@lon2d=lon1

ivt3@coordinates="lat2d lon2d"
ivt3@lat2d=lat1
ivt3@lon2d=lon1

ivtsig@coordinates="lat2d lon2d"
ivtsig@lat2d=lat1
ivtsig@lon2d=lon1

u1@coordinates="lat2d lon2d"
u1@lat2d=lat1
u1@lon2d=lon1

u2@coordinates="lat2d lon2d"
u2@lat2d=lat1
u2@lon2d=lon1

u3@coordinates="lat2d lon2d"
u3@lat2d=lat1
u3@lon2d=lon1


v1@coordinates="lat2d lon2d"
v1@lat2d=lat1
v1@lon2d=lon1

v2@coordinates="lat2d lon2d"
v2@lat2d=lat1
v2@lon2d=lon1

v3@coordinates="lat2d lon2d"
v3@lat2d=lat1
v3@lon2d=lon1

jet1@coordinates="lat2d lon2d"
jet1@lat2d=lat1
jet1@lon2d=lon1

jet2@coordinates="lat2d lon2d"
jet2@lat2d=lat1
jet2@lon2d=lon1

jet3@coordinates="lat2d lon2d"
jet3@lat2d=lat1
jet3@lon2d=lon1

jetsig@coordinates="lat2d lon2d"
jetsig@lat2d=lat1
jetsig@lon2d=lon1

z1@coordinates="lat2d lon2d"
z1@lat2d=lat1
z1@lon2d=lon1

z2@coordinates="lat2d lon2d"
z2@lat2d=lat1
z2@lon2d=lon1

z3@coordinates="lat2d lon2d"
z3@lat2d=lat1
z3@lon2d=lon1

zsig@coordinates="lat2d lon2d"
zsig@lat2d=lat1
zsig@lon2d=lon1

precip1@coordinates="lat2d lon2d"
precip1@lat2d=lat2
precip1@lon2d=lon2

precip2@coordinates="lat2d lon2d"
precip2@lat2d=lat2
precip2@lon2d=lon2

precip3@coordinates="lat2d lon2d"
precip3@lat2d=lat2
precip3@lon2d=lon2

precipsig@coordinates="lat2d lon2d"
precipsig@lat2d=lat2
precipsig@lon2d=lon2

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

wks = gsn_open_wks("pdf","12panel_comps")            
plot = new(15,graphic)

  res1                     = True
  res1@mpProjection        = "LambertConformal"
  res1@gsnMaskLambertConformal = True
  res1@gsnAddCyclic        = False
  res1@mpMinLatF             = 15
  res1@mpMaxLatF             = 60
  res1@mpMinLonF             = 210
  res1@mpMaxLonF             = 270
  res1@mpOutlineBoundarySets     = "GeophysicalAndUSStates"
  res1@gsnDraw             = False         
  res1@gsnFrame            = False        
  res1@cnInfoLabelOn       = False         
  res1@cnFillOn            = True          
  res1@cnLinesOn           = False	 
  res1@cnLineLabelsOn      = False      
  res1@pmLabelBarHeightF        = 0.06
  res1@pmLabelBarOrthogonalPosF = 0.01
  res1@lbTitleFontHeightF       = 0.025
  res1@lbTitlePosition          = "Bottom"     
  res1@lbLabelFontHeightF       = 0.025
  res1@gsnCenterStringFontHeightF = 0.04
  res1@gsnLeftStringFontHeightF = 0.025
  res1@cnLevelSelectionMode = "ExplicitLevels"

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

  vcres                     = True  
  vcres@gsnDraw             = False         
  vcres@gsnFrame            = False

  vcres@vcRefMagnitudeF         = 250. 
  vcres@vcRefLengthF            = 0.02
  ;vcres@vcGlyphStyle            = "CurlyVect"
  vcres@vcRefAnnoFontHeightF = 0.02
  vcres@vcRefAnnoString1 = "250 kg m~S~~F18~-~F21~1~N~s~S~~F18~-~F21~1"
  vcres@vcRefAnnoString2On = False
  vcres@vcMinDistanceF = 0.017
  ;vcres@vcRefAnnoPerimOn = False
  vcres@vcRefAnnoPerimSpaceF = 0.2
  ;vcres@vcRefAnnoArrowMinOffsetF = 0.01

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

res1@lbLabelBarOn        = False
res1@cnLevels    = fspan(1,20,20)*2.5
res1@cnFillPalette       = "MPL_PRGn"  

;res1@gsnCenterString       = "Hist"
res1@gsnLeftString       = "(d)"
plot(0) = gsn_csm_contour_map(wks,jet1,res1)

res1@lbLabelBarOn        = True
res1@pmLabelBarWidthF        = 1.
res1@pmLabelBarParallelPosF = 0.
res1@lbTitleString            = "250-hPa wind speed (m s~S~~F18~-~F21~1~N~)"

;res1@gsnCenterString       = "+2K"
res1@gsnLeftString       = "(e)"
plot(1) = gsn_csm_contour_map(wks,jet2,res1)

delete(res1@cnLevels)
res1@cnLevels    = fspan(-5.,5.,11)
res1@cnFillPalette       = "MPL_PRGn"
res1@pmLabelBarWidthF        = 0.6
res1@pmLabelBarParallelPosF = 0.5

;res1@gsnCenterString       = "+2K ~F18~-~F21~ Hist"
res1@gsnLeftString       = "(f)"
plot(2) = gsn_csm_contour_map(wks,jet3,res1)
plotjetsig = gsn_csm_contour(wks,jetsig,res2)
plotjetsig = gsn_contour_shade(plotjetsig,-9999,0.75,res3)
overlay(plot(2),plotjetsig)  


delete(res1@cnLevels)
res1@cnLevels    = fspan(-6,6,13)*50
res1@cnFillPalette       = "BlWhRe"
res1@lbLabelBarOn        = False


res1@gsnCenterString       = ""
res1@gsnLeftString       = "(g)"
plot(3) = gsn_csm_contour_map(wks,z1,res1)

res1@lbLabelBarOn        = True
res1@pmLabelBarWidthF        = 1.
res1@pmLabelBarParallelPosF = 0.
res1@lbTitleString            = "500-hPa geopotential height anomaly (m)"

res1@gsnLeftString       = "(h)"
plot(4) = gsn_csm_contour_map(wks,z2,res1)

delete(res1@cnLevels)
res1@cnLevels    = fspan(-6,6,13)*10
res1@cnFillPalette       = "BlWhRe"
res1@pmLabelBarWidthF        = 0.6
res1@pmLabelBarParallelPosF = 0.5

res1@gsnLeftString       = "(i)"
plot(5) = gsn_csm_contour_map(wks,z3,res1)
plotzsig = gsn_csm_contour(wks,zsig,res2)
plotzsig = gsn_contour_shade(plotzsig,-9999,0.75,res3)
overlay(plot(5),plotzsig)  



delete(res1@cnLevels)
;res1@cnLevels    = fspan(2,20,10)*40
res1@cnLevels    = fspan(200,700,11)
res1@cnFillPalette       = "precip4_11lev" 
res1@lbLabelBarOn        = False
vcres@vcRefAnnoParallelPosF = 0.995
vcres@vcRefAnnoOrthogonalPosF = -0.24

res1@gsnLeftString       = "(j)"
plot(6) = gsn_csm_contour_map(wks,ivt1,res1)
plotvec1=gsn_csm_vector(wks,u1,v1,vcres)  
overlay(plot(6),plotvec1)



res1@lbLabelBarOn        = True
res1@pmLabelBarWidthF        = 1.
res1@pmLabelBarParallelPosF = 0.
res1@lbTitleString            = "IVT (kg m~S~~F18~-~F21~1~N~s~S~~F18~-~F21~1~N~)"
vcres@vcRefAnnoOrthogonalPosF = -0.47 

res1@gsnLeftString       = "(k)"
plot(7) = gsn_csm_contour_map(wks,ivt2,res1)
plotvec2=gsn_csm_vector(wks,u2,v2,vcres)  
overlay(plot(7),plotvec2)

delete(res1@cnLevels)
res1@cnLevels    = fspan(-6,6,13)*20
res1@cnFillPalette       = "MPL_BrBG"
vcres@vcRefMagnitudeF         = 100.
vcres@vcRefAnnoString1 = "100 kg m~S~~F18~-~F21~1~N~s~S~~F18~-~F21~1"
res1@pmLabelBarWidthF        = 0.6
res1@pmLabelBarParallelPosF = 0.5

res1@gsnLeftString       = "(l)"
plot(8) = gsn_csm_contour_map(wks,ivt3,res1)
;plotvec3=gsn_csm_vector(wks,u3,v3,vcres)  
;overlay(plot(8),plotvec3)
plotivtsig = gsn_csm_contour(wks,ivtsig,res2)
plotivtsig = gsn_contour_shade(plotivtsig,-9999,0.75,res3)
overlay(plot(8),plotivtsig)  


;************************************************

  
  resp                   = True
  resp@gsnFrame          = False
  resp@gsnPanelXWhiteSpacePercent = 0
  resp@gsnPanelYWhiteSpacePercent = 12
  resp@gsnPanelLabelBar = False
  
 
  ;resm@lbTitleString            = "500-hPa geopotential height anomaly (m)"
  ;resl@lbTitleString            = "IVT (kg m~S~~F18~-~F21~1~N~s~S~~F18~-~F21~1~N~)"
  ;resll@lbTitleString            = "Precipitation (mm/day)"

  gsn_panel(wks,plot,(/5,3/),resp)

end
