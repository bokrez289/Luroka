package com.bokrez.luroka.cast

import android.content.Context
import android.content.Intent
import android.content.res.ColorStateList
import android.graphics.BitmapFactory
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.RippleDrawable
import android.net.Uri
import android.graphics.drawable.ColorDrawable
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.ResultReceiver
import android.os.SystemClock
import android.view.Gravity
import android.view.View
import android.widget.Button
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.SeekBar
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import androidx.appcompat.app.AlertDialog
import androidx.core.content.ContextCompat
import androidx.core.view.ViewCompat
import androidx.core.view.WindowCompat
import androidx.core.view.WindowInsetsCompat
import androidx.mediarouter.app.MediaRouteButton
import androidx.mediarouter.app.MediaRouteChooserDialog
import com.google.android.gms.cast.MediaInfo
import com.google.android.gms.cast.MediaLoadRequestData
import com.google.android.gms.cast.MediaMetadata
import com.google.android.gms.cast.MediaSeekOptions
import com.google.android.gms.cast.MediaStatus
import com.google.android.gms.cast.MediaTrack
import com.google.android.gms.cast.framework.CastButtonFactory
import com.google.android.gms.cast.framework.CastContext
import com.google.android.gms.cast.framework.CastState
import com.google.android.gms.cast.framework.CastStateListener
import com.google.android.gms.cast.framework.media.RemoteMediaClient
import com.google.android.gms.common.images.WebImage
import okhttp3.Call
import okhttp3.Callback
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.Response
import java.io.IOException
import java.util.UUID
import java.util.concurrent.TimeUnit

internal fun Context.castTransportRow(back: Button, play: Button, forward: Button, sideWidth: Int, gap: Int) =
  LinearLayout(this).apply {
    // Icon-only buttons have a different text baseline from Play / Pause.
    isBaselineAligned = false
    gravity = Gravity.CENTER_VERTICAL
    addView(back, sideWidth, -2)
    addView(play, LinearLayout.LayoutParams(0, -2, 1f).apply { marginStart = gap })
    addView(forward, LinearLayout.LayoutParams(sideWidth, -2).apply { marginStart = gap })
  }

class CastTestActivity : AppCompatActivity() {
  companion object {
    private const val BACKGROUND = 0xff13111f.toInt()
    private const val SURFACE = 0xff252237.toInt()
    private const val ACCENT = 0xffff94bd.toInt()
    private const val MUTED = 0xffc7bed4.toInt()
    private val artworkClient = OkHttpClient.Builder().followRedirects(false).callTimeout(8, TimeUnit.SECONDS).build()
    private var connectionReceiver: ResultReceiver? = null
    private var connectionListener: CastStateListener? = null

    private fun watchConnection(context: CastContext, receiver: ResultReceiver?) {
      connectionReceiver = receiver
      val listener = connectionListener ?: CastStateListener { state ->
        val device = if (state == CastState.CONNECTED) {
          context.sessionManager.currentCastSession?.castDevice?.friendlyName.orEmpty()
        } else null
        connectionReceiver?.send(0, Bundle().apply { putString("device", device) })
      }.also {
        connectionListener = it
        context.addCastStateListener(it)
      }
      listener.onCastStateChanged(context.castState)
    }
  }

