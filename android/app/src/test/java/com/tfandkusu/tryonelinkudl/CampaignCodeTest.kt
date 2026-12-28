package com.tfandkusu.tryonelinkudl

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class CampaignCodeTest {
    @Test
    fun acceptsSixDigitAlphanumericUppercase() {
        assertTrue(CampaignCode.isValid("ABC123"))
        assertTrue(CampaignCode.isValid("000000"))
        assertTrue(CampaignCode.isValid("ZZZZZZ"))
    }

    @Test
    fun rejectsInvalidCodes() {
        assertFalse(CampaignCode.isValid("abc123"))
        assertFalse(CampaignCode.isValid("ABC12"))
        assertFalse(CampaignCode.isValid("ABC1234"))
        assertFalse(CampaignCode.isValid("ABC-12"))
    }
}