#import "/cv/template.typ": cv

#let variant = sys.inputs.at("variant", default: "fullstack-en")
#let data = yaml("data/" + variant + ".yaml")
#let contact = (
  email: sys.inputs.at("email", default: none),
  phone: sys.inputs.at("phone", default: none),
  photo: sys.inputs.at("photo", default: none),
)

#cv(data, contact: contact)
