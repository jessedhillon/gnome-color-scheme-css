import Gio from 'gi://Gio';
import {Extension} from 'resource:///org/gnome/shell/extensions/extension.js';
import * as Main from 'resource:///org/gnome/shell/ui/main.js';

const DarkClassName = 'prefers-dark-color-scheme';
const LightClassName = 'prefers-light-color-scheme';
const DefaultClassName = 'default-color-scheme';

export default class ColorSchemeCSSExtension extends Extension {
    enable() {
        this._settings = new Gio.Settings({
            schema_id: 'org.gnome.desktop.interface'
        });

        this._updatePanelColorScheme();

        this._settingsChangedId = this._settings.connect(
            'changed::color-scheme',
            this._updatePanelColorScheme.bind(this)
        );
    }

    disable() {
        if (this._settingsChangedId !== null) {
            this._settings.disconnect(this._settingsChangedId);
            this._settingsChangedId = null;
        }

        Main.panel.remove_style_class_name(DarkClassName);
        Main.panel.remove_style_class_name(LightClassName);
        Main.panel.remove_style_class_name(DefaultClassName);

        this._settings = null;
    }

    _updatePanelColorScheme() {
        const colorScheme = this._settings.get_string('color-scheme');

        Main.panel.remove_style_class_name(DarkClassName);
        Main.panel.remove_style_class_name(LightClassName);
        Main.panel.remove_style_class_name(DefaultClassName);

        if (colorScheme === 'prefer-dark') {
            Main.panel.add_style_class_name(DarkClassName);
        } else {
            Main.panel.add_style_class_name(LightClassName);
            if (colorScheme === 'default') {
                Main.panel.add_style_class_name(DefaultClassName);
            }
        }
    }
}
