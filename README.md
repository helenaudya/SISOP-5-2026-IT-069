# SISOP-5-2026-IT-069

### Helen Audya Yuniarini (5027251069)
---
### Soal 1: Farewell Party OS
---
#### Deskripsi Soal
Pada soal ini, kita diminta untuk membangun sebuah sistem operasi sederhana berbasis Linux Kernel dan BusyBox. Sistem operasi harus mampu melakukan booting melalui QEMU, menyediakan filesystem single-user dan multi-user, mendukung login pengguna, networking, package manager sederhana, backup sistem, serta menghasilkan image ISO yang dapat dijalankan. Selain itu, sistem operasi harus memiliki beberapa pengguna dengan hak akses yang berbeda sesuai spesifikasi yang diberikan.

#### Langkah Pengerjaan dan Output yang dihasilkan
1. Persiapan kernel Linux
    
    Langkah pertama adalah mengunduh source code Linux Kernel versi 6.1.1 
    Update dan install software pendukung:
    ```
    sudo apt -y update
    sudo apt -y install qemu-system build-essential bison flex libelf-dev libssl-dev bc grub-common grub-pc libncurses-dev libssl-dev mtools grub-pc-bin xorriso tmux
    ```
    Membuat direktori booting:
    ```
    mkdir -p osboot
    cd osboot
    ```
    Download dan ekstrak kernel Linux:
    ```
    wget https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.1.1.tar.xz
    tar -xvf linux-6.1.1.tar.xz
    cd linux-6.1.1
    ```
    kemudian melakukan konfigurasi kernel menggunakan file .config. Setelah konfigurasi selesai, kernel dikompilasi hingga menghasilkan file bzImage.

2. Membuat single filesystem
    
    Dibuat menggunakan BusyBox sebagai utilitas utama. Struktur direktori dasar yang dibuat meliputi:

    ```
    mkdir -p bin dev proc sys etc tmp root
    ```

    /bin
    /dev
    /proc
    /sys
    /etc
    /tmp
    /root

    Sistem dikonfigurasi agar langsung masuk sebagai user root ketika proses boot selesai.
    ```
    echo "================================="
    echo "        FAREWELL PARTY"
    echo "================================="
    echo ""
    echo "Welcome, root"
    echo ""

    cd /root
    exec /bin/sh
    EOF
    ```

3. Membuat multi filesystem

    Filesystem multi-user dibuat dengan menambahkan beberapa user sesuai spesifikasi:

    `root`
    `henn`
    `hann`
    `viii`
    `kids`

    Pembuatan user directory:
    ```
    mkdir -p \
    bin dev proc sys etc tmp root \
    home/henn \
    home/hann \
    home/viii \
    home/kids
    ```

    File password:
    ```
    cat > etc/passwd << EOF
    root:x:0:0:root:/root:/bin/sh
    henn:x:1000:1000:henn:/home/henn:/bin/sh
    hann:x:1001:1001:hann:/home/hann:/bin/sh
    viii:x:1002:1002:viii:/home/viii:/bin/sh
    kids:x:1003:1003:kids:/home/kids:/bin/sh
    EOF
    ```

    Masing-masing user memiliki home directory tersendiri:

    `/home/henn`

    `/home/hann`

    `/home/viii`

    `/home/kids`

    Sistem login dibuat menggunakan shell script yang meminta username dan password sebelum pengguna dapat mengakses shell.

4. Implementasi Loginn System

    Saat booting multi-user filesystem, sistem menampilkan banner dan meminta autentikasi pengguna.

    Login system:
    ```
    echo -n "Username: "
    read user

    echo -n "Password: "
    read pass

    if [ "$user" = "root" ] && [ "$pass" = "root123" ]; then
    echo "Welcome, root"
    exec /bin/sh
    ```

    Contoh tampilan:
    ```
    =================================
            FAREWELL PARTY
    =================================

    Username: hann
    Password: hann123

    Welcome, hann
    ```
    Setelah login berhasil, pengguna akan diarahkan ke home directory masing-masing.

    Contoh:

    ```/home/hann #```

5. Implementasi Networking

    Interface jaringan dikonfigurasi secara manual menggunakan:
    ```
    ifconfig eth0 10.0.2.15 netmask 255.255.255.0 up
    route add -net 10.0.2.0 netmask 255.255.255.0 eth0
    route add default gw 10.0.2.2
    udhcpc -i eth0
    ```
    Konektivitas jaringan diuji menggunakan:
    ```
    ping -c 1 8.8.8.8
    ```
    Hasil:

    1 packets transmitted, 1 packets received

    Hal ini menunjukkan bahwa sistem berhasil terhubung ke jaringan.

6. Implementasi package manager
    
    Dibuat package manager sederhana bernama:

    `party`

    Program menerima nama package sebagai argumen dan menampilkan proses instalasi.

    Contoh penggunaan:

    `party update`

    Output:
    ```
    Installing package: update
    Package installed!
    ```

7. Pembuatan ISO bootable
    
    Kernel dan filesystem digabungkan menjadi image ISO menggunakan script iso.sh.

    Output yang dihasilkan:

    `osboot/farewell.iso`

    ISO tersebut dapat dijalankan menggunakan QEMU.

8. Implementasi backup

    Sistem backup dibuat menggunakan script backup.sh.

    Backup menghasilkan file ZIP dengan timestamp.

    Contoh output:

    `farewell_backup_31052026-194510.zip`

