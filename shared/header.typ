#import "/shared/tokens.typ": tokens

#let cabecera(data, contact: (:)) = {
  let email = contact.at("email", default: none)
  let phone = contact.at("phone", default: none)
  let photo = contact.at("photo", default: none)
  let linkedin = data.at("linkedin", default: none)
  let github = data.at("github", default: none)
  let website = data.at("website", default: none)
  let links = (
    if email != none and email != "" { link("mailto:" + email)[#email] },
    if linkedin != none and linkedin != "" { link(linkedin)[LinkedIn] },
    if github != none and github != "" { link(github)[GitHub] },
    if website != none and website != "" { link(website)[uroboroseternalworld.com] },
  ).filter(item => item != none)
  let contact-items = (
    if data.location != none and data.location != "" { data.location },
    if phone != none and phone != "" { link("tel:" + phone)[#phone] },
    if links.len() > 0 { links.join(" • ") },
  ).filter(item => item != none)

  let identity = [
    #text(size: tokens.sizes.name, weight: "bold", fill: tokens.colors.text)[#data.name]
    #v(0.25em)
    #text(size: tokens.sizes.role, fill: tokens.colors.accent)[#data.role]
    #v(0.35em)
    #text(size: tokens.sizes.small, fill: tokens.colors.secondary)[#contact-items.join(" • ")]
  ]

  if photo != none and photo != "" {
    block(
      width: 100%,
      fill: tokens.colors.surface,
      stroke: (left: 3.5pt + tokens.colors.accent),
      radius: (right: tokens.sizes.photo / 2),
      inset: 0pt,
    )[
      #grid(
        columns: (1fr, auto),
        column-gutter: 0.8em,
        align: (left + horizon, right + horizon),
        block(inset: (left: 12pt, y: 10pt))[#identity],
        box(
          clip: true,
          radius: 50%,
          width: tokens.sizes.photo,
          height: tokens.sizes.photo,
          stroke: 1.2pt + tokens.colors.accent,
        )[
          #image(photo, width: 100%, height: 100%, fit: "cover")
        ],
      )
    ]
  } else {
    block(
      width: 100%,
      fill: tokens.colors.surface,
      stroke: (left: 3.5pt + tokens.colors.accent),
      radius: (right: 4pt),
      inset: (x: 12pt, y: 10pt),
    )[
      #identity
    ]
  }
  v(0.6em)
}
