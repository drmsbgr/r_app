# Iris Veri Kümesi Görselleştirici

Bu R Shiny uygulaması, kullanıcıların kendi CSV verilerini yükleyip çeşitli grafik türleri ile görselleştirmelerini sağlar. Varsayılan olarak Iris veri kümesi ile açılır.

## Özellikler

- **Veri Yükleme**: Kendi `.csv` dosyalarınızı yükleyebilirsiniz.
- **Ayırıcı Seçimi**: Dosyanızın formatına göre Virgül (`,`), Noktalı Virgül (`;`), Tab (`\t`) veya Nokta (`.`) ayırıcılarını seçebilirsiniz.
- **Dinamik Değişkenler**: Yüklediğiniz veriye göre X, Y ve Renk/Grup değişkenleri otomatik olarak güncellenir.
- **Çeşitli Grafikler**: 10 farklı grafik türü (Histogram, Scatter Plot, Box Plot, vb.) desteklenmektedir.

## Gereksinimler

Bu uygulamayı çalıştırmak için bilgisayarınızda R ve aşağıdaki paketlerin yüklü olması gerekir:

```r
install.packages(c("shiny", "ggplot2", "dplyr", "tidyr"))
```

## Nasıl Çalıştırılır?

### RStudio ile (Önerilen)
1. `app.R` dosyasını RStudio'da açın.
2. Sağ üstteki **"Run App"** butonuna tıklayın.

### R Konsolu ile
Proje dizininde R konsolunu açın ve şu komutları girin:

```r
library(shiny)
runApp("app.R")
```

## Kullanım

1. Uygulama açıldığında varsayılan olarak Iris verilerini göreceksiniz.
2. Sol panelden **"CSV Dosyası Seçin"** butonuna tıklayarak kendi dosyanızı yükleyin.
3. Dosyanızın kullandığı ayırıcıyı (örneğin noktalı virgül `;`) **"Ayırıcı (Separator)"** kısmından seçin.
4. Grafik türünü ve eksen değişkenlerini değiştirerek verinizi analiz edin.

## Geliştirici

Buğra DURMUŞ
