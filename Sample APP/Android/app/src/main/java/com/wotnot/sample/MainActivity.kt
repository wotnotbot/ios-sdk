package com.wotnot.sample

import android.graphics.Color
import android.os.Bundle
import android.view.View
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import com.google.android.material.button.MaterialButton
import com.google.android.material.floatingactionbutton.FloatingActionButton
import com.google.android.material.textfield.TextInputEditText
import com.widget.sdk.wn
import com.widget.sdk.data.model.WidgetConfig
import com.widget.sdk.theme.WidgetTheme
import com.wotnot.sample.databinding.ActivityMainBinding

class MainActivity : AppCompatActivity() {

    private lateinit var binding: ActivityMainBinding
    private lateinit var etAccountId: TextInputEditText
    private lateinit var etBotId: TextInputEditText
    private lateinit var etAccountKey: TextInputEditText
    private lateinit var etVisitorKey: TextInputEditText
    private lateinit var btnInitialize: MaterialButton
    private lateinit var fabChat: FloatingActionButton
    private var isSDKInitialized = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityMainBinding.inflate(layoutInflater)
        setContentView(binding.root)

        initializeViews()
        setupClickListeners()
    }

    private fun initializeViews() {
        etAccountId = binding.etAccountId
        etBotId = binding.etBotId
        etAccountKey = binding.etAccountKey
        etVisitorKey = binding.etVisitorKey
        btnInitialize = binding.btnInitialize
        fabChat = binding.fabChat
    }

    private fun setupClickListeners() {
        btnInitialize.setOnClickListener {
            initializeSDK()
        }

        fabChat.setOnClickListener {
            openChat()
        }
    }

    private fun initializeSDK() {
        val accountId = etAccountId.text.toString().trim()
        val botId = etBotId.text.toString().trim()
        val accountKey = etAccountKey.text.toString().trim()
        val visitorKey = etVisitorKey.text.toString().trim()

        // Validate inputs
        if (accountId.isEmpty() || botId.isEmpty() || accountKey.isEmpty() || visitorKey.isEmpty()) {
            Toast.makeText(this, getString(R.string.please_fill_all_fields), Toast.LENGTH_SHORT).show()
            return
        }

        // Disable button and show loading state
        btnInitialize.isEnabled = false
        btnInitialize.text = getString(R.string.initializing)

        try {
            // Create WidgetConfig
            val config = WidgetConfig(
                botId = botId,
                visitorKey = visitorKey,
                accountKey = accountKey,
                accountId = accountId,
                isMessageAvatarVisible = true,
                isHeaderVisible = true
            )

            // Initialize SDK
            wn.initialize(this, config)

            // Set theme
            val theme = WidgetTheme.Builder()
                .setAccentPrimary(Color.parseColor("#0075ff"))
                .setBackgroundColor(Color.parseColor("#FFFFFF"))
                .setTextPrimaryColor(Color.parseColor("#000000"))
                .build()

            wn.setTheme(theme)

            // Success - show floating button
            isSDKInitialized = true
            fabChat.visibility = View.VISIBLE
            binding.tvStatus.visibility = View.VISIBLE
            binding.tvStatus.text = getString(R.string.sdk_initialized)
            binding.tvStatus.setTextColor(Color.parseColor("#4CAF50"))

            Toast.makeText(this, getString(R.string.sdk_initialized), Toast.LENGTH_SHORT).show()

        } catch (e: Exception) {
            // Error handling
            isSDKInitialized = false
            fabChat.visibility = View.GONE
            binding.tvStatus.visibility = View.VISIBLE
            binding.tvStatus.text = getString(R.string.sdk_init_failed, e.message ?: "Unknown error")
            binding.tvStatus.setTextColor(Color.parseColor("#F44336"))

            Toast.makeText(this, getString(R.string.sdk_init_failed, e.message ?: "Unknown error"), Toast.LENGTH_LONG).show()
        } finally {
            // Re-enable button
            btnInitialize.isEnabled = true
            btnInitialize.text = getString(R.string.initialize_sdk)
        }
    }

    private fun openChat() {
        if (!isSDKInitialized) {
            Toast.makeText(this, "Please initialize SDK first", Toast.LENGTH_SHORT).show()
            return
        }

        try {
            // Launch conversation list
            wn.launchConversationList(this)
        } catch (e: Exception) {
            Toast.makeText(this, "Failed to open chat: ${e.message}", Toast.LENGTH_SHORT).show()
        }
    }
}


