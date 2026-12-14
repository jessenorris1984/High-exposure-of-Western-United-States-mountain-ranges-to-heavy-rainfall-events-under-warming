begin

xend=269
yend=339

nyears1=34
nyears2=20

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
outfile=addfile("ACCESS-CM2_d02_halflevels_rx1day.nc", "c")
setfileoption(outfile,"DefineMode",True)

dimNames = (/"degrees","lat","lon"/)
dimSizes = (/5,yend+1,xend+1/)
dimUnlim = (/False,False,False/)
filedimdef(outfile,dimNames,dimSizes,dimUnlim)

filevardef(outfile,"lon","float",(/"lat","lon"/) )
filevardef(outfile,"lat","float",(/"lat","lon"/) )

filevardef(outfile,"precip","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rain","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"snow","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rain_precip","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"snow_precip","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"t2_precip","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"t2_rain","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"t2_snow","float",(/"degrees","lat","lon"/) )

setfileoption(outfile,"DefineMode",False)

latlonfile=addfile("/data/modelOutput/WRF_2020/meta/meta_new/wrfinput_d02","r")
lonvals=latlonfile->XLONG
latvals=latlonfile->XLAT

outfile->lon=lonvals
outfile->lat=latvals

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

precipfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_historical_bc/postprocess/d02/prec.daily.access-cm2.r5i1p1f1.hist.bias-correct.d02.1980.nc","r")

precip99=precipfile->prec(0,:,:)*0.
rain99=precipfile->prec(0,:,:)*0.
snow99=precipfile->prec(0,:,:)*0.
t2_precip99=precipfile->prec(0,:,:)*0.
t2_rain99=precipfile->prec(0,:,:)*0.
t2_snow99=precipfile->prec(0,:,:)*0.
rain_precip99=precipfile->prec(0,:,:)*0.
snow_precip99=precipfile->prec(0,:,:)*0.

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

do yy=0,nyears1-1

precipfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_historical_bc/postprocess/d02/prec.daily.access-cm2.r5i1p1f1.hist.bias-correct.d02."+(yy+1980)+".nc","r")
snowfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_historical_bc/postprocess/d02/prec_snow.daily.access-cm2.r5i1p1f1.hist.bias-correct.d02."+(yy+1980)+".nc","r")
t2file=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_historical_bc/postprocess/d02/t2.daily.access-cm2.r5i1p1f1.hist.bias-correct.d02."+(yy+1980)+".nc","r")

precip=precipfile->prec(0:364,:,:)
snow=snowfile->prec_snow(0:364,:,:)
t=t2file->t2(0:364,:,:)
rain=precip-snow

precip99=precip99+dim_max_n(precip,0)
rain99=rain99+dim_max_n(rain,0)
snow99=snow99+dim_max_n(snow,0)

precipinds=dim_pqsort_n(precip,-1,0)
raininds=dim_pqsort_n(rain,-1,0)
snowinds=dim_pqsort_n(snow,-1,0)

do i=0,xend do j=0,yend
rain_precip99(j,i)=rain_precip99(j,i)+rain(precipinds(0,j,i),j,i)
snow_precip99(j,i)=snow_precip99(j,i)+snow(precipinds(0,j,i),j,i)
t2_precip99(j,i)=t2_precip99(j,i)+t(precipinds(0,j,i),j,i)
t2_rain99(j,i)=t2_rain99(j,i)+t(raininds(0,j,i),j,i)
t2_snow99(j,i)=t2_snow99(j,i)+t(snowinds(0,j,i),j,i)
end do end do

print("0 "+yy)

end do

outfile->precip(0,:,:)=precip99/nyears1
outfile->rain(0,:,:)=rain99/nyears1
outfile->snow(0,:,:)=snow99/nyears1

outfile->t2_precip(0,:,:)=t2_precip99/nyears1
outfile->t2_rain(0,:,:)=t2_rain99/nyears1
outfile->t2_snow(0,:,:)=t2_snow99/nyears1

outfile->rain_precip(0,:,:)=rain_precip99/nyears1
outfile->snow_precip(0,:,:)=snow_precip99/nyears1

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

do p=0,3

precip99=precip99*0.
rain99=rain99*0.
snow99=snow99*0.
t2_precip99=t2_precip99*0.
t2_rain99=t2_rain99*0.
t2_snow99=t2_snow99*0.
rain_precip99=rain_precip99*0.
snow_precip99=snow_precip99*0.

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

do yy=0,nyears2-1

precipfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_"+fname1(warminginds(p)-10+yy)+"_bc/postprocess/d02/prec.daily.access-cm2.r5i1p1f1."+fname2(warminginds(p)-10+yy)+".bias-correct.d02."+(warminginds(p)-10+yy+1980)+".nc","r")
snowfile=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_"+fname1(warminginds(p)-10+yy)+"_bc/postprocess/d02/prec_snow.daily.access-cm2.r5i1p1f1."+fname2(warminginds(p)-10+yy)+".bias-correct.d02."+(warminginds(p)-10+yy+1980)+".nc","r")
t2file=addfile("/data/modelOutput/WRF_2020/access-cm2_r5i1p1f1_"+fname1(warminginds(p)-10+yy)+"_bc/postprocess/d02/t2.daily.access-cm2.r5i1p1f1."+fname2(warminginds(p)-10+yy)+".bias-correct.d02."+(warminginds(p)-10+yy+1980)+".nc","r")

precip=precipfile->prec(0:364,:,:)
snow=snowfile->prec_snow(0:364,:,:)
t=t2file->t2(0:364,:,:)
rain=precip-snow

precip99=precip99+dim_max_n(precip,0)
rain99=rain99+dim_max_n(rain,0)
snow99=snow99+dim_max_n(snow,0)

precipinds=dim_pqsort_n(precip,-1,0)
raininds=dim_pqsort_n(rain,-1,0)
snowinds=dim_pqsort_n(snow,-1,0)

do i=0,xend do j=0,yend
rain_precip99(j,i)=rain_precip99(j,i)+rain(precipinds(0,j,i),j,i)
snow_precip99(j,i)=snow_precip99(j,i)+snow(precipinds(0,j,i),j,i)
t2_precip99(j,i)=t2_precip99(j,i)+t(precipinds(0,j,i),j,i)
t2_rain99(j,i)=t2_rain99(j,i)+t(raininds(0,j,i),j,i)
t2_snow99(j,i)=t2_snow99(j,i)+t(snowinds(0,j,i),j,i)
end do end do

print((p+1)+" "+yy)

end do

outfile->precip(p+1,:,:)=precip99/nyears2
outfile->rain(p+1,:,:)=rain99/nyears2
outfile->snow(p+1,:,:)=snow99/nyears2

outfile->t2_precip(p+1,:,:)=t2_precip99/nyears2
outfile->t2_rain(p+1,:,:)=t2_rain99/nyears2
outfile->t2_snow(p+1,:,:)=t2_snow99/nyears2

outfile->rain_precip(p+1,:,:)=rain_precip99/nyears2
outfile->snow_precip(p+1,:,:)=snow_precip99/nyears2

end do

end
