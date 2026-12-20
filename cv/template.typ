#import "/shared/tokens.typ": tokens
#import "/shared/header.typ": cabecera

#let cv(data, contact: (:)) = {
  set page(
    paper: "a4",
    margin: (x: tokens.margins.x, y: tokens.margins.y),
  )
  set text(
    font: tokens.font,
    size: tokens.sizes.body,
    fill: tokens.colors.text,
    lang: if data.lang == "es" { "es" } else { "en" },
  )
  set par(leading: 0.55em, spacing: 0.35em)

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
    v(0.25em)
    text(size: tokens.sizes.heading, weight: "bold", fill: tokens.colors.accent)[#title]
    v(0.1em)
    content
  }

  cabecera(data, contact: contact)
  section(labels.summary, [#data.summary])
  section(labels.experience, [
    #for job in data.experience {
      block(breakable: false)[
        #text(weight: "bold")[#job.title]
        #h(0.35em)
        #text(fill: tokens.colors.secondary)[#job.company#if job.location != "" [ · #job.location]]
        #h(0.35em)
        #text(size: tokens.sizes.small, fill: tokens.colors.secondary)[#job.dates]
        #for achievement in job.highlights [
          - #achievement
        ]
      ]
      v(0.2em)
    }
  ])
  section(labels.skills, [
    #par(spacing: 0em)[#strong[Skills:] #data.skills.join(", ")]
    #par(spacing: 0em)[#strong[#labels.languages:] #data.languages.join(", ")]
  ])
  section(labels.education, [
    #for item in data.education [
      #text(weight: "bold")[#item.degree] — #item.institution#if item.dates != "" [ (#item.dates)]
      #v(0.15em)
    ]
  ])
}
