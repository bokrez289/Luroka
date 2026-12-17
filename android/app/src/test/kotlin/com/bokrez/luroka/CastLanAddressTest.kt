package com.bokrez.luroka

import android.net.ConnectivityManager
import android.net.LinkAddress
import android.net.LinkProperties
import android.net.NetworkCapabilities
import android.net.NetworkInfo
import com.bokrez.luroka.cast.CastLanAddress
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.Shadows.shadowOf
import org.robolectric.annotation.Config
import org.robolectric.util.ReflectionHelpers
import org.robolectric.shadows.ShadowNetwork
import org.robolectric.shadows.ShadowNetworkCapabilities
import org.robolectric.shadows.ShadowNetworkInfo

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [32], manifest = Config.NONE)
@Suppress("DEPRECATION")
class CastLanAddressTest {
  @Test
  fun usesPhysicalWifiInsteadOfDefaultVpn() {
    val manager = RuntimeEnvironment.getApplication().getSystemService(ConnectivityManager::class.java)
    val shadow = shadowOf(manager)
    shadow.clearAllNetworks()
    shadow.setActiveNetworkInfo(
      ShadowNetworkInfo.newInstance(NetworkInfo.DetailedState.CONNECTED, ConnectivityManager.TYPE_VPN, 0, true, true)
    )
    val vpn = manager.activeNetwork!!
    val vpnCaps = ShadowNetworkCapabilities.newInstance()
    shadowOf(vpnCaps).addTransportType(NetworkCapabilities.TRANSPORT_VPN)
    shadowOf(vpnCaps).addTransportType(NetworkCapabilities.TRANSPORT_WIFI)
    shadow.setNetworkCapabilities(vpn, vpnCaps)
    shadow.setLinkProperties(vpn, propertiesWith("100.87.0.2/32"))
    assertNull(CastLanAddress.find(manager))

    val wifi = ShadowNetwork.newInstance(104)
    shadow.addNetwork(
      wifi, ShadowNetworkInfo.newInstance(NetworkInfo.DetailedState.CONNECTED, ConnectivityManager.TYPE_WIFI, 0, true, true)
    )
    val wifiCaps = ShadowNetworkCapabilities.newInstance()
    shadowOf(wifiCaps).addTransportType(NetworkCapabilities.TRANSPORT_WIFI)
    shadow.setNetworkCapabilities(wifi, wifiCaps)
    shadow.setLinkProperties(wifi, propertiesWith("192.168.10.8/24"))
    assertEquals("192.168.10.8", CastLanAddress.find(manager))
  }

  private fun propertiesWith(cidr: String) = LinkProperties().apply {
    setLinkAddresses(listOf(
      ReflectionHelpers.callConstructor(LinkAddress::class.java, ReflectionHelpers.ClassParameter.from(String::class.java, cidr))
    ))
  }
}
