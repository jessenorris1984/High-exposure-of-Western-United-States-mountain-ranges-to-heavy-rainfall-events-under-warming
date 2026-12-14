begin

xend=269
yend=339

gcm=(/"ACCESS-CM2","CanESM5","CESM2","CNRM-ESM2-1","EC-Earth3","EC-Earth3-Veg","FGOALS-g3","GISS-E2-1-G","MIROC6","MPI-ESM1-2-HR","MPI-ESM1-2-LR","NorESM2-MM","TaiESM1","UKESM1-0-LL"/)

inds=(/0,4/)

rain1=new((/14,2,yend+1,xend+1/),float)
precip1=new((/14,2,yend+1,xend+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_d02_halflevels_rx1day.nc","r")
rain1(m,:,:,:)=infile->rain(inds,:,:)
precip1(m,:,:,:)=infile->precip(inds,:,:)
end do

rain1(:,0,:,:)=where(rain1(:,0,:,:).gt.0,rain1(:,0,:,:),-9999.)
precip1(:,0,:,:)=where(precip1(:,0,:,:).gt.0,precip1(:,0,:,:),-9999.)
rain1@_FillValue=-9999.
precip1@_FillValue=-9999.

rain=(rain1(:,1,:,:)-rain1(:,0,:,:))/rain1(:,0,:,:)*100/2
precip=(precip1(:,1,:,:)-precip1(:,0,:,:))/precip1(:,0,:,:)*100/2

rain=rain-precip
rain=where(rain.lt.1000,rain,-9999.)

staticfile=addfile("static_d02.nc","r")
xland=staticfile->xland
hgt=staticfile->hgt
hgt3d=new((/14,yend+1,xend+1/),float)
do m=0,13 hgt3d(m,:,:)=hgt end do

do m=0,13 rain(m,:,:)=where(xland.eq.1,rain(m,:,:),-9999.) end do
rain@_FillValue=-9999.

rainmask=rain*0.
rainmask=where(rain.gt.10,1.,0.)

print(num(rainmask.eq.0)*81)

delete(rain)
delete(precip)

rain=new((/14,yend+1,xend+1/),float)
rainfrac=new((/14,yend+1,xend+1/),float)
snow=new((/14,yend+1,xend+1/),float)
t2=new((/14,yend+1,xend+1/),float)

do m=0,13
infile=addfile(gcm(m)+"_d02_halflevels_rx1day.nc","r")
t2(m,:,:)=infile->t2_snow(0,:,:)-273.15
rain(m,:,:)=infile->rain(0,:,:)
snow(m,:,:)=infile->snow(0,:,:)

precip=infile->precip(0,:,:)
precip=where(precip.gt.0,precip,-9999.)
precip@_FillValue=-9999.

rainfrac(m,:,:)=infile->rain(0,:,:)/precip*100
end do

rain=where(rainmask.eq.1,rain,-9999.)
snow=where(rainmask.eq.1,snow,-9999.)
rainfrac=where(rainmask.eq.1,rainfrac,-9999.)
t2=where(rainmask.eq.1,t2,-9999.)
hgt3d=where(rainmask.eq.1,hgt3d,-9999.)
rain@_FillValue=-9999.
snow@_FillValue=-9999.
rainfrac@_FillValue=-9999.
t2@_FillValue=-9999.
hgt3d@_FillValue=-9999.

print(avg(hgt3d)+" "+stddev(hgt3d))
print(avg(t2)+" "+stddev(t2))
print(avg(rain)+" "+stddev(rain))
print(avg(rainfrac)+" "+stddev(rainfrac))

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

thist1=new((/14,60/),float)
hgthist1=new((/14,60/),float)
rainhist1=new((/14,60/),float)
snowhist1=new((/14,60/),float)
rainfrachist1=new((/14,60/),float)

do m=0,11

do b=0,59
thist1(m,b)=num(t2(m,:,:).gt.b*0.5-10)-num(t2(m,:,:).gt.(b+1)*0.5-10)
hgthist1(m,b)=num(hgt3d(m,:,:).gt.b*100)-num(hgt3d(m,:,:).gt.(b+1)*100)
rainhist1(m,b)=num(rain(m,:,:).gt.b*5)-num(rain(m,:,:).gt.(b+1)*5)
snowhist1(m,b)=num(snow(m,:,:).gt.b*5)-num(snow(m,:,:).gt.(b+1)*5)
rainfrachist1(m,b)=num(rainfrac(m,:,:).gt.b*5)-num(rainfrac(m,:,:).gt.(b+1)*5)
end do

thist1(m,:)=thist1(m,:)/sum(thist1(m,:))
hgthist1(m,:)=hgthist1(m,:)/sum(hgthist1(m,:))
rainhist1(m,:)=rainhist1(m,:)/sum(rainhist1(m,:))
snowhist1(m,:)=snowhist1(m,:)/sum(snowhist1(m,:))
rainfrachist1(m,:)=rainfrachist1(m,:)/sum(rainfrachist1(m,:))
end do

thist=dim_avg_n(thist1,0)*100
hgthist=dim_avg_n(hgthist1,0)*100
rainhist=dim_avg_n(rainhist1,0)*100
snowhist=dim_avg_n(snowhist1,0)*100
rainfrachist=dim_avg_n(rainfrachist1,0)*100

tbins=fspan(-10,19,60)
hgtbins=ispan(0,5900,100)
rainbins=ispan(0,295,5)
snowbins=ispan(0,295,5)
rainfracbins=ispan(0,295,5)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

wks = gsn_open_wks("pdf","4panel_histogram")            
 plot = new(4,graphic)

  res1                     = True
  res1@gsnDraw             = False           
  res1@gsnFrame            = False
  res1@gsnLeftStringFontHeightF = 0.035
  res1@tiYAxisString = "% of grid cells"
  res1@tiXAxisFontHeightF = 0.03
  res1@tiYAxisFontHeightF = 0.03
  res1@tmYLLabelFontHeightF = 0.03
  res1@tmXBLabelFontHeightF = 0.028     
  res1@gsnXYBarChart = True
  res1@gsnYRefLine           = 0.
  res1@gsnAboveYRefLineColor = "black"
  res1@tmXBMode = "Explicit"  
  ;res1@trXMinF = -0.5
  ;res1@trXMaxF = 11.7
  ;res1@trYMinF = 0.
  ;res1@trYMaxF = 30
  ;res1@tmXBValues      = fspan(0.2,11.2,12)
  ;res1@tmXBLabels      = (/"S","O","N","D","J","F","M","A","M","J","J","A"/)
  res1@gsnCenterStringFontHeightF = 0.035
  res1@gsnLeftStringFontHeightF = 0.03
  


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

res1@gsnLeftString  = ""
res1@trXMinF = 500
res1@trXMaxF = 3700
res1@trYMaxF = 10.5
res1@gsnXYBarChartBarWidth = 80.
res1@gsnLeftString  = "(a)"
res1@gsnCenterString  = "Elevation (m)"
plot(0)=gsn_csm_xy(wks,hgtbins,hgthist,res1)


res1@tiYAxisString = ""
res1@trXMinF = -10
res1@trXMaxF = 0
res1@trYMaxF = 19
res1@gsnXYBarChartBarWidth = 0.4
res1@gsnLeftString  = "(b)"
res1@gsnCenterString  = "Temp. of S~B~Hist~N~ (~F34~0~F21~C)"
plot(1)=gsn_csm_xy(wks,tbins,thist,res1)

res1@tiYAxisString = "% of grid cells"
res1@trXMinF = 0
res1@trXMaxF = 100
res1@trYMaxF = 24.5
res1@gsnXYBarChartBarWidth = 4.
res1@gsnLeftString  = "(c)"
res1@gsnCenterString  = "R~B~Hist~N~ (mm d~S~~F18~-~F21~1~N~)"
plot(2)=gsn_csm_xy(wks,rainbins,rainhist,res1)

res1@tiYAxisString = ""
res1@trXMinF = 0
res1@trXMaxF = 100
res1@trYMaxF = 18
res1@gsnLeftString  = "(d)"
res1@gsnCenterString  = "R~B~Hist~N~/P~B~Hist~N~ (%)"
plot(3)=gsn_csm_xy(wks,rainfracbins,rainfrachist,res1)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


  
  resp                   = True
  resp@gsnFrame          = False
  resp@gsnPanelXWhiteSpacePercent = 0
  resp@gsnPanelYWhiteSpacePercent = 7

  gsn_panel(wks,plot,(/2,2/),resp)

end
