package com.tfandkusu.toludl

import android.content.Intent
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.viewModels
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import com.appsflyer.deeplink.DeepLinkResult

class MainActivity : ComponentActivity() {
    private val viewModel: CampaignCodeViewModel by viewModels()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        val app = application as TryOneLinkApplication
        app.onDeepLink = { result -> handleDeepLink(result) }
        app.startAppsFlyer()

        handleViewIntent(intent)

        setContent {
            MaterialTheme {
                CampaignScreen(viewModel)
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        handleViewIntent(intent)
    }

    private fun handleViewIntent(intent: Intent?) {
        val uri = intent?.data?.toString() ?: return
        CampaignCode.parseFromDeepLinkValue(uri)?.let { viewModel.applyDeepLink(it) }
    }

    private fun handleDeepLink(result: DeepLinkResult) {
        when (result.status) {
            DeepLinkResult.Status.NOT_FOUND,
            DeepLinkResult.Status.ERROR,
            -> viewModel.applyDeepLink(null)
            DeepLinkResult.Status.FOUND -> {
                val code = CampaignCode.parse(result.deepLink)
                viewModel.applyDeepLink(code)
            }
        }
    }
}

@Composable
private fun CampaignScreen(viewModel: CampaignCodeViewModel) {
    val state by viewModel.uiState.collectAsStateWithLifecycle()

    Column(
        modifier = Modifier
            .fillMaxSize()
            .padding(24.dp),
        verticalArrangement = Arrangement.Center,
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        Text("AppsFlyer UDL", style = MaterialTheme.typography.titleLarge)
        when (val current = state) {
            CampaignCodeViewModel.UiState.Loading -> {
                CircularProgressIndicator()
                Text("ディープリンクを確認中…", modifier = Modifier.padding(top = 12.dp))
            }
            is CampaignCodeViewModel.UiState.Received -> {
                Text("受け取ったキャンペーンコード", style = MaterialTheme.typography.titleMedium)
                Text(
                    text = current.code,
                    fontSize = 36.sp,
                    fontFamily = FontFamily.Monospace,
                    modifier = Modifier
                        .padding(top = 8.dp)
                        .semantics { contentDescription = "campaignCode" },
                )
            }
            CampaignCodeViewModel.UiState.NotReceived -> {
                Text(
                    "キャンペーンコードは取得できませんでした",
                    style = MaterialTheme.typography.titleMedium,
                    textAlign = TextAlign.Center,
                    modifier = Modifier.semantics { contentDescription = "campaignCodeMissing" },
                )
                Text(
                    "ランチャーからの起動、またはリンクにコードが含まれていない可能性があります。",
                    style = MaterialTheme.typography.bodyMedium,
                    textAlign = TextAlign.Center,
                    modifier = Modifier.padding(top = 8.dp),
                )
            }
        }
    }
}