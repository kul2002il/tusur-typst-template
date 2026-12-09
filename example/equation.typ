#import "../template/main.typ" as template

#show: template.main-settings

= РАБОТА С ФОРМУЛАМИ

== Строчные

Для формулы в строке не должно быть пробелов между \$ и формулой: `$E=m c^2$`. На выводе получится: $E=m c^2$.

== Блочные

Для формулы отдельным блоком должны быть пробелы между \$ и формулой: `$ E=m c^2 $`. Пример кода формулы:
```
В результате получится формула @id_формулы.
$ E=m c^2 $ <id_формулы>
```
В результате получится формула @id_на_формулу.
$ E=m c^2 $ <id_на_формулу>

#v(2cm)

Вот какое поведение хочу:

#let egu(scope, result-key, expr-str) = {
  let result-value = eval(expr-str.replace("Name", ""), mode: "code", scope: scope)
  let new-scope = scope
  new-scope.insert(result-key, result-value)

  let result-name = new-scope.at(result-key + "Name")
  let equation-str = expr-str.replace("calc.", "")
  let calculation-str = expr-str.replace("calc.", "").replace("Name", "")

  let formula = eval(
    str(result-name) + " = " + equation-str + " = " + calculation-str + " = " + str(result-value),
    mode: "math",
    scope: new-scope
  )

  formula
}

#let equ-scope = (
  up: 12,
  upName: "U_\"пиковое\"",
  uResultName: "U_\"действующее\"",
)

#egu(equ-scope, "uResult", "upName / calc.sqrt(2)")