  private val contentId = UUID.randomUUID().toString()
  private val handler = Handler(Looper.getMainLooper())
  private var castContext: CastContext? = null
  private var client: RemoteMediaClient? = null
  private lateinit var playButton: Button
  private lateinit var stopButton: Button
  private lateinit var subtitlesButton: Button
  private lateinit var audioButton: Button
  private lateinit var backButton: Button
  private lateinit var forwardButton: Button
  private var previousTrackButton: Button? = null
  private var nextTrackButton: Button? = null
  private var volumeBar: SeekBar? = null
  private var changingVolume = false
  private lateinit var seekBar: SeekBar
  private lateinit var statusLabel: TextView
  private lateinit var elapsedLabel: TextView
  private lateinit var durationLabel: TextView
  private lateinit var routeButton: MediaRouteButton
  private var lastPlaying: Boolean? = null
  private var pendingSeek: Long? = null
  private var seekRequest = 0
  private val skipSeconds by lazy { intent.getStringExtra("skipSeconds")?.toLongOrNull() ?: 10L }
  private lateinit var remoteScreen: View
  private var picker: MediaRouteChooserDialog? = null
  private val connectionTimeout = Runnable {
    if (client == null && !isFinishing) {
      showFailure("setupError")
      finish()
    }
  }
  private var artworkRequest: Call? = null
  private var dragging = false
  private var loading = false
  private var played = false
  private var completed = false
  private var failed = false
  private var positionMs = 0L
  private var durationMs = 0L
  private var lastReportTime = 0L
  private var lastPaused: Boolean? = null
  private var autoplayPending = false
  private var nextAudioId: Int? = null
  private var queueStep: Int? = null
  private val pickerOnly by lazy { intent.getBooleanExtra("pickerOnly", false) }
  private val isMusic by lazy { intent.getBooleanExtra("isMusic", false) }
  @Suppress("DEPRECATION")
  private val audioTracks by lazy { intent.getParcelableArrayListExtra<Bundle>("audioTracks").orEmpty() }
  @Suppress("DEPRECATION")
  private val statusReceiver by lazy { intent.getParcelableExtra<ResultReceiver>("statusReceiver") }
  @Suppress("DEPRECATION")
  private val tracks by lazy {
    intent.getParcelableArrayListExtra<Bundle>("subtitles").orEmpty().mapIndexed { index, track ->
      MediaTrack.Builder(index + 1L, MediaTrack.TYPE_TEXT)
        .setSubtype(MediaTrack.SUBTYPE_SUBTITLES)
        .setContentId(track.getString("url"))
        .setContentType("text/vtt")
        .setName(track.getString("name"))
        .apply { track.getString("language")?.let(::setLanguage) }
        .build()
    }
  }

  private val callback = object : RemoteMediaClient.Callback() {
    override fun onStatusUpdated() = refresh()
  }
  private val stateListener = CastStateListener {
    val session = castContext?.sessionManager?.currentCastSession
    val nextClient = session?.takeIf { it.isConnected }?.remoteMediaClient
    val disconnected = client != null && nextClient == null &&
      (it == CastState.NOT_CONNECTED || it == CastState.NO_DEVICES_AVAILABLE)
    if (client !== nextClient) {
      client?.unregisterCallback(callback)
      client = nextClient
      client?.registerCallback(callback)
    }
    refresh()
    if (disconnected) {
      finish()
      return@CastStateListener
    }
    if (nextClient != null) {
      if (pickerOnly) {
        setResult(RESULT_OK, Intent().putExtra("connected", true))
        finish()
        return@CastStateListener
      }
      showRemote()
      if (autoplayPending) {
        autoplayPending = false
        load(nextClient)
      }
    }
  }
  private val heartbeat = object : Runnable {
    override fun run() {
      refresh()
      handler.postDelayed(this, 1000)
    }
  }

