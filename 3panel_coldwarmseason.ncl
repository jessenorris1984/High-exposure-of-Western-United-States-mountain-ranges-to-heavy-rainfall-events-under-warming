begin

xend=269
yend=339

gcm=(/"ACCESS-CM2","CanESM5","CESM2","CNRM-ESM2-1","EC-Earth3","EC-Earth3-Veg","FGOALS-g3","GISS-E2-1-G","MIROC6","MPI-ESM1-2-HR","MPI-ESM1-2-LR","NorESM2-MM","TaiESM1","UKESM1-0-LL"/)

pdf1a=new((/14,2,yend+1,xend+1/),float)
pdf2a=new((/14,2,yend+1,xend+1/),float)

do m=0,13

infile=addfile(gcm(m)+"_pdf_rx1day.nc","r")
calmon1=infile->calmon_precip(0,:,:,:)
calmon2=infile->calmon_precip(1,:,:,:)

do i=0,xend do j=0,yend
pdf1a(m,0,j,i)=num(calmon1(:,j,i).eq.2)+num(calmon1(:,j,i).eq.3)+num(calmon1(:,j,i).eq.4)+num(calmon1(:,j,i).eq.5)+num(calmon1(:,j,i).eq.6)+num(calmon1(:,j,i).eq.7)
pdf2a(m,0,j,i)=num(calmon2(:,j,i).eq.2)+num(calmon2(:,j,i).eq.3)+num(calmon2(:,j,i).eq.4)+num(calmon2(:,j,i).eq.5)+num(calmon2(:,j,i).eq.6)+num(calmon2(:,j,i).eq.7)

pdf1a(m,1,j,i)=num(calmon1(:,j,i).eq.0)+num(calmon1(:,j,i).eq.1)+num(calmon1(:,j,i).eq.8)+num(calmon1(:,j,i).eq.9)+num(calmon1(:,j,i).eq.10)+num(calmon1(:,j,i).eq.11)
pdf2a(m,1,j,i)=num(calmon2(:,j,i).eq.0)+num(calmon2(:,j,i).eq.1)+num(calmon2(:,j,i).eq.8)+num(calmon2(:,j,i).eq.9)+num(calmon2(:,j,i).eq.10)+num(calmon2(:,j,i).eq.11)
end do end do

delete(calmon1)
delete(calmon2)
end do

pdf1a=pdf1a/34
pdf2a=pdf2a/20
pdf3a=pdf2a-pdf1a

pdf1=dim_avg_n(pdf1a,0)*100
pdf2=dim_avg_n(pdf2a,0)*100
pdf3=dim_avg_n(pdf3a,0)*100



;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

sig1=pdf1a*0.

do m=0,13
sig1(0,:,:,:)=sig1(0,:,:,:)+where(pdf3a(m,:,:,:).gt.0.,1.,0.)
sig1(1,:,:,:)=sig1(1,:,:,:)+where(pdf3a(m,:,:,:).lt.0.,1.,0.)
end do

sig=dim_max_n(sig1,0)/14

climfile=addfile("ACCESS-CM2_d02_historical99.nc","r")
rain=climfile->rain99
do mm=0,1 pdf3(mm,:,:)=where(rain.gt.5,pdf3(mm,:,:),-9999.) end do

staticfile=addfile("static_d02.nc","r")
xland=staticfile->xland
do mm=0,1
pdf1(mm,:,:)=where(xland.lt.1.5,pdf1(mm,:,:),-9999.)
pdf2(mm,:,:)=where(xland.lt.1.5,pdf2(mm,:,:),-9999.)
pdf3(mm,:,:)=where(xland.lt.1.5,pdf3(mm,:,:),-9999.)
sig(mm,:,:)=where(xland.lt.1.5,sig(mm,:,:),-9999.)
end do

pdf1@_FillValue=-9999.
pdf2@_FillValue=-9999.
pdf3@_FillValue=-9999.
sig@_FillValue=-9999.

