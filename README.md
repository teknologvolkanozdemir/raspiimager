# raspiimager
 Raspberry Pi OS ve Debian tabanlı sistemler için Orca ekran okuyucu uyumlu, GTK3 tabanlı işletim sistemi imaj yazdırma ve yapılandırma aracı. / Accessible GTK3 OS image writer for Raspberry Pi OS.

# RaspiImager

Raspberry Pi OS (ARM64) ve Debian tabanlı sistemler için geliştirilmiş, Orca ekran okuyucu ile tam uyumlu, GTK3 tabanlı işletim sistemi imaj yazdırma ve ilk açılış yapılandırma aracıdır.

An accessible, GTK3-based operating system image writer and first-boot configuration utility developed for Raspberry Pi OS (ARM64) and Debian-based systems, fully compatible with the Orca screen reader.

---

## Türkçe Dokümantasyon

### Hakkında ve Özellikler
- **Tam Erişilebilirlik:** Orca ekran okuyucu ve tam klavye gezinmesi (`Tab` ve ok tuşları) için özel olarak etiketlenmiş saf GTK3 arayüzü sunar.
- **Resmi Katalog ve Yerel İmaj Desteği:** Raspberry Pi resmi sunucusundan güncel işletim sistemi listesini otomatik olarak çeker veya bilgisayardaki yerel `.img`, `.img.xz` ve `.iso` dosyalarını doğrudan yazdırır.
- **Güvenli Hedef Disk Seçimi:** Kök sistem diskini otomatik olarak filtreleyerek yalnızca çıkarılabilir SD kart ve USB depolama aygıtlarını listeler.
- **İlk Açılış Özelleştirme:** Sunucu adı (Hostname), kullanıcı adı, parola, SSH erişimi ve Wi-Fi bilgilerini yazdırma işlemi sonrasında doğrudan hedef diskin `bootfs` bölümüne işler.

### Temiz Kurulum

#### Yöntem 1: GitHub Releases Bağlantısı ile Doğrudan Kurulum
Terminali açın ve aşağıdaki komutları sırasıyla çalıştırarak en güncel sürümü indirip tüm bağımlılıklarıyla birlikte kurun:

```bash
wget [https://github.com/teknologvolkanozdemir/raspiimager/releases/download/v1.0.0/raspiimager_1.0.0_all.deb](https://github.com/teknologvolkanozdemir/raspiimager/releases/download/v1.0.0/raspiimager_1.0.0_all.deb)
sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt install -y ./raspiimager_1.0.0_all.deb
```

#### Yöntem 2: İndirilen `.deb` Dosyası ile Kurulum
Paketi tarayıcı üzerinden indirdiyseniz, dosyanın bulunduğu dizine (örneğin `İndirilenler` veya `Downloads`) geçip kurulumu başlatın:

```bash
cd ~/Downloads
sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt install -y ./raspiimager_1.0.0_all.deb
```

### Temiz Kaldırma
RaspiImager uygulamasını, yapılandırma dosyalarını ve önbellek dizinini sistemden tamamen temizlemek için aşağıdaki komutları çalıştırın:

```bash
sudo DEBIAN_FRONTEND=noninteractive apt purge -y raspiimager
sudo DEBIAN_FRONTEND=noninteractive apt autoremove -y
rm -rf ~/.cache/raspiimager
```

---

## English Documentation

### About & Features
- **Full Accessibility:** Features a pure GTK3 interface with proper accessibility labels, fully compatible with the Orca screen reader and keyboard navigation.
- **Official Catalog & Local Image Support:** Fetches the latest official Raspberry Pi OS catalog directly from the server or writes local `.img`, `.img.xz`, and `.iso` files.
- **Safe Target Disk Selection:** Automatically filters out the root system drive, listing only removable SD cards and USB storage devices.
- **First-Boot Customization:** Automatically writes hostname, username, password, SSH access, and Wi-Fi credentials directly to the `bootfs` partition after imaging.

### Clean Installation

#### Method 1: Direct Installation via GitHub Releases Link
Open the terminal and run the following commands to download the latest release and install it along with all required dependencies:

```bash
wget [https://github.com/teknologvolkanozdemir/raspiimager/releases/download/v1.0.0/raspiimager_1.0.0_all.deb](https://github.com/teknologvolkanozdemir/raspiimager/releases/download/v1.0.0/raspiimager_1.0.0_all.deb)
sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt install -y ./raspiimager_1.0.0_all.deb
```

#### Method 2: Installation from a Downloaded `.deb` File
If you downloaded the package via a web browser, navigate to the download directory and install it:

```bash
cd ~/Downloads
sudo apt update
sudo DEBIAN_FRONTEND=noninteractive apt install -y ./raspiimager_1.0.0_all.deb
```

### Clean Uninstallation
To completely remove RaspiImager, its configuration files, and cache directory from your system, run:

```bash
sudo DEBIAN_FRONTEND=noninteractive apt purge -y raspiimager
sudo DEBIAN_FRONTEND=noninteractive apt autoremove -y
rm -rf ~/.cache/raspiimager
```

---

## Geliştirici ve Lisans / Developer & License
- **Geliştirici / Developer:** Volkan Özdemir ([volkan-ozdemir.com.tr](https://www.volkan-ozdemir.com.tr))
- **Lisans / License:** Bu proje GNU General Public License v3.0 (GPLv3) altında lisanslanmıştır. / This project is licensed under the GNU General Public License v3.0 (GPLv3).