  override fun onCreate(savedInstanceState: Bundle?) {
    super.onCreate(savedInstanceState)
    title = "Chromecast"
    autoplayPending = intent.getBooleanExtra("autoplay", false)
    durationMs = intent.getLongExtra("durationMs", 0L).coerceAtLeast(0)
    positionMs = intent.getLongExtra("positionMs", 0L).coerceAtLeast(0)
    supportActionBar?.hide()

    routeButton = MediaRouteButton(this).apply {
      background = controlBackground(SURFACE)
      setAlwaysVisible(true)
    }
    playButton = control("playLabel", primary = true).apply {
      isEnabled = false
      text = intent.getStringExtra("playLabel")
      setOnClickListener {
        val remote = client ?: return@setOnClickListener
        when {
          !ownsMedia(remote) || completed || failed -> load(remote)
          remote.isPlaying -> remote.pause()
          else -> remote.play()
        }
      }
    }
    stopButton = control("stopLabel").apply {
      text = intent.getStringExtra("stopLabel")
      isEnabled = false
      setOnClickListener { finish() }
    }
    backButton = control("backLabel").apply {
      text = "↶ $skipSeconds"
      contentDescription = intent.getStringExtra("backLabel")
      isEnabled = false
      setOnClickListener { skipBy(-skipSeconds) }
    }
    forwardButton = control("forwardLabel").apply {
      text = "$skipSeconds ↷"
      contentDescription = intent.getStringExtra("forwardLabel")
      isEnabled = false
      setOnClickListener { skipBy(skipSeconds) }
    }
    subtitlesButton = control("subtitlesLabel").apply {
      text = intent.getStringExtra("subtitlesLabel")
      isEnabled = false
      setOnClickListener { chooseSubtitle() }
    }
    audioButton = control("audioLabel").apply {
      text = intent.getStringExtra("audioLabel")
      isEnabled = false
      setOnClickListener {
        val selected = audioTracks.indexOfFirst { intent.hasExtra("audioId") && it.getInt("id") == intent.getIntExtra("audioId", 0) }
        AlertDialog.Builder(this@CastTestActivity)
          .setTitle(intent.getStringExtra("audioLabel"))
          .setSingleChoiceItems(audioTracks.map { it.getString("name").orEmpty() }.toTypedArray(), selected) { dialog, index ->
            dialog.dismiss()
            nextAudioId = audioTracks[index].getInt("id")
            finish()
          }.show()
      }
    }
    seekBar = SeekBar(this).apply {
      max = 1000
      isEnabled = false
      contentDescription = intent.getStringExtra("seekLabel")
      progressTintList = ColorStateList.valueOf(ACCENT)
      thumbTintList = ColorStateList.valueOf(ACCENT)
      setOnSeekBarChangeListener(object : SeekBar.OnSeekBarChangeListener {
        override fun onProgressChanged(bar: SeekBar, progress: Int, fromUser: Boolean) {
          if (fromUser && !dragging) seek(progress)
        }
        override fun onStartTrackingTouch(bar: SeekBar) { dragging = true }
        override fun onStopTrackingTouch(bar: SeekBar) {
          dragging = false
          seek(bar.progress)
        }
      })
    }
    buildRemote()

    val executor = ContextCompat.getMainExecutor(this)
    CastContext.getSharedInstance(applicationContext, executor).addOnCompleteListener(executor) { task ->
      if (isFinishing || isDestroyed) return@addOnCompleteListener
      if (!task.isSuccessful) {
        showFailure("setupError")
        if (autoplayPending || pickerOnly) finish()
        return@addOnCompleteListener
      }
      val context = task.result
      castContext = context
      @Suppress("DEPRECATION")
      watchConnection(context, intent.getParcelableExtra<ResultReceiver>("connectionReceiver"))
      CastButtonFactory.setUpMediaRouteButton(this, executor, routeButton)
        .addOnCompleteListener(executor) setup@{ setup ->
          if (isFinishing || isDestroyed) return@setup
          if (setup.isSuccessful) {
            context.addCastStateListener(stateListener)
            stateListener.onCastStateChanged(context.castState)
            if ((autoplayPending || pickerOnly) && client == null) showPicker(context)
          } else {
            showFailure("setupError")
            if (autoplayPending || pickerOnly) finish()
          }
        }
    }
    handler.post(heartbeat)
  }

  private fun showPicker(context: CastContext) {
    val selector = context.mergedSelector
    if (selector == null) {
      showFailure("setupError")
      finish()
      return
    }
    picker = MediaRouteChooserDialog(this).apply {
      routeSelector = selector
      setOnCancelListener { finish() }
      setOnDismissListener {
        picker = null
        if (client == null && !isFinishing && !isDestroyed) {
          handler.postDelayed(connectionTimeout, 15_000)
        }
      }
      show()
    }
  }

  private fun showRemote() {
    handler.removeCallbacks(connectionTimeout)
    picker?.dismiss()
    if (remoteScreen.visibility == View.VISIBLE) return
    window.setBackgroundDrawable(ColorDrawable(BACKGROUND))
    window.statusBarColor = BACKGROUND
    window.navigationBarColor = BACKGROUND
    WindowCompat.getInsetsController(window, remoteScreen).apply {
      isAppearanceLightStatusBars = false
      isAppearanceLightNavigationBars = false
    }
    remoteScreen.visibility = View.VISIBLE
  }

  private fun dp(value: Int): Int = (value * resources.displayMetrics.density + .5f).toInt()

