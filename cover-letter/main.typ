#import "/cover-letter/template.typ": cover-letter

#let data-path = sys.inputs.at("data", default: "data/base-en.yaml")
#let raw-data = yaml(data-path)
#let profile = yaml("/shared/profile.yaml")
#let lang = raw-data.at("lang", default: "en")
#let data = profile.common + profile.at(lang) + raw-data
#let contact = (
  email: sys.inputs.at("email", default: none),
  phone: sys.inputs.at("phone", default: none),
  photo: sys.inputs.at("photo", default: none),
)

#cover-letter(data, contact: contact)
