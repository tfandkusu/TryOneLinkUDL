package com.tfandkusu.tryonelinkudl

import com.appsflyer.deeplink.DeepLink

object CampaignCode {
    private val pattern = Regex("^[A-Z0-9]{6}$")

    /** OneLink では `deep_link_sub1` に 6 桁キャンペーンコードを載せる想定。 */
    fun parse(deepLink: DeepLink?): String? {
        if (deepLink == null) return null
        val candidates = listOfNotNull(
            deepLink.getStringValue("deep_link_sub1"),
            deepLink.deepLinkValue,
            deepLink.getStringValue("deep_link_value"),
        )
        return candidates.firstOrNull { isValid(it) }
    }

    fun isValid(value: String): Boolean = pattern.matches(value)
}