slint::include_modules!();

use std::env;
mod tapes;
mod ui;

fn main() -> Result<(), slint::PlatformError> {
    if std::env::args_os().any(|arg| arg == "-v" || arg == "--version" || arg == "-V") {
        println!("Version: {}", env!("CARGO_PKG_VERSION"));
        return Ok(());
    }

    let ui = AppWindow::new()?;
    dither_slint::install!(ui);
    ui::setup(&ui);
    ui.run()
}
