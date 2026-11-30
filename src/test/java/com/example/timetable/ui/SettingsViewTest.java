package com.example.timetable.ui;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class SettingsViewTest {
    @Test
    void acceptsNormalEmailAddresses() {
        assertTrue(SettingsView.isValidEmail("ada@example.com"));
        assertTrue(SettingsView.isValidEmail("ada.lovelace+school@example.co.uk"));
    }

    @Test
    void rejectsMalformedEmailAddresses() {
        assertFalse(SettingsView.isValidEmail(null));
        assertFalse(SettingsView.isValidEmail(""));
        assertFalse(SettingsView.isValidEmail("ada.example.com"));
        assertFalse(SettingsView.isValidEmail("ada@@example.com"));
        assertFalse(SettingsView.isValidEmail("ada@.example.com"));
        assertFalse(SettingsView.isValidEmail("ada@example..com"));
        assertFalse(SettingsView.isValidEmail("ada..lovelace@example.com"));
        assertFalse(SettingsView.isValidEmail("ada@example.com extra"));
    }
}
