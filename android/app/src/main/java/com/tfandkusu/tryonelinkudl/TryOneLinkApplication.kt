package com.tfandkusu.tryonelinkudl

import android.app.Application
import com.appsflyer.AppsFlyerLib
import com.appsflyer.attribution.AppsFlyerRequestListener
import com.appsflyer.deeplink.DeepLinkResult

class TryOneLinkApplication : Application() {
    var onDeepLink: ((DeepLinkResult) -> Unit)? = null

    override fun onCreate() {
        super.onCreate()
        val devKey = BuildConfig.APPSFLYER_DEV_KEY
        if (devKey.isBlank() || devKey == "MISSING_DEV_KEY") {
            return
        }
        val appsFlyer = AppsFlyerLib.getInstance()
        appsFlyer.setDebugLog(true)
        appsFlyer.subscribeForDeepLink { result ->
            onDeepLink?.invoke(result)
        }
        appsFlyer.init(devKey, null, this)
    }

    fun startAppsFlyer() {
        if (BuildConfig.APPSFLYER_DEV_KEY == "MISSING_DEV_KEY") return
        AppsFlyerLib.getInstance().start(
            this,
            BuildConfig.APPSFLYER_DEV_KEY,
            object : AppsFlyerRequestListener {
                override fun onSuccess() = Unit
                override fun onError(errorCode: Int, errorDesc: String) = Unit
            },
        )
    }
}