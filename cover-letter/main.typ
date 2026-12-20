#import "/cover-letter/template.typ": cover-letter

#let data-path = sys.inputs.at("data", default: "data/base-en.yaml")
#let data = yaml(data-path)
#let contact = (
  email: sys.inputs.at("email", default: none),
  phone: sys.inputs.at("phone", default: none),
  photo: sys.inputs.at("photo", default: none),
)

#cover-letter(data, contact: contact)
