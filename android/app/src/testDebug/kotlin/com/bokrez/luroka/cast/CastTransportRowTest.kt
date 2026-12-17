package com.bokrez.luroka.cast

import android.app.Application
import android.view.View
import android.widget.Button
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.annotation.Config
import kotlin.math.abs

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [32], manifest = Config.NONE)
class CastTransportRowTest {
  @Test
  fun musicPauseButtonStaysInsideTransportRow() {
    val context: Application = RuntimeEnvironment.getApplication()
    fun control() = Button(context).apply {
      minimumHeight = 48
      setPadding(12, 8, 12, 8)
    }
    val previous = control().apply {
      setCompoundDrawablesRelativeWithIntrinsicBounds(0, android.R.drawable.ic_media_previous, 0, 0)
    }
    val pause = control().apply {
      text = "Pause"
      setCompoundDrawablesRelativeWithIntrinsicBounds(android.R.drawable.ic_media_pause, 0, 0, 0)
    }
    val next = control().apply {
      setCompoundDrawablesRelativeWithIntrinsicBounds(0, android.R.drawable.ic_media_next, 0, 0)
    }
    val transport = context.castTransportRow(previous, pause, next, sideWidth = 68, gap = 8)

    val width = View.MeasureSpec.makeMeasureSpec(336, View.MeasureSpec.EXACTLY)
    val height = View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED)
    transport.measure(width, height)
    transport.layout(0, 0, transport.measuredWidth, transport.measuredHeight)

    assertTrue("Pause must fit inside the row", pause.top >= 0 && pause.bottom <= transport.height)
    assertTrue("Pause must be vertically centered", abs(transport.height - pause.top - pause.bottom) <= 1)
  }
}
