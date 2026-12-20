#import "/shared/tokens.typ": tokens

#let contact-item(label, value) = block(above: 0.75em, below: 0.75em)[
  #stack(
    dir: ttb,
    spacing: 0.5em,
    text(size: 7pt, fill: tokens.colors.secondary, tracking: 0.06em)[#upper(label)],
    value,
    v(0.55em),
  )
]

#let contact-chip(url, label) = box(
  fill: white,
  stroke: 0.6pt + tokens.colors.border,
  radius: 3pt,
  inset: (x: 5pt, y: 3.5pt),
)[
  #link(url)[
    #text(size: 7.8pt, weight: "semibold", fill: tokens.colors.accent)[#label]
  ]
]

#let cover-letter(data, contact: (:)) = {
  set page(
    paper: "a4",
    margin: (x: 1.4cm, y: 1.4cm),
    footer: context {
      line(length: 100%, stroke: 0.5pt + tokens.colors.border)
      v(0.35em)
      set text(size: 7.8pt, fill: tokens.colors.secondary)
      if data.lang == "es" [
        #link(data.repo)[Generado con Typst & GitHub Actions · Ver código fuente]
      ] else [
        #link(data.repo)[Built with Typst & GitHub Actions · View source]
      ]
    },
  )
  set text(
    font: tokens.font,
    size: 10pt,
    fill: tokens.colors.text,
    lang: if data.lang == "es" { "es" } else { "en" },
  )
  set par(justify: true, leading: 0.8em, spacing: 1.4em)

  let photo = contact.at("photo", default: none)
  let phone = contact.at("phone", default: none)
  let email = contact.at("email", default: none)
  let social-links = (
    if data.linkedin != none and data.linkedin != "" { contact-chip(data.linkedin, "LinkedIn") },
    if data.github != none and data.github != "" { contact-chip(data.github, "GitHub") },
  ).filter(item => item != none)

  let sidebar = block(
    width: 100%,
    height: 100%,
    fill: tokens.colors.surface,
    stroke: (left: 3.5pt + tokens.colors.accent),
    radius: (right: 6pt),
    inset: 14pt,
  )[
    #set par(justify: false)
    #align(center)[
      #if photo != none and photo != "" [
        #box(
          clip: true,
          radius: 50%,
          width: 2.5cm,
          height: 2.5cm,
          stroke: 1.5pt + tokens.colors.accent,
        )[
          #image(photo, width: 100%, height: 100%, fit: "cover")
        ]
        #v(0.65em)
      ]
      #text(size: 14pt, weight: "bold", fill: tokens.colors.text)[#data.name]
      #v(0.35em)
      #text(size: 9pt, weight: "bold", fill: tokens.colors.accent)[#data.roleShort]
      #v(0.25em)
      #text(size: 8pt, fill: tokens.colors.secondary)[#data.roleStack]
    ]
    #v(1em)
    #line(length: 100%, stroke: 0.6pt + tokens.colors.border)
    #v(0.7em)
    #text(size: 8.4pt, weight: "bold", fill: tokens.colors.text)[
      #if data.lang == "es" [Contacto] else [Contact]
    ]
    #v(0.4em)
    #contact-item(
      if data.lang == "es" { "Ubicación" } else { "Location" },
      text(size: 8.4pt, fill: tokens.colors.text)[#data.location],
    )
    #if phone != none and phone != "" [
      #contact-item(
        if data.lang == "es" { "Teléfono" } else { "Phone" },
        link("tel:" + phone)[#text(size: 8.4pt, fill: tokens.colors.text)[#phone]],
      )
    ]
    #if email != none and email != "" [
      #contact-item(
        if data.lang == "es" { "Correo" } else { "Email" },
        link("mailto:" + email)[#text(size: 8.4pt, weight: "medium", fill: tokens.colors.accent)[#email]],
      )
    ]
    #if social-links.len() > 0 [
      #v(0.7em)
      #stack(dir: ltr, spacing: 5pt, ..social-links)
    ]
    #v(0.8em)
    #line(length: 100%, stroke: 0.6pt + tokens.colors.border)
    #v(0.7em)
    #text(size: 8.4pt, weight: "bold", fill: tokens.colors.text)[
      #if data.lang == "es" [En resumen] else [At a glance]
    ]
    #v(0.35em)
    #set list(
      spacing: 0.45em,
      indent: 0.35em,
      body-indent: 0.4em,
      marker: text(fill: tokens.colors.accent)[•],
    )
    #for highlight in data.highlights [
      - #text(size: 8.4pt, fill: tokens.colors.secondary)[#highlight]
    ]
  ]

  let letter-body = [
    #text(size: 11pt, weight: "bold", fill: tokens.colors.accent)[#data.subject]
    #v(0.4em)
    #line(length: 100%, stroke: 0.6pt + tokens.colors.border)
    #v(1em)
    #par(justify: false)[#data.greeting]
    #for paragraph in data.body [
      #par(justify: true)[#paragraph]
    ]
    #par(justify: false)[#data.closing]
    #v(0.4em)
    #text(weight: "bold")[#data.name]
    #v(0.25em)
  ]

  block(height: 100%)[
    #grid(
      columns: (5.2cm, 1fr),
      column-gutter: 1.1cm,
      align: (left + top, left + top),
      sidebar, letter-body,
    )
  ]
}
