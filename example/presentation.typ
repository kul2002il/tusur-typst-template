#set page(
  width: 16cm*1.5,
  height: 9cm*1.5,
  margin: 0pt,
)

#set text(font: "New Computer Modern", size: 14pt)

#let slide-counter = counter("slide")

#let slide-number() = place(bottom + right, dx: 0pt, dy: 0pt,
  box(
    fill: rgb("#3C388D"),
    inset: (x: 0.8cm, y: 0.2cm),
    text(fill: white, size: 11pt, context str(slide-counter.display())),
  ))

#let titleSlide(title, signature) = {
  set page(
    background: image("title_background.png", width: 100%, height: 100%, fit: "cover"),
  )
  slide-counter.step()
  place(top + center, dy: 6cm)[#text(size: 28pt, weight: "bold", fill: white, title)]
  place(bottom + right, dx: -1cm, dy: -1cm)[#text(size: 12pt, fill: white, signature)]
}

#let content-slide(body) = {
  set page(margin: 0pt)
  slide-counter.step()
  pad(top: 2.2cm, bottom: 1.5cm, left: 1.2cm, right: 1.2cm, body)
  slide-number()
}

#let oneColumnSlide(title, content) = content-slide({
  place(top + left, dx: 0cm, dy: -1.7cm)[#text(size: 20pt, weight: "bold", title)]
  content
})

#let twoColumnSlide(title, leftCol, rightCol) = content-slide({
  place(top + left, dx: 0cm, dy: -1.7cm)[#text(size: 20pt, weight: "bold", title)]
  grid(
    columns: (1fr, 1fr),
    column-gutter: 1cm,
    leftCol,
    rightCol,
  )
})

#let twoColumnSlideWithRightImage(title, leftCol, imageFilename: "", weight: 50%) = {
  let img-w = weight * 100%
  let text-w = 100% - img-w
  set page(margin: 0pt)
  slide-counter.step()
  place(right + top, dx: 0pt, dy: 0pt,
    box(width: img-w, height: 100%,
      image(imageFilename, width: 100%, height: 100%, fit: "cover")))
  place(left + top, dx: 1.2cm, dy: 1.2cm,
    block(width: text-w - 1.2cm*2, {
      text(size: 20pt, weight: "bold", title)
      v(0.8cm)
      leftCol
    }))
  slide-number()
}

#titleSlide(
  [Исследование методов машинного обучения],
  [Иванов И. И. \ 2026 г.]
)

#oneColumnSlide(
  [Введение],
  [
    Машинное обучение — это раздел искусственного интеллекта, изучающий методы построения моделей, способных обучаться на данных.

    #v(0.5cm)
    Основные задачи:
    - классификация;
    - регрессия;
    - кластеризация;
  ]
)

#twoColumnSlide(
  [Сравнение подходов],
  [
    *Обучение с учителем*
    - размеченные данные;
    - задача — предсказание метки;
    - примеры: SVM, деревья решений.
  ],
  [
    *Обучение без учителя*
    - неразмеченные данные;
    - поиск структуры;
    - примеры: k-means, PCA.
  ]
)

#twoColumnSlideWithRightImage(
  [Очень длинный заголовок, который пробует залезть на изображение],
  [
    Система состоит из модуля сбора данных, модуля предобработки и модуля обучения модели.

    #v(0.5cm)
    Взаимодействие компонентов осуществляется через общий конвейер обработки.
  ],
  imageFilename: "title_background.png",
  weight: 40%,
)