  private fun controlBackground(color: Int) = RippleDrawable(
    ColorStateList.valueOf(0x33ffffff),
    GradientDrawable().apply {
      setColor(color)
      cornerRadius = dp(14).toFloat()
    },
    null
  )

  private fun control(label: String, primary: Boolean = false) = Button(this).apply {
    text = intent.getStringExtra(label)
    isAllCaps = false
    typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
    textSize = 15f
    background = controlBackground(if (primary) ACCENT else SURFACE)
    setTextColor(if (primary) BACKGROUND else Color.WHITE)
    minimumHeight = dp(48)
    setPadding(dp(12), dp(8), dp(12), dp(8))
  }

  private fun buildRemote() {
    val config = resources.configuration
    val tablet = config.smallestScreenWidthDp >= 600 && config.screenWidthDp >= 480
    val column = LinearLayout(this).apply {
      orientation = LinearLayout.VERTICAL
      setPadding(dp(24), dp(12), dp(24), dp(30))
    }
    fun row(vararg buttons: Button) {
      if (buttons.isEmpty()) return
      column.addView(LinearLayout(this).apply {
        buttons.forEachIndexed { index, button ->
          addView(button, LinearLayout.LayoutParams(0, -2, 1f).apply {
            if (index > 0) marginStart = dp(10)
          })
        }
      }, LinearLayout.LayoutParams(-1, -2).apply { topMargin = dp(10) })
    }
    val heading = TextView(this).apply {
      text = "Chromecast"
      setTextColor(Color.WHITE)
      textSize = 19f
      typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
      gravity = Gravity.CENTER_VERTICAL
    }
    val close = control("closeLabel").apply {
      text = "×"
      textSize = 23f
      contentDescription = intent.getStringExtra("closeLabel")
      minimumWidth = 0
      setOnClickListener { finish() }
    }
    column.addView(LinearLayout(this).apply {
      gravity = Gravity.CENTER_VERTICAL
      addView(close, dp(48), dp(48))
      addView(heading, LinearLayout.LayoutParams(0, dp(48), 1f).apply { marginStart = dp(14) })
      addView(routeButton, dp(48), dp(48))
    })
    val artwork = ImageView(this).apply {
      scaleType = ImageView.ScaleType.CENTER_CROP
      importantForAccessibility = ImageView.IMPORTANT_FOR_ACCESSIBILITY_NO
    }
    val cover = FrameLayout(this).apply {
      background = GradientDrawable(GradientDrawable.Orientation.TL_BR, intArrayOf(0xff41304c.toInt(), SURFACE)).apply {
        cornerRadius = dp(16).toFloat()
      }
      clipToOutline = true
      addView(TextView(context).apply {
        text = if (isMusic) "♫" else "▸"
        textSize = 53f
        setTextColor(MUTED)
        gravity = Gravity.CENTER
        importantForAccessibility = TextView.IMPORTANT_FOR_ACCESSIBILITY_NO
      }, FrameLayout.LayoutParams(-1, -1))
      addView(artwork, FrameLayout.LayoutParams(-1, -1))
      if (!tablet) addView(View(context).apply {
        background = GradientDrawable(
          GradientDrawable.Orientation.TOP_BOTTOM,
          intArrayOf(Color.TRANSPARENT, 0x4013111f, 0xeb13111f.toInt(), BACKGROUND)
        )
        importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
      }, FrameLayout.LayoutParams(-1, -1))
    }
    intent.getStringExtra("artworkUrl")?.let { url ->
      artworkRequest = artworkClient.newCall(Request.Builder().url(url).build()).also { call ->
        call.enqueue(object : Callback {
          override fun onFailure(call: Call, e: IOException) = Unit
          override fun onResponse(call: Call, response: Response) {
            response.use {
              if (!it.isSuccessful) return
              val image = BitmapFactory.decodeStream(it.body?.byteStream()) ?: return
              runOnUiThread { if (!isFinishing && !isDestroyed) artwork.setImageBitmap(image) }
            }
          }
        })
      }
    }

    statusLabel = TextView(this).apply {
      textSize = 14f
      setTextColor(MUTED)
      accessibilityLiveRegion = TextView.ACCESSIBILITY_LIVE_REGION_POLITE
    }
    val metadata = LinearLayout(this).apply {
      orientation = LinearLayout.VERTICAL
      setPadding(dp(6), 0, dp(6), dp(6))
      addView(TextView(context).apply {
        text = intent.getStringExtra("title") ?: "Big Buck Bunny"
        textSize = if (tablet) 23f else 29f
        typeface = Typeface.create("sans-serif-medium", Typeface.BOLD)
        setTextColor(Color.WHITE)
        setPadding(0, 0, 0, dp(6))
      })
      val byline = listOf("seriesTitle", "artist", "album")
        .mapNotNull { intent.getStringExtra(it)?.takeIf(String::isNotBlank) }
        .joinToString(" · ")
      if (byline.isNotEmpty()) addView(TextView(context).apply {
        text = byline
        textSize = 15f
        setTextColor(Color.WHITE)
        setPadding(0, 0, 0, dp(6))
      })
      addView(statusLabel)
    }
    if (tablet) {
      column.addView(LinearLayout(this).apply {
        gravity = Gravity.CENTER_VERTICAL
        isBaselineAligned = false
        addView(cover, dp(if (isMusic) 104 else 148), dp(if (isMusic) 104 else 84))
        addView(metadata, LinearLayout.LayoutParams(0, -2, 1f).apply { marginStart = dp(12) })
      }, LinearLayout.LayoutParams(-1, -2).apply { topMargin = dp(16) })
    } else {
      val coverSize = minOf(dp(250), resources.displayMetrics.widthPixels - dp(64)).coerceAtLeast(dp(96))
      column.addView(cover, LinearLayout.LayoutParams(if (isMusic) coverSize else -1, if (isMusic) coverSize else dp(234)).apply {
        topMargin = dp(20)
        gravity = Gravity.CENTER_HORIZONTAL
      })
      column.addView(metadata, LinearLayout.LayoutParams(-1, -2).apply { topMargin = -dp(28) })
    }
    column.addView(seekBar, LinearLayout.LayoutParams(-1, dp(42)).apply { topMargin = dp(12) })
    elapsedLabel = TextView(this).apply { setTextColor(MUTED) }
    durationLabel = TextView(this).apply { setTextColor(MUTED) }
    column.addView(LinearLayout(this).apply {
      setPadding(dp(10), 0, dp(10), dp(10))
      addView(elapsedLabel, LinearLayout.LayoutParams(0, -2, 1f))
      addView(durationLabel)
    })
    if (isMusic) {
      previousTrackButton = trackButton(-1, "previousLabel", android.R.drawable.ic_media_previous)
      nextTrackButton = trackButton(1, "nextLabel", android.R.drawable.ic_media_next)
    }
    column.addView(
      castTransportRow(previousTrackButton ?: backButton, playButton, nextTrackButton ?: forwardButton, dp(68), dp(8)),
      LinearLayout.LayoutParams(-1, -2).apply { topMargin = dp(12) }
    )
    row(*listOfNotNull(
      audioButton.takeIf { audioTracks.size > 1 }, subtitlesButton.takeIf { tracks.isNotEmpty() }, stopButton
    ).toTypedArray())
    if (isMusic) {
      val label = intent.getStringExtra("volumeLabel")
      volumeBar = SeekBar(this).apply {
        max = 100
        isEnabled = false
        contentDescription = label
        progressTintList = ColorStateList.valueOf(ACCENT)
        thumbTintList = ColorStateList.valueOf(ACCENT)
        setOnSeekBarChangeListener(object : SeekBar.OnSeekBarChangeListener {
          override fun onStartTrackingTouch(bar: SeekBar) { changingVolume = true }
          override fun onProgressChanged(bar: SeekBar, progress: Int, fromUser: Boolean) {
            if (fromUser && !changingVolume) setReceiverVolume(progress)
          }
          override fun onStopTrackingTouch(bar: SeekBar) {
            changingVolume = false
            setReceiverVolume(bar.progress)
          }
        })
      }
      column.addView(TextView(this).apply {
        text = label
        setTextColor(MUTED)
        setPadding(dp(6), dp(18), 0, 0)
      })
      column.addView(volumeBar, LinearLayout.LayoutParams(-1, dp(44)))
      @Suppress("DEPRECATION")
      val upcoming = intent.getParcelableArrayListExtra<Bundle>("upcoming").orEmpty()
      if (upcoming.isNotEmpty()) {
        column.addView(TextView(this).apply {
          text = intent.getStringExtra("upNextLabel")
          textSize = 17f
          setTextColor(Color.WHITE)
          typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
          setPadding(dp(6), dp(12), 0, dp(8))
        })
        upcoming.forEachIndexed { index, track ->
          column.addView(control("upNextLabel").apply {
            text = listOfNotNull(track.getString("title"), track.getString("artist")?.takeIf(String::isNotBlank))
              .joinToString(" · ")
            gravity = Gravity.START or Gravity.CENTER_VERTICAL
            maxLines = 2
            setOnClickListener { jumpTrack(index + 1) }
          }, LinearLayout.LayoutParams(-1, -2).apply { topMargin = dp(5) })
        }
      }
    }
    val scroll = ScrollView(this).apply {
      setBackgroundColor(BACKGROUND)
      isFillViewport = !tablet
      addView(column)
    }
    remoteScreen = if (tablet) FrameLayout(this).apply {
      setBackgroundColor(0xff0d0b16.toInt())
      scroll.background = GradientDrawable().apply {
        setColor(BACKGROUND)
        cornerRadius = dp(24).toFloat()
      }
      scroll.clipToOutline = true
      addView(scroll, FrameLayout.LayoutParams(dp(minOf(540, config.screenWidthDp - 48)), -2, Gravity.CENTER).apply {
        topMargin = dp(16)
        bottomMargin = dp(16)
      })
    } else scroll
    remoteScreen.visibility = View.INVISIBLE
    ViewCompat.setOnApplyWindowInsetsListener(remoteScreen) { view, insets ->
      val bars = insets.getInsets(WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.displayCutout())
      view.setPadding(bars.left, bars.top, bars.right, bars.bottom)
      insets
    }
    setContentView(remoteScreen)
    if (!autoplayPending && !pickerOnly) showRemote()
  }

