#!/bin/bash

set -e

rm -rf multifs
mkdir -p multifs

cd multifs

mkdir -p \
bin dev proc sys etc tmp root \
home/henn \
home/hann \
home/viii \
home/kids

cp /usr/bin/busybox bin/
cp ../party bin/ 2>/dev/null || true

cd bin
./busybox --install .
cd ..

cat > etc/passwd << EOF
root:x:0:0:root:/root:/bin/sh
henn:x:1000:1000:henn:/home/henn:/bin/sh
hann:x:1001:1001:hann:/home/hann:/bin/sh
viii:x:1002:1002:viii:/home/viii:/bin/sh
kids:x:1003:1003:kids:/home/kids:/bin/sh
EOF

cat > init << 'EOF'
#!/bin/sh

mount -t proc none /proc
mount -t sysfs none /sys
mount -t devtmpfs none /dev

chmod 700 /root
chmod 755 /tmp

chmod 700 /home/henn
chmod 750 /home/hann
chmod 750 /home/viii
chmod 700 /home/kids

clear

echo "=================================="
echo "      FAREWELL PARTY"
echo "=================================="

echo -n "Username: "
read user

echo -n "Password: "
read pass

if [ "$user" = "root" ] && [ "$pass" = "root123" ]; then
    echo "Welcome, root"
    exec /bin/sh

elif [ "$user" = "henn" ] && [ "$pass" = "henn123" ]; then
    echo "Welcome, henn"
    cd /home/henn
    exec /bin/sh

elif [ "$user" = "hann" ] && [ "$pass" = "hann123" ]; then
    echo "Welcome, hann"
    cd /home/hann
    exec /bin/sh

elif [ "$user" = "viii" ] && [ "$pass" = "viii123" ]; then
    echo "Welcome, viii"
    cd /home/viii
    exec /bin/sh

elif [ "$user" = "kids" ] && [ "$pass" = "kids123" ]; then
    echo "Welcome, kids"
    cd /home/kids
    exec /bin/sh

else
    echo "Login failed!"
    poweroff -f
fi


exec /bin/sh
EOF

chmod +x init

find . | cpio -o -H newc | gzip > ../osboot/multi.gz

echo "multi.gz created!"
