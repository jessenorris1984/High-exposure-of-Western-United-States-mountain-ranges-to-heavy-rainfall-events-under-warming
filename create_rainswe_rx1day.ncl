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
outfile=addfile("ACCESS-CM2_rainswe_rx1day.nc", "c")
setfileoption(outfile,"DefineMode",True)

dimNames = (/"degrees","lat","lon"/)
dimSizes = (/2,yend+1,xend+1/)
dimUnlim = (/False,False,False/)
filedimdef(outfile,dimNames,dimSizes,dimUnlim)

filevardef(outfile,"lon","float",(/"lat","lon"/) )
filevardef(outfile,"lat","float",(/"lat","lon"/) )

filevardef(outfile,"rainswe","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rainswe10","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rainswe100","float",(/"degrees","lat","lon"/) )

setfileoption(outfile,"DefineMode",False)

latlonfile=addfile("/data/modelOutput/WRF_2020/meta/meta_new/wrfinput_d02","r")
lonvals=latlonfile->XLONG
latvals=latlonfile->XLAT

outfile->lon=lonvals
outfile->lat=latvals

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainfile=addfile("../files/ACCESS-CM2_d02_halflevels_rx1day.nc","r")
rx1day=rainfile->rain(0,:,:)

rainswe=rx1day*0.
rainswe10=rx1day*0.
rainswe100=rx1day*0.

rainswe@_FillValue=-9999.
rainswe10@_FillValue=-9999.
rainswe100@_FillValue=-9999.

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

precip=new((/ndays1,yend+1,xend+1/),float)
snow=new((/ndays1,yend+1,xend+1/),float)
swe=new((/ndays1,yend+1,xend+1/),float)

do yy=0,nyears1-1

precipfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_historical_bc/postprocess/d02/prec.daily.access-cm2.r5i1p1f1.hist.bias-correct.d02."+(yy+1980)+".nc","r")
snowfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_historical_bc/postprocess/d02/prec_snow.daily.access-cm2.r5i1p1f1.hist.bias-correct.d02."+(yy+1980)+".nc","r")
swefile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_historical_bc/postprocess/d02/snow.daily.access-cm2.r5i1p1f1.hist.bias-correct.d02."+(yy+1980)+".nc","r")

precip(yy*365:yy*365+364,:,:)=precipfile->prec(0:364,:,:)
snow(yy*365:yy*365+364,:,:)=snowfile->prec_snow(0:364,:,:)
swe(yy*365:yy*365+364,:,:)=swefile->snow(0:364,:,:)

print("0 "+yy)
end do

rain=precip-snow

swe(0,:,:)=-9999.
swe(1:ndays1-1,:,:)=swe(0:ndays1-2,:,:)
swe@_FillValue=-9999.

delete(precip)
delete(snow)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

do i=0,xend do j=0,yend

if rx1day(j,i).gt.0 then

rain1d=rain(:,j,i)
raininds=ind(rain1d.ge.rx1day(j,i))
nrain=dimsizes(raininds)

if num(ismissing(raininds).eq.False).gt.0 then
rainswe(j,i)=avg(swe(raininds,j,i))
rainswe10(j,i)=num(swe(raininds,j,i).gt.10)
rainswe100(j,i)=num(swe(raininds,j,i).gt.100)
end if

delete(raininds)

else

rainswe(j,i)=-9999.
rainswe10(j,i)=-9999.
rainswe100(j,i)=-9999.
end if

print("0 "+i+" "+j)
end do end do

outfile->rainswe(0,:,:)=rainswe
outfile->rainswe10(0,:,:)=rainswe10/nyears1
outfile->rainswe100(0,:,:)=rainswe100/nyears1

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainswe=rainswe*0.
rainswe10=rainswe10*0.
rainswe100=rainswe100*0.

delete(swe)
delete(rain)
delete(rain1d)

precip=new((/ndays2,yend+1,xend+1/),float)
snow=new((/ndays2,yend+1,xend+1/),float)
swe=new((/ndays2,yend+1,xend+1/),float)

do yy=0,nyears2-1

precipfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_"+fname1(warminginds(3)-10+yy)+"_bc/postprocess/d02/prec.daily.access-cm2.r5i1p1f1."+fname2(warminginds(3)-10+yy)+".bias-correct.d02."+(warminginds(3)-10+yy+1980)+".nc","r")
snowfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_"+fname1(warminginds(3)-10+yy)+"_bc/postprocess/d02/prec_snow.daily.access-cm2.r5i1p1f1."+fname2(warminginds(3)-10+yy)+".bias-correct.d02."+(warminginds(3)-10+yy+1980)+".nc","r")
swefile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_"+fname1(warminginds(3)-10+yy)+"_bc/postprocess/d02/snow.daily.access-cm2.r5i1p1f1."+fname2(warminginds(3)-10+yy)+".bias-correct.d02."+(warminginds(3)-10+yy+1980)+".nc","r")

precip(yy*365:yy*365+364,:,:)=precipfile->prec(0:364,:,:)
snow(yy*365:yy*365+364,:,:)=snowfile->prec_snow(0:364,:,:)
swe(yy*365:yy*365+364,:,:)=swefile->snow(0:364,:,:)

print("1 "+yy)
end do

rain=precip-snow

swe(0,:,:)=-9999.
swe(1:ndays2-1,:,:)=swe(0:ndays2-2,:,:)
swe@_FillValue=-9999.

delete(precip)
delete(snow)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

do i=0,xend do j=0,yend

if rx1day(j,i).gt.0 then

rain1d=rain(:,j,i)
raininds=ind(rain1d.ge.rx1day(j,i))
nrain=dimsizes(raininds)

if num(ismissing(raininds).eq.False).gt.0 then
rainswe(j,i)=avg(swe(raininds,j,i))
rainswe10(j,i)=num(swe(raininds,j,i).gt.10)
rainswe100(j,i)=num(swe(raininds,j,i).gt.100)
end if

delete(raininds)

else

rainswe(j,i)=-9999.
rainswe10(j,i)=-9999.
rainswe100(j,i)=-9999.
end if

print("1 "+i+" "+j)
end do end do

outfile->rainswe(1,:,:)=rainswe
outfile->rainswe10(1,:,:)=rainswe10/nyears2
outfile->rainswe100(1,:,:)=rainswe100/nyears2

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


end

