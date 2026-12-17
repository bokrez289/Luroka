package com.bokrez.luroka.cast

import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import java.net.Inet4Address

internal object CastLanAddress {
  fun find(manager: ConnectivityManager): String? {
    val active = manager.activeNetwork
    active?.let { lanAddress(manager, it) }?.let { return it }

    // One snapshot per Cast launch: the default can be a VPN or mobile data
    // while Android still has a separate, connected Wi-Fi/Ethernet network.
    @Suppress("DEPRECATION")
    val networks = manager.allNetworks
    return networks.asSequence()
      .filter { it != active }
      .mapNotNull { lanAddress(manager, it) }
      .firstOrNull()
  }

  private fun lanAddress(manager: ConnectivityManager, network: Network): String? {
    val capabilities = manager.getNetworkCapabilities(network) ?: return null
    if (capabilities.hasTransport(NetworkCapabilities.TRANSPORT_VPN) ||
      (!capabilities.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) &&
        !capabilities.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET))) {
      return null
    }

    return manager.getLinkProperties(network)?.linkAddresses
      ?.asSequence()
      ?.mapNotNull { it.address as? Inet4Address }
      ?.firstOrNull { address ->
        // Some real LANs use shared IPv4 space; VPN adapters are excluded above.
        val bytes = address.address
        address.isSiteLocalAddress || (bytes[0].toInt() == 100 && (bytes[1].toInt() and 0xc0) == 0x40)
      }
      ?.hostAddress
  }
}