<img src="soal_1/assets/1.png" width="700">
<img src="soal_1/assets/2.png" width="700">
<img src="soal_1/assets/3.png" width="700">
<img src="soal_1/assets/6.png" width="700">
<img src="soal_1/assets/7 (3).png" width="700">
<img src="soal_1/assets/7 (1).png" width="700">
<img src="soal_1/assets/7 (4).png" width="700">
<img src="soal_1/assets/7 (5).png" width="700">
<img src="soal_1/assets/8.png" width="700">

#### Kendala
1. Kesulitan membuat sistem login multi-user

Saat mengimplementasikan fitur login, saya mengalami beberapa kali kesalahan dalam proses validasi username dan password. Selain itu, pengaturan home directory untuk setiap user juga memerlukan beberapa kali percobaan hingga sesuai dengan spesifikasi soal.

2. Kendala pada pengaturan hak akses (permission)

Pengaturan permission antar user belum sepenuhnya berjalan sesuai spesifikasi. Beberapa user masih dapat mengakses direktori yang seharusnya dibatasi karena keterbatasan implementasi manajemen user pada environment BusyBox yang digunakan.

3. Kendala pada konfigurasi jaringan

Saat melakukan pengujian koneksi internet, konfigurasi jaringan tidak langsung berjalan

4. Kendala pada DNS

Meskipun koneksi internet sudah berhasil dibuktikan menggunakan ping 8.8.8.8, perintah wget example.com masih mengalami kendala karena konfigurasi DNS belum sepenuhnya berjalan dengan baik.

5. Kesulitan memahami implementasi FUSE

Pada tahap implementasi FUSE, saya masih mengalami kesulitan dalam memahami cara kerja FUSE serta integrasinya dengan sistem operasi yang telah dibuat. Oleh karena itu, fitur FUSE belum berhasil diimplementasikan sepenuhnya pada project ini.

#### Revisi
1. Perbaikan Access Control pada Multi-user Filesystem

Pada implementasi awal multi-user filesystem, pengaturan hak akses antar pengguna belum sepenuhnya sesuai dengan spesifikasi yang diberikan. Beberapa pengguna masih dapat mengakses direktori yang seharusnya dibatasi. Oleh karena itu dilakukan penyesuaian pada permission direktori dan mekanisme akses pengguna agar setiap user hanya dapat mengakses direktori yang diperbolehkan sesuai ketentuan soal. Setelah revisi dilakukan, pengguna yang tidak memiliki hak akses akan memperoleh pesan Permission Denied ketika mencoba mengakses direktori yang dibatasi.

<img src="soal_1/assets/7 (2).png" width="700">

```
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

cat > etc/group << EOF
root:x:0:root
henn_grp:x:1000:henn
hann_grp:x:1001:henn,hann
viii_grp:x:1002:henn,hann,viii
kids_grp:x:1003:henn,hann,viii,kids
EOF

cat > etc/profile << 'EOF'
clear

echo "=================================="
echo "      FAREWELL PARTY"
echo "=================================="                                                    
echo ""
echo "Welcome, $(whoami)"
EOF

cat > init << 'EOF'
#!/bin/sh

mount -t proc none /proc
mount -t sysfs none /sys
mount -t devtmpfs none /dev

chown root:root /root
chmod 700 /root

chmod 777 /tmp

chown henn:henn_grp /home/henn
chmod 770 /home/henn

chown hann:hann_grp /home/hann
chmod 770 /home/hann

chown viii:viii_grp /home/viii
chmod 770 /home/viii

chown kids:kids_grp /home/kids
chmod 770 /home/kids

while true; do
    clear
    echo "=================================="
    echo "       SYSTEM LOGIN"
    echo "=================================="
    
    echo -n "Username: "
    read user
    echo -n "Password: "
    read pass

    valid=0
    if [ "$user" = "root" ] && [ "$pass" = "root123" ]; then valid=1; fi
    if [ "$user" = "henn" ] && [ "$pass" = "henn123" ]; then valid=1; fi
    if [ "$user" = "hann" ] && [ "$pass" = "hann123" ]; then valid=1; fi
    if [ "$user" = "viii" ] && [ "$pass" = "viii123" ]; then valid=1; fi
    if [ "$user" = "kids" ] && [ "$pass" = "kids123" ]; then valid=1; fi

    if [ $valid -eq 1 ]; then
        # Switch context safely
        if [ "$user" = "root" ]; then
            env -i HOME="/root" USER="root" su - root
        else
            env -i HOME="/home/$user" USER="$user" su - "$user"
        fi
    else
        echo "Login failed!"
        sleep 2
    fi
done
EOF

chmod +x init

find . | cpio -o -H newc | gzip > ../osboot/multi.gz

echo "multi.gz created!"
```

2. Meskipun sistem telah berhasil terhubung ke jaringan dan dapat melakukan komunikasi menggunakan alamat IP yang dibuktikan melalui pengujian ping 8.8.8.8, pengujian menggunakan perintah wget example.com masih menghasilkan pesan bad address.

```
echo "nameserver 8.8.8.8" > /etc/resolv.conf
```
<img src="soal_1/assets/9.png" width="700">

3. Pada implementasi FUSE, saya mengalami kesulitan dalam memahami cara kerja FUSE serta proses integrasinya ke dalam sistem operasi yang telah dibuat. Meskipun hasil pengecekan menunjukkan bahwa /dev/fuse, fusermount, dan dukungan FUSE telah tersedia pada sistem host, saya belum berhasil membuat program FUSE sederhana yang dapat dijalankan pada sistem operasi hasil build.

<img src="soal_1/assets/4.png" width="700">
<img src="soal_1/assets/5.png" width="700">
<img src="soal_1/assets/10.png" width="700">