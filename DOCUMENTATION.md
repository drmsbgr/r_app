# Proje Dokümantasyonu

## Genel Bakış
Bu proje, kullanıcıların veri kümelerini yükleyip etkileşimli olarak görselleştirmelerini sağlayan bir **R Shiny** uygulamasıdır. Uygulama, tek bir dosya (`app.R`) üzerinde çalışacak şekilde tasarlanmıştır.

## Dosya Yapısı
- **`app.R`**: Uygulamanın tüm kaynak kodunu (Arayüz ve Sunucu mantığı) içerir.
- **`README.md`**: Kurulum ve kullanım talimatları.
- **`.gitignore`**: Git versiyon kontrol sistemi için gereksiz dosyaları yoksayar.

## Kod Yapısı

### 1. Kullanıcı Arayüzü (UI)
`fluidPage` fonksiyonu ile oluşturulan arayüz iki ana kısımdan oluşur:
- **SidebarPanel (Sol Panel)**:
  - `fileInput`: CSV dosyası yükleme bileşeni.
  - `radioButtons`: CSV ayırıcısı (virgül, noktalı virgül, vb.) seçimi.
  - `selectInput`: Grafik türü seçimi.
  - `uiOutput`: Yüklenen veriye göre dinamik olarak oluşturulan değişken seçicileri (X ekseni, Y ekseni, Renk).
- **MainPanel (Ana Panel)**:
  - `plotOutput`: Oluşturulan grafiğin görüntülendiği alan.

### 2. Sunucu Mantığı (Server)
Sunucu tarafı, kullanıcı etkileşimlerini dinler ve grafiği günceller:
- **`datasetInput` (Reactive)**:
  - Kullanıcı bir dosya yüklediğinde bu dosyayı okur.
  - Dosya yüklenmemişse varsayılan olarak `iris` veri kümesini döndürür.
  - Hata yönetimi (`tryCatch`) içerir.
- **`output$var_select_ui`**:
  - `datasetInput`'tan gelen verinin sütun isimlerini okur.
  - Kullanıcının seçim yapabilmesi için `selectInput` nesnelerini dinamik olarak oluşturur.
- **`output$mainPlot`**:
  - Seçilen grafik türüne (`input$plotType`) göre `ggplot2` kütüphanesini kullanarak ilgili grafiği çizer.
  - `if-else` yapısı ile her grafik türü için farklı bir çizim mantığı çalıştırır.

## Geliştirme ve Özelleştirme
Yeni bir grafik türü eklemek için:
1. `ui` kısmındaki `plotType` seçeneklerine yeni grafik adını ekleyin.
2. `server` kısmındaki `output$mainPlot` içindeki `if-else` bloğuna yeni bir koşul ekleyerek `ggplot` kodunu yazın.

## İletişim
Geliştirici: Buğra DURMUŞ