  private fun trackButton(step: Int, label: String, icon: Int) = control(label).apply {
    text = ""
    contentDescription = intent.getStringExtra(label)
    setCompoundDrawablesRelativeWithIntrinsicBounds(0, icon, 0, 0)
    compoundDrawableTintList = ColorStateList.valueOf(Color.WHITE)
    setOnClickListener { jumpTrack(step) }
  }

  private fun jumpTrack(step: Int) {
    if (client == null) return
    queueStep = step
    finish()
  }

  private fun setReceiverVolume(percent: Int) {
    val session = castContext?.sessionManager?.currentCastSession?.takeIf { it.isConnected } ?: return
    try {
      session.volume = percent / 100.0
    } catch (_: IOException) {
      // Some TV receivers manage volume outside Cast.
    } catch (_: IllegalStateException) {
      // The receiver disconnected during the command.
    }
  }

  private fun ownsMedia(remote: RemoteMediaClient?): Boolean {
    val media = remote?.mediaInfo ?: return false
    return media.contentId == contentId ||
      intent.getStringExtra("mediaUrl")?.let { it == media.contentUrl || it == media.contentId } == true
  }

  private fun seek(progress: Int) {
    seekTo(durationMs * progress / seekBar.max)
  }

  private fun skipBy(seconds: Long) {
    val remote = client ?: return
    seekTo((pendingSeek ?: remote.approximateStreamPosition) + seconds * 1000)
  }

