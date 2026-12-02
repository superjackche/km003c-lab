use eframe::egui;

#[derive(Clone, Copy, PartialEq, Eq)]
pub(crate) enum Language {
    English,
    Chinese,
}

impl Language {
    pub(crate) fn from_chinese(chinese: bool) -> Self {
        if chinese { Self::Chinese } else { Self::English }
    }

    pub(crate) fn is_chinese(self) -> bool {
        self == Self::Chinese
    }

    pub(crate) fn text(self, english: &'static str, chinese: &'static str) -> &'static str {
        match self {
            Self::English => english,
            Self::Chinese => chinese,
        }
    }
}

/// Keep the existing Latin fonts as the first choice and add the subset as fallback.
pub(crate) fn install_fonts(context: &egui::Context) {
    let name = "km003c-lab-chinese".to_owned();
    let mut fonts = egui::FontDefinitions::default();
    fonts.font_data.insert(
        name.clone(),
        egui::FontData::from_static(include_bytes!("../../assets/fonts/KM003CLabSans.ttf")).into(),
    );
    for family in [egui::FontFamily::Proportional, egui::FontFamily::Monospace] {
        fonts.families.entry(family).or_default().push(name.clone());
    }
    context.set_fonts(fonts);
}
