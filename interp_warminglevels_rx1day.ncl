begin

lonstart=221
lonend=266
latstart=22
latend=58

xend=(lonend-lonstart)*10
yend=(latend-latstart)*10

lon1d=fspan(lonstart,lonend,xend+1)
lat1d=fspan(latstart,latend,yend+1)

infile=addfile("ACCESS-CM2_d02_halflevels_rx1day.nc","r")
lon2d=infile->lon+360
lat2d=infile->lat

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

precip=rcm2rgrid(lat2d,lon2d,infile->precip,lat1d,lon1d,0)
rain=rcm2rgrid(lat2d,lon2d,infile->rain,lat1d,lon1d,0)
snow=rcm2rgrid(lat2d,lon2d,infile->snow,lat1d,lon1d,0)

t2_precip=rcm2rgrid(lat2d,lon2d,infile->t2_precip,lat1d,lon1d,0)
t2_rain=rcm2rgrid(lat2d,lon2d,infile->t2_rain,lat1d,lon1d,0)
t2_snow=rcm2rgrid(lat2d,lon2d,infile->t2_snow,lat1d,lon1d,0)

rain_precip=rcm2rgrid(lat2d,lon2d,infile->rain_precip,lat1d,lon1d,0)
snow_precip=rcm2rgrid(lat2d,lon2d,infile->snow_precip,lat1d,lon1d,0)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

setfileoption("nc","Format","LargeFile")
outfile=addfile("ACCESS-CM2_d02_halflevels_rx1day_interp.nc", "c")
setfileoption(outfile,"DefineMode",True)

dimNames = (/"degrees","lat","lon"/)
dimSizes = (/5,yend+1,xend+1/)
dimUnlim = (/False,False,False/)
filedimdef(outfile,dimNames,dimSizes,dimUnlim)

filevardef(outfile,"lon","float",(/"lon"/) )
filevardef(outfile,"lat","float",(/"lat"/) )

filevardef(outfile,"precip","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rain","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"snow","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rain_precip","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"snow_precip","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"t2_precip","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"t2_rain","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"t2_snow","float",(/"degrees","lat","lon"/) )

setfileoption(outfile,"DefineMode",False)

outfile->lon=lon1d
outfile->lat=lat1d

outfile->precip=precip
outfile->rain=rain
outfile->snow=snow

outfile->t2_precip=t2_precip
outfile->t2_rain=t2_rain
outfile->t2_snow=t2_snow

outfile->rain_precip=rain_precip
outfile->snow_precip=snow_precip

end

