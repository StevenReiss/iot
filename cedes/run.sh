#! /bin/bash -vx

if [ "$HOST" = "sprhome" ];  then
   cd /pro/iot/cedes
   node server.js
else
   source ~/.bashrc1
   export NODE EXTRA_CA_CERTS=/vol/home/spr/sherpa-ssl-cert.pem
   cd /vol/iot/cedes
#  nvm run default server.js
   csh -c 'node server.js'
fi

echo cedes running
