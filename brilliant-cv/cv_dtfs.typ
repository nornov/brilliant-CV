#import "@preview/brilliant-cv:3.2.0": cv
#let metadata = toml("metadata.toml")
#{
	metadata.language = "en"
	metadata.lang.en.header_quote = "AI Solution Architecture & Enterprise Data Platforms"
	metadata.inject.inject_keywords = false
	metadata.inject.inject_ai_prompt = false
	metadata.layout.font_size = "10pt"
	metadata.layout.footer.display_page_counter = true
}

#show: cv.with(metadata, profile-photo: image("assets/avatar.png"))
#set text(lang: "en", hyphenate: false)
#include "modules_en_dtfs/profile.typ"
#include "modules_en_dtfs/professional.typ"
#include "modules_en_dtfs/projects.typ"
#pagebreak()
#include "modules_en_dtfs/skills.typ"
#include "modules_en_dtfs/certificates.typ"
#include "modules_en_dtfs/education.typ"
#include "modules_en_dtfs/languages.typ"