# VTU tutorial / VTU örneği

Read a multi-cell VTU, extract coordinates, variable-length cell connectivity and three named scalar fields into Fortran arrays, add 10 to Temperature, rebuild a separate dataset, write and verify it. GUI mode displays the original, rebuilt and reloaded meshes in sequence. Close each window to continue. `nogui` skips rendering. The tutorial is limited to the supplied fixture's three numeric scalar fields; it is not a general lossless VTU copier. Coordinates are compared with a tolerance because VTK points may use single precision.

Çok hücreli VTU dosyasını okuyup koordinatları, hücre bağlantılarını ve üç skaler alanı Fortran dizilerine aktarır. Temperature değerine 10 ekler, bağımsız yeni veri nesnesi oluşturur, yazar ve yeniden okuyarak doğrular. GUI modunda üç pencere sırayla açılır; her pencereyi kapatın. Genel amaçlı kayıpsız VTU kopyalayıcı değildir.

All three windows share one Temperature lookup table range (original minimum to original maximum + 10), with five scalar-bar labels. / Üç pencere aynı sıcaklık renk aralığını ve beş etiketli scalar bar kullanır.
