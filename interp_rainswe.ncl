begin

lonstart=221
lonend=266
latstart=22
latend=58

xend=(lonend-lonstart)*10
yend=(latend-latstart)*10

lon1d=fspan(lonstart,lonend,xend+1)
lat1d=fspan(latstart,latend,yend+1)

infile=addfile("../../UKESM1-0-LL_rainswe_rx1day.nc","r")
lon2d=infile->lon+360
lat2d=infile->lat

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

rainswe=rcm2rgrid(lat2d,lon2d,infile->rainswe,lat1d,lon1d,0)
;rainswe1=rcm2rgrid(lat2d,lon2d,infile->rainswe1,lat1d,lon1d,0)
;rainswe2=rcm2rgrid(lat2d,lon2d,infile->rainswe2,lat1d,lon1d,0)
;rainswe3=rcm2rgrid(lat2d,lon2d,infile->rainswe3,lat1d,lon1d,0)
;rainswe4=rcm2rgrid(lat2d,lon2d,infile->rainswe4,lat1d,lon1d,0)
;rainswe5=rcm2rgrid(lat2d,lon2d,infile->rainswe5,lat1d,lon1d,0)
rainswe10=rcm2rgrid(lat2d,lon2d,infile->rainswe10,lat1d,lon1d,0)
;rainswe20=rcm2rgrid(lat2d,lon2d,infile->rainswe20,lat1d,lon1d,0)
;rainswe30=rcm2rgrid(lat2d,lon2d,infile->rainswe30,lat1d,lon1d,0)
;rainswe40=rcm2rgrid(lat2d,lon2d,infile->rainswe40,lat1d,lon1d,0)
;rainswe50=rcm2rgrid(lat2d,lon2d,infile->rainswe50,lat1d,lon1d,0)
rainswe100=rcm2rgrid(lat2d,lon2d,infile->rainswe100,lat1d,lon1d,0)
;rainswe200=rcm2rgrid(lat2d,lon2d,infile->rainswe200,lat1d,lon1d,0)
;rainswe300=rcm2rgrid(lat2d,lon2d,infile->rainswe300,lat1d,lon1d,0)
;rainswe400=rcm2rgrid(lat2d,lon2d,infile->rainswe400,lat1d,lon1d,0)
;rainswe500=rcm2rgrid(lat2d,lon2d,infile->rainswe500,lat1d,lon1d,0)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

setfileoption("nc","Format","LargeFile")
outfile=addfile("../../UKESM1-0-LL_rainswe_rx1day_interp.nc", "c")
setfileoption(outfile,"DefineMode",True)

dimNames = (/"degrees","lat","lon"/)
dimSizes = (/2,yend+1,xend+1/)
dimUnlim = (/False,False,False/)
filedimdef(outfile,dimNames,dimSizes,dimUnlim)

filevardef(outfile,"lon","float",(/"lon"/) )
filevardef(outfile,"lat","float",(/"lat"/) )

filevardef(outfile,"rainswe","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe1","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe2","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe3","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe4","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe5","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rainswe10","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe20","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe30","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe40","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe50","float",(/"degrees","lat","lon"/) )
filevardef(outfile,"rainswe100","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe200","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe300","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe400","float",(/"degrees","lat","lon"/) )
;filevardef(outfile,"rainswe500","float",(/"degrees","lat","lon"/) )

setfileoption(outfile,"DefineMode",False)

outfile->lon=lon1d
outfile->lat=lat1d

outfile->rainswe=rainswe
;outfile->rainswe1=rainswe1
;outfile->rainswe2=rainswe2
;outfile->rainswe3=rainswe3
;outfile->rainswe4=rainswe4
;outfile->rainswe5=rainswe5
outfile->rainswe10=rainswe10
;outfile->rainswe20=rainswe20
;outfile->rainswe30=rainswe30
;outfile->rainswe40=rainswe40
;outfile->rainswe50=rainswe50
outfile->rainswe100=rainswe100
;outfile->rainswe200=rainswe200
;outfile->rainswe300=rainswe300
;outfile->rainswe400=rainswe400
;outfile->rainswe500=rainswe500


end

