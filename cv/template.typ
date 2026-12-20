#import "/shared/tokens.typ": tokens
#import "/shared/header.typ": cabecera

#let cv(data, contact: (:)) = {
  set page(
    paper: "a4",
    margin: (x: tokens.margins.x, top: tokens.margins.y, bottom: 1.5cm),
    footer: context {
      line(length: 100%, stroke: 0.5pt + tokens.colors.border)
      v(0.35em)
      set text(size: 7.8pt, fill: tokens.colors.secondary)
      let footer-label = if data.lang == "es" {
        [Generado con Typst y GitHub Actions · #link("https://github.com/Angelbe/cv-typst")[Ver código fuente]]
      } else {
        [CV Built with Typst & GitHub Actions · #link("https://github.com/Angelbe/cv-typst")[View source]]
      }
      grid(
        columns: (1fr, auto),
        footer-label,
        counter(page).display("1 / 1", both: true),
      )
    },
  )
  set text(
    font: tokens.font,
    size: tokens.sizes.body,
    fill: tokens.colors.text,
    lang: if data.lang == "es" { "es" } else { "en" },
  )
  set par(leading: 0.68em, spacing: 0.55em)
  set list(
    spacing: 0.42em,
    indent: 0.4em,
    body-indent: 0.5em,
    marker: text(fill: tokens.colors.accent)[•],
  )

  let labels = if data.lang == "es" {
    (
      summary: "Perfil",
      experience: "Experiencia profesional",
      skills: "Habilidades e idiomas",
      education: "Formación académica",
      languages: "Idiomas",
    )
  } else {
    (
      summary: "Summary",
      experience: "Professional Experience",
      skills: "Skills & Languages",
      education: "Education",
      languages: "Languages",
    )
  }

  let section(title, content) = {
    v(1.1em)
    text(
      size: tokens.sizes.heading,
      weight: "bold",
      fill: tokens.colors.accent,
      tracking: 0.08em,
    )[ #upper(title) ]
    v(0.25em)
    line(length: 100%, stroke: 0.75pt + tokens.colors.border)
    v(0.55em)
    content
  }

  cabecera(data, contact: contact)
  section(labels.summary, [#data.summary])
  section(labels.experience, [
    #for job in data.experience [
      #block(breakable: false)[
        #grid(
          columns: (1fr, auto),
          align: (left, right),
          text(size: 10pt, weight: "bold")[#job.title]
            + text(weight: "semibold", fill: tokens.colors.accent)[ — #job.company]
            + text(fill: tokens.colors.secondary)[, #job.location],
          text(size: tokens.sizes.small, style: "italic", fill: tokens.colors.secondary)[#job.dates],
        )
        #v(0.38em)
        #for achievement in job.highlights [
          - #achievement
        ]
      ]
      #v(1.2em)
    ]
  ])
  section(labels.skills, [
    #let skill-row = (category, items) => grid(
      columns: (3.8cm, 1fr),
      row-gutter: 0.45em,
      column-gutter: 0.6em,
      text(weight: "bold")[#category],
      items,
    )
    #for group in data.skills [
      #skill-row(group.category, group.items.join(", "))
      #v(0.45em)
    ]
    #skill-row(labels.languages, data.languages.join(", "))
  ])
  section(labels.education, [
    #for (index, item) in data.education.enumerate() [
      #block(breakable: false)[
        #grid(
          columns: (1fr, auto),
          align: (left, right),
          text(weight: "bold")[#item.degree]
            + text(fill: tokens.colors.secondary)[ — #item.institution, #item.location],
          text(size: tokens.sizes.small, style: "italic", fill: tokens.colors.secondary)[#item.dates],
        )
      ]
      #if index < data.education.len() - 1 {
        v(0.45em)
      }
    ]
  ])
}
