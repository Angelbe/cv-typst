#import "/shared/tokens.typ": tokens
#import "/shared/header.typ": cabecera

#let cover-letter(data, contact: (:)) = {
  set page(
    paper: "a4",
    margin: (x: tokens.margins.x, y: tokens.margins.y),
  )
  set text(
    font: tokens.font,
    size: 10pt,
    fill: tokens.colors.text,
    lang: if data.lang == "es" { "es" } else { "en" },
  )
  set par(leading: 0.75em, spacing: 0.8em)

  cabecera(data, contact: contact)
  align(right)[#data.date]
  v(1em)
  if data.recipient != "" [#par(spacing: 0em)[#data.recipient]]
  if data.company != "" [#par(spacing: 0em)[#data.company]]
  v(1em)
  par[#data.greeting]
  for paragraph in data.body [
    #par[#paragraph]
  ]
  par[#data.closing]
  par[#data.name]
}
