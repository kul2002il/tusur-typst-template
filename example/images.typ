#import "@preview/unimola:0.1.0": unimola
#import "../template/main.typ" as template

#show: template.main-settings

= РАБОТА С ИЗОБРАЖЕНИЯМИ

== Диаграмма PlantUML

Можно вставлять диаграммы PlantUML непосредственно в документ. Документация PlantUML доступна в [#template.endnote("PlantUML")[Инструмент с открытым исходным кодом, использующий простые текстовые описания для рисования UML-диаграмм. URL: https://plantuml.com/ru/ (дата обращения 29.11.2026)]]. Пример кода с диаграммой:

```
Результат представлен на рисунке @PlantUML.
#figure(
  caption: [Процесс оформления заказа],
  unimola(
    width: 30%,
    "
      Alice -> API: POST /orders
      API --> Alice: 201 Created
    "
  )
) <PlantUML>
```

Результат представлен на рисунке @PlantUML.
#figure(
  caption: [Процесс оформления заказа],
  unimola(
    width: 30%,
    "
      Alice -> API: POST /orders
      API --> Alice: 201 Created
    "
  )
) <PlantUML>
