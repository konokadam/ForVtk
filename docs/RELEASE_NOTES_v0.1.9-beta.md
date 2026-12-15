# ForVtk v0.1.9-beta

## English

- Clean polygonal meshes, separate connected regions and compute surface area and volume. Check mixed meshes and identify inverted cells with the signed quality example.
- Control point size, scalar visibility and material lighting. The display regression checks point coverage and lookup table identity.
- Trace steady flow forward or backward from one or more seeds. The rotation tests compare trajectories with a circular solution.
- Pick points and cells, distinguish actors and clear the overlay on a miss. The picking tests show how to interpolate a point field and read a cell field.
- The CMake build uses VTK FiltersFlowPaths and FiltersVerdict. Use matching Fortran modules and libraries from one build.

## Türkçe

- Çokgen ağları temizleyin, bağlantılı bölgeleri ayırın, yüzey alanını ve hacmi hesaplayın. Karma ağları denetleyin ve işaretli kalite örneğiyle ters dönmüş hücreleri belirleyin.
- Nokta boyutunu, skaler renklendirmeyi ve malzeme aydınlatmasını ayarlayın. Görüntü testi noktanın kapladığı piksel sayısını ve renk tablosunun korunduğunu denetler.
- Kararlı akışta bir veya daha fazla başlangıç noktasından ileri ve geri akım çizgileri üretin. Dönme testleri yörüngeyi analitik çember çözümüyle karşılaştırır.
- Nokta ve hücre seçin, aktörleri ayırt edin ve boş alana tıklandığında bilgi yazısını temizleyin. Seçim testleri nokta alanında enterpolasyonu ve hücre değerinin okunmasını gösterir.
- CMake derlemesi VTK FiltersFlowPaths ve FiltersVerdict bileşenlerini kullanır. Fortran modüllerini ve kütüphanelerini aynı derlemeden alın.

## Windows x64 validation / Windows x64 doğrulaması

Pre-version-change working tree / Sürüm değişikliğinden önceki çalışma ağacı

| Configuration | Passed |
| --- | ---: |
| Release standalone | 151/151 |
| SOURCE consumer | 29/29 |
| SDK consumer | 29/29 |
| GNU Fortran 15.2 focused checks, 130 sources | 15/15 |

Source distribution only. VTK and compiler runtimes are supplied separately.

Dağıtım yalnızca kaynak kod içerir. VTK ve derleyici çalışma zamanı kitaplıkları ayrıca sağlanır.