pdf3=smth9(pdf3,0.5,0.25,False)
pdf3=smth9(pdf3,0.5,0.25,False)
pdf3=smth9(pdf3,0.5,0.25,False)
pdf3=smth9(pdf3,0.5,0.25,False)
pdf3=smth9(pdf3,0.5,0.25,False)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

lon2d=infile->lon
lat2d=infile->lat
lon2d=lon2d+360

pdf1@coordinates="mon lat2d lon2d"
pdf1@lat2d=lat2d
pdf1@lon2d=lon2d

pdf2@coordinates="mon lat2d lon2d"
pdf2@lat2d=lat2d
pdf2@lon2d=lon2d

pdf3@coordinates="mon lat2d lon2d"
pdf3@lat2d=lat2d
pdf3@lon2d=lon2d

sig@coordinates="mon lat2d lon2d"
sig@lat2d=lat2d
sig@lon2d=lon2d

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

wks = gsn_open_wks("pdf","3panel_coldwarmseason")            
 plot = new(3,graphic)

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
  res1@pmLabelBarHeightF        = 0.06
  res1@pmLabelBarOrthogonalPosF = 0.01
  res1@lbTitleFontHeightF       = 0.025
  res1@lbTitlePosition          = "Bottom"     
  res1@lbLabelFontHeightF       = 0.025
  res1@gsnCenterStringFontHeightF = 0.035
  res1@gsnLeftStringFontHeightF = 0.028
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
   

  lon1=247
  lon2=255
  lat1=36
  lat2=49

  plx1 = (/lon1,lon1/)
  ply1 = (/lat1,lat2/)
  plx2 = (/lon1,lon2/)
  ply2 = (/lat2,lat2/)
  plx3 = (/lon2,lon2/)
  ply3 = (/lat1,lat2/)
  plx4 = (/lon1,lon2/)
  ply4 = (/lat1,lat1/)
  
  
  plres=True
  plres@gsLineColor = "red"
  plres@gsLineThicknessF = 2  

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

res1@lbLabelBarOn        = False
res1@cnLevels    = ispan(5,95,5)
res1@cnFillPalette       = "cmp_b2r"  

res1@gsnLeftString       = "(a)"
plot(0) = gsn_csm_contour_map(wks,pdf1(1,:,:),res1)

res1@lbLabelBarOn        = True
res1@pmLabelBarWidthF        = 1.
res1@pmLabelBarParallelPosF = 0.
res1@lbTitleString            = "% in MJJASO"

res1@gsnLeftString       = "(b)"
plot(1) = gsn_csm_contour_map(wks,pdf2(1,:,:),res1)


res1@gsnCenterString       = ""
delete(res1@cnLevels)
res1@cnLevels    = ispan(-8,8,1)*2
res1@pmLabelBarWidthF        = 0.6
res1@pmLabelBarParallelPosF = 0.5

res1@gsnLeftString       = "(c)"
plot(2) = gsn_csm_contour_map(wks,pdf3(1,:,:),res1)
plotsig = gsn_csm_contour(wks,sig(1,:,:),res2)
plotsig = gsn_contour_shade(plotsig,-9999,0.75,res3)
overlay(plot(2),plotsig)  

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

  mkres               = True
  mkres@xyMonoMarkerColor  = False
  mkres@gsMarkerThicknessF = 1
  mkres@gsMarkerIndex      = 1
  mkres@gsMarkerSizeF      = 0.04
  
  txres               = True
  txres@xyMonoMarkerColor  = False
  txres@txFontHeightF = 0.012
  txres@txJust        = "CenterLeft"
  


;************************************************

  
  resp                   = True
  resp@gsnFrame          = False
  resp@gsnPanelXWhiteSpacePercent = 0
  resp@gsnPanelYWhiteSpacePercent = 7

  gsn_panel(wks,plot,(/1,3/),resp)

end
