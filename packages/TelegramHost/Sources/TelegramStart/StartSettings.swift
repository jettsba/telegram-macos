import AppWiring
import SettingsUI

/// The hooks of `SettingsUI`, as the Mac app sets them (`SettingsWiring`). The links of the settings (the FAQ, the news of an update)
/// wait for the pages that open them; there is no updater in this program. The colour pages keep their placeholder until their own hooks arrive.
enum StartSettings {
    static func install() {
        let links = SettingsHooks.placeholder
        SettingsWiring.install(SettingsWiring.hooks(executeInAppLink: links.executeInAppLink, resolveInstantViewUrl: links.resolveInstantViewUrl,
                                                    instantViewInAppLink: links.instantViewInAppLink, appUpdateState: { nil }))
        SelectColorHooks.install(.placeholder)
    }
}
