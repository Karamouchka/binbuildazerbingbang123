#!/bin/bash

set -e

apt update
apt install -y git cmake make gcc g++ libssl-dev libmysqlclient-dev libboost-all-dev

cd /home/container

git clone https://github.com/azerothcore/azerothcore-wotlk.git --depth=1

cd azerothcore-wotlk
mkdir build && cd build

cmake .. -DCMAKE_BUILD_TYPE=Release
make -j$(nproc)

cp bin/worldserver /home/container/
cp bin/authserver /home/container/
cp -r ../etc /home/container/etc

cat << 'EOF' > /home/container/start.sh
#!/bin/bash
./authserver &
sleep 2
./worldserver
EOF

chmod +x /home/container/start.sh
