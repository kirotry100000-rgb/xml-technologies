# XML технологии

Контрольные точки по дисциплине.

## КТ: XSLT

- `kt-xsl/courses.xml` - исходный документ
- `kt-xsl/courses.xsl` - преобразование (XSLT 1.0, выборка по ключу)
- `kt-xsl/result.html` - результат

Запуск: `xsltproc courses.xsl courses.xml > result.html`

## КТ: Итог

- `kt-final/source.xml` - исходный документ
- `kt-final/comments.xsl` - преобразование (XSLT 1.0, шаблон с параметром)
- `kt-final/result.xml` - результат

Запуск: `xsltproc comments.xsl source.xml > result.xml`
