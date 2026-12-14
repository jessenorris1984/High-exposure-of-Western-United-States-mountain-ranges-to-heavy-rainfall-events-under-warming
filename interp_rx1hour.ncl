begin

lonstart=221
lonend=266
latstart=22
latend=58

xend=(lonend-lonstart)*10
yend=(latend-latstart)*10

lon1d=fspan(lonstart,lonend,xend+1)
lat1d=fspan(latstart,latend,yend+1)

infile=addfile("../../UKESM1-0-LL_rx1hour_halflevels.nc","r")
lon2d=infile->lon+360
lat2d=infile->lat

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

precip=rcm2rgrid(lat2d,lon2d,infile->precip,lat1d,lon1d,0)
rain=rcm2rgrid(lat2d,lon2d,infile->rain,lat1d,lon1d,0)
snow=rcm2rgrid(lat2d,lon2d,infile->snow,lat1d,lon1d,0)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

setfileoption("nc","Format","LargeFile")
outfile=addfile("../../UKESM1-0-LL_halflevels_rx1hour_interp.nc", "c")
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

setfileoption(outfile,"DefineMode",False)

outfile->lon=lon1d
outfile->lat=lat1d

outfile->precip=precip
outfile->rain=rain
outfile->snow=snow

end

