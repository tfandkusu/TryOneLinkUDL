package com.tfandkusu.toludl

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class CampaignCodeTest {
    @Test
    fun acceptsSixDigitAlphanumericUppercase() {
        assertTrue(CampaignCode.isValid("ABC123"))
        assertTrue(CampaignCode.isValid("000000"))
    }

    @Test
    fun rejectsInvalidCodes() {
        assertFalse(CampaignCode.isValid("abc123"))
        assertFalse(CampaignCode.isValid("ABC12"))
    }

    @Test
    fun parsesDeepLinkValueUri() {
        assertEquals("XY12Z9", CampaignCode.parseFromDeepLinkValue("toludl://open?campaign_code=XY12Z9"))
    }

    @Test
    fun rejectsWrongScheme() {
        assertNull(CampaignCode.parseFromDeepLinkValue("https://open?campaign_code=ABC123"))
    }
}