  private fun seekTo(position: Long) {
    val remote = client ?: return
    if (!ownsMedia(remote) || durationMs <= 0 || completed || loading) return
    val target = position.coerceIn(0, durationMs)
    val request = ++seekRequest
    pendingSeek = target
    refresh()
    remote.seek(MediaSeekOptions.Builder().setPosition(target).build()).setResultCallback { result ->
      if (request != seekRequest || isFinishing || isDestroyed) return@setResultCallback
      pendingSeek = null
      if (!result.status.isSuccess) showFailure("playError")
      refresh()
    }
  }

  private fun chooseSubtitle() {
    val remote = client ?: return
    if (!ownsMedia(remote)) return
    val activeTracks = remote.mediaStatus?.activeTrackIds
    val selected = tracks.indexOfFirst { activeTracks?.contains(it.id) == true } + 1
    val options = listOf(intent.getStringExtra("offLabel").orEmpty()) + tracks.map { it.name.orEmpty() }
    AlertDialog.Builder(this)
      .setTitle(intent.getStringExtra("subtitlesLabel"))
      .setSingleChoiceItems(options.toTypedArray(), selected) { dialog, index ->
        dialog.dismiss()
        if (client !== remote || !ownsMedia(remote)) return@setSingleChoiceItems
        val selectedTracks = if (index == 0) longArrayOf() else longArrayOf(tracks[index - 1].id)
        remote.setActiveMediaTracks(selectedTracks).setResultCallback { result ->
          if (!isFinishing && !isDestroyed && !result.status.isSuccess) showFailure("playError")
        }
      }
      .show()
  }

