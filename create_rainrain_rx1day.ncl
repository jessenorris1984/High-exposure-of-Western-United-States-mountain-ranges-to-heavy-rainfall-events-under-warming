begin

xend=269
yend=339

nyears1=34
nyears2=20
ndays1=nyears1*365
ndays2=nyears2*365

fname1=new(120,string)
fname2=new(120,string)
do yy=0,33
fname1(yy)="historical"
fname2(yy)="hist"
end do
do yy=34,119
fname1(yy)="ssp370"
fname2(yy)="ssp370"
end do

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

warminginds=(/0,2027,2037,2048/)
warminginds(0)=1997+tointeger((warminginds(1)-1997)/2)
warminginds=warminginds-1980

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

setfileoption("nc","Format","LargeFile")
outfile=addfile("ACCESS-CM2_rainrain_rx1day.nc", "c")
setfileoption(outfile,"DefineMode",True)

dimNames = (/"degrees","lat","lon"/)
dimSizes = (/2,yend+1,xend+1/)
dimUnlim = (/False,False,False/)
filedimdef(outfile,dimNames,dimSizes,dimUnlim)

filevardef(outfile,"lon","float",(/"lat","lon"/) )
filevardef(outfile,"lat","float",(/"lat","lon"/) )

filevardef(outfile,"rainrain","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rainrain1","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rainrain10","float",(/"degrees","lat","lon"/) )

setfileoption(outfile,"DefineMode",False)

latlonfile=addfile("/data/modelOutput/WRF_2020/meta/meta_new/wrfinput_d02","r")
lonvals=latlonfile->XLONG
latvals=latlonfile->XLAT

outfile->lon=lonvals
outfile->lat=latvals

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainfile=addfile("../files/ACCESS-CM2_d02_halflevels_rx1day.nc","r")
rx1day=rainfile->rain(0,:,:)

rainrain=rx1day*0.
rainrain1=rx1day*0.
rainrain10=rx1day*0.

rainrain@_FillValue=-9999.
rainrain1@_FillValue=-9999.
rainrain10@_FillValue=-9999.

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

precip=new((/ndays1,yend+1,xend+1/),float)
snow=new((/ndays1,yend+1,xend+1/),float)

do yy=0,nyears1-1

precipfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_historical_bc/postprocess/d02/prec.daily.access-cm2.r5i1p1f1.hist.bias-correct.d02."+(yy+1980)+".nc","r")
snowfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_historical_bc/postprocess/d02/prec_snow.daily.access-cm2.r5i1p1f1.hist.bias-correct.d02."+(yy+1980)+".nc","r")

precip(yy*365:yy*365+364,:,:)=precipfile->prec(0:364,:,:)
snow(yy*365:yy*365+364,:,:)=snowfile->prec_snow(0:364,:,:)

print("0 "+yy)
end do

rain=precip-snow

delete(precip)
delete(snow)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

do i=0,xend do j=0,yend

if rx1day(j,i).gt.0 then

rain1d=rain(:,j,i)
raininds=ind(rain1d.ge.rx1day(j,i))
nrain=dimsizes(raininds)
n=0

if num(ismissing(raininds).eq.False).gt.0 then
do l=0,nrain-1
rainrainlag=where(raininds.gt.raininds(l),raininds-raininds(l),10000)
if min(rainrainlag).le.1 then rainrain1(j,i)=rainrain1(j,i)+1 end if
if min(rainrainlag).le.10 then rainrain10(j,i)=rainrain10(j,i)+1 end if
if min(rainrainlag).lt.ndays1 then
n=n+1
rainrain(j,i)=rainrain(j,i)+min(rainrainlag)
end if
end do
if n.gt.0 then rainrain(j,i)=rainrain(j,i)/n else rainrain(j,i)=-9999. end if
delete(rainrainlag)
else
rainrain(j,i)=-9999.
rainrain1(j,i)=-9999.
rainrain10(j,i)=-9999.
end if

delete(raininds)

else
rainrain(j,i)=-9999.
rainrain1(j,i)=-9999.
rainrain10(j,i)=-9999.
end if

print(i+" "+j)
end do end do

outfile->rainrain(0,:,:)=rainrain
outfile->rainrain1(0,:,:)=rainrain1/nyears1
outfile->rainrain10(0,:,:)=rainrain10/nyears1

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainrain=rainrain*0.
rainrain1=rainrain1*0.
rainrain10=rainrain10*0.

delete(rain)
delete(rain1d)

precip=new((/ndays2,yend+1,xend+1/),float)
snow=new((/ndays2,yend+1,xend+1/),float)

do yy=0,nyears2-1

precipfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_"+fname1(warminginds(3)-10+yy)+"_bc/postprocess/d02/prec.daily.access-cm2.r5i1p1f1."+fname2(warminginds(3)-10+yy)+".bias-correct.d02."+(warminginds(3)-10+yy+1980)+".nc","r")
snowfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_"+fname1(warminginds(3)-10+yy)+"_bc/postprocess/d02/prec_snow.daily.access-cm2.r5i1p1f1."+fname2(warminginds(3)-10+yy)+".bias-correct.d02."+(warminginds(3)-10+yy+1980)+".nc","r")

precip(yy*365:yy*365+364,:,:)=precipfile->prec(0:364,:,:)
snow(yy*365:yy*365+364,:,:)=snowfile->prec_snow(0:364,:,:)

print("1 "+yy)
end do

rain=precip-snow

delete(precip)
delete(snow)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

do i=0,xend do j=0,yend

if rx1day(j,i).gt.0 then

rain1d=rain(:,j,i)
raininds=ind(rain1d.ge.rx1day(j,i))
nrain=dimsizes(raininds)
n=0

if num(ismissing(raininds).eq.False).gt.0 then
do l=0,nrain-1
rainrainlag=where(raininds.gt.raininds(l),raininds-raininds(l),10000)
if min(rainrainlag).le.1 then rainrain1(j,i)=rainrain1(j,i)+1 end if
if min(rainrainlag).le.10 then rainrain10(j,i)=rainrain10(j,i)+1 end if
if min(rainrainlag).lt.ndays2 then
n=n+1
rainrain(j,i)=rainrain(j,i)+min(rainrainlag)
end if
end do
if n.gt.0 then rainrain(j,i)=rainrain(j,i)/n else rainrain(j,i)=-9999. end if
delete(rainrainlag)
else
rainrain(j,i)=-9999.
rainrain1(j,i)=-9999.
rainrain10(j,i)=-9999.
end if

delete(raininds)

else
rainrain(j,i)=-9999.
rainrain1(j,i)=-9999.
rainrain10(j,i)=-9999.
end if

print(i+" "+j)
end do end do

outfile->rainrain(1,:,:)=rainrain
outfile->rainrain1(1,:,:)=rainrain1/nyears2
outfile->rainrain10(1,:,:)=rainrain10/nyears2

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


end

