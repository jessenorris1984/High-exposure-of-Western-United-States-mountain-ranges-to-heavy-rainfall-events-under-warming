begin

lonstart=221
lonend=266
latstart=22
latend=58

xend=(lonend-lonstart)*10
yend=(latend-latstart)*10

lon1d=fspan(lonstart,lonend,xend+1)
lat1d=fspan(latstart,latend,yend+1)

infile=addfile("../../UKESM1-0-LL_rainrain_rx1day.nc","r")
lon2d=infile->lon+360
lat2d=infile->lat

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainrain=rcm2rgrid(lat2d,lon2d,infile->rainrain,lat1d,lon1d,0)
rainrain1=rcm2rgrid(lat2d,lon2d,infile->rainrain1,lat1d,lon1d,0)
;rainrain5=rcm2rgrid(lat2d,lon2d,infile->rainrain5,lat1d,lon1d,0)
rainrain10=rcm2rgrid(lat2d,lon2d,infile->rainrain10,lat1d,lon1d,0)
;rainrain20=rcm2rgrid(lat2d,lon2d,infile->rainrain20,lat1d,lon1d,0)
;rainrain30=rcm2rgrid(lat2d,lon2d,infile->rainrain30,lat1d,lon1d,0)
;rainrain60=rcm2rgrid(lat2d,lon2d,infile->rainrain60,lat1d,lon1d,0)
;rainrain90=rcm2rgrid(lat2d,lon2d,infile->rainrain90,lat1d,lon1d,0)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

setfileoption("nc","Format","LargeFile")
outfile=addfile("../../UKESM1-0-LL_rainrain_rx1day_interp.nc", "c")
setfileoption(outfile,"DefineMode",True)

dimNames = (/"degrees","lat","lon"/)
dimSizes = (/2,yend+1,xend+1/)
dimUnlim = (/False,False,False/)
filedimdef(outfile,dimNames,dimSizes,dimUnlim)

filevardef(outfile,"lon","float",(/"lon"/) )
filevardef(outfile,"lat","float",(/"lat"/) )

filevardef(outfile,"rainrain","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rainrain1","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainrain5","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rainrain10","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainrain20","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainrain30","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainrain60","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainrain90","float",(/"degrees","lat","lon"/) )

setfileoption(outfile,"DefineMode",False)

outfile->lon=lon1d
outfile->lat=lat1d

outfile->rainrain=rainrain
outfile->rainrain1=rainrain1
;outfile->rainrain5=rainrain5
outfile->rainrain10=rainrain10
;outfile->rainrain20=rainrain20
;outfile->rainrain30=rainrain30
;outfile->rainrain60=rainrain60
;outfile->rainrain90=rainrain90


end

