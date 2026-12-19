package com.bokrez.luroka

import android.app.AlertDialog
import androidx.activity.ComponentActivity
import androidx.activity.addCallback
import android.content.res.ColorStateList
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.view.Gravity
import android.widget.FrameLayout
import android.widget.ImageButton
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.View
import android.view.WindowManager
import android.webkit.JavascriptInterface
import android.webkit.WebChromeClient
import android.webkit.WebResourceRequest
import android.webkit.WebView
import android.webkit.WebViewClient
import android.widget.Button
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.SeekBar
import android.widget.TextView
import java.util.Locale

/** Official YouTube iframe fallback, kept inside Lumora. No library session or
 * server credentials are passed into the web player. */
class TrailerEmbedActivity : ComponentActivity() {
  private val tv by lazy { intent.getBooleanExtra("tv", false) }
  private val accent by lazy { intent.getIntExtra("accent", 0xFFFF8066.toInt()) }
  private var exitPrompt: AlertDialog? = null
  private var resumeOnCancel = false
  private lateinit var web: WebView
  private lateinit var play: ImageButton
  private lateinit var seek: SeekBar
  private lateinit var clock: TextView
  private lateinit var endTime: TextView
  private lateinit var loading: LinearLayout
  private lateinit var status: TextView
  private lateinit var header: LinearLayout
  private lateinit var transport: LinearLayout
  private val handler = Handler(Looper.getMainLooper())
  private var started = false
  private var playing = false
  private var tracking = false
  private var duration = 0.0
  private var position = 0.0
  private var destroyed = false
  private var watchPage = false
  private var videoKey = ""
  private var controlsVisible = true
  private var suppressTouchSequence = false
  private var suppressKeyUp = false
  private val hideControls = Runnable {
    if (playing && started && !tracking && !destroyed) {
      controlsVisible = false
      for (view in listOf(header, transport)) {
        view.animate().alpha(0f).setDuration(250).withEndAction {
          if (!controlsVisible) view.visibility = View.GONE
        }.start()
      }
    }
  }
  private val timeout = Runnable {
    if (!started && !isFinishing) fail(0)
  }