  private fun refresh() {
    val remote = client
    val owned = remote != null && ownsMedia(remote)
    val playing = owned && remote.isPlaying
    if (owned) {
      val status = remote.mediaStatus
      val observedDuration = remote.streamDuration
      if (observedDuration > 0) durationMs = observedDuration
      if (status?.playerState == MediaStatus.PLAYER_STATE_IDLE) {
        if (status.idleReason == MediaStatus.IDLE_REASON_FINISHED) {
          completed = true
          if (durationMs > 0) positionMs = durationMs
          if (isMusic && !isFinishing) handler.post { if (!isFinishing) finish() }
        }
        if (status.idleReason == MediaStatus.IDLE_REASON_ERROR && !failed) {
          failed = true
          showFailure("playError")
        }
      } else if (status?.playerState == MediaStatus.PLAYER_STATE_PLAYING ||
          status?.playerState == MediaStatus.PLAYER_STATE_PAUSED) {
        played = true
        positionMs = remote.approximateStreamPosition.coerceAtLeast(0)
        val paused = status.playerState == MediaStatus.PLAYER_STATE_PAUSED
        val now = SystemClock.elapsedRealtime()
        if (lastPaused != paused || now - lastReportTime >= 10_000) {
          lastPaused = paused
          lastReportTime = now
          statusReceiver?.send(0, Bundle().apply {
            putLong("positionMs", positionMs)
            putLong("durationMs", durationMs)
            putBoolean("paused", paused)
          })
        }
      }
    }
    playButton.isEnabled = remote != null && !loading
    playButton.alpha = if (playButton.isEnabled) 1f else .45f
    if (lastPlaying != playing) {
      lastPlaying = playing
      playButton.text = intent.getStringExtra(if (playing) "pauseLabel" else "playLabel")
      val icon = if (playing) android.R.drawable.ic_media_pause else android.R.drawable.ic_media_play
      playButton.setCompoundDrawablesRelativeWithIntrinsicBounds(icon, 0, 0, 0)
      playButton.compoundDrawableTintList = ColorStateList.valueOf(BACKGROUND)
      playButton.compoundDrawablePadding = dp(4)
    }
    stopButton.isEnabled = played || owned || loading
    seekBar.isEnabled = owned && !loading && !completed && durationMs > 0
    backButton.isEnabled = seekBar.isEnabled
    forwardButton.isEnabled = seekBar.isEnabled
    previousTrackButton?.isEnabled = remote != null && intent.getBooleanExtra("previous", false)
    nextTrackButton?.isEnabled = remote != null && intent.getBooleanExtra("next", false)
    volumeBar?.let { bar ->
      val session = castContext?.sessionManager?.currentCastSession?.takeIf { it.isConnected }
      bar.isEnabled = session != null
      if (session != null && !changingVolume) {
        val volume = runCatching { session.volume }.getOrNull()
        if (volume != null) bar.progress = (volume * 100).toInt()
      }
    }
    subtitlesButton.isEnabled = owned && !loading && !completed
    audioButton.isEnabled = owned && !loading && !completed
    val state = castContext?.castState
    val device = castContext?.sessionManager?.currentCastSession?.castDevice?.friendlyName
    val description = when {
      loading || (owned && remote.mediaStatus?.playerState == MediaStatus.PLAYER_STATE_BUFFERING) ->
        intent.getStringExtra("loadingLabel")
      state == CastState.CONNECTING -> intent.getStringExtra("connectingLabel")
      remote != null -> intent.getStringExtra("connectedLabel")?.replace(
        "%s", device?.takeIf { it.isNotBlank() } ?: intent.getStringExtra("unknownDeviceLabel").orEmpty()
      )
      else -> intent.getStringExtra("connectLabel")
    }
    if (statusLabel.text != description) statusLabel.text = description
    val displayPosition = pendingSeek ?: positionMs
    elapsedLabel.text = android.text.format.DateUtils.formatElapsedTime(displayPosition / 1000)
    durationLabel.text = if (durationMs > 0) android.text.format.DateUtils.formatElapsedTime(durationMs / 1000) else ""
    if (!dragging && durationMs > 0) {
      seekBar.progress = (displayPosition.coerceIn(0, durationMs) * seekBar.max / durationMs).toInt()
    }
  }

