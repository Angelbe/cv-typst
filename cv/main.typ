#import "/cv/template.typ": cv

#let variant = sys.inputs.at("variant", default: "fullstack-en")
#let raw-data = yaml("data/" + variant + ".yaml")
#let profile = yaml("/shared/profile.yaml")
#let lang = raw-data.at("lang", default: "en")
#let data = profile.common + profile.at(lang) + raw-data
#let contact = (
  email: sys.inputs.at("email", default: none),
  phone: sys.inputs.at("phone", default: none),
  photo: sys.inputs.at("photo", default: none),
)

#cv(data, contact: contact)
