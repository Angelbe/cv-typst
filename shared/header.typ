#import "/shared/tokens.typ": tokens

#let cabecera(data, contact: (:)) = {
  let email = contact.at("email", default: none)
  let phone = contact.at("phone", default: none)
  let items = (
    data.location,
    phone,
    email,
    data.linkedin,
    data.github,
  ).filter(item => item != none and item != "")

  align(center)[
    #par(spacing: 0em)[
      #text(size: tokens.sizes.name, weight: "bold", fill: tokens.colors.text)[#data.name]
    ]
    #par(spacing: 0em)[
      #text(size: tokens.sizes.heading, fill: tokens.colors.secondary)[#data.role]
    ]
    #par(spacing: 0em)[
      #text(size: tokens.sizes.small, fill: tokens.colors.secondary)[#items.join(" | ")]
    ]
  ]
  v(0.35em)
  line(length: 100%, stroke: 0.6pt + rgb("#d1d5db"))
  v(0.45em)
}
