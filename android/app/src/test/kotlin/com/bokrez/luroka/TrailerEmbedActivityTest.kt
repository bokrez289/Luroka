package com.bokrez.luroka

import android.app.Activity
import android.app.AlertDialog
import android.content.Intent
import android.graphics.Insets
import android.view.View
import android.view.WindowInsets
import android.webkit.RenderProcessGoneDetail
import android.webkit.WebView
import org.junit.Assert.*
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import org.robolectric.shadows.ShadowAlertDialog

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [32], manifest = Config.NONE)
class TrailerEmbedActivityTest {
  @Test fun tvBackConfirmsOnceAndCancelKeepsTheSamePlayer() {
    val intent = Intent().putExtra("key", "abcdefghijk").putExtra("tv", true)
      .putExtra("keepLabel", "Keep watching").putExtra("exitLabel", "Exit")
      .putExtra("exitQuestion", "Exit trailer?").putExtra("title", "Film")
    val controller = Robolectric.buildActivity(TrailerEmbedActivity::class.java, intent).setup()
    val activity = controller.get()
    activity.Bridge().state(1)
    shadowOf(android.os.Looper.getMainLooper()).idle()
    activity.onBackPressedDispatcher.onBackPressed()
    val dialog = ShadowAlertDialog.getLatestAlertDialog()
    assertTrue(dialog.isShowing)
    activity.onBackPressedDispatcher.onBackPressed()
    assertSame(dialog, ShadowAlertDialog.getLatestAlertDialog())
    dialog.getButton(AlertDialog.BUTTON_NEGATIVE).performClick()
    shadowOf(android.os.Looper.getMainLooper()).idle()
    assertFalse(activity.isFinishing)
    activity.onBackPressedDispatcher.onBackPressed()
    ShadowAlertDialog.getLatestAlertDialog().getButton(AlertDialog.BUTTON_POSITIVE).performClick()
    shadowOf(android.os.Looper.getMainLooper()).idle()
    assertTrue(activity.isFinishing)
    assertEquals(Activity.RESULT_OK, shadowOf(activity).resultCode)
    controller.pause().stop().destroy()
  }

  @Test fun protectsControlsAndReturnsFailureWhenRendererDies() {
    val intent = Intent().putExtra("key", "abcdefghijk").putExtra("closeLabel", "Close")
    val controller = Robolectric.buildActivity(TrailerEmbedActivity::class.java, intent).setup()
    val activity = controller.get()
    val root = activity.findViewById<android.view.ViewGroup>(android.R.id.content).getChildAt(0)
    root.dispatchApplyWindowInsets(WindowInsets.Builder()
      .setInsetsIgnoringVisibility(WindowInsets.Type.displayCutout(), Insets.of(0, 112, 0, 0))
      .build())
    val controls = arrayListOf<View>()
    root.findViewsWithText(controls, "Close", View.FIND_VIEWS_WITH_CONTENT_DESCRIPTION)
    assertTrue((controls.single().parent as View).paddingTop >= 112)

    val web = (root as android.view.ViewGroup).getChildAt(0) as WebView
    val crash = object : RenderProcessGoneDetail() {
      override fun didCrash() = true
      override fun rendererPriorityAtExit() = WebView.RENDERER_PRIORITY_IMPORTANT
    }
    assertTrue(web.webViewClient.onRenderProcessGone(web, crash))
    assertNull(web.parent)
    assertTrue(activity.isFinishing)
    assertEquals(Activity.RESULT_CANCELED, shadowOf(activity).resultCode)
    controller.pause().stop().destroy()
  }
}
