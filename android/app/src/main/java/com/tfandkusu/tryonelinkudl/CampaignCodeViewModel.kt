package com.tfandkusu.tryonelinkudl

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

class CampaignCodeViewModel : ViewModel() {
    sealed interface UiState {
        data object Loading : UiState
        data class Received(val code: String) : UiState
        data object NotReceived : UiState
    }

    private val _uiState = MutableStateFlow<UiState>(UiState.Loading)
    val uiState: StateFlow<UiState> = _uiState.asStateFlow()

    private var receivedDeepLink = false

    init {
        viewModelScope.launch {
            delay(2_000)
            if (!receivedDeepLink && _uiState.value is UiState.Loading) {
                _uiState.value = UiState.NotReceived
            }
        }
    }

    fun applyDeepLink(code: String?) {
        receivedDeepLink = true
        _uiState.value = if (code != null) UiState.Received(code) else UiState.NotReceived
    }
}