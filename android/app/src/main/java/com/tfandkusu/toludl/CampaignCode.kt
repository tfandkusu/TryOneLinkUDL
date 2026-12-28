package com.tfandkusu.toludl

import com.appsflyer.deeplink.DeepLink
import java.net.URI
import java.net.URLDecoder
import java.nio.charset.StandardCharsets

object CampaignCode {
    private val pattern = Regex("^[A-Z0-9]{6}$")
    const val DEEP_LINK_SCHEME = "toludl"
    const val DEEP_LINK_HOST = "open"
    const val QUERY_CAMPAIGN_CODE = "campaign_code"

    fun parse(deepLink: DeepLink?): String? {
        if (deepLink == null) return null
        val candidates = listOfNotNull(
            deepLink.deepLinkValue,
            deepLink.getStringValue("deep_link_value"),
        )
        for (raw in candidates) {
            parseFromDeepLinkValue(raw)?.let { return it }
        }
        return null
    }

    fun parseFromDeepLinkValue(value: String): String? {
        val uri = try {
            URI(value)
        } catch (_: Exception) {
            return null
        }
        if (uri.scheme?.lowercase() != DEEP_LINK_SCHEME || uri.host?.lowercase() != DEEP_LINK_HOST) {
            return null
        }
        val code = queryParameter(uri, QUERY_CAMPAIGN_CODE) ?: return null
        return code.takeIf { isValid(it) }
    }

    private fun queryParameter(uri: URI, name: String): String? {
        val query = uri.rawQuery ?: return null
        return query.split("&").firstNotNullOfOrNull { part ->
            val pair = part.split("=", limit = 2)
            if (pair.size == 2 && pair[0] == name) {
                URLDecoder.decode(pair[1], StandardCharsets.UTF_8)
            } else {
                null
            }
        }
    }

    fun isValid(value: String): Boolean = pattern.matches(value)
}