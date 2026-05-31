#!/bin/bash

rm -rf singlefs
mkdir singlefs

cd singlefs

mkdir -p bin dev proc sys etc tmp root

cp /usr/bin/busybox bin/

cd bin
./busybox --install .
cd ..

cat > init << EOF
#!/bin/sh

mount -t proc none /proc
mount -t sysfs none /sys

echo "================================="
echo "        FAREWELL PARTY"
echo "================================="
echo ""
echo "Welcome, root"
echo ""

exec /bin/sh
EOF

chmod +x init

find . | cpio -o -H newc | gzip > ../osboot/single.gz

echo "single.gz created!"