  private fun load(remote: RemoteMediaClient) {
    val mediaTitle = intent.getStringExtra("title") ?: "Big Buck Bunny"
    val mediaUrl = intent.getStringExtra("mediaUrl") ?: "https://media.w3.org/2010/05/bunny/trailer.mp4"
    val series = intent.getStringExtra("seriesTitle")
    val mediaType = when {
      isMusic -> MediaMetadata.MEDIA_TYPE_MUSIC_TRACK
      series != null -> MediaMetadata.MEDIA_TYPE_TV_SHOW
      else -> MediaMetadata.MEDIA_TYPE_MOVIE
    }
    val metadata = MediaMetadata(mediaType).apply {
      putString(MediaMetadata.KEY_TITLE, mediaTitle)
      series?.let { putString(MediaMetadata.KEY_SERIES_TITLE, it) }
      intent.getStringExtra("artist")?.let { putString(MediaMetadata.KEY_ARTIST, it) }
      intent.getStringExtra("album")?.let { putString(MediaMetadata.KEY_ALBUM_TITLE, it) }
      intent.getStringExtra("artworkUrl")?.let { addImage(WebImage(Uri.parse(it))) }
    }
    val media = MediaInfo.Builder(contentId)
      .setContentUrl(mediaUrl)
      .setContentType(intent.getStringExtra("contentType") ?: "video/mp4")
      .setStreamType(MediaInfo.STREAM_TYPE_BUFFERED)
      .apply { if (durationMs > 0) setStreamDuration(durationMs) }
      .setMetadata(metadata)
      .setMediaTracks(tracks)
      .build()
    val startMs = if (completed) 0L else if (played) positionMs else intent.getLongExtra("positionMs", 0L)
    completed = false
    failed = false
    loading = true
    refresh()
    remote.load(MediaLoadRequestData.Builder().setMediaInfo(media).setAutoplay(true).setCurrentTime(startMs).build())
      .setResultCallback { result ->
        loading = false
        if (isFinishing || isDestroyed) {
          if (ownsMedia(remote)) remote.stop()
          return@setResultCallback
        }
        if (!result.status.isSuccess && !failed) {
          failed = true
          showFailure("playError")
        }
        refresh()
      }
  }

  private fun showFailure(label: String) {
    Toast.makeText(this, intent.getStringExtra(label), Toast.LENGTH_LONG).show()
  }

  override fun onSupportNavigateUp(): Boolean {
    finish()
    return true
  }

  override fun finish() {
    refresh()
    if (played || completed || queueStep != null || nextAudioId != null) {
      setResult(RESULT_OK, Intent().apply {
        putExtra("positionMs", positionMs)
        putExtra("durationMs", durationMs)
        putExtra("played", played)
        putExtra("completed", completed)
        nextAudioId?.let { putExtra("audioId", it) }
        queueStep?.let { putExtra("queueStep", it) }
      })
    }
    super.finish()
  }

  override fun onDestroy() {
    handler.removeCallbacks(heartbeat)
    handler.removeCallbacks(connectionTimeout)
    picker?.setOnDismissListener(null)
    picker?.dismiss()
    artworkRequest?.cancel()
    castContext?.removeCastStateListener(stateListener)
    client?.unregisterCallback(callback)
    if (ownsMedia(client)) client?.stop()
    super.onDestroy()
  }
}