  @Suppress("SetJavaScriptEnabled", "DEPRECATION")
  override fun onCreate(savedInstanceState: Bundle?) {
    super.onCreate(savedInstanceState)
    val key = intent.getStringExtra("key")
    if (key == null || !Regex("^[A-Za-z0-9_-]{11}$").matches(key)) { finish(); return }
    videoKey = key
    setResult(RESULT_OK)
    window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
    window.decorView.systemUiVisibility = View.SYSTEM_UI_FLAG_FULLSCREEN or
      View.SYSTEM_UI_FLAG_HIDE_NAVIGATION or View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
    if (tv) onBackPressedDispatcher.addCallback(this) { requestExit() }
    val root = FrameLayout(this).apply {
      setBackgroundColor(Color.BLACK)
    }
    header = LinearLayout(this).apply {
      gravity = Gravity.CENTER_VERTICAL
      background = shade(GradientDrawable.Orientation.TOP_BOTTOM)
    }
    header.addView(Button(this).apply {
      text = "×"
      setTextColor(Color.WHITE)
      setPadding(0, 0, 0, 0)
      background = controlBackground()
      setOnClickListener { requestExit() }
      contentDescription = intent.getStringExtra("closeLabel")
      textSize = if (tv) 30f else 26f
    }, controlSize())
    header.addView(TextView(this).apply {
      text = intent.getStringExtra("title").orEmpty()
      textSize = if (tv) 23f else 18f
      setTextColor(Color.WHITE); setPaddingRelative(dp(14), 0, 0, 0)
      typeface = Typeface.DEFAULT_BOLD
      maxLines = 2; ellipsize = android.text.TextUtils.TruncateAt.END
    }, LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f))
    root.addView(header, FrameLayout.LayoutParams(-1, -2, Gravity.TOP))
    loading = LinearLayout(this).apply {
      orientation = LinearLayout.VERTICAL
      gravity = android.view.Gravity.CENTER_HORIZONTAL
    }
    loading.addView(ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal).apply {
      isIndeterminate = true
      indeterminateTintList = ColorStateList.valueOf(accent)
    }, LinearLayout.LayoutParams(dp(176), dp(6)))
    status = TextView(this).apply {
      text = intent.getStringExtra("loadingLabel")
      textSize = 15f; setTextColor(Color.WHITE)
      gravity = android.view.Gravity.CENTER
      setPadding(dp(16), dp(6), dp(16), dp(6))
      accessibilityLiveRegion = View.ACCESSIBILITY_LIVE_REGION_POLITE
    }
    loading.addView(status)
    root.addView(loading, FrameLayout.LayoutParams(-1, -2, Gravity.CENTER))
    try {
      openPreview(root, key)
    } catch (_: RuntimeException) {
      fail(0)
      releaseWeb()
    } catch (_: LinkageError) {
      fail(0)
      releaseWeb()
    }
  }

  @Suppress("SetJavaScriptEnabled")
  private fun openPreview(root: FrameLayout, key: String) {
    web = WebView(this)
    web.apply {
      setBackgroundColor(Color.BLACK)
      settings.javaScriptEnabled = true
      settings.domStorageEnabled = true
      settings.mediaPlaybackRequiresUserGesture = false
      settings.allowFileAccess = false
      settings.allowContentAccess = false
      // Flutter/native transport owns TV key navigation, not the iframe.
      isFocusable = false
      webChromeClient = WebChromeClient()
      webViewClient = object : WebViewClient() {
        override fun onRenderProcessGone(view: WebView, detail: android.webkit.RenderProcessGoneDetail): Boolean {
          fail(0)
          releaseWeb()
          return true
        }
        override fun shouldOverrideUrlLoading(view: WebView, request: WebResourceRequest): Boolean {
          if (!request.isForMainFrame) return false
          if (!watchPage) return true
          val host = request.url.host.orEmpty()
          if (host != "youtube.com" && !host.endsWith(".youtube.com") && host != "accounts.google.com") return true
          val selectedKey = request.url.getQueryParameter("v")
          return selectedKey != null && selectedKey != videoKey
        }
        override fun onPageFinished(view: WebView, url: String) {
          if (watchPage) attachWatchPageTransport()
        }
        override fun onReceivedError(view: WebView, request: WebResourceRequest, error: android.webkit.WebResourceError) {
          if (request.isForMainFrame && !started) fail(0)
        }
      }
      addJavascriptInterface(Bridge(), "LumoraPreview")
    }
    root.addView(web, 0, FrameLayout.LayoutParams(-1, -1))
    transport = LinearLayout(this).apply {
      orientation = LinearLayout.VERTICAL
      background = shade(GradientDrawable.Orientation.BOTTOM_TOP)
    }
    ViewCompat.setOnApplyWindowInsetsListener(root) { _, insets ->
      val safe = insets.getInsetsIgnoringVisibility(
        WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.displayCutout())
      val gutter = dp(if (tv) 32 else 16)
      header.setPadding(safe.left + gutter, safe.top + dp(12), safe.right + gutter, dp(28))
      transport.setPadding(safe.left + gutter, dp(32), safe.right + gutter, safe.bottom + dp(8))
      insets
    }
    val buttons = LinearLayout(this).apply { gravity = android.view.Gravity.CENTER }
    buttons.addView(jumpButton(false), controlSize())
    play = ImageButton(this).apply {
      background = controlBackground(Color.WHITE)
      scaleType = android.widget.ImageView.ScaleType.FIT_CENTER
      val inset = dp(if (tv) 15 else 12)
      setPadding(inset, inset, inset, inset)
      imageTintList = ColorStateList.valueOf(Color.BLACK)
      setOnClickListener { toggle() }
    }
    updatePlayIcon()
    val size = dp(if (tv) 72 else 60)
    val gap = dp(if (tv) 24 else 16)
    buttons.addView(play, LinearLayout.LayoutParams(size, size).apply { setMargins(gap, 0, gap, 0) })
    buttons.addView(jumpButton(true), controlSize())
    transport.addView(buttons)
    val timeline = LinearLayout(this).apply { gravity = Gravity.CENTER_VERTICAL }
    clock = timeLabel("0:00")
    endTime = timeLabel("–:––")
    seek = SeekBar(this).apply {
      max = 1000; progressTintList = ColorStateList.valueOf(accent); thumbTintList = ColorStateList.valueOf(accent)
      progressBackgroundTintList = ColorStateList.valueOf(0x66ffffff)
      isFocusable = !tv
      setOnSeekBarChangeListener(object : SeekBar.OnSeekBarChangeListener {
        override fun onStartTrackingTouch(bar: SeekBar) { tracking = true; handler.removeCallbacks(hideControls) }
        override fun onStopTrackingTouch(bar: SeekBar) { tracking = false; seekTo(duration * bar.progress / 1000); scheduleHideControls() }
        override fun onProgressChanged(bar: SeekBar, progress: Int, user: Boolean) {
          if (!user || duration <= 0) return
          val target = duration * progress / 1000
          clock.text = format(target)
          if (!tracking) seekTo(target)
        }
      })
    }
    timeline.addView(clock)
    timeline.addView(seek, LinearLayout.LayoutParams(0, dp(48), 1f))
    timeline.addView(endTime)
    transport.addView(timeline)
    transport.visibility = View.GONE
    root.addView(transport, FrameLayout.LayoutParams(-1, -2, Gravity.BOTTOM))
    setContentView(root)
    // Android's documented loadDataWithBaseURL referrer identifies this app to
    // the iframe and avoids YouTube error 153 (missing client identity).
    val origin = "https://$packageName"
    val html = """<!doctype html><html><head><meta name="viewport" content="width=device-width,initial-scale=1"><style>
      html,body,#player{margin:0;width:100%;height:100%;background:#000;overflow:hidden}</style></head><body>
      <div id="player"></div><script>
      var player;
      function onYouTubeIframeAPIReady(){player=new YT.Player('player',{width:'100%',height:'100%',videoId:'$key',
        playerVars:{autoplay:1,controls:0,playsinline:1,fs:0,rel:0,origin:'$origin'},events:{
          onReady:function(){LumoraPreview.ready();player.playVideo();},
          onAutoplayBlocked:function(){LumoraPreview.blocked();},
          onStateChange:function(e){LumoraPreview.state(e.data);},
          onError:function(e){LumoraPreview.error(e.data);}
        }});}
      setInterval(function(){if(player&&player.getCurrentTime){LumoraPreview.progress(player.getCurrentTime(),player.getDuration());}},500);
      </script><script src="https://www.youtube.com/iframe_api" onerror="LumoraPreview.error(0)"></script></body></html>"""
    web.loadDataWithBaseURL(origin, html, "text/html", "UTF-8", null)
    handler.postDelayed(timeout, if (intent.getBooleanExtra("hasAlternate", false)) 7500L else 12000L)
  }

  private fun shade(direction: GradientDrawable.Orientation) =
    GradientDrawable(direction, intArrayOf(0xE6000000.toInt(), 0x99000000.toInt(), Color.TRANSPARENT))

  private fun requestExit() {
    if (!tv) { finish(); return }
    if (destroyed || isFinishing || exitPrompt != null) return
    handler.removeCallbacks(hideControls)
    resumeOnCancel = playing || (!started && loading.visibility == View.VISIBLE)
    if (playing) javascript("player.pauseVideo()")
    val dialog = AlertDialog.Builder(this)
      .setTitle(intent.getStringExtra("title"))
      .setMessage(intent.getStringExtra("exitQuestion"))
      .setNegativeButton(intent.getStringExtra("keepLabel"), null)
      .setPositiveButton(intent.getStringExtra("exitLabel")) { _, _ -> finish() }
      .setOnDismissListener {
        exitPrompt = null
        if (!destroyed && !isFinishing) {
          if (resumeOnCancel) javascript("player.playVideo()")
          showControls(focus = true)
        }
      }.create()
    exitPrompt = dialog
    dialog.show()
    dialog.window?.setBackgroundDrawable(GradientDrawable().apply {
      cornerRadius = dp(24).toFloat()
      setColor(0xFF151820.toInt())
    })
    for (id in listOf(AlertDialog.BUTTON_NEGATIVE, AlertDialog.BUTTON_POSITIVE)) {
      dialog.getButton(id).apply {
        isAllCaps = false
        setTextColor(Color.WHITE)
        background = controlBackground()
        if (id == AlertDialog.BUTTON_NEGATIVE) requestFocus()
      }
    }
  }

  private fun updatePlayIcon() {
    play.setImageResource(if (playing) android.R.drawable.ic_media_pause else android.R.drawable.ic_media_play)
    play.contentDescription = intent.getStringExtra(if (playing) "pauseLabel" else "playLabel")
  }
  private fun controlBackground(idle: Int = 0x99151820.toInt()) = GradientDrawable().apply {
    cornerRadius = dp(48).toFloat()
    setColor(idle)
    setStroke(dp(4), ColorStateList(arrayOf(intArrayOf(android.R.attr.state_pressed),
      intArrayOf(android.R.attr.state_focused), intArrayOf()), intArrayOf(accent, accent, Color.TRANSPARENT)))
  }

  private fun timeLabel(initial: String) = TextView(this).apply {
    text = initial; textSize = if (tv) 16f else 13f
    setTextColor(Color.WHITE); typeface = Typeface.create("sans-serif-medium", Typeface.NORMAL)
    fontFeatureSettings = "tnum"
  }
  private fun controlSize(): LinearLayout.LayoutParams {
    val side = dp(if (tv) 54 else 48)
    return LinearLayout.LayoutParams(side, side)
  }
  private fun jumpButton(forward: Boolean) = object : Button(this) {
    private val stroke = Paint(Paint.ANTI_ALIAS_FLAG).apply {
      style = Paint.Style.STROKE; strokeCap = Paint.Cap.ROUND; strokeWidth = 2.2f; color = Color.WHITE
    }
    init {
      text = "10"; textSize = if (tv) 13f else 12f
      setPadding(0, dp(3), 0, 0)
      setTextColor(Color.WHITE); typeface = Typeface.DEFAULT_BOLD
      background = controlBackground()
      contentDescription = intent.getStringExtra(if (forward) "forwardLabel" else "backLabel")
      setOnClickListener { seekTo(position + if (forward) 10 else -10) }
    }
    override fun onDraw(canvas: Canvas) {
      super.onDraw(canvas)
      canvas.save()
      canvas.translate(width / 2f, height / 2f)
      canvas.scale(width / (if (forward) 48f else -48f), height / 48f)
      canvas.drawArc(-12f, -11f, 12f, 13f, -34f, 310f, false, stroke)
      canvas.drawLine(1f, -11f, -3f, -15f, stroke)
      canvas.drawLine(1f, -11f, -3f, -7f, stroke)
      canvas.restore()
    }
  }
  private fun dp(value: Int) = (value * resources.displayMetrics.density).toInt()
  private fun javascript(code: String) {
    if (destroyed || !::web.isInitialized) return
    val script = if (watchPage) code.replace("player.", "window.lumoraWatchPlayer.") else code
    val name = if (watchPage) "window.lumoraWatchPlayer" else "window.player"
    web.evaluateJavascript("if($name&&$name.playVideo){$script;}", null)
  }
  /** Some uploaders disable iframe playback (YouTube errors 101/150). A
   * normal YouTube watch page can still be viewed in this in-app browser. */
  private fun openWatchPage() {
    if (watchPage || destroyed) return
    watchPage = true; started = false
    status.text = intent.getStringExtra("loadingLabel")
    transport.visibility = View.GONE
    loading.visibility = View.VISIBLE
    web.isFocusable = true; web.isFocusableInTouchMode = true
    // The system TV WebView advertises an embedded "wv" browser. Use its
    // standard Chrome identity for the ordinary watch page, which is not an
    // iframe and otherwise receives YouTube's unsupported-WebView response.
    web.settings.userAgentString = web.settings.userAgentString
      .replace("; wv", "").replace("Version/4.0 ", "")
    handler.removeCallbacks(timeout); handler.postDelayed(timeout, 12000)
    android.util.Log.i("LumoraTrailers", "Opening in-app YouTube watch page")
    web.loadUrl("https://m.youtube.com/watch?v=$videoKey")
  }
  private fun attachWatchPageTransport() {
    if (destroyed) return
    // This is the normal YouTube page, including its own consent/account UI.
    // Transport only controls its HTML video element; it does not extract URLs.
    web.evaluateJavascript("""(function(){
      if(window.lumoraWatchTimer)return;
      var attached=null;
      window.lumoraWatchTimer=setInterval(function(){
        var v=document.querySelector('video');if(!v)return;
        if(v!==attached){attached=v;v.setAttribute('playsinline','');
          window.lumoraWatchPlayer={playVideo:function(){v.play().catch(function(){});},pauseVideo:function(){v.pause();},
            seekTo:function(s){v.currentTime=s;}};
          v.addEventListener('playing',function(){LumoraPreview.state(1);});
          v.addEventListener('pause',function(){LumoraPreview.state(2);});
          v.addEventListener('ended',function(){LumoraPreview.state(0);});
          LumoraPreview.ready();v.play().catch(function(){});
        }
        if(isFinite(v.duration))LumoraPreview.progress(v.currentTime,v.duration);
        if(!v.paused)LumoraPreview.state(1);
      },500);
    })();""", null)
  }
  private fun toggle() { javascript(if (playing) "player.pauseVideo()" else "player.playVideo()") }
  private fun scheduleHideControls() {
    handler.removeCallbacks(hideControls)
    if (playing && started && !tracking && !destroyed && exitPrompt == null) handler.postDelayed(hideControls, 4000)
  }
  private fun showControls(focus: Boolean = false) {
    if (destroyed || loading.visibility == View.VISIBLE) return
    val wasVisible = controlsVisible
    controlsVisible = true
    for (view in listOf(header, transport)) {
      view.animate().cancel()
      view.visibility = View.VISIBLE
      if (!wasVisible) view.alpha = 0f
      view.animate().alpha(1f).setDuration(250).start()
    }
    if (focus) play.requestFocus()
    scheduleHideControls()
  }
  override fun dispatchTouchEvent(event: MotionEvent): Boolean {
    if (event.actionMasked == MotionEvent.ACTION_DOWN) {
      suppressTouchSequence = !controlsVisible
      showControls()
    }
    if (suppressTouchSequence) {
      if (event.actionMasked == MotionEvent.ACTION_UP || event.actionMasked == MotionEvent.ACTION_CANCEL) suppressTouchSequence = false
      return true
    }
    return super.dispatchTouchEvent(event)
  }
  override fun dispatchKeyEvent(event: KeyEvent): Boolean {
    val wakeKey = event.keyCode in setOf(KeyEvent.KEYCODE_DPAD_CENTER, KeyEvent.KEYCODE_ENTER,
      KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_DPAD_DOWN, KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_RIGHT)
    if (event.action == KeyEvent.ACTION_DOWN && wakeKey && !controlsVisible) {
      suppressKeyUp = true
      showControls(focus = true)
      return true
    }
    if (event.action == KeyEvent.ACTION_UP && suppressKeyUp && wakeKey) {
      suppressKeyUp = false
      return true
    }
    if (event.action == KeyEvent.ACTION_DOWN && controlsVisible) scheduleHideControls()
    return super.dispatchKeyEvent(event)
  }
  private fun seekTo(seconds: Double) { javascript("player.seekTo(${seconds.coerceIn(0.0, duration.coerceAtLeast(0.0))},true)") }
  private fun format(seconds: Double): String {
    val total = seconds.toInt().coerceAtLeast(0)
    return String.format(Locale.US, "%d:%02d", total / 60, total % 60)
  }
  private fun fail(code: Int) {
    if (destroyed || isFinishing) return
    android.util.Log.w("LumoraTrailers", "Embedded player unavailable (YouTube code $code)")
    setResult(RESULT_CANCELED); finish()
  }
  override fun onKeyDown(keyCode: Int, event: KeyEvent): Boolean {
    if (watchPage && !started) return super.onKeyDown(keyCode, event)
    when (keyCode) {
      KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_MEDIA_REWIND -> { seekTo(position - 10); return true }
      KeyEvent.KEYCODE_DPAD_RIGHT, KeyEvent.KEYCODE_MEDIA_FAST_FORWARD -> { seekTo(position + 10); return true }
      KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE -> { toggle(); return true }
    }
    return super.onKeyDown(keyCode, event)
  }
  override fun onPause() {
    resumeOnCancel = false
    javascript("player.pauseVideo()")
    super.onPause()
  }
  private fun releaseWeb() {
    if (destroyed) return
    destroyed = true; handler.removeCallbacksAndMessages(null)
    exitPrompt?.dismiss()
    if (::web.isInitialized) {
      (web.parent as? FrameLayout)?.removeView(web)
      web.destroy()
    }
  }
  override fun onDestroy() {
    releaseWeb()
    super.onDestroy()
  }
  inner class Bridge {
    @JavascriptInterface fun blocked() { handler.post {
      if (destroyed || started || isFinishing) return@post
      handler.removeCallbacks(timeout)
      loading.visibility = View.GONE
      showControls(focus = true)
    } }
    @JavascriptInterface fun ready() { handler.post {
      if (destroyed) return@post
      status.text = intent.getStringExtra("startingLabel")
      android.util.Log.i("LumoraTrailers", "Embedded player ready")
    } }
    @JavascriptInterface fun state(value: Int) { handler.post {
      if (destroyed) return@post
      val wasPlaying = playing
      playing = value == 1
      updatePlayIcon()
      if (playing) {
        if (exitPrompt != null) javascript("player.pauseVideo()")
        if (!started) {
          loading.visibility = View.GONE
          showControls(focus = true)
        }
        started = true
        handler.removeCallbacks(timeout)
        if (!wasPlaying) {
          android.util.Log.i("LumoraTrailers", "YouTube preview playing")
          scheduleHideControls()
        }
      } else if (value == 2) {
        showControls()
      }
      if (value == 0) finish()
    } }
    @JavascriptInterface fun progress(seconds: Double, length: Double) { handler.post {
      if (destroyed || !seconds.isFinite() || !length.isFinite()) return@post
      position = seconds; duration = length
      if (!tracking && length > 0) seek.progress = (seconds / length * 1000).toInt().coerceIn(0, 1000)
      if (!tracking) clock.text = format(seconds)
      if (length > 0) endTime.text = format(length)
    } }
    @JavascriptInterface fun error(code: Int) { handler.post {
      if (destroyed) return@post
      if (!watchPage && (code == 101 || code == 150) && !intent.getBooleanExtra("hasAlternate", false)) {
        openWatchPage()
      } else fail(code)
    } }
  }